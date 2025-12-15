var app = angular.module('WgApp');

app.controller('PrModulePropSvaCtrl', [
    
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
        sva: ''
    };

    $scope.cancel = function () {
        $modalInstance.dismiss('cancel');
    };

    $scope.internalInitInitialize = function() {
        // no refresh action in this page, so nothing to do here
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_sva", [
                $scope.page.prop.prop_key,
                $scope.page.param_key,
                $scope.page.prop.clk,
                $scope.page.prop.rst,
                $scope.page.round,
                $scope.page.prop.classification
            ]);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                $scope.page.sva = jQuery(xml).find("sva").text();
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
    
}]);