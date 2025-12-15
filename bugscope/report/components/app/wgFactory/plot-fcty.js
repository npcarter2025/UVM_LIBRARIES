var app = angular.module('WgApp');

app.factory('plotFcty', function(){

    var series = [];
    for (k in BugScope_ProgressiveLegends) {
        series.push({label: k});    // plot legends
    }

    // for current coverage percentage
    //HACKED_RM// series.push({
    //HACKED_RM//     disableStack : true,
    //HACKED_RM//     label: BugScope_ProgressiveCurrCovPctLegend,
    //HACKED_RM//     renderer: jQuery.jqplot.LineRenderer,
    //HACKED_RM//     xaxis: 'x2axis',
    //HACKED_RM//     yaxis: 'y2axis',
    //HACKED_RM//     markerOptions: { style:"circle", size: 16 }
    //HACKED_RM// });

    // for accumulated coverage percentage
    //HACKED_RM// series.push({
    //HACKED_RM//     disableStack : true,
    //HACKED_RM//     label: BugScope_ProgressiveAccuCovPctLegend,
    //HACKED_RM//     renderer: jQuery.jqplot.LineRenderer,
    //HACKED_RM//     xaxis: 'x2axis',
    //HACKED_RM//     yaxis: 'y2axis',
    //HACKED_RM//     markerOptions: { style:"filledSquare", size: 10 }
    //HACKED_RM// });


    var colors = [];
    for (k in BugScope_ProgressiveLegends) {
        colors.push(BugScope_ProgressiveLegends[k][0]);
    }
    // for current coverage percentage
    //HACKED_RM// colors.push(BugScope_ProgressiveCurrCovPctColor);
    // for accumulated coverage percentage
    //HACKED_RM// colors.push(BugScope_ProgressiveAccuCovPctColor);


    var orderedLegends = [];
    var m = {}, arr = [];
    for(k in BugScope_ProgressiveLegends) {
        arr.push(BugScope_ProgressiveLegends[k][1]);
        m[BugScope_ProgressiveLegends[k][1]] = k;
    }
    arr.sort();
    for (var i = 0; i < arr.length; i++) {
        orderedLegends.push(m[arr[i]]);
    };
    
    return {
        getProgressiveOpts: function($scope) {
            var opts = {
                seriesColors: colors,
                series: series,
                stackSeries: true,
                animate: false,

                seriesDefaults: {
                    renderer:jQuery.jqplot.BarRenderer,
                    rendererOptions: {
                        fillToZero: true,
                        highlightMouseDown: true
                    },
                    markerOptions: { size: 12 }
                },

                axes: {
                    xaxis: {
                        renderer: jQuery.jqplot.CategoryAxisRenderer,
                        ticks: $scope.page.x_ticks,
                        tickRenderer: jQuery.jqplot.CanvasAxisTickRenderer,
                        label: "Rounds",
                        tickOptions: {angle: 30},
                        pad: 1.0
                    },
                    //HACKED_RM// x2axis: {
                    //HACKED_RM//     renderer: jQuery.jqplot.CategoryAxisRenderer,
                    //HACKED_RM//     ticks: $scope.page.x2_ticks
                    //HACKED_RM// },
                    yaxis: {
                        label: "# Properties",
                        labelRenderer: jQuery.jqplot.CanvasAxisLabelRenderer,
                        tickRenderer: jQuery.jqplot.CanvasAxisTickRenderer,
                        pad: 1.0,
                        min: 0,
                        tickOptions: {
                            formatString: '%d'
                        }
                    },
                    //HACKED_RM// y2axis: {
                    //HACKED_RM//     label: "Coverage Percentage",
                    //HACKED_RM//     labelRenderer: jQuery.jqplot.CanvasAxisLabelRenderer,
                    //HACKED_RM//     tickRenderer: jQuery.jqplot.CanvasAxisTickRenderer,
                    //HACKED_RM//     tickOptions: {
                    //HACKED_RM//         showGridline: false,
                    //HACKED_RM//         formatString: '%d\%'
                    //HACKED_RM//     },
                    //HACKED_RM//     min: 0,
                    //HACKED_RM//     max: 100
                    //HACKED_RM// }
                },
                grid: {
                    shadow: false,
                    background: "white"
                },
                legend: {
                    show: true,
                    placement: 'outsideGrid'
                },
                highlighter: {
                    show: true,
                    showMarker: false,
                    tooltipLocation: 'e',
                    tooltipOffset: 20,
                    tooltipFadeSpeed:'fast',
                    tooltipContentEditor: $scope.tooltips
                }
            };
            return opts;
        },

        getModuleComplexityOpts: function($scope) {
            var opts = {
                seriesColors: ["#00FF00", "#FF0000"],
                series:[
                    {
                        renderer:$.jqplot.BarRenderer,
                        rendererOptions: {
                            fillToZero: true,
                            highlightMouseDown: true 
                        },
                        label: 'Average Hits',
                        pointLabels: {show: true}
                    }, 
                    {
                        label: 'Module Complexity',
                        xaxis: 'x2axis', 
                        yaxis: 'y2axis',
                        pointLabels: {show: true}
                    }
                ],
                axes: {
                    xaxis: {
                        renderer: jQuery.jqplot.CategoryAxisRenderer,
                        ticks: $scope.page.x_ticks,
                        tickRenderer: jQuery.jqplot.CanvasAxisTickRenderer,
                        label: "Modules",
                        tickOptions: {angle: 30},
                        pad: 1.0
                    },
                    x2axis: {
                        renderer: jQuery.jqplot.CategoryAxisRenderer,
                        ticks: $scope.page.x2_ticks
                    },
                    yaxis: {
                        label: "Average Hits",
                        labelRenderer: jQuery.jqplot.CanvasAxisLabelRenderer,
                        tickRenderer: jQuery.jqplot.CanvasAxisTickRenderer,
                        pad: 1.05,
                        min: 0,
                        tickOptions: {
                            formatString: '%d'
                        }
                    },
                    y2axis: {
                        label: "Module Complexity",
                        labelRenderer: $.jqplot.CanvasAxisLabelRenderer,
                        tickRenderer: $.jqplot.CanvasAxisTickRenderer,
                        pad: 1.05,
                        min: 0,
                        tickOptions: {
                            showGridline: false,
                            formatString: '%d'
                        }
                    }
                },
                grid: {
                    shadow: false,
                    background: "white"
                },
                legend: {
                    show: true,
                    placement: 'outsideGrid'
                },
                highlighter: {
                    show: true,
                    showMarker: false,
                    tooltipLocation: 'e',
                    tooltipOffset: 20,
                    tooltipFadeSpeed:'fast',
                    tooltipContentEditor: $scope.tooltips
                }

            };
            return opts;
        },


        getOrderedLegends: orderedLegends
    };
});