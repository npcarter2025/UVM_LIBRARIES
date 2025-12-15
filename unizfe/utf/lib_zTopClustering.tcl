## \file
#zTopClustering translation script file.

source "$UTF_PATH/common.tcl"

## \internal
#(Internal) This procedure simply quote the str to the output configuration file
# \endinternal
proc zTopClustering_quote {str} {
    writeConfig "$str";
    writeConfig "\n";
}

#list of ztopclustering commands
set UTF__ZTOP_CLUSTERING_CMDS [list]
#list of indexes of the extra files commands inside TOP_CLUSTERING_CMDS list
set UTF__ZTOP_CLUSTERING_EXTRA_CMDS_INDEXES [list]

set UTF_SYMBOLS_DB(DESIGN_SIZE_NUMBER_OF_MODULES) 1
set UTF_SYMBOLS_DB(SYSTEM_AUTO_CORE_GENERATION_ENABLED) "NONE"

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
        set config_file [utf__create_new_target_get_config_file_name "zTopClustering" $name_str]
        writeConfigChangeConfigFile -file $config_file -target $name_str
    }

    if {$use_close_block} {
        writeConfigRestore
    }
}


## \ingroup design_size
proc design_size {args} {
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen design_size
        error $errMsg
    }

    global UTF_SYMBOLS_DB
    set use_number_of_modules 0
    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        # you can add additional options for design_size options checkings between the -h option to default:
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -number_of_modules {
                set UTF_SYMBOLS_DB(DESIGN_SIZE_NUMBER_OF_MODULES) [lindex $args [incr i]]
            }
            -mode {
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

