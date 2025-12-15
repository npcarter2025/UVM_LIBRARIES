var app = angular.module('WgApp');

app.controller('PrModuleCodeCovCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    '$modal',
    '$modalInstance',
    'param_key',
    'round',
    'cc_type',      // curr | accu
    'prop_type',    // COVERED | UNCOVERED | UNREACHABLE

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        $modal,
        $modalInstance,
        param_key,
        round,
        cc_type,
        prop_type
    ){

    $scope.page = {
        app_fcty: appFcty,
        
        param_key: param_key,
        round: round,
        cc_type: cc_type,
        cc_type_title: "",
        prop_type: prop_type,

        module: "",
        param_val: "",
        rtl_file: "",

        props_all: [],
        props_filtered: [],
        props_shown: [],

        sel_ticks: [],
        sel_tick: '', 

        domains: {},
        domains_length: 0,

        search_input: '',
        search_key: '',
        search_info: '(All Properties)',        

        filter_type: [
            { name: "COVERED",      selected: true },
            { name: "UNCOVERED",    selected: true },
            { name: "UNREACHABLE",  selected: true }
        ],
        filter_result_type: [],
        filter_domain: [],
        filter_result_domain: []
    };

    $scope.cancel = function () {
        $modalInstance.dismiss('cancel');
    };

    $scope.internalInitInitialize = function() {
        if ($scope.page.prop_type != '') {
            $scope.page.filter_type = [
                { name: "COVERED",      selected: ("COVERED" == $scope.page.prop_type) },
                { name: "UNCOVERED",    selected: ("UNCOVERED" == $scope.page.prop_type) },
                { name: "UNREACHABLE",  selected: ("UNREACHABLE" == $scope.page.prop_type) }
            ];
        }

        $scope.page.sel_ticks = [];
        
        $scope.page.domains = {};
        $scope.page.domains_length = 0;

        $scope.page.search_input = '';
        $scope.page.search_key = '';
        $scope.page.search_info = '(All Properties)';

        $scope.page.props_all = [];
        $scope.page.props_filtered = [];
        $scope.page.props_shown = [];

        $scope.page.filter_domain = [];
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = null;
        if ($scope.page.cc_type == "curr") {
            rpc_ret = rpcFcty.sync("rpc_pr_getXml_ccPropCurr", [$scope.page.param_key, $scope.page.round]);
            $scope.page.cc_type_title = "Current Coverage";
        } else if ($scope.page.cc_type == "accu") {
            rpc_ret = rpcFcty.sync("rpc_pr_getXml_ccPropAccu", [$scope.page.param_key, $scope.page.round]);
            $scope.page.cc_type_title = "Accumulated Coverage";
        }
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                $scope.page.module    = jQuery(xml).find("module").attr("name");
                $scope.page.param_val = jQuery(xml).find("module").attr("param_val");
                if ($scope.page.param_val == "null") $scope.page.param_val = "-";
                $scope.page.rtl_file  = jQuery(xml).find("module").attr("rtl_file");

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
                jQuery(xml).find("prop").each(function() {
                    var prop_key       = jQuery(this).attr("prop_key");
                    var expr           = jQuery(this).attr("expr");
                    var clk            = jQuery(this).attr("clock");
                    var rst            = jQuery(this).attr("reset");
                    var type           = jQuery(this).attr("type");
                    var location       = jQuery(this).attr("location");
                    var domain = 0;
                    if ((clk + " " + rst) in $scope.page.domains) {
                        domain = $scope.page.domains[(clk + " " + rst)];
                    } else {
                        domain = ++$scope.page.domains_length
                        $scope.page.domains[(clk + " " + rst)] = domain;
                    }
                    $scope.page.props_all.push({
                        idx: idx++,
                        prop_key: prop_key,
                        expr_shown: expr,   // use [key: expr_shown], bcz description.logic
                        clk: clk,
                        rst: rst,
                        domain: domain,
                        type: type,
                        location: location
                    });
                });

                // initial filter: domains
                for (k in $scope.page.domains) {
                    $scope.page.filter_domain.push({
                        name: $scope.page.domains[k],
                        domain: "( " + k + " )",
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
        $scope.page.props_shown    = [];

        var filter_domain_selected = [];
        var filter_type_selected   = [];
        for (idx in $scope.page.filter_result_domain ) { filter_domain_selected.push($scope.page.filter_result_domain[idx].name); }
        for (idx in $scope.page.filter_result_type   ) { filter_type_selected.  push($scope.page.filter_result_type[idx]  .name); }

        for (var i = 0; i < $scope.page.props_all.length; i++) {
            var prop = $scope.page.props_all[i];
            if (
                   ( wildcardMatch($scope.page.search_key).test(prop.expr_shown) ) &&
                   ( jQuery.inArray(prop.domain, filter_domain_selected) != -1 ) &&
                   ( jQuery.inArray(prop.type,   filter_type_selected  ) != -1 )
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

        for (idx in $scope.page.filter_domain) { $scope.page.filter_domain[idx].selected = true; }
        for (idx in $scope.page.filter_type  ) { $scope.page.filter_type[idx].selected   = true; }
        $scope.doFilter();
    };

    $scope.sel = function (round) {
        if (round == $scope.page.round) { return; }
        $modal.open({
            templateUrl: 'components/pr/module/cc/cc.html',
            controller: 'PrModuleCodeCovCtrl',
            size: 'lg',
            resolve: {
                param_key: function() {
                    return $scope.page.param_key;
                },
                round: function() {
                    return round;
                },
                cc_type: function() {
                    return $scope.page.cc_type;
                },
                prop_type: function() {
                    return $scope.page.prop_type;
                }
            }
        });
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
            templateUrl: 'components/pr/module/cc/description/desc.html',
            controller: 'PrModuleCodeCovDescCtrl',
            size: 'lg',
            resolve: resolve_opts
        });
    }

    $scope.init();


    $scope.$watch( function($scope) { return $scope.page.filter_result_type ;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

    $scope.$watch( function($scope) { return $scope.page.filter_result_domain;         }, 
        function(newVal, oldVal, $scope) { if (newVal != oldVal) { $scope.doFilter(); } }, true);

}]);