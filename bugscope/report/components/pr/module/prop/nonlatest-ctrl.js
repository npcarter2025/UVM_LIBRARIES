var app = angular.module('WgApp');

app.controller('PrModulePropNonlatestCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    'utilFcty',
    '$modal',
    '$modalInstance',
    'param_key',
    'round',
    'legend',
    'type',

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        utilFcty,
        $modal,
        $modalInstance,
        param_key,
        round,
        legend,
        type
    ){

    $scope.page = {
        app_fcty: appFcty,
        param_key: param_key,
        round: round,
        legend: legend,
        type: type,
        module: '',
        param_val: '',

        sel_ticks: [],
        sel_tick: '',

        legends: [],
        
        types: [],  // property types, 't0', 't1', etc
        type2str: {},
        
        domains: {},
        domains_length: 0,

        search_input: '',
        search_key: '',
        search_info: '(All Properties)',

        props_all: [],
        props_filtered: [],
        props_shown: [],

        filter_type: [],
        filter_result_type: [],
        filter_classification: [
            { name: "Assert",        selected: true },
            { name: "Cover",         selected: true },
            { name: "Unclassified",  selected: true }
        ],
        filter_result_classification: [],
        filter_severity: [
            { name: "High",          selected: true },
            { name: "Low",           selected: true },
            { name: "Ignore",        selected: true },
            { name: "--",       selected: true }
        ],
        filter_result_severity: [],
        filter_level: [],
        filter_result_level: [],
        filter_domain: [],
        filter_result_domain: [],
        filter_legend: [],
        filter_result_legend: []
    };

    $scope.cancel = function () {
        $modalInstance.dismiss('cancel');
    };

    $scope.internalInitInitialize = function() {
        $scope.page.sel_ticks = [];
        $scope.page.legends = [];
        $scope.page.types = [];
        $scope.page.type2str = {};
        $scope.page.domains = {};
        $scope.page.domains_length = 0;
        $scope.page.search_input = '';
        $scope.page.search_key = '';
        $scope.page.search_info = '(All Properties)';

        $scope.page.props_all = [];
        $scope.page.props_filtered = [];
        $scope.page.props_shown = [];

        $scope.page.filter_level = [];
        $scope.page.filter_domain = [];
        $scope.page.filter_legend = [];
        $scope.page.filter_type = [];
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_plotProp", [
                $scope.page.param_key, 
                $scope.page.round, 
                $scope.page.app_fcty.lv_sel0,
                $scope.page.app_fcty.lv_sel1,
                $scope.page.app_fcty.lv_sel2,
            ]);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                $scope.page.module = jQuery(xml).find("module").attr("name");
                $scope.page.param_val = jQuery(xml).find("module").attr("param_val");
                if ($scope.page.param_val == "null") $scope.page.param_val = "-";

                jQuery(xml).find("rounds").find("valid").each(function () {
                    if (parseInt(jQuery(this).attr("round")) == $scope.page.round) {
                        $scope.page.sel_tick = jQuery(this).attr("sel_ticks");
                    }
                    $scope.page.sel_ticks.push({
                        round: jQuery(this).attr("round"),
                        sel_ticks: jQuery(this).attr("sel_ticks")
                    });
                });

                var type2cnt = {};
                jQuery(xml).find("types").find("ty").each(function() {
                    var tag = jQuery(this).attr("tag");
                    $scope.page.types.push(tag);
                    $scope.page.type2str[tag] = jQuery(this).attr("str");
                    type2cnt[tag] = 0;
                });
                
                var idx = 1;
                var legend2cnt = {};
                var level2cnt = {};
                level2cnt["L0"] = 0; level2cnt["L1"] = 0; level2cnt["L2"] = 0;
                for (k in BugScope_ProgressiveLegends) {
                    legend2cnt[k] = 0;
                }
                jQuery(xml).find("prop").each(function() {
                    var prop_key       = jQuery(this).attr("prop_key");
                    var expr           = jQuery(this).attr("expr");
                    var expr_cov       = jQuery(this).attr("expr_cov");
                    var classification = jQuery(this).attr("classification");
                    var severity       = jQuery(this).attr("severity");
                    var comment        = jQuery(this).find("comment").text();
                    var legend         = jQuery(this).attr("legend");
                    var clk            = jQuery(this).attr("clock");
                    var rst            = jQuery(this).attr("reset");
                    var lv             = jQuery(this).attr("lv");
                    var ty             = jQuery(this).attr("ty");
                    var idx_bg_color   = BugScope_ProgressiveLegends[legend][0];
                    legend2cnt[legend]++;
                    level2cnt[lv]++;
                    type2cnt[ty]++;
                    var domain = 0;
                    if ((clk + " " + rst) in $scope.page.domains) {
                        domain = $scope.page.domains[(clk + " " + rst)];
                    } else {
                        domain = ++$scope.page.domains_length
                        $scope.page.domains[(clk + " " + rst)] = domain;
                    }
                    $scope.page.props_all.push({
                        idx: idx++,
                        idx_bg_color: idx_bg_color,
                        prop_key: prop_key,
                        expr: expr,
                        expr_cov: expr_cov,
                        expr_shown: (classification == "Cover") ? expr_cov : expr,
                        classification: classification,
                        severity: severity == "Unknown" ? "--" : severity,
                        comment: comment,
                        legend: legend,
                        clk: clk,
                        rst: rst,
                        domain: domain,
                        lv: lv,
                        ty: ty
                    });
                });

                // initial filter: legends
                for (k in BugScope_ProgressiveLegends) {
                    $scope.page.legends.push({name: k, color: BugScope_ProgressiveLegends[k][0]});
                }
                for (k in $scope.page.legends) {
                    $scope.page.filter_legend.push({
                        name: $scope.page.legends[k].name,
                        color: "<span class='multiSelect' style='border: 1px solid; width: 10px; height: 10px; background: " + $scope.page.legends[k].color + ";'></span>",
                        count: "(" + legend2cnt[$scope.page.legends[k].name] + ")",
                        selected: $scope.page.legend == null || ($scope.page.legends[k].name == $scope.page.legend)
                    });
                }
                // initial filter: types
                for (k in $scope.page.types) {
                    $scope.page.filter_type.push({
                        name: $scope.page.types[k],
                        count: "(" + type2cnt[$scope.page.types[k]] + ")",
                        type: $scope.page.type2str[$scope.page.types[k]],
                        selected: $scope.page.type == null || ($scope.page.type2str[$scope.page.types[k]] == $scope.page.type)
                    });
                }
                // initial filter: domains
                for (k in $scope.page.domains) {
                    $scope.page.filter_domain.push({
                        name: $scope.page.domains[k],
                        domain: "( " + k + " )",
                        selected: true
                    });
                }
                // initial filter: levels
                if ($scope.page.app_fcty.lv_sel0) {
                    $scope.page.filter_level.push({ name: "L0", count: "(" + level2cnt["L0"] + ")", selected: true });
                }
                if ($scope.page.app_fcty.lv_sel1) {
                    $scope.page.filter_level.push({ name: "L1", count: "(" + level2cnt["L1"] + ")", selected: true });
                }
                if ($scope.page.app_fcty.lv_sel2) {
                    $scope.page.filter_level.push({ name: "L2", count: "(" + level2cnt["L2"] + ")", selected: true });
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

        var filter_classification_selected = [];
        var filter_severity_selected       = [];
        var filter_level_selected          = [];
        var filter_domain_selected         = [];
        var filter_legend_selected         = [];
        var filter_type_selected           = [];
        for (idx in $scope.page.filter_result_classification) { filter_classification_selected.push($scope.page.filter_result_classification[idx].name); }
        for (idx in $scope.page.filter_result_severity      ) { filter_severity_selected.      push($scope.page.filter_result_severity[idx]      .name); }
        for (idx in $scope.page.filter_result_level         ) { filter_level_selected.         push($scope.page.filter_result_level[idx]         .name); }
        for (idx in $scope.page.filter_result_domain        ) { filter_domain_selected.        push($scope.page.filter_result_domain[idx]        .name); }
        for (idx in $scope.page.filter_result_legend        ) { filter_legend_selected.        push($scope.page.filter_result_legend[idx]        .name); }
        for (idx in $scope.page.filter_result_type          ) { filter_type_selected.          push($scope.page.filter_result_type[idx]          .name); }

        for (var i = 0; i < $scope.page.props_all.length; i++) {
            var prop = $scope.page.props_all[i];                   
            if (
                   ( wildcardMatch($scope.page.search_key).test(prop.expr_shown) ) &&
                   ( jQuery.inArray(prop.classification, filter_classification_selected) != -1 ) &&
                   ( jQuery.inArray(prop.severity, filter_severity_selected) != -1 ) &&
                   ( jQuery.inArray(prop.lv, filter_level_selected) != -1 ) &&
                   ( jQuery.inArray(prop.domain, filter_domain_selected) != -1 ) &&
                   ( jQuery.inArray(prop.legend, filter_legend_selected) != -1 ) &&
                   ( jQuery.inArray(prop.ty, filter_type_selected) != -1 )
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

        for (idx in $scope.page.filter_classification) { $scope.page.filter_classification[idx].selected = true; }
        for (idx in $scope.page.filter_severity)       { $scope.page.filter_severity[idx].selected = true;       }
        for (idx in $scope.page.filter_domain)         { $scope.page.filter_domain[idx].selected = true;         }
        for (idx in $scope.page.filter_legend)         { $scope.page.filter_legend[idx].selected = true;         }
        for (idx in $scope.page.filter_type)           { $scope.page.filter_type[idx].selected = true;           }
        for (idx in $scope.page.filter_level)          { $scope.page.filter_level[idx].selected = true;          }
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


    $scope.sel = function (round) {
        if (round == $scope.page.round) { return; }
        var round_max = $scope.page.app_fcty.round_max;

        var resolve_opts = {
            param_key: function() {
                return param_key;
            },
            round: function () {
                return round;
            },
            legend: function () {
                return legend;
            },
            type: function () {
                return type;
            } 
        };


        if (round_max == round) {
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
        $scope.cancel();
    };

    $scope.showDescription = function(idx_in_props_all) {
        var resolve_opts = {
            param_key: function() {
                return param_key;
            },
            round: function () {
                return round;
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

    $scope.init();

    $scope.$watch( function($scope) { return $scope.page.filter_result_legend;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

    $scope.$watch( function($scope) { return $scope.page.filter_result_type;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

    $scope.$watch( function($scope) { return $scope.page.filter_result_level ;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

    $scope.$watch( function($scope) { return $scope.page.filter_result_domain;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

    $scope.$watch( function($scope) { return $scope.page.filter_result_classification; }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

    $scope.$watch( function($scope) { return $scope.page.filter_result_severity;       }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

}]);