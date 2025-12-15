#zTopBuild_netlist post file.

#this command must be the first one in this file.
utf__evaluate_generated_commands

global UTF_PATH
source "$UTF_PATH/post_zTopBuild_common.tcl"

proc utf__post_reg_init {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen reg_init
        error $errMsg
    }
    global UTF_SYMBOLS_DB
    if {$UTF_SYMBOLS_DB(USE_ANY_OPTION) == 1} {
        if {$UTF_SYMBOLS_DB(USE_DEFAULT_OPTION) == 1} {
            append errMsg "reg_init -default_value option is mutually exclusive with all the other options\n"
            exit_usage 6
        }
    }
}

utf__post_reg_init

utf__create_new_target_post_check_options

utf__include_cpp_translator_config "new_zTopBuild_netlist_config.tcl"
