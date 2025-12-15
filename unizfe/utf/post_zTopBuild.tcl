#zTopBuild post file.

#this command must be the first one in this file.
utf__evaluate_generated_commands

global UTF_PATH
source "$UTF_PATH/post_zTopBuild_common.tcl"

utf__create_new_target_post_check_options

global UTF_SYMBOLS_DB

if {$UTF_SYMBOLS_DB(SVA_REPORT_ONLY_FAILURE_EXISTS) == "no"} {
    utf_quote "set_sva_report_only_failure true"
}

if {$UTF_SYMBOLS_DB(USE_OFFLINE_DBG) && $UTF_SYMBOLS_DB(USE_OFFLINE_DBG_NEW_ZPRD)} {
    utf_quote "stimuli_prd -enable yes"
}

# removing these lines because the default value is now handhled from the CPP implementation
#if {$UTF_SYMBOLS_DB(CLOCK_CONFIG_SHARE_BUS)} {
#    utf_quote "clock_config -share_clock_bus true"
#} else {
#    utf_quote "clock_config -share_clock_bus false"
#}

proc utf__post_clustering {} {
    global ZTOPBUILD_CMDS
    set idx [lsearch -exact $ZTOPBUILD_CMDS "CLUSTERING_AUTO_BLOCK_SELECTION  "]
    if {$idx != -1} {
        utf_quote "partitioning auto -auto_block_selection"
    }

    set cmd "gtlAnalysis"
    set idx [lsearch -exact $ZTOPBUILD_CMDS "CLUSTERING_ROUTABILITY_AWARE  "]
    if {$idx != -1} {
        set threads_num [utf__get_list_element_value ZTOPBUILD_CMDS "CLUSTERING_ROUTABILITY_AWARE_PARAM_NUM_THREADS "]
        if {$threads_num != ""} {
            if {$threads_num == "max"} {
                set threads_num 0
            }
            append cmd " -num_threads $threads_num"
        }
        set effort_level [utf__get_list_element_value ZTOPBUILD_CMDS  "CLUSTERING_ROUTABILITY_AWARE_PARAM_EFFORT_LEVEL "]
        if {$effort_level != ""} {
            append cmd " -effort_level [string toupper $effort_level]"
        }
        utf_quote $cmd
    }
}

proc utf__post_performance {} {
    global ZTOPBUILD_CMDS
    set clock_handling_list [list]
    set zcorebuild_command_list [list]
    set clock_localization_list [list]

    set memory [utf__get_list_element_value ZTOPBUILD_CMDS "SAFE_MODE_PARAMS_MEMORY "]
    if {$memory == "t"} {
        utf_quote {enable zmem_clock_domain_instrument}
    } elseif {$memory == "f"} {
        utf_quote {disable zmem_clock_domain_instrument}
    }

    set skew_time [utf__get_list_element_value ZTOPBUILD_CMDS "SAFE_MODE_PARAMS_SKEW_TIME "]
    if {$skew_time == "t"} {
        lappend clock_handling_list "-improve_skewtime yes"
    } elseif {$skew_time == "f"} {
        lappend clock_handling_list "-improve_skewtime no"
    }

    set clock_latch [utf__get_list_element_value ZTOPBUILD_CMDS "SAFE_MODE_PARAMS_CLOCK_LATCH "]
    if {$clock_latch == "t"} {
        lappend clock_handling_list "-FGS_formal_clock_cone_pruning yes"
        lappend zcorebuild_command_list "ZFILTER_LATCH_PATH"
        lappend clock_localization_list "-stop_at_latch_input=no"
    } elseif {$clock_latch == "f"} {
        lappend clock_handling_list "-FGS_formal_clock_cone_pruning no"
        lappend zcorebuild_command_list "NO_ZFILTER_LATCH_PATH"
        lappend clock_localization_list "-stop_at_latch_input=yes"
    }

    set set_reset [utf__get_list_element_value ZTOPBUILD_CMDS "SAFE_MODE_PARAMS_SET_RESET "]
    if {$set_reset == "t"} {
        lappend zcorebuild_command_list "ZFILTER_ASYNC_SET_RESET_PATH"
        lappend zcorebuild_command_list "NO_ZFILTER_DISABLE_ASYNCSR_DATAPATH"
        lappend clock_localization_list "-stop_at_async_set_reset no"
    } elseif {$set_reset == "f"} {
        lappend zcorebuild_command_list "NO_ZFILTER_ASYNC_SET_RESET_PATH"
        lappend zcorebuild_command_list "ZFILTER_DISABLE_ASYNCSR_DATAPATH"
        lappend clock_localization_list "-stop_at_async_set_reset yes"
    }

    if {[llength $clock_handling_list] != 0} {
        set clock_handling_cmd "clock_handling filter_glitches_synchronous"
        append clock_handling_cmd " " [join $clock_handling_list " "]
        utf_quote $clock_handling_cmd
    }
    if {[llength $zcorebuild_command_list] != 0} {
        set zcorebuild_command_cmd "zcorebuild_command * {timing -analyze"
            append zcorebuild_command_cmd " " [join $zcorebuild_command_list ","]
        append zcorebuild_command_cmd "}"
        utf_quote $zcorebuild_command_cmd
    }
    if {[llength $clock_localization_list] != 0} {
        set clock_localization_cmd "clock_localization"
        append clock_localization_cmd " " [join $clock_localization_list " "]
        utf_quote $clock_localization_cmd
    }
}

# handling of saved zTopBuild commands in some context
proc utf__post_handle_ztopbuild_commands {} {
    # add here handling of other saved zTopBuild commands
    utf__post_clustering
    utf__post_performance
}

#Writes context specific commands from to context config files
proc writePostCommandsToContextConfig {} {
    global ZTOPBUILD_CMDS_PER_CONTEXT

    #handle saved commands in the global context
    utf__post_handle_ztopbuild_commands

    foreach context [array names ZTOPBUILD_CMDS_PER_CONTEXT] {
        #change context
        set config_file [utf__create_new_target_get_config_file_name "zTopBuild" $context]
        writeConfigChangeConfigFile -file $config_file -target $context
        utf__set_ztopbuild_cmds_per_context $context

        # write to config file all the saved commands per context
        utf__post_handle_ztopbuild_commands

        #restore context back
        writeConfigRestore
        utf__restore_no_target_ztopbuild_cmds $context
    }
}

writePostCommandsToContextConfig

if {$UTF_SYMBOLS_DB(MEMORY_BACKDOOR_USED) == 1} {
    set used_all [lsearch $UTF_SYMBOLS_DB(MEMORY_BACKDOOR_CMD_LIST) "*-all*"]
    if {$used_all > 0} {
        utf_quote "zmem_backdoor -all"
    } else {
        set i 0
        while {$i < [llength $UTF_SYMBOLS_DB(MEMORY_BACKDOOR_CMD_LIST)]} {
            set memory_backdoor_cmd [lindex $UTF_SYMBOLS_DB(MEMORY_BACKDOOR_CMD_LIST) $i]
            utf_quote $memory_backdoor_cmd
            incr i
        }
    }
}

utf__include_cpp_translator_config "new_zTopBuild_config.tcl"
