
writeConfig {set UTF__GENERATED_CMDS [list]}
writeConfig "\n"

if {$PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug)} {
    if {$PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug_index) >= $PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_dut_ios_index)} {
        writeConfig {lappend UTF__GENERATED_CMDS "debug -set_dyn_probes_on_dut_ios t"}
        writeConfig "\n"
    }
    if {!$PRE_UTF_SYMBOLS_DB(csa)} {
        writeConfig {lappend UTF__GENERATED_CMDS "csa"}
        writeConfig "\n"
        set PRE_UTF_SYMBOLS_DB(csa) 1
        set PRE_UTF_SYMBOLS_DB(csa_index) $PRE_UTF_SYMBOLS_DB(debug__enable_offline_debug_index)
    }
}

if {$PRE_UTF_SYMBOLS_DB(csa)} {
    writeConfig "set UTF_SYMBOLS_DB(USE_CSA) 1 \n"
    if {$PRE_UTF_SYMBOLS_DB(csa_index) >= $PRE_UTF_SYMBOLS_DB(debug__set_dyn_probes_on_memory_ios_index)} {
        writeConfig {lappend UTF__GENERATED_CMDS "debug -set_dyn_probes_on_memory_ios t"}
        writeConfig "\n"
    }
}

if {$PRE_UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) != -1} {
    if {$PRE_UTF_SYMBOLS_DB(FETCH_MODE_ENABLED)} {
        # Enable Fetch Mode
        writeConfig "set UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) 1 \n"
        if {$PRE_UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) == 1} {
            writeConfig "set UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) 1 \n"
        } elseif {$PRE_UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) == 0} { 
            writeConfig "set UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) 0 \n"
        } else {
            writeConfig "set UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) -1 \n"
        }
        if {$PRE_UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) == 1} {
            writeConfig "set UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) 1 \n"
        } elseif {$PRE_UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) == 0} { 
            writeConfig "set UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) 0 \n"
        } else {
            writeConfig "set UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) -1 \n"
        }
    } elseif {$PRE_UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) == 0} { 
        writeConfig "set UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) 0 \n"
    }
    writeConfig " \n"
} elseif {$PRE_UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) == -1} {
    writeConfig "set UTF_SYMBOLS_DB(FETCH_MODE_ENABLED) -1 \n"
    if {$PRE_UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) == 1} {
        writeConfig "set UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) 1 \n"
    } elseif {$PRE_UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) == 0} { 
        writeConfig "set UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) 0 \n"
    } else {
        writeConfig "set UTF_SYMBOLS_DB(ZEMI3_FM_OPT_ENABLED) -1 \n"
    }
    if {$PRE_UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) == 1} {
        writeConfig "set UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) 1 \n"
    } elseif {$PRE_UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) == 0} { 
        writeConfig "set UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) 0 \n"
    } else {
        writeConfig "set UTF_SYMBOLS_DB(CLOCK_CONE_MCP_ENABLED) -1 \n"
    }
}


