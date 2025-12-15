#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    loads.tcl
#    Summary: Synopsys loads package
#             Routines associated with getting load information
#             For example:
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide loads 1.0

;#
;#  Extend the 'synopsys' package to support 'loads'
;#
namespace eval synopsys {

    proc loads { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "loads" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        if { $args == "" } {
            ;#At least one argument expected to 'loads'
            return -code error [synUtils::ucliMsgReport UCLI-080 one loads loads]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::loads]
        }

        register::preExists "synopsys::loads" [list $args]

        # parse command and options
        eval loads::_parseOptions $args

        # send ICL to the tool and get a tool response
        set iclRtn [ loads::_issueICL ]

        register::postExists "synopsys::loads" $iclRtn [list $args]

        if { [info exists loads::Var(Nowarn)] } {
            set warnMsg ""
        } else {
            set warnMsg $synUtils::Code(msg)  ;# may be empty
        }

        if { $synUtils::Rtn(result) != "" } {
            set verbose "0"
            if { [ info exists loads::Var(Verbose) ] } { set verbose "1" }
            set iclRtn [ loads::_formatOutput $verbose $synUtils::Rtn(result) ]
            if { $warnMsg != "" } {
                append iclRtn "\n\n$warnMsg"
            }
        } else {
            set iclRtn $warnMsg
        }

        return $iclRtn
    }

    proc dve_loads_format { verbose iclStr } {
        return [ loads::_formatOutput $verbose $iclStr ]
    }
}


;# -----------------------------------------------------------
;#  Loads namespace
;# -----------------------------------------------------------

namespace eval loads {

    variable Var          ;# array containing args from cmd line
    variable _ICL         ;# store ICL with command options

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                loads      _icl_loadsGet \
            }

    # debug variables
    variable _loTrace 0
}


;# -----------------------------------------------------------
;#  Loads initialization routines
;# -----------------------------------------------------------
proc loads::_init { } {

}

namespace eval loads { _init }   ;# force initial settings

;# -----------------------------------------------------------
;#  Loads procedures
;# -----------------------------------------------------------


;#
;#  Parse the arguments to 'synopsys::loads'
;#  Store the information in the 'Var' array
;#
proc loads::_parseOptions { args } {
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
                if { ![synUtils::matches "-nowarn" $flag]} { set type Overbose; break}
                set Var(Nowarn) 1
            }
            -v* {
                ;# verbose / full one flag is used in any flow : reuse flag
                if { ![synUtils::matches "-verbose" $flag]} { set type Overbose; break}
                set Var(Verbose) 1
            }
            -l* {
                ;# local one flag is used in any flow: reuse flag
                if { ![synUtils::matches "-local" $flag]} { set type Olocal; break}
                set Var(Local) 1
            }
            -s* {
                ;# stopatcell one flag is used in any flow: reuse flag
                if { [synUtils::matches "-stopatcell" $flag]} {
                set Var(StopAtCell) 1;  continue}
                if { [synUtils::matches "-stopatlib" $flag]} {
                set Var(StopAtLib) 1; continue}
                set type format; break
            }
            -* {
                set type Info; break
            }
            default {
                ;# only support a single nid at a time
                if { [info exists Var(Nid)] } {
                    ;#Only a single nested ID supported at this time
                    return -code error [synUtils::ucliMsgReport UCLI-113 loads]
                }

                set Var(Nid) $flag
            }
        }
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag loads]
    }

    return
}


;#
;#  Form the ICL to send to tool and send it along
;#
proc loads::_issueICL { } {
    variable Var

    set full ""
    set local ""
    set verbose ""
    set stopatcell ""
    set stopatlib ""

    if { [ info exists Var(Full) ] } { set full "full" }
    if { [ info exists Var(Local) ] } { set local "local" }
    if { [ info exists Var(Verbose) ] } { set verbose "verbose" }
    if { [ info exists Var(StopAtCell) ] } { set stopatcell "stopatcell" }
    if { [ info exists Var(StopAtLib) ] } { set stopatlib "stopatlib" }

    if { ! [ info exists Var(Nid) ] } {
        return -code error [synUtils::ucliMsgReport UCLI-068 loads loads]
    }

    ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
    set nid [ucliGUI::checkPPDesignator $Var(Nid)]
    set scope  [synEnv::getValue scope ]
    set frame  [synEnv::getValue frame ]
    set thread [synEnv::getValue thread ]

    set rtn [ synUtils::sendTool2 _icl_loadsGet \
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
proc loads::_formatOutput { verbose_flag iclRtn } {
    global env
    variable Var
    variable _loTrace

    set outStr ""

    ;#puts "iclRtn = $iclRtn"

    set iclRtn [string trimright $iclRtn]
    set result [split $iclRtn \n]
    set end [llength $result]
    set n -1

    while { 1 } {
        set resValue [lindex $result [incr n]]
        set type     [lindex $result [incr n]]
        if { $type == "" } { break }
        set objName  [list [lindex $result [incr n]]]

        if { $_loTrace } {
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

                if { $_loTrace } {
                    puts "contribVal = '$contribVal'"
                    puts "fullObjName = '$fullObjName'"
                    puts "file = '$file'"
                    puts "line = '$line'"
                }
                if { $verbose_flag == "1" } {
                    set text [listing::showLines $file $line 0]
                    append outStr "    $contribVal $fullObjName $file $text\n"
                } else {
                    append outStr "    $contribVal $fullObjName $file  $line\n"
                }
            } else {
                set contribVal  [lindex $result [incr n]]
                if { $contribVal == "<e-n-d!>" } { break }
                set typeContrib [lindex $result [incr n]]
                set fullObjName [list [lindex $result [incr n]]]

                set defName [list [lindex $result [incr n]]]
                set file    [lindex $result [incr n]]
                set line    [lindex $result [incr n]]
                set charPos [lindex $result [incr n]]

                set text [listing::showLines $file $line 0]

                if { $_loTrace } {
                    puts "contribVal = '$contribVal'"
                    puts "typeContrib = '$typeContrib'"
                    puts "fullObjName = '$fullObjName'"
                    puts "defName = '$defName'"
                    puts "file = '$file'"
                    puts "line = '$line'"
                    puts "charPos = '$charPos'"
                }

                append outStr "    $contribVal - $typeContrib $fullObjName\n"
                append outStr "        $defName  $file  $text\n"
            }
        }
    }

    return [string trimright $outStr]
}

#-----------------------------------------------------------------
#  Man/help for 'loads'
#-----------------------------------------------------------------

helpdoc set {synopsys::loads} {
    brief    [loads::_manLoadsText]
    usage    [loads::_manLoadsUsage]
    examples [loads::_manLoadsExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: loads::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'local' gives local description
;#       'verbose' gives more lengthy/wordy description
;#       'stopatcell' gives stopatcell description
;#       'stopatlib' gives stopatlib description
proc loads::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manLoadsText ] }
        info { append msg [_manLoadsInfo ] }
        full { append msg [_manLoadsFull ] }
        local { append msg [_manLoadsLocal ] }
        verbose { append msg [_manLoadsVerbose ] }
        nowarn { append msg [_manLoadsNowarn ] }
        stopatcell { append msg [_manLoadsStopAtCell ] }
        stopatlib { append msg [_manLoadsStopAtLib ] }
        examples { append msg [_manLoadsExamples ] }
        default { append msg [_manLoadsInfo] }
    }
    return $msg
}

proc loads::_manLoadsText { } {
    return "Obtain load information for a signal/variable"
}

;#
;#  Return the valid options for the command '-info'
;#
proc loads::_manLoadsInfo { } {
    set msg "[_manLoadsText]\n"
    append msg "usage: \n"
    append msg "[_manLoadsUsage]"
    return [string trim $msg]
}

proc loads::_manLoadsUsage { } {
    append msg "    loads <nid>       ;# [string tolower [_manLoadsText]]\n"
    append msg "        where 'nid' is a nested identifier (hierarchical path name)\n"
    global env
    if {[info exists env(VCS_OLD_DRIVER)]==1} {
        append msg [_manLoadsOfull]
    } else {
        append msg [_manLoadsVerbose]
        append msg [_manLoadsLocal]
    }
    append msg [_manLoadsStopAtCell]
    append msg [_manLoadsStopAtLib]
    append msg [_manLoadsNowarn]
    return [string trimright $msg]
}

;#
;#  Full help for loads (help -full loads)
;#
proc loads::_manLoadsFull {} {
    set msg "[_manLoadsInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manLoadsExamples]"
    return $msg
}


;#
;#  Man for 'loads -verbose <nid>'
;#
proc loads::_manLoadsVerbose {} {
    set msg "    loads <nid> -verbose ;# Obtain complete filename for loads\n"
    return $msg
}

;#
;#  Man for 'loads -nowarn'
;#
proc loads::_manLoadsNowarn {} {
    set msg "    loads <nid> -nowarn ;# Suppress warning messages\n"
    return $msg
}

;#
;#  Man for 'loads -full <nid>'
;#
proc loads::_manLoadsOfull {} {
    set msg "    loads <nid> -full ;# request more detailed load information\n"
    append msg "        where 'full' is specified to request full loads information\n"
    return $msg
}

;#
;#  Man for 'loads -local'
;#
proc loads::_manLoadsLocal {} {
    set msg "    loads <nid> -local ;# Obtain local loads\n"
    return $msg
}

;#
;#  Man for 'loads -stopatcell'
;#
proc loads::_manLoadsStopAtCell {} {
    set msg "    loads <nid> -stopatcell ;# stop at cell define module\n"
    return $msg
}

proc loads::_manLoadsStopAtLib {} {
    set msg "    loads <nid> -stopatlib ;# stop at library define module\n"
    return $msg
}
;#
;#  Loads examples
;#
proc loads::_manLoadsExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "loads wa\n"
    append msg "0 - net top.t1.wa\n"

    # check if '-full' supported
    if { [synUtils::checkSupported full _ICL] } {
    }

    return $msg
}
