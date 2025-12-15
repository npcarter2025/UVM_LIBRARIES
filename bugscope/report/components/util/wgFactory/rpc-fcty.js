var app = angular.module('WgApp');

app.factory('rpcFcty', function(){
    return {
        sync:  function(method_name, parameters) {
            var ret = null;
            jQuery.xmlrpc({
                url: BugScope_RpcSvr,
                methodName: method_name,
                params: parameters,
                async: false,
                success: function(response, status, jqXHR) {
                    ret = response;
                },
                error: function(jqXHR, status, error) {
                    if (status == "error") {
                        //alert("Server is down!");
                        ret = "__ERROR_SVR_DOWN__";
                    } else if (status == "parsererror") {
                        alert(error.msg);
                    } else {
                        alert(jqXHR.responseText);
                    }
                }
            });
        return ret;
        },
        async: function(method_name, parameters, callback_func) {
            jQuery.xmlrpc({
                url: BugScope_RpcSvr,
                methodName: method_name,
                params: parameters,
                success: function(response, status, jqXHR) {
                    callback_func(response);
                },
                error: function(jqXHR, status, error) {
                    if (status == "error") {
                        //alert("Server is down!");
                        ret = "__ERROR_SVR_DOWN__";
                    } else if (status == "parsererror") {
                        alert(error.msg);
                    } else {
                        alert(jqXHR.responseText);
                    }
                }
            });
        }
    };
});