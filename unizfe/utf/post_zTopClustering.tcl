#zTopClustering post file.

#this command must be the first one in this file.
utf__evaluate_generated_commands

##
#Dumps the final commads list into ZCUI conf. file
proc dumpCmds {args} {
    set errMsg "\n"
    proc exit_usage {rc cmd_name} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen $cmd_name
        error $errMsg
    }
    global UTF__ZTOP_CLUSTERING_CMDS
    global UTF__ZTOP_CLUSTERING_EXTRA_CMDS_INDEXES
    global UTF_SYMBOLS_DB
    set n [llength $UTF__ZTOP_CLUSTERING_CMDS]
    puts "========================================================"
    puts "post_zTopClustering.tcl: Dumping zTopClustering commands. Total commands: $n."
    puts "========================================================"

    set ignoreOutputExtraFiles [expr {$UTF_SYMBOLS_DB(SYSTEM_AUTO_CORE_GENERATION_ENABLED) eq "f"}]
    puts "Ignore output extra files: $ignoreOutputExtraFiles"
    set ei 0
    set en [llength $UTF__ZTOP_CLUSTERING_EXTRA_CMDS_INDEXES]
    if {$en} {
        if {$UTF_SYMBOLS_DB(SYSTEM_AUTO_CORE_GENERATION_ENABLED) == "NONE"} {
            if {$UTF_SYMBOLS_DB(DESIGN_SIZE_NUMBER_OF_MODULES) == 1} {
                append errMsg "clustering -system_auto_core_generation_advanced_file <file> was used while design_size is 1, but \n"
                append errMsg "clustering -system_auto_core_generation <bool> was not set!"
                exit_usage 17 {clustering}
            }
        }
    }
    for {set i 0} {$i < $n} {incr i} {
        if {$ignoreOutputExtraFiles} {
            if { $ei < $en &&  $i == [lindex $UTF__ZTOP_CLUSTERING_EXTRA_CMDS_INDEXES $ei]} {
                incr ei
                continue
            }
        }
        set cmd [lindex $UTF__ZTOP_CLUSTERING_CMDS $i]
        writeConfig "$cmd"
        writeConfig "\n"
    }
}

dumpCmds

utf__create_new_target_post_check_options

utf__include_cpp_translator_config "new_zTopClustering_config.tcl"
