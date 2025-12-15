## \file
#pbuild translation script file

source "$UTF_PATH/common.tcl"

##\internal
# (Internal) This procedure simply quote the str to the output configuration file
# \endinternal
proc pbuild_quote {str} {
    writeConfig "$str";
    writeConfig "\n";
}

set UTF_SYMBOLS_DB(PBUILD_USER_SCRIPT) 0
set UTF_SYMBOLS_DB(PBUILD_ADVANCED) 0

## \ingroup pbuild
proc pbuild {args} {
    set errMsg "\n"
    #exit_usage
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen pbuild
        error $errMsg
    }
    global UTF_SYMBOLS_DB
    puts "pbuild_lib.tcl: Processing UTF command 'pbuild'"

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
            -user_script {
                set  UTF_SYMBOLS_DB(PBUILD_USER_SCRIPT) 1
                incr i
            }
            -advanced_command_file  {
                set  UTF_SYMBOLS_DB(PBUILD_ADVANCED) 1
                writeConfig "[utf__get_file_cmd_with_timestamp {source} "advanced_command_file" use_advanced_command_file i args errMsg]"
            }
            -advanced_command {
                set  UTF_SYMBOLS_DB(PBUILD_ADVANCED) 1
                set cmd [utf__process__string "advanced_command" use_advanced_command i args errMsg ValueOnly]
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
    if {$UTF_SYMBOLS_DB(PBUILD_USER_SCRIPT) == 1 && $UTF_SYMBOLS_DB(PBUILD_ADVANCED) == 1} {
        append errMsg "-advanced_command_file/-advanced_command cannot be used when -user_script is set!\n"
        exit_usage 20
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
        set config_file [utf__create_new_target_get_config_file_name "pBuild" $name_str]
        writeConfigChangeConfigFile -file $config_file -target $name_str
    }

    if {$use_close_block} {
        writeConfigRestore
    }
}

