angular.module('WgApp', [
        'multi-select',
        'ui.bootstrap',
        'ui.chart',
        'ui.infinitescroll',
        'ui.jstree',
        'ui.nicescroll',
        'ui.fixedhead',
        'ui.router',
    ]);

window.onbeforeunload = function (event) {
    var ret = null;
    jQuery.xmlrpc({
        url: BugScope_RpcSvr,
        methodName: "rpc_pr_getXml_explictExit",
        params: [],
        async: false,
        success: function(response, status, jqXHR) {
            ret = response;
        },
        error: function(jqXHR, status, error) {
            if (status == "error") {
                // alert("Server is down!");
                ret = "__ERROR_SVR_DOWN__";
            } else if (status == "parsererror") {
                alert(error.msg);
            } else {
                alert(jqXHR.responseText);
            }
        }
    });
}

