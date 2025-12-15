## \file
#zPar translation script file.

source "$UTF_PATH/common.tcl"

##\internal
# This procedure simply quote the str to the output configuration file
# \endinternal
proc zPar_quote {str} {
    writeConfig "$str";
    writeConfig "\n";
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
        set config_file [utf__create_new_target_get_config_file_name "zPar" $name_str]
        writeConfigChangeConfigFile -file $config_file -target $name_str
    }

    if {$use_close_block} {
        writeConfigRestore
    }
}

set ZPAR_CMDS(SAFA_MODE_PARAMS_MEMORY) 0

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
    global ZPAR_CMDS
    set use_safe_mode 0
    set use_safe_mode_params 0
    set use_memory 0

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
            -zemi3_fm_opt -
            -zemi3_fm_mcp_opt -
            -zemi3_fm_hydra -
            -clock_cone_mcp -
            -fetch_mode {
                # skip argument
                incr i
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
                            set ZPAR_CMDS(SAFA_MODE_PARAMS_MEMORY) [utf__process__bool $param_name use_$param_name new_argc new_args errMsg ValueOnly]
                        }
                    }
                }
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

