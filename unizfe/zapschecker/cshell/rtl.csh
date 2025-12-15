#!/bin/csh
source ZEBU_ENV
rm -rf OUTPUTDIR/rtldbcheck/*
touch OUTPUTDIR/rtldbcheck/def_rtldb_outfile OUTPUTDIR/rtldbcheck/scalene_rtldb_outfile 
tclsh GLB_PATHtcl/rtlChecker.tcl -zw ZCUI_NON_SCALENE -root TOP_NAME -o OUTPUTDIR/rtldbcheck/def_rtldb_outfile 1> /dev/null 
tclsh GLB_PATHtcl/rtlChecker.tcl -zw ZCUI_SCALENE -root TOP_NAME -o OUTPUTDIR/rtldbcheck/scalene_rtldb_outfile 1> /dev/null
