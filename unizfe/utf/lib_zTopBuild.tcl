## \file
#zTopBuild translation script file.

source "$UTF_PATH/common.tcl"


source "$UTF_PATH/lib_zTopBuild_common.tcl"

# Use the new commands framework in the flow:
# generate probe commands by VCS towards zTopBuild instead of UTF translator.
# This is enabled by default, can be disabled by -Xmariusp switch.
# In order to turn it off, before calling zCui, type "setenv VCS_MARIUSP 0x200000"
# in shell, will have effect in both utftran and vcs as -Xmariusp=0x200000.
if { [info exists ::env(VCS_MARIUSP)] } {
    set ::VCS_ZEBU_PROBE_FORCE_NEWFW_DISABLE [expr {[expr {$::env(VCS_MARIUSP) & 1 << 21}]?1:0}]
} else {
    set ::VCS_ZEBU_PROBE_FORCE_NEWFW_DISABLE 0
}

#This is set if setenv VCS_KFIR 0x8000 is done.
#This is a temporary solution to be able to check zTopBuild defaults change for star 9000802229
if { [info exists ::env(VCS_KFIR)] } {
    set ::ZEBU_UFE_ZTOPBUILD_UTF_DEFAULTS_9000802229 [expr {[expr {$::env(VCS_KFIR) & 1 << 15}]?1:0}]
} else {
    set ::ZEBU_UFE_ZTOPBUILD_UTF_DEFAULTS_9000802229 0
}

# ORIG_ZTOPBUILD_CMDS will store temporarily the default command list when we are
# inside new target context. Inside target context ZTOPBUILD_CMDS will be appended.
# # Upon closing the target context ZTOPBUILD_CMDS will be stored in 
# ZTOPBUILD_CMDS_PER_CONTEXT associative array and default target commands will be restored 
# back to ZTOPBUILD_CMDS from ORIG_ZTOPBUILD_CMDS. 
set ORIG_ZTOPBUILD_CMDS [list]
array set ZTOPBUILD_CMDS_PER_CONTEXT {}
set ZTOPBUILD_CMDS [list]

## \internal
# This proc replaces ztopbuild command value to a new one, or adds a new command.
# \endinternal
proc utf__set_ztopbuild_command_value {cmd new_value} {
    global ZTOPBUILD_CMDS
    utf__replace_or_create_element_from_list_by_prefix ZTOPBUILD_CMDS "${cmd} " $new_value
}

## \internal
# set_ztopbuild_cmds_per_context
# Store default target commands in ORIG_ZTOPBUILD_CMDS and get new target commands from
# ZTOPBUILD_CMDS_PER_CONTEXT map if exists. Otherwise create and init the new list in ZTOPBUILD_CMDS. 
# \endinternal
proc utf__set_ztopbuild_cmds_per_context { context } {
    global UTF_SYMBOLS_DB
    global ZTOPBUILD_CMDS
    global ORIG_ZTOPBUILD_CMDS
    global ZTOPBUILD_CMDS_PER_CONTEXT
    #Save original commands list.
    set ORIG_ZTOPBUILD_CMDS $ZTOPBUILD_CMDS
    if {[info exists ZTOPBUILD_CMDS_PER_CONTEXT($context)]} {
        set ZTOPBUILD_CMDS $ZTOPBUILD_CMDS_PER_CONTEXT($context)
    } else {
        generate_zTopBuild_configuration_header
        set ZTOPBUILD_CMDS [list]
    }
}

## \internal
# restore_no_target_ztopbuild_cmds
# Save target ztopbuild_commands in ZTOPBUILD_CMDS_PER_CONTEXT map and restore default target
# commands from ORIG_ZTOPBUILD_CMDS to ZTOPBUILD_CMDS.
# \endinternal
proc utf__restore_no_target_ztopbuild_cmds { context } {
    global UTF_SYMBOLS_DB
    global ZTOPBUILD_CMDS
    global ORIG_ZTOPBUILD_CMDS
    global ZTOPBUILD_CMDS_PER_CONTEXT
    set ZTOPBUILD_CMDS_PER_CONTEXT($context) $ZTOPBUILD_CMDS
    #restore default target original commands list.
    set ZTOPBUILD_CMDS $ORIG_ZTOPBUILD_CMDS
}

##\internal
#(Internal) This procedure simply quote the str to the output configuration file
# \endinternal
proc zTopBuild_quote {str} {
    writeConfig "$str";
    writeConfig "\n";
}

#default values:        
proc generate_zTopBuild_configuration_header {} {
    set filepath "vcs_zTopBuild_commands_with_resolved_names.tcl"

    zTopBuild_quote "source \[file join \[file dirname \[info script\]\] $filepath]"
    if { $::ZEBU_UFE_ZTOPBUILD_UTF_DEFAULTS_9000802229 } {
        zTopBuild_quote "synchro noDelay"
        zTopBuild_quote "cluster disable -ac_opt_zdelay"
    }
    #zTopBuild_quote "source $filepath_incr"
} 
generate_zTopBuild_configuration_header

##Obsolete. advanced_files command is obsolete: please use ztopbuild -advanced_command_file \<file\> instead
proc advanced_files {args} {
    proc exit_usage {rc {errMsg ""}} {
        append errMsg "\n" [parseRC $rc] "\n"
        append errMsg "Usage:" "\n"
        append errMsg "\nUsage:\n    advanced_files -ztop_input_file <filename>\n"
        error $errMsg
    }

    set curDir [pwd]

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -h {
                exit_usage 0
            }
            -ztop_input_file  {
                set cmd "source "
                set cmdVal [lindex $args [incr i]]
                verify_file_name cmdVal
                if {[string first "/" $cmdVal] != 0} {
                    #puts "relative path"
                    append cmd "{$curDir/$cmdVal}"
                } else {
                    #puts "absolute path"
                    append cmd "{$cmdVal}"
                }
                writeConfig "$cmd\n"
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

## \ingroup blackbox
proc blackbox {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen blackbox
        error $errMsg
    }

    puts "ztopbuild_lib.tcl: Processing UTF command 'blackbox'"
    set cmd "blackbox"
    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        # you can add additional options for blackbox options checkings between the -h option to default:
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            default {
                append cmd " " $arg
            }
        }
        incr i
    }
    writeConfig "$cmd\n"
}

set FORCE_RTLNAME "-force_rtlname"

## \ingroup probe_signals
proc probe_signals {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen probe_signals
        error $errMsg
    }

    set in_converged_flow [utf__in_converged_flow]
    set curDir [pwd]
    set cmd "probe_signals"
    set argc [llength $args]
    set i 0
    set write_probe_signals 1
    set write_force_rtlname 0
    set use_bank 0
    set use_type 0
    set use_rtlname 0
    set use_label 0
    set use_init_value 0
    set use_type_sram_trace 0
    set use_type_port_read 0
    set use_type_port_write 0
    set use_type_static 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        # you can add additional options checking between the -h option to default:
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -type {
                set typeVal [utf__process__string "type" use_type i args errMsg ValueOnly]
                append cmd [utf__process__output_format "type" $typeVal]
                set typeLower [string tolower $typeVal]
                switch -exact -- $typeLower {
                    sram_trace {
                        set use_type_sram_trace 1
                    }
                    port_read {
                        set use_type_port_read 1
                    }
                    port_write {
                        set use_type_port_write 1
                    }
                    static {
                        set use_type_static 1
                    }
                    default {
                    }
                }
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
            -bank {
                if {$use_bank} {
                    # already processed/duplicate command
                    append errMsg "-bank "
                    exit_usage 1
                } else {
                    set bank_val [lindex $args [incr i]]
                    set use_bank 1
                }
            }
            -rtlname {
                if {$use_rtlname} {
                    # already processed/duplicate command
                    append errMsg "-rtlname "
                    exit_usage 1
                } else {
                    set rtlname_val [lindex $args [incr i]]
                    set use_rtlname 1
                }
            }
            -label {
                append cmd [utf__process__string "label" use_label i args errMsg]
            }
            -init_value {
                append cmd " -init_value {" [utf__process__string "init_value" use_init_value i args errMsg ValueOnly] "}"
            }
            default {
                if {[string first "-bank=" $arg] == 0} {
                    if {$use_bank} {
                        # already processed/duplicate command
                        append errMsg "-bank "
                        exit_usage 1
                    } else {
                        set bank_val [string range $arg 6 end] 
                        # string lentgth of "-bank=" is 6
                        set use_bank 1
                        incr i
                        continue
                    }
                }
                if {[string first "-rtlname=" $arg] == 0} {
                    if {$use_rtlname} {
                        # already processed/duplicate command
                        append errMsg "-rtlname "
                        exit_usage 1
                    } else {
                        set rtlname_val [string range $arg 9 end] 
                        # string lentgth of "-rtlname=" is 9
                        set use_rtlname 1
                        incr i
                        continue
                    }
                }                   
                if {[string first "-" $arg] == 0} {
                    #puts "dash option"
                    # get nextVal
                    if {[string first "-instance" $arg] == 0} {
                        set write_force_rtlname 1
                    }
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
    # handle options which were used
    if {$use_bank} {
        if {$use_type_sram_trace} {
            append cmd [utf__process__output_format  "bank" $bank_val]
        }
    }
    if {$use_rtlname} { 
        append cmd " -rtlname {" $rtlname_val "}"
    }
    if {$write_force_rtlname} {
        append cmd " " $::FORCE_RTLNAME
    }
    if {$use_type_port_read || $use_type_port_write} {
        if {!$use_rtlname} {
            # Rtlname option should be specified for port_read|port_write 
            append errMsg "-type \[port_read|port_write\] and -rtlname "
            exit_usage 17
        } 
        if {!$use_label} {
            # append rtlname_val as default label for port_read|port_write
            append cmd " -label {" $rtlname_val "}"
        }
    }
    if {$use_init_value} {
        if {!$use_type_port_write} {
            # type port_write should be specified for option -init_value
            append errMsg "-init_value and -type \[port_write\] "
            exit_usage 17
        }
    }
    if { $use_type_static } {
        # static probe is obsolete 
        set write_probe_signals 0
    }

    if {$use_type_sram_trace || $use_type_port_read || $use_type_port_write} {
        # sram_trace|port_read|port_write type not consumed by zTopBuild in non QCOM flow 
        set write_probe_signals 0
    }

    if { $::VCS_ZEBU_PROBE_FORCE_NEWFW_DISABLE } {
        if {$write_probe_signals} {
            writeConfig "$cmd\n"
        } else {
            writeConfig "# $cmd\n"
        }
    }
}

## \ingroup ztopbuild
proc ztopbuild {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen ztopbuild
        error $errMsg
    }
    puts "ztopbuild_lib.tcl: Processing UTF command 'ztopbuild'"

    set cmd ""
    set use_advanced_command_file 0
    set use_advanced_command 0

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
            -advanced_file -
            -advanced_command_file  {
                writeConfig "[utf__get_file_cmd_with_timestamp {source} "advanced_command_file" use_advanced_command_file i args errMsg]"
            }
            -advanced_command {
                set cmd [utf__process__string "advanced_command" use_advanced_command i args errMsg ValueOnly]
                writeConfig "$cmd\n"
            }
            -advanced_command_netlist -
            -edit_netlist_file {
                # skip also argument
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

set UTF_SYMBOLS_DB(MEMORY_BACKDOOR_USED) 0
set UTF_SYMBOLS_DB(MEMORY_BACKDOOR_CMD_LIST) [list]

## \ingroup force
proc force {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen force
        error $errMsg
    }

    #puts "ztopbuild_lib.tcl: Processing UTF command 'force'"

    set cmd "force"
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
            -module {
                # module relative force assign cmds are not passed to zTopBuild
                return 0;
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
    writeConfig "$cmd\n"
}

## \ingroup __tl_wrapped_force_dyn
proc __tl_wrapped_force_dyn {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen force_dyn
        error $errMsg
    }

    #puts "ztopbuild_lib.tcl: Processing UTF command 'force_dyn'"
    set cmd "force_dyn"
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
                    append cmd " {" $arg "}"
                }
            }
        }
        incr i
    }
    writeConfig "$cmd\n"
}

## \ingroup set_power_estimation
proc set_power_estimation {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen set_power_estimation
        error $errMsg
    }

    set curDir [pwd]
    #puts "ztopbuild_lib.tcl: Processing UTF command 'set_power_estimation'"
    set cmd "set_power_estimation"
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
            -rtlname_file -
            -wire_file {
                set file_val [lindex $args [incr i]]
                set file_val [process_file_or_directory_name $curDir $file_val]
                #now we need to check if the file exist:
                verify_file_name file_val
                append cmd " $arg {$file_val}"                                
            }            
            default {
                append cmd " " $arg
            }
        }
        incr i
    }
    writeConfig "$cmd\n"
}

## \ingroup zinject
proc zinject {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen zinject
        error $errMsg
    }

    #puts "ztopbuild_lib.tcl: Processing UTF command 'zinject'"

    set cmd "zinject"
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
            -module {
                # module relative zinject cmds are not passed to zTopBuild
                return 0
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
    writeConfig "$cmd\n"
}

set UTF_SYMBOLS_DB(SVA_REPORT_ONLY_FAILURE_EXISTS) "no"

## \ingroup assertion_synthesis
proc assertion_synthesis {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen assertion_synthesis
        error $errMsg
    }
    puts "ZCUI_ztopbuild.ucf: Processing UTF command 'assertion_synthesis'"

    global UTF_SYMBOLS_DB
    set cmd ""
    set use_never_fatal 0
    set use_report_only_failure 0
    set use_report_all 0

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
            -never_fatal {
                #puts "assertion_synthesis: Processing option '-never_fatal'"
                if {$use_never_fatal} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd "set_sva_never_fatal true"
                    writeConfig "$cmd\n"
                    set use_never_fatal 1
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
                    set cmd "set_sva_report_only_failure true"
                    writeConfig "$cmd\n"
                    set use_report_only_failure 1
                }
            }
            -report_all {
                #puts "assertion_synthesis: Processing option '-report_all'"
                if {$use_report_only_failure} {
                    # conflict with other command
                    append errMsg "-report_all and -report_only_failure "
                    exit_usage 6
                } else {
                    # -report_all is obsolete option now.
                    # So even if we provide -report_all in assertinon_synthesis UTF command,
                    # we set sva_report_only_failure as true
                    set cmd "set_sva_report_only_failure true"
                    writeConfig "$cmd\n"
                    set use_report_all 1
                }
            }
            -fire_all_triggers -
            -auto_disable {
                #skip option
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
            -enable -
            -ignore -
            -verbose -
            -dump_state_count -
            -enable_ctrl_tasks -
            -unique_if_case -
            -cover_max_states -
            -max_thread_active {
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

    if {$use_report_only_failure || $use_report_all} {
        set UTF_SYMBOLS_DB(SVA_REPORT_ONLY_FAILURE_EXISTS) "yes"
    }
}

## \ingroup create_new_target
proc create_new_target {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen create_new_target
        error $errMsg
    }

    set name_str ""
    set use_open_block 0
    set use_close_block 0

    utf__create_new_target_parse_args name_str use_open_block use_close_block args errMsg

    utf__create_new_target_check_options $name_str $use_open_block $use_close_block errMsg args

    if {$use_open_block} {
        set config_file [utf__create_new_target_get_config_file_name "zTopBuild" $name_str]
        writeConfigChangeConfigFile -file $config_file -target $name_str
        utf__set_ztopbuild_cmds_per_context $name_str
    }

    if {$use_close_block} {
        writeConfigRestore
        #Save target context commands and restore original commands list
        utf__restore_no_target_ztopbuild_cmds $name_str
    }
}

#Default value for defmapping object source
set UTF_SYMBOLS_DB(DEFMAP_OBJ_SOURCE) "rtl"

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

    global UTF_SYMBOLS_DB
    set use_path 0
    set use_use_fpga 0
    set use_object_not_found 0

    set use_path_no_switch 0
    set use_use_fpga_no_switch 0
    set use_rtlname 0
    set use_object_source 0

    set cmd "defmapping"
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
                set UTF_SYMBOLS_DB(DEFMAP_OBJ_SOURCE) [utf__process__enum "object_source" {rtl edif} use_object_source i args errMsg ValueOnly]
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

    # zTopBuild Command format: defmapping [path] [fpga_name] [-rtlname]
    if {$is_new_format || $is_old_format} { 
        # which means path & fpga defined
        append cmd " {$val_path} "
        append cmd " " $val_fpga 
        if { $UTF_SYMBOLS_DB(DEFMAP_OBJ_SOURCE) == "rtl" } {
            append cmd " -rtlname"
        }
        writeConfig "$cmd\n"
    }
}

##\ingroup synthesis
proc synthesis {args} {
}

## \ingroup dpi_synthesis
proc dpi_synthesis {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen dpi_synthesis
        error $errMsg
    }

    set use_path 0
    set use_use_fpga 0
    set use_enable 0
    set use_frequency 0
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
            -enable -
            -optimize_width -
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
            -advanced_dpi -
            -enable_wls -
            -offline -
            -timestamp {
                incr i
            }
            -frequency {
                set frequency_val [utf__process__pos_int "frequency" use_frequency i args errMsg ValueOnly]
                set cmd "set_fast_waveform_capture -dpi_frequency $frequency_val"
                writeConfig "$cmd\n"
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

set UTF_SYMBOLS_DB(CLOCK_CONFIG_SHARE_BUS) 0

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

    global UTF_SYMBOLS_DB

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }
    set set_config_cmd "set_config"
    set use_number_of_bufgs 0
    set use_share_clock_bus 0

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
            -clock_name -
            -frequency -
            -synthesis -
            -fk_synchronizer -
            -clock_number -
            -accuracy {
                incr i
                #skip it
            }
            -number_of_bufgs {
                set num_val [utf__process__pos_int "number_of_bufgs" use_number_of_bufgs i args errMsg ValueOnly]
                append set_config_cmd [utf__process__output_format "bufg" $num_val]
            }
            -share_clock_bus {
                set scb_val [utf__process__bool "share_clock_bus" use_share_clock_bus i args errMsg ValueOnly]
                if {$scb_val == "t"} {
                    set UTF_SYMBOLS_DB(CLOCK_CONFIG_SHARE_BUS) 1
                } else {
                    set UTF_SYMBOLS_DB(CLOCK_CONFIG_SHARE_BUS) 0
                }
            }
            default {
                append errMsg "$arg"
                exit_usage 16
            }
        }
        incr i
    }
    if {$use_number_of_bufgs} {
        writeConfig "$set_config_cmd\n"
    }
}

## \ingroup optimization
proc optimization {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen optimization
        error $errMsg
    }

    set use_area_effort 0
    set area_effort_val "low"

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -area_effort {
                set area_effort_val [utf__process__enum "area_effort" {low medium high default} use_area_effort i args errMsg ValueOnly]
            }
            -remove_unconnected_blackboxes -
            -dsp_mult_threshold -
            -dsp_limit -
            -lut_costs -
            -enhanced_loop_xform -
            -module -
            -instance -
            -share_level -
            -enc_mux_threshold -
            -expand_dsp_mult_threshold -
            -drop_dead_logic -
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
            -maxopt -
            -max_opt -
            -aggressive -
            -keep_registers -
            -normal -
            -noopt -
            -no_opt -
            -no -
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
    if {$use_area_effort} {
        set cmd "set_optimization_area_effort "
        append cmd [string toupper $area_effort_val]
        writeConfig "$cmd\n"
    }
}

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
    global ZTOPBUILD_CMDS
    set use_safe_mode 0
    set use_safe_mode_params 0
    set use_zemi3_fm_opt 0
    set use_zemi3_fm_opt_val 0
    set use_zemi3_fm_mcp_opt 0
    set use_zemi3_fm_mcp_opt_val 0
    set use_zemi3_fm_hydra 0
    set use_zemi3_fm_hydra_val 0
    set use_clock_cone_mcp 0
    set use_clock_cone_mcp_val 0
    set use_fetch_mode 0
    set use_fetch_mode_val 1
    set use_clock_opt 0
    set use_clock_opt_val 0
  
    set use_memory 0
    set use_skew_time 0
    set use_clock_latch 0
    set use_set_reset 0

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        set arg_name [string range $arg 1 end]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -zemi3_fm_opt {
                set use_zemi3_fm_opt_val [utf__process__bool $arg_name use_$arg_name i args errMsg ValueOnly]
            }
            -zemi3_fm_mcp_opt {
                set use_zemi3_fm_mcp_opt_val [utf__process__bool $arg_name use_$arg_name i args errMsg ValueOnly]
            } 
            -zemi3_fm_hydra {
                set use_zemi3_fm_hydra_val [utf__process__bool $arg_name use_$arg_name i args errMsg ValueOnly]
            } 
            -clock_cone_mcp {
                set use_clock_cone_mcp_val [utf__process__bool $arg_name use_$arg_name i args errMsg ValueOnly]
                if {$use_clock_cone_mcp_val  == "t"} {
                    # we do not enable FM here, although the solution depends on FM
                    set cmd "clock_handling filter_glitches_synchronous -sdc_mcp_mode=yes -fm_ref_clk_mcp=yes -fm_feedback_mcp=full -fm_cd_mcp=full"
                    writeConfig "$cmd\n"
                } else {
                    set cmd "clock_handling filter_glitches_synchronous -fm_ref_clk_mcp=no"
                    writeConfig "$cmd\n"
                }
            } 
            -fetch_mode {
                set use_fetch_mode_val [utf__process__bool $arg_name use_$arg_name i args errMsg ValueOnly]
                if {$use_fetch_mode_val  == "t"} {
                    set cmd "clock_handling filter_glitches_synchronous -FGS_fetch_mode=yes"
                    writeConfig "$cmd\n"
                } else {
                    set cmd "clock_handling filter_glitches_synchronous -FGS_fetch_mode=no"
                    writeConfig "$cmd\n"
                }
            }
            -safe_mode {
                set safe_mode_val [utf__process__bool $arg_name use_$arg_name i args errMsg ValueOnly]
                if {$safe_mode_val  == "t"} {
                    performance -safe_mode_params {memory=true, skew_time=true, set_reset=true}
                } else {
                    performance -safe_mode_params {memory=false, skew_time=false, set_reset=false}
                }
            }
            -safe_mode_params {
                utf__process__param $arg_name use_$arg_name i args param errMsg {memory skew_time clock_latch set_reset}
                set param_names [array names param]
                foreach param_name $param_names {
                    set new_args [list]
                    lappend new_args $param($param_name)
                    set new_argc -1
                    switch -exact -- $param_name {
                        memory {
                            utf__set_ztopbuild_command_value SAFE_MODE_PARAMS_MEMORY [utf__process__bool $param_name use_$param_name new_argc new_args errMsg ValueOnly]
                        }
                        skew_time {
                            utf__set_ztopbuild_command_value SAFE_MODE_PARAMS_SKEW_TIME [utf__process__bool $param_name use_$param_name new_argc new_args errMsg ValueOnly]
                        }
                        clock_latch {
                            utf__set_ztopbuild_command_value SAFE_MODE_PARAMS_CLOCK_LATCH [utf__process__bool $param_name use_$param_name new_argc new_args errMsg ValueOnly]
                        }
                        set_reset {
                            utf__set_ztopbuild_command_value SAFE_MODE_PARAMS_SET_RESET [utf__process__bool $param_name use_$param_name new_argc new_args errMsg ValueOnly]
                        }
                    }
                }
            }
            -dynamic_emu_stop_counter -
            -dynamic_emulation {
                #skip also argument
                incr i
            }
            -clock_opt {
                set use_clock_opt_val [utf__process__bool $arg_name use_$arg_name i args errMsg ValueOnly]
            } 
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
    if { $use_fetch_mode_val  == "f" && ($use_zemi3_fm_opt  == "t" || $use_zemi3_fm_mcp_opt == "t" || $use_zemi3_fm_hydra == "t")} {
        append errMsg "-zemi3_fm_mcp_opt, -zemi3_fm_mcp_opt and/or -zemi3_fm_hydra require fetch mode enabled. "
        exit_usage 16
    }
    if {$use_zemi3_fm_opt  == "f" && $use_zemi3_fm_mcp_opt == "t"} {
        append errMsg "-zemi3_fm_mcp_opt requires -zemi3_fm_opt to be specified. "
        exit_usage 16
    }
    if {$use_zemi3_fm_opt  == "f" && $use_zemi3_fm_hydra == "t"} {
        append errMsg "-zemi3_fm_hydra requires -zemi3_fm_opt to be specified. "
        exit_usage 16
    }
    if {$use_fetch_mode_val  == "f" && $use_clock_cone_mcp_val == "t"} {
        append errMsg "-clock_cone_mcp require fetch mode enabled. "
        exit_usage 16
    }
    if {$use_fetch_mode_val  == "f" && $use_clock_opt_val == "t"} {
        append errMsg "-clock_opt require fetch mode enabled. "
        exit_usage 16
    }
}




