#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    drivers.tcl
#    Summary: Synopsys drivers package
#             Routines associated with getting driver information
#             For example:
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide drivers 1.0

;#
;#  Extend the 'synopsys' package to support 'drivers'
;#
namespace eval synopsys {

    proc drivers { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "drivers" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        if { $args == "" } {
            ;#At least one argument expected to 'drivers'
            return -code error [synUtils::ucliMsgReport UCLI-080 one drivers drivers]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::drivers]
        }

        register::preExists "synopsys::drivers" [list $args]

        # parse command and options
        eval drivers::_parseOptions $args

        # send ICL to tool and get tool response
        set iclRtn [ drivers::_issueICL ]

        register::postExists "synopsys::drivers" $iclRtn [list $args]

        if { [info exists drivers::Var(Nowarn)] } {
            set warnMsg ""
        } else {
            set warnMsg $synUtils::Code(msg)  ;# may be empty
        }

        if { $synUtils::Rtn(result) != "" } {
            set verbose "0"
            if { [ info exists drivers::Var(Verbose) ] } { set verbose "1" }
            set iclRtn [ drivers::_formatOutput $verbose $synUtils::Rtn(result) ]
            if { $warnMsg != "" } {
                append iclRtn "\n\n$warnMsg"
            }
        } else {
            set iclRtn $warnMsg
        }

        return $iclRtn
    }

    proc dve_drivers_format { verbose iclStr } {
        return [ drivers::_formatOutput $verbose $iclStr ]
    }
}


;# -----------------------------------------------------------
;#  Drivers namespace
;# -----------------------------------------------------------

namespace eval drivers {

    variable Var          ;# array containing args from cmd line
    variable _ICL         ;# store ICL with command options

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                drivers      _icl_driversGet \
            }

    # debug variables
    variable _drTrace 0
}


;# -----------------------------------------------------------
;#  Drivers initialization routines
;# -----------------------------------------------------------
proc drivers::_init { } {

}

namespace eval drivers { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Drivers procedures
;# -----------------------------------------------------------
proc drivers::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""

    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -f* {
                if { ![synUtils::matches "-full" $flag]} { set type Ofull; break}
                set Var(Full) 1
            }
            -n* {
                ;# no warning messages are written
                if { ![synUtils::matches "-nowarn" $flag]} { set type format; break}
                set Var(Nowarn) 1
            }
            -v* {
                ;# verbose / full one flag is used in any flow: reuse flag
                if { ![synUtils::matches "-verbose" $flag]} { set type format; break}
                set Var(Verbose) 1
            }
            -l* {
                ;# local one flag is used in any flow: reuse flag
                if { ![synUtils::matches "-local" $flag]} { set type Local; break}
                set Var(Local) 1
            }
            -s* {
                ;# stopatcell one flag is used in any flow: reuse flag
                if { [synUtils::matches "-stopatcell" $flag]} {
                    set Var(StopAtCell) 1;
                    continue
                }
                if { [synUtils::matches "-stopatlib" $flag]} {
                    set Var(StopAtLib) 1;
                    continue
                }
                #; trigger error
                set type format; break
            }
            -* {
                set type Info; break
            }
            default {
                ;# only support a single nid at a time
                if { [info exists Var(Nid)] } {
                    ;#Only a single nested ID supported at this time
                    return -code error [synUtils::ucliMsgReport UCLI-113 drivers]
                }

                set Var(Nid) $flag

            }
        }
    }


    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag drivers]
    }

    return
}


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc drivers::_issueICL { } {
    global env
    variable Var
    variable _drTrace

    set full ""
    set local ""
    set verbose ""
    set stopatcell ""
    set stopatlib ""

    if { [ info exists Var(Full) ] } { set full "full" }
    if { [ info exists Var(Verbose) ] } { set verbose "verbose" }
    if { [ info exists Var(StopAtCell) ] } { set stopatcell "stopatcell" }
    if { [ info exists Var(StopAtLib) ] } { set stopatlib "stopatlib" }
    if { [ info exists Var(Local) ] } { set local "local" }

    if { ! [ info exists Var(Nid)] } {
        return -code error [synUtils::ucliMsgReport UCLI-068 drivers drivers]
    }

    ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
    set nid [ucliGUI::checkPPDesignator $Var(Nid)]
    set scope  [synEnv::getValue scope ]
    set frame  [synEnv::getValue frame ]
    set thread [synEnv::getValue thread ]

    set rtn [ synUtils::sendTool2 _icl_driversGet \
            $nid $scope $frame $thread $local $verbose $full $stopatcell $stopatlib]
    return $rtn
}


;#
;# Format the output in a user readable form
;#
;#   ResolvedValue ObjectType FullObjectName
;#      ContributedValue ContributorType FullObjectName
;#         DefName FileName LineNo CharPos srcText
;#
proc drivers::_formatOutput { verbose_flag iclRtn } {
    global env
    variable Var
    variable _drTrace

    set outStr ""

    ;# puts "drivers::_formatOutput:   iclRtn = $iclRtn"
    ;# if { $verbose_flag == "1" } { set verbose "verbose" }
    ;# if {[info exists env(VCS_OLD_DRIVER)]==0} {set verbose "verbose"}

    set iclRtn [string trimright $iclRtn]
    set result [split $iclRtn \n]
    set end [llength $result]
    set n -1

    while { 1 } {
        set resValue [lindex $result [incr n]]
        set type     [lindex $result [incr n]]
        if { $type == "" } { break }
        set objName  [list [lindex $result [incr n]]]

        if { $_drTrace } {
            puts "resValue = '$resValue'"
            puts "type = '$type'"
            puts "objName = '$objName'"
        }

        append outStr "$resValue - $type $objName\n"
        while { 1 } {
            if { ! [ info exists Var(OldFormat) ] &&
                [info exists env(VCS_OLD_DRIVER)]==0}  {
                set contribVal  [lindex $result [incr n]]
                if { $contribVal == "<e-n-d!>" } { break }
                set fullObjName [list [lindex $result [incr n]]]

                set file    [lindex $result [incr n]]
                set line    [lindex $result [incr n]]
                set charPos [lindex $result [incr n]]

                if { $_drTrace } {
                    puts "contribVal = '$contribVal'"
                    puts "fullObjName = '$fullObjName'"
                    puts "file = '$file'"
                    puts "line = '$line'"
                }

                if { $verbose_flag == "1" && $fullObjName != "Signal" } {
                    set text [listing::showLines $file $line -1]
                    append outStr "    $contribVal $fullObjName $file $text\n"
                } else {
                    append outStr "    $contribVal $fullObjName $file $line\n"
                }

                if { $_drTrace } {
                    puts "outStr =\n$outStr"
                }
            } else {
                set contribVal  [lindex $result [incr n]]
                if { $contribVal == "<e-n-d!>" } { break }
                set typeContrib [lindex $result [incr n]]
                if { $typeContrib == "Signal" } {
                    set fullObjName [lindex $result [incr n]]
                    set defName [lindex $result [incr n]]
                } else {
                    set fullObjName [list [lindex $result [incr n]]]
                    set defName [list [lindex $result [incr n]]]
                }
                set file    [lindex $result [incr n]]
                if { $file == "<e-n-d!>" } {
                    if { $_drTrace } {
                        puts "contribVal = '$contribVal'"
                        puts "typeContrib = '$typeContrib'"
                        puts "fullObjName = '$fullObjName'"
                        puts "defName = '$defName'"
                    }
                    append outStr "    $contribVal - $typeContrib $fullObjName $defName\n"
                    if { $_drTrace } {
                        puts "outStr =\n$outStr"
                    }
                    continue;
                }
                set line    [lindex $result [incr n]]
                set charPos [lindex $result [incr n]]

                if { $_drTrace } {
                    puts "contribVal = '$contribVal'"
                    puts "typeContrib = '$typeContrib'"
                    puts "fullObjName = '$fullObjName'"
                    puts "defName = '$defName'"
                    puts "file = '$file'"
                    puts "line = '$line'"
                    puts "charPos = '$charPos'"
                }

                set text [listing::showLines $file $line -1]

                append outStr "    $contribVal - $typeContrib $fullObjName\n"
                append outStr "        $defName  $file  $text\n"

                if { $_drTrace } {
                    puts "outStr =\n$outStr"
                }
            }
        }
    }

    return [string trimright $outStr]
}


#-----------------------------------------------------------------
#  Man/help for 'drivers'
#-----------------------------------------------------------------

helpdoc set {synopsys::drivers} {
    brief    [drivers::_manDriversText]
    usage    [drivers::_manDriversUsage]
    examples [drivers::_manDriversExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: drivers::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'local' gives local description
;#       'verbose' gives more lengthy/wordy description
;#       'stopatcell' gives stopatcell description
;#       'stopatlib' gives stopatlib description
proc drivers::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manDriversText ] }
        info { append msg [_manDriversInfo ] }
        full { append msg [_manDriversFull ] }
        local { append msg [_manDriversLocal ] }
        verbose { append msg [_manDriversVerbose ] }
        nowarn { append msg [_manDriversNowarn ] }
        stopatcell { append msg [_manDriversStopAtCell ] }
        stopatlib { append msg [_manDriversStopAtLib ] }
        examples { append msg [_manDriversExamples ] }
        default { append msg [_manDriversInfo] }
    }
    return $msg
}

proc drivers::_manDriversText { } {
    return "Obtain driver information for a signal/variable"
}

;#
;#  Return the valid options for the command '-info'
;#
proc drivers::_manDriversInfo { } {
    set msg "[_manDriversText]\n"
    append msg "usage: \n"
    append msg "[_manDriversUsage]\n"
    return [string trimright $msg]
}

proc drivers::_manDriversUsage { } {
    append msg "    drivers <nid>       ;# [string tolower [_manDriversText]]\n"
    append msg "        where 'nid' is a nested identifier (hierarchical path name)\n"
    global env
    if {[info exists env(VCS_OLD_DRIVER)]==1} {
        append msg [_manDriversOfull]
    } else {
        append msg [_manDriversVerbose]
        append msg [_manDriversLocal]
    }
    append msg [_manDriversStopAtCell]
    append msg [_manDriversStopAtLib]
    append msg [_manDriversNowarn]
    return [string trimright $msg]
}


;#
;#  Full help for drivers (help -full drivers)
;#
proc drivers::_manDriversFull {} {
    set msg "[_manDriversInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manDriversExamples]"
    return $msg
}


;#
;#  Man for 'drivers -full <nid>'
;#
proc drivers::_manDriversOfull {} {
    set msg "    drivers <nid> -full ;# request more detailed driver information\n"
    append msg "        where 'full' is specified to request full drivers information\n"
    return $msg
}

;#
;#  Man for 'drivers -verbose'
;#
proc drivers::_manDriversVerbose {} {
    set msg "    drivers <nid> -verbose ;# Obtain complete filename for drivers\n"
    return $msg
}

;#
;#  Man for 'drivers -nowarn'
;#
proc drivers::_manDriversNowarn {} {
    set msg "    drivers <nid> -nowarn ;# Suppress warning messages\n"
    return $msg
}

;#
;#  Man for 'drivers -local'
;#
proc drivers::_manDriversLocal {} {
    set msg "    drivers <nid> -local ;# Obtain local drivers\n"
    return $msg
}

;#
;#  Man for 'drivers -stopatcell'
;#
proc drivers::_manDriversStopAtCell {} {
    set msg "    drivers <nid> -stopatcell ;# stop at cell define module\n"
    return $msg
}

proc drivers::_manDriversStopAtLib {} {
    set msg "    drivers <nid> -stopatlib ;# stop at library modules\n"
    return $msg
}

;#
;#  Drivers examples
;#
proc drivers::_manDriversExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "drivers wa\n"
    append msg "x - net top.t1.wa\n"
    append msg "    x top.t1.wa driversGet.v 104\n"

    # check if '-full' supported
    if { [synUtils::checkSupported full _ICL] } {
    }

    return $msg
}
