var app = angular.module('WgApp');

app.factory('utilFcty', function(){
    return {
        getKeysInMap: function(m) {
            var ret = [];
            for (key in m) {
                ret.push(key);
            }
            return ret;
        },
        getValsInMap: function(m) {
            var ret = [];
            for (key in m) {
                ret.push(m[key]);
            }
            return ret;
        }
    };
});