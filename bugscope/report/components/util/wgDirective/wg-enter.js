var app = angular.module('WgApp');

app.directive('wgEnter', function(){
    return {
        link: function($scope, iElm, iAttrs, controller) {
            iElm.bind("keydown keypress", function (event) {
                if(event.which === 13) {
                    $scope.$apply(function (){
                        $scope.$eval(iAttrs.wgEnter);
                    });
                    event.preventDefault();
                }
            });
        }
    };
});


app.directive('wgNumberOnly', function(){
    return {
        link: function($scope, iElm, iAttrs, controller) {
            iElm.bind("keydown", function (event) {
                k = event.which;
                if ( k >= 48 && k <= 57  ||                       // 0-9
                     k == 46 || k == 8   || k == 35 || k == 36 || // backspace, delete, home, end
                     k >= 37 && k <= 40  ||                       // arrow
                     k >= 96 && k <= 105 ) {                      // 0-9 
                    return true;
                }
                return false;
            });
        }
    };
});
