#!/bin/csh
source ZEBU_ENV_CSH
rm -rf OUTPUTDIR/modulemap/*
touch OUTPUTDIR/modulemap/OUT_FILE.txt
/depot/tcl8.5/bin/tclsh GLB_PATHtcl/modMap.tcl -zwgen ZCUI_DIR_GEN -zwscl ZCUI_DIR_SCL -o OUTPUTDIR/modulemap/OUT_FILE.txt -root TOP >& OUTPUTDIR/modulemap/OUT_FILE.log -logdir OUTPUTDIR
