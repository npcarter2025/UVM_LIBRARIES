// This file define misc, used in different purposes.
( function ( BugScope, undefined ) {

// hack for jqplot
    // max width of bar in chart
    BugScope.gl_max_bar_width = 48;
    // avoid memory leak
    BugScope.gl_plot = null;

    // @gl_report_ty should be set when build a chart
    // value candidates: 
    //                  'Progressive'
    //                  'ModuleComplexity'
    BugScope.gl_report_ty = 'Progressive';

    BugScope.gl_func_prepare_to_progressive = function() {
        BugScope.gl_report_ty = 'Progressive';
    };

    BugScope.gl_func_prepare_to_modulecomplexity = function () {
        BugScope.gl_report_ty = 'ModuleComplexity';
    };


} ) ( window.BugScope = window.BugScope || {} );