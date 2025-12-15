#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    saif.tcl
#    Summary: Extended SAIF support

package require Tcl 8.3

package provide saif 1.0


;#
;#  Extend the 'synopsys' package to support 'saif'
;#
namespace eval synopsys {

    ;#
    ;#  creat a saif object
    ;#
    proc saif { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "saif" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        array unset saif::Var

        if { $args == "" } {
            ;#At least one argument expected to 'saif'
            return -code error [synUtils::ucliMsgReport UCLI-080 one saif saif]
        }

        register::preExists "synopsys::saif" [list $args]

        if { [synUtils::matches "-help" $args] } {
            return [help synopsys::saif]
        }

        # parse options
        set type [eval saif::_parseOptions $args]

        # issue the command
        set thisRtn [ eval saif::_issueICL $type $args]

        register::postExists "synopsys::saif" $thisRtn [list $args]

        return $thisRtn
    }
}


;# -----------------------------------------------------------
;#  saif namespace
;# -----------------------------------------------------------

namespace eval saif {

    variable Var          ;# array containing args from cmd line
    variable _ICL         ;# store ICL with command options

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL {   \
                saif _icl_saif \
                delete  _icl_saifDelete \
            }

    # debug variables
    variable _cTrace 0
}

;# -----------------------------------------------------------
;#  saif initialization routines
;# -----------------------------------------------------------
proc saif::_init { } {
}


namespace eval saif { _init }   ;# force initial settings

;#
;#  Parse the arguments to 'synopsys::saif'
;#  Store the information in the 'Var' array
;#
proc saif::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""  ;# type could be "start", "stop", "reset", "report", "region", "lib_saif" "diag"
    set finish 0

    set argCount [ llength $args ]

    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -start {
                set type "start"
                set finish 1
                if { $argCount != 2 } {
                    return -code error "Wrong option count for $flag. Please refer to 'saif -help' for more information.";
                }
                break;
            }
            -stop {
                set type "stop"
                set finish 1
                if { $argCount != 2 } {
                    return -code error "Wrong option count for $flag. Please refer to 'saif -help' for more information.";
                }
                break;
            }
            -reset {
                set type "reset"
                set finish 1
                if { $argCount != 2 } {
                    return -code error "Wrong option count for $flag. Please refer to 'saif -help' for more information.";
                }
                break;
            }
            -region {
                if { $argCount <= 4 } {
                    return -code error "Wrong option count for $flag. Please refer to 'saif -help' for more information.";
                }
                set type "region"
                set finish 1
                break;
            }
            -report {
                set type "report"
                set finish 1
                if {$argCount != 6} {
                    return -code error "Wrong option count for $flag. Please refer to 'saif -help' for more information.";
                }
                break
            }
            -lib_saif {
                set type "lib_saif"
                set finish 1
                if { $argCount != 2 && $argCount != 4 } {
                    return -code error "Wrong option count for $flag. Please refer to 'saif -help' for more information.";
                }
                break
            }
            -diag {
                set type "diag"
                set finish 1
                if { $argCount != 2 } {
                    return -code error "Wrong option count for $flag. Please refer to 'saif -help' for more information.";
                }
                break
            }
            -* {
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag saif]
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
            return -code error [synUtils::ucliMsgReport UCLI-063 "\"$args\"" saif]
        } else {
            set type List
        }

    }
    return $type
}

;#
;#  issue ICL command
;#
proc saif::_issueICL { {type} {args} } {

    variable Var
    lreplace $args 0 0
    switch -exact -- $type {
        start {
            return  [ synUtils::sendTool2 _icl_saif $type "start" [lindex $args 1]]
        }
        stop {
            return  [ synUtils::sendTool2 _icl_saif $type "stop" [lindex $args 1]]
        }
        reset {
            return  [ synUtils::sendTool2 _icl_saif $type "reset" [lindex $args 1]]
        }
        report {
            return  [ synUtils::sendTool2 _icl_saif $type  [lindex $args 1] [lindex $args 2] [lindex $args 3] [lindex $args 4] [lindex $args 5]]
        }
        lib_saif {
            return [ synUtils::sendTool2 _icl_saif $type [lindex $args 1] [lindex $args 2] [lindex $args 3] ]
        }
        region {
            return [ eval synUtils::sendTool2 _icl_saif $type $args]
        }
        diag {
            return [ eval synUtils::sendTool2 _icl_saif $type [lindex $args 1]]
        }
    }
}

;# -----------------------------------------------------------
;#  saif procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'saif'
;#-------------------------------------------------------------------

helpdoc set {synopsys::saif} {
    brief    [saif::_manSaifText]
    usage    [saif::_manSaifUsage]
    examples [saif::_manSaifExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: saif::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc saif::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manSaifText ] }
        info { append msg [_manSaifInfo ] }
        full { append msg [_manSaifFull ] }
        examples { append msg [_manSaifExamples ] }
        default { append msg [_manSaifInfo] }
    }
    return $msg
}

proc saif::_manSaifText { } {
    return "Switching Activity Interchange Format related commands"
}

;#
;#  Return the valid options for the command '-info'
;#
proc saif::_manSaifInfo { } {
    set msg "[_manSaifText]\n"
    append msg "usage: \n"
    append msg "[_manSaifUsage]\n"
    return [string trim $msg]
}

proc saif::_manSaifUsage { } {
    append msg "[_manSaifregion]\n"
    append msg "[_manSaifstart]\n"
    append msg "[_manSaifstop]\n"
    append msg "[_manSaifreset]\n"
    append msg "[_manSaifreport]\n"
    append msg "[_manSaiflib_saif]\n";
    append msg "[_manSaifdiag]\n"

    return [string trimright $msg]
}

;#
;#  Return the valid options for the command saif enable
;#
proc saif::_manSaifstart { } {
    set    msg "    saif -start <region>\n"
    append msg "        start saif monitoring on specified region\n"
    return $msg
}


;#
;#  Return the valid options of saif disable
;#
proc saif::_manSaifstop {} {
    set    msg "    saif -stop <region>\n"
    append msg "        stop saif monitoring on specified region\n"
    return $msg
}

;#
;#  Return the valid options of saif reset
;#
proc saif::_manSaifreset {} {
    set    msg "    saif -reset <region>\n"
    append msg "        reset saif moinoring counters on specified region\n"
    return $msg
}

;#
;#  Return the valid options of saif report
;#
proc saif::_manSaifreport {} {
    set    msg "    saif -report <filename> -region <region> -tres <timeunit>\n"
    append msg "        generate the report\n"
    append msg "        Where 'filename':      specify the report file name\n"
    append msg "              'timeunit':      specify the time unit\n"
    append msg "                'region':      specify the region name\n"
    return $msg
}

;#
;#  Return the valid options of saif diag
;#
proc saif::_manSaifdiag {} {
    set    msg "    saif -diag <file>\n"
    append msg "        report various diagnostics to a text file\n"
    append msg "        Where 'file':      specify the diagnostics file name\n"
    return $msg
}

;#
;#  Return the valid options of saif readlib
;#
proc saif::_manSaiflib_saif {} {
    set    msg "    saif -lib_saif <filename>\n"
    append msg "        read the library forward SAIF file\n"
    append msg "        Where 'filename':             specify the forward saif file name\n"
    return $msg
}

;#
;#  Return the valid options of saif region
;#
proc saif::_manSaifregion {} {
    set    msg "    saif -region <name> -depth <depth> <scopes> \[-exclude <exclude_scopes>\]\n"
    append msg "        specify instances to be monitored\n"
    append msg "            Where 'name':        specify the region name\n"
    append msg "                 'depth':        specify the depth of the depth of the instance hierarchy for monitoring\n"
    append msg "                'scopes':        list of instances to be monitored\n"
    append msg "        'exclude_scopes':        specify the list of instances not considered in the specified region\n"
    return $msg
}

;#
;#  saif examples
;#
proc saif::_manSaifExamples {} {
    set prompt [help::getPrompt]
    append msg "$prompt" "saif -diag region_diag.txt\n"
    append msg "$prompt" "saif -region r1 -depth 0 tb.dut\n"
    append msg "$prompt" "saif -region r1 -depth 0 tb.dut -exclude tb.dut.uut1\n"
    append msg "$prompt" "saif -start r1\n"
    append msg "$prompt" "saif -stop r1\n"
    append msg "$prompt" "saif -reset r1\n"
    append msg "$prompt" "saif -lib_saif fwd_lib.txt\n"
    append msg "$prompt" "saif -report dut.bsaif -region r1 -tres 1ns\n"

    return $msg
}

;#
;#  saif examples
;#
proc saif::_manSaifFull {} {
    set msg "[_manSaifInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manSaifExamples]"
    return $msg
}
