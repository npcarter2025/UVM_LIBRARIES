#!/bin/csh
if ( ! $?VCS_HOME ) then
    source TD_ENGINEER
endif
set path = ($VCS_HOME/bin $path)
set currDir = `pwd`
rm -rf OUTPUTDIR/elabdbcheck/*
cp  -R ZCUI_DIR/../{fulldr_eldb.db,treeelab_eldb.db} . > OUTPUTDIR/elabdbcheck/elabzw.log 
vcs -parallelcomp=eldb_compare:treeelab_eldb.db:fulldr_eldb.db TOP_MODULE_NAME -full64 >> OUTPUTDIR/elabdbcheck/elabzw.log
rm -rf simv.daidr
