set UTF_PATH "$env(VCS_HOME)/etc/unizfe/utf"

if { [file isdirectory $UTF_PATH] != 1 } {
    #make it work in dev builds as well.
    set UTF_PATH "$env(VCS_HOME)/radify-src/unizfe/utf"
}

#LIB Files Definitions
#######################
set LIB_PRE_UTF "$UTF_PATH/lib_pre_utf.tcl"
set LIB_ZCUI "$UTF_PATH/lib_zCui.tcl"
set LIB_ZFAST "$UTF_PATH/lib_zfast.tcl"
set LIB_ZTOP_BUILD "$UTF_PATH/lib_zTopBuild.tcl"
set LIB_ZTOP_BUILD_NETLIST "$UTF_PATH/lib_zTopBuild_netlist.tcl"
set LIB_ZTOP_CLUSTERING "$UTF_PATH/lib_zTopClustering.tcl"
set LIB_ZPAR "$UTF_PATH/lib_zPar.tcl"
set LIB_ZTIME "$UTF_PATH/lib_zTime.tcl"
set LIB_ZTIME_REPORT "$UTF_PATH/lib_zTime_report.tcl"
set LIB_VCS "$UTF_PATH/lib_vcs.tcl"
set LIB_ZMEM "$UTF_PATH/lib_zMem.tcl"
set LIB_XCUI "$UTF_PATH/lib_xcui.tcl"
set LIB_PBUILD "$UTF_PATH/lib_pBuild.tcl"

#POST Files Definitions
#######################
set POST_PRE_UTF "$UTF_PATH/post_pre_utf.tcl"
set POST_ZCUI "$UTF_PATH/post_zCui.tcl"
set POST_ZFAST "$UTF_PATH/post_zfast.tcl"
set POST_ZTOP_BUILD "$UTF_PATH/post_zTopBuild.tcl"
set POST_ZTOP_BUILD_NETLIST "$UTF_PATH/post_zTopBuild_netlist.tcl"
set POST_ZTOP_CLUSTERING "$UTF_PATH/post_zTopClustering.tcl"
set POST_ZPAR "$UTF_PATH/post_zPar.tcl"
set POST_ZTIME "$UTF_PATH/post_zTime.tcl"
set POST_ZTIME_REPORT "$UTF_PATH/post_zTime_report.tcl"
set POST_VCS "$UTF_PATH/post_vcs.tcl"
set POST_ZMEM "$UTF_PATH/post_zMem.tcl"
set POST_XCUI "$UTF_PATH/post_xcui.tcl"
set POST_PBUILD "$UTF_PATH/post_pBuild.tcl"

puts "=============="
puts "UTF Translator"
puts "=============="

puts "ZCUI Lib TCL: $LIB_ZCUI"
puts "ZCUI Post-process TCL: $POST_ZCUI"

setTool -tool PRE_UTF -translationScript $LIB_PRE_UTF -postProcessingScript $POST_PRE_UTF -outputConfigFile pre_utf_config.tcl
setTool -tool zCui -translationScript $LIB_ZCUI -postProcessingScript $POST_ZCUI -outputConfigFile gen_ufe_project.zpf
setTool -tool zFast -translationScript $LIB_ZFAST -postProcessingScript $POST_ZFAST -outputConfigFile global_utf.hcsrc
setTool -tool zTopBuild -backend t -translationScript $LIB_ZTOP_BUILD -postProcessingScript $POST_ZTOP_BUILD -outputConfigFile zTopBuild_config.tcl
setTool -tool zTopBuildNetList -backend t -translationScript $LIB_ZTOP_BUILD_NETLIST -postProcessingScript $POST_ZTOP_BUILD_NETLIST -outputConfigFile zTopBuild_netlist_config.tcl
setTool -tool zTopClustering -backend t -translationScript $LIB_ZTOP_CLUSTERING -postProcessingScript $POST_ZTOP_CLUSTERING -outputConfigFile zTopClustering_config.tcl
setTool -tool zPar -backend t -translationScript $LIB_ZPAR -postProcessingScript $POST_ZPAR -outputConfigFile zPar_config.tcl
setTool -tool zTime -backend t -translationScript $LIB_ZTIME -postProcessingScript $POST_ZTIME -outputConfigFile zTime_config.tcl
setTool -tool zTimeReport -backend t -translationScript $LIB_ZTIME_REPORT -postProcessingScript $POST_ZTIME_REPORT -outputConfigFile zTime_report_config.tcl
setTool -tool pBuild -backend t -translationScript $LIB_PBUILD -postProcessingScript $POST_PBUILD -outputConfigFile pBuild_config.tcl
setTool -tool zMem -translationScript $LIB_ZMEM -postProcessingScript $POST_ZMEM -outputConfigFile zMem_config.tcl
#The following command for VCS tool is generating a dummy output configuration file.
# This file is not used for anything but documentation of the internal commands passed to VCS.
# This is done for two purposes:
# 1. So that VCS related commands implemented in lib_vcs.tcl can be evaluated for sanity purposes when translation of all other tools is also done.
# 2. So there will be some documentation mainly for debugging about the commands passed to internal vcs commands.
setTool -tool VCS -translationScript $LIB_VCS -postProcessingScript $POST_VCS -outputConfigFile vcs_config_documentation.tcl
setTool -tool XCUI -translationScript $LIB_XCUI -postProcessingScript $POST_XCUI -outputConfigFile utftran_dummy.xcui
