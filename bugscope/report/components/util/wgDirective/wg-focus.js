var app = angular.module('WgApp');

app.directive('wgFocus', function($timeout){
    return {
        link: function($scope, iElm, iAttrs, controller) {
            $timeout(function() { iElm.focus(); }, 500);    
        }
    };
});