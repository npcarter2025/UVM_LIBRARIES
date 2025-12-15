var app = angular.module('WgApp');

app.controller('PrSummaryCodeCovCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    '$modal',
    '$modalInstance',
    'round',

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        $modal,
        $modalInstance,
        round
    ){

    $scope.page = {
        app_fcty: appFcty,
        round: round,
        predicate: "idx",
        reverse: false,

        types: [{name: 'COVERED'}, {name: 'UNCOVERED'}, {name: 'UNREACHABLE'}],
        summary_of_curr: {},
        summary_of_accu: {},
        modules: [],
        sel_ticks: [],
        sel_tick: ""
    };

    $scope.cancel = function () {
        $modalInstance.dismiss('cancel');
    };

    $scope.internalInitInitialize = function() {
        $scope.page.summary_of_curr['ptc']         = 0;
        $scope.page.summary_of_curr['COVERED']     = 0;
        $scope.page.summary_of_curr['UNCOVERED']   = 0;
        $scope.page.summary_of_curr['UNREACHABLE'] = 0;
        $scope.page.summary_of_accu['ptc']         = 0;
        $scope.page.summary_of_accu['COVERED']     = 0;
        $scope.page.summary_of_accu['UNCOVERED']   = 0;
        $scope.page.summary_of_accu['UNREACHABLE'] = 0;
        $scope.page.modules   = [];
        $scope.page.sel_ticks = [];
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_ccPropSummary", [$scope.page.round]);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                jQuery(xml).find("rounds").find("valid").each(function () {
                    if (parseInt(jQuery(this).attr("round")) == $scope.page.round) {
                        $scope.page.sel_tick = jQuery(this).attr("sel_ticks");
                    }
                    $scope.page.sel_ticks.push({
                        round: jQuery(this).attr("round"),
                        sel_ticks: jQuery(this).attr("sel_ticks")
                    });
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
                    
                    var curr_pct = jQuery(this).children("curr").attr("percentage");
                    var accu_pct = jQuery(this).children("accu").attr("percentage");
                    module_info['curr_ptc'] = (curr_pct == 'null') ? '' : parseFloat(curr_pct);
                    module_info['accu_ptc'] = (accu_pct == 'null') ? '' : parseFloat(accu_pct);

                    var curr = {};
                    var accu = {};
                    for (var k in $scope.page.types) {
                        var n = $scope.page.types[k].name;
                        var curr_n = jQuery(this).children("curr").attr(n);
                        var accu_n = jQuery(this).children("accu").attr(n);
                        curr[n] = (curr_n == 'null') ? '' : parseInt(curr_n); if (curr_n != 'null') { $scope.page.summary_of_curr[n] += parseInt(curr_n); }
                        accu[n] = (accu_n == 'null') ? '' : parseInt(accu_n); if (accu_n != 'null') { $scope.page.summary_of_accu[n] += parseInt(accu_n); }
                    }
                    module_info['curr'] = curr;
                    module_info['accu'] = accu;
                    $scope.page.modules.push(module_info);
                });
                
                if ( $scope.page.summary_of_curr['COVERED'] + $scope.page.summary_of_curr['UNCOVERED'] ) {
                    $scope.page.summary_of_curr['ptc'] = ($scope.page.summary_of_curr['COVERED'] / ( $scope.page.summary_of_curr['COVERED'] + $scope.page.summary_of_curr['UNCOVERED'] ) * 100).toFixed(2);
                }
                if ( $scope.page.summary_of_accu['COVERED'] + $scope.page.summary_of_accu['UNCOVERED'] ) {
                    $scope.page.summary_of_accu['ptc'] = ($scope.page.summary_of_accu['COVERED'] / ( $scope.page.summary_of_accu['COVERED'] + $scope.page.summary_of_accu['UNCOVERED'] ) * 100).toFixed(2);
                }
            } else {
                // XML_PARSE_ERROR
            }
        }
        else {
            // RPC_CALL_ERROR
        }
    };

    $scope.moduleInfo = function (module_info, cc_ty, prop_ty) {
        return module_info[cc_ty][prop_ty];
    };

    $scope.sort_ty = function(cc_ty, prop_ty) {
        $scope.page.predicate = cc_ty + "." + prop_ty;
        $scope.page.reverse = !$scope.page.reverse;
    };
    
    $scope.sort_ptc = function(ty) {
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

    $scope.sel = function (round) {
        if (round == $scope.page.round) { return; }
        $modal.open({
            templateUrl: 'components/pr/summary/cc/ccSummary.html',
            controller: 'PrSummaryCodeCovCtrl',
            size: 'lg',
            resolve: {
                round: function() {
                    return round;
                }
            }
        });
        $scope.cancel();
    };

    $scope.popCcProp = function (module_info, cc_ty, prop_ty) {
        $modal.open({
            templateUrl: 'components/pr/module/cc/cc.html',
            controller: 'PrModuleCodeCovCtrl',
            size: 'lg',
            resolve: {
                param_key: function() {
                    return module_info.param_key;
                },
                round: function() {
                    return $scope.page.round;
                },
                cc_type: function() {
                    return cc_ty;
                },
                prop_type: function() {
                    return prop_ty;
                }
            }
        });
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

}]);