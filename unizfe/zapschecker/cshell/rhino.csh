#!/bin/csh
if ( ! $?VCS_HOME ) then
    source TD_ENGINEER
endif
rm -rf OUTPUTDIR/rhinodbcheck/*
touch OUTPUTDIR/rhinodbcheck/default_rhinodb.txt OUTPUTDIR/rhinodbcheck/scalene_rhinodb.txt
$VCS_HOME/bin/zTestCsaApi -t TOP_NAME -w -u all -z ZCUI_NON_SCALENE -l $VCS_HOME/lib/libNameDB.so >> OUTPUTDIR/rhinodbcheck/default_rhinodb.txt
$VCS_HOME/bin/zTestCsaApi -t TOP_NAME -w -u all -z ZCUI_SCALENE -l $VCS_HOME/lib/libNameDB.so >> OUTPUTDIR/rhinodbcheck/scalene_rhinodb.txt
