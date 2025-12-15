## \file
#zCui translation script file.

source "$UTF_PATH/common.tcl"

# ORIG_ZCUI_CMDS will store temporarily the default command list when we are
# inside new target context. Inside target context ZCUI_CMDS will be appended.
# Upon closing the target context ZCUI_CMDS will be stored in ZCUI_CMDS_PER_CONTEXT
# associative array and default target commands will be restored back to ZCUI_CMDS
# from ORIG_ZCUI_CMDS.
set ORIG_ZCUI_CMDS [list]
array set ZCUI_CMDS_PER_CONTEXT {}

set ZCUI_CMDS [list]
array set INPUT_CMDS {}
# core_partitioning_goal: 0 = DOP, 1 = POP
set core_partitioning_goal 0
#global variables for multiple environment -generate_wrapper calls
set use_c_wrapper 0
set use_cpp_wrapper 0
set use_systemc_wrapper 0
set use_vhdl_wrapper 0
set use_verilog_wrapper 0
set zcui_offline_debug_on 0
set zcui_offline_debug_new_zprd_on 0

## \internal
# set_zcui_cmds_per_context
# Store default target commands in ORIG_ZCUI_CMDS and get new target commands from
# ZCUI_CMDS_PER_CONTEXT map if exists. Otherwise create and init the new list in ZCUI_CMDS.
# \endinternal
proc utf__set_zcui_cmds_per_context { context } {
    global UTF_SYMBOLS_DB
    global ZCUI_CMDS
    global ORIG_ZCUI_CMDS
    global ZCUI_CMDS_PER_CONTEXT
    if {$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK)} {
        #Save original commands list.
        set ORIG_ZCUI_CMDS $ZCUI_CMDS
        if {[info exists ZCUI_CMDS_PER_CONTEXT($context)]} {
            set ZCUI_CMDS $ZCUI_CMDS_PER_CONTEXT($context)
        } else {
            set ZCUI_CMDS [list]
            GenDefBECmdList

            set config_file [utf__create_new_target_get_config_file_name "zTopBuild" $context true]
            lappend ZCUI_CMDS "ZCUI_set ZTopBuildCommandFilename {$config_file}"

            set config_file [utf__create_new_target_get_config_file_name "zTopBuild_netlist" $context true]
            lappend ZCUI_CMDS "ZCUI_set ZTopBuildNetlistFinalizationFileName {$config_file}"

            set config_file [utf__create_new_target_get_config_file_name "zPar" $context true]
            lappend ZCUI_CMDS "ZCUI_set ZParCommandFilename {$config_file}"

            set config_file [utf__create_new_target_get_config_file_name "zTime" $context true]
            lappend ZCUI_CMDS "ZCUI_set ZTimeInputCommandFilename {$config_file}"

            set config_file [utf__create_new_target_get_config_file_name "pBuild" $context true]
            lappend ZCUI_CMDS "ZCUI_set PBuildCommandFileName {$config_file}"

            set config_file [utf__create_new_target_get_config_file_name "optionsdb" $context true]
            lappend ZCUI_CMDS "ZCUI_set OptionsDbConfigFileName {$config_file}"

            set auto_core_gen_advanced_file_for_target_context "APPEND_SYSTEM_AUTO_CORE_GENERATION_ADVANCED_FILE_TARGET_$context"
            set UTF_SYMBOLS_DB(auto_core_gen_advanced_file_for_target_context) 0
        }
    }
}

## \internal
# restore_no_target_zcui_cmds
# Save target zcui_commands in ZCUI_CMDS_PER_CONTEXT map and restore default target
# commands from ORIG_ZCUI_CMDS to ZCUI_CMDS.
# \endinternal
proc utf__restore_no_target_zcui_cmds { context } {
    global UTF_SYMBOLS_DB
    global ZCUI_CMDS
    global ORIG_ZCUI_CMDS
    global ZCUI_CMDS_PER_CONTEXT
    if {!$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK)} {
        set ZCUI_CMDS_PER_CONTEXT($context) $ZCUI_CMDS
        #restore default target original commands list.
        set ZCUI_CMDS $ORIG_ZCUI_CMDS
    }
}

## \internal
# This proc replaces zCui command value to a new one, or adds a new command.
# \endinternal
proc utf__set_command_value {zcui_cmd new_value} {
    global ZCUI_CMDS
    utf__replace_or_create_element_from_list_by_prefix ZCUI_CMDS "${zcui_cmd} " $new_value
}

## \internal
# This proc adds a zCui command if it does not already exists
# \endinternal
proc utf__add_unique_command {zcui_cmd} {
    global ZCUI_CMDS
    set idx [lsearch $ZCUI_CMDS $zcui_cmd]
    if {$idx == -1} {
        lappend ZCUI_CMDS $zcui_cmd
    }
}

## \internal
# Set ZPF defaults for BE
# \endinternal
proc GenDefBECmdList {args} {
    global ZCUI_CMDS
    lappend ZCUI_CMDS "ZCUI_set AutoCoreDefinition f"
    lappend ZCUI_CMDS "ZCUI_set TopReuseExistingMapping f"
    lappend ZCUI_CMDS "ZCUI_set CorePartitioningMode Dop"
    lappend ZCUI_CMDS "ZCUI_set DopCoreAdaptativeFR t"
    lappend ZCUI_CMDS "ZCUI_set CoreReuseExistingMapping f"
    lappend ZCUI_CMDS "ZCUI_set GlobalSkewOffset t"
    lappend ZCUI_CMDS "ZCUI_set FilterGlitches On"
    lappend ZCUI_CMDS "ZCUI_set ClockCounterFlag t"
    lappend ZCUI_CMDS "ZCUI_set ZparIncrementalMode f"
    lappend ZCUI_CMDS "ZCUI_set ZparRoutingEffortMode Medium"
    lappend ZCUI_CMDS "ZCUI_set UseFpgaLocalDiskCompilation f"
    lappend ZCUI_CMDS "ZCUI_set UseFpgaMultiLaunch f"
    lappend ZCUI_CMDS "ZCUI_set UseParffMultiStage f"
    lappend ZCUI_CMDS "ZCUI_set ISEFirstPARPolicy Original"
    lappend ZCUI_CMDS "ZCUI_set ISEFilePolicy Compress"
    lappend ZCUI_CMDS "ZCUI_set ISEDebugPolicy Disabled"
    lappend ZCUI_CMDS "ZCUI_set GlobalBramRWFlag f"
    lappend ZCUI_CMDS "ZCUI_set TopDebugFlag t"
}

## \internal
# Set ZPF defaults
# \endinternal
proc GenDefCmdList {args} {
    global ZCUI_CMDS
    lappend ZCUI_CMDS "ZCUI {UNIFIED_COMPILE} {1.0}"
    GenDefBECmdList
    lappend ZCUI_CMDS "ZCUI_set DiskAccesOptimizerMethod {1}"
    lappend ZCUI_CMDS "ZCUI_set MaximumNumberOfExistPRetry {30}"
    lappend ZCUI_CMDS "ZCUI_set ExistPRetryDelay {1000}"
    #lappend ZCUI_CMDS "ZCUI_set MemoryDebugFlag t"
    lappend ZCUI_CMDS "ZCUI_set MemoryIOAccessibilityFlag t"
    lappend ZCUI_CMDS "ZCUI_set UseOfflineDebugFlag f"
    lappend ZCUI_CMDS "ZCUI_set UseCSAFlag f"
    lappend ZCUI_CMDS "ZCUI_set UseZebuIpRoot f"
    lappend ZCUI_CMDS "ZCUI_set AutoCoreTimingOptimizationMode {No}"
    lappend ZCUI_CMDS "ZCUI_set ZTopBuildCommandFilename {[utf__create_config_file_full_path zTopBuild_config.tcl true]}"
    lappend ZCUI_CMDS "ZCUI_set ZTopBuildNetlistFinalizationFileName {[utf__create_config_file_full_path zTopBuild_netlist_config.tcl true]}"
    lappend ZCUI_CMDS "ZCUI_set ZParCommandFilename {[utf__create_config_file_full_path zPar_config.tcl true]}"
    lappend ZCUI_CMDS "ZCUI_set ZTimeInputCommandFilename {[utf__create_config_file_full_path zTime_config.tcl true]}"
    lappend ZCUI_CMDS "ZCUI_set PBuildCommandFileName {[utf__create_config_file_full_path pBuild_config.tcl true]}"
    lappend ZCUI_CMDS "ZCUI_set OptionsDbConfigFileName {[utf__create_config_file_full_path optionsdb_config.tcl true]}"
    # should only add zTopClustering in specific use models
    #lappend ZCUI_CMDS "ZCUI_set AutoCoreDefinitionFile {[utf__create_config_file_full_path zTopClustering_config.tcl true]}"
    lappend ZCUI_CMDS "ZCUI_set SkewOffsetSynchronous t"
    lappend ZCUI_CMDS "ZCUI_set SkewOffsetDelay 1"
    lappend ZCUI_CMDS "ZCUI_set FilterGlitchDetectClockDelay f"
    lappend ZCUI_CMDS "ZCUI_set DirectRouteClock f"
    lappend ZCUI_CMDS "ZCUI_set MemoryRamlutToBramThreshold {11}"
    lappend ZCUI_CMDS "ZCUI_set MemoryMaximumNumberOfRamlutBlocks {32000}"
    lappend ZCUI_CMDS "ZCUI_set MemoryMaximumNumberOfBramBlocks {300}"
    lappend ZCUI_CMDS "ZCUI_set ClockCounterFlag f"
    lappend ZCUI_CMDS "ZCUI_set MemoryUserFile {[utf__create_config_file_full_path zMem_config.tcl true]}"
    lappend ZCUI_CMDS "ZCUI_set ProfiledCompilation t"
    lappend ZCUI_CMDS "ZCUI_set ZMemLatencyFlag f"
}

GenDefCmdList

set UTF__QUEUES_INFO(DEFAULT_QUEUE,submit) ""

## \internal
# Set Queue info
# \endinternal
proc utf__zCuiSetQueueInfo {queueName submitCmd deleteCmd nJobs} {
    global UTF__QUEUES_INFO
    set UTF__QUEUES_INFO($queueName,submit) $submitCmd
    set UTF__QUEUES_INFO($queueName,delete) $deleteCmd
    set UTF__QUEUES_INFO($queueName,njobs) $nJobs
}

##\internal
# Checks whether a string presents in one of commands
# inside global commands list
#Returns the index in the global commands list if found,
#otherwise returns -1
# \endinternal
proc checkCmdStr {args} {
    global ZCUI_CMDS
    set cmdPrefix [lindex $args 0]
    set n [llength $ZCUI_CMDS]
    for {set i 0} {$i < $n} {incr i} {
        set cmd [lindex $ZCUI_CMDS $i]
        set indx [string first $cmdPrefix $cmd]
        if {$indx == 0} {
            return $i
        }
    }
    return -1
}


##\internal
# Checks whether a command presents inside global commands list
#Returns the index in the global commands list if found,
#otherwise returns -1
# \endinternal
proc checkExactCmdStr {args} {
    global ZCUI_CMDS
    set cmdStr [lindex $args 0]
    set n [llength $ZCUI_CMDS]
    for {set i 0} {$i < $n} {incr i} {
        set cmd [lindex $ZCUI_CMDS $i]
        if {$cmdStr == $cmd} {
            return $i
        }
    }
    return -1
}

## \ingroup xtors
proc xtors {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen xtors
        error $errMsg
    }
    global ZCUI_CMDS
    global INPUT_CMDS
    #puts "ZCUI_lib.tcl: Processing UTF command 'xtors'"

    set cmd ""
    set INPUT_CMDS(xtors) 1
    set use_use_zebu_ip_root 0
    set use_mapping_script 0

    set argc [llength $args]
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
            -add_zcei_xtors -
            -add_zemi3_xtors -
            -add_zemi4_xtors {
                append errMsg " $arg option is obsolete please use -add and -type options instead"
                exit_usage 0
            }
            -use_zebu_ip_root  {
                puts "xtors: Processing option '-use_zebu_ip_root'"
                if {$use_use_zebu_ip_root} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set UseZebuIpRoot"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set validBool [checkBool [lindex $args [incr i]]]
                    if {$validBool == 1} {
                        set cmdVal "t"
                    } elseif {$validBool == 0} {
                        set cmdVal "f"
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "use_zebu_ip_root: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "use_zebu_ip_root: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_use_zebu_ip_root 1
                }
            }
            -add_xtor_path  {
                #puts "xtors: Processing option '-add_xtor_path'"
                set cmd ""
                set cmdPrefix "ZCUI_add -driver_path"
                set cmdVal [lindex $args [incr i]]
                set cmd "$cmdPrefix {$cmdVal}"
                puts "add_xtor_path: Appending..."
                lappend ZCUI_CMDS $cmd
            }
            -mapping_script  {
                set cmdPrefix "ZCUI_set XtorMappingFileName"
                set cmdVal [utf__process__file "mapping_script" use_mapping_script i args errMsg ValueOnly]
                set cmd "$cmdPrefix {$cmdVal}"
                #puts "mapping_script: Appending..."
                lappend ZCUI_CMDS $cmd
            }
            -edge_enable -
            -add -
            -type {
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
}

## \internal
##This procedure simply quote the str to the output configuration file
# \endinternal
proc zCui_quote {str} {
    writeConfig "$str";
    writeConfig "\n";
}



##parff options. Obsoleted - please use fpga options instead.
proc parff {args} {
    proc exit_usage {rc {errMsg ""}} {
        append errMsg "\n" [parseRC $rc] "\n"
        append errMsg "Usage:\n"
        append errMsg "  parff           \\\n"
        append errMsg "                  \[-advanced_command_file #filename\] \\\n"
        append errMsg "                  \[-file_policy regular | compress | suppress\] \n"
        error $errMsg
    }
    global ZCUI_CMDS
    global INPUT_CMDS
    #puts "ZCUI_lib.tcl: Processing UTF command 'parff'"

    set cmd ""
    set INPUT_CMDS(parff) 1
    set use_advanced_command_file 0
    set use_file_policy 0

    set cmd ""
    set cmdPrefix "ZCUI_set UseFpgaMultiLaunch"
    set foundIdx [checkCmdStr $cmdPrefix]
    set cmdVal "t"
    set cmd "$cmdPrefix $cmdVal"
    if {$foundIdx != -1} {
        #puts "parff: Found default/existing ZCUI command. Replacing..."
        lset ZCUI_CMDS $foundIdx $cmd
    } else {
        #puts "parff: Not found default/existing ZCUI command. Appending..."
        lappend ZCUI_CMDS $cmd
    }

    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -advanced_file -
            -advanced_command_file {
                #puts "parff: Processing option '-advanced_command_file'"
                if {$use_advanced_command_file} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set fileName [lindex $args [incr i]]
                    set use_advanced_command_file 1
                    set cmd "ZCUI_set FpgaMultiLaunchFilename "
                    verify_file_name fileName
                    append cmd "{$fileName}"
                    #puts "advanced_command_file: Appending..."
                    lappend ZCUI_CMDS $cmd
                }
            }
            -file_policy  {
                #puts "parff: Processing option '-file_policy'"
                if {$use_file_policy} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set ISEFilePolicy"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set nextVal [lindex $args [expr $i + 1]]
                    if {[string tolower $nextVal] == "regular"} {
                        incr i
                        set cmdVal "Regular"
                    } elseif {[string tolower $nextVal] == "compress"} {
                        incr i
                        set cmdVal "Compress"
                    } elseif {[string tolower $nextVal] == "suppress"} {
                        incr i
                        set cmdVal "Suppress"
                    } else {
                        exit_usage 2
                    }
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "file_policy: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "file_policy: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_file_policy 1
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

## \ingroup clocks
proc clocks {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen clocks
        error $errMsg
    }
    global ZCUI_CMDS
    global INPUT_CMDS
    puts "ZCUI_lib.tcl: Processing UTF command 'clocks'"

    set cmd ""
    set INPUT_CMDS(clocks) 1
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
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -skew_offset {
                #puts "clocks: Processing option '-skew_offset'"
                if {$use_skew_offset} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set GlobalSkewOffset"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set nextVal [lindex $args [expr $i + 1]]
                    if {[string tolower $nextVal] == "none"} {
                        incr i
                        set cmdVal "f"
                    } elseif {[string tolower $nextVal] == "all"} {
                        incr i
                        set cmdVal "t"
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "skew_offset: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "skew_offset: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_skew_offset 1
                }
            }
            -skew_offset_sync -
            -skew_offset_synchronous {
                #puts "clocks: Processing option '-skew_offset_synchronous'"
                if {$use_skew_offset_synchronous} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set SkewOffsetSynchronous"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set validBool [checkBool [lindex $args [incr i]]]
                    if {$validBool == 1} {
                        set cmdVal "t"
                    } elseif {$validBool == 0} {
                        set cmdVal "f"
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "skew_offset_synchronous: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "skew_offset_synchronous: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_skew_offset_synchronous 1
                }
            }
            -skew_offset_delay_in_ns -
            -skew_offset_delay {
                #puts "clocks: Processing option '-skew_offset_delay'"
                if {$use_skew_offset_delay} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set SkewOffsetDelay"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set nextVal [lindex $args [incr i]]
                    if {[string is integer $nextVal]
                        && $nextVal > 0
                    } then {
                        # zCui treats the number in ZPF as offset*24+1
                        set cmdVal [expr {int([expr {ceil([expr [expr $nextVal - 1] / 24.0])}])}]
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "skew_offset_delay: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "skew_offset_delay: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_skew_offset_delay 1
                }
            }
            -localize_clock_tree {
                #puts "clocks: Processing option '-localize_clock_tree'"
                if {$use_localize_clock_tree} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set ClockPathLocalization"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set nextVal [lindex $args [expr $i +1]]
                    if {[string tolower $nextVal] == "none"} {
                        incr i
                        set cmdVal "None"
                    } elseif {[string tolower $nextVal] == "fpga"} {
                        incr i
                        set cmdVal "FPGALevel"
                    } elseif {[string tolower $nextVal] == "zcore"} {
                        incr i
                        set cmdVal "ZCoreLevel"
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "localize_clock_tree: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "localize_clock_tree: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_localize_clock_tree 1
                }
            }
            -glitches {
                #puts "clocks: Processing option '-glitches'"
                if {$use_glitches} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set FilterGlitches"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set nextVal [lindex $args [expr $i +1]]
                    if {[string tolower $nextVal] == "nofilter"} {
                        incr i
                        set cmdVal "Off"
                    } elseif {[string tolower $nextVal] == "filter"} {
                        incr i
                        set cmdVal "On"
                    } elseif {[string tolower $nextVal] == "delay_enables"} {
                        incr i
                        set cmdVal "FastClockAuto"
                    } else {
                        # invalid argument
                        exit_usage 2
                    }
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "glitches: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "glitches: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_glitches 1
                }
            }
            -detect_clock_delay {
                #puts "clocks: Processing option '-detect_clock_delay'"
                if {$use_detect_clock_delay} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set FilterGlitchDetectClockDelay"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set cmdVal "t"
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "detect_clock_delay: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "detect_clock_delay: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_detect_clock_delay 1
                }
            }
            -inter_fpga_clock_direct_routing -
            -direct_routing {
                #puts "clocks: Processing option '-direct_routing'"
                if {$use_direct_routing} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set cmd ""
                    set cmdPrefix "ZCUI_set DirectRouteClock"
                    set foundIdx [checkCmdStr $cmdPrefix]
                    set cmdVal "t"
                    set cmd "$cmdPrefix $cmdVal"
                    if {$foundIdx != -1} {
                        #puts "direct_routing: Found default/existing ZCUI command. Replacing..."
                        lset ZCUI_CMDS $foundIdx $cmd
                    } else {
                        #puts "direct_routing: Not found default/existing ZCUI command. Appending..."
                        lappend ZCUI_CMDS $cmd
                    }
                    set use_direct_routing 1
                }
            }
            -add_internal_clk -
            -internal_clk {
                puts "debug: Processing option '-internal_clk'"
                incr use_internal_clk
                set cmd "ZCUI_add -clock "
                append cmd "{[lindex $args [incr i]]} {CP}"
                #puts "internal_clk: Appending..."
                lappend ZCUI_CMDS $cmd
            }
            -add_internal_data -
            -internal_data {
                puts "debug: Processing option '-internal_data'"
                incr use_internal_data
                set cmd "ZCUI_add -clock "
                append cmd "{[lindex $args [incr i]]} {DP}"
                #puts "internal_data: Appending..."
                lappend ZCUI_CMDS $cmd
            }
            -clear_internal_clk_data {
                set clear_val [utf__process__bool "clear_internal_clk_data" use_clear_internal_clk_data i args errMsg ValueOnly]
                if {$clear_val == "t"} {
                    utf__remove_all_elems_from_list_by_prefix ZCUI_CMDS "ZCUI_add -clock "
                } else {
                    append errMsg "\"$arg false\" value is unexpected here"
                    exit_usage 2
                }
            }
            -advanced_file -
            -advanced_command_file {
                puts "debug: Processing option '-advanced_command_file'"
                if {$use_advanced_command_file} {
                    # already processed/duplicate command
                    exit_usage 1
                } else {
                    set fileName [lindex $args [incr i]]
                    set use_advanced_command_file 1
                    set cmd "ZCUI_set ClockCommandUserFile "
                    verify_file_name fileName
                    append cmd "{$fileName}"
                    #puts "advanced_command_file: Appending..."
                    lappend ZCUI_CMDS $cmd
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

set UTF_SYMBOLS_DB(GENERATE_DB_FOR_FMCHECK) 0
# \ingroup synthesis
proc synthesis {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen synthesis
        error $errMsg
    }
    global ZCUI_CMDS
    global UTF_SYMBOLS_DB
    puts "ZCUI_lib.tcl: Processing UTF command 'synthesis'"

    set cmd ""
    set use_use_vfs 0
    set use_dwbb_fpga_use_library 0
    set use_dwbb_fpga 0
    set use_fm_db 0
    set use_fm_db_only 0
    set use_fm_db_modules 0
    set use_fm_db_module_file 0
    set use_user_override_fpga_prims 0
    set use_rdb_enable 0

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
                set use_vfs_val [utf__process__bool "use_vfs" use_use_vfs i args errMsg ValueOnly]
                utf__replace_or_create_element_from_list_by_prefix ZCUI_CMDS "ZCUI_set EnableVFS" $use_vfs_val
            }
            -dwbb_fpga_use_library {
                set cmdPrefix "ZCUI_set DwbbFpgaUseLibrary"
		set foundIdx [checkCmdStr $cmdPrefix]
		set cmdVal [utf__process__directory "dwbb_fpga_use_library" use_dwbb_fpga_use_library i args errMsg ValueOnly]
                set cmd "$cmdPrefix {$cmdVal}"
                if {$foundIdx != -1} {
                    lset ZCUI_CMDS $foundIdx $cmd
                } else {
                    lappend ZCUI_CMDS $cmd
                }
            }
            -dwbb_fpga {
                set use_dwbb_fpga_val [utf__process__bool "use_dwbb_fpga" use_dwbb_fpga i args errMsg ValueOnly]
                ;# We use  DwbbFpgaX due to "...by_prefix" would otherwise replace DwbbFpgaUseLibrary
                utf__replace_or_create_element_from_list_by_prefix ZCUI_CMDS "ZCUI_set DwbbFpgaX" $use_dwbb_fpga_val
            }
            -rdb_enable {
                set value [utf__process__enum "rdb_enable" {0 1 2 3} use_rdb_enable i args errMsg ValueOnly]
                set cmd ""
                set cmdPrefix "ZCUI_set CheckHDLDBType"
                set foundIdx [checkCmdStr $cmdPrefix]
                switch -exact -- $value {
                    0 {
                        set cmdVal "RTLDB"
                    }
                    1 {
                        set cmdVal "RHINODB"
                    }
                    2 {
                        set cmdVal "RHINODB"
                    }
                    3 {
                        set cmdVal "RTLDB"
                    }
                }
                set cmd "$cmdPrefix {$cmdVal}"
                if {$foundIdx != -1} {
                    lset ZCUI_CMDS $foundIdx $cmd
                } else {
                    lappend ZCUI_CMDS $cmd
                }
            }
            -advanced_command_file -
            -advanced_command_file_dut_only -
            -ignore_unique_case -
            -wls_option -
            -wls_option_file -
            -simon_option_file -
            -check_utf_vs_advanced_command_file -
            -debug_fmcheck_dump -
            -blackbox -
            -full_blackbox -
            -dont_make_bbox -
            -enhanced_sv_interface_support -
            -bottomup_hierpath_dir -
            -enhanced_var_select_xmr -
            -enable_xmr_threads -
            -handle_complex_vh_xmr -
            -disable_bidir_native_xmr -
            -advanced_command -
            -max_loop_iterations -
            -set_stack_ctrl_val -
            -allow_implementasflops_on_utf_target -
            -allow_unresolved_xmr -
            -allow_upward_xmr_inside_interface -
            -resolve_force_xmr_be -
            -dont_bbox_for_xmr_on_output -
            -enable_xmr_check -
            -disable_rtlname_check -
            -real_number_modeling -
            -consistency_check -
            -dwbb_fpga_check_usage -
            -synthesize_shortreal_with_32bits -
            -fp_perf_mode -
            -fp_perf_mode_diag -
            -blackbox_path {
                #also skip argument
                incr i
            }

            -generate_db_for_fmcheck {
                set fm_db_val [utf__process__bool "generate_db_for_fmcheck" use_fm_db i args errMsg ValueOnly]
                if {$fm_db_val == "t"} {
                    set UTF_SYMBOLS_DB(GENERATE_DB_FOR_FMCHECK) 1
                }
            }
            -generate_db_for_fmcheck_modules {
                set fm_db_modules_val [utf__process__list "generate_db_for_fmcheck_modules" use_fm_db_modules i args errMsg]
                set UTF_SYMBOLS_DB(GENERATE_DB_FOR_FMCHECK) 1
            }
            -generate_db_for_fmcheck_module_file {
                set fm_db_module_file_val [utf__process__string "generate_db_for_fmcheck_module_file" use_fm_db_module_file i args errMsg]
                set UTF_SYMBOLS_DB(GENERATE_DB_FOR_FMCHECK) 1
            }

            -user_override_fpga_prims {                   
                set user_override_fpga_prims_val [utf__process__bool "user_override_fpga_prims" use_user_override_fpga_prims i args errMsg ValueOnly]
                if {$user_override_fpga_prims_val == "t"} {
                    utf__replace_or_create_element_from_list_by_prefix ZCUI_CMDS "ZCUI_add -taskEnvVar global ZEBU_USER_OVERRIDE_FPGA_PRIMS" "true"
                } else {
                    utf__replace_or_create_element_from_list_by_prefix ZCUI_CMDS "ZCUI_add -taskEnvVar global ZEBU_USER_OVERRIDE_FPGA_PRIMS" "false"
                }       
                utf__replace_or_create_element_from_list_by_prefix ZCUI_CMDS "ZCUI_set OverrideFpga" $user_override_fpga_prims_val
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
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen memory_preferences
        error $errMsg
    }

    global ZCUI_CMDS
    global INPUT_CMDS
    puts "ZCUI_lib.tcl: Processing UTF command 'memory_preferences'"

    set cmd ""
    set INPUT_CMDS(memory_preferences) 1
    set use_max_bram_blocks 0
    set use_max_ramlut_blocks 0
    set use_ramlut_to_bram_threshold 0

    # NOTE: -max_uram_blocks and -bram_to_uram_threshold are skipped here
    #       as they are handled in lib_zMem.tcl 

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
            -max_bram_blocks  {
                set max_bram_blocks_val [utf__process__none_neg_int_or_other_value "max_bram_blocks" use_max_bram_blocks i args errMsg "default" ValueOnly]
                if {$max_bram_blocks_val == "default"} {
                    utf__remove_all_elems_from_list_by_prefix ZCUI_CMDS "ZCUI_set MemoryMaximumNumberOfBramBlocks "
                } else {
                    utf__set_command_value "ZCUI_set MemoryMaximumNumberOfBramBlocks" $max_bram_blocks_val
                }
            }
            -max_lutram_blocks  -
            -max_ramlut_blocks  {
                set max_ramlut_blocks_val [utf__process__none_neg_int_or_other_value "max_ramlut_blocks" use_max_ramlut_blocks i args errMsg "default" ValueOnly]
                if {$max_ramlut_blocks_val == "default"} {
                    utf__remove_all_elems_from_list_by_prefix ZCUI_CMDS "ZCUI_set MemoryMaximumNumberOfRamlutBlocks "
                } else {
                    utf__set_command_value "ZCUI_set MemoryMaximumNumberOfRamlutBlocks" $max_ramlut_blocks_val
                }
            }
            -lutram_to_bram_threshold  -
            -ramlut_to_bram_threshold  {
                set ramlut_to_bram_threshold_val [utf__process__none_neg_int_or_other_value "ramlut_to_bram_threshold" use_ramlut_to_bram_threshold i args errMsg "default" ValueOnly]
                if {$ramlut_to_bram_threshold_val == "default"} {
                    utf__remove_all_elems_from_list_by_prefix ZCUI_CMDS "ZCUI_set MemoryRamlutToBramThreshold "
                } else {
                    utf__set_command_value "ZCUI_set MemoryRamlutToBramThreshold" $ramlut_to_bram_threshold_val
                }
            }
            -max_uram_blocks -
            -bram_to_uram_threshold -
            -advanced_command_file -
            -advanced_command -
            -zmem_clock_frequency -
            -manage_dual_port_bram_access -
            -scan_path {
                #skip argument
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

## \ingroup profile
proc profile {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen profile
        error $errMsg
    }
    global ZCUI_CMDS
    global INPUT_CMDS
    #puts "ZCUI_lib.tcl: Processing UTF command 'profile'"

    set use_compile 0
    set cmdVal ""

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
            -compile {
                if {$use_compile} {
                    # already processed/duplicate command
                    append errMsg "-compile "
                    exit_usage 1
                } else {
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
                    set use_compile 1
                }
            }
            -xtors -
            -period -
            -xtors_params -
            -dumpvars_report -
            -dumpports_report {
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

    if {!$use_compile} {
        return
    }

    set cmd ""
    set INPUT_CMDS(profile) 1

    set cmd ""
    set cmdPrefix "ZCUI_set ProfiledCompilation"
    set foundIdx [checkCmdStr $cmdPrefix]
    set cmd "$cmdPrefix $cmdVal"
    if {$foundIdx != -1} {
        #puts "profile: Found default/existing ZCUI command. Replacing..."
        lset ZCUI_CMDS $foundIdx $cmd
    } else {
        #puts "profile: Not found default/existing ZCUI command. Appending..."
        lappend ZCUI_CMDS $cmd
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
    global ORIG_ZCUI_CMDS
    global ZCUI_CMDS
    global INPUT_CMDS
    #puts "ZCUI_lib.tcl: Processing UTF command 'create_new_target'"

    set cmd ""
    set INPUT_CMDS(create_new_target) 1
    set name_str ""
    set use_open_block 0
    set use_close_block 0

    utf__create_new_target_parse_args name_str use_open_block use_close_block args errMsg

    utf__create_new_target_check_options $name_str $use_open_block $use_close_block errMsg args

    if {$use_open_block} {
        utf__set_zcui_cmds_per_context $name_str
    }

    if {$use_close_block} {
        #Save target context commands and restore original commands list
        utf__restore_no_target_zcui_cmds $name_str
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
    global ZCUI_CMDS
    global INPUT_CMDS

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
        set val ""
        switch -exact -- $area_effort_val {
            low {
                append val "Low"
            }
            medium {
                append val "Medium"
            }
            high {
                append val "High"
            }
            default {
                append val "Default"
            }
        }
        utf__set_command_value "ZCUI_set OptimizationAreaEffort" $val
    }
}

## \ingroup pbuild
proc pbuild {args} {
    set errMsg "\n"
    #exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen timing_analysis
        error $errMsg
    }
    global ZCUI_CMDS
    global INPUT_CMDS
    puts "ZCUI_lib.tcl: Processing UTF command 'pbuild'"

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
            -advanced_command_file {
                incr i
            }
            -advanced_command {
                incr i
            }
            -user_script {
                #puts "pbuild: Processing option '-user_script'"
                set fileName [lindex $args [incr i]]
                set cmd "ZCUI_set PBuildUserScript "
                verify_file_name fileName
                append cmd "{$fileName}"
                lappend ZCUI_CMDS $cmd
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
    global ZCUI_CMDS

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
            -weight_profile -
            -smash_hierarchy -
            -missing_bucket_signal_threshold {
                #skip also argument
                incr i
            }
            -missing_critical_net_threshold {
                #skip also argument
                incr i
            }
            -optimize -
            -udp_width -
            -udp_num {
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

    lappend ZCUI_CMDS "ZCUI_set EnablePowerProfileDB t" 
}
