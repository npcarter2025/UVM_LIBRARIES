
#this command must be the first one in this file.
utf__evaluate_generated_commands

proc utf__post_process_debug_notifier {args} {
    global UTF_SYMBOLS_DB

    if {$UTF_SYMBOLS_DB(DEBUG_NOTIFIER) == "uip"} {
        set cmd [concat "vcs_notifier" $UTF_SYMBOLS_DB(DEBUG_UIP_SIGNAL_FILE) $UTF_SYMBOLS_DB(DEBUG_UIP_CEL_FILE) $UTF_SYMBOLS_DB(DEBUG_UIP_OPT) \
                $UTF_SYMBOLS_DB(DEBUG_UIP_MSG_CNL) $UTF_SYMBOLS_DB(DEBUG_UIP_PRESERVE_BITS) $UTF_SYMBOLS_DB(DEBUG_UIP_UDP_WIDTH) $UTF_SYMBOLS_DB(DEBUG_UIP_UDP_NUM)]

        [eval $cmd]
    }
}

proc utf__post_process_hdl_cosim {args} {
    global UTF_SYMBOLS_DB

    if {$UTF_SYMBOLS_DB(USE_HDL_COSIM)} {
        [eval $UTF_SYMBOLS_DB(HDL_COSIM_CMD)]
    }
}

proc utf__post_process_csa {args} {
    global UTF_SYMBOLS_DB
    if {$UTF_SYMBOLS_DB(USE_CSA)} {
        puts "evaluating utf__post_process_csa"
        [eval $UTF_SYMBOLS_DB(CSA_CMD)]
    }
}

proc utf__post_process_offline_debug {args} {
    global UTF_SYMBOLS_DB
    if {$UTF_SYMBOLS_DB(USE_OFFLINE_DBG)} {
        if {$UTF_SYMBOLS_DB(USE_OFFLINE_DBG_NEW_ZPRD)} {
            puts "evaluating utf__post_process_offline_debug"
            set cmd_dbg "vcs_pre_elab_debug"
            append cmd_dbg " -enable_offline_debug_new_zprd t"
            [eval $cmd_dbg]
        } else {
            puts "evaluating utf__post_process_offline_debug"
            set cmd_dbg "vcs_debug"
            append cmd_dbg " -enable_offline_debug t"
            [eval $cmd_dbg]
        }
    }
}

proc utf__post_process_clock_config {args} {
    global UTF__VCS_CMDS_DB
    set cmd_prefix "vcs_clock_config "
    array set cmd_array {}
    foreach i [array names UTF__VCS_CMDS_DB clock_config,clock_name,*] {
        set cmd ""
        set clock_name_val $UTF__VCS_CMDS_DB($i)
        append cmd $clock_name_val
        if {[info exists UTF__VCS_CMDS_DB(clock_config,$clock_name_val,frequency)]} {
            append cmd $UTF__VCS_CMDS_DB(clock_config,$clock_name_val,frequency)
        }
        if {[info exists UTF__VCS_CMDS_DB(clock_config,$clock_name_val,synthesis)]} {
            append cmd $UTF__VCS_CMDS_DB(clock_config,$clock_name_val,synthesis)
        }
        set cmd_array($UTF__VCS_CMDS_DB(clock_config,$clock_name_val,cmd_index)) $cmd
    }

    if {[info exists UTF__VCS_CMDS_DB(clock_config,fk_synchronizer)]} {
        set cmd $UTF__VCS_CMDS_DB(clock_config,fk_synchronizer)
        set index $UTF__VCS_CMDS_DB(clock_config,fk_synchronizer,cmd_index)
        utf__array_append_or_set cmd_array $index $cmd
    }
    if {[info exists UTF__VCS_CMDS_DB(clock_config,clock_number)]} {
        set cmd $UTF__VCS_CMDS_DB(clock_config,clock_number)
        set index $UTF__VCS_CMDS_DB(clock_config,clock_number,cmd_index)
        utf__array_append_or_set cmd_array $index $cmd
    }
    if {[info exists UTF__VCS_CMDS_DB(clock_config,accuracy)]} {
        set cmd $UTF__VCS_CMDS_DB(clock_config,accuracy)
        set index $UTF__VCS_CMDS_DB(clock_config,accuracy,cmd_index)
        utf__array_append_or_set cmd_array $index $cmd
    }

    set sorted_keys_array [lsort [array names cmd_array]]
    foreach k $sorted_keys_array {
        set cmd "$cmd_prefix $cmd_array($k)"
        [eval $cmd]
    }
}

proc post_process_commands {args} {
    global UTF_SYMBOLS_DB
    utf__post_process_csa
    utf__post_process_offline_debug
    utf__post_process_clock_config
    utf__post_process_hdl_cosim
    utf__post_process_debug_notifier

    if {[info exist UTF_SYMBOLS_DB(FETCH_MODE_ENABLED)] && $UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) == 1} {
        if {[info exist UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED)]} {
            if {$UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) == 1} {
                vcs_performance -fetch_mode t -zemi3_fm_opt t
            }
            if {$UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) == 0} {
                vcs_performance -fetch_mode t -zemi3_fm_opt f
            }
        }
        if {[info exist UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED)]} {
            if {$UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) == 1} {
                vcs_performance -fetch_mode t -clock_cone_mcp t
            }
            if {$UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) == 0} {
                vcs_performance -fetch_mode t -clock_cone_mcp f
            }
        } else {
            vcs_performance -fetch_mode t
        }
    } elseif {[info exist UTF_SYMBOLS_DB(FETCH_MODE_ENABLED)] && $UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) == -1} {
        if {[info exist UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED)]} {
            if {$UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) == 1} {
                vcs_performance -zemi3_fm_opt t
            }
            if {$UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) == 0} {
                vcs_performance -zemi3_fm_opt f
            }
        }
        if {[info exist UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED)]} {
            if {$UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) == 1} {
                vcs_performance -clock_cone_mcp t
            }
            if {$UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) == 0} {
                vcs_performance -clock_cone_mcp f
            }
        }
    }
    if {[info exist UTF_SYMBOLS_DB(FETCH_MODE_ENABLED)] && $UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) == 0} {
        vcs_performance -fetch_mode f
    }
}

post_process_commands
