var app = angular.module('WgApp');

app.controller('PrModulePropCmtCtrl', [
    
    '$scope',
    '$modalInstance',
    'idx_in_props_all',

    function(
        $scope,
        $modalInstance,
        idx_in_props_all
    ){

    $scope.modal_page = {
        comment: $scope.page.props_all[idx_in_props_all].comment,
        expr: $scope.page.props_all[idx_in_props_all].expr_shown
    }

    $scope.cmtCancel = function () {
        $modalInstance.dismiss('cancel');
    };

    $scope.cmtSave = function () {
        if ($scope.page.props_all[idx_in_props_all].selected) {
            angular.forEach($scope.page.props_filtered, function(idx) {
                if ($scope.page.props_all[idx].selected) {
                    $scope.page.props_all[idx].comment = $scope.modal_page.comment;
                    $scope.page.props_all[idx].edited_bg_color = "gray";
                    $scope.page.unsaved = true;
                }
            });
        }
        $scope.page.props_all[idx_in_props_all].comment = $scope.modal_page.comment;
        $scope.page.props_all[idx_in_props_all].edited_bg_color = "gray";
        $scope.page.unsaved = true;
        $scope.cmtCancel();
    };
    
}]);