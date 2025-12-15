var app = angular.module('WgApp');

app.controller('HomeCtrl', [
    
    '$scope', 
    '$q',
    '$timeout',
    '$interval',
    'appFcty',
    'rpcFcty',
    'xmlFcty',

    function(
        $scope,
        $q,
        $timeout,
        $interval,
        appFcty,
        rpcFcty,
        xmlFcty
    ){

    $scope.page = {
        app_fcty: appFcty,

        nav_modules: [],
        is_nav_collapsed: false,        // min/max the nav area
        is_nav_modules_changed: false,  // hide/show the tree area in nav, used to trigger 'nicescroll'
        
        tree_options: {
            "core" : {
                "themes" : {
                    "icons" : false
                }
            }
        }
    };

    $scope.internalInitInitialize = function() {
        $scope.page.nav_modules = [];
    };

    $scope.internalInitAsync = function(){
        $scope.internalInitInitialize();

        var rpc_ret = rpcFcty.sync("rpc_pr_getXml_navModules", []);
        if (rpc_ret != null) {
            var xml = xmlFcty.string2xml(rpc_ret);
            if (xml != null) {
                jQuery(xml).find("module").each(function() {
                    $scope.page.nav_modules.push({
                        name: jQuery(this).attr("name"),
                        param_key: jQuery(this).attr("param_key")
                    });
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

    $scope.init();

    $scope.$watch( 'page.nav_modules', function(newVal) { $scope.$emit('refresh_nav'); }, true);
}]);
