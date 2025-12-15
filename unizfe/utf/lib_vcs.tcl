## \file
#VCS adapter script file - this is just a translator to call commands which are implemented inside VCS.
# For clarification this file will not generate any configuration file.

source "$UTF_PATH/common.tcl"

# This must be computed the exact same way that WHICH_ZFAST_LUT_COSTS_CMD is computed in lib_zfast.tcl,
# so that the LUTcost attributes produced here will correctly correlate with the
# LUTCost attributes produced in lib_zfast.tcl

set UTF_SYMBOLS_DB(WHICH_VCS_LUT_COSTS_CMD) 0

##\internal
##\internal
# global database for VCS commands.
# \endinternal
array set UTF__VCS_CMDS_DB {}
set UTF__VCS_CMDS_DB(cmd_index) 0
##\internal

#internal command to build config doc file.
# \endinternal
proc vcs_document_command { command_name is_internal args } {
    #document the internal commands passed to vcs.
    #command name:
    if { !$is_internal } {
        writeConfig "#\t"
    }
    writeConfig $command_name

    #now go over the command arguments if any
    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        writeConfig " "
        set arg [lindex $args $i]
        writeConfig $arg
        incr i
    }
    writeConfig "\n"
    if { $is_internal } {
        writeConfig "\n"
    }
}

##\internal
#internal command to build config doc file.
# \endinternal
proc vcs_document_internal_command { command_name args } {
    writeConfig "#internal command:\n"
    vcs_document_command $command_name 1 $args
}

##\internal
#internal command to build config doc file.
# \endinternal
proc vcs_document_original_command { command_name args } {
    writeConfig "#Original command:\n"
    vcs_document_command $command_name 0 $args
}
##\internal
#internal command to build config doc file.
# \endinternal
proc document_command { orig_cmd orig_args generated_cmd generated_args } {
    vcs_document_original_command $orig_cmd $orig_args
    vcs_document_internal_command $generated_cmd $generated_args
}

#Internal commands declarations:
#  These declarations are replaced with VCS command manager implementation.
#    since there can be several command managers inside VCS we need empty (documentation only)) declarations
#    for the managers which doesn't implement the internal commands.


##\internal
#vcs internal implemetation of UTF debug command.
# \endinternal
proc vcs_debug { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command debug $origargs vcs_debug $args
}

##\internal
#vcs internal implemetation of UTF fsdb command.
# \endinternal
proc vcs_fsdb { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command debug $origargs vcs_fsdb $args
}


##\internal
#vcs internal implemetation of UTF zemi3 command.
# \endinternal
proc vcs_zemi3 { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command zemi3 $origargs vcs_zemi3 $args
}

##\internal
#vcs internal implemetation of UTF scemi command.
# \endinternal
proc vcs_scemi { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command scemi $origargs vcs_scemi $args
}

##\internal
#vcs internal implemetation of UTF zemi3 zemi4 and zcei commands.
# \endinternal
proc vcs_uc_xtor_options { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command [lindex [info level 1] 0] $origargs vcs_uc_xtor_options $args
}

##\internal
#vcs internal implemetation of UTF memories -flops 
# \endinternal
proc vcs_pre_elab_memories { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command memories $origargs vcs_pre_elab_memories $args
}

##\internal
#vcs internal implemetation of UTF clock_config command post elab options
# \endinternal
proc vcs_clock_config { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command clock_config $origargs vcs_clock_config $args
}


##\internal
#vcs internal implementation of UTF clocks -add_internal_clock command post elab options
# \endinternal
proc vcs_clocks { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command clocks $origargs vcs_clocks $args
}

##\internal
#vcs internal implemetation of UTF xtors command post elab options
# \endinternal
proc vcs_post_elab_xtors { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command xtors $origargs vcs_post_elab_xtors $args
}

##\internal
#vcs internal implemetation of UTF xtors command pre elab options
# \endinternal
proc vcs_pre_elab_xtors { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command xtors $origargs vcs_pre_elab_xtors $args
}

##\internal
#vcs internal implemetation of UTF debug command pre elab options
# \endinternal
proc vcs_pre_elab_debug { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command debug $origargs vcs_pre_elab_debug $args
}

##\internal
#vcs internal implemetation of UTF memories command 
# \endinternal
proc vcs_post_elab_memories { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command memories $origargs vcs_post_elab_memories $args
}

##\internal
#vcs internal implementation of assertion_synthesis command.
# \endinternal
proc vcs_pre_elab_assertion_synthesis {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command assertion_synthesis  $origargs vcs_pre_elab_assertion_synthesis $args
}

##\internal
#vcs internal implementation of assertion_synthesis command.
# \endinternal
proc vcs_post_elab_assertion_synthesis {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command assertion_synthesis  $origargs vcs_post_elab_assertion_synthesis $args
}

##\internal
#vcs internal implementation of dpi_synthesis command.
# \endinternal
proc vcs_dpi_synthesis {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command dpi_synthesis  $origargs vcs_dpi_synthesis $args
}

##\internal
#vcs internal implemetation of probe_signals command.
# \endinternal
proc vcs_probe_signals {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command probe_signals $origargs vcs_probe_signals $args
}

##\internal
#vcs internal implemetation of set_power_profile command.
# \endinternal
proc vcs_set_power_profile {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command set_power_profile $origargs vcs_set_power_profile $args
}

##\internal
#vcs internal implemetation of power_profile command.
# \endinternal
proc vcs_power_profile {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command power_profile $origargs vcs_power_profile $args
}

##\internal
#vcs internal implemetation of notifier command.
# \endinternal
proc vcs_notifier {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command notifier $origargs vcs_notifier $args
}

##\internal
#vcs internal implemetation of eco command.
# \endinternal
proc vcs_eco {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command eco $origargs vcs_eco $args
}

##\internal
#vcs internal implemetation of set_sw_control_signal command.
# \endinternal
proc vcs_set_sw_control_signal {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command set_sw_control_signal $origargs vcs_set_sw_control_signal $args
}

##\internal
#vcs internal implemetation of set_trigger command.
# \endinternal
proc vcs_set_trigger {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command set_trigger $origargs vcs_set_trigger $args
}

##\internal
#vcs internal implemetation of force_dyn command.
# \endinternal
proc vcs_force_dyn {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command force_dyn $origargs vcs_force_dyn $args
}

##\internal
#vcs internal implemetation of optimization command translate to zview command.
# \endinternal
proc vcs_zview {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command optimization  $origargs vcs_zview $args
}

##\internal
#vcs internal implemetation of optimization command.
# \endinternal
proc vcs_optimization {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command optimization  $origargs vcs_optimization $args
}

proc vcs_set_hwtop {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command set_hwtop $origargs vcs_set_hwtop $args
}

proc vcs_load_edif {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command load_edif $origargs vcs_load_edif $args
}

##\internal
#vcs internal implemetation of synthesis -blackbox \<list> command.
# \endinternal
proc vcs_pre_elab_force_bb {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command synthesis  $origargs vcs_pre_elab_force_bb $args
}

##\internal
#vcs internal implemetation of synthesis -blackbox \<list> command.
# \endinternal
proc vcs_post_elab_force_bb {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command synthesis  $origargs vcs_post_elab_force_bb $args
}

##\internal
#vcs internal implemetation of synthesis -full_blackbox \<list> command.
# \endinternal
proc vcs_force_full_bb {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command synthesis  $origargs vcs_force_bb $args
}


##\internal
#vcs internal implemetation of synthesis -dont_make_bbox \<list> command.
# \endinternal
proc vcs_dont_make_bbox {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command synthesis  $origargs vcs_dont_make_bbox $args
}

##\internal
#vcs internal implemetation of synthesis -blackbox_path \<list> command.
# \endinternal
proc vcs_force_instance_bb {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command synthesis  $origargs vcs_force_instance_bb $args
}

##\internal
#vcs internal implemetation of synthesis -allow_upward_xmr_inside_interface \<bool> command.
# \endinternal
proc vcs_upxmr_sv_intf {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command synthesis  $origargs vcs_upxmr_sv_intf $args
}

##\internal
#vcs internal implemetation of blackbox command.
proc vcs_blackbox {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command blackbox  $origargs vcs_blackbox $args
}

##\internal
#vcs internal implemetation of force command.
proc vcs_force {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command force  $origargs vcs_force $args
}

##\internal
#vcs internal implemetation of zinject command.
proc vcs_zinject {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command zinject  $origargs vcs_zinject $args
}

##\internal
#vcs internal implemetation of zgate command.
proc vcs_zgate {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command zgate  $origargs vcs_gate $args
}

##\internal
#vcs internal implemetation of synthesis -advanced_command_file \<file> command.
# \endinternal
proc vcs_setUserHcsrcFile {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command synthesis  $origargs vcs_setUserHcsrcFile $args
}

proc vcs_uc_synth_opts {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command synthesis  $origargs vcs_uc_synth_opts $args
}

proc vcs_design_transform_opts {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command design  $origargs vcs_design_transform_opts $args
}

proc vcs_smart_zice_config {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command smart_zice_config  $origargs vcs_smart_zice_config $args
}

proc vcs_verilog_force_release {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command verilog_force_release  $origargs vcs_verilog_force_release $args
}
proc vcs_track {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command verilog_force_release  $origargs vcs_track $args
}


proc vcs_probe_config {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command probe_config  $origargs vcs_probe_config $args
}


##\internal
#vcs internal implementation of coverage enable/disable command
# \endinternal
proc vcs_coverage {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command coverage  $origargs vcs_coverage $args
}

##\internal
#vcs internal implementation of defmapping command
# \endinternal
proc vcs_defmapping {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command defmapping  $origargs vcs_defmapping $args
}

##\internal
#vcs internal implemetation of profile command.
# \endinternal
proc vcs_profile { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command profile $origargs vcs_profile $args
}

##\internal
#vcs internal implemetation of profile compile command.
# \endinternal
proc vcs_profile_compile { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command profile $origargs vcs_profile_compile $args
}

##\internal
#vcs internal implemetation of csa command.
proc vcs_csa { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command csa $origargs vcs_csa $args
}

##\internal
#vcs internal implemetation generic resolving module names for BE usage.
# \endinternal
proc vcs_resolve_for_BE { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command [lindex [info level 1] 0] $origargs vcs_resolve_for_BE $args
}

##\internal
#vcs internal implemetation of memory_preferences command.
# \endinternal
proc vcs_memory_preferences { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command memory_preferences $origargs vcs_memory_preferences $args
}

##\internal
#vcs internal implemetation of set_power_estimation command.
# \endinternal
proc vcs_set_power_estimation {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command set_power_estimation $origargs vcs_set_power_estimation $args
}

##\internal
#vcs internal implemetation of clock_delay command.
# \endinternal
proc vcs_clock_delay {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command clock_delay $origargs vcs_clock_delay $args
}

##\internal
#vcs internal implemetation of encrypted_mod command.
# \endinternal
proc vcs_encrypted_mod {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command encrypted_mod $origargs vcs_encrypted_mod $args
}

##\internal
#vcs internal implemetation of simz command.
proc vcs_simz { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command simz $origargs vcs_simz $args
}

##\internal
#vcs internal implemetation of UTF performance command.
# \endinternal
proc vcs_performance { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command performance $origargs vcs_performance $args
}

##\internal
#vcs internal implemetation of UTF hdl_cosim command.
# \endinternal
proc vcs_hdl_cosim { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command hdl_cosim $origargs vcs_hdl_cosim $args
}

##\internal
#vcs internal implemetation of signature command.
# \endinternal
proc vcs_signature {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command signature $origargs vcs_signature $args
}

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
    global UTF_SYMBOLS_DB
    set cmd "vcs_csa"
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
        set UTF_SYMBOLS_DB(USE_CSA) 0
        set UTF_SYMBOLS_DB(USE_CSA_HEADER) 0
    } else {
        if {!$UTF_SYMBOLS_DB(USE_CSA_HEADER)} {
            set UTF_SYMBOLS_DB(CSA_CMD) $cmd
        }
        set UTF_SYMBOLS_DB(USE_CSA) 1
    }
}

proc utf__debug_notifier_reset  {} {
    global UTF_SYMBOLS_DB
    set UTF_SYMBOLS_DB(DEBUG_NOTIFIER) 0
    set UTF_SYMBOLS_DB(DEBUG_UIP_SIGNAL_FILE) ""
    set UTF_SYMBOLS_DB(DEBUG_UIP_CEL_FILE) ""
    set UTF_SYMBOLS_DB(DEBUG_UIP_OPT) ""
    set UTF_SYMBOLS_DB(DEBUG_UIP_MSG_CNL) ""
    set UTF_SYMBOLS_DB(DEBUG_UIP_PRESERVE_BITS) ""
    set UTF_SYMBOLS_DB(DEBUG_UIP_UDP_WIDTH) ""
    set UTF_SYMBOLS_DB(DEBUG_UIP_UDP_NUM) ""
}

utf__debug_notifier_reset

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
    set cmd_dbg "vcs_debug"
    set use_enable_offline_debug 0
    set use_enable_offline_debug_new_zprd 0
    set use_set_dyn_probes_on_memory_ios 0
    set use_rtlname 0
    set use_select 0
    set use_enable_hwtop_ports_access  0

    set cmd_fsdb "vcs_fsdb"
    set use_dumpvars_maxbits 0
    set use_dumpports_maxbits 0

    global UTF_SYMBOLS_DB
    set use_csa 0
    set csa_val "t"
    set use_csa_header 0
    set cmd_csa "vcs_csa"

    set use_memory_backdoor_instances 0
    set use_all 0
    set use_waveform_recons 0
    set use_waveform_recons_params 0

    set use_notifier 0
    set use_notifier_params 0
    set use_uip_signal_file 0
    set use_uip_opt 0
    set use_uip_msg_cnl 0
    set use_uip_preserve_bits 0
    set use_uip_cel_file 0
    set use_uip_udp_width 0
    set use_uip_udp_num 0
    set old_notifier_val $UTF_SYMBOLS_DB(DEBUG_NOTIFIER)

    set vis_type 0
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
                    set UTF_SYMBOLS_DB(USE_OFFLINE_DBG) 1
                } else {
                    set UTF_SYMBOLS_DB(USE_OFFLINE_DBG) 0
                }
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
                                set UTF_SYMBOLS_DB(USE_OFFLINE_DBG_NEW_ZPRD) 1
                            } elseif {$validBool == 0} {
                                set UTF_SYMBOLS_DB(USE_OFFLINE_DBG_NEW_ZPRD) 0
                            } else {
                                # invalid argument
                                exit_usage 2
                            }
                        }
                    }
                }
            }
            -set_dyn_probes_on_memory_ios {
                append cmd_dbg [utf__process__bool "set_dyn_probes_on_memory_ios" use_set_dyn_probes_on_memory_ios i args errMsg]
            }
            -enable_hwtop_ports_access {
                if {$use_enable_hwtop_ports_access} {
                    append errMsg "Can only specify a single -enable_hwtop_ports_access switch per debug command"
                    exit_usage 1
                }
                set use_enable_hwtop_ports_access 1
                set vis_type [lindex $args [incr i]]
                switch -exact -- $vis_type {
                    all -
                    none -
                    input -
                    output -
                    inout -
                    select -
                    none { }
                    default {
                        # unrecognized option
                        append errMsg "Illegal value specified for -enable_hwtop_ports_access switch."
                        append errMsg "\"$vis_type\" "
                        exit_usage 16
                    }
                }
                append cmd_dbg " -enable_hwtop_ports_access $vis_type"
            }
            -rtlname {
                append cmd_dbg [utf__process__list "rtlname" use_rtlname i args errMsg]
            }
            -dumpvars_maxbits {
                append cmd_fsdb [utf__process__none_neg_int "dumpvars_maxbits" use_dumpvars_maxbits i args errMsg]
            }
            -dumpports_maxbits {
                append cmd_fsdb [utf__process__none_neg_int "dumpports_maxbits" use_dumpports_maxbits i args errMsg]
            }
            -csa {
                set csa_val [utf__process__bool "" use_csa i args errMsg ValueOnly]
            }
            -csa_header {
                append cmd_csa [utf__process__bool "generate_header" use_csa_header i args errMsg]
            }
            -memory_backdoor_instances {
                append cmd_dbg [utf__process__list "memory_backdoor_instances" use_memory_backdoor_instances i args errMsg]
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
                            debug -csa $param_val
                            #append cmd_csa [utf__process__bool "generate_header" use_csa_header i args errMsg]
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
            -set_dyn_probes_always_accessible -
            -always_accessible -
            -enable_bram_rw -
            -dut_io_accessibility -
            -set_dyn_probes_on_dut_ios -
            -add_clock_counters -
            -memory_backdoor -
            -advanced_command_file {
                #skip also argument
                incr i
            }
            -notifier {
                set UTF_SYMBOLS_DB(DEBUG_NOTIFIER) [utf__process__enum "notifier" {UIP ASN false} use_notifier i args errMsg ValueOnly]
                if {$UTF_SYMBOLS_DB(DEBUG_NOTIFIER) == "false"} {
                    utf__debug_notifier_reset
                }
            }
            -notifier_params {
                utf__process__param "notifier_params" use_notifier_params i args param errMsg {uip_signal_file uip_opt uip_msg_cnl uip_preserve_bits \
                        uip_cel_file uip_udp_num uip_udp_width asn_mode asn_max_fanins asn_max_bits asn_zcore_only}
                set param_names [array names param]
                foreach param_name $param_names {
                    set new_args [list]
                    lappend new_args $param($param_name)
                    set new_argc -1
                    switch -exact -- $param_name {
                        uip_signal_file {
                            set UTF_SYMBOLS_DB(DEBUG_UIP_SIGNAL_FILE) [utf__process__file "signal_list" use_uip_signal_file new_argc new_args errMsg]
                        }
                        uip_cel_file {
                            set UTF_SYMBOLS_DB(DEBUG_UIP_CEL_FILE) [utf__process__file "cel_file" use_uip_cel_file new_argc new_args errMsg]
                        }
                        uip_opt {
                            set UTF_SYMBOLS_DB(DEBUG_UIP_OPT) [utf__process__enum "optimize" {capacity balanced performance} use_uip_opt new_argc new_args errMsg]
                        }
                        uip_msg_cnl {
                            set UTF_SYMBOLS_DB(DEBUG_UIP_MSG_CNL) [utf__process__enum "msg_channels" {1 2 4} use_uip_msg_cnl new_argc new_args errMsg]
                        }
                        uip_preserve_bits {
                            set UTF_SYMBOLS_DB(DEBUG_UIP_PRESERVE_BITS) [utf__process__none_neg_int "preserve_bits" use_uip_preserve_bits new_argc new_args errMsg]
                        }
                        uip_udp_width {
                            set UTF_SYMBOLS_DB(DEBUG_UIP_UDP_WIDTH) [utf__process__enum "udp_width" {31 16} use_uip_udp_width new_argc new_args errMsg]
                        }
                        uip_udp_num {
                            set UTF_SYMBOLS_DB(DEBUG_UIP_UDP_NUM) [utf__process__none_neg_int "udp_num" use_uip_udp_num new_argc new_args errMsg]
                        }
                    }
                }
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    if {$old_notifier_val != 0 && $UTF_SYMBOLS_DB(DEBUG_NOTIFIER) != 0 && $old_notifier_val != $UTF_SYMBOLS_DB(DEBUG_NOTIFIER)} {
        append errMsg "Mutually exclusive values between commands -notifier: ASN and UIP\n"
        exit_usage 4
    }

    if {$use_notifier_params && ($UTF_SYMBOLS_DB(DEBUG_NOTIFIER) != "uip")} {
        if {$use_uip_signal_file || $use_uip_cel_file || $use_uip_opt || $use_uip_msg_cnl || \
                    $use_uip_preserve_bits || $use_uip_udp_width || $use_uip_udp_num} {
            append errMsg "UIP parameters cannot be used unless UIP is enabled using \"debug -notifier UIP\"\n"
            exit_usage 4
        }
    }

    if {($use_rtlname || ($vis_type == "select"))} {
        if {!($use_rtlname && $use_enable_hwtop_ports_access && ($vis_type == "select"))} {
            append errMsg "-rtlname option must be specified with -enable_hwtop_ports_access select"
            exit_usage 2        
        }
    }
    if {($use_dumpvars_maxbits || $use_dumpports_maxbits)} {
        [eval $cmd_fsdb]
    }
    [eval $cmd_dbg]

    if {$use_csa} {
        if {$use_csa_header} {
            append errMsg "-csa and -csa_header "
            exit_usage 6
        }
        if {$csa_val == "f"} {
            set UTF_SYMBOLS_DB(USE_CSA) 0
            set UTF_SYMBOLS_DB(USE_CSA_HEADER) 0
        } else {
            set UTF_SYMBOLS_DB(USE_CSA) 1
            set UTF_SYMBOLS_DB(CSA_CMD) $cmd_csa
        }
    } elseif {$use_csa_header} {
        set UTF_SYMBOLS_DB(USE_CSA) 1
        set UTF_SYMBOLS_DB(USE_CSA_HEADER) 1
        set UTF_SYMBOLS_DB(CSA_CMD) $cmd_csa
    }
}

## \internal
# utf__process__zemi_options
# \endinternal
proc utf__process__zemi_options { return_zemi_opt use_vcs_zemi use_instance_ind error_arg arg_index args_var} {
    upvar $return_zemi_opt parsed_zemi_opt
    upvar $use_vcs_zemi use_zemi_opt
    upvar $use_instance_ind use_instance
    upvar $error_arg errMsg
    upvar $arg_index i
    upvar $args_var args
    set errMsg "\n"

    # general zemi xtor options - variable initialization
    set use_module 0
    set use_allow_streaming 0
    set use_start_in_back_to_back 0
    set use_support_dollar_display 0
    set use_reduce_control_paths 0
    set use_do_profiling 0
    set use_streaming_is_default 0
    set use_task_streaming_is_default 0
    set use_emit_initial 0
    set use_hard_max_out_port_width 0
    set use_hard_max_in_port_width 0
    set use_auto_flush_interval 0
    set use_buffered_out_ports_disable 0
    set use_buffered_out_ports_default_width 0
    set use_buffered_out_ports_regardless 0
    set use_port_optimization_mode 0
    set use_profile_counters_width 0
    set use_max_out_port_width 0
    set use_max_in_port_width 0
    set use_port_width_slop_percent 0
    set use_all_tf_args_are_automatic 0
    set use_external_controlled_clocks 0
    set use_allow_mixed_design_clocks 0
    set use_exports_excluded_from_back_to_back 0
    set use_max_loop_iterations 0
    set use_max_clocked_loop_iterations 0
    set use_merge_multiple_comb_writers 0
    set use_transform_latch 0
    set use_debug_zemi_behav 0
    upvar use_default_cclk use_default_cclk
    set use_default_cclk 0
    set use_sample_clock_mode 0
    set use_timestamp 0
    set use_sample_clock_opt 0
    set use_rt_diag 0
    set use_rt_config 0
    set use_resolve_events_globally 0
    set use_zemi_opt 0
    set use_async_reset_init 0
    set use_optimize_dpi_constant_args 0
    set use_treat_warnings_as_errors 0
    set use_fm_dpi_mcp 0
    set use_call_final_import 0
    set use_delayed_dpi 0
    set use_deterministic_dpi 0
    set use_heartbeat_period 0
    set use_streaming_dpi_opt 0

    set arg [lindex $args $i]
    switch -exact -- $arg {
        -module {
            append parsed_zemi_opt [utf__process__list "module" use_module i args errMsg]
        }
        -allow_streaming {
            append parsed_zemi_opt [utf__process__bool "allow_streaming" use_allow_streaming i args errMsg]
        }
        -start_in_back_to_back {
            append parsed_zemi_opt [utf__process__bool "start_in_back_to_back" use_start_in_back_to_back i args errMsg]
        }
        -support_dollar_display {
            append parsed_zemi_opt [utf__process__bool "support_dollar_display" use_support_dollar_display i args errMsg]
        }
        -reduce_control_paths {
            append parsed_zemi_opt [utf__process__bool "reduce_control_paths" use_reduce_control_paths i args errMsg]
        }
        -do_profiling {
            append parsed_zemi_opt [utf__process__bool "do_profiling" use_do_profiling i args errMsg]
        }
        -streaming_is_default {
            append parsed_zemi_opt [utf__process__bool "streaming_is_default" use_streaming_is_default i args errMsg]
        }
        -task_streaming_is_default {
            append parsed_zemi_opt [utf__process__bool "task_streaming_is_default" use_task_streaming_is_default i args errMsg]
        }
        -emit_initial {
            append parsed_zemi_opt [utf__process__bool "emit_initial" use_emit_initial i args errMsg]
        }
        -hard_max_out_port_width {
            append parsed_zemi_opt [utf__process__pos_int "hard_max_out_port_width" use_hard_max_out_port_width i args errMsg]
        }
        -hard_max_in_port_width {
            append parsed_zemi_opt [utf__process__pos_int "hard_max_in_port_width" use_hard_max_in_port_width i args errMsg]
        }
        -auto_flush_interval {
            append parsed_zemi_opt [utf__process__pos_int "auto_flush_interval" use_auto_flush_interval i args errMsg]
        }
        -buffered_out_ports_disable {
            append parsed_zemi_opt [utf__process__bool "buffered_out_ports_disable" use_buffered_out_ports_disable i args errMsg]
        }
        -buffered_out_ports_default_width {
            append parsed_zemi_opt [utf__process__pos_int "buffered_out_ports_default_width" use_buffered_out_ports_default_width i args errMsg]
        }
        -buffered_out_ports_regardless {
            append parsed_zemi_opt [utf__process__bool "buffered_out_ports_regardless" use_buffered_out_ports_regardless i args errMsg]
        }
        -port_optimization_mode {
            append parsed_zemi_opt [utf__process__pos_int "port_optimization_mode" use_port_optimization_mode i args errMsg]
        }
        -profile_counters_width {
            append parsed_zemi_opt [utf__process__pos_int "profile_counters_width" use_profile_counters_width i args errMsg]
        }
        -max_out_port_width {
            append parsed_zemi_opt [utf__process__pos_int "max_out_port_width" use_max_out_port_width i args errMsg]
        }
        -max_in_port_width {
            append parsed_zemi_opt [utf__process__pos_int "max_in_port_width" use_max_in_port_width i args errMsg]
        }
        -port_width_slop_percent {
            append parsed_zemi_opt [utf__process__pos_int "port_width_slop_percent" use_port_width_slop_percent i args errMsg]
        }
        -all_tf_args_are_automatic {
            append parsed_zemi_opt [utf__process__bool "all_tf_args_are_automatic" use_all_tf_args_are_automatic i args errMsg]
        }
        -external_controlled_clocks {
            if {$use_external_controlled_clocks} {
                # already processed/duplicate command
                append errMsg "-external_controlled_clocks "
                exit_usage 1
            } else {
                append parsed_zemi_opt " -external_controlled_clocks \{"
                set external_controlled_clocks_list [lindex $args [incr i]]
                set nexternal_controlled_clocks [llength $external_controlled_clocks_list]
                if {$nexternal_controlled_clocks < 1} {
                    append errMsg "-external_controlled_clocks "
                    exit_usage 7
                }
                set ni 0
                while {$ni < $nexternal_controlled_clocks} {
                    append parsed_zemi_opt " "
                    append parsed_zemi_opt [lindex $external_controlled_clocks_list $ni]
                    incr ni
                }
                set use_external_controlled_clocks 1
                append parsed_zemi_opt "\}"
            }
        }
        -allow_mixed_design_clocks {
            append parsed_zemi_opt [utf__process__bool "allow_mixed_design_clocks" use_allow_mixed_design_clocks i args errMsg]
        }
        -exports_excluded_from_back_to_back {
            if {$use_exports_excluded_from_back_to_back} {
                # already processed/duplicate command
                append errMsg "-exports_excluded_from_back_to_back "
                exit_usage 1
            } else {
                append parsed_zemi_opt " -exports_excluded_from_back_to_back \{"
                set exports_excluded_from_back_to_back_list [lindex $args [incr i]]
                set nexports_excluded_from_back_to_back [llength $exports_excluded_from_back_to_back_list]
                if {$nexports_excluded_from_back_to_back < 1} {
                    append errMsg "-exports_excluded_from_back_to_back "
                    exit_usage 7
                }
                set ni 0
                while {$ni < $nexports_excluded_from_back_to_back} {
                    append parsed_zemi_opt " "
                    append parsed_zemi_opt [lindex $exports_excluded_from_back_to_back_list $ni]
                    incr ni
                }
                set use_exports_excluded_from_back_to_back 1
                append parsed_zemi_opt "\}"
            }
        }
        -max_loop_iterations {
            append parsed_zemi_opt [utf__process__pos_int "max_loop_iterations" use_max_loop_iterations i args errMsg]
        }
        -max_clocked_loop_iterations {
            append parsed_zemi_opt [utf__process__pos_int "max_clocked_loop_iterations" use_max_clocked_loop_iterations i args errMsg]
        }
        -merge_multiple_comb_writers {
            append parsed_zemi_opt [utf__process__bool "merge_multiple_comb_writers" use_merge_multiple_comb_writers i args errMsg]
        }
        -transform_latch {
            append parsed_zemi_opt [utf__process__bool "transform_latch" use_transform_latch i args errMsg]
        }
        -debug_zemi_behav {
            append parsed_zemi_opt [utf__process__bool "debug_zemi_behav" use_debug_zemi_behav i args errMsg]
        }
        -default_cclk {
            append parsed_zemi_opt [utf__process__string "default_cclk" use_default_cclk i args errMsg]
        }
        -sample_clock_mode {
            append parsed_zemi_opt [utf__process__bool "sample_clock_mode" use_sample_clock_mode i args errMsg]
        }
        -timestamp {
            append parsed_zemi_opt [utf__process__bool "timestamp" use_timestamp i args errMsg]
        }
        -protolink {
            append errMsg " -protolink option is no longer supported. please use sim-xl mode"
            exit_usage 1
        }
        -sample_clock_opt {
            append parsed_zemi_opt [utf__process__bool "sample_clock_opt" use_sample_clock_opt i args errMsg]
        }
        -rt_diag {
            append parsed_zemi_opt [utf__process__bool "rt_diag" use_rt_diag i args errMsg]
        }
        -rt_config {
            append parsed_zemi_opt [utf__process__bool "rt_config" use_rt_config i args errMsg]
        }
        -resolve_events_globally {
            append parsed_zemi_opt [utf__process__bool "resolve_events_globally" use_resolve_events_globally i args errMsg]
        }
        -async_reset_init {
            append parsed_zemi_opt [utf__process__bool "async_reset_init" use_async_reset_init i args errMsg]
        }
        -optimize_dpi_constant_args {
            append parsed_zemi_opt [utf__process__bool "optimize_dpi_constant_args" use_optimize_dpi_constant_args i args errMsg]
        }
        -treat_warnings_as_errors {
            append parsed_zemi_opt [utf__process__bool "treat_warnings_as_errors" use_treat_warnings_as_errors i args errMsg]
        }
        -fm_dpi_mcp {
            append parsed_zemi_opt [utf__process__pos_int "fm_dpi_mcp" use_fm_dpi_mcp i args errMsg]
        }
        -call_final_import {
            append parsed_zemi_opt [utf__process__bool "call_final_import" use_call_final_import i args errMsg]
        }
        -delayed_dpi {
            append parsed_zemi_opt [utf__process__bool "delayed_dpi" use_delayed_dpi i args errMsg]
        }
        -deterministic_dpi {
            append parsed_zemi_opt [utf__process__bool "deterministic_dpi" use_deterministic_dpi i args errMsg]
        }
        -heartbeat_period {
            append parsed_zemi_opt [utf__process__pos_int "heartbeat_period" use_heartbeat_period i args errMsg]
        }
        -streaming_dpi_opt {
            append parsed_zemi_opt [utf__process__bool "streaming_dpi_opt" use_streaming_dpi_opt i args errMsg]
        }
        default {
            # unrecognized option
            return 0
        }
    }
    if {        $use_allow_streaming || \
                $use_start_in_back_to_back || \
                $use_support_dollar_display ||\
                $use_reduce_control_paths ||\
                $use_do_profiling || \
                $use_streaming_is_default || \
                $use_task_streaming_is_default || \
                $use_emit_initial || \
                $use_hard_max_out_port_width || \
                $use_hard_max_in_port_width || \
                $use_auto_flush_interval || \
                $use_buffered_out_ports_disable || \
                $use_buffered_out_ports_default_width || \
                $use_buffered_out_ports_regardless || \
                $use_port_optimization_mode || \
                $use_profile_counters_width || \
                $use_max_out_port_width || \
                $use_max_in_port_width || \
                $use_port_width_slop_percent || \
                $use_all_tf_args_are_automatic || \
                $use_external_controlled_clocks || \
                $use_allow_mixed_design_clocks || \
                $use_exports_excluded_from_back_to_back || \
                $use_max_loop_iterations || \
                $use_max_clocked_loop_iterations || \
                $use_merge_multiple_comb_writers || \
                $use_transform_latch || \
                $use_debug_zemi_behav || \
                $use_default_cclk || \
                $use_sample_clock_mode ||\
                $use_timestamp ||\
                $use_sample_clock_opt || \
                $use_rt_config || \
                $use_rt_diag || \
                $use_resolve_events_globally || \
                $use_async_reset_init || \
                $use_optimize_dpi_constant_args || \
                $use_treat_warnings_as_errors || \
		$use_fm_dpi_mcp || \
	        $use_call_final_import || \
	        $use_delayed_dpi || \
	        $use_deterministic_dpi || \
	        $use_heartbeat_period || \
                $use_streaming_dpi_opt} {
        set use_zemi_opt 1
    }
    if {$use_instance} {
        if {$use_zemi_opt} {
            append errMsg "-instance and"
            append errMsg " (-allow_streaming|"
            append errMsg "-start_in_back_to_back|"
            append errMsg "-support_dollar_display|"
            append errMsg "-reduce_control_paths|"
            append errMsg "-do_profiling|"
            append errMsg "-streaming_is_default|"
            append errMsg "-task_streaming_is_default|"
            append errMsg "-emit_initial|"
            append errMsg "-hard_max_out_port_width|"
            append errMsg "-hard_max_in_port_width|"
            append errMsg "-auto_flush_interval|"
            append errMsg "-buffered_out_ports_disable|"
            append errMsg "-buffered_out_ports_default_width|"
            append errMsg "-buffered_out_ports_regardless|"
            append errMsg "-port_optimization_mode|"
            append errMsg "-profile_counters_width|"
            append errMsg "-max_out_port_width|"
            append errMsg "-max_in_port_width|"
            append errMsg "-port_width_slop_percent|"
            append errMsg "-all_tf_args_are_automatic|"
            append errMsg "-external_controlled_clocks|"
            append errMsg "-allow_mixed_design_clocks|"
            append errMsg "-exports_excluded_from_back_to_back|"
            append errMsg "-max_loop_iterations|"
            append errMsg "-max_clocked_loop_iterations|"
            append errMsg "-merge_multiple_comb_writers|"
            append errMsg "-transform_latch|"
            append errMsg "-debug_zemi_behav|"
            append errMsg "-default_cclk|"
            append errMsg "-sample_clock_mode|"
            append errMsg "-timestamp|"
            append errMsg "-sample_clock_opt|"
            append errMsg "-rt_config|"
            append errMsg "-rt_diag|"
            append errMsg "-resolve_events_globally|"
            append errMsg "-async_reset_init|"
            append errMsg "-optimize_dpi_constant_args|"
            append errMsg "-treat_warnings_as_errors|"
            append errMsg "-fm_dpi_mcp|"
	    append errMsg "-call_final_import|"
	    append errMsg "-delayed_dpi|"
	    append errMsg "-deterministic_dpi|"
	    append errMsg "-heartbeat_period|"
	    append errMsg "-streaming_dpi_opt)"

            #Options are mutually exclusive
            exit_usage 6
        }
    }
    return 1
}



## \ingroup zemi3
proc zemi3 {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen zemi3
        error $errMsg
    }

    # xtor option for zemi3.
    set cmdXtorOptions "vcs_uc_xtor_options -type zemi3 "
    set use_module 0
    set use_instance 0
    set use_debug 0
    set use_edge_enable 0
    set use_disable 0
    set use_xtor_options 0
    set use_advanced_synth_command_file 0
    set use_disable_all_xtors 0

    set cmdZemiOptions ""
    set use_vcs_zemi3 0
    set use_sample_clock_mode 0
    set use_rt_diag 0
    set use_rt_config 0
    set use_resolve_events_globally 0
    set use_timestamp 0
    set use_async_reset_init 0
    set use_default_cclk 0
    set use_optimize_dpi_constant_args 0
    set use_treat_warnings_as_errors 0
    set use_fm_dpi_mcp 0
    set use_call_final_import 0
    set use_delayed_dpi 0
    set use_deterministic_dpi 0
    set use_heartbeat_period 0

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
            -xtors {
                append errMsg " -xtors option is obsolete please use -module option instead"
                exit_usage 0
            }
            -advanced_synth_command_file {
                append cmdXtorOptions [utf__process__file "advanced_synth_command_file" use_advanced_synth_command_file i args errMsg]
            }
            -module {
                set tmp [utf__process__list "module" use_module i args errMsg]
                append cmdXtorOptions $tmp
                append cmdZemiOptions $tmp
            }
            -instance {
                append  cmdXtorOptions [utf__process__list "instance" use_instance i args errMsg]
            }
            -debug {
                append  cmdXtorOptions [utf__process__bool "debug" use_debug i args errMsg]
            }
            -edge_enable {
                append  cmdXtorOptions [utf__process__bool "edge_enable" use_edge_enable i args errMsg]
            }
            -disable {
                append  cmdXtorOptions [utf__process__string "disable" use_disable i args errMsg]
            }
            -disable_all_xtors {
                append  cmdXtorOptions [utf__process__bool "disable_all_xtors" use_disable_all_xtors i args errMsg]
            }
            -timestamp {
                set use_timestamp 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -sample_clock_mode {
                set use_sample_clock_mode 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -rt_diag {
                set use_rt_diag 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -rt_config {
                set use_rt_config 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -resolve_events_globally {
                set use_resolve_events_globally 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -async_reset_init {
                set use_async_reset_init 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -default_cclk {
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -optimize_dpi_constant_args {
                set use_optimize_dpi_constant_args 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -treat_warnings_as_errors {
                set use_treat_warnings_as_errors 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -fm_dpi_mcp {
                set use_fm_dpi_mcp 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -call_final_import {
                set use_call_final_import 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -delayed_dpi {
                set use_delayed_dpi 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -deterministic_dpi {
                set use_deterministic_dpi 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            -heartbeat_period {
                set use_heartbeat_period 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args
            }
            default {
                # process zemi options
                if { ! [utf__process__zemi_options cmdZemiOptions use_vcs_zemi3 use_instance errMsg i args] } {
                    # unrecognized option
                    append errMsg "\"$arg\" "
                    exit_usage 16
                }
            }
        }
        incr i
    }
    if {$use_debug || $use_edge_enable || $use_disable || $use_advanced_synth_command_file || $use_disable_all_xtors} {
        set use_xtor_options 1
    }

    if {$use_instance} {
        if {!$use_debug && !$use_edge_enable && !$use_disable} {
            append errMsg "-instance and (-debug|-edge_enable|-disable)"
            #Options must be used together
            exit_usage 17
        }
        if {$use_advanced_synth_command_file} {
            append errMsg "-advanced_synth_command_file and -instance "
            #Options are mutually exclusive:
            exit_usage 6
        }
        if {$use_disable_all_xtors} {
            append errMsg "-disable_all_xtors and -instance "
            #Options are mutually exclusive:
            exit_usage 6
        }
    }

    if {$use_sample_clock_mode || $use_rt_diag || $use_rt_config || $use_resolve_events_globally || $use_async_reset_init || $use_optimize_dpi_constant_args || $use_disable_all_xtors || $use_treat_warnings_as_errors || $use_fm_dpi_mcp || $use_call_final_import || $use_delayed_dpi || $use_deterministic_dpi || $use_heartbeat_period} {
        if {$use_instance || $use_module || ($use_xtor_options && !$use_disable_all_xtors)} {
            append errMsg "(-sample_clock_mode|-rt_diag|-rt_config|-resolve_events_globally|-async_reset_init|-optimize_dpi_constant_args|-disable_all_xtors|-treat_warnings_as_errors|-fm_dpi_mcp|-call_final_import|-delayed_dpi|-deterministic_dpi|-heartbeat_period) are global options.\nIt can't be combined with -instance|-module options."
            exit_usage 6
        }
    }

    if {!$use_instance && !$use_module && !$use_sample_clock_mode && !$use_rt_diag && !$use_timestamp && !$use_rt_config && !$use_resolve_events_globally && !$use_async_reset_init && !$use_default_cclk &&
        !$use_optimize_dpi_constant_args && !$use_disable_all_xtors && !$use_treat_warnings_as_errors && !$use_fm_dpi_mcp && !$use_call_final_import && !$use_delayed_dpi && !$use_deterministic_dpi && !$use_heartbeat_period} {
        append errMsg "One of -instance|-module|-sample_clock_mode|-timestamp|-async_reset_init|-optimize_dpi_constant_args|-disable_all_xtors|-treat_warnings_as_errors|-fm_dpi_mcp|-call_final_import|-delayed_dpi|-deterministic_dpi|-heartbeat_period"
        exit_usage 5
    } else {
        if {!$use_xtor_options && !$use_vcs_zemi3} {
            append errMsg " -instance|-module must be used with at least one relevant option "
            exit_usage 0
        }
    }

    if {$use_advanced_synth_command_file && !$use_module} {
        append errMsg "-advanced_synth_command_file must be used with -module "
        #Options must be used together
        exit_usage 17
    }

    if {$use_xtor_options} {
        [eval $cmdXtorOptions]
    }
    if {$use_vcs_zemi3} {
        set cmd "vcs_zemi3"
        append cmd $cmdZemiOptions
        [eval $cmd]
    }
}


## \ingroup zemi4
proc zemi4 {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen zemi4
        error $errMsg
    }

    # xtor option for zemi4.
    set cmdXtorOptions "vcs_uc_xtor_options -type zemi4 "
    set use_module 0
    set use_instance 0
    set use_debug 0
    set use_edge_enable 0
    set use_disable 0
    set use_xtor_options 0
    set use_advanced_synth_command_file 0

    set cmdZemiOptions ""
    set use_vcs_zemi4 0
    set use_timestamp 0 
    set use_sample_clock_mode 0
    set use_rt_diag 0
    set use_rt_config 0
    set use_resolve_events_globally 0
    set use_async_reset_init 0
    set use_call_final_import 0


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
            -advanced_synth_command_file {
                append cmdXtorOptions [utf__process__file "advanced_synth_command_file" use_advanced_synth_command_file i args errMsg]
            }
            -module {
                set tmp [utf__process__list "module" use_module i args errMsg]
                append cmdXtorOptions $tmp
                append cmdZemiOptions $tmp
            }
            -instance {
                append  cmdXtorOptions [utf__process__list "instance" use_instance i args errMsg]
            }
            -debug {
                append  cmdXtorOptions [utf__process__bool "debug" use_debug i args errMsg]
            }
            -edge_enable {
                append cmdXtorOptions [utf__process__bool "edge_enable" use_edge_enable i args errMsg]
            }
            -disable {
                append cmdXtorOptions [utf__process__string "disable" use_disable i args errMsg]
            }
            -timestamp {
                set use_timestamp 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi4 use_instance errMsg i args
            }
            -sample_clock_mode {
                set use_sample_clock_mode 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi4 use_instance errMsg i args
            }
            -rt_diag {
                set use_rt_diag 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi4 use_instance errMsg i args
            }
            -rt_config {
                set use_rt_config 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi4 use_instance errMsg i args
            }
            -resolve_events_globally {
                set use_resolve_events_globally 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi4 use_instance errMsg i args
            }
            -async_reset_init {
                set use_async_reset_init 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi4 use_instance errMsg i args
            }
            -call_final_import {
                set use_call_final_import 1
                utf__process__zemi_options cmdZemiOptions use_vcs_zemi4 use_instance errMsg i args
            }
            default {
                # process zemi options
                if { ! [utf__process__zemi_options cmdZemiOptions use_vcs_zemi4 use_instance errMsg i args] } {
                    # unrecognized option
                    append errMsg "\"$arg\" "
                    exit_usage 16
                }
            }
        }
        incr i
    }

    if {$use_debug || $use_edge_enable || $use_disable || $use_advanced_synth_command_file} {
        set use_xtor_options 1
    }

    if {!$use_instance && !$use_module && !$use_sample_clock_mode && !$use_rt_diag && !$use_timestamp && !$use_rt_config && !$use_resolve_events_globally && !$use_async_reset_init && !$use_call_final_import} {
        append errMsg "One of -instance|-module|-sample_clock_mode|-timestamp|-async_reset_init|-call_final_import"
        exit_usage 5
    } else {
        if {!$use_xtor_options && !$use_vcs_zemi4} {
            append errMsg " -instance|-module must be used with at lease one relevant option "
            exit_usage 0
        }
    }

    if {$use_advanced_synth_command_file} {
        if {$use_instance} {
            append errMsg "-advanced_synth_command_file and -instance "
            #Options are mutually exclusive:
            exit_usage 6
        }

        if {!$use_module} {
            append errMsg "-advanced_synth_command_file must be used with -module "
            #Options must be used together
            exit_usage 17
        }
    }

    if {$use_sample_clock_mode || $use_rt_diag || $use_rt_config || $use_resolve_events_globally || $use_async_reset_init || $use_call_final_import} {
        if {$use_instance || $use_module || $use_xtor_options} {
            append errMsg "(-sample_clock_mode|-rt_diag|-rt_config|-resolve_events_globally|-async_reset_init|-call_final_import) are global options.\nIt can't be combined with -instance|-module options."
            exit_usage 6
        }
    }

    if {$use_xtor_options} {
        [eval $cmdXtorOptions]
    }
    if {$use_vcs_zemi4} {
        # all the options listed in $cmdZemiOptions are zemi3 options,
        # therefore we let zemi3 execute them.
        set cmd "vcs_zemi3"
        append cmd $cmdZemiOptions
        [eval $cmd]
    }
}

## \ingroup zcei
proc zcei {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen zcei
        error $errMsg
    }


    set cmdXtorOptions "vcs_uc_xtor_options -type zcei "
    set use_module 0
    set use_instance 0
    set use_debug 0
    set use_edge_enable 0
    set use_disable 0
    set use_xtor_options 0
    set use_advanced_synth_command_file 0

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
            -advanced_synth_command_file {
                append cmdXtorOptions [utf__process__file "advanced_synth_command_file" use_advanced_synth_command_file i args errMsg]
            }
            -module {
                append  cmdXtorOptions [utf__process__list "module" use_module i args errMsg]
            }
            -instance {
                append  cmdXtorOptions [utf__process__list "instance" use_instance i args errMsg]
            }
            -debug {
                append  cmdXtorOptions [utf__process__bool "debug" use_debug i args errMsg]
            }
            -edge_enable {
                append cmdXtorOptions [utf__process__bool "edge_enable" use_edge_enable i args errMsg]
            }
            -disable {
                append cmdXtorOptions [utf__process__string "disable" use_disable i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    if {$use_debug || $use_edge_enable || $use_disable || $use_advanced_synth_command_file} {
        set use_xtor_options 1
    }

    if {!$use_instance && !$use_module} {
        append errMsg "One of -instance|-module"
        exit_usage 5
    } else {
        if {!$use_xtor_options} {
            append errMsg " -instance|-module must be used with at lease one relevant option "
            exit_usage 0
        }
    }

    if {$use_advanced_synth_command_file} {
        if {$use_instance} {
            append errMsg "-advanced_synth_command_file and -instance "
            #Options are mutually exclusive:
            exit_usage 6
        }

        if {!$use_module} {
            append errMsg "-advanced_synth_command_file must be used with -module "
            #Options must be used together
            exit_usage 17
        }
    }

    if {$use_xtor_options} {
        [eval $cmdXtorOptions]
    }
}

## \ingroup scemi
proc scemi {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen scemi
        error $errMsg
    }
    set cmd "vcs_scemi"
    set use_vcs_scemi 0
    set use_time_stamp 0
    set use_time_stamp_clk 0

    set cmdXtorOptions "vcs_uc_xtor_options -type scemi "
    set use_module 0
    set use_instance 0
    set use_debug 0
    set use_edge_enable 0
    set use_disable 0
    set use_xtor_options 0
    set use_advanced_synth_command_file 0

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
            -xtors {
                append errMsg " -xtors option is obsolete please use -module option instead"
                exit_usage 0
            }
            -advanced_synth_command_file {
                append cmdXtorOptions [utf__process__file "advanced_synth_command_file" use_advanced_synth_command_file i args errMsg]
            }
            -module {
                append cmdXtorOptions [utf__process__list "module" use_module i args errMsg]
            }
            -instance {
                append  cmdXtorOptions [utf__process__list "instance" use_instance i args errMsg]
            }
            -debug {
                append  cmdXtorOptions [utf__process__bool "debug" use_debug i args errMsg]
            }
            -edge_enable {
                append  cmdXtorOptions [utf__process__bool "edge_enable" use_edge_enable i args errMsg]
            }
            -disable {
                append  cmdXtorOptions [utf__process__string "disable" use_disable i args errMsg]
            }
            -time_stamp {
                if {$use_time_stamp} {
                    # already processed/duplicate command
                    append errMsg "-time_stamp "
                    exit_usage 1
                } else {
                    append cmd " -time_stamp "
                    set valOrig [lindex $args [incr i]]
                    set val [string tolower $valOrig]
                    switch -exact -- $val {
                        no -
                        ctrl -
                        uctrl {
                            append cmd $val
                            set use_time_stamp 1
                        }
                        default {
                            # unknown argument
                            append errMsg "-time_stamp "
                            append errMsg $valOrig
                            exit_usage 2
                        }
                    }
                }
            }
            -time_stamp_clk {
                if {$use_time_stamp_clk} {
                    # already processed/duplicate command
                    append errMsg "-time_stamp_clk "
                    exit_usage 1
                } else {
                    append cmd " -time_stamp_clk "
                    set val [lindex $args [incr i]]
                    append cmd $val
                    set use_time_stamp_clk 1
                }
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    if {$use_debug || $use_edge_enable || $use_disable || $use_advanced_synth_command_file} {
        set use_xtor_options 1
    }

    if {$use_xtor_options} {
        if {!$use_instance && !$use_module} {
            append errMsg "-instance|-module and (-debug|-edge_enable|-disable)"
            #Options must be used together
            exit_usage 17
        }
    } else {
        if {$use_instance || $use_module} {
            append errMsg "-instance|-module and (-debug|-edge_enable|-disable)"
            #Options must be used together
            exit_usage 17
        }
    }

    if {$use_time_stamp} {
        set use_vcs_scemi 1
    }

    if {!$use_time_stamp && !$use_xtor_options} {
        append errMsg "One of -instance|-module|-time_stamp"
        exit_usage 5
    }

    if {$use_time_stamp_clk && !$use_time_stamp} {
        append errMsg "-time_stamp_clk must be used with -time_stamp "
        exit_usage 0
    }

    if {$use_advanced_synth_command_file} {
        if {$use_instance} {
            append errMsg "-advanced_synth_command_file and -instance "
            #Options are mutually exclusive:
            exit_usage 6
        }

        if {!$use_module} {
            append errMsg "-advanced_synth_command_file must be used with -module "
            #Options must be used together
            exit_usage 17
        }
    }

    if {$use_xtor_options} {
        [eval $cmdXtorOptions]
    }

    if {$use_vcs_scemi} {
        [eval $cmd]
    }
}


## \internal
# utf__memories__process__word__length__list
#  This command extracts list of format {mod1 <num1> mod2 <num2> ...} into 
#   two lists of even and odd indexes of the original list.
#   then it sets the original list to the odd valus and sets the command the word lenths option with the even list.
# \endinternal
proc utf__memories__process__word__length__list {opt_name use_var orig_list_var vcs_word_lengths_opt_name cmd_var error_var args_var} {
    upvar $use_var use_opt
    upvar $orig_list_var lst
    upvar $cmd_var cmd
    upvar $error_var errMsg
    upvar $args_var args

    set lst1 {}
    set lst2 {}

    if {$use_opt} {
        set n [llength $lst]
        #check if odd number of elements in the list:
        if {$n%2} {
            append errMsg "$opt_name has odd number of elements while -type WORD_LENGTH or -set_default_type WORD_LENGTH is used! "
            exit_usage 15
        }
        foreach {od ev} $lst {
            #check that even arguments in the list are non negative integers:
            if {!([string is integer -strict $ev] && ($ev >= 0))} {
                append errMsg "$opt_name even indexed elements must be a non-negative number, instead '$ev' is used (while -type WORD_LENGTH or -set_default_type WORD_LENGTH is used!) "
                exit_usage 15
            }
            lappend lst1 $od
            lappend lst2 $ev
        }
        set lst $lst1
        append cmd " $vcs_word_lengths_opt_name { $lst2 }"
    }
}



set global_memories_default_type "none"
## \ingroup memories
proc memories {args} {
    global global_memories_default_type
    set errMsg "\n"
    ##exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen memories
        error $errMsg
    }

    set cmdPostElab "vcs_post_elab_memories"
    set cmdElab ""
    set cmdPreElab "vcs_pre_elab_memories"
    set use_flops 0
    set use_zmem 0
    set use_module 0
    set use_instance 0
    set use_mem_size_threshold 0
    set use_mem_port_threshold 0
    set use_drop_write_only 0
    set use_exclude 0
    set use_set_default_type 0
    set use_memory_type_word_length 0
    set use_memory_type_zmem_clock_frequency 0
    set use_memory_type_zmem_target_frequency 0
    set use_memory_type_replicate 0
    set use_memory_type_bram_dual_port_multiplexed 0
    set use_type 0
    set use_inline_readmem 0
    set use_zmem_scripts 0
    set use_make_sync_writes_specific 0
    set use_algorithm 0
    set use_forceflops 0
    set module_opt_list {}
    set instance_opt_list {}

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
            -algorithm {
                if {$use_algorithm} {
                    # already processed/duplicate command
                    append errMsg "-algorithm "
                    exit_usage 1
                } else {
                    set cmdValOrig [lindex $args [incr i]]
                    set cmdVal [string tolower $cmdValOrig]
                    switch -exact -- $cmdVal {
                        direct {
                        }
                        two_pass {
                            append cmdElab " -forceflops"
                            set use_forceflops 1
                        }
                        default {
                            # unknown argument
                            append errMsg "-algorithm "
                            append errMsg "$cmdValOrig "
                            exit_usage 2
                        }
                    }
                    set use_algorithm 1
                }
            }
            -flops {
                if {$use_flops} {
                    # already processed/duplicate command
                    append errMsg "-flops "
                    exit_usage 1
                } elseif {$use_zmem == 1} {
                    append errMsg "-flops and -zmem "
                    exit_usage 6
                } else {
                    append cmdElab " -flops -add"
                    set use_flops 1
                }
            }
            -zmem {
                if {$use_zmem} {
                    # already processed/duplicate command
                    append errMsg "-zmem "
                    exit_usage 1
                } elseif {$use_flops == 1} {
                    append errMsg "-flops and -zmem "
                    exit_usage 6
                } else {
                    append cmdElab " -zmem -add"
                    set use_zmem 1
                }
            }
            -module {
                if {$use_module} {
                    # already processed/duplicate command
                    append errMsg "-module "
                    exit_usage 1
                } else {
                    set module_opt_list [lindex $args [incr i]]
                    set nmodule [llength $module_opt_list]
                    if {$nmodule < 1} {
                        append errMsg "-module "
                        exit_usage 7
                    }
                    set use_module 1
                }
            }
            -instance {
                if {$use_instance} {
                    # already processed/duplicate command
                    append errMsg "-instance "
                    exit_usage 1
                } else {
                    set instance_opt_list [lindex $args [incr i]]
                    set ninstance [llength $instance_opt_list]
                    if {$ninstance < 1} {
                        append errMsg "-instance "
                        exit_usage 7
                    }
                    set use_instance 1
                }
            }
            -zmem_size_threshold {
                if {$use_mem_size_threshold} {
                    # already processed/duplicate command
                    append errMsg "-zmem_size_threshold "
                    exit_usage 1
                } else {
                    append cmdElab " -zmem_size_threshold "
                    set cmdValOrig [lindex $args [incr i]]
                    if {$cmdValOrig <= 0} {
                        append errMsg "-zmem_size_threshold "
                        append errMsg "value should be greater than 0, got $cmdValOrig"
                        exit_usage 7
                    }
                    append cmdElab $cmdValOrig
                    set use_mem_size_threshold 1
                }
            }
            -zmem_port_threshold {
                if {$use_mem_port_threshold} {
                    # already processed/duplicate command
                    append errMsg "-zmem_port_threshold "
                    exit_usage 1
                } else {
                    append cmdElab " -zmem_port_threshold "
                    set cmdValOrig [lindex $args [incr i]]
                    if {$cmdValOrig <= 0} {
                        append errMsg "-zmem_port_threshold "
                        append errMsg "value should be greater than 0, got $cmdValOrig"
                        exit_usage 7
                    }
                    append cmdElab $cmdValOrig
                    set use_mem_port_threshold 1
                }
            }
            -drop_write_only {
                if {$use_drop_write_only} {
                    # already processed/duplicate command
                    append errMsg "-drop_write_only "
                    exit_usage 1
                } else {
                    append cmdElab " -drop_write_only "
                    set cmdValOrig [lindex $args [incr i]]
                    append cmdElab $cmdValOrig
                    set use_drop_write_only 1
                }
            }
            -exclude {
                if {$use_exclude} {
                    # already processed/duplicate command
                    append errMsg "-exclude "
                    exit_usage 1
                } else {
                    append cmdElab " -exclude {"
                        set instancelist [lindex $args [incr i]]
                        set ninstance [llength $instancelist]
                        if {$ninstance < 1} {
                            append errMsg "-instance "
                            exit_usage 7
                        }
                        set ni 0
                        while {$ni < $ninstance} {
                            append cmdElab " "
                            append cmdElab [lindex $instancelist $ni]
                            incr ni
                        }
                        set use_exclude 1
                    append cmdElab "}"
                }
            }
            -set_default_type {
                if {$use_set_default_type} {
                    # already processed/duplicate command
                    append errMsg "-set_default_type "
                    exit_usage 1
                } else {
                    append cmdElab " -set_default_type"
                    set cmdValOrig [lindex $args [incr i]]
                    set cmdVal [string tolower $cmdValOrig]
                    switch -exact -- $cmdVal {
                        lut {
                            append cmdElab " MemoryTypeRamlut"
                        }
                        bram {
                            append cmdElab " MemoryTypeBram"
                        }
                        zrm {
                            append cmdElab " MemoryTypeZrm"
                        }
                        read_after_write {
                            append cmdElab " MemoryTypeReadAfterWrite"
                        }
                        read_before_write {
                            append cmdElab " MemoryTypeReadBeforeWrite"
                        }
                        no_read_on_write {
                            append cmdElab " MemoryTypeNoReadOnWrite"
                        }
                        optimize_capacity {
                            append cmdElab " MemoryTypeOptimizeCapacity"
                        }
                        optimize_performance {
                            append cmdElab " MemoryTypeOptimizePerformance"
                        }
                        word_length {
                            append cmdElab " MemoryTypeWordLength"
                        }
                        default {
                            # unknown argument
                            append errMsg "-set_default_type "
                            append errMsg "$cmdValOrig "
                            exit_usage 2
                        }
                    }
                    set global_memories_default_type $cmdVal
                    set use_set_default_type 1
                }
            }
            -type {
                if {$use_type} {
                    # already processed/duplicate command
                    append errMsg "-type "
                    exit_usage 1
                } else {
                    append cmdElab " -type"
                    set cmdValOrig [lindex $args [incr i]]
                    set cmdVal [string tolower $cmdValOrig]
                    switch -exact -- $cmdVal {
                        auto {
                            append cmdElab " auto"
                        }
                        lut {
                            append cmdElab " MemoryTypeRamlut"
                        }
                        bram {
                            append cmdElab " MemoryTypeBram"
                        }
                        zrm {
                            append cmdElab " MemoryTypeZrm"
                        }
                        read_after_write {
                            append cmdElab " MemoryTypeReadAfterWrite"
                        }
                        read_before_write {
                            append cmdElab " MemoryTypeReadBeforeWrite"
                        }
                        no_read_on_write {
                            append cmdElab " MemoryTypeNoReadOnWrite"
                        }
                        optimize_capacity {
                            append cmdElab " MemoryTypeOptimizeCapacity"
                        }
                        optimize_performance {
                            append cmdElab " MemoryTypeOptimizePerformance"
                        }
                        word_length {
                            append cmdElab " MemoryTypeWordLength"
                            set use_memory_type_word_length 1
                        }
                        zmem_clock_frequency {
                            append cmdElab " MemoryTypeZmemClockFrequency"
                            set use_memory_type_zmem_clock_frequency 1
                        }
                        zmem_target_frequency {
                            append cmdElab " MemoryTypeZmemTargetFrequency"
                            set use_memory_type_zmem_target_frequency 1
                        }
                        replicate {
                            append cmdElab " MemoryTypeReplicate"
                            set use_memory_type_replicate 1
                        }
                        bram_dual_port_multiplexed {
                            append cmdElab " MemoryTypeBramDualPortMultiplexed"
                            set use_bram_dual_port_multiplexed 1
                        }
                        default {
                            # unknown argument
                            append errMsg "-type "
                            append errMsg $cmdValOrig
                            exit_usage 2
                        }
                    }
                    set use_type 1
                }
            }
            -make_sync_writes_specific {
                if {$use_make_sync_writes_specific} {
                    # already processed/duplicate command
                    append errMsg "-make_sync_writes_specific "
                    exit_usage 1
                } else {
                    append cmdElab " -make_sync_writes_specific"
                    set cmdValOrig [lindex $args [incr i]]
                    set cmdVal [string tolower $cmdValOrig]
                    switch -exact -- $cmdVal {
                        false {
                            append cmdElab " MakeSyncWritesFalse"
                        }
                        driver {
                            append cmdElab " MakeSyncWritesDriver"
                        }
                        driver_negedge {
                            append errMsg "-make_sync_writes_specific $cmdValOrig "
                            exit_usage 18
                        }
                        composite {
                            append cmdElab " MakeSyncWritesComposite"
                        }
                        composite_negedge {
                            append errMsg "-make_sync_writes_specific $cmdValOrig "
                            exit_usage 18
                        }
                        dual {
                            append cmdElab " MakeSyncWritesDual"
                        }
                        default {
                            # unknown argument
                            append errMsg "-make_sync_writes_specific "
                            append errMsg "$cmdValOrig "
                            exit_usage 2
                        }
                    }
                    set use_make_sync_writes_specific 1
                }
            }
            -inline_readmem {
                if {$use_inline_readmem} {
                    # already processed/duplicate command
                    append errMsg "-inline_readmem "
                    exit_usage 1
                } else {
                    append cmdElab " -inline_readmem"
                    set use_inline_readmem 1
                }
            }
            -zmem_scripts {
                if {$use_zmem_scripts} {
                    # already processed/duplicate command
                    append errMsg "-zmem_scripts "
                    exit_usage 1
                } else {
                    append cmdPreElab " -zmem_scripts {"
                        set scriptlist [lindex $args [incr i]]
                        set n [llength $scriptlist]
                        if {$n < 1} {
                            append errMsg "-zmem_scripts "
                            exit_usage 7
                        }
                        set ni 0
                        while {$ni < $n} {
                            append cmdPreElab " "
                            append cmdPreElab [lindex $scriptlist $ni]
                            incr ni
                        }
                        set use_zmem_scripts 1
                    append cmdPreElab "}"
                }
            }
            -make_sync_writes -
            -zrm_latency_encoding -
            -convert_reset {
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

    #now check for incorrect usage mutually exclusive options, unsupported/missing options etc.:

    if {$use_module} {
        append errMsg "-module "
        exit_usage 8
    }

    if {$use_exclude && !$use_inline_readmem} {
        append errMsg "-exclude must be used with -inline_readmem "
        exit_usage 0
    }
    if {$use_flops} {
        if {!$use_module && !$use_instance} {
            append errMsg "-flops must be used with either -module or -instance "
            exit_usage 0
        } elseif {$use_zmem} {
            append errMsg "-flops and -zmem "
            exit_usage 6
        } elseif {$use_set_default_type} {
            append errMsg "-flops and -set_default_type "
            exit_usage 6
        } elseif {$use_type} {
            append errMsg "-flops and -type "
            exit_usage 6
        } elseif {$use_make_sync_writes_specific} {
            append errMsg "-flops and -make_sync_writes_specific "
            exit_usage 6
        }

        if {$use_forceflops} {
            if {$use_inline_readmem} {
                append errMsg "-inline_readmem and -algorithm two_pass "
                exit_usage 6
            }

            if {$use_module} {
                append errMsg "-module and -algorithm two_pass "
                exit_usage 6
            }
        }

        if {$use_algorithm} {
            if {!$use_instance} {
                append errMsg "-algorithm must be used with -instance "
                exit_usage 0      
            }
        }
    }
    if {!$use_flops} {
        if {$use_inline_readmem} {
            append errMsg "-inline_readmem must be used with -flops "
            exit_usage 0
        }
        if {$use_algorithm} {
            append errMsg "-algorithm must be used with -flops "
            exit_usage 0
        }
    }

    append cmdPostElab $cmdElab
    append cmdPreElab $cmdElab

    if {$use_zmem} {
        if {!$use_module && !$use_instance} {
            if {!$use_set_default_type} {
                append errMsg "-zmem must be used with either -module or -instance or -set_default_type "
                exit_usage 0
            }
            if {$use_make_sync_writes_specific} {
                append errMsg "-make_sync_writes_specific must be used with -module or -instance "
                exit_usage 0
            }
        }
        if {$use_inline_readmem} {
            append errMsg "please use -inline_readmem option with -flops\n"
            append errMsg "-zmem and -inline_readmem "
            exit_usage 6
        }

        if {$use_make_sync_writes_specific} {
            if {$use_type} {
                append errMsg "-make_sync_writes_specific -type "
                exit_usage 6
            }
        }
        if {($global_memories_default_type == "word_length") || $use_memory_type_word_length} {
            utf__memories__process__word__length__list "-module" use_module module_opt_list "-module_values" cmdPostElab errMsg args
            utf__memories__process__word__length__list "-instance" use_instance instance_opt_list "-instance_values" cmdPostElab errMsg args
        }
        if {($global_memories_default_type == "zmem_clock_frequency") || $use_memory_type_zmem_clock_frequency} {
            utf__memories__process__word__length__list "-module" use_module module_opt_list "-module_values" cmdPostElab errMsg args
            utf__memories__process__word__length__list "-instance" use_instance instance_opt_list "-instance_values" cmdPostElab errMsg args
        }
        if {($global_memories_default_type == "zmem_target_frequency") || $use_memory_type_zmem_target_frequency} {
            utf__memories__process__word__length__list "-module" use_module module_opt_list "-module_values" cmdPostElab errMsg args
            utf__memories__process__word__length__list "-instance" use_instance instance_opt_list "-instance_values" cmdPostElab errMsg args
        }
        if {($global_memories_default_type == "bram_dual_port_multiplexed") || $use_memory_type_bram_dual_port_multiplexed} {
            utf__memories__process__word__length__list "-module" use_module module_opt_list "-module_values" cmdPostElab errMsg args
            utf__memories__process__word__length__list "-instance" use_instance instance_opt_list "-instance_values" cmdPostElab errMsg args
        }
    }

    if {!$use_flops} {
        if {$use_memory_type_replicate} {
            utf__memories__process__word__length__list "-module" use_module module_opt_list "-module_values" cmdPostElab errMsg args
            utf__memories__process__word__length__list "-instance" use_instance instance_opt_list "-instance_values" cmdPostElab errMsg args
        }
    }

    if {!$use_zmem} {
        if {$use_type && !$use_memory_type_replicate} {
            append errMsg "-type, when not REPLICATE, must be used with -zmem "
            exit_usage 0
        }
        if {$use_set_default_type} {
            append errMsg "-set_default_type must be used with -zmem "
            exit_usage 0
        }
        if {$use_make_sync_writes_specific} {
            append errMsg "-make_sync_writes_specific must be used with -zmem "
            exit_usage 0
        }
    }


    if {$use_module} {
        append cmdPostElab " -module { "
            append cmdPostElab $module_opt_list
        append cmdPostElab " }"
        append cmdPreElab " -module { "
            append cmdPreElab $module_opt_list
        append cmdPreElab " }"
    }

    if {$use_instance} {
        append cmdPostElab " -instance { "
            append cmdPostElab $instance_opt_list
        append cmdPostElab " }"
        append cmdPreElab " -instance { "
            append cmdPreElab $instance_opt_list
        append cmdPreElab " }"
    }

    if {$use_zmem || $use_flops || $use_mem_size_threshold || $use_mem_port_threshold || $use_drop_write_only  || $use_memory_type_replicate} {
        [eval $cmdPostElab]
        [eval $cmdPreElab]
    }
    if {$use_zmem_scripts} {
        [eval $cmdPreElab]
    }
}

## \ingroup assertion_synthesis
proc assertion_synthesis {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen assertion_synthesis
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }
    set cmd ""
    set cmdPrefix "vcs_pre_elab_assertion_synthesis"
    set cmdPrefixPost "vcs_post_elab_assertion_synthesis"
    set i 0
    set enable_act 0
    set enable_unique 0
    set enable_cover_max_states 0
    set enable_max_thread_active 0
    set state_count 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -ignore {
                set val [lindex $args [incr i]]
                set opt "-ignore $val"
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            -enable {
                set val [lindex $args [incr i]]
                set opt "-enable $val"
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            +assert {
                set val [lindex $args [incr i]]
                set opt "-plus_assert {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                [eval $tmpcmd]
            }
            -assert {
                set val [lindex $args [incr i]]
                set opt "-minus_assert {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                [eval $tmpcmd]
            }
            +module {
                set val [lindex $args [incr i]]
                set opt "-plus_module {$val}"
                set tmpcmd "$cmdPrefix $opt"
                set tmpcmdPost "$cmdPrefixPost $opt"
                [eval $tmpcmd]
                [eval $tmpcmdPost]
            }
            -module {
                set val [lindex $args [incr i]]
                set opt "-minus_module {$val}"
                set tmpcmd "$cmdPrefix $opt"
                set tmpcmdPost "$cmdPrefixPost $opt"
                [eval $tmpcmd]
                [eval $tmpcmdPost]
            }
            +tree {
                set val [lindex $args [incr i]]
                set opt "-plus_tree {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                set tmpcmdPost "$cmdPrefixPost $opt"
                [eval $tmpcmd]
                [eval $tmpcmdPost]
            }
            -tree {
                set val [lindex $args [incr i]]
                set opt "-minus_tree {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                set tmpcmdPost "$cmdPrefixPost $opt"
                [eval $tmpcmd]
                [eval $tmpcmdPost]
            }
            +path {
                set val [lindex $args [incr i]]
                set opt "-plus_path {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                set tmpcmdPost "$cmdPrefixPost $opt"
                [eval $tmpcmd]
                [eval $tmpcmdPost]
            }
            -path {
                set val [lindex $args [incr i]]
                set opt "-minus_path {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                set tmpcmdPost "$cmdPrefixPost $opt"
                [eval $tmpcmd]
                [eval $tmpcmdPost]
            }
            -hier {
                set val [lindex $args [incr i]]
                set opt "-hier $val"
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            -never_fatal {
                set tmpcmd "$cmdPrefix -never_fatal"
                [eval $tmpcmd]
            }
            -fire_all_triggers {
                set tmpcmd "$cmdPrefix -fire_all_triggers"
                [eval $tmpcmd]
            }
            -verbose {
                set val [checkBool [lindex $args [incr i]]]
                if {$val == 1} {
                    set opt "-verbose t"
                } elseif {$val == 0} {
                    set opt "-verbose f"
                } else {
                    # invalid argument
                    exit_usage 2
                }
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            -cover_max_states {
                set tmpcmd "$cmdPrefix"
                append tmpcmd [utf__process__pos_int "cover_max_states" enable_cover_max_states i args errMsg]
                [eval $tmpcmd]
            }
            -enable_ctrl_tasks {
                if {$enable_act} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set enable_act 1
                    set val [checkBool [lindex $args [incr i]]]
                    if {$val == 1} {
                        set opt "-enable_ctrl_tasks t"
                    } elseif {$val == 0} {
                        set opt "-enable_ctrl_tasks f"
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                    set tmpcmd "$cmdPrefix $opt"
                    [eval $tmpcmd]
                }
            }
            -unique_if_case {
                set tmpcmd "$cmdPrefix"
                append tmpcmd [utf__process__bool "unique_if_case" enable_unique i args errMsg]
                [eval $tmpcmd]
            }
            -report_all {
                set tmpcmd "$cmdPrefix -report_all"
                [eval $tmpcmd]
            }
            -dump_state_count {
                set tmpcmd "$cmdPrefix"
                append tmpcmd [utf__process__bool "dump_state_count" state_count i args errMsg]
                [eval $tmpcmd]
            }
            -auto_disable -
            -report_only_failure {
                #skip option
            }
            -max_thread_active {
                set tmpcmd "$cmdPrefix"
                append tmpcmd [utf__process__none_neg_int "max_thread_active" enable_max_thread_active i args errMsg]
                [eval $tmpcmd]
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

## \ingroup dpi_synthesis
proc dpi_synthesis {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen dpi_synthesis
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }
    set cmd ""
    set cmdPrefix "vcs_dpi_synthesis"
    set i 0
    set use_enable_all 0
    set use_enable_alc 0
    set use_enable_advanced_dpi 0
    set use_enable_enable_wls 0
    set use_enable_offline 0
    set use_enable_timestamp 0
    set use_frequency 0
    set use_optimize_width 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -enable {
                set tmpcmd "$cmdPrefix"
                set valOrig [lindex $args [expr {$i + 1}]]
                set val [string tolower $valOrig]
                if {$val eq "all"} {
                    append tmpcmd [utf__process__enum "enable" {all alc} use_enable_all i args errMsg]
                } elseif {$val eq "alc"} {
                    append tmpcmd [utf__process__enum "enable" {all alc} use_enable_alc i args errMsg]
                }
                [eval $tmpcmd]
            }
            -ignore {
                set valOrig [lindex $args [incr i]]
                set val [string tolower $valOrig]
                switch -exact -- $val {
                    for_loop {
                        set opt "-ignore $val"
                        set tmpcmd "$cmdPrefix $opt"
                        [eval $tmpcmd]
                    }
                    default {
                        # unknown argument
                        append errMsg "-ignore "
                        append errMsg $valOrig
                        exit_usage 2
                    }
                }
            }
            +dpi {
                set val [lindex $args [incr i]]
                set opt "-plus_dpi {$val}"
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            -dpi {
                set val [lindex $args [incr i]]
                set opt "-minus_dpi {$val}"
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            +module {
                set val [lindex $args [incr i]]
                set opt "-plus_module {$val}"
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            -module {
                set val [lindex $args [incr i]]
                set opt "-minus_module {$val}"
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            +tree {
                set val [lindex $args [incr i]]
                set opt "-plus_tree {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                [eval $tmpcmd]
            }
            -tree {
                set val [lindex $args [incr i]]
                set opt "-minus_tree {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                [eval $tmpcmd]
            }
            +path {
                set val [lindex $args [incr i]]
                set opt "-plus_path {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                [eval $tmpcmd]
            }
            -path {
                set val [lindex $args [incr i]]
                set opt "-minus_path {$val}"
                set tmpcmd "$cmdPrefix $opt -add"
                [eval $tmpcmd]
            }
            -hier {
                set val [lindex $args [incr i]]
                set opt "-hier $val"
                set tmpcmd "$cmdPrefix $opt"
                [eval $tmpcmd]
            }
            -frequency {
                incr i
                #skip here
            }
            -advanced_dpi {
                append tmpcmd [utf__process__bool "advanced_dpi" use_enable_advanced_dpi i args errMsg]
                [eval $tmpcmd]
            }
            -enable_wls {
                append tmpcmd [utf__process__bool "enable_wls" use_enable_enable_wls i args errMsg]
                [eval $tmpcmd]
            }
            -offline {
                append tmpcmd [utf__process__bool "offline" use_enable_offline i args errMsg]
                [eval $tmpcmd]
            }
            -timestamp {
                append tmpcmd [utf__process__bool "timestamp" use_enable_timestamp i args errMsg]
                [eval $tmpcmd]
            }
            -optimize_width {
                append tmpcmd [utf__process__bool "optimize_width" use_optimize_width i args errMsg]
                [eval $tmpcmd]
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


## \ingroup synthesis
proc synthesis {args} {
    global UTF_SYMBOLS_DB

    #exit_usage
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen synthesis
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    set synthOpts "vcs_uc_synth_opts"
    set use_ignore_unique_case 0
    set use_simon_option_file 0
    set use_wls_option_file 0
    set use_wls_option 0
    set use_check_utf_vs_advanced_command_file 0
    set use_debug_fmcheck_dump 0
    set use_generate_db_for_fmcheck 0
    set use_generate_db_for_fmcheck_modules 0
    set use_generate_db_for_fmcheck_module_file 0
    set use_allow_unresolved_xmr 0
    set use_resolve_force_xmr_be 0
    set use_dont_bbox_for_xmr_on_output 0
    set use_enhanced_sv_interface_support 0
    set use_bottomup_hierpath_dir 0
    set use_enhanced_var_select_xmr 0
    set use_disable_bidir_native_xmr 0
    set use_handle_complex_vh_xmr 0
    set use_max_loop_iterations 0
    set use_set_stack_ctrl_val 0
    set use_blackbox 0
    set use_full_blackbox 0
    set use_dont_make_blackbox 0
    set use_blackbox_path 0
    set use_allow_upward_xmr_inside_interface 0
    set use_advanced_command_file 0
    set use_advanced_command_file_dut_only 0
    set use_advanced_command 0
    set use_enable_xmr_check 0
    set use_disable_rtlname_check 0
    set user_override_fpga_prims 0
    set use_vfs 0
    set use_real_number_modeling 0
    set use_allow_implementasflops_on_utf_target 0
    set use_consistency_check 0
    set use_dwbb_fpga_check_usage 0
    set use_synthesize_shortreal_with_32bits 0
    set use_enable_xmr_threads 0
    set use_fp_perf_mode 0
    set use_fp_perf_mode_diag 0

    set use_rdb_enable 0
    set rhino_db_enable 0
    set simzilla_enable 0
    set utfDumpDir $::env(UTF_DUMP_DIR)

    set curDir [pwd]

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -blackbox {
                set cmd "vcs_pre_elab_force_bb"
                set arg [utf__process__list__skip_opt_name "blackbox" use_blackbox i args errMsg]
                append cmd $arg
                [eval $cmd]
                set cmdPost "vcs_post_elab_force_bb"
                append cmdPost $arg
                [eval $cmdPost]
            }
            -full_blackbox {
                set cmd "vcs_force_full_bb"
                append cmd [utf__process__list__skip_opt_name "full_blackbox" use_full_blackbox i args errMsg]        
                [eval $cmd]
            }            
            -dont_make_bbox {
                set cmd "vcs_dont_make_bbox"
                append cmd [utf__process__list__skip_opt_name "dont_make_bbox" use_dont_make_blackbox i args errMsg]        
                [eval $cmd]
            }            
            -blackbox_path {
                set cmd "vcs_force_instance_bb"
                append cmd [utf__process__list__skip_opt_name "blackbox_path" use_blackbox_path i args errMsg]        
                [eval $cmd]
            }                    
            -allow_upward_xmr_inside_interface {
                set cmd "vcs_upxmr_sv_intf"
                append cmd [utf__process__bool "allow_upward_xmr_inside_interface" use_allow_upward_xmr_inside_interface i args errMsg]
                [eval $cmd]
            }
            -advanced_command_file {
                set cmd ""
                set cmdPrefix "vcs_setUserHcsrcFile"
                set cmd "$cmdPrefix [utf__process__file "advanced_command_file" use_advanced_command_file i args errMsg]"
                [eval $cmd]
            }
            -advanced_command_file_dut_only {
                set cmd ""
                set cmdPrefix "vcs_setUserHcsrcFile"
                set cmd "$cmdPrefix [utf__process__file "advanced_command_file_dut_only" use_advanced_command_file_dut_only i args errMsg]"
                [eval $cmd]
            }
            -ignore_unique_case {
                if {$use_ignore_unique_case} {
                    # already processed/duplicate command
                    append errMsg "-ignore_unique_case "
                    exit_usage 1
                } else {
                    set validBool [checkBool [lindex $args [incr i]]]
                    if {$validBool == 1} {
                        set cmdVal "t"
                    } elseif {$validBool == 0} {
                        set cmdVal "f"
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                    append synthOpts " -ignore_unique_case $cmdVal"
                    set use_ignore_unique_case 1 
                }
            }
            -debug_fmcheck_dump {
                append synthOpts [utf__process__bool "debug_fmcheck_dump" use_debug_fmcheck_dump i args errMsg]
            }
            -generate_db_for_fmcheck {
                append synthOpts [utf__process__bool "generate_db_for_fmcheck" use_generate_db_for_fmcheck i args errMsg]
            }
            -generate_db_for_fmcheck_modules {
                append synthOpts [utf__process__list "generate_db_for_fmcheck_modules" use_generate_db_for_fmcheck_modules i args errMsg]
            }     
            -generate_db_for_fmcheck_module_file {
                append synthOpts [utf__process__string "generate_db_for_fmcheck_module_file" use_generate_db_for_fmcheck_module_file i args errMsg]
            }     
            -allow_unresolved_xmr {
                append synthOpts [utf__process__string "allow_unresolved_xmr" use_allow_unresolved_xmr i args errMsg]
            }
            -resolve_force_xmr_be {
                append synthOpts [utf__process__string "resolve_force_xmr_be" use_resolve_force_xmr_be  i args errMsg]
            }
            -dont_bbox_for_xmr_on_output {
                append synthOpts [utf__process__string "dont_bbox_for_xmr_on_output" use_dont_bbox_for_xmr_on_output i args errMsg]
            }
            -enable_xmr_check {
                append synthOpts [utf__process__bool "enable_xmr_check" use_enable_xmr_check i args errMsg]
            }
            -disable_rtlname_check {
                append synthOpts [utf__process__bool "disable_rtlname_check" use_disable_rtlname_check i args errMsg]
            }
            -enhanced_sv_interface_support {
                append synthOpts [utf__process__bool "enhanced_sv_interface_support" use_enhanced_sv_interface_support i args errMsg]
            }
            -hierarchy_info {
                append synthOpts [utf__process__string "hierarchy_info" use_bottomup_hierpath_dir i args errMsg] 
            }
            -enhanced_var_select_xmr {
                append synthOpts [utf__process__bool "enhanced_var_select_xmr" use_enhanced_var_select_xmr i args errMsg]
            }
            -disable_bidir_native_xmr {
                append synthOpts [utf__process__bool "disable_bidir_native_xmr" use_disable_bidir_native_xmr i args errMsg]
            }
            -handle_complex_vh_xmr {
                append synthOpts [utf__process__bool "handle_complex_vh_xmr" use_handle_complex_vh_xmr i args errMsg]
            }
            -check_utf_vs_advanced_command_file {
                append synthOpts [utf__process__bool "check_utf_vs_advanced_command_file" use_check_utf_vs_advanced_command_file i args errMsg]
            }
            -allow_implementasflops_on_utf_target {
                append synthOpts [utf__process__bool "allow_implementasflops_on_utf_target" use_allow_implementasflops_on_utf_target i args errMsg]
            }
            -set_stack_ctrl_val {
                if {$use_set_stack_ctrl_val} {
                    # already processed/duplicate command
                    append errMsg "-set_stack_ctrl_val "
                    exit_usage 1
                } else {
                   append synthOpts [utf__process__none_neg_int "set_stack_ctrl_val" use_set_stack_ctrl_val i args errMsg]
                   set use_set_stack_ctrl_val 1
                }
            }
            -wls_option {
                # This is the only (so far) UTF option which can (in this case must) take a value that starts with a dash.
                # Everywhere else, a leading dash means that it is the name of an option, and not the value of an option.
                append synthOpts [utf__process__string "wls_option" use_wls_option i args errMsg Default AllowDashedValue]
            }
            -wls_option_file {
                ;# If only the new way (-wls_option_file) is being used, do not mention the old deprecated way (-simon_option_file)
                if {$UTF_SYMBOLS_DB(USE_WLS_OPTION_FILE) && !$UTF_SYMBOLS_DB(USE_SIMON_OPTION_FILE)} {
                    # already processed/duplicate command
                    append errMsg "-wls_option_file: file can be set only once!"
                    exit_usage 0
                } elseif {$UTF_SYMBOLS_DB(USE_SIMON_OPTION_FILE)} {
                    # already processed/duplicate command
                    append errMsg "-wls_option_file and -simon_option_file (deprecated): file can be set only once!"
                    exit_usage 0
                } else { 
                    set file_val [lindex $args [incr i]] 
                    set file_val [process_file_or_directory_name $curDir $file_val]
                    #now we need to check if the file exist:
                    verify_file_name file_val
                    append synthOpts " -wls_option_file {$file_val}"
                    set use_wls_option_file  1 
                    set UTF_SYMBOLS_DB(USE_WLS_OPTION_FILE) 1 
                }
            }
            -simon_option_file {
                ;# If the old way (-simon_option_file) is being used, mention the new way (-wls_option_file), 
                ;# whether or not the new way is being used.
                if {$UTF_SYMBOLS_DB(USE_SIMON_OPTION_FILE) || $UTF_SYMBOLS_DB(USE_WLS_OPTION_FILE)} {
                    # already processed/duplicate command
                    append errMsg "-wls_option_file and -simon_option_file (deprecated): file can be set only once!"
                    exit_usage 0
                } else { 
                    set file_val [lindex $args [incr i]] 
                    set file_val [process_file_or_directory_name $curDir $file_val]
                    #now we need to check if the file exist:
                    verify_file_name file_val
                    append synthOpts " -simon_option_file {$file_val}"
                    set use_simon_option_file  1 
                    set UTF_SYMBOLS_DB(USE_SIMON_OPTION_FILE) 1 
                }
            }
            -max_loop_iterations {
                if {$use_max_loop_iterations} {
                    # already processed/duplicate command
                    append errMsg "-max_loop_iterations "
                    exit_usage 1
                } else {
                    append synthOpts " -max_loop_iterations "
                    set cmdVal [lindex $args [incr i]]
                    if {![string is integer -strict $cmdVal]} {
                        append errMsg "-max_loop_iterations value: $cmdVal is not an integer! "
                        exit_usage 0
                    }
                    append synthOpts "$cmdVal"
                    set use_max_loop_iterations 1
                }
            }
            -advanced_command {
                append synthOpts " -advanced_command {[utf__process__string "advanced_command" use_advanced_command i args errMsg ValueOnly]}"
            }
            -rdb_enable {
                set value [utf__process__enum "rdb_enable" {0 1 2 3} use_rdb_enable i args errMsg ValueOnly]
                switch -exact -- $value {
                    0 {
                        set rhino_db_enable 0
                        set simzilla_enable 0
                        append synthOpts " -rdb_enable 0"
                    }
                    1 {
                        set rhino_db_enable 1
                        set simzilla_enable 1
                        append synthOpts " -rdb_enable 1"
                    }
                    2 {
                        set rhino_db_enable 1
                        set simzilla_enable 1
                        append synthOpts " -rdb_enable 2"
                    }
                    3 {
                        set rhino_db_enable 1
                        set simzilla_enable 0
                        append synthOpts " -rdb_enable 1"
                    }
                }
            }
            -use_vfs {
                append synthOpts [utf__process__bool "use_vfs" use_vfs i args errMsg]
            }
            -real_number_modeling {
                append synthOpts [utf__process__bool "real_number_modeling" use_real_number_modeling i args errMsg]
            }
            -consistency_check {
                append synthOpts [utf__process__bool "consistency_check" use_consistency_check i args errMsg]
            }
            -dwbb_fpga_check_usage {
                append synthOpts [utf__process__bool "dwbb_fpga_check_usage" use_dwbb_fpga_check_usage i args errMsg]
            }
            -synthesize_shortreal_with_32bits {
                append synthOpts [utf__process__bool "synthesize_shortreal_with_32bits" use_synthesize_shortreal_with_32bits i args errMsg]
            }
            -enable_xmr_threads {
                append synthOpts [utf__process__bool "enable_xmr_threads" use_enable_xmr_threads i args errMsg]
            }
            -fp_perf_mode {
                append synthOpts [utf__process__none_neg_int "fp_perf_mode" use_fp_perf_mode i args errMsg]
            }
            -fp_perf_mode_diag {
                append synthOpts [utf__process__bool "fp_perf_mode_diag" use_fp_perf_mode_diag i args errMsg]
            }
            -user_override_fpga_prims {
                append synthOpts [utf__process__bool "user_override_fpga_prims" user_override_fpga_prims i args errMsg]
            }
	    -dwbb_fpga_use_library -
            -dwbb_fpga {
                #also skip argument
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

    if {$use_rdb_enable} {
        set rhino_db_cfg [open "$utfDumpDir/rhino_db.tcl" w]
        puts $rhino_db_cfg "namespace eval rhino_db {"
            puts $rhino_db_cfg "    set enable_FE $rhino_db_enable"         
            puts $rhino_db_cfg "    set enable_SMZ $simzilla_enable"
        puts $rhino_db_cfg "}"
        close $rhino_db_cfg
    }

    set uses0 [expr $use_ignore_unique_case || $use_wls_option_file|| $use_simon_option_file || $use_debug_fmcheck_dump || $use_allow_implementasflops_on_utf_target]
    set uses1 [expr $use_max_loop_iterations || $use_advanced_command]
    set uses2 [expr $use_check_utf_vs_advanced_command_file || $use_generate_db_for_fmcheck || $use_generate_db_for_fmcheck_modules || $use_generate_db_for_fmcheck_module_file]
    set uses3 [expr $use_rdb_enable || $use_enhanced_sv_interface_support || $use_enhanced_var_select_xmr || $use_disable_bidir_native_xmr || $use_handle_complex_vh_xmr || $use_bottomup_hierpath_dir]
    set uses4 [expr $use_enable_xmr_check || $use_disable_rtlname_check || $use_wls_option || $use_allow_unresolved_xmr || $use_resolve_force_xmr_be || $use_dont_bbox_for_xmr_on_output]
    set uses5 [expr $user_override_fpga_prims ||$use_vfs || $use_real_number_modeling || $use_synthesize_shortreal_with_32bits || $use_enable_xmr_threads]
    set uses6 [expr $use_fp_perf_mode || $use_fp_perf_mode_diag || $use_consistency_check || $use_dwbb_fpga_check_usage]
    if {$uses0 || $uses1 || $uses2 || $uses3 || $uses4 || $uses5 || $uses6} {
        [eval $synthOpts]
    }
}

## \ingroup design
proc design {args} {
    #exit_usage
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen design
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    set designOpts "vcs_design_transform_opts"
    set use_convert_strength 0
    set use_convert_strength_only 0
    set use_convert_switches 0
    set use_drive_strength_support 0
    set use_enable_consistency_check 0

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -convert_strength {
                append designOpts [utf__process__bool "convert_strength" use_convert_strength i args errMsg]
            }
            -drive_strength_support {
                incr i
                # skip it here
            }                 
            -convert_strength_only {
                append designOpts [utf__process__bool "convert_strength_only" use_convert_strength_only i args errMsg]
            }
            -convert_switches {
                append designOpts [utf__process__bool "convert_switches" use_convert_switches i args errMsg]
            }
             -enable_consistency_check {
                append designOpts [utf__process__bool "enable_consistency_check" use_enable_consistency_check i args errMsg]  
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    [eval $designOpts]
}

## \ingroup set_sw_control_signal
proc set_sw_control_signal {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen set_sw_control_signal
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 2} {
        exit_usage 3
    }

    set cmd "vcs_set_sw_control_signal"
    set use_name 0
    set use_hdl_path 0
    set use_sync 0

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -add {
                # ignore '-add'
            }
            -name {
                append cmd [utf__process__string "name" use_name i args errMsg]
            }
            -hdl_path {
                append cmd [utf__process__string "hdl_path" use_hdl_path i args errMsg]
            }
            -sync {
                append cmd [utf__process__bool "sync" use_sync i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    if {!$use_hdl_path} {
        #Mandatory option
        append errMsg "-hdl_path "
        exit_usage 5
    }

    [eval $cmd]
}

## \ingroup set_trigger
proc set_trigger {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen set_trigger
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 2} {
        exit_usage 3
    }

    set cmd "vcs_set_trigger"
    set use_name 0
    set use_hdl_path 0

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -add {
                # ignore '-add'
            }
            -name {
                append cmd [utf__process__string "name" use_name i args errMsg]
            }
            -hdl_path {
                append cmd [utf__process__string "hdl_path" use_hdl_path i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    if {!$use_hdl_path} {
        #Mandatory option
        append errMsg "-hdl_path "
        exit_usage 5
    }

    if {!$use_name} {
        #Mandatory option
        append errMsg "-name "
        exit_usage 5
    }

    [eval $cmd]
}

## \ingroup probe_signals
proc probe_signals {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen probe_signals
        error $errMsg
    }
    set curDir [pwd]
    set argc [llength $args]
    if {$argc < 2} {
        exit_usage 3
    }

    set cmd "vcs_probe_signals"   

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -instance_file -
            -module_file -
            -pin_file -
            -port_file -
            -rtlname_file -
            -wire_file {
                set file_val [lindex $args [incr i]]
                set file_val [process_file_or_directory_name $curDir $file_val]
                #now we need to check if the file exist:
                verify_file_name file_val
                append cmd " $arg {$file_val}"                                
            }
            -label -
            -init_value {
                # feedthrough to ztopbuild
                incr i
            }
            # TODO: simplify vcs_probe_signals to accept only arguments really 
            #       needed by vcs and add tcl filtering out the rest
            default {
                if {[string index $arg 0] == "-"} {
                    # switches like '-type=dynamic' are considered single tokens
                    append cmd " $arg"
                } else {
                    append cmd " {$arg}"
                }
            }
        }
        incr i
    }

    [eval $cmd]
}

##\ingroup __tl_wrapped_force_dyn
proc __tl_wrapped_force_dyn {args} {
    set errMsg ""
    #exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen force_dyn
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    set cmd "vcs_force_dyn"
    set use_object_type 0
    set use_file_object_type 0
    set object_count 0

    set argc [llength $args]
    if {$argc < 2} {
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

            -wire_file {
                if {$use_file_object_type || $use_object_type} {
                    # already used previously a switch for object_file_type
                    # or mixed switches: object_file_type with object_type
                    append errMsg "-wire_file "
                    exit_usage 1 $errMsg
                } else {
                    set use_file_object_type 1
                    append cmd " -wire_file"
                }
            }

            -pin_file {
                if {$use_file_object_type || $use_object_type} {
                    # already used previously a switch for object_file_type
                    # or mixed switches: object_file_type with object_type
                    append errMsg "-pin_file "
                    exit_usage 1 $errMsg
                } else {
                    set use_file_object_type 1
                    append cmd " -pin_file"
                }
            }

            -rtlname_file {
                if {$use_file_object_type || $use_object_type} {
                    # already used previously a switch for object_file_type
                    # or mixed switches: object_file_type with object_type
                    append errMsg "-rtlname_file "
                    exit_usage 1 $errMsg
                } else {
                    set use_file_object_type 1
                    append cmd " -rtlname_file"
                }
            }

            -wire {
                if {$use_object_type || $use_file_object_type} {
                    # already used previously a switch for object_type
                    # or mixed switches: object_type with object_file_type
                    append errMsg "-wire "
                    exit_usage 1 $errMsg
                } else {
                    set use_object_type 1
                    append cmd " -wire"
                }
            }

            -pin {
                if {$use_object_type || $use_file_object_type} {
                    # already used previously a switch for object_type
                    # or mixed switches: object_type with object_file_type
                    append errMsg "-pin "
                    exit_usage 1 $errMsg
                } else {
                    set use_object_type 1
                    append cmd " -pin"
                }
            }

            -rtlname {
                if {$use_object_type || $use_file_object_type} {
                    # already used previously a switch for object_type
                    # or mixed switches: object_type with object_file_type
                    append errMsg "-rtlname "
                    exit_usage 1 $errMsg
                } else {
                    set use_object_type 1
                    append cmd " -rtlname"
                }
            }

            -fnmatch {
                append cmd " -fnmatch"
            }

            -hier_sep {
                append cmd " -hier_sep"
                set hier_sep_val [lindex $args [incr i]]
                append cmd " $hier_sep_val"
            }

            -probe_forced {
                append cmd " -probe_forced"
            }

            -object_not_found {
                append cmd " -object_not_found"
                set obj_not_found_val [lindex $args [incr i]]
                append cmd " $obj_not_found_val"
            } 

            -type -
            -rename_driving -
            -release_latch -
            -release_reg -
            -release_comb_auto -
            -enable_dve -
            -source_dve -
            -warn_on_clock_tree {
                # ignored argument and its value (e.g.: -type global)
                incr i
            }

            -quiet -
            -no_probe_forced -
            -accept_combi -
            -sv_compatible {
                # ignored single arguments
            }

            default {
                # list of objects to be forced
                set token [lindex $args $i]
                if {[string index $token 0] == "-"} {
                    append errMsg $token
                    exit_usage 2 $errMsg
                } else {
                    append cmd " {$token}"
                }
                incr object_count
            }
        }
        incr i
    }
    if {$object_count == 0} {
        exit_usage 3 "At least one object has to be specified."
    }

    [eval $cmd]
}

## \ingroup optimization
proc optimization {args} {
    global UTF_SYMBOLS_DB

    set errMsg "\n"
    #exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen optimization
        error $errMsg
    }
    set cmd "vcs_optimization "
    set use_inline 0
    set use_inline_disable 0
    set use_never_inline 0
    set use_never_inline_disable 0
    set use_auto_inline_port_size_threshold 0
    set use_auto_inline_limit 0
    set use_celldefine 0
    set use_auto_inline_cost_refine 0
    set use_auto_inline_params 0
    set use_cell_size 0
    set use_drop_dead_logic 0
    set use_expand_dsp_mult_threshold 0
    set use_dsp_limit 0
    set use_enc_mux_threshold 0
    set use_aggressive 0
    set use_normal 0
    set use_no_opt 0
    set use_instance 0
    set modulelist [list]
    set instancelist [list]
    set use_module 0
    set use_regex 0
    set use_remove_unconnected_blackboxes 0
    set use_number_of_threads 0
    set use_qor_opt_enable 0
    set use_qor_opt_disable 0
    set use_boundary_opt 0
    set use_latch_clocks 0
    set use_opt_level 0
    set use_pass_opt_levels 0
    set use_share_level 0
    set use_top_down_roots 0
    set use_tree 0
    set use_techmapping 0
    set use_techmapping_constraints_file 0
    set use_techmapping_advanced_command_file 0
    set use_lut_costs 0
    set use_enhanced_loop_xform 0

    set use_auto_partition 0
    set use_part_threshold 0
    set use_max_part_count 0
    set use_max_part_size 0
    set use_min_part_size 0
    set use_candidate_list 0
    set use_never_partition_list 0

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
            -inline {
                if {$use_inline} {
                    # already processed/duplicate command
                    append errMsg "-inline "
                    exit_usage 1
                } else {
                    append cmd " -inline {"
                        set modulelist [lindex $args [incr i]]
                        set nmodules [llength $modulelist]
                        if {$nmodules < 1} {
                            exit_usage 3
                        }
                        set mi 0
                        while {$mi < $nmodules} {
                            append cmd " "
                            append cmd [lindex $modulelist $mi]
                            incr mi
                        }
                    append cmd "}"
                    set use_inline 1
                }
            }
            -inline_disable {
                if {$use_inline_disable} {
                    # already processed/duplicate command
                    append errMsg "-inline_disable "
                    exit_usage 1
                } 
                append cmd [utf__process__list "inline_disable" use_inline_disable i args errMsg]
                set use_inline_disable 1    
            }
            -auto_inline_limit {
                append cmd [utf__process__none_neg_int "auto_inline_limit" use_auto_inline_limit i args errMsg]
            }
            -celldefine {
                append cmd [utf__process__bool "celldefine" use_celldefine i args errMsg]
            }
            -never_inline {
                if {$use_never_inline} {
                    # already processed/duplicate command
                    append errMsg "-never_inline "
                    exit_usage 1
                } 
                append cmd [utf__process__list "never_inline" use_never_inline i args errMsg]
                set use_never_inline 1    
            }
            -never_inline_disable {
                if {$use_never_inline_disable} {
                    # already processed/duplicate command
                    append errMsg "-never_inline_disable "
                    exit_usage 1
                } 
                append cmd [utf__process__list "never_inline_disable" use_never_inline_disable i args errMsg]
                set use_never_inline_disable 1    
            }
            -auto_inline_cost_refine {
                append cmd [utf__process__bool "auto_inline_cost_refine" use_auto_inline_cost_refine i args errMsg]
            }
            -auto_inline_params {
                if {$use_auto_inline_params} {
                    # already processed/duplicate command
                    append errMsg "-auto_inline_params "
                    exit_usage 1
                } 
                append cmd [utf__process__list "auto_inline_params" use_auto_inline_params i args errMsg]
                set use_auto_inline_params 1    
            }
            -auto_inline_port_size_threshold {
                append cmd [utf__process__none_neg_int "auto_inline_port_size_threshold" use_auto_inline_port_size_threshold i args errMsg]
            }
            -cell_size {
                if {$use_cell_size} {
                    # already processed/duplicate command
                    append errMsg "-cell_size "
                    exit_usage 1
                } else {
                    append cmd " -cell_size "
                    set cmdVal [lindex $args [incr i]]
                    if {![string is integer -strict $cmdVal]} {
                        append errMsg "-cell_size value: $cmdVal is not an integer! "
                        exit_usage 0
                    }
                    append cmd "$cmdVal"
                    set use_cell_size 1
                }
            }
            -enc_mux_threshold {
                if {$use_enc_mux_threshold} {
                    # already processed/duplicate command
                    append errMsg "-enc_mux_threshold "
                    exit_usage 1
                } else {
                    append cmd " -enc_mux_threshold "
                    set cmdVal [lindex $args [incr i]]
                    if {![string is integer -strict $cmdVal]} {
                        append errMsg "-enc_mux_threshold value: $cmdVal is not an integer! "
                        exit_usage 0
                    }
                    append cmd "$cmdVal"
                    set use_enc_mux_threshold 1
                }
            }
            -expand_dsp_mult_threshold  {
                if {$use_expand_dsp_mult_threshold} {
                    # already processed/duplicate command
                    append errMsg "-expand_dsp_mult_threshold "
                    exit_usage 1
                } else {
                    append cmd " -expand_dsp_mult_threshold "
                    set cmdVal [lindex $args [incr i]]
                    if {![string is integer -strict $cmdVal]} {
                        append errMsg "-expand_dsp_mult_threshold value: $cmdVal is not an integer! "
                        exit_usage 0
                    }
                    append cmd "$cmdVal"
                    set use_expand_dsp_mult_threshold 1
                }
            }
            -drop_dead_logic {
                if {$use_drop_dead_logic} {
                    # already processed/duplicate command
                    append errMsg "-drop_dead_logic "
                    exit_usage 1
                } else {
                    append cmd " -drop_dead_logic "
                    set cmdVal [lindex $args [incr i]]
                    if {![string is integer -strict $cmdVal]} {
                        append errMsg "-drop_dead_logic value: $cmdVal is not an integer! "
                        exit_usage 0
                    }
                    append cmd "$cmdVal"
                    set use_drop_dead_logic 1
                }
            }
            -regex {
                if {$use_regex} {
                    # already processed/duplicate command
                    append errMsg "-regex "
                    exit_usage 1
                } else {
                    append cmd " -regex "
                    set use_regex 1
                }
            }
            -instance {
                if {$use_instance} {
                    # already processed/duplicate command
                    append errMsg "-instance "
                    exit_usage 1
                } else {
                    append cmd " -instance {"
                        set instancelist [lindex $args [incr i]]
                        set ninstance [llength $instancelist]
                        if {$ninstance < 1} {
                            append errMsg "-instance "
                            exit_usage 7
                        }
                        append cmd $instancelist
                        set use_instance 1
                    append cmd "}"
                }
            }
            -module {
                if {$use_module} {
                    # already processed/duplicate command
                    append errMsg "-module "
                    exit_usage 1
                } else {
                    append cmd " -module { "
                        set modulelist [lindex $args [incr i]]
                        set nmodule [llength $modulelist]
                        if {$nmodule < 1} {
                            append errMsg "-module "
                            exit_usage 7
                        }
                        append cmd $modulelist
                        set use_module 1
                    append cmd " }"
                }
            }
            -share_level {
                if {$use_share_level} {
                    # already processed/duplicate command
                    append errMsg "-share_level "
                    exit_usage 1
                } else {
                    append cmd " -share_level"
                    set cmdVal [lindex $args [incr i]]
                    if {![string is integer -strict $cmdVal] } {
                        append errMsg "-share_level: $cmdVal is not an integer! "
                        exit_usage 0
                    } elseif {$cmdVal == 0 || $cmdVal == 2} {
                        append cmd " $cmdVal"
                    } else {
                        append errMsg " -share_level: valid values are 0 or 2 while supplied value is $cmdVal !"
                        exit_usage 0
                    }
                    set use_share_level 1
                }
            }
            -top_down_roots {
                append cmd [utf__process__list "top_down_roots" use_top_down_roots i args errMsg]
            }
            -tree {
                set cmdVal [lindex $args [incr i]]
                append cmd " -tree $cmdVal "
                set use_tree 1
            }
            -techmapping {
                set cmdVal [string toupper [utf__process__enum "techmapping" {REGULAR TDS} use_techmapping i args errMsg ValueOnly]]
                append cmd " -techmapping $cmdVal "
            }
            -techmapping_constraints_file {
                set cmdVal [utf__process__file "techmapping_constraints_file" use_techmapping_constraints_file i args errMsg]
                append cmd " $cmdVal "
            }
            -techmapping_advanced_command_file  {
                set cmdVal [utf__process__file "techmapping_advanced_command_file" use_techmapping_advanced_command_file i args errMsg]
                append cmd " $cmdVal "
            }
            -maxopt -
            -max_opt -
            -aggressive  {
                if {$use_aggressive} {
                    # already processed/duplicate command
                    append errMsg "-aggressive or -maxopt or -max_opt"
                    exit_usage 1
                } else {
                    set use_aggressive 1
                }
            }
            -keep_registers -
            -normal  {
                if {$use_normal} {
                    # already processed/duplicate command
                    append errMsg "-normal or -keep_registers"
                    exit_usage 1
                } else {
                    set use_normal 1
                }
            }
            -noopt -
            -no_opt -
            -no  {
                if {$use_no_opt} {
                    # already processed/duplicate command
                    append errMsg "-no_opt or -noopt or -no"
                    exit_usage 1
                } else {                
                    set use_no_opt 1
                }
            }
            -remove_unconnected_blackboxes {
                append cmd [utf__process__bool "remove_unconnected_blackboxes" use_remove_unconnected_blackboxes i args errMsg]
            }
            -number_of_threads {
                append cmd [utf__process__none_neg_int "number_of_threads" use_number_of_threads i args errMsg]
            }
            -qor_opt_enable {
                append cmd [utf__process__enum__list "qor_opt_enable" {INLINE BOUNDARY THREADED_GLOBAL ALL} use_qor_opt_enable i args errMsg]
                set UTF_SYMBOLS_DB(USE_QOR_OPT_ENABLE) 1
            }
            -qor_opt_disable {
                append cmd [utf__process__enum__list "qor_opt_disable" {INLINE BOUNDARY THREADED_GLOBAL ALL} use_qor_opt_disable i args errMsg]
                set UTF_SYMBOLS_DB(USE_QOR_OPT_DISABLE) 1
            }
            -boundary_opt {
                append cmd [utf__process__bool "boundary_opt" use_boundary_opt i args errMsg]
                set UTF_SYMBOLS_DB(USE_BOUNDARY_OPT) 1
            }
            -latch_clocks {
                append cmd [utf__process__bool "latch_clocks" use_latch_clocks i args errMsg]
            }
            -pass_opt_levels {
                append cmd [utf__process__bool "pass_opt_levels" use_pass_opt_levels i args errMsg]
            }
            -enhanced_loop_xform {
                append cmd [utf__process__bool "enhanced_loop_xform" use_enhanced_loop_xform i args errMsg]
            }
            -lut_costs {
                if {$use_lut_costs} {
                    # already processed/duplicate command
                    append errMsg "-lut_costs "
                    exit_usage 1
                } else {
                    # The lut costs themselves are not used here.
                    # Rather, they are used in lib_zfast.tcl, to be emitted with the other "global" hcsrc attributes.
                    append cmd " -lut_costs "
                    incr UTF_SYMBOLS_DB(WHICH_VCS_LUT_COSTS_CMD)
                    set cmdVal $UTF_SYMBOLS_DB(WHICH_VCS_LUT_COSTS_CMD)
                    append cmd "$cmdVal"
                    set use_lut_costs 1
                    incr i
                }
            }
            -area_effort -
            -dsp_mult_threshold {
                #Also skip argument:
                incr i
            }
            -dsp_limit {
                append cmd [utf__process__none_neg_int "dsp_limit" use_dsp_limit i args errMsg]
            }
            -auto_partitioning {
                append cmd [utf__process__bool "auto_partitioning" use_auto_partition i args errMsg]
                set UTF_SYMBOLS_DB(USE_AUTO_PARTITIONING) 1
            }
            -auto_partitioning_threshold {
                append cmd [utf__process__none_neg_int "auto_partitioning_threshold" use_part_threshold i args errMsg]
            }
            -max_part_count {
                append cmd [utf__process__none_neg_int "max_part_count" use_max_part_count i args errMsg]
            }
            -max_part_size {
                append cmd [utf__process__none_neg_int "max_part_size" use_max_part_size i args errMsg]
            }
            -min_part_size {
                append cmd [utf__process__none_neg_int "min_part_size" use_min_part_size i args errMsg]
            }
            -auto_partitioning_candidates {
                append cmd [utf__process__list "auto_partitioning_candidates" use_candidate_list i args errMsg]
            }
            -never_partition {
                append cmd [utf__process__list "never_partition" use_never_partition_list i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    if {$UTF_SYMBOLS_DB(USE_BOUNDARY_OPT) && $UTF_SYMBOLS_DB(USE_QOR_OPT_ENABLE)} {
        append errMsg "deprecated -boundary_opt cannot be used with -qor_opt_enable "
        exit_usage 6
    }

    if {$UTF_SYMBOLS_DB(USE_BOUNDARY_OPT) && $UTF_SYMBOLS_DB(USE_QOR_OPT_DISABLE)} {
        append errMsg "deprecated -boundary_opt cannot be used with -qor_opt_disable "
        exit_usage 6
    }

    if {$use_auto_inline_cost_refine && !$use_auto_inline_limit} {
        append errMsg "-auto_inline_cost_refine must be used with -auto_inline_limit "
        exit_usage 17 
    }

    if {$use_auto_inline_params && !$use_auto_inline_limit} {
        append errMsg "-auto_inline_params must be used with -auto_inline_limit "
        exit_usage 17 
    }

    if { !$use_auto_inline_limit && !$use_auto_inline_port_size_threshold} {
        if {$use_celldefine} {
            append errMsg "-celldefine must be used with -auto_inline_limit or -auto_inline_port_size_threshold"
            exit_usage 17
        }
    } elseif {!$use_celldefine} {
        set use_celldefine 1
        append cmd " -celldefine t "
    }

    if {!$use_instance} {
        if {$use_cell_size && !$use_module} {
            append errMsg "-cell_size must be used with -instance or -module "
            exit_usage 0
        }
        if {$use_drop_dead_logic} {
            append errMsg "-drop_dead_logic must be used with -instance "
            exit_usage 0
        }
        if {$use_expand_dsp_mult_threshold} {
            append errMsg "-expand_dsp_mult_threshold must be used with -instance "
            exit_usage 0
        }
        if {$use_enc_mux_threshold} {
            append errMsg "-enc_mux_threshold must be used with -instance "
            exit_usage 0
        }
    } else {
        if {$use_share_level} {
            append errMsg "-share_level cannot be used with -instance "
            exit_usage 0
        }
    }

    if {!$use_module} {
        if {$use_share_level} {
            append errMsg "-share_level must be used with -module "
            exit_usage 0
        }
    }

    #check optimization level per module/instance
    if {$use_instance || $use_module} {
        set opt_level_checker [expr $use_no_opt + $use_normal + $use_aggressive]
        if { $opt_level_checker > 1 } {
            append errMsg "(-aggressive|-maxopt|-max_opt) <--> (-normal|-keep_registers) <--> (-no_opt|-noopt|-no)"
            exit_usage 6
        }
        if {$use_module && !$opt_level_checker && !$use_share_level && !$use_cell_size && !$use_lut_costs && !$use_enhanced_loop_xform && !$use_dsp_limit} {
            append errMsg "-module must be used with either -aggressive|-maxopt|-max_opt|-normal|-keep_registers|-no_opt|-noopt|-no|-share_level|-cell_size|-lut_costs|-enhanced_loop_xform|-dsp_limit\n"
            exit_usage 0
        }
        if {$opt_level_checker == 1} {
            set vcs_zview_cmd "vcs_zview "
            if {$use_module} {
                append vcs_zview_cmd "-module \{$modulelist\} "
            }
            if {$use_instance} {
                append vcs_zview_cmd "-instance \{$instancelist\} "
            }
            append vcs_zview_cmd "-add -regex -type "
            if {$use_no_opt} {
                append vcs_zview_cmd "Dump"
            }
            if {$use_normal} {
                append vcs_zview_cmd "Reg"
            }
            if {$use_aggressive} {
                append vcs_zview_cmd "None"
            }
            [eval $vcs_zview_cmd]
        }
    }

    #Only handle global opt levels.  If there is a module specific opt level let VCS handle this as iba.
    if {!$use_module && !$use_instance} {
        set use_opt_level 1
        set opt_level_checker [expr $use_no_opt + $use_normal + $use_aggressive]
        if { $opt_level_checker > 1 } {
            append errMsg "(-aggressive|-maxopt|-max_opt) <--> (-normal|-keep_registers) <--> (-no_opt|-noopt|-no)"
            exit_usage 6
        }

        ;# Is this needed?
        ;# utf__create_new_target_error_if_in_block 

        if {$use_no_opt} {
            append cmd " -opt_level no_opt"
        }
        if {$use_normal} {
            append cmd " -opt_level normal"
        }
        if {$use_aggressive} {
            append cmd " -opt_level aggressive"
        }
    }

    if {!$UTF_SYMBOLS_DB(USE_AUTO_PARTITIONING)} {
        if {$use_part_threshold} {
            append errMsg "-auto_partitioning_threshold must be used with -auto_partitioning "
            exit_usage 0
        }

        if {$use_max_part_count} {
            append errMsg "-max_part_count must be used with -auto_partitioning "
            exit_usage 0
        }

        if {$use_max_part_size} {
            append errMsg "-max_part_size must be used with -auto_partitioning "
            exit_usage 0
        }

        if {$use_min_part_size} {
            append errMsg "-min_part_size must be used with -auto_partitioning "
            exit_usage 0
        }

        if {$use_candidate_list} {
            append errMsg "-auto_partitioning_candidates must be used with -auto_partitioning "
            exit_usage 0
        }

        if {$use_never_partition_list} {
            append errMsg "-never_partition must be used with -auto_partitioning "
            exit_usage 0
        }
    }
    if {$use_tree || $use_techmapping} {
        if {!$use_tree} {
            append errMsg "-tree must be used with -techmapping "
        }
        if {!$use_techmapping} {
            append errMsg "-techmapping must be used with -tree "
        }
        if {!$use_tree || !$use_techmapping} {
            exit_usage 17
        }
    }
    if {$use_techmapping_constraints_file} {
        if {!$use_techmapping} {
            append errMsg "-techmapping_constraints_file must be used with -techmapping"
            exit_usage 17
        }
    }
    if {$use_techmapping_advanced_command_file} {
        if {!$use_techmapping} {
            append errMsg "-techmapping_advanced_command_file must be used with -techmapping"
            exit_usage 17
        }
    }

    set uses0 [expr $use_inline || $use_cell_size || $use_drop_dead_logic || $use_expand_dsp_mult_threshold || $use_enc_mux_threshold || $use_share_level || $use_lut_costs]
    set uses1 [expr $use_remove_unconnected_blackboxes || $use_auto_inline_limit || $use_boundary_opt || $use_latch_clocks]
    set uses2 [expr $use_opt_level  || $use_auto_inline_port_size_threshold || $use_dsp_limit]
    set uses3 [expr $use_top_down_roots ||  $use_pass_opt_levels || $use_number_of_threads || $use_qor_opt_enable || $use_qor_opt_disable]
    set uses4 [expr $use_auto_partition || $use_enhanced_loop_xform]
    set uses5 [expr $use_tree || $use_techmapping || $use_techmapping_constraints_file || $use_techmapping_advanced_command_file]
    if {$uses0 || $uses1 || $uses2 || $uses3 || $uses4 || $uses5} {
        if {$uses0} {
            append cmd " -add"
        }
        [eval $cmd]
    }
}

## \ingroup blackbox
proc blackbox {args} {
    #exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen blackbox
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3 
    }

    set algo_type ""
    set module_name ""
    set ignore_args ""    
    set use_new_module 0
    set new_module_opt ""

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }   
            -algo {
                set algo_type [lindex $args [incr i]]
            }
            -module {
                set module_name [lindex $args [incr i]]
            }
            -new_module {
                if {$use_new_module} {
                    # already processed/duplicate command
                    append errMsg "-new_module"
                    exit_usage 1
                }
                append new_module_opt [utf__process__string "new_module" use_new_module i args errMsg]
                set use_new_module 1
            }
            default {
                set token [lindex $args $i]
                if { [llength $algo_type] == 0 } {
                    set algo_type $token
                } elseif { [llength $module_name] == 0 } {
                    set module_name $token
                } else {
                    #ingnored arguments
                    #not processed in frontend but need to check syntax
                    if {[string index $token 0] == "-"} {
                        append ignore_args " $token"
                    } else {
                        append ignore_args " {$token}"
                    }
                }
            }
        }
        incr i
    }

    if { [llength $algo_type] == 0 || [llength $module_name] == 0 } {
        exit_usage 0 "At least algo type and module name have to be specified."
    }

    set cmd "vcs_blackbox $algo_type $module_name $new_module_opt $ignore_args"

    [eval $cmd]
}

proc force {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen zinject
        error $errMsg
    }

    set cmd "vcs_force"
    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        # you can add additional options checking between the -h option to default:
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            default {
                if {[string first "-" $arg] == 0} {
                    #puts "dash option"
                    # get nextVal
                    set nextVal [lindex $args [expr $i + 1]]
                    if {[string first "-" $nextVal] != 0 && [expr $i + 1] < $argc} {
                        #puts "wrap next {arg}"
                        incr i
                        append cmd " $arg {" $nextVal "}"
                    } else {
                        #puts "no options for current argument"
                        append cmd " " $arg
                    }
                } else {
                    #puts "not a dash option"
                    append cmd " " $arg
                }
            }
        }
        incr i
    }

    set utf_file ""
    set line_no ""
    set frame_number [info frame]
    utf__get_cmd_file_line_number $frame_number utf_file line_no
    append cmd " -utf_file " $utf_file
    append cmd " -line_no " $line_no

    [eval $cmd]
}

proc zinject {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen zinject
        error $errMsg
    }

    set cmd "vcs_zinject"
    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        # you can add additional options checking between the -h option to default:
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            default {
                if {[string first "-" $arg] == 0} {
                    #puts "dash option"
                    # get nextVal
                    set nextVal [lindex $args [expr $i + 1]]
                    if {[string first "-" $nextVal] != 0 && [expr $i + 1] < $argc} {
                        #puts "wrap next {arg}"
                        incr i
                        append cmd " $arg {" $nextVal "}"
                    } else {
                        #puts "no options for current argument"
                        append cmd " " $arg
                    }
                } else {
                    #puts "not a dash option"
                    append cmd " " $arg
                }
            }
        }
        incr i
    }

    set utf_file ""
    set line_no ""
    set frame_number [info frame]
    utf__get_cmd_file_line_number $frame_number utf_file line_no
    append cmd " -utf_file " $utf_file
    append cmd " -line_no " $line_no

    [eval $cmd]
}

proc zgate {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen zinject
        error $errMsg
    }

    set cmd "vcs_zgate"
    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        # you can add additional options checking between the -h option to default:
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            default {
                if {[string first "-" $arg] == 0} {
                    #puts "dash option"
                    # get nextVal
                    set nextVal [lindex $args [expr $i + 1]]
                    if {[string first "-" $nextVal] != 0 && [expr $i + 1] < $argc} {
                        #puts "wrap next {arg}"
                        incr i
                        append cmd " $arg {" $nextVal "}"
                    } else {
                        #puts "no options for current argument"
                        append cmd " " $arg
                    }
                } else {
                    #puts "not a dash option"
                    append cmd " " $arg
                }
            }
        }
        incr i
    }

    set utf_file ""
    set line_no ""
    set frame_number [info frame]
    utf__get_cmd_file_line_number $frame_number utf_file line_no
    append cmd " -utf_file " $utf_file
    append cmd " -line_no " $line_no

    [eval $cmd]
}

## \ingroup clock_config
proc clock_config {args} {
    set errMsg "\n"
    ##exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen clock_config
        error $errMsg
    }

    global UTF__VCS_CMDS_DB
    incr UTF__VCS_CMDS_DB(cmd_index)
    set use_clock_name 0
    set clock_name_value ""
    set use_frequency 0
    set frequency_value ""
    set use_synthesis 0
    set synthesis_value ""
    set use_fk_synchronizer 0
    set fk_synchronizer_value ""
    set use_clock_number 0
    set clock_number_value ""
    set use_accuracy 0
    set accuracy_value ""

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    # transform all appearances of -<opt_name>=<opt_val> to be
    # in the standard format: -<opt_name> <opt_val>
    utf__replace_equal_by_space_in_args args argc
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -clock_name {
                set clock_name_value [utf__process__string "clock_name" use_clock_name i args errMsg]
            }
            -frequency {
                set paramVal [utf__process__string "frequency" use_frequency i args errMsg ValueOnly]
                #Handle value as "# mhz/khz"
                set unit1 "khz"
                set unit2 "mhz"
                set origVal $paramVal
                set paramVal [regsub {\"} [string tolower $paramVal] ""]
                if { ![regexp {[a-z]} $paramVal] } {
                    append paramVal [string tolower [lindex $args [incr i]]]
                    append origVal [lindex $args $i ]
                }
                set paramVal [regsub -all {\"} $paramVal ""]
                set checkVal [regsub $unit2 [regsub $unit1 $paramVal ""] ""]
                if {![string is integer $checkVal] || ![string compare $checkVal $paramVal] } {
                    append errMsg "-frequency $origVal "
                    exit_usage 2
                }
                set frequency_value " -frequency "
                append frequency_value " \"$paramVal\" " 
            }
            -synthesis {
                set paramVal [utf__process__string "synthesis" use_synthesis i args errMsg ValueOnly]
                set cmdVal ""
                set validBool [checkBool $paramVal]
                if {$validBool == 1} {
                    set cmdVal "true"
                } elseif {$validBool == 0} {
                    set cmdVal "false"
                } else {
                    # invalid argument
                    append errMsg "-synthesis $paramVal "
                    exit_usage 2
                }
                set synthesis_value " -synthesis $cmdVal "
            }
            -fk_synchronizer {
                set paramVal [utf__process__string "fk_synchronizer" use_fk_synchronizer i args errMsg ValueOnly]
                set cmdVal ""
                set validBool [checkBool $paramVal]
                if {$validBool == 1} {
                    set cmdVal "yes"
                } elseif {$validBool == 0} {
                    set cmdVal "no"
                } else {
                    # invalid argument
                    append errMsg "-fk_synchronizer $paramVal "
                    exit_usage 2
                }
                set fk_synchronizer_value " -fk_synchronizer $cmdVal "
            }
            -clock_number {
                set paramVal [utf__process__string "clock_number" use_clock_number i args errMsg ValueOnly]
                switch -exact -- $paramVal {
                    2 -
                    4 -
                    8 -
                    16 {
                        set clock_number_value " -clock_number "
                        append clock_number_value $paramVal
                    }
                    default {
                        # invalid argument
                        append errMsg "-clock_number $paramVal "
                        exit_usage 2 
                    }
                } 
            }
            -accuracy {
                set paramVal [utf__process__string "accuracy" use_accuracy i args errMsg ValueOnly]
                switch -exact -- $paramVal {
                    16 -  
                    24 -
                    32 {
                        set accuracy_value " -accuracy $paramVal"
                    }
                    default {
                        # invalid argument
                        append errMsg "-accuracy $paramVal "
                        exit_usage 2                            
                    }
                }
            }
            -share_clock_bus -
            -number_of_bufgs {
                incr i
                #skip it
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    if {$use_frequency || $use_synthesis} {
        if {!$use_clock_name} {
            # invalid argument
            if {$use_frequency} {
                append errMsg "-frequency and -clock_name "
            } else {
                append errMsg "-synthesis and -clock_name "
            }
            exit_usage 17
        }
    } else {
        if {$use_clock_name} {
            append errMsg "-clock_name and -frequency/-synthesis "
            exit_usage 17
        }
    }
    if {$use_clock_name || $use_fk_synchronizer || $use_clock_number || $use_accuracy} {
        if {$use_clock_name} {
            set UTF__VCS_CMDS_DB(clock_config,clock_name,$clock_name_value) $clock_name_value
            set UTF__VCS_CMDS_DB(clock_config,$clock_name_value,cmd_index) $UTF__VCS_CMDS_DB(cmd_index)
            if {$use_frequency} {
                set UTF__VCS_CMDS_DB(clock_config,$clock_name_value,frequency) $frequency_value
            }
            if {$use_synthesis} {
                set UTF__VCS_CMDS_DB(clock_config,$clock_name_value,synthesis) $synthesis_value
            }
        }
        if {$use_fk_synchronizer} {
            set UTF__VCS_CMDS_DB(clock_config,fk_synchronizer) $fk_synchronizer_value
            set UTF__VCS_CMDS_DB(clock_config,fk_synchronizer,cmd_index) $UTF__VCS_CMDS_DB(cmd_index)
        }
        if {$use_clock_number} {
            set UTF__VCS_CMDS_DB(clock_config,clock_number) $clock_number_value
            set UTF__VCS_CMDS_DB(clock_config,clock_number,cmd_index) $UTF__VCS_CMDS_DB(cmd_index)
        }
        if {$use_accuracy} {
            set UTF__VCS_CMDS_DB(clock_config,accuracy) $accuracy_value
            set UTF__VCS_CMDS_DB(clock_config,accuracy,cmd_index) $UTF__VCS_CMDS_DB(cmd_index)
        }
    }
}

## \ingroup clocks
proc clocks {args} {
    set errMsg "\n"
    ##exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen clocks
        error $errMsg
    }

    global UTF__VCS_CMDS_DB
    incr UTF__VCS_CMDS_DB(cmd_index)

    set use_skew_offset 0
    set use_skew_offset_synchronous 0
    set use_skew_offset_delay 0
    set use_localize_clock_tree 0
    set use_glitches 0
    set use_detect_clock_delay 0
    set use_advanced_command_file 0
    set use_direct_routing 0
    set use_internal_clk 0
    set use_internal_data 0
    set use_clear_internal_clk_data 0

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    # transform all appearances of -<opt_name>=<opt_val> to be
    # in the standard format: -<opt_name> <opt_val>
    utf__replace_equal_by_space_in_args args argc
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -add_internal_clk {
                set cmd "vcs_clocks"
                append cmd [utf__process__string "add_internal_clk" use_internal_clk i args errMsg]        
                [eval $cmd]
            }
            -skew_offset -
            -skew_offset_sync -
            -skew_offset_synchronous -
            -skew_offset_delay_in_ns -
            -skew_offset_delay -
            -localize_clock_tree - 
            -glitches -
            -detect_clock_delay -
            -inter_fpga_clock_direct_routing -
            -direct_routing -
            -internal_clk -
            -add_internal_data -
            -internal_data -
            -clear_internal_clk_data -
            -advanced_file -
            -advanced_command_file {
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


## \ingroup xtors
proc xtors {args} {
    set errMsg "\n"
    ##exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen xtors
        error $errMsg
    }

    set cmd_pre "vcs_pre_elab_xtors "
    set cmd_post "vcs_post_elab_xtors "
    set use_add 0
    set use_type 0
    set use_mapping_script 0
    set use_add_xtor_path 0

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -add_zcei_xtors -
            -add_zemi3_xtors -
            -add_zemi4_xtors {
                append errMsg " $arg option is obsolete please use -add and -type options instead"
                exit_usage 0
            }
            -add {
                if {$use_add} {
                    # already processed/duplicate command
                    append errMsg "-add "
                    exit_usage 1
                } else {
                    set tmp_opt " -add {"
                        set modulelist [lindex $args [incr i]]
                        set ninstance [llength $modulelist]
                        if {$ninstance < 1} {
                            append errMsg "-add "
                            exit_usage 7
                        }
                        set ni 0
                        while {$ni < $ninstance} {
                            append tmp_opt " "
                            append tmp_opt [lindex $modulelist $ni]
                            incr ni
                        }
                        set use_add 1
                    append tmp_opt "}"
                    append cmd_pre $tmp_opt
                    append cmd_post $tmp_opt
                }
            }
            -add_xtor_path {
                append cmd_pre "[utf__process__directory "add_xtor_path" use_add_xtor_path i args errMsg]"
            }
            -type {
                if {$use_type} {
                    # already processed/duplicate command
                    append errMsg "-type "
                    exit_usage 1
                } else {
                    set tmp_opt " -type"
                    set cmdValOrig [lindex $args [incr i]]
                    set cmdVal [string tolower $cmdValOrig]
                    switch -exact -- $cmdVal {
                        zcei -
                        zemi3 -
                        zemi4 -
                        scemi {
                            append tmp_opt " $cmdVal"
                        }
                        default {
                            # unknown argument
                            append errMsg "-type "
                            append errMsg $cmdValOrig
                            exit_usage 2
                        }
                    }
                    append cmd_pre $tmp_opt
                    append cmd_post $tmp_opt
                    set use_type 1
                }
            }
            -mapping_script {
                append cmd_pre "[utf__process__file "mapping_script" use_mapping_script i args errMsg]"
            }
            -use_zebu_ip_root {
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

    set opt_checker [expr $use_add + $use_type]
    if {$opt_checker == 1} {
        append errMsg "-add and -type"
        exit_usage 17        
    }

    if {$use_add || $use_mapping_script || $use_add_xtor_path} {
        [eval $cmd_pre]
    }
    if {$use_add} {
        [eval $cmd_post]
    }
}

## \ingroup profile
proc profile {args} {
    set errMsg "\n"
    proc exit_usage {rc {warning 0}} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen profile
        if {$warning == 1} {
            puts $errMsg
        } else {
            error $errMsg
        }
    }
    set cmd_xtor "vcs_profile"
    set use_xtors 0
    set use_period 0
    set use_xtors_params 0
    set use_xtors_type 0

    set cmd_fsdb "vcs_fsdb"
    set use_dumpvars_report 0
    set use_dumpports_report 0

    set cmd_profile_compile "vcs_profile_compile"
    set use_compile 0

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
            -xtors {
                if {$use_xtors} {
                    # already processed/duplicate command
                    append errMsg "-xtors"
                    exit_usage 1
                } else {
                    set cmdVal ""
                    set validBool [checkBool [lindex $args [incr i]]]
                    if {$validBool == 1} {
                        set cmdVal "t"
                    } elseif {$validBool == 0} {
                        set cmdVal "f"
                    } else {
                        # invalid argument
                        append errMsg "-xtors [lindex $args $i]"
                        exit_usage 2
                    }
                    append cmd_xtor " -xtors $cmdVal"
                    set use_xtors 1
                }
            }
            -period {
                if {$use_period} {
                    # already processed/duplicate command
                    append errMsg "-period "
                    exit_usage 1
                } else {
                    incr i
                    append errMsg "WARNING: -period option is deprecated!"
                    exit_usage 0 1
                }
            }
            -xtors_params {
                if {$use_xtors_params} {
                    # already processed/duplicate command
                    append errMsg "-xtors_params"
                    exit_usage 1
                }
                if {!$use_xtors} {
                    # option is mandatory
                    append errMsg "-xtors"
                    exit_usage 5
                }

                utf__process__param "xtors_params" \
                        use_xtors_params i args param errMsg {type}
                set param_names [array names param]
                foreach param_name $param_names {
                    set new_args [list]
                    lappend new_args $param($param_name)
                    set new_argc -1
                    set tmp_opt ""
                    switch -exact -- $param_name {
                        type {
                            set tmp_opt [utf__process__enum "type" \
                                    {zemi_global zemi_dpi zemi_global_dpi legacy} \
                                    use_xtors_type \
                                    new_argc new_args errMsg]
                        }
                    }
                    append cmd_xtor $tmp_opt
                    set use_xtors_type 1
                }
            }
            -dumpvars_report {
                append cmd_fsdb [utf__process__bool "dumpvars_report" use_dumpvars_report i args errMsg]
                set use_other_valid_opts 1
            }
            -dumpports_report {
                append cmd_fsdb [utf__process__bool "dumpports_report" use_dumpports_report i args errMsg]
                set use_other_valid_opts 1
            }
            -compile {
                if {$use_compile} {
                    # already processed/duplicate command
                    append errMsg "-compile"
                    exit_usage 1
                } else {
                    set cmdVal ""
                    set validBool [checkBool [lindex $args [incr i]]]
                    if {$validBool == 1} {
                        set cmdVal "t"
                    } elseif {$validBool == 0} {
                        set cmdVal "f"
                    } else {
                        # invalid argument
                        append errMsg "-compile [lindex $args $i]"
                        exit_usage 2
                    }
                    append cmd_profile_compile " -compile $cmdVal"
                    set use_compile 1
                    set use_other_valid_opts 1
                }
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\""
                exit_usage 16
            }
        }
        incr i
    }

    if {($use_dumpvars_report || $use_dumpports_report)} {
        [eval $cmd_fsdb]
    }  
    if {$use_xtors} {
        [eval $cmd_xtor]
    } else {
        if {!$use_other_valid_opts} {
            exit_usage 3
        }
    }
    if {$use_compile} {
        [eval $cmd_profile_compile]
    }
}

## \ingroup probe_config_trace
proc probe_config {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen probe_config
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 2} {
        exit_usage 3
    }
    set cmd "vcs_probe_config"
    set use_type 0
    set use_action 0
    set use_bank 0
    set use_clock_path 0
    set use_clock 0
    set use_edge 0

    # transform all appearances of -<opt_name>=<opt_val> to be
    # in the standard format: -<opt_name> <opt_val>
    utf__replace_equal_by_space_in_args args argc
    set i 0
    while {$i < $argc} { 
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -type {
                append cmd [utf__process__enum "type" {sram_trace} use_type i args errMsg]
            }
            -action {
                append cmd [utf__process__enum "action" {create delete} use_action i args errMsg]
            }
            -bank {
                append cmd [utf__process__string "bank" use_bank i args errMsg]
            }
            -clock_path {
                append cmd [utf__process__string "clock_path" use_clock_path i args errMsg]
            }
            -clock {
                append cmd [utf__process__string "clock" use_clock i args errMsg]
            }
            -edge {
                append cmd [utf__process__enum "edge" {pos neg both} use_edge i args errMsg]
            }
            default {
                append errMsg "-$arg"
                exit_usage 16
            }
        }
        incr i

    }

    # for converged flow, handle options in VCS
    [eval $cmd]
}

## \ingroup smart_zice_config
proc smart_zice_config {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen smart_zice_config
        error $errMsg
    }
    set cmd_post "vcs_smart_zice_config"
    set use_vcc 0
    set use_connector 0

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
            -vcc {
                if {$use_vcc} {
                    # already processed/duplicate command
                    append errMsg "-vcc "
                    exit_usage 1
                } else {
                    set vccValOrig [lindex $args [incr i]]
                    set vccVal [string tolower $vccValOrig]
                    switch -exact -- $vccVal {
                        1v5 -
                        1v8 -
                        2v5 -
                        3v3 {
                            append cmd_post " -vcc "
                            append cmd_post $vccVal
                            set use_vcc 1
                        }
                        default {
                            # invalid argument
                            append errMsg "-vcc $vccValOrig "
                            exit_usage 2                            
                        }
                    }
                }
            }
            -connector {
                if ($use_connector) {
                    # already processed/duplicate command
                    append errMsg "-connector "
                    exit_usage 1
                } else {
                    set connectorVal [lindex $args [incr i]]
                    switch -exact -- $connectorVal {
                        HE10 {
                            append cmd_post " -connector "
                            append cmd_post $connectorVal
                            set use_connector 1
                        }
                        default {
                            # invalid argument
                            append errMsg "-connector $connectorVal "
                            exit_usage 2                            
                        }
                    }
                }
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    if {$use_vcc || $use_connector} {
        [eval $cmd_post]
    }
}

## \ingroup clustering
proc clustering {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen clustering
        error $errMsg
    }
    set curDir [pwd]

    set cmd ""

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
            -atomic_module {
                set cmd "vcs_resolve_for_BE -cmd_split {{cluster model -atomic_module=}{__module}} -module {"
                    set cmdVal [lindex $args [incr i]]
                    if {$i >= $argc || [string first "-" $cmdVal] == 0} {
                        append errMsg "clustering -atomic_module"
                        exit_usage 7
                    }
                    append cmd $cmdVal
                append cmd "}"
                [eval $cmd]
            }
            -system_auto_core_definition -
            -system_auto_core_generation -
            -system_auto_core_generation_advanced_file -
            -advanced_command -
            -system_auto_core_generation_advanced_command -
            -system_timing_optimization -
            -system_incremental_partitioning -
            -system_core_definition -
            -system_core_definition_file -
            -resource_usage -
            -resource_usage_manual -
            -resource_usage_details -
            -core_partitioning_goal -
            -core_adaptive_filling_rates -
            -core_incremental_partitioning -
            -core_timing_optimization -
            -output_mapping_file -
            -input_mapping_file -
            -auto_block_selection -
            -netlist_file_mode -
            -routability_aware -
            -routability_aware_params {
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

## \ingroup memory_preferences
proc memory_preferences {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen memory_preferences
        error $errMsg
    }

    set cmd ""
    set use_scan_path 0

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
            -scan_path {
                set cmd "vcs_memory_preferences "
                append cmd " -scan_path { "
                    set slist [lindex $args [incr i]]
                    set nlist [llength $slist]
                    if {$nlist < 1} {
                        append errMsg "-scan_path "
                        exit_usage 7
                    }
                    set mi 0
                    while {$mi < $nlist} {
                        append cmd " "
                        append cmd [lindex $slist $mi]
                        incr mi
                    }
                append cmd " }"
                [eval $cmd]
            }
            -advanced_command_file -
            -advanced_command -
            -zmem_clock_frequency -
            -max_bram_blocks -
            -max_uram_blocks -
            -max_lutram_blocks -
            -max_ramlut_blocks -
            -bram_to_uram_threshold  -
            -lutram_to_bram_threshold  -
            -manage_dual_port_bram_access -
            -ramlut_to_bram_threshold  {
                #skip value:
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

## \ingroup set_power_estimation
proc set_power_estimation {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen set_power_estimation
        error $errMsg
    }
    set curDir [pwd]
    set cmd "vcs_set_power_estimation"
    set argc [llength $args]
    if {$argc < 2} {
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
            -rtlname_file -
            -wire_file {
                set file_val [lindex $args [incr i]]
                set file_val [process_file_or_directory_name $curDir $file_val]
                #now we need to check if the file exist:
                verify_file_name file_val
                append cmd " $arg {$file_val}"                                
            }
            -fnmatch {
                append cmd " -fnmatch"
            }
            -object_not_found {
                append cmd " -object_not_found"
                set obj_not_found_val [lindex $args [incr i]]
                append cmd " $obj_not_found_val"
            }
            -type -
            -fifo {
                # ignored argument and its value (e.g.: -type global)
                incr i
            }
            default {
                # unrecognized argument
                set msg $arg
                append msg ": Not recognized in lib_vcs.tcl. Skipping..."
                puts $msg
            }
        }
        incr i
    }
    [eval $cmd]
}

## \ingroup clock_delay
proc clock_delay {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen clock_delay
        error $errMsg
    }
    set cmd "vcs_clock_delay "
    set use_debug 0
    set use_module 0
    set use_tolerance 0
    set use_auto_tolerance 0
    set use_gate_delay 0
    set use_transport_delay_depth 0
    set use_ignore_zero_delay 0
    set use_clockdelayport_timescale 0
    set use_perf_mode 0
    set use_sdc_mcp 0
    set use_sdc_mcp_mode 0
    set use_clockdelayport 0
    set use_instance_name 0
    set use_clock_path 0
    set use_reset_path 0
    set use_duty_low 0
    set use_duty_high 0
    set use_phase 0
    set use_reset_value 0
    set use_reset_duration 0
    set argc [llength $args]

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -module {
                if {$use_module} {
                    # already processed/duplicate command
                    append errMsg "-module"
                    exit_usage 1
                }
                append cmd [utf__process__list "module" use_module i args errMsg]
                set use_module 1    
            }
            -debug {
                append cmd [utf__process__bool "debug" use_debug i args errMsg]
            }
            -tolerance {
                append cmd [utf__process__none_neg_int "tolerance" use_tolerance i args errMsg]
            }
            -auto_tolerance {
                append  cmd [utf__process__bool "auto_tolerance" use_auto_tolerance i args errMsg]
            }
            -gate_delay {
                append  cmd [utf__process__bool "gate_delay" use_gate_delay i args errMsg]
            }
            -transport_delay_depth {
                append cmd [utf__process__pos_int "transport_delay_depth" use_transport_delay_depth i args errMsg]
            }
            -ignore_zero_delay {
                append  cmd [utf__process__bool "ignore_zero_delay" use_ignore_zero_delay i args errMsg]
            }
            -clockdelayport_timescale {
                utf__process__param "clockdelayport_timescale" use_clockdelayport_timescale i args param errMsg
                set param_names [array names param]
                set element [lindex $param_names 0]
                set validValue [regexp (|1|10|100)(s|ms|us|ns|ps|fs) $element matchstring sub1 sub2]
                if {$validValue == 1} {
                    append cmd [utf__process__output_format "clockdelayport_timescale" $element]
                } else {
                    # invalid argument
                    exit_usage 2
                }
            }
            -perf_mode {
                append  cmd [utf__process__none_neg_int "perf_mode" use_perf_mode i args errMsg]
            }
            -sdc_mcp {
                append  cmd [utf__process__bool "sdc_mcp" use_sdc_mcp i args errMsg]
            }
            -sdc_mcp_mode {
                append  cmd [utf__process__none_neg_int "sdc_mcp_mode" use_sdc_mcp_mode i args errMsg]
            }
            -insert_clock_delay_port_in_module {
                append  cmd [utf__process__string "insert_clock_delay_port_in_module" use_clockdelayport i args errMsg]
            }
            -instance_name {
                append  cmd [utf__process__string "instance_name" use_instance_name i args errMsg]
            }
            -clock_wire {
                append  cmd [utf__process__string "clock_wire" use_clock_path i args errMsg]
            }
            -reset_wire {
                append  cmd [utf__process__string "reset_wire" use_reset_path i args errMsg]
            }
            -duty_low {
                append cmd [utf__process__none_neg_int "duty_low" use_duty_low i args errMsg]
            }
            -duty_high {
                append cmd [utf__process__none_neg_int "duty_high" use_duty_high i args errMsg]
            }
            -phase {
                append cmd [utf__process__none_neg_int "phase" use_phase i args errMsg]
            }
            -reset_value {
                append cmd [utf__process__none_neg_int "reset_value" use_reset_value i args errMsg]
            }
            -reset_duration {
                append cmd [utf__process__none_neg_int "reset_duration" use_reset_duration i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    [eval $cmd]
}

# \ingroup encrypted_mod
proc encrypted_mod {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen encrypted_mod
        error $errMsg
    }
    set cmd "vcs_encrypted_mod "
    set use_mangle 0
    set use_delete_readback 0
    set use_encrypt_v2 0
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
            -mangle {
                append  cmd [utf__process__bool "mangle" use_mangle i args errMsg]
            }
            -delete_readback {
                append  cmd [utf__process__bool "delete_readback" use_delete_readback i args errMsg]
            }
            -encrypt_v2 {
                append  cmd [utf__process__bool "encrypt_v2" use_encrypt_v2 i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$args\" "
                exit_usage 16
            }
        }
        incr i
    }
    [eval $cmd]
}


# \ingroup set_hwtop
proc set_hwtop {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen set_hwtop
        error $errMsg
    }
    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }
    set cmd "vcs_set_hwtop"
    set use_module 0
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -module {
                append cmd "[utf__process__string "module" use_module i args errMsg]"
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\"."
                exit_usage 16
            }
        }
        incr i
    }

    [eval $cmd]
}

# \ingroup load_edif
proc load_edif {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen load_edif
        error $errMsg
    }
    set use_filename 0
    set use_edif_module 0
    set use_module 0
    set cmd "vcs_load_edif "
    set argc [llength $args]
    if { $argc < 3 } { exit_usage 19 }
    set i 0
    while { $i < $argc } {
        set arg [ lindex $args $i ]
        switch -exact -- $arg {
            -filename {
                append cmd "[utf__process__file "filename" use_filename i args errMsg]"
            }
            -edif_module {
                append cmd "[utf__process__string  "edif_module" use_edif_module i args errMsg]"
            }
            -module {
                append cmd "[utf__process__string  "module" use_module i args errMsg]"
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\"."
                exit_usage 16
            }
        }
        incr i
    }
    if {!$use_module || !$use_filename} {
        append errMsg "-module or -filename"
        exit_usage 5
    }
    [eval $cmd]
}

## \ingroup coverage
proc coverage {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen coverage
        error $errMsg
    }

    set cmd "vcs_coverage "
    set use_enable 0
    set use_cntr_impl 0
    set use_auto_bin_max 0

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -enable {
                append cmd [utf__process__bool "enable" use_enable i args errMsg]
            }
            -counter_implementation {
                append cmd [utf__process__enum "counter_implementation" {l31 l63 naive m31 ramlut} use_cntr_impl i args errMsg]
            }
            -auto_bin_max {
                append cmd [utf__process__none_neg_int "auto_bin_max" use_auto_bin_max i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    [eval $cmd]
}

## \ingroup defmapping
proc defmapping {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen defmapping
        error $errMsg
    }

    set use_path 0
    set use_use_fpga 0
    set use_object_not_found 0

    set use_path_no_switch 0
    set use_use_fpga_no_switch 0
    set use_rtlname 0
    set use_object_source 0

    set cmdPrefix "vcs_defmapping"

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -rtlname {
                set use_rtlname 1
            }
            -path {
                set val_path [utf__process__string "path" use_path i args errMsg ValueOnly]
            }
            -use_fpga {
                set val_fpga [utf__process__fpga "use_fpga" use_use_fpga i args errMsg ValueOnly]
            }
            -object_source {
                set val_object_source [utf__process__enum "object_source" {rtl edif} use_object_source i args errMsg ValueOnly]
            }
            -object_not_found {
                set val_object_not_found [utf__process__enum "object_not_found" {fatal warning} use_object_not_found i args errMsg ValueOnly]
            }
            default {
                if {$i == 0} {
                    # first argument
                    set use_path_no_switch 1
                    set val_path $arg
                } elseif {$i == 1} {
                    # second argument
                    set use_use_fpga_no_switch 1
                    utf__verify_fpga_name $arg args errMsg
                    set val_fpga $arg
                } else {
                    # unrecognized option
                    append errMsg "\"$arg\" "
                    exit_usage 16
                }
            }
        }
        incr i
    }

    set is_new_format 0
    set is_old_format 0
    # check mandatory option when switch used
    if {$use_path || $use_use_fpga} {
        set is_new_format 1
        if {!$use_path} {
            # -path option is mandatory
            append errMsg "-path "
            exit_usage 5 
        }

        if {!$use_use_fpga} {
            # -ufe_fpga option is mandatory
            append errMsg "-use_fpga "
            exit_usage 5 
        }
    }

    # check mandatory argument when switch Not used
    if {$use_path_no_switch || $use_use_fpga_no_switch || $use_rtlname} {
        set is_old_format 1
        if {!$use_path_no_switch} {
            # path is mandatory
            append errMsg "\[<mod_inst_name|top_module_name>\] argument is mandatory in defmapping old format:\n"
            append errMsg "\t\tdefmapping \[<mod_inst_name|top_module_name>\] \[<fpga_name>\] \[-rtlname\]\n"
            exit_usage 20 
        }

        if {!$use_use_fpga_no_switch} {
            # use_fpga is mandatory
            append errMsg "<fpga_name> argument is mandatory in defmapping old format:\n"
            append errMsg "\t\tdefmapping \[<mod_inst_name|top_module_name>\] \[<fpga_name>\] \[-rtlname\]\n"
            exit_usage 20 
        }
        # $use_rtlname may not exist while re-injection from zCoreBuild
    }

    if {$is_new_format && $is_old_format} {
        # could not be mix-used
        append errMsg "Cannot mixed use different defmapping formats:\n"
        append errMsg "\t\tdefmapping \[-path <mod_inst_name|top_module_name>\] \[-use_fpga <fpga_name>\] (recommended)\n"
        append errMsg "\t\tdefmapping \[<mod_inst_name|top_module_name>\] \[<fpga_name>\] \[-rtlname\]\n"
        exit_usage 20
    }

    if {(!$is_new_format) && (!$is_old_format) && (!$use_object_source)} {
        # No options
        exit_usage 3
    }

    if {$is_new_format || $is_old_format} { 
        # which means path & fpga defined
        append cmdPrefix " -path $val_path"
        append cmdPrefix " -use_fpga $val_fpga"
    }

    if {$use_object_source} {
        append cmdPrefix " -object_source $val_object_source"
    }

    if {$use_object_not_found} {
        append cmdPrefix " -object_not_found $val_object_not_found"
    }

    [eval $cmdPrefix]
}

## \ingroup verilog_force_release
proc verilog_force_release {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen verilog_force_release
        error $errMsg
    }

    set cmd "vcs_verilog_force_release "
    set use_enable 0
    set use_enable_enable_wls 0
    set use_include 0
    set use_exclude 0
    set use_local_driver_check 0
    set use_treat_as_wire 0
    set use_enable_zprop 0
    set use_create_task 0
    set use_wire_semantic 0
    set use_enhanced_wls 0

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -enable {
                append cmd [utf__process__bool "enable" use_enable i args errMsg]
            }
            -enable_wls {
                append cmd [utf__process__bool "enable_wls" use_enable_enable_wls i args errMsg]
            }
            -include {
                append cmd [utf__process__list "include" use_include i args errMsg]
            }
            -exclude {
                append cmd [utf__process__list "exclude" use_exclude i args errMsg]
            }
            -local_driver_check {
                append cmd [utf__process__bool "local_driver_check" use_local_driver_check i args errMsg]
            }
            -treat_as_wire {
                append cmd [utf__process__bool "treat_as_wire" use_treat_as_wire i args errMsg]
            }
            -enable_zprop {
                append cmd [utf__process__bool "enable_zprop" use_enable_zprop i args errMsg]
            }
            -create_task {
                append cmd [utf__process__bool "create_task" use_create_task i args errMsg]
            }
            -wire_semantic {
                append cmd [utf__process__bool "wire_semantic" use_wire_semantic i args errMsg]
            }
            -enhanced_wls {
                append cmd [utf__process__bool "enhanced_wls" use_wire_semantic i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    [eval $cmd]
}

## \ingroup modular_compile
proc modular_compile {args} {
}

## \ingroup scheduling
proc scheduling {args} {
}

## \ingroup wire_resolution
proc read_sdc { args } {
}

proc transparent_latch { args } {
}

proc wire_resolution {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen wire_resolution
        error $errMsg
    }
    set curDir [pwd]
    set argc [llength $args]
    if {$argc < 2} {
        exit_usage 3
    }

    set cmd "vcs_resolve_for_BE"
    set wire_res_cmd "wire_resolution"
    set use_conflict 0
    set use_rtlname 0    
    set use_exclude 0
    set use_fnmatch 0
    set use_tristate 0
    set use_wires 0
    set use_default_conflict 0
    set use_default_xmr_conflict 0
    set use_default_undriven 0
    set use_default_tristate 0
    set tristate_val 0

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    set j 0
    while {$j < $argc} {
        set arg [lindex $args $j]
        set arg_name [string range $arg 1 end]
        switch -exact -- $arg {
            -tristate {
                     set wire_res_cmd "tristate "
                     append wire_res_cmd [utf__process__enum "tristate" {pullup pulldown keeper} use_tristate j args errMsg ValueOnly]
                     set tristate_val 1
               }
            default {
                     # other option
                    }
        }
        incr j
    }

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -exclude {
                append wire_res_cmd [utf__process__string "exclude" use_exclude i args errMsg]
            }
            -fnmatch {
                    set fnmatch_val [utf__process__bool "fnmatch" use_fnmatch i args errMsg ValueOnly]
                    if {$fnmatch_val == "t"} {
                                       append wire_res_cmd [utf__process__output_format "fnmatch" ""]
                    }
            }
            -rtlname {
                    append errMsg "$arg "
                    exit_usage 22
            }
            -conflict {
               if {$tristate_val} {
                    append wire_res_cmd  [utf__process__enum "conflict" {wand wor} use_conflict i args errMsg]
                } else {
                    set conflict_val [utf__process__enum "conflict" {wand wor} use_conflict i args errMsg ValueOnly]
                    append wire_res_cmd " $conflict_val"
                }
            }
            -wires {
                set wires_val [utf__process__list__skip_opt_name "wires" use_wires i args errMsg]
            }
            -tristate {
            # skip, already treated
              incr i
            }
            -default_conflict {
                utf__process__enum "default_conflict" {wand wor} use_default_conflict i args errMsg ValueOnly
            }
            -default_xmr_conflict {
                # This is the only supported option for UCPC.
                # And, it is not supported by ZeBu.
                # Nonetheless we have this minimal support here, so that we can get a better error message.
                utf__process__enum "default_xmr_conflict" {wand wor xmr} use_default_xmr_conflict i args errMsg ValueOnly
                append errMsg "$arg is only supported in UCPC."
                exit_usage 25
            }
            -default_undriven {
                utf__process__enum "default_undriven" {0 1} use_default_undriven i args errMsg ValueOnly
            }
            -default_tristate {
                utf__process__enum "default_tristate" {pullup pulldown keeper} use_default_tristate i args errMsg ValueOnly
                #handled by lib_zTopBuild.tcl
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    if {$use_wires && !$use_conflict} {
        if {!$tristate_val} {
            append errMsg "-wires and ( -conflict | -tristate )"
            exit_usage 17
        }
    }
    if {$use_conflict && !$use_wires} {
        append errMsg "-conflict and -wires"
        exit_usage 17
    }   
    if {$use_exclude && !$use_wires} {
        append errMsg "-exclude and -wires"
        exit_usage 17
    }
    if {$tristate_val && !$use_wires} {
        append errMsg "-tristate and -wires"
        exit_usage 17
    }
    if {$use_fnmatch && !$use_wires} {
        append errMsg "-fnmatch and -wires"
        exit_usage 17
    }
    if {$use_default_conflict || $use_default_undriven || $use_default_tristate} {
        if {$use_wires || $use_conflict || $tristate_val} {
            append errMsg "-tristate, -wires and -conflict options are not allowed with -default_* options in the same command."
            exit_usage 6
        }
    } 
    if {$use_wires} {
        append cmd " -cmd_split {{$wire_res_cmd -wires }{__instance}} -instance $wires_val" 
        if {$use_fnmatch && $fnmatch_val == "t"} {
         append cmd " -fnmatch"
        }
        [eval $cmd]
    }
}

## \ingroup set_power_profile
proc set_power_profile {args} {
    #exit_usage
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen set_power_profile
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    set cmd "vcs_set_power_profile"
    set use_bucket_file_path 0
    set use_pairs_val 0
    set use_width_val 0

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -bucket_file {
                append cmd [utf__process__file "bucket_file" use_bucket_file_path i args errMsg]
            }
            -uip_if_fx_pairs -
            -udp_width {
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
    [eval $cmd]
}

## \ingroup power_profile
proc power_profile {args} {
    #exit_usage
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen power_profile
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    set cmd "vcs_power_profile"
    set use_bucket_file_path 0
    set use_opt_val 0
    set use_smash_hier 0
    set use_width_val 0
    set use_num_val 0
    set use_missing_bucket_sig_th_val 0
    set use_missing_critnet_th_val 0

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -weight_profile {
                append cmd [utf__process__file "weight_profile" use_bucket_file_path i args errMsg]
            }
            -optimize {
                append cmd [utf__process__enum "optimize" {CAPACITY BALANCED PERFORMANCE} use_opt_val i args errMsg]
            }
            -smash_hierarchy {
                append cmd [utf__process__enum "smash_hierarchy" {NONE CRITNET MEMORY BOTH} use_smash_hier i args errMsg]
            }
            -missing_bucket_signal_threshold {
                append cmd [utf__process__none_neg_int "missing_bucket_signal_threshold" use_missing_bucket_sig_th_val i args errMsg]
            }
            -missing_critical_net_threshold {
                append cmd [utf__process__none_neg_int "missing_critical_net_threshold" use_missing_critnet_th_val i args errMsg]
            }
            -udp_width {
                append cmd [utf__process__enum "udp_width" {32 16} use_width_val i args errMsg]
            }
            -udp_num {
                append cmd [utf__process__none_neg_int "udp_num" use_num_val i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    [eval $cmd]
}

## \ingroup eco
proc eco {args} {
    #exit_usage
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen eco
        error $errMsg
    }

    #eco is a zCoreBuild TCL command. It is passed to zTopBuild (lib_zTopBuild.tcl) by taking all the options.
    #In front-end, VCS need know whether this TCL command is enabled or not but doesn't care all the options.
    set cmd "vcs_eco"
    set use_reserve_scope 0
    set use_reserve_ports 0
    set use_recompile_on_error 0
    set use_frontend_protect 0
    set use_enable 0

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -reserve_scope {
                append cmd [utf__process__list "reserve_scope" use_reserve_scope i args errMsg]
            }
            -reserve_ports {
                append cmd " -reserve_ports "
            }
            -recompile_on_error {
                append cmd [utf__process__string "recompile_on_error" use_recompile_on_error i args errMsg ]
            }
            -frontend_protect {
                append cmd [utf__process__bool "frontend_protect" use_frontend_protect i args errMsg ]
            }
            -enable {
                append cmd [utf__process__bool "enable" use_enable i args errMsg ]
            }

        }
        incr i
    }

    [eval $cmd]
}

proc env_var_is_set {var} {
    global env

    ;# The braces around what expr is given are so necessary.
    ;# They don't just stop an extra round of substitution,
    ;# they stop syntax errors when $env($var) is the path to a file,
    ;# because the / in path names is interpreted as division by expr.
    return [expr {[info exists env($var)] && ($env($var) ne "")}]
}

## \ingroup hdl_cosim
proc hdl_cosim {args} {
    global UTF_SYMBOLS_DB
    #exit_usage
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen hdl_cosim
        error $errMsg
    }
    set cmd "vcs_hdl_cosim "
    set use_hwtop_module 0
    set use_hwtop_instance 0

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
            -hwtop_module {
                append cmd [utf__process__string "hwtop_module" use_hwtop_module i args errMsg]
            }
            -hwtop_instance {
                append cmd [utf__process__string "hwtop_instance" use_hwtop_instance i args errMsg]
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    if {!$use_hwtop_instance && !$use_hwtop_module} {
        # mandatory options.
        append errMsg "One of -hwtop_instance|-hwtop_module"
        exit_usage 5
    }
    if {$use_hwtop_instance && $use_hwtop_module} {
        # mutually exclusive options
        append errMsg "-hwtop_module and -hwtop_instance"
        exit_usage 6
    }
    set UTF_SYMBOLS_DB(USE_HDL_COSIM) 1
    set UTF_SYMBOLS_DB(HDL_COSIM_CMD) $cmd

    if {[env_var_is_set SNPS_ZEBU_INTERNAL_TEST_FIND_OBS_FLOWS]} {
        exit_usage 99
    }
}

# \ingroup signature
proc signature {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen signature 
        error $errMsg
    }
    set curDir [pwd]
    set argc [llength $args]
    if {$argc < 2} {
        exit_usage 3
    }

    set cmd "vcs_signature"
    set use_signal 0
    set use_instance 0
    set use_clock_name 0

    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            #this is for near-feature support, so please do not delete
            #-fpgas - 
            #-xtor_inputs -
            #-xtor_outputs -
            #-loops -
            #-collection_type -
            #-size -
            -fpga_stability_check {
                # skipping argument              
                incr i
            }
            #this is for near-feature support, so please do not delete
            #-signal {
            #append cmd " "
            #append cmd [utf__process__list "signal" use_signal i args errMsg]
            #}
            #-instance {
            #append cmd " "
            #append cmd [utf__process__list "instance" use_instance i args errMsg]
            #}
            #-clock_name {
            #append cmd " "
            #append cmd [utf__process__string "clock_name" use_clock_name i args errMsg]
            #}
            default {
                # unrecognized option
                append errMsg "\"$args\" "
                exit_usage 16
            }
        }
        incr i
    }

    if {$use_signal || $use_instance || $use_clock_name} {
        [eval $cmd]
    }
}
