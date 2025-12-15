var app = angular.module('WgApp');

app.controller('PrModuleCoverageHitsCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    '$modal',
    '$modalInstance',
    'module',

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        $modal,
        $modalInstance,
        module
    ){

    $scope.page = {
        app_fcty: appFcty,
        module: module,

        hits_min: 65536,
        hits_max: 0,
        hits_input_min: 0,
        hits_input_max: 0,

        params: {},
        params_length: 0,

        domains: {},
        domains_length: 0,

        search_input: '',
        search_key: '',
        search_info: '(All Properties)',

        props_all: [],
        props_filtered: [],
        props_shown: [],

        filter_level: [],
        filter_result_level: [],
        filter_param: [],
        filter_result_param: [],
        filter_domain: [],
        filter_result_domain: [],

    };

    $scope.cancel = function () {
        $modalInstance.dismiss('cancel');
    };

    $scope.internalInitInitialize = function() {
        $scope.page.hits_min = 65536;
        $scope.page.hits_max = 0;
        $scope.page.hits_input_min = 0;
        $scope.page.hits_input_max = 0;
        $scope.page.params = {};
        $scope.page.params_length = 0;
        $scope.page.domains = {};
        $scope.page.domains_length = 0;
        $scope.page.search_input = '';
        $scope.page.search_key = '';
        $scope.page.search_info = '(All Properties)';

        $scope.page.props_all = [];
        $scope.page.props_filtered = [];
        $scope.page.props_shown = [];

        $scope.page.filter_level = [];
        $scope.page.filter_param = [];
        $scope.page.filter_domain = [];
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_mc_getXml_covHits", [$scope.page.module]);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                var param_idx = 0;
                var param2cnt = {};
                var level2cnt = {};
                level2cnt["L0"] = 0; level2cnt["L1"] = 0; level2cnt["L2"] = 0;

                jQuery(xml).find("param").each(function() {
                    var param_key = jQuery(this).attr("param_key");
                    var param_val = jQuery(this).attr("param_val");
                    var p_str = "P" + param_idx; // P0, P1, P2, etc
                    $scope.page.params[p_str] = param_val;

                    var prop_cnt_in_each_param = 0;
                    jQuery(this).find("prop").each(function() {
                        prop_cnt_in_each_param++;
                        var prop_key       = jQuery(this).attr("prop_key");
                        var expr           = jQuery(this).attr("expr");
                        var clk            = jQuery(this).attr("clock");
                        var rst            = jQuery(this).attr("reset");
                        var lv             = jQuery(this).attr("lv");
                        var hits           = parseInt(jQuery(this).attr("hits"));
                        $scope.page.hits_min = hits < $scope.page.hits_min ? hits : $scope.page.hits_min;
                        $scope.page.hits_max = hits > $scope.page.hits_max ? hits : $scope.page.hits_max;
                        level2cnt[lv]++;
                        var domain = 0;
                        if ((clk + " " + rst) in $scope.page.domains) {
                            domain = $scope.page.domains[(clk + " " + rst)];
                        } else {
                            domain = ++$scope.page.domains_length
                            $scope.page.domains[(clk + " " + rst)] = domain;
                        }
                        $scope.page.props_all.push({
                            prop_key: prop_key,
                            param_key: param_key,
                            expr: expr,
                            expr_shown: expr,
                            clk: clk,
                            rst: rst,
                            domain: domain,
                            param: p_str,
                            hits: hits,
                            lv: lv
                        });
                    });

                    param2cnt[p_str] = prop_cnt_in_each_param;
                    param_idx++;
                });

                $scope.page.hits_input_min = $scope.page.hits_min;
                $scope.page.hits_input_max = $scope.page.hits_max;

                $scope.page.props_all.sort(function(a, b) {
                    return a.hits - b.hits;
                });
                // initial filter: domains
                for (k in $scope.page.domains) {
                    $scope.page.filter_domain.push({
                        name: $scope.page.domains[k],
                        domain: "( " + k + " )",
                        selected: true
                    });
                }
                // initial filter: levels
                $scope.page.filter_level.push({ name: "L0", count: "(" + level2cnt["L0"] + ")", selected: true });
                $scope.page.filter_level.push({ name: "L1", count: "(" + level2cnt["L1"] + ")", selected: true });
                $scope.page.filter_level.push({ name: "L2", count: "(" + level2cnt["L2"] + ")", selected: true });
                // initial filter: params
                for (k in $scope.page.params) {
                    $scope.page.filter_param.push({
                        name: k,
                        param: $scope.page.params[k],
                        count: "(" + param2cnt[k] + ")",
                        selected: true
                    });
                }
                // do filter
                $scope.doFilter();
            } else {
                // XML_PARSE_ERROR
            }
        }
        else {
            // RPC_CALL_ERROR
        }
    };

    $scope.loadMore = function() {
        for (var i = 0; i < 50 && $scope.page.props_shown.length < $scope.page.props_filtered.length; i++) {
            $scope.page.props_shown.push($scope.page.props_filtered[$scope.page.props_shown.length]);
        };
    };

    $scope.doFilter = function() {

        function wildcardMatch (origin) {
            if (origin == "") origin = "*";
            var specialChars = "\\^$*+?.()|{}[]";
            var regexChars = ["^"];
            for (var i = 0; i < origin.length; ++i) {
                var c = origin.charAt(i);
                switch (c) {
                    case '?':
                        regexChars.push(".");
                        break;
                    case '*':
                        regexChars.push(".*");
                        break;
                    default:
                        if (specialChars.indexOf(c) >= 0) {
                            regexChars.push("\\");
                        }
                        regexChars.push(c);
                }
            }
            regexChars.push("$");
            return new RegExp(regexChars.join(""));
        }
        
        $scope.page.props_filtered = [];
        $scope.page.props_shown = [];

        var filter_level_selected          = [];
        var filter_param_selected          = [];
        var filter_domain_selected         = [];
        for (idx in $scope.page.filter_result_level         ) { filter_level_selected.         push($scope.page.filter_result_level[idx]         .name); }
        for (idx in $scope.page.filter_result_param         ) { filter_param_selected.         push($scope.page.filter_result_param[idx]         .name); }
        for (idx in $scope.page.filter_result_domain        ) { filter_domain_selected.        push($scope.page.filter_result_domain[idx]        .name); }

        for (var i = 0; i < $scope.page.props_all.length; i++) {
            var prop = $scope.page.props_all[i];                   
            if (
                   ( wildcardMatch($scope.page.search_key).test(prop.expr_shown) ) &&
                   ( jQuery.inArray(prop.lv, filter_level_selected) != -1 ) &&
                   ( jQuery.inArray(prop.domain, filter_domain_selected) != -1 ) &&
                   ( jQuery.inArray(prop.param, filter_param_selected) != -1 ) &&
                   ( prop.hits >= $scope.page.hits_input_min ) && ( prop.hits <= $scope.page.hits_input_max )
                ) {
                $scope.page.props_filtered.push(i);
            }
        };

        // init props_shown
        for (var i = 0; i < 25 && i < $scope.page.props_filtered.length; i++) {
            $scope.page.props_shown.push($scope.page.props_filtered[i]);
        };
    };

    $scope.search = function () {
        $scope.page.search_key = $scope.page.search_input;
        if ($scope.page.search_key == "") {
            $scope.page.search_info = "(All Properties)";
        } else {
            $scope.page.search_info = "(Results based on search keyword: '" + $scope.page.search_key + "')";
        }
        $scope.doFilter();
    };

    $scope.resetFilters = function () {
        $scope.page.search_input = "";
        $scope.page.search_key = "";
        $scope.page.search_info = "(All Properties)";

        $scope.page.hits_input_min = $scope.page.hits_min;
        $scope.page.hits_input_max = $scope.page.hits_max;

        for (idx in $scope.page.filter_domain)         { $scope.page.filter_domain[idx].selected = true;       }
        for (idx in $scope.page.filter_param)          { $scope.page.filter_param[idx].selected = true;        }
        for (idx in $scope.page.filter_level)          { $scope.page.filter_level[idx].selected = true;        }
        $scope.doFilter();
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

    $scope.showDescription = function(idx_in_props_all) {
        var resolve_opts = {
            param_key: function() {
                return $scope.page.props_all[idx_in_props_all].param_key;
            },
            round: function () {
                return $scope.page.app_fcty.round_max; // For the latest round
            },
            prop: function() {
                return $scope.page.props_all[idx_in_props_all];
            }
        };
        $modal.open({
            templateUrl: 'components/pr/module/prop/description/desc.html',
            controller: 'PrModulePropDescCtrl',
            size: 'lg',
            resolve: resolve_opts
        });
    }

    $scope.showHits = function(idx_in_props_all) {
        var resolve_opts = {
            param_key: function() {
                return $scope.page.props_all[idx_in_props_all].param_key;
            },
            round: function () {
                return $scope.page.app_fcty.round_max; // For the latest round
            },
            prop: function() {
                return $scope.page.props_all[idx_in_props_all];
            }
        };
        $modal.open({
            templateUrl: 'components/pr/complexity/coverageHits/hits/hits.html',
            controller: 'PrModulePropHitsCtrl',
            size: 'lg',
            resolve: resolve_opts
        });
    }

    $scope.cssA = function(val) {
        var css = "cursor: pointer;";
        if (val == 0) {
            css = "text-decoration: none; color: black;";
        }
        return css;
    };

    $scope.init();

    $scope.$watch( function($scope) { return $scope.page.filter_result_level ;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);
    $scope.$watch( function($scope) { return $scope.page.filter_result_domain;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);
    $scope.$watch( function($scope) { return $scope.page.filter_result_param;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);
    $scope.$watch( function($scope) { return $scope.page.hits_input_min ;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);
    $scope.$watch( function($scope) { return $scope.page.hits_input_max ;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

}]);