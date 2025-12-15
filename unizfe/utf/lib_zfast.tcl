## \file
#zfast translation script file.

source "$UTF_PATH/common.tcl"


#Global flags to cross-reference csa and optimization options
set OPT_LEVEL ""

# This must be computed the exact same way that WHICH_VCS_LUT_COSTS_CMD is computed in lib_vcs.tcl,
#   so that the LUTcost attributes produced here will correctly correlate with the
#   LUTCost attributes produced in lib_vcs.tcl
# For example, with UTF commands 
#   optimization -lut_costs {10 10 10 50 100}
#   optimization -lut_costs {10 12 15 20 30}  -module {my_hw_top}
#   optimization -lut_costs {10 10 12 15 20}  -module {dut}
# we will get from lib_zfast.tcl
#   ./utf_generatefiles/global_utf.hcsrc:Compile:PLY:LUTcost=(10 10 10 50 100)
#   ./utf_generatefiles/global_utf.hcsrc:Compile:PLY:LUTcost:2=(10 12 15 20 30)
#   ./utf_generatefiles/global_utf.hcsrc:Compile:PLY:LUTcost:3=(10 10 12 15 20)
# and from lib_vcs.tcl
#   ./design/synth_Default_RTL_Group/hcsrc.iba:+Compile:PLY:LUTcost:PerModule=(my_hw_top 2)
#   ./design/synth_Default_RTL_Group/hcsrc.iba:+Compile:PLY:LUTcost:PerModule=(dut 3)
# and the "2" and the "3" produced by the one must correctly match the "2" and the "3" produced by the other.
set UTF_SYMBOLS_DB(WHICH_ZFAST_LUT_COSTS_CMD) 0

#hcsrc attributes can be overridden so to implement default attributes
#we just put the following in advance:
utf_quote "Compile:DPI:Enable=true";
utf_quote "Compile:CCall:SupportDollarDisplay=true"
utf_quote "@Compile:DPI:ImplementAsProbe=false";
utf_quote "UceSynth=true";
utf_quote "Compile:SimplifySenseExpr=true";
utf_quote "hcs:sva=true";
utf_quote "Compile:Sva:FullModeAll=false";
utf_quote "Compile:SVA:InfiniteRange=20";
utf_quote "Internal:DumpMacroBodies=false"; # prevents inlining of fs_macros content.


# \ingroup assertion_synthesis
proc assertion_synthesis {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen assertion_synthesis
        error $errMsg
    }
    global ZCUI_CMDS
    global INPUT_CMDS
    puts "lib_zfast.tcl: Processing UTF command 'assertion_synthesis'"
    utf_quote "# Begin SVA options";

    set cmd ""
    set INPUT_CMDS(assertion_synthesis) 1
    set use_auto_disable 0
    set use_report_only_failure 0
    set use_report_all 0
    set use_max_thread_active 0
    set use_verbose 0
    set use_ignore 0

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
            -auto_disable {
                #puts "assertion_synthesis: Processing option '-auto_disable'"
                if {$use_auto_disable} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd "zFe:SvaAutoDisable=true"
                    utf_quote $cmd
                    set use_auto_disable 1
                }
            }
            -report_only_failure {
                #puts "assertion_synthesis: Processing option '-report_only_failure'"
                if {$use_report_all} {
                    # conflict with other command
                    append errMsg "-report_all and -report_only_failure "
                    exit_usage 6
                } elseif {$use_report_only_failure} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd "Compile:Sva:FullModeAll=false"
                    utf_quote $cmd
                    set use_report_only_failure 1
                }
            }
            -report_all {
                #puts "assertion_synthesis: Processing option '-report_all'"
                if {$use_report_only_failure} {
                    # conflict with other command
                    append errMsg "-report_all and -report_only_failure "
                    exit_usage 6
                } elseif {$use_report_all} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd "Compile:Sva:FullModeAll=true"
                    utf_quote $cmd
                    set use_report_all 1
                }
            }
            -max_thread_active {
                #puts "assertion_synthesis: Processing option '-max_thread_active'"
                if {$use_max_thread_active} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmdVal [lindex $args [incr i]]
                    if {[string is integer $cmdVal]
                        && $cmdVal >= 0
                    } then {
                        set cmd "Compile:SVA:InfiniteRange=$cmdVal"
                        utf_quote $cmd
                        set use_max_thread_active 1
                    } else {
                        # invalid argument
                        append errMsg "Argument value must be not negative integer. "
                        exit_usage 15
                    }
                }
            }
            -verbose {
                if {$use_verbose} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set validBool [checkBool [lindex $args [incr i]]]
                    if {$validBool == 1} {
                        set cmd "SVA:DebugConversion=true"
                        utf_quote $cmd
                        set cmd "Compile:DumpAfterKillSva=false"
                        utf_quote $cmd
                        set $use_verbose 1
                    } elseif {$validBool == 0} {
                        set $use_verbose 1
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                }
            }
            -ignore {
                set ignoreVal [utf__process__enum "ignore" {ALL CONCURRENT IMMEDIATE ASSERT COVER PACKAGE PROC PROC_LOOP CONCURRENT_PROC_LOOP IMMEDIATE_PROC_LOOP UNSUPPORTED}  use_ignore i args errMsg ValueOnly]
                if {$ignoreVal eq "unsupported"} {
                    set cmd "SVA:KillUnsupported=true"
                    utf_quote $cmd
                }
            }
            -fire_all_triggers -
            -never_fatal {
            }
            +assert -
            -assert -
            +module -
            -module -
            +tree -
            -tree -
            +path -
            -path -
            -hier -
            -enable_ctrl_tasks -
            -unique_if_case -
            -cover_max_states -
            -dump_state_count -
            -enable {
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
    utf_quote "# End SVA options";
}


## \ingroup optimization
proc optimization {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen optimization
        error $errMsg
    }
    global OPT_LEVEL
    global INPUT_CMDS
    global UTF_SYMBOLS_DB
    puts "lib_zfast.tcl: Processing UTF command 'optimization'"
    #utf_quote "# Begin optimization options"

    set lut_costs_list [list]
    set use_aggressive 0
    set use_normal 0
    set use_no_opt 0
    set use_module 0
    set use_instance 0
    set use_dsp_limit 0
    set use_lut_costs 0
    set cmd ""
    set dspLimitCmd ""
    set INPUT_CMDS(optimization) 1

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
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
            -module {
                set use_module 1
                #skip list of modules
                incr i
            }
            -instance {
                set use_instance 1
                #skip list of instances
                incr i
            }
            -dsp_mult_threshold {
                set cmdVal [lindex $args [incr i]]
                if {[string is integer $cmdVal]} {
                    set use_dsp_mult_threshold 1
                    set cmd "Compile:Expand:DSPMulThreshold=$cmdVal"
                    utf_quote $cmd
                } else {
                    exit_usage 2
                }
            }
            -dsp_limit {
                set cmdVal [utf__process__none_neg_int  "dsp_limit" use_dsp_limit i args errMsg ValueOnly]
                set dspLimitCmd "Compile:DSPLimit=$cmdVal"
                set use_dsp_limit 1
            }
            -lut_costs {

                # The return value from utf__process__list is not used
                utf__process__list "lut_costs" use_lut_costs i args errMsg

                # Incrementing i happened in utf__process__list
                set lut_costs_list [lindex $args $i]
                foreach lut_costs_val $lut_costs_list {
                    if {!([string is integer -strict $lut_costs_val] && ($lut_costs_val >= 0))} {
                        append errMsg "-lut_costs must be followed by a list of non-negative numbers, instead '$lut_costs_val' is used!"
                        exit_usage 15
                    }
                }

                incr UTF_SYMBOLS_DB(WHICH_ZFAST_LUT_COSTS_CMD)
            }
            -remove_unconnected_blackboxes {
                set cmdPrefix "Compile:DropUnconnectedBBoxes"
                set validBool [checkBool [lindex $args [incr i]]]
                if {$validBool == 1} {
                    set cmdVal "true"
                } elseif {$validBool == 0} {
                    set cmdVal "false"
                } else {
                    # invalid argument
                    exit_usage 2
                }
                set cmd "$cmdPrefix=$cmdVal"
                utf_quote $cmd
            }
            -area_effort -
            -share_level -
            -enc_mux_threshold -
            -expand_dsp_mult_threshold -
            -drop_dead_logic -
            -enhanced_loop_xform -
            -instance -
            -inline -
            -inline_disable -
            -never_inline -
            -never_inline_disable -
            -auto_inline_limit -
            -celldefine -
            -auto_inline_cost_refine -
            -auto_inline_params -
            -number_of_threads -
            -qor_opt_enable -
            -qor_opt_disable -
            -boundary_opt -
            -latch_clocks -
            -auto_inline_port_size_threshold -
            -pass_opt_levels -
            -top_down_roots -
            -tree -
            -techmapping -
            -techmapping_constraints_file -
            -techmapping_advanced_command_file -
            -cell_size -
            -auto_partitioning -
            -auto_partitioning_threshold -
            -max_part_count -
            -max_part_size -
            -min_part_size -
            -auto_partitioning_candidates -
            -never_partition {
                #skip also argument
                incr i
            }
            -regex {
                #skip option without argument
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }

    #only handle global opt levels if there is a module specific opt level let VCS handle this as iba.
    if {!$use_module && !$use_instance} {
        set opt_level_checker [expr $use_no_opt + $use_normal + $use_aggressive]
        if { $opt_level_checker > 1 } {
            append errMsg "(-aggressive|-maxopt|-max_opt) <--> (-normal|-keep_registers) <--> (-no_opt|-noopt|-no)"
            exit_usage 6
        }
        utf__create_new_target_error_if_in_block
        if {$use_no_opt} {
            set OPT_LEVEL "no_opt"
        }
        if {$use_normal} {
            set OPT_LEVEL "normal"
        }
        if {$use_aggressive} {
            set OPT_LEVEL "aggressive"
        }
    }

    if {!$use_module && !$use_instance} {
        if {$use_dsp_limit} {
            utf_quote $dspLimitCmd
        }
    }

    if {$use_lut_costs} {
        if {$use_module || $use_instance} {
            utf_quote "Compile:PLY:LUTcost:$UTF_SYMBOLS_DB(WHICH_ZFAST_LUT_COSTS_CMD)=($lut_costs_list)"
        } else {
            utf_quote "Compile:PLY:LUTcost=($lut_costs_list)"
        }
    }
}

# \ingroup synthesis
proc synthesis {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen synthesis
        error $errMsg
    }
    puts "lib_zfast.tcl: Processing UTF command 'synthesis'"

    set cmd ""
    set use_advanced_command     0
    set use_max_loop_iterations  0
    set use_use_vfs              0
    set use_real_number_modeling 0
    set use_synthesize_shortreal_with_32bits 0
    set use_user_override_fpga_prims 0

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
            -use_vfs {
                set val [utf__process__bool "use_vfs" use_use_vfs i args errMsg ValueOnly]
                if {$val == "t"} {
                    set cmd "Compile:UseVFS=true"
                    utf_quote $cmd
                } else {
                    set cmd "Compile:UseVFS=false"
                    utf_quote $cmd
                }
            }
            -real_number_modeling {
                set val [utf__process__bool "real_number_modeling" use_real_number_modeling i args errMsg ValueOnly]
                if {$val == "t"} {
                    set cmd "Compile:UseRealNumberModeling=true"
                    utf_quote $cmd
                } else {
                    set cmd "Compile:UseRealNumberModeling=false"
                    utf_quote $cmd
                }
            }
            -synthesize_shortreal_with_32bits {
                set val [utf__process__bool "synthesize_shortreal_with_32bits" use_synthesize_shortreal_with_32bits i args errMsg ValueOnly]
                if {$val == "t"} {
                    set cmd "Compile:SynthesizeShortrealWith32Bits=true"
                    utf_quote $cmd
                } else {
                    set cmd "Compile:SynthesizeShortrealWith32Bits=false"
                    utf_quote $cmd
                }
            }
            -fp_perf_mode -
            -fp_perf_mode_diag -
            -advanced_command_file -
            -advanced_command_file_dut_only -
            -ignore_unique_case -
            -wls_option -
            -simon_option_file -
            -wls_option_file -
            -check_utf_vs_advanced_command_file -
            -debug_fmcheck_dump -
            -enhanced_sv_interface_support -
            -enable_xmr_threads -
            -bottomup_hierpath_dir -
            -enhanced_var_select_xmr -
            -disable_bidir_native_xmr -
            -handle_complex_vh_xmr -
            -blackbox -
            -full_blackbox -
            -dont_make_bbox -
            -rdb_enable -
            -allow_implementasflops_on_utf_target -
            -set_stack_ctrl_val -
            -allow_unresolved_xmr -
            -allow_upward_xmr_inside_interface -
            -resolve_force_xmr_be -
            -dont_bbox_for_xmr_on_output -
            -enable_xmr_check -
            -disable_rtlname_check -
            -consistency_check -
            -dwbb_fpga_check_usage -
            -dwbb_fpga_use_library -
            -dwbb_fpga -
            -blackbox_path {
                #also skip argument
                incr i
            }
            -generate_db_for_fmcheck {
                set fmcheck_arg [lindex $args [incr i]]
                set cmd "zFe:fmcheck=$fmcheck_arg"
                utf_quote $cmd
            }
            -generate_db_for_fmcheck_modules {
                set fmcheck_arg [lindex $args [incr i]]
                set cmd "zFe:fmcheck=true"
                utf_quote $cmd
            }
            -generate_db_for_fmcheck_module_file {
                set fmcheck_arg [lindex $args [incr i]]
                set cmd "zFe:fmcheck=true"
                utf_quote $cmd
            }
            -user_override_fpga_prims {
                set val [utf__process__bool "user_override_fpga_prims" use_user_override_fpga_prims i args errMsg ValueOnly]
                if {$val == "t"} {
                    set cmd "Compile:UserOverrideFPGAPrims=true"
                    utf_quote $cmd
                } else {
                    set cmd "Compile:UserOverrideFPGAPrims=false"
                    utf_quote $cmd
                }
            }
            -advanced_command {
                set cmd [lindex $args [incr i]]
                utf_quote $cmd
                incr use_advanced_command
            }
            -max_loop_iterations {
                if {$use_max_loop_iterations} {
                    # already processed/duplicate command
                    append errMsg "-max_loop_iterations "
                    exit_usage 1
                } else {
                    set cmdPrefix "Compile:MaxLoopIterations"
                    set cmdVal [lindex $args [incr i]]
                    if {![string is integer -strict $cmdVal]} {
                        append errMsg "-max_loop_iterations value: $cmdVal is not an integer! "
                        exit_usage 0
                    }
                    set cmd "$cmdPrefix=$cmdVal"
                    utf_quote $cmd
                    set use_max_loop_iterations 1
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
}

## \ingroup dpi_synthesis
proc dpi_synthesis {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen dpi_synthesis
        error $errMsg
    }
    puts "lib_zfast.tcl: Processing UTF command 'dpi_synthesis'"

    set use_enable_all 0
    set use_enable_alc 0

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
            -frequency -
            -ignore -
            +dpi -
            -dpi -
            +module - 
            -module -
            +tree -
            -tree -
            +path -
            -path -
            -hier -
            -optimize_width -
            -advanced_dpi -
            -enable_wls -
            -offline -
            -timestamp {
                incr i
            }
            -enable {
                set arg_val [lindex $args [expr {$i + 1}]]
                set arg_value [string tolower $arg_val]
                if {$arg_value eq "alc"} {
                    set enableVal [utf__process__enum "enable" {ALL ALC} use_enable_alc i args errMsg ValueOnly]
                } elseif {$arg_value eq "all"} {
                    set enableVal [utf__process__enum "enable" {ALL ALC} use_enable_all i args errMsg ValueOnly]
                } else {
                    append errMsg "For option -enable \"$arg_val\" "
                    exit_usage 15
                }
                if {$enableVal eq "alc"} {
                    set cmd "Compile:DPI:NoALC=false"
                    utf_quote $cmd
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
}
