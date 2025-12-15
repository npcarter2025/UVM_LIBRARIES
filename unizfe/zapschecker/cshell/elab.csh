#!/bin/csh
source TD_ENGINEER
#set path = ($VCS_HOME/bin $path)
rm OUTPUTDIR/elabdbcheck/elab.log
touch OUTPUTDIR/elabdbcheck/elab.log
ANCOMMANDS
vcs TOP_MODULE_NAME -v -full64 -hw_top=TOP_MODULE_NAME -parallelcomp=cmp_inst_tree >> OUTPUTDIR/elabdbcheck/elab.log 
vcs -parallelcomp=eldb_compare:treeelab_eldb.db:fulldr_eldb.db TOP_MODULE_NAME -full64 >> OUTPUTDIR/elabdbcheck/elab.log
