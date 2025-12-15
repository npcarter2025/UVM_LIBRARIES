#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    get.tcl
#    Summary: Synopsys get package
#             Routines associated with getting a value for a variable
#             usage:
#                 synopsys::get <nid> [-radix <radix>] [-pretty] [-current]
#             For example:
#                 synopsys::get foo
#                 synopsys::get foo -radix [binary | octal | hex | decimal | symbolic]
#                 synopsys::get -pretty foo
#                 synopsys::get -current foo
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide get 1.0

;#
;#  Extend the 'synopsys' package to support 'get'
;#
namespace eval synopsys {

    proc get { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "get" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        #  Ensure that a <nid> was specified
        if { $args == "" } {
            return -code error [synUtils::ucliMsgReport UCLI-021 get get]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::get]
        }

        register::preExists "synopsys::get" [list $args]

        # parse command and options
        eval get::_parseOptions $args

        # send ICL to the tool and get a tool response
        set iclRtn [ get::_issueICL ]
        set iclRtn1 $iclRtn

        # Fix DID#9000342637: to avoid argument with ">" being treated as redirection
        # operator when calling procedure register::postExists, replace it with
        # "\\062". In register::postExists, revert it back.
        set iclRtn1 [ string map {">" "\\062"} $iclRtn1 ]

        register::postExists "synopsys::get" $iclRtn1 [list $args]

        # format output
        return [ get::_formatOutput $iclRtn ]
    }

}  ;# end of namespace


;# -----------------------------------------------------------
;#  Get namespace
;# -----------------------------------------------------------

namespace eval get {

    variable Var          ;# array containing args from cmd line
    variable Radix        ;# array containing valid radix
    variable _ICL         ;# store ICL with command options

    set Radix { binary decimal octal hexadecimal symbolic }

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                get      _icl_valueGet \
                format   _icl_valueGetPretty \
            }

    # debug variables
    variable _gtTrace    0
}

;# -----------------------------------------------------------
;#  Get initialization routines
;# -----------------------------------------------------------
proc get::_init { } { }

namespace eval get { _init }   ;# force initial settings



;# -----------------------------------------------------------
;#  Get procedures
;# -----------------------------------------------------------


;#
;#  Parse the arguments to 'synopsys::get'
;#  Store the information in the 'Var' array
;#
proc get::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""

    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        if { $flag == "-tool_first" || $flag == "-tool" ||
            $flag == "-cbug_first" || $flag == "-cbug" } {
            set Var(Order) $flag
        } else {
            switch -glob -- $flag {
                -r* {
                    if { ![synUtils::matches "-radix" $flag]} {
                    set type Info; break }
                    incr idx; set Var(Radix) [lindex $args $idx]
                }
                ;# internal-use-only: used for reverse debug
                -co* {
                    # Internal option used by reverse debug (reverse::getValueChangeInfo command).
                    # For containers return their size only (not complete value), e.g.:
                    # "(size: 10000)".
                    if { ![synUtils::matches "-container_size" $flag]} {
                        set type Info
                        break 
                    }
                    set Var(ContainerSize) "1"
                }
                -cu* {
                    if {![synUtils::matches "-current" $flag]} {
                        set type Current
                        break
                    }
                    set Var(Current) "1"
                }
                -p* {
                    ;# not supported at this time
                    if { ![synUtils::matches "-pretty" $flag]} {
                    set type Format; break}
                    set Var(Format) "pretty"
                }
                -* {
                    set type Info; break
                }
                default {
                    if { [info exists Var(Nid)] } {
                        return -code error [synUtils::ucliMsgReport UCLI-067 get get]
                    }
                    set Var(Nid) $flag
                }
            }
        }
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag get]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo ]
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc get::_verifyArgCombo {} {
    variable Var

    ;#  a nid must have been passed in
    if { ! [info exists Var(Nid)] } {
        return -code error [synUtils::ucliMsgReport UCLI-068 get get]
    }

    # 'get -radix [ binary | octal | hexadecimal | decimal symbolic ]'
    if { [info exists Var(Radix)] } {
        set radix [ _isLegalRadix $Var(Radix) ]
    }

    return
}


;#
;#  check that a valid radix was specified
;#
proc get::_isLegalRadix { radixIn } {
    variable Radix
    variable Var

    set radixIn [ string tolower $radixIn ]
    set radixFull [ _matchRadix $radixIn ]  ;# expand text

    set Var(Radix) $radixFull   ;# store away full option for ICL
    return
}


;#
;#  Match the string passed in the list of valid radix.
;#  If a match found return the full radix text
;#  else return an error
;#
proc get::_matchRadix { radixGiven } {
    variable Radix

    foreach legalRadix $Radix {
        if { [synUtils::matches $legalRadix $radixGiven] } {
            return $legalRadix
        }
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 "-radix" $radixGiven "'binary or decimal or octal or hexadecimal or symbolic'" get]
}


;#
;#  Issue the correct ICL command given teh arguments specified
;#
proc get::_issueICL { } {
    variable Var
    variable _gtTrace

    # get default 'radix' set using 'config -rad <radix>'
    if { [catch { config::getEntry radix } radix] } { set radix "symbolic" }

    # use the radix specified to this 'get' (if one exists)
    if { [ info exists Var(Radix) ] } { set radix $Var(Radix) }

    ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
    set nid [ucliGUI::checkPPDesignator $Var(Nid)]
    set scope [ synEnv::getValue scope ]
    set frame [ synEnv::getValue frame ]
    set thread [ synEnv::getValue thread ]

    set containerSize 0 
    if { [ info exists Var(ContainerSize) ] } {
        set containerSize 1
    }
    set flow 0
    if { [info exists Var(Current) ] } {
        set flow 1
    }

    if { [ info exists Var(Format) ] } {
        set iclRtn [ synUtils::sendTool _icl_valueGetPretty $option ]
        return [ _formatOutputPretty $iclRtn ]
    } else {
        if { [ info exists Var(Order) ] } {
            set iclRtn [ synUtils::sendTool2 $Var(Order) _icl_valueGet \
                    $nid $scope $frame $thread $radix $containerSize $flow]
        } else {
            set iclRtn [ synUtils::sendTool2 _icl_valueGet \
                    $nid $scope $frame $thread $radix $containerSize $flow]
        }
    }

    return $iclRtn
}

;#
;#  Format the output
;#
proc get::_formatOutput { iclRtn } {

    # check for error and return 'nice' message
    ;#        if {$iclRtn==""} { return [list $iclRtn] }

    return $iclRtn
}


;#
;#  Format the 'pretty' output
;#
proc get::_formatOutputPretty { iclRtn } {
    variable Var

    # check for error and return 'nice' message

    set rtn ""   ;# a fresh string

    foreach i $iclRtn {
        if { [llength $i] > 1} {
            foreach {index value foo} $i {
                append rtn "$Var(Nid)$index = $value\n"
            }
        } else {
            append rtn "$Var(Nid) = $i\n"
        }
    }

    return [string trimright $rtn]
}



;#-------------------------------------------------------------------
;#  Man/help for 'get'
;#-------------------------------------------------------------------

helpdoc set {synopsys::get} {
    brief    [get::_manGetText]
    usage    [get::_manGetUsage]
    examples [get::_manGetExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: get::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc get::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manGetText ] }
        info { append msg [_manGetInfo ] }
        full { append msg [_manGetFull ] }
        examples { append msg [_manGetExamples ] }
        default { append msg [_manGetInfo] }
    }
    return $msg
}

proc get::_manGetText { } {
    return "Obtain the value of a signal/variable"
}

;#
;#  Return the valid options for the command '-info'
;#
proc get::_manGetInfo { } {
    set msg "[_manGetText]\n"
    append msg "usage: \n"
    append msg [_manGetUsage]
    return [string trim $msg]
}

proc get::_manGetUsage { } {
    append msg "    get <nid> \[-radix <radix>\] \[ -tool_first | -tool | -cbug_first | -cbug \] \[-current\]\n"
    append msg "        where <nid> is a nested identifier (hierarchical path name)\n"
    append msg "              <radix> is one of  \[ binary | decimal | octal | hexadecimal | symbolic \] \n"
    append msg "              -current only works for AMS node when get current(default voltage) value"
    append msg [_manGetFormat]
    return [string trimright $msg]
}

;#
;#  Full help for get (help -full get)
;#
proc get::_manGetFull {} {
    set msg "[_manGetInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manGetExamples]"
    return $msg
}


;#
;#  Man for 'get -pretyy <nid>'
;#
proc get::_manGetFormat {} {
    variable _ICL

    if { ! [synUtils::checkSupported format _ICL] } { return }
    set msg "    get <nid> \[-pretty\] \n"
    append msg "        where 'pretty' results in nicely readable output format for arrays, classes and structures\n"
    return $msg
}


;#
;#  Get examples
;#
proc get::_manGetExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "get sample\n"
    append msg "x\n"
    append msg "$prompt" "get sample -radix binary\n"
    append msg "'bxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx\n"
    append msg "$prompt" "get sample -current\n"
    append msg "3.14"


    # check if '-pretty' supported
    if { [synUtils::checkSupported format _ICL] } {
    }

    return $msg
}
