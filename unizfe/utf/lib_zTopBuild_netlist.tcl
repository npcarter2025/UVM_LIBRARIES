## \file
#zTopBuild_netlist translation script file..

source "$UTF_PATH/common.tcl"
source "$UTF_PATH/lib_zTopBuild_common.tcl"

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
    puts "ztopbuild_netlist_lib: Processing UTF command 'ztopbuild'"

    set cmd ""
    set use_edit_netlist_file 0
    set use_advanced_command_netlist 0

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
            -edit_netlist_file  {
                writeConfig "[utf__get_file_cmd_with_timestamp {source} "edit_netlist_file" use_edit_netlist_file i args errMsg]"
            }
            -advanced_command -
            -advanced_file -
            -advanced_command_file {
                # handled by lib_zTopBuild.tcl
                incr i
            }
            -advanced_command_netlist {
                set cmd [lindex $args [incr i]]
                writeConfig "$cmd\n"
                incr use_advanced_command_netlist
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

## \ingroup reg_init
set UTF_SYMBOLS_DB(USE_DEFAULT_OPTION) 0
set UTF_SYMBOLS_DB(USE_ANY_OPTION) 0

## \ingroup zgate
proc zgate {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen zgate
        error $errMsg
    }

    #puts "ztopbuild_lib.tcl: Processing UTF command 'zgate'"

    set cmd "zgate"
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
                # module relative zgate cmds are not passed to zTopBuild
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
        set config_file [utf__create_new_target_get_config_file_name "zTopBuild_netlist" $name_str]
        writeConfigChangeConfigFile -file $config_file -target $name_str
    }

    if {$use_close_block} {
        writeConfigRestore
    }
}

