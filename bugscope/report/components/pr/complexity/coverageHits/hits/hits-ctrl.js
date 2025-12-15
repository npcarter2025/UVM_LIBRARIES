var app = angular.module('WgApp');

app.controller('PrModulePropHitsCtrl', [
    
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

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_description", [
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
                var arr = $scope.page.description.match(/- \/.*ndb/g) || [""];
                if (arr != "") { // Def Code
                    $scope.page.description = "";
                    jQuery.unique(arr.sort());
                    for (var i = 0; i < arr.length; i++) {
                        $scope.page.description += arr[i] + " <br/>";
                    }
                } else {
                    // Should not run to this condition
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