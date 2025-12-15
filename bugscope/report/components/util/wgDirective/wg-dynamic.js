var app = angular.module('WgApp');

app.directive('wgDynamic', function($compile){
    return {
        restrict: 'A',
        replace: true,
        link: function($scope, iElm, iAttrs, controller) {
            $scope.$watch(iAttrs.wgDynamic, function() {
                iElm.html($scope.page.description);
                $compile(iElm.contents())($scope);
            });
        }
    };
});


