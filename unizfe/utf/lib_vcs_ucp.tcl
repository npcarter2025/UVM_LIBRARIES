## \file
#VCS adapter script file - this is just a translator to call commands which are implemented inside VCS.
# For clarification this file will not generate any configuration file.

source "$UTF_PATH/common.tcl"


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
#vcs internal implemetation of memory_preferences command.
# \endinternal
proc vcs_memory_preferences { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command memory_preferences $origargs vcs_memory_preferences $args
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
            -report_all -
            -auto_disable -
            -report_only_failure {
                #skip option
            }
            -max_thread_active {
                #skip also argument:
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

##\internal
#vcs internal implemetation of UTF memories -flops 
# \endinternal
proc vcs_pre_elab_memories { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command memories $origargs vcs_pre_elab_memories $args
}

##\internal
#vcs internal implemetation of UTF memories command 
# \endinternal
proc vcs_post_elab_memories { args } {
    #get the original command arguments for documentation
    upvar args origargs
    document_command memories $origargs vcs_post_elab_memories $args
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
                            append cmdElab " MakeSyncWritesNegedge"
                        }
                        composite {
                            append errMsg "-make_sync_writes_specific $cmdValOrig "
                            exit_usage 18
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

        if {$use_memory_type_replicate} {
            utf__memories__process__word__length__list "-module" use_module module_opt_list "-module_values" cmdPostElab errMsg args
            utf__memories__process__word__length__list "-instance" use_instance instance_opt_list "-instance_values" cmdPostElab errMsg args
        }
    }

    if {!$use_zmem} {
        if {$use_type} {
            append errMsg "-type must be used with -zmem "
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

    if {$use_zmem || $use_flops || $use_mem_size_threshold || $use_mem_port_threshold || $use_drop_write_only} {
        [eval $cmdPostElab]
        [eval $cmdPreElab]
    }
    if {$use_zmem_scripts} {
        [eval $cmdPreElab]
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
        error $errMsg
    }

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }

    set synthOpts "vcs_uc_synth_opts"
    set use_ignore_unique_case 0
    set use_wls_option_file 0
    set use_wls_option 0
    set use_simon_option_file 0
    set use_check_utf_vs_advanced_command_file 0
    set use_debug_fmcheck_dump 0
    set use_enhanced_sv_interface_support 0
    set use_bottomup_hierpath_dir 0
    set use_enhanced_var_select_xmr 0
    set use_disable_bidir_native_xmr 0
    set use_handle_complex_vh_xmr 0
    set use_allow_unresolved_xmr 0
    set use_resolve_force_xmr_be 0
    set use_dont_bbox_for_xmr_on_output 0
    set use_generate_db_for_fmcheck 0
    set use_max_loop_iterations 0
    set use_blackbox 0
    set use_full_blackbox 0
    set use_dont_make_blackbox 0
    set use_blackbox_path 0
    set use_allow_upward_xmr_inside_interface 0
    set use_advanced_command_file 0
    set use_advanced_command_file_dut_only 0
    set use_enable_xmr_check 0
    set use_disable_rtlname_check 0
    set user_override_fpga_prims 0
    set use_vfs 0
    set use_real_number_modeling 0
    set use_consistency_check 0
    set use_dwbb_fpga_check_usage 0
    set use_synthesize_shortreal_with_32bits 0
    set use_enable_xmr_threads 0
    set use_fp_perf_mode 0
    set use_fp_perf_mode_diag 0
    set use_allow_implementasflops_on_utf_target 0
    set use_set_stack_ctrl 0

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

            -wls_option {
                append synthOpts [utf__process__string "wls_option" use_wls_option i args errMsg Default AllowDashedValue]
            }
            -simon_option_file {
                append synthOpts [utf__process__file "simon_option_file" use_simon_option_file i args errMsg]
            }
            -wls_option_file {
                append synthOpts [utf__process__file "wls_option_file" use_wls_option_file i args errMsg]
            }
            -generate_db_for_fmcheck {
                append synthOpts [utf__process__bool "generate_db_for_fmcheck" use_generate_db_for_fmcheck i args errMsg]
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
            -allow_unresolved_xmr {
                append synthOpts [utf__process__bool "allow_unresolved_xmr" use_allow_unresolved_xmr i args errMsg]
            }
            -resolve_force_xmr_be {
                append synthOpts [utf__process__bool "resolve_force_xmr_be" use_resolve_force_xmr_be i args errMsg]
            }
            -dont_bbox_for_xmr_on_output {
                append synthOpts [utf__process__bool "dont_bbox_for_xmr_on_output" use_dont_bbox_for_xmr_on_output i args errMsg]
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
            -max_loop_iterations {
                append synthOpts [utf__process__none_neg_int "max_loop_iterations" use_max_loop_iterations i args errMsg]
            }
            -full_blackbox -              
            -advanced_command_file -
            -advanced_command_file_dut_only -
            -ignore_unique_case - 
            -debug_fmcheck_dump -
            -check_utf_vs_advanced_command_file -
            -rdb_enable -
	    -dwbb_fpga_use_library -
	    -dwbb_fpga -
            -advanced_command {
                append errMsg "synthesis command option \"$arg\" is not supported in the ucpc flow.\n"
                exit_usage 16
            }
            -user_override_fpga_prims {
                append synthOpts [utf__process__bool "user_override_fpga_prims" user_override_fpga_prims i args errMsg]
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

    set uses0 [expr $use_simon_option_file || $use_generate_db_for_fmcheck || $use_wls_option_file || $use_wls_option || $use_allow_implementasflops_on_utf_target || $use_max_loop_iterations]
    set uses1 [expr $use_enable_xmr_check || $use_disable_rtlname_check || $use_enhanced_sv_interface_support || $use_rdb_enable || $user_override_fpga_prims || $use_vfs || $use_real_number_modeling || $use_synthesize_shortreal_with_32bits || $use_enhanced_var_select_xmr || $use_disable_bidir_native_xmr || $use_handle_complex_vh_xmr || $use_allow_unresolved_xmr || $use_resolve_force_xmr_be || $use_dont_bbox_for_xmr_on_output || $use_bottomup_hierpath_dir || $use_fp_perf_mode || $use_fp_perf_mode_diag || $use_enable_xmr_threads || $use_consistency_check || $use_dwbb_fpga_check_usage] 
    if {$uses0 || $uses1} {
        [eval $synthOpts]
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
                append cmd [utf__process__list "scan_path" use_scan_path i args errMsg]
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
                append errMsg "synthesis command option \"$arg\" is not supported in this flow.\n"
                exit_usage 16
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

proc vcs_verilog_force_release {args} {
    #get the original command arguments for documentation
    upvar args origargs
    document_command verilog_force_release  $origargs vcs_verilog_force_release $args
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
            -enhanced_wls {
                append cmd [utf__process__bool "enhanced_wls" use_enhanced_wls i args errMsg]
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

## \ingroup wire_resolution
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
                # The rest of the options are thrown away.
                # Nonetheless, we do syntax checking, because the UTF file may also be used in ZeBu.
                # Note that before this option was supported for UCPC,
                # this proc did not even exist, so no syntax checking at all was done for this wire_resolution command.
                append cmd [utf__process__enum "default_xmr_conflict" {wand wor xmr} use_default_xmr_conflict i args errMsg]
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
    if {$use_default_conflict || $use_default_xmr_conflict || $use_default_undriven || $use_default_tristate} {
        if {$use_wires || $use_conflict || $tristate_val} {
            append errMsg "-tristate, -wires and -conflict options are not allowed with -default_* options in the same command."
            exit_usage 6
        }
    } 
    if {0 && $use_wires} {
        append cmd " -cmd_split {{$wire_res_cmd -wires }{__instance}} -instance $wires_val" 
        if {$use_fnmatch && $fnmatch_val == "t"} {
            append cmd " -fnmatch"
        }
        [eval $cmd]
    }

    if {$use_default_xmr_conflict} {
        [eval $cmd]
    }
}
