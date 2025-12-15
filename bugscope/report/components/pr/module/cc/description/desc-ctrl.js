var app = angular.module('WgApp');

app.controller('PrModuleCodeCovDescCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    '$modalInstance',
    'param_key',
    'round',
    'prop',

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        $modalInstance,
        param_key,
        round,
        prop
    ){

    $scope.page = {
        app_fcty: appFcty,
        param_key: param_key,
        round: round,
        prop: prop,
        description: ''
    };

    $scope.cancel = function () {
        $modalInstance.dismiss('cancel');
    };

    $scope.internalInitInitialize = function() {
        // no refresh action in this page, so nothing to do here
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_ccDescription", [
                $scope.page.prop.prop_key,
                $scope.page.param_key,
                $scope.page.prop.clk,
                $scope.page.prop.rst,
                $scope.page.round
            ]);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                $scope.page.description = jQuery(xml).find("description").text();
                var arr = $scope.page.description.match(/\/.*\)/g) || [""];
                if (arr != "") {
                    for (var i = 0; i < arr.length; i++) {
                        var rs = arr[i].split('(');
                        var file = rs[0];
                        var line = rs[1].split(')')[0];
                        var replace_str = "<a ng-click='openRtl(\"" + file + "\", \"" + line + "\")' style='cursor: pointer;' title='open RTL'>" + arr[i] + "</a>";
                        $scope.page.description = $scope.page.description.replace(arr[i], replace_str);
                    }
                }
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

    $scope.init();

    $scope.openRtl = function(file, line) {
        rpcFcty.sync("rpc_utilOpenFile", [file, line]);
    };    
}]);