#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    force.tcl
#    Summary: Synopsys force package
#             Routines associated with forcing value(s) on signal/variable
#             For example:
#                    force [-freeze|-deposit] <nid> <value> [<time>]
#                          { , <value> [<time>] }*
#                          [-repeat <period>] [-cancel <period>]
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide force 1.0


;#
;#  Extend the 'synopsys' package to support 'force'
;#
namespace eval synopsys {

    ;#
    ;#  Force a sgnal or variable to the specified value(s).
    ;#  Activity in the tool does not override this value.
    ;#
    proc force { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "force" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        if { [synUtils::matches "-help" $args] } {
            return [help synopsys::force]
        }

        # check that at least two arguments specified
        if { ![info exists synopsys::env(hasZebu)] && [llength $args] < 2 } {
            ;#At least two arguments expected
            return -code error [synUtils::ucliMsgReport UCLI-080 two force force]
        }

        register::preExists "synopsys::force" $args

        ;# gather user input
        ;#  N.B. the force syntax has changed to accept a 'name'
        ;#       and a large variations of inputs
        ;#       Argument parsing will be done on the tool side (e.g. MX)
        ;#       This is an exception to how all other commands are done :-(
        set frame ""
        set object ""

        ;# Take out -frame_id frame(8:1:79) in advance
        ;# Take out -object_id FOO@1 in advance
        set tmpArgs ""
        set tmpargLength [llength $args]
        for {set i 0} {$i < $tmpargLength} {incr i 1} {
            switch -glob -- [lindex $args $i] {
                -fra* {
                    ;# DVE internal call like "force auto_tt 88 -deposit -frame_id frame(8:1:79)"
                    incr i 1
                    if { $i >= $tmpargLength } {
                        set frame ""
                        return -code error  [synUtils::ucliMsgReport UCLI-157 frame_id]
                    }
                    set frame "[lindex $args $i]"
                    ;# Verify must be "frame(xxx)"
                    if { [regexp {^frame\(.*\)$} $frame] == 0 } {
                        set frame ""
                        return -code error [synUtils::ucliMsgReport UCLI-158 frame_id]
                    }
                }
                -obj* {
                    ;# DVE internal call like "force auto_tt 88 -deposit -object_id FOO@1"
                    incr i 1
                    if { $i >= $tmpargLength } {
                        set object ""
                        return -code error [synUtils::ucliMsgReport UCLI-157 object_id]
                    }
                    set object "[lindex $args $i]"
                }
                default {
                    set var "[lindex $args $i]"
                    lappend tmpArgs $var
                }
            }
        }
        set args $tmpArgs

        set argLength [llength $args]
        set value ""
        set mode 1
        set argsStr [join $args " "]
        set flagDeposit [string first "-deposit" $argsStr]
        set flagFreeze  [string first "-freeze"  $argsStr]
        if { $flagDeposit >= 0} {
            if { $flagFreeze >= 0 } {
                return -code error [synUtils::ucliMsgReport UCLI-004 "-deposit" "-freeze" force]
            } else {
                set mode 0
            }
        }

        for {set i 0} {$i < $argLength} {incr i 1} {
            switch -glob -- [lindex $args $i] {
                -deposit {
                    set value "-deposit $value"
                }
                -freeze {
                    set value "-freeze $value"
                }
                -drive {
                    set value "-drive $value"
                }
                -cancel {
                    set value "$value [lindex $args $i]"
                    incr i 1
                    set value "$value [lindex $args $i]"
                }
                -repeat {
                    set value "$value [lindex $args $i]"
                    incr i 1
                    set value "$value [lindex $args $i]"
                }
                -file {
                    incr i 1
                    set filename "[lindex $args $i]"
                    ;# check file exist
                    if { [file exists $filename] == 0} {
                        ;#Cannot open file
                        return -code error [synUtils::ucliMsgReport UCLI-085 $filename "File does not exist" "force -file"]
                    } elseif { [file readable $filename] == 0} {
                        ;#File not readable
                        return -code error [synUtils::ucliMsgReport UCLI-083 $filename "force -file" ]
                    }
                }
                -list {
                    if { [info exists synopsys::env(hasZebu)] } {
                        ;# display zebu force list
                        return [synUtils::sendTool2 _icl_simxlzebu_forceList]
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-003 [lindex $args $i] force]
                    }
                }
                -* {
                    ;#Unknown flag
                    return -code error [synUtils::ucliMsgReport UCLI-003 [lindex $args $i] force]
                }
                =* {
                    ;#Unknown flag
                    return -code error [synUtils::ucliMsgReport UCLI-003 "=" force]
                }
                default {
                    set name [lindex $args $i]
                    ;#ericp, remove leading white space - star 9*295547
                    set name [string trimleft $name]
                    incr i 1
                    ;# value goes at the front of the string, flags at the end
                    set value [join [concat [lrange $args $i end] $value]]
                    ;#zhhuang, for star 9000194967,
                    ;#to control <name><value> pair rule,
                    ;#need analyze value list here
                    set bValidPair 1
                    if { [llength $value] == 0 } {
                        set bValidPair 0
                    } else {
                        ;#zhhuang, the first element of value must not begin with '-'
                        set firstelem [lindex $value 0]
                        if { [string index $firstelem 0] == "-" } {
                            ;#zhhuang, can not be force command options {-repeat -cancel  -freeze -deposit -drive}
                            set options {-repeat -cancel -freeze -deposit -drive}
                            if { [lsearch -exact $options $firstelem] != -1 } {
                                set bValidPair 0
                            }
                            ;# Allowing force -cancel single -paragp
                            if { [string compare "-cancel" $firstelem]  == 0} {
                                set secondelem [lindex $value 1]
                                set options {-repeat -cancel -freeze -deposit -drive}
                                if { [lsearch -exact $options $secondelem] != -1 } {
                                    set bValidPair 0
                                } elseif { [llength $value] > 2 } {
                                    set bValidPair 0
                                } else {
                                    set bValidPair 1
                                }
                            }
                        } elseif { [string index $firstelem 0] == "=" } {
                            ;#Unknown flag
                            return -code error [synUtils::ucliMsgReport UCLI-003 "=" force]
                        }
                    }
                    if { $bValidPair == 0} {
                        return -code error [synUtils::ucliMsgReport UCLI-161]
                    }
                    break
                }
            }
        }

        set scope  [ synEnv::getValue scope ]

        if { [string length $frame] < 1 } {
            set frame  [ synEnv::getValue frame ]
        }
        set thread [ synEnv::getValue thread ]

        set tclFileName [synopsys::status file]
        set tclLineInfo [synopsys::status line]

        if { [info exists filename] } {
            set iclRtn [ synUtils::sendTool2 _icl_command_file \
                    $filename $scope $frame $thread force]
        } else {
            set iclRtn [ synUtils::sendTool2 _icl_valueForce \
                    $name $value $mode $scope $frame $thread $object $tclFileName $tclLineInfo]
        }

        register::postExists "synopsys::force" $iclRtn $args

        if { [synUtils::getCodeType] == "watch"} {
            set id [synUtils::getCodeLabel]   ;# index of watch pt
            if { [watch::isKindContinue $id] && \
                        [watch::getEntryAttribute $id quiet] == ""} {
                synUtils::caughtStopStatus
            } else {
                if { $iclRtn != "" } { append iclRtn "\n" }
                append iclRtn [synUtils::caughtStopStatus]
            }
        }

        return $iclRtn
    }

}


;# -----------------------------------------------------------
;#  Force namespace
;# -----------------------------------------------------------

namespace eval force {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                force     _icl_valueForce \
            }

    # debug variables
    variable _fTrace 0
}

;# -----------------------------------------------------------
;#  Force initialization routines
;# -----------------------------------------------------------
proc force::_init { } { }

namespace eval force { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Force procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'force'
;#-------------------------------------------------------------------

helpdoc set {synopsys::force} {
    brief [force::_manForceText]
    usage [force::_manForceBase]
    examples [force::_manForceExamples]
    options subst
}

proc force::_manForceText { } {
    return "Force or deposit a value on a signal/variable"
}

proc force::_manForceBase { } {
    variable _ICL

    if { ! [synUtils::checkSupported force _ICL] } { return }
    set    msg "    force <nid> <value>\n"
    append msg "           \[<time> {, <value> <time>}* \[-repeat <time>\]\]\n"
    append msg "           \[-cancel <time>\] \[-freeze|-deposit\] \[-drive\]\n"
    append msg "           \[-frame_id <fid>\] \[-object_id <oid>\]\n"
    append msg "\n"
    append msg "    force  -file <filename>\n"
    append msg "\n"
    append msg "    force <nid> -cancel <time>\n"
    append msg "\n"
    append msg "    where 'nid' is a nested identifier (hierarchical path name)\n"
    append msg "          'value' is the new value to be applied\n"
    append msg "          'time' is a \[@\]<number>\[.<number>\]\[<unit>\]\n"
    append msg "             '@' identifies an absolute time\n"
    append msg "             'unit' is one of \[ s | ms | us | ns | ps | fs \]\n"
    append msg "          -repeat <interval>\n"
    append msg "              repeat the waveform every relative time interval\n"
    append msg "          -cancel <time>\n"
    append msg "              release the forced value after the specified time\n"
    append msg "          -freeze|-deposit\n"
    append msg "              -freeze: default. Freeze the value to the forced value\n"
    append msg "              -deposit: value can be overwritten by a subsequent driver transaction\n"
    append msg "          -drive\n"
    append msg "              attach a new driver to the signal (VHDL only)\n"
    append msg "          -file <filename>\n"
    append msg "              where the file contains a list of 'force' commands\n"
    append msg "          -frame_id <fid>\n"
    append msg "              lookup the 'nid' based on frame ID <fid>\n"
    append msg "          -object_id <oid>\n"
    append msg "              lookup the 'nid' based on object ID <oid>\n"
    if [info exists synopsys::env(hasZebu)] { append msg [_manForSimXL] }
    return $msg
}

;#
;#  Force examples
;#
proc force::_manForceExamples {} {
    variable _ICL

    if { ! [synUtils::checkSupported force _ICL] } { return }

    set prompt [help::getPrompt]

    append msg "    $prompt" "force clock 1\n"
    append msg "    $prompt" "force top.i1.w 1'b0 @10ns ;# set value at absolute 10ns\n"
    append msg "    $prompt" "force top.i1.w 1'b0 10ns  ;# set value after 10ns\n"
    append msg "    $prompt" "force top.i1.w 1'b0 10    ;# the time unit is optional\n"
    append msg "    $prompt" "force top.clk 1 10, 0 20  ;# set value to 1 after 10, 0 after 20\n"
    append msg "    $prompt" "force top.clk 1 10, 0 20 -repeat 30\n"
    append msg "    $prompt" "force top.clk 1 10, 0 20 -repeat 30 -cancel 1s\n"
    append msg "    $prompt" "force top.clk -cancel 12 ns ;# cancels anys force on the signal\n"
    return $msg
}

;#
;# simXL force -list help
;#
proc force::_manForSimXL { } {
    set msg    "    These options only apply to simXL:\n"
    append msg "        force -list\n"
    append msg "            Return the list of the signal forced via UCLI\n"
}
