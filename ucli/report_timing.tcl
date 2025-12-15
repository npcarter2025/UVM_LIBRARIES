#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    report_timing.tcl
#    Summary: Synopsys report_timing package
#             Routines support the commands
#             For example:
#                    report_timing [-recursive]
#                                  [-file <filename> | -stdout]
#                                  [<instance_name1>...<instance_nameN>]
#
#    NOTE:
#
#    Author: Guoying Jin

package require Tcl 8.3

package provide report_timing 1.0


;#
;#  Extend the 'synopsys' package to support 'report_timing'
;#
namespace eval synopsys {

    proc report_timing { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "report_timing" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        # Ensure that a <cmdName> was specified
        if { $args == "" } {
            ;#At least one argument expected to 'report_timing'
            return -code error [synUtils::ucliMsgReport UCLI-080 one report_timing report_timing]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::report_timing]
        }

        register::preExists "synopsys::report_timing" [list $args]

        # parse command and options
        eval report_timing::_parseOptions $args

        # issue the command
        set rtn [ eval report_timing::_issueICL ]

        register::postExists "synopsys::report_timing" $rtn [list $args]

        return  $rtn
    }
}


;# -----------------------------------------------------------
;#  Report_timing namespace
;# -----------------------------------------------------------

namespace eval report_timing {

    variable Var     ;# array containing args from cmd line
    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { report_timing   _icl_report_timing }

    # debug variables
    variable _fTrace 0
}

;# -----------------------------------------------------------
;#  Report_timing initialization routines
;# -----------------------------------------------------------

proc report_timing::_init { } { }
namespace eval report_timing { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Report_timing procedures
;# -----------------------------------------------------------
proc report_timing::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""
    set Var(Instances) {}

    set argCount [ llength $args ]
    ;#puts "argCount is [ llength $args ]\n"
    for { set idx 0 } { $idx < $argCount } { incr idx } {
        set flag [lindex $args $idx]
        ;#puts "flag $idx is $flag\n"
        switch -glob -- $flag {
            -f* {
                if { [synUtils::matches "-file" $flag] } {
                    if { [info exists Var(FileName)] } {
                        ;# mulitple -file
                        return -code error [synUtils::ucliMsgReport UCLI-002 "-file"]
                    }
                    if { [info exists Var(Stdout)] } {
                        ;# -stdout and -file
                        return -code error [synUtils::ucliMsgReport UCLI-004 "-file" "-stdout" report_timing]
                    }
                    set Var(FileName) [getNextArg $idx $argCount $args]
                    if { $Var(FileName) == "" } {
                        ;# '-file' expects an argument
                        array unset Var FileName
                        return -code error [synUtils::ucliMsgReport UCLI-008 "-file" "\"<filename>\"" report_timing]
                    }
                    incr idx   ;# correctly got next element; ok to advance
                } else {
                set type Info; break }
            }
            -r* {
                if { [synUtils::matches "-recursive" $flag] } {
                    set Var(Recursive) "-recursive"
                } else {
                set type Info; break }
            }
            -s* {
                if { [synUtils::matches "-stdout" $flag] } {
                    if { [info exists Var(FileName)] } {
                        ;# -stdout and -file
                        return -code error [synUtils::ucliMsgReport UCLI-004 "-file" "-stdout" report_timing]
                    }
                    set Var(Stdout) "-stdout"
                } else {
                set type Info; break }
            }
            -* { set type Info; break }
            default {
                if { [lsearch -exact $Var(Instances) $flag] == -1} { ;# no duplicated name
                    lappend Var(Instances) $flag ;#multi instances are allowed
                }
            }
        }
    }

    # test for errors
    if { [string length $type] } {
        ;# unknown flag
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag report_timing]
    }

    if { [llength $Var(Instances)] } {
        ;# remove trailing newline
        regsub {\n$} $Var(Instances) {} Var(Instances)
    } else {
        array unset Var Instances
        return -code error [synUtils::ucliMsgReport UCLI-REPORT-TIMING-ONE-INSTNAME-EXPECTED]
    }

    return
}

proc report_timing::getNextArg { idx arglen argsList } {
    ;# there isn't another argument specified
    if { $arglen <= [expr $idx + 1] } { return }

    incr idx;
    set element [lindex $argsList $idx]
    # return empty string if next arg starts with das '-'
    if { [string equal -length 1  $element "-"] } {return}

    ;#puts "ELEMENT is '$element'"
    return $element
}

proc report_timing::_issueICL { } {
    variable Var
    variable tdata

    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]
    set scope [synEnv::getValue scope]
    set timeScale [synEnv::getValue timePrecision]

    set iclRtn ""
    set instList $Var(Instances)
    if { ![info exists Var(FileName)] } {
        if { ![info exists Var(Stdout)] } {
            return -code error [synUtils::ucliMsgReport UCLI-112 report_timing {[-file <filename> | -stdout]} report_timing]
        }
        set Var(FileName) ""
        ;#puts "Warning: output file name is not specified by -file, assuming \"$Var(FileName)\""
    }
    if { ![info exists Var(Recursive)] } {
        set Var(Recursive) ""
    } elseif { [llength $Var(Instances)] > 1 } {
        puts "Warning: -recursive only support one instance. Ignore others"
        set instList [lindex $Var(Instances) 0]
    }
    ;#foreach inst $instList {puts "---inst: $inst"}

    append iclRtn [synUtils::sendTool2 _icl_report_timing $instList $scope $frame $thread $Var(Recursive) $Var(FileName) $timeScale]

    ;# remove trailing newline
    regsub {\n$} $iclRtn {} iclRtn

    if { [info exists Var(Stdout)] && [file exists .ucli_timing.sdf] } {
        if { [lindex [exec wc -l .ucli_timing.sdf] 0] > 1000 } { ;# line limit: 1000
            puts [exec head -n 1000 .ucli_timing.sdf]
            synUtils::ucliMsgReportWarn UCLI-REPORT-TIMING-EXCESSIVE-DATA
        } else {
            puts [exec cat .ucli_timing.sdf]
        }
        exec rm .ucli_timing.sdf
    }

    return $iclRtn
}

;#-------------------------------------------------------------------
;#  Man/help for 'report_timing'
;#-------------------------------------------------------------------

helpdoc set {synopsys::report_timing} {
    brief    [report_timing::_manReport_timingText]
    usage    [report_timing::_manReport_timingBase]
    examples [report_timing::_manReport_timingExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: report_timing::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc report_timing::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manReport_timingText ] }
        info { append msg [_manReport_timingInfo ] }
        full { append msg [_manReport_timingFull ] }
        examples { append msg [_manReport_timingExamples ] }
        default { append msg [_manReport_timingInfo] }
    }
    return $msg
}

proc report_timing::_manReport_timingText { } {
    return "Report timing information of instance(s) to a specified file or console"
}

;#
;#  Return the valid options for the command '-info'
;#
proc report_timing::_manReport_timingInfo { } {
    set msg "[_manReport_timingText]\n"
    append msg "usage:\n"
    append msg "[_manReport_timingBase]\n"
    return [string trim $msg]
}

proc report_timing::_manReport_timingBase { } {
    variable _ICL

    ;#if { ! [synUtils::checkSupported report_timing  _ICL] } { return }
    set    msg "    report_timing \[-recursive\] <output_option> <instance> \[... <instance>\]\n"
    append msg "        where -recursive means reporting timing information for a specified instance and all sub-instances recursively\n"
    append msg "              <output_option> is a required option, either '-file <filename>' or '-stdout'\n"
    append msg "                   <filename> is the name of file where output is to be written\n"
    append msg "                   -stdout prints timing information on screen (with number of lines limited to 1000 and then truncated)\n"
    return $msg
}

proc report_timing::_manReport_timingFull { } {
    set msg "[_manReport_timingInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manReport_timingExamples]"
    return $msg
}

proc report_timing::_manReport_timingExamples { } {
    set prompt [help::getPrompt]
    append msg "$prompt" "report_timing -recursive -file timing.txt foo\n"
    append msg "        Report timing inforamtion for instance foo and its sub-instances recursively to the file \"timing.txt\""
    return $msg
}
