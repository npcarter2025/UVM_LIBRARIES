
#these commands must be first in this file.
utf__evaluate_generated_commands

#The list of required UTF commands
set REQUIRED_CMDS {
}

proc printCmds {args} {
    global ZCUI_CMDS
    set n [llength $ZCUI_CMDS]
    puts "Number of ZCUI commands: $n"
    foreach cmd ${ZCUI_CMDS} {
        puts "$cmd"
    }
}

#Dumps the final commads list into ZCUI conf. file
proc dumpCmds {args} {
    global ZCUI_CMDS
    set n [llength $ZCUI_CMDS]
    puts "========================================================"
    puts "post_zCui.tcl: Dumping ZCUI commands. Total commands: $n."
    puts "========================================================"

    foreach cmd ${ZCUI_CMDS} {
        puts "$cmd"
        writeConfig "$cmd"
        writeConfig "\n"
    }
}

#Merges commands from all the conexts to ZCUI_CMDS
proc mergeAllContextsCommands {args} {
    global ZCUI_CMDS
    global ZCUI_CMDS_PER_CONTEXT
    global UTF_SYMBOLS_DB

    if {$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK)} {
        utf__restore_no_target_zcui_cmds { $UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME) }
    }

    foreach context [array names ZCUI_CMDS_PER_CONTEXT] {
        lappend ZCUI_CMDS "ZCUI_openContext Backend {$context}"
        set ZCUI_CMDS [concat $ZCUI_CMDS $ZCUI_CMDS_PER_CONTEXT($context)]
        set cmd [utf__get_cpp_translator_include_target_config_file_cmd "new_zCui" $context]
        lappend ZCUI_CMDS $cmd
        lappend ZCUI_CMDS "ZCUI_closeContext Backend"
    }
}

proc removeCommand {str} {
    global ZCUI_CMDS
    set idx [lsearch $ZCUI_CMDS $str]
    utf__remove_from_list_by_index ZCUI_CMDS $idx
}

proc removeUnneededCommands {args} {
    set errMsg  "\n"
    set orig_cmd ""
    proc exit_usage {rc} {
        upvar errMsg errMsg
        upvar orig_cmd orig_cmd
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen $orig_cmd
        error $errMsg
    }

    global UTF_SYMBOLS_DB
    global zcui_offline_debug_on
    global zcui_offline_debug_new_zprd_on
    global ZCUI_CMDS
    if {$UTF_SYMBOLS_DB(USE_CSA) || $zcui_offline_debug_on} {
        removeCommand "ZCUI_set UseOfflineDebugFlag f"
        removeCommand "ZCUI_set UseCSAFlag f"
    }
}


#Checks that all commands defined as mandatory exist
#in the input commands array
proc checkMandatoryCmds {args} {
    global REQUIRED_CMDS
    global INPUT_CMDS
    puts "================================================"
    puts "ZCUI_post.ucf: Checking ZCUI mandatory commands"
    puts "================================================"
    foreach cmd $REQUIRED_CMDS {
        puts -nonewline "Looking for '$cmd'... "
        if { ! [info exists INPUT_CMDS($cmd)] } {
            set cmdtext $cmd
            if {$cmd == "VcsCommand"} {
                append cmdtext "|vcs_exec_command"
            }
            error "Mandatory command '$cmdtext' wasn't found in the input commands"
        }
        puts "OK"
    }
}

proc generateGridCommands {args} {
    global UTF__QUEUES_INFO
    global ZCUI_CMDS
    foreach q [array names UTF__QUEUES_INFO *,njobs] {
        set qName [lindex [split $q ,] 0]
        set submitCmd [lindex [array get UTF__QUEUES_INFO $qName,submit] 1]
        set deleteCmd [lindex [array get UTF__QUEUES_INFO $qName,delete] 1]
        set numberOfjobs [lindex [array get UTF__QUEUES_INFO $qName,njobs] 1]

        set cmd ""
        append cmd "ZCUI_add -jobQueue {" $qName "} {" $submitCmd "} {" $deleteCmd "} {" $numberOfjobs "}"
        lappend ZCUI_CMDS $cmd
    }
}

proc generateGridTaskAssociationsCommands {args} {
    global UTF__TASK_ASSOC_INFO
    global ZCUI_CMDS
    foreach t [array names UTF__TASK_ASSOC_INFO *,queue] {
        set tName [lindex [split $t ,] 0]
        set queueName [lindex [array get UTF__TASK_ASSOC_INFO $tName,queue] 1]
        set cmd ""
        append cmd "ZCUI_add -taskAssociation {" $tName "} {" $queueName "}"
        lappend ZCUI_CMDS $cmd
    }
}

proc post_process_commands {args} {
    utf__create_new_target_post_check_options
}

mergeAllContextsCommands
generateGridCommands
generateGridTaskAssociationsCommands

removeUnneededCommands
checkMandatoryCmds
post_process_commands

dumpCmds

utf__include_cpp_translator_config "new_zCui_config.tcl"
