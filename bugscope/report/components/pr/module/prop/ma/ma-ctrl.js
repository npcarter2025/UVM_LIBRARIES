var app = angular.module('WgApp');

app.controller('PrModulePropMaCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    '$modalInstance',
    'appFcty',
    'rpcFcty',
    'xmlFcty',

    function(
        $scope,
        $q,
        $timeout,
        $modalInstance,
        appFcty,
        rpcFcty,
        xmlFcty
    ){

    $scope.modal_page = {
        app_fcty: appFcty,

        msg: '',
        ma: '',
        cmt: '',

        domain: '',
        domains: []

    };

    $scope.maCancel = function () {
        $modalInstance.dismiss('cancel');
    };

    $scope.maAdd = function () {
        if ($scope.modal_page.ma.trim() == "") {
            $scope.modal_page.msg = "Property cannot be empty!";
        } else {
            var $xml_root = $('<XMLDOC />');
            $xml_root.append($('<root />').attr("round", $scope.page.round));
            var arr = $scope.modal_page.domain.split(" ");
            var clk = arr[2];
            var rst = arr[3];
            if ( arr[4] != ")" ) {
                rst += " " + arr[4];
            }
            $xml_root.find('root').append(
                $("<prop />").attr("expr", $scope.modal_page.ma.trim())
                             .attr("classification", "Assert")
                             .attr("severity", "High")
                             .attr("lv", "L0")
                             .attr("ty", "manual")
                             .attr("clock", clk)
                             .attr("reset", rst)
                             .attr("param_key", $scope.page.param_key)
                             .append(
                                $("<comment />").text($scope.modal_page.cmt)
                                )
            );

            var xml_str = (new XMLSerializer()).serializeToString($xml_root[0]);
            var rpc_ret = rpcFcty.sync("rpc_pr_getXml_addMA", [xml_str]);
            if (rpc_ret != null) {
                var xml = xmlFcty.string2xml(rpc_ret);
                if (xml != null) {
                    var status = jQuery(xml).find("root").attr("ret");
                    if (status != "0") {
                        $scope.modal_page.msg = jQuery(xml).find("root").attr("msg");
                    } else {
                        $scope.page.app_fcty.auto_refresh = !$scope.page.app_fcty.auto_refresh;
                        $scope.initThenResetFiltersToShowMa();
                        $scope.maCancel();
                    }
                } else {
                    // XML_PARSE_ERROR
                }
            }
            else {
                // RPC_CALL_ERROR
            }
        }
    };

    $scope.modal_init = function() {
        for (k in $scope.page.domains) {
            $scope.modal_page.domains.push($scope.page.domains[k] + 
                " ( " + k + " ) "
                );
        }
        $scope.modal_page.domain = $scope.modal_page.domains[0];
    }

    $scope.modal_init();
    
    $scope.maSelDomain = function(d) {
        $scope.modal_page.domain = d;
    };

}]);


