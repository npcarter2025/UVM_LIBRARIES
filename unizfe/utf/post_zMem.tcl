
#this command must be the first one in this file.
utf__evaluate_generated_commands

if {$UTF_SYMBOLS_DB(MANAGE_DUAL_PORT_BRAM_ACCESS)} {
    utf_quote "enable_bram_dual_port_multiplexed"
}

utf__include_cpp_translator_config "new_zMem_config.tcl"
