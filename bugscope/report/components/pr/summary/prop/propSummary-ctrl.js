var app = angular.module('WgApp');

app.controller('PrSummaryPropCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    '$modalInstance',
    '$modal',
    'round',

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        $modalInstance,
        $modal,
        round
    ){

    $scope.page = {
        app_fcty: appFcty,
        round: round,
        
        predicate: 'idx',
        reverse: false,

        legends: [],
        summary_of_each_legend: {},

        types: [],  // property types, 't0', 't1', etc
        type2str: {},
        summary_of_each_type: {},

        modules: [],

        sel_ticks: [],
        sel_tick: ''
    };

    $scope.internalInitInitialize = function() {
        $scope.page.legends   = [];
        $scope.page.summary_of_each_legend = {};
        $scope.page.types = [];
        $scope.page.type2str = {};
        $scope.page.summary_of_each_type = {};
        $scope.page.modules   = [];
        $scope.page.sel_ticks = [];
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_plotSummaryPropData", [
                $scope.page.round, 
                $scope.page.app_fcty.lv_sel0,
                $scope.page.app_fcty.lv_sel1,
                $scope.page.app_fcty.lv_sel2
            ]);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                for (k in BugScope_ProgressiveLegends) {
                    $scope.page.legends.push(k);
                    $scope.page.summary_of_each_legend[k] = 0;
                }

                jQuery(xml).find("rounds").find("valid").each(function () {
                    if (parseInt(jQuery(this).attr("round")) == $scope.page.round) {
                        $scope.page.sel_tick = jQuery(this).attr("sel_ticks");
                    }
                    $scope.page.sel_ticks.push({
                        round: jQuery(this).attr("round"),
                        sel_ticks: jQuery(this).attr("sel_ticks")
                    });
                });

                jQuery(xml).find("types").find("ty").each(function() {
                    var tag = jQuery(this).attr("tag");
                    $scope.page.types.push(tag);
                    $scope.page.type2str[tag] = jQuery(this).attr("str");
                    $scope.page.summary_of_each_type[tag] = 0;
                });

                var idx = 1;
                jQuery(xml).find("module").each(function() {
                    var module_info = {};
                    module_info['idx'] = idx++;
                    module_info['name'] = jQuery(this).attr("name");
                    module_info['param_key'] = jQuery(this).attr("param_key");
                    var param_val = jQuery(this).attr("param_val");
                    module_info['param_val'] = param_val == "null" ? "-" : param_val;
                    module_info['brief_param_val'] = param_val == "null" ? "" : " (" + (param_val.length <= 6 ? param_val : (param_val.substring(0,6) + "...")) + ")";
                    for (k in BugScope_ProgressiveLegends) {
                        var l = jQuery(this).attr(k);
                        module_info[k] = (l == 'null') ? '' : parseInt(l);
                        if ( l != 'null' ) {
                            $scope.page.summary_of_each_legend[k] += parseInt(l);
                        }
                    }
                    for (k in $scope.page.types) {
                        var tag = $scope.page.types[k];
                        var l = jQuery(this).attr(tag);
                        module_info[tag] = (l == 'null') ? '' : parseInt(l);
                        if ( l != 'null' ) {
                            $scope.page.summary_of_each_type[tag] += parseInt(l);
                        }
                    }
                    $scope.page.modules.push(module_info);
                });
            } else {
                // XML_PARSE_ERROR
            }
        }
        else {
            // RPC_CALL_ERROR
        }
    };

    $scope.init = function() {
        // console.log("refresh summary pop window");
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

    $scope.cancel = function() {
        $modalInstance.dismiss('cancel');
    };

    $scope.sel = function (round) {
        if (round == $scope.page.round) { return; }
        $modal.open({
            templateUrl: 'components/pr/summary/prop/propSummary.html',
            controller: 'PrSummaryPropCtrl',
            size: 'lg',
            resolve: {
                round: function() {
                    return round;
                }
            }
        });
        $scope.cancel();
    };

    // @legend, @type can be null
    $scope.popProp = function (module_info, legend, type) {
        var round_max = $scope.page.app_fcty.round_max;
        var resolve_opts = {
            param_key: function() {
                return module_info.param_key;
            },
            round: function () {
                return $scope.page.round;
            },
            legend: function () {
                return legend;
            },
            type: function() {
                return type == null ? null : $scope.page.type2str[type];
            }
        };

        if (round_max == $scope.page.round) {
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
    
    $scope.sort = function(legend) {
        $scope.page.predicate = legend;
        $scope.page.reverse = !$scope.page.reverse;
    };

    $scope.sortTy = function(ty) {
        $scope.page.predicate = ty;
        $scope.page.reverse = !$scope.page.reverse;
    };

    $scope.cssA = function(val) {
        var css = "cursor: pointer;";
        if (val == 0) {
            css = "text-decoration: none; color: black;";
        }
        return css;
    };

    $scope.$watch( function($scope) { return $scope.page.app_fcty.auto_refresh; },  
                   function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.page.app_fcty.auto_refresh = newVal; $scope.init(); } });                      

}]);