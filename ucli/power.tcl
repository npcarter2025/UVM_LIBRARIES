#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    power.tcl
#    Summary: Synopsys power package
#             Routines associated with power
#             For example:
#                  power sigName // measure the signal of sigName
#
#    Author:  Yong Liu

package require Tcl 8.3

package provide power 1.0


;#
;#  Extend the 'synopsys' package to support 'power'
;#
namespace eval synopsys {

    ;#
    ;#  creat a power object
    ;#
    proc power { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "power" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        array unset power::Var

        if { $args == "" } {
            ;#At least one argument expected to 'power'
            return -code error [synUtils::ucliMsgReport UCLI-080 one power power]
        }

        register::preExists "synopsys::power" [list $args]

        if { [synUtils::matches "-help" $args] } {
            return [help synopsys::power]
        }

        # parse options
        set type [eval power::_parseOptions $args]

        if { $type == "Help" } {
            return [power::help_bus info];
        }
        # issue the command
        set thisRtn [ eval power::_issueICL $type $args]

        register::postExists "synopsys::power" $thisRtn [list $args]

        return $thisRtn
    }
}


;# -----------------------------------------------------------
;#  power namespace
;# -----------------------------------------------------------

namespace eval power {

    variable Var          ;# array containing args from cmd line
    variable _ICL         ;# store ICL with command options

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL {   \
                power _icl_power \
                delete  _icl_powerDelete \
            }

    # debug variables
    variable _cTrace 0
}

;# -----------------------------------------------------------
;#  power initialization routines
;# -----------------------------------------------------------
proc power::_init { } {
}


namespace eval power { _init }   ;# force initial settings

;#
;#  Parse the arguments to 'synopsys::power'
;#  Store the information in the 'Var' array
;#
proc power::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""  ;# type could be "enable", "disable", "reset", "report", "gate_level", "lib_saif", "region"
    ;# 2010-06-12, add "lpfilter", "schfilter" for low power filtering
    set finish 0

    set argCount [ llength $args ]

    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        if {$finish} {
            break;
        }
        switch -glob -- $flag {
            -e* {
                set type "enable"
                set finish 1
                break;
            }
            -d* {
                set type "disable"
                set finish 1
                break;
            }
            -res* {
                set type "reset"
                set finish 1
                break;
            }
            -report {
                set type "report"
                set finish 1
                if {$argCount != 4} {
                    set msg "\n\"<filename> <timeunit> <modulename>\""
                    return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg power]
                }
                break
            }
            -gate* {
                set type "gate_level"
                set finish 1
                if {$argCount > 4} {
                    set msg "'<on | off | rtl_on | all> \[mda\] \[sv\]'"
                    return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg power]
                }
                break
            }
            -lib_saif {
                set type "lib_saif"
                set finish 1
                if { $argCount !=2 } {
                    return -code error "Wrong options number for $flag";
                }
                break
            }
            -lpfilter {
                ;# internal-use-only by DVE hierarchy pane
                set type "lpfilter"
                set finish 1
                if {$argCount > 4} {
                    set msg "'<on | off >'"
                    return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg power]
                }
                break
            }
            -schfilter {
                ;# internal-use-only by DVE schematic pane
                set type "schfilter"
                set finish 1
                if {$argCount > 4} {
                    set msg "'<on | off >'"
                    return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg power]
                }
                break
            }
            -* {
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag power]
            }
            default {
                set type "region"
                set finish 1
                break
            }
        } ;#switch
    } ;# for

    # check finished
    if { $finish == 0 } {
        if { [string length $type] } {
            return -code error [synUtils::ucliMsgReport UCLI-063 "\"$args\"" power]
        } else {
            set type List
        }

    }
    return $type
}

;#
;#  issue ICL command
;#
proc power::_issueICL { {type} {args} } {

    variable Var
    set scope  [synEnv::getValue scope]
    lreplace $args 0 0
    switch -exact -- $type {
        enable {
            return  [ synUtils::sendTool2 _icl_power $type]
        }
        disable {
            return  [ synUtils::sendTool2 _icl_power $type]
        }
        reset {
            return  [ synUtils::sendTool2 _icl_power $type]
        }
        report {
            return  [ synUtils::sendTool2 _icl_power $type [lindex $args 1] [lindex $args 2] [lindex $args 3] $scope]
        }
        gate_level {
            return  [ synUtils::sendTool2 _icl_power $type [lindex $args 1] [lindex $args 2] [lindex $args 3] ]
        }

        lib_saif {

            return [ synUtils::sendTool2 _icl_power $type [lindex $args 1]]
        }
        region {
            return [ eval synUtils::sendTool2 _icl_power $type  [list $scope] $args]
        }
        lpfilter {
            return  [ synUtils::sendTool2 _icl_power $type [lindex $args 1] [lindex $args 2] [lindex $args 3] ]
        }
        schfilter {
            return  [ synUtils::sendTool2 _icl_power $type [lindex $args 1] [lindex $args 2] [lindex $args 3] ]
        }

    }
}

;# -----------------------------------------------------------
;#  power procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'power'
;#-------------------------------------------------------------------

helpdoc set {synopsys::power} {
    brief    [power::_manPowerText]
    usage    [power::_manPowerUsage]
    examples [power::_manPowerExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: power::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc power::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manPowerText ] }
        info { append msg [_manPowerInfo ] }
        full { append msg [_manPowerFull ] }
        examples { append msg [_manPowerExamples ] }
        default { append msg [_manPowerInfo] }
    }
    return $msg
}

proc power::_manPowerText { } {
    return "Power statistics related commands (SAIF)"
}

;#
;#  Return the valid options for the command '-info'
;#
proc power::_manPowerInfo { } {
    set msg "[_manPowerText]\n"
    append msg "usage: \n"
    append msg "[_manPowerUsage]\n"
    return [string trim $msg]
}

proc power::_manPowerUsage { } {
    append msg "[_manPowerenable]\n"
    append msg "[_manPowerdisable]\n"
    append msg "[_manPowerreset]\n"

    append msg "[_manPowerreport]\n"
    append msg "[_manPowergate_level]\n"
    append msg "[_manPowerlib_saif]\n";
    append msg "[_manPowerregion]\n"

    return [string trimright $msg]
}

;#
;#  Return the valid options for the command power enable
;#
proc power::_manPowerenable { } {
    set    msg "    power -enable\n"
    append msg "        enable power measure\n"
    return $msg
}


;#
;#  Return the valid options of power disable
;#
proc power::_manPowerdisable {} {
    set    msg "    power -disable\n"
    append msg "        disable power measure\n"
    return $msg
}

;#
;#  Return the valid options of power reset
;#
proc power::_manPowerreset {} {
    set    msg "    power -reset\n"
    append msg "        reset power measure\n"
    return $msg
}

;#
;#  Return the valid options of power report
;#
proc power::_manPowerreport {} {
    set    msg "    power -report <filename> <timeunit> <modulename>\n"
    append msg "        generate the report\n"
    append msg "        Where 'filename':      specify the report file name\n"
    append msg "              'timeunit':      specify the time unit\n"
    append msg "              'modulename':    specify the module name\n"
    return $msg
}

;#
;#  Return the valid options of power gate_level
;#
proc power::_manPowergate_level {} {
    set    msg "    power -gate_level <on | off | rtl_on | all> \[mda\] \[sv\]\n"
    append msg "        set gate_level monitor policy\n"
    append msg "        Where 'on':            specify on, means  ports + signals\n"
    append msg "              'off':           specify off, means ports ONLY\n"
    append msg "              'rtl_on':        specify rtl_on, means ports + signals\n"
    append msg "              'all':           specify all, means ports + signals\n"
    append msg "              'mda':           specify mda, means monitor v2k memories in verilog\n"
    append msg "              'sv':            specify sv, means monitor system verilog objects\n"
    return $msg
}

;#
;#  Return the valid options of power readlib
;#
proc power::_manPowerlib_saif {} {
    set    msg "    power -lib_saif <filename>\]\n"
    append msg "        read the library forward SAIF file\n"
    append msg "        Where 'filename':             specify the forward saif file name\n"
    return $msg
}

;#
;#  Return the valid options of power region
;#
proc power::_manPowerregion {} {
    set    msg "    power <region|signal> \[<region|signal> ...\]\n"
    append msg "        specify regions or signals to be monitored\n"
    append msg "        Where 'region|signal':        specify the region or signal name\n"
    return $msg
}

;#
;#  power examples
;#
proc power::_manPowerExamples {} {
    set prompt [help::getPrompt]
    append msg "$prompt" "power tb\n"
    append msg "$prompt" "power -enable\n"
    append msg "$prompt" "power -disable\n"
    append msg "$prompt" "power -reset\n"
    append msg "$prompt" "power -gate_level on\n"
    append msg "$prompt" "power -gate_level off\n"
    append msg "$prompt" "power -gate_level rtl_on\n"
    append msg "$prompt" "power -gate_level rtl_on mda\n"
    append msg "$prompt" "power -gate_level all sv\n"
    append msg "$prompt" "power -gate_level all\n"
    append msg "$prompt" "power -report tb.bsaif 1e-9 tb\n"

    return $msg
}

;#
;#  power examples
;#
proc power::_manPowerFull {} {
    set msg "[_manPowerInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manPowerExamples]"
    return $msg
}
