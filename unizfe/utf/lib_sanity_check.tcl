## \sanity_check post file
#Sanity check evaluation translation script file.

set UTF__IN_UTF_SANITY_CHECK 1

source "$UTF_PATH/common.tcl"
set commandsList [list coverage smart_zice_config clocks environment fix_multidriver_nets force_dyn set_power_profile power_profile eco set_power_estimation synplifypro_synthesis zgate simz hdl_cosim]

foreach cmd $commandsList {
    rename $cmd "original_$cmd"
}

proc replacement_unknown { args } {
    set errMsg "\n"
    set argc [llength $args]
    if {$argc < 1} {
        exit usage 3
    }
    global UTF_SYMBOLS_DB
    global commandsList
    set commandName [lindex $args 0]
    if {[info exists UTF_SYMBOLS_DB(CONVERGED_QCOM_FLOW)] && $UTF_SYMBOLS_DB(CONVERGED_QCOM_FLOW)} {
        if {[lsearch $commandsList $commandName] != -1} {
            append errMsg $commandName
            append errMsg " command is not supported in taurus flow\n"
            writeConfig $errMsg
            if {$UTF_SYMBOLS_DB(STRICT_SYNTAX_CHECK)} {
                error $errMsg
            }
        }
    }
}
rename unknown original_unknown
interp alias {} unknown {} replacement_unknown


