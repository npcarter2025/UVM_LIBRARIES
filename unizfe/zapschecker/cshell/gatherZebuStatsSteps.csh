#!/bin/csh

source ZEBUENV
set LOGFOLDER = OUTPUTDIR/gatherZebuStats
set nonscalenezcui = ZCUI_NON_SCALENE
set scalenezcui = ZCUI_SCALENE
cd $LOGFOLDER
if (`echo $nonscalenezcui | cut -c1-1` == '/') then
    /depot/perl/bin/perl GATHERZEBUSTATS [ -tag default -work $nonscalenezcui ]  > gatherzebustats.log
    echo default_flow_scms `$VCS_HOME/linux64/bin/vfs ls $nonscalenezcui/design/synth_Default_RTL_Group/src/scms.sdb | grep "Total files:"` >> gatherzebustats.log
    echo default_flow_scms_wcl `ls $nonscalenezcui/design/synth_Default_RTL_Group/src | grep ".scm" | wc -l` >> gatherzebustats.log
else
    /depot/perl/bin/perl GATHERZEBUSTATS [ -tag default -work ../../$nonscalenezcui ]  > gatherzebustats.log
    echo default_flow_scms `$VCS_HOME/linux64/bin/vfs ls ../../$nonscalenezcui/design/synth_Default_RTL_Group/src/scms.sdb | grep "Total files:"` >> gatherzebustats.log
    echo default_flow_scms_wcl `ls ../../$nonscalenezcui/design/synth_Default_RTL_Group/src | grep ".scm" | wc -l` >> gatherzebustats.log
endif
if (`echo $scalenezcui | cut -c1-1` == '/') then
    /depot/perl/bin/perl GATHERZEBUSTATS [ -tag scalene -work $scalenezcui ] >> gatherzebustats.log
    echo scalene_flow_scms `$VCS_HOME/linux64/bin/vfs ls $scalenezcui/design/synth_Default_RTL_Group/src/scms.sdb | grep "Total files:"` >> gatherzebustats.log
    echo scalene_flow_scms_wcl `ls $scalenezcui/design/synth_Default_RTL_Group/src | grep ".scm" | wc -l` >> gatherzebustats.log
else
    /depot/perl/bin/perl GATHERZEBUSTATS [ -tag scalene -work ../../$scalenezcui ] >> gatherzebustats.log
    echo scalene_flow_scms `$VCS_HOME/linux64/bin/vfs ls ../../$scalenezcui/design/synth_Default_RTL_Group/src/scms.sdb | grep "Total files:"` >> gatherzebustats.log
    echo scalene_flow_scms_wcl `ls ../../$scalenezcui/design/synth_Default_RTL_Group/src | grep ".scm" | wc -l` >> gatherzebustats.log
endif
/depot/perl/bin/perl GATHERZEBUSTATS [ -tag1 default -tag2 scalene ] >> gatherzebustats.log
