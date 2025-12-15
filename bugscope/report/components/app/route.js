var app = angular.module('WgApp');
app.config(function($stateProvider, $urlRouterProvider) {
    //
    // For any unmatched url, redirect to /state1
    $urlRouterProvider.otherwise("/home/summary");
    //
    // Now set up the states
    $stateProvider
        .state('home', {
            url: "/home",
            templateUrl: "components/app/home/home.html",
            controller: "HomeCtrl"
        })
        .state('home.summary', {
            url: "/summary",
            templateUrl: "components/pr/summary/summary.html",
            controller: "PrAllModulesCtrl"
        })
        .state('home.module', {
            url: "/module/:name",
            templateUrl: "components/pr/pr.html",
            controller: "PrCtrl"
        })
        .state('home.module.param', {
            url: "/:param_key",
            templateUrl: "components/pr/module/module.html",
            controller: "PrModuleCtrl"
        })
        .state('complexity', {
            url: "/complexity",
            templateUrl: "components/pr/complexity/moduleComplexity.html",
            controller: "PrModuleComplexityCtrl"
        })
        ;
});