var app = angular.module('WgApp');

app.factory('appFcty', function(){
    return {
        lv_sel0: true,
        lv_sel1: true,
        lv_sel2: true,
        page_busy: false,       // this is useful when svr is busy, a loading gif
        auto_refresh: true,     // toggle, used in $watch  
        round_max: -1,           // toggle, used in $watch, new round is generated, default is -1
        is_svr_ok: true,        // toggle, used in $watch, disable client when disconnected with svr
    };
});