var app = angular.module('WgApp');

app.factory('xmlFcty', function(){
    var parser = null;

// Error Handling works on: IE10
    if (typeof window.ActiveXObject != "undefined" && new window.ActiveXObject("Microsoft.XMLDOM")) {
        parser = function ( xmlStr ) {
            var xmlDoc = new window.ActiveXObject("Microsoft.XMLDOM");
            xmlDoc.async = "false";
            xmlDoc.loadXML(xmlStr);
            if ( xmlDoc.parseError.errorCode != 0 ) {
                alert(
                    "Error in line "   + xmlDoc.parseError.line      +
                    " position "       + xmlDoc.parseError.linePos   +
                    "\nError Code: "   + xmlDoc.parseError.errorCode +
                    "\nError Reason: " + xmlDoc.parseError.reason    +
                    "Error Line: "     + xmlDoc.parseError.srcText
                );
                return null ;
            }
            return xmlDoc;
        };
    }
// Error Handling works on: Firefox, Chrome
    else if (window.DOMParser) {
        parser = function ( xmlStr ) {
            var xmlDoc = ( new window.DOMParser() ).parseFromString(xmlStr, "text/xml");
            if ( jQuery(xmlDoc).find("parsererror").length > 0 ) {
                alert( jQuery(xmlDoc).find("parsererror").html() );
                return null;
            }
            return xmlDoc;
        };
    } else {
        parser = function ( xmlStr ) { return null; };
    }

    return {
        string2xml: parser
    };
});