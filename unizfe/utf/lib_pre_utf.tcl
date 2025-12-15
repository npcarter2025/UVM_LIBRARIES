## \file
#Pre utf evaluation translation script file.
#The file produced pre_utf_config.tcl is sourced by common.tcl for other tools

set UTF__IN_UTF_PRE_EVAL 1

source "$UTF_PATH/common.tcl"

## \internal
# utf__set_zcui_cwd
# saves the zCui process current working directory.
# \endinternal
proc utf__set_zcui_cwd {args} {
    writeConfig "set UTF_SYMBOLS_DB(UTF__ZCUI_CWD) [pwd] \n"
}


# Save zCui cwd for later use (e.g. by lib_vcs.tcl when evaluated from vcs)
utf__set_zcui_cwd

set PRE_UTF_SYMBOLS_DB(cmd_index) 0
set PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug) 0
set PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug_index) 0
set PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug_new_zprd) 0
set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_dut_ios) 0
set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_dut_ios_index) 0
set PRE_UTF_SYMBOLS_DB(csa) 0
set PRE_UTF_SYMBOLS_DB(csa_index) 0
set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_memory_ios) 0
set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_memory_ios_index) 0

## \ingroup csa
proc csa {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen csa
        error $errMsg
    }
    global PRE_UTF_SYMBOLS_DB

    set use_disable 0

    set argc [llength $args]

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -disable {
                set use_disable 1
            }
            -generate_header {
                # silently ignored
                incr i
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    if {$use_disable} {
        set PRE_UTF_SYMBOLS_DB(csa) 0
        # mark as if csa was never called:
        set PRE_UTF_SYMBOLS_DB(csa_index) 0
    } else {
        set PRE_UTF_SYMBOLS_DB(csa) 1
        set PRE_UTF_SYMBOLS_DB(csa_index) [incr PRE_UTF_SYMBOLS_DB(cmd_index)]
    }
}

proc utf__debug {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen debug
        error $errMsg
    }

    global PRE_UTF_SYMBOLS_DB
    set use_enable_offline_debug 0
    set use_enable_offline_debug_new_zprd 0
    set use_set_dyn_probes_on_dut_ios 0
    set use_set_dyn_probes_on_memory_ios 0
    set use_all 0

    set use_csa 0
    set csa_val "t"
    set use_csa_header 0
    set use_waveform_recons 0
    set use_waveform_recons_params 0

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -offline_debug -
            -use_offline_debug -
            -enable_offline_debug  {
                set val [utf__process__bool "enable_offline_debug" use_enable_offline_debug i args errMsg ValueOnly]
                if {$val == "t"} {
                    set PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug) 1
                } else {
                    set PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug) 0
                }
                set PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug_index) [incr PRE_UTF_SYMBOLS_DB(cmd_index)]
            }
            -offline_debug_params  {

                utf__process__param "offline_debug_params" use_enable_offline_debug_new_zprd i args param errMsg {incl_xtors}
                set param_names [array names param]
                foreach logic_element $param_names {
                    set logic_elem_val $param($logic_element)
                    switch -exact -- $logic_element {
                        incl_xtors {
                            set validBool [checkBool $logic_elem_val]
                            if {$validBool == 1} {
                                set PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug_new_zprd) 1
                            } elseif {$validBool == 0} {
                                set PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug_new_zprd) 0
                            } else {
                                # invalid argument
                                append errMsg "\"$logic_elem_val\": should be INCL_XTORS=<bool>\n"
                                exit_usage 2
                            }
                        }
                    }
                }
            }
            -set_dyn_probes_on_dut_ios {
                set val [utf__process__bool "set_dyn_probes_on_dut_ios" use_set_dyn_probes_on_dut_ios i args errMsg ValueOnly]
                if {$val == "t"} {
                    set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_dut_ios) 1
                } else {
                    set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_dut_ios) 0
                }
                set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_dut_ios_index) [incr PRE_UTF_SYMBOLS_DB(cmd_index)]
            }
            -set_dyn_probes_on_memory_ios {
                set val [utf__process__bool "set_dyn_probes_on_memory_ios" use_set_dyn_probes_on_memory_ios i args errMsg ValueOnly]
                if {$val == "t"} {
                    set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_memory_ios) 1
                } else {
                    set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_memory_ios) 0
                }
                set PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_memory_ios_index) [incr PRE_UTF_SYMBOLS_DB(cmd_index)]
            }
            -csa {
                set csa_val [utf__process__bool "" use_csa i args errMsg ValueOnly]
            }
            -csa_header {
                set use_csa_header 1
                incr i
            }
            -waveform_reconstruction {
                set wr_val [utf__process__bool "waveform_reconstruction" use_waveform_recons i args errMsg ValueOnly]
                if {$wr_val == "t"} {
                    debug -waveform_reconstruction_params {CSA=true, SIMZILLA=true, SWAVE=false}
                } else {
                    debug -waveform_reconstruction_params {CSA=false, SIMZILLA=false, SWAVE=false}
                }
            }
            -waveform_reconstruction_params {
                utf__process__param "waveform_reconstruction_params" use_waveform_recons_params i args param errMsg {csa simzilla swave}
                set param_names [array names param]
                foreach param_name $param_names {
                    set param_val $param($param_name)
                    switch -exact -- $param_name {
                        csa {
                            set use_csa $param_val
                        }
                        simzilla {
                        }
                        swave {
                        }
                        # all the legal values checked in utf__process__param
                    }
                }
            }
            -all -
            -verdi_db -
            -enable_hwtop_ports_access -
            -rtlname -
            -dumpvars_maxbits -
            -dumpports_maxbits -
            -set_dyn_probes_always_accessible -
            -always_accessible -
            -enable_bram_rw -
            -dut_io_accessibility -
            -add_clock_counters -
            -memory_backdoor -
            -memory_backdoor_instances -
            -advanced_command_file {
                #skip also argument
                incr i
            }
            -notifier {
                #skip also argument
                incr i
            }
            -notifier_params {
                #skip also argument
                incr i
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    if {$use_csa && $use_csa_header} {
        append errMsg "-csa and -csa_header "
        exit_usage 6
    }
    if {$use_csa && ($csa_val == "f")} {
        #disable csa
        set PRE_UTF_SYMBOLS_DB(csa) 0
        # mark as if csa was never called:
        set PRE_UTF_SYMBOLS_DB(csa_index) 0
    } elseif {$use_csa || $use_csa_header} {
        set PRE_UTF_SYMBOLS_DB(csa) 1
        set PRE_UTF_SYMBOLS_DB(csa_index) [incr PRE_UTF_SYMBOLS_DB(cmd_index)]
    }
}

set PRE_UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) -1 
set PRE_UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) -1 
set PRE_UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) -1 

## \ingroup performance
proc performance {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen performance
        error $errMsg
    }

    global PRE_UTF_SYMBOLS_DB
    set use_fetch_mode 0 
    set fetch_mode_val  "t"
    set use_zemi3_fm_opt 0 
    set zemi3_fm_opt_val  "f"
    set use_clock_cone_mcp 0 
    set clock_cone_mcp_val  "f"

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -fetch_mode {
                set fetch_mode_enabled [utf__process__bool "fetch_mode" use_fetch_mode i args errMsg ValueOnly]
                set PRE_UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) [expr "$fetch_mode_enabled == t"]
            }
            -zemi3_fm_opt {
                set zemi3_fm_opt_enabled [utf__process__bool "zemi3_fm_opt" use_zemi3_fm_opt i args errMsg ValueOnly]
                set PRE_UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) [expr "$zemi3_fm_opt_enabled == t"]
            }
            -zemi3_fm_mcp_opt -
            -zemi3_fm_hydra {
                incr i   
            }
            -clock_cone_mcp {
                set clock_cone_mcp_enabled [utf__process__bool "clock_cone_mcp" use_clock_cone_mcp i args errMsg ValueOnly]
                set PRE_UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) [expr "$clock_cone_mcp_enabled == t"]
            }
            -safe_mode -
            -safe_mode_params {
                # skip argument
                incr i
            }
            -dynamic_emu_stop_counter -
            -dynamic_emulation {
                # skip argument
                incr i
            }
            -clock_opt {
                # skip argument
                incr i
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
}
