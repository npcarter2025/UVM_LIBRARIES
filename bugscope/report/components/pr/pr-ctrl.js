var app = angular.module('WgApp');

app.controller('PrCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    'appFcty',
    'rpcFcty',
    'xmlFcty',
    '$stateParams',

    function(
        $scope,
        $q,
        $timeout,
        appFcty,
        rpcFcty,
        xmlFcty,
        $stateParams
    ){

    $scope.page = {
        app_fcty: appFcty,
        module: '',
        params: [],
        param_key_in_url: '',   // should be set in sub-scope
    };

    $scope.internalInitInitialize = function() {
        $scope.page.module = $stateParams.name;
        $scope.page.params = [];
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_paramsOfModule", [$scope.page.module]);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                var idx = 1;
                jQuery(xml).find("param").each(function () {
                    $scope.page.params.push (
                        {
                            txt : 'Parameterized-' + idx++,
                            key : jQuery(this).attr('key'),
                            val : jQuery(this).attr('val') == "null" ? "-" : jQuery(this).attr('val')
                        }
                    );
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

    $scope.font_size = function(p) {
        return p.key == $scope.page.param_key_in_url ? "16" : "10";
    }

    $scope.init();
    
}]);