var app = angular.module('WgApp');

app.controller('PrModuleCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    'plotFcty',
    'utilFcty',
    '$stateParams',
    '$modal',

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        plotFcty,
        utilFcty,
        $stateParams,
        $modal
    ){

    $scope.page = {
        app_fcty: appFcty,
        plot_fcty: plotFcty,
        param_key: '',
        param_val: '',

        x_ticks:  [],
        x2_ticks: [],

        curr_unreachable_cov: [],
        accu_unreachable_cov: []
    };

    $scope.internalInitInitialize = function() {
        BugScope.gl_func_prepare_to_progressive();
        
        $scope.page.param_key = $stateParams.param_key;
        $scope.page.param_val = '';
        $scope.page.curr_unreachable_cov = [];
        $scope.page.accu_unreachable_cov = [];

        $scope.page.x_ticks  = [];
        $scope.page.x2_ticks = [];
        $scope.page.plotData = [];      // This val cannot be defined in $scope.page
        $scope.page.plotOptions = {};   // This val cannot be defined in $scope.page

        $scope.$parent.page.param_key_in_url = $scope.page.param_key;
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_plot", [
                $scope.page.param_key, 
                $scope.page.app_fcty.lv_sel0,
                $scope.page.app_fcty.lv_sel1,
                $scope.page.app_fcty.lv_sel2
            ]);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                $scope.page.param_val = jQuery(xml).find("param").attr("val");
                if ($scope.page.param_val == "null") $scope.page.param_val = "-";

                for (k in BugScope_ProgressiveLegends) {
                    $scope.page.plotData.push([]);   // plot datas
                }
                //HACKED_RM// $scope.page.plotData.push([]);   // current coverage percentage
                //HACKED_RM// $scope.page.plotData.push([]);   // accumulated coverage percentage

                var yaxis_sum_max = 0;
                jQuery(xml).find("data").each( function() {
                    $scope.page.x_ticks.push(jQuery(this).attr("x_ticks"));
                    $scope.page.x2_ticks.push("");
                    var i = 0;
                    var yaxis_sum = 0;
                    for (k in BugScope_ProgressiveLegends) {
                        var val = parseInt(jQuery(this).attr(k));
                        yaxis_sum += val;
                        $scope.page.plotData[i++].push(val);
                    }
                    yaxis_sum_max = yaxis_sum > yaxis_sum_max ? yaxis_sum : yaxis_sum_max;
                    // current coverage percentage
                    //HACKED_RM// var curr_pct = jQuery(this).attr("curr_cov_pct");
                    //HACKED_RM// if (curr_pct != "null") {
                    //HACKED_RM//     curr_pct = parseFloat(curr_pct);
                    //HACKED_RM// } else {
                    //HACKED_RM//     curr_pct = null;
                    //HACKED_RM// }
                    //HACKED_RM// $scope.page.plotData[i].push(curr_pct);

                    // accumulated coverage percentage
                    //HACKED_RM// var accu_pct = jQuery(this).attr("accu_cov_pct");
                    //HACKED_RM// if (accu_pct != "null") {
                    //HACKED_RM//     accu_pct = parseFloat(accu_pct);
                    //HACKED_RM// } else {
                    //HACKED_RM//     accu_pct = null;
                    //HACKED_RM// }
                    //HACKED_RM// $scope.page.plotData[i+1].push(accu_pct);

                    // unreachable coverage, for tooltips
                    //HACKED_RM// $scope.page.curr_unreachable_cov.push(jQuery(this).attr("curr_unreachable_cov"));
                    //HACKED_RM// $scope.page.accu_unreachable_cov.push(jQuery(this).attr("accu_unreachable_cov"));
                });

                $scope.page.plotOptions = plotFcty.getProgressiveOpts($scope);

                /* set tickInterval = 1, if yaxis_sum_max < 10  */
                if (yaxis_sum_max < 10) {
                    $scope.page.plotOptions.axes.yaxis["tickInterval"] = 1;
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
        var len = utilFcty.getKeysInMap(BugScope_ProgressiveLegends).length;
        //HACKED_RM// if (seriesIndex == len) {
        //HACKED_RM//     return "Current Coverage Percentage: " + plot.data[seriesIndex][pointIndex] + "%<br />"
        //HACKED_RM//         + "#Unreachable Coverage: " + $scope.page.curr_unreachable_cov[pointIndex];
        //HACKED_RM// } else if (seriesIndex == len + 1) {
        //HACKED_RM//     return "Accumulated Coverage Percentage: " + plot.data[seriesIndex][pointIndex] + "%<br />"
        //HACKED_RM//         + "#Unreachable Coverage: " + $scope.page.accu_unreachable_cov[pointIndex];
        //HACKED_RM// } else {
        {
            var ret = "";
            var i = 0;
            var sum = 0;
            for (k in BugScope_ProgressiveLegends) {
                sum += plot.data[i++][pointIndex];
            }

            var idx = 0;
            var m = {};
            for (k in BugScope_ProgressiveLegends) {
                m[k] = plot.data[idx++][pointIndex];
            }
            for (var i = plotFcty.getOrderedLegends.length - 1; i >=0; i--) {
                var l = plotFcty.getOrderedLegends[i];
                ret = "<span style='color: " + BugScope_ProgressiveLegends[l][0] + ";'>#</span><span style='font-size: 12px;'>" + l + ": " +
                      m[l] + "/" + sum + "</span><br/>" + ret;
            };
            return ret;
        }
    };

    $scope.init = function() {
        // console.log("refresh module plot");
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

    $scope.popCodeCov = function(pointIndex, cc_type) {
        $modal.open({
            templateUrl: 'components/pr/module/cc/cc.html',
            controller: 'PrModuleCodeCovCtrl',
            size: 'lg',
            resolve: {
                param_key: function() {
                    return $scope.page.param_key;
                },
                round: function() {
                    return pointIndex + 1;
                },
                cc_type: function() {   // can be curr | accu
                    return cc_type;
                },
                prop_type: function() {
                    return '';
                }
            }
        });
    };

    $scope.popProp = function (seriesIndex, pointIndex) {
        var round_max = $scope.page.app_fcty.round_max;
        var resolve_opts = {
            param_key: function() {
                return $scope.page.param_key;
            },
            round: function () {
                return pointIndex + 1;
            },
            legend: function () {   // clicked on bar
                return utilFcty.getKeysInMap(BugScope_ProgressiveLegends)[seriesIndex];
            },
            type: function () {
                return null;
            }
        };

        if (round_max == pointIndex + 1) {
            $modal.open({
                templateUrl: 'components/pr/module/prop/latest.html',
                controller: 'PrModulePropLatestCtrl',
                size: 'lg',
                backdrop: 'static',
                keyboard: false,
                resolve: resolve_opts
            });
        } else {
            $modal.open({
                templateUrl: 'components/pr/module/prop/nonlatest.html',
                controller: 'PrModulePropNonlatestCtrl',
                size: 'lg',
                resolve: resolve_opts
            });
        }
    };


    $scope.$watch( function($scope) { return $scope.page.app_fcty.lv_sel0; },  
                   function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.page.app_fcty.lv_sel0 = newVal; $scope.init(); } });
    $scope.$watch( function($scope) { return $scope.page.app_fcty.lv_sel1; },  
                   function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.page.app_fcty.lv_sel1 = newVal; $scope.init(); } });
    $scope.$watch( function($scope) { return $scope.page.app_fcty.lv_sel2; },  
                   function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.page.app_fcty.lv_sel2 = newVal; $scope.init(); } });
    $scope.$watch( function($scope) { return $scope.page.app_fcty.auto_refresh; },  
                   function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.page.app_fcty.auto_refresh = newVal; $scope.init(); } });                
}]);
