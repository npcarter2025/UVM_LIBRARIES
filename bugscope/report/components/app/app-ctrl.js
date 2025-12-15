var app = angular.module('WgApp');

app.controller('AppCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    '$interval',
    '$location',
    '$window',
    'appFcty',
    'rpcFcty',
    'xmlFcty',

    function(
        $scope,
        $q,
        $timeout,
        $interval,
        $location,
        $window,
        appFcty,
        rpcFcty,
        xmlFcty
    ){

    $scope.page = {
        app_fcty: appFcty,
        title: '',
        svr_busy_msg: 'Server has no respond. Please check and restart bugscope_gui in remote server with same port if it is down. Waiting for refresh...'
    };

    $scope.internalInitInitialize = function() {
        $scope.page.title = '';
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_pageInfo", []);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                $scope.page.title = jQuery(xml).find("page").attr("title");
                $scope.page.app_fcty.round_max = parseInt(jQuery(xml).find("round").attr("max"));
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

    $scope.updateRoundMax = function () {
        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_pageInfo", []);
        if (rpc_ret != null && rpc_ret != "__ERROR_SVR_DOWN__") {
            $scope.page.app_fcty.is_svr_ok = true;
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                $scope.page.app_fcty.round_max = parseInt(jQuery(xml).find("round").attr("max"));
            } else {
                // XML_PARSE_ERROR
            }
        }
        else {
            // RPC_CALL_ERROR
            $scope.page.app_fcty.is_svr_ok = false;
        }
    };
    $interval($scope.updateRoundMax, 5000);
    
    $scope.$watch( function($scope) { return $scope.page.app_fcty.round_max; },  
            function(newVal, oldVal, $scope) {
            if (newVal != oldVal) { 
                $scope.page.app_fcty.round_max = newVal;
                if (oldVal != -1) {   // ignore the first load of the page
                    $window.location.href = "http://" + $window.location.host + "/index.html";
                }
            } 
        });
}]);
