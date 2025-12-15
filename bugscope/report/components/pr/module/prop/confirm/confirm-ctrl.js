var app = angular.module('WgApp');

app.controller('PrModulePropConfirmCtrl', [
    
    '$scope',
    '$modalInstance',

    function(
        $scope,
        $modalInstance
    ){

    $scope.confirmCancel = function () {
        $scope.page.confirm_cancel = true;
        $modalInstance.dismiss('cancel');
    };

    $scope.confirmClose = function() {
        $scope.page.confirm_close_without_save = true;
        $modalInstance.dismiss('cancel');
    };

    $scope.confirmSave = function() {
        $scope.page.confirm_close_after_save = true;
        $modalInstance.dismiss('cancel');
    };
    
}]);