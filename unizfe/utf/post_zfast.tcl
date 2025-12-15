##utf post processing for zfast tool (to allow default values etc.

#this command must be the first one in this file.
utf__evaluate_generated_commands


##Process combination od optimization and csa options
proc GenCsaOpt {args} {
    global OPT_LEVEL
    global UTF_SYMBOLS_DB
    utf_quote "# Begin global optimization options"

    if {$UTF_SYMBOLS_DB(USE_CSA)} {
        #If csa is enabled - force no optimization.
        set OPT_LEVEL "no_opt"
    }

    if {$OPT_LEVEL == "no_opt"} {
        #No optimization
        utf_quote {Zview=dump}
    } elseif {$OPT_LEVEL == "normal"} {
        #Medium optimization
        utf_quote {Zview=reg}
    } elseif {$OPT_LEVEL == "aggressive"} {
        #Aggressive optimization
        utf_quote {Zview=none}
    } else {
        utf_quote {Zview=none}
    }

    utf_quote "# End optimization options"
}

GenCsaOpt
