// written by tian@atrenta.com
angular.module('ui.fixedhead', [])
.directive('uiFixedhead', function ($window) {
    return function(scope, elm, attr) {

        scope.$watch( function(scope) { 
                var ret = angular.element("#foot_row").width() - angular.element("#head_row").width();
                return ret;
            },  
            function(newVal, oldVal, scope) {
                if (newVal != 0) {
                    angular.element("#head_col_01").width(angular.element("#foot_col_01").width());
                    angular.element("#head_col_02").width(angular.element("#foot_col_02").width());
                    angular.element("#head_col_03").width(angular.element("#foot_col_03").width());
                    angular.element("#head_col_04").width(angular.element("#foot_col_04").width());
                    angular.element("#head_col_05").width(angular.element("#foot_col_05").width());
                    angular.element("#head_col_06").width(angular.element("#foot_col_06").width());
                    angular.element("#head_col_07").width(angular.element("#foot_col_07").width());
                    angular.element("#head_col_08").width(angular.element("#foot_col_08").width());
                    angular.element("#head_col_09").width(angular.element("#foot_col_09").width());
                    angular.element("#head_col_10").width(angular.element("#foot_col_10").width());
                    angular.element("#head_col_11").width(angular.element("#foot_col_11").width());
                    angular.element("#head_col_12").width(angular.element("#foot_col_12").width());
                } 
        });
    };
});

/* use case
<div ui-fixedhead> </div>
*/