#zPar post file.

#this command must be the first one in this file.
utf__evaluate_generated_commands

utf__create_new_target_post_check_options

proc utf__post_performance {} {
    global ZPAR_CMDS
    if {$ZPAR_CMDS(SAFA_MODE_PARAMS_MEMORY) == "t"} {
        utf_quote {System improvedMemoryTiming true}
    } elseif {$ZPAR_CMDS(SAFA_MODE_PARAMS_MEMORY) == "f"} {
        utf_quote {System improvedMemoryTiming false}
    }
}
utf__post_performance

utf__include_cpp_translator_config "new_zPar_config.tcl"
