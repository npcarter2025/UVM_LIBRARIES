// #### DO NOT PROVIDE THIS SECTION IN RELEASE
if ( typeof BugScope_RpcSvr == 'undefined' ) {
    BugScope_RpcSvr = "http://127.0.0.1:7890";
};
// #### END

// In stacked bar, stacked order from bottom to top
BugScope_ProgressiveLegends = {
   //           [  #color  , #order(smaller -- top, bigger -- bottom) displayed in tooltips ]
    'Violated': [ '#FF0000', 1 ],
    'C2NC'    : [ '#BF7FFF', 2 ],
    'NewProp' : [ '#00FF00', 0 ],
};


//HACKED_RM// BugScope_ProgressiveCurrCovPctLegend = 'Current Coverage Percentage';
//HACKED_RM// BugScope_ProgressiveCurrCovPctColor  = '#B0B0B0';

//HACKED_RM// BugScope_ProgressiveAccuCovPctLegend = 'Accumulated Coverage Percentage';
//HACKED_RM// BugScope_ProgressiveAccuCovPctColor  = '#6E6E6E';
