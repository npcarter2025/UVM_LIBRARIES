## \file
#zTime translation script file.

source "$UTF_PATH/common.tcl"

##\internal
# (Internal) This procedure simply quote the str to the output configuration file
# \endinternal
proc zTime_quote {str} {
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
        set config_file [utf__create_new_target_get_config_file_name "zTime" $name_str]
        writeConfigChangeConfigFile -file $config_file -target $name_str
    }

    if {$use_close_block} {
        writeConfigRestore
    }
}

