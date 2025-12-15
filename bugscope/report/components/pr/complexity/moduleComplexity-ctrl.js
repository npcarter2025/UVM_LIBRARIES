var app = angular.module('WgApp');

app.controller('PrModuleComplexityCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    'plotFcty',
    '$modal',

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        plotFcty,
        $modal
    ){

    $scope.page = {
        app_fcty: appFcty,
        plot_fcty: plotFcty,

        modules:  [],
        x_ticks:  [],
        x2_ticks: [],

    };

    $scope.internalInitInitialize = function() {
        BugScope.gl_func_prepare_to_modulecomplexity();

        $scope.page.modules  = [];
        $scope.page.x_ticks  = [];
        $scope.page.x2_ticks = [];
        $scope.page.plotData = [];      // This val cannot be defined in $scope.page
        $scope.page.plotOptions = {};   // This val cannot be defined in $scope.pag
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_mc_getXml_plot", []);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                var yaxis_max  = 0;
                var y2axis_max = 0;
                var avg_hits = [];
                var module_complexity = [];
                jQuery(xml).find("module").each(function() {
                    var n = jQuery(this).attr("name");
                    $scope.page.modules.push(n);
                    $scope.page.x_ticks.push(n);
                    $scope.page.x2_ticks.push("");
                    var a = parseInt(jQuery(this).attr("avg_hits"));
                    var c = parseInt(jQuery(this).attr("complexity"));
                    yaxis_max  = a > yaxis_max  ? a : yaxis_max ;
                    y2axis_max = c > y2axis_max ? c : y2axis_max;
                    avg_hits.push(a);
                    module_complexity.push(c);
                });
                $scope.page.plotData.push(avg_hits);
                $scope.page.plotData.push(module_complexity);

                $scope.page.plotOptions = plotFcty.getModuleComplexityOpts($scope);
                /* set tickInterval = 1 */
                if (yaxis_max  < 10) {
                    $scope.page.plotOptions.axes.yaxis ["tickInterval"] = 1;
                }
                if (y2axis_max < 10) {
                    $scope.page.plotOptions.axes.y2axis["tickInterval"] = 1;
                }
            } else {
                // XML_PARSE_ERROR
            }
        }
        else {
            // RPC_CALL_ERROR
        }
    };

    $scope.tooltips = function(str, seriesIndex, pointIndex, plot) {
        return  "Module: " + $scope.page.modules[pointIndex] + 
                "<br />Average Hits: " + plot.data[0][pointIndex] + 
                "<br />Module Complexity: " + plot.data[1][pointIndex];
    };

    $scope.init = function() {
        var process = function() {
            var deferred = $q.defer();
            $timeout(function() {
                $scope.internalInitAsync();
                deferred.resolve(['']);
            }, 200);
            return deferred.promise;
        }; // end process
        
        $scope.page.app_fcty.page_busy = true;
        
        process().then(function() {
            $scope.page.app_fcty.page_busy = false;
        });
    };

    $scope.init();
    
    $scope.popCovHits = function(seriesIndex, pointIndex) {
        $modal.open({
            templateUrl: 'components/pr/complexity/coverageHits/coverageHits.html',
            controller: 'PrModuleCoverageHitsCtrl',
            size: 'lg',
            resolve: {
                module: function() {
                    return $scope.page.modules[pointIndex];
                }
            }
        });
    };

}]);
