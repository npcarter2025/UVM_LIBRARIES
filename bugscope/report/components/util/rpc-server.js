// You can define BugScope_RpcSvr="http://localhost:<port>" when run test
if ( typeof BugScope_RpcSvr == 'undefined' ) {
    arr = location.toString().match(/.*:[0-9]+\//g) || [""];
    if (arr != "") {
        BugScope_RpcSvr = arr[0];
    }
};
