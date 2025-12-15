#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    stack.tcl
#    Summary: Synopsys stack package
#             Routines associated with stack manipulation within the tool
#             For example:
#                 synopsys::stack                    // lists current stack
#                 synopsys::stack -up|down <number>  // move along stack
#                 synopsys::stack -active            // return to 'active' frame
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide stack 1.0

;#
;#  Extend the 'synopsys' package to support 'stack'
;#
namespace eval synopsys {

    proc stack { args } {
        variable env
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "stack" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::stack]
        }

        register::preExists "synopsys::stack" [list $args]

        # parse command and options
        eval stack::_parseOptions $args

        # send ICL to tool and get tool response
        set iclRtn [ stack::_issueICL ]

        register::postExists "synopsys::stack" $iclRtn [list $args]

        # format output
        return [ stack::_formatOutput $iclRtn ]
    }
}


;# -----------------------------------------------------------
;#  Stack namespace
;# -----------------------------------------------------------

namespace eval stack {

    variable Var          ;# array containing args from cmd line
    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL {  list    _icl_stackList  }

    # debug variables
    variable _stTrace 0
}

;# -----------------------------------------------------------
;#  Stack initialization routines
;# -----------------------------------------------------------
proc stack::_init { } { }

namespace eval stack { _init }   ;# force initial settings

;# -----------------------------------------------------------
;#  Stack procedures
;# -----------------------------------------------------------
proc stack::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""

    # no arguments to stack -- list stack frame


    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -a* {
                if { ![synUtils::matches "-active" $flag]} {set type Active; break}
                set Var(Active) [synEnv::getValue activeFrame]
            }
            -d* {
                if { ![synUtils::matches "-down" $flag]} {set type UpDown; break}
                # was a number specified? '-down <number>'
                if { $idx < [expr $argCount - 1] } {
                    # was an integer given? 'stack -down 2'
                    set next [ lindex $args [expr $idx + 1 ]]

                    ;# check that an integer was given
                    if { [ string is integer -strict $next ] } {
                        incr idx; set Var(DownStack) "$next"
                        ;#incr idx; set Var(UpStack) "+[lindex $args $idx]"
                    } else {
                        ;#Incorrect flag value
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-down" $next "a positive integer" stack]
                    }
                } else {
                    # no number; use default of '1'; '-down'
                    set Var(DownStack) 1
                }
            }
            -q* {
                # hidden option for internal usage by DVE.
                # NOTE:  To prevent that this option is mistaken for
                # a parameter to -up/-down, -quiet must be given
                # before -up/-down, or after the number, as in
                #     stack -quiet -up   [<N>]
                #     stack -quiet -down [<N>]
                #     stack -up <N>   -quiet
                #     stack -down <N> -quiet
                #
                if { ![synUtils::matches "-quiet" $flag]} {set type Quiet; break}
                set Var(Quiet) 1
            }
            -u* {
                if { ![synUtils::matches "-up" $flag]} {
                set type UpDown; break}

                # was a number specified? '-up <number>'
                if { $idx < [expr $argCount - 1] } {

                    # was an integer given? 'stack -up 2'
                    set next [ lindex $args [expr $idx + 1 ]]

                    ;# check that an integer was given
                    if { [ string is integer -strict $next ] } {
                        incr idx; set Var(UpStack) "$next"
                        ;#incr idx; set Var(UpStack) "+[lindex $args $idx]"
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-up" $next "a positive integer" stack]
                    }
                } else {
                    # no number; use default of '1'; '-up'
                    set Var(UpStack) "1"
                }
            }
            -* {
                set type Info; break
            }
            default {
                ;#incr idx; set Var(Stack) [lindex $args $idx]
                break
            }
        }
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag stack]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo ]
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc stack::_verifyArgCombo {} {
    variable Var

    # 'stack -active <number>' is illegal
    if { [info exists Var(Stack)] && [ info exists Var(Active)] } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-active" "stack id" stack]
    }

    # 'stack -up -down' is illegal
    if { [info exists Var(UpStack)] && [info exists Var(DownStack)] } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-up" "-down" stack]
    }

    # verify a valid number was given to move
    if {[info exists Var(UpStack)]}   {
        if {[ucliCore::cbugActivePoint]} {
            # for CBug we need to disable the stack checking here
            set Var(Move) $Var(UpStack)
        } else {
            set newIndex [expr [synEnv::getValue frame] - $Var(UpStack)]
            if { $newIndex < 0} {
                ;#Cannot move stack position
                return -code error [synUtils::ucliMsgReport UCLI-087 top]
            } else {
                set Var(Move) "- $Var(UpStack)"
            }
        }
    }

    if {[info exists Var(DownStack)]} {
        if {[ucliCore::cbugActivePoint]} {
            # for CBug we need to disable the stack checking here
            set Var(Move) $Var(DownStack)
        } else {
            set newIndex [expr [synEnv::getValue frame] + $Var(DownStack)]
            if { $newIndex > [synEnv::getValue activeFrame ]} {
                return -code error [synUtils::ucliMsgReport UCLI-087 bottom]
            } else {
                set Var(Move) "+ $Var(DownStack)"
            }
        }
    }

    # 'stack -active -up|down' is illegal
    if { [info exists Var(Active)] && [ info exists Var(Move)] } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-active" "-up/down" stack]
    }
    return
}


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc stack::_issueICL { } {
    variable Var
    variable _stTrace

    # reset the 'stack' to the 'activeStack'
    if {[info exists Var(Active)]} {
        synEnv::activeIsCurrent
        return $Var(Active)
    }

    # Move up/down the stack
    if {[info exists Var(Move)]} {
        if { [ucliCore::cbugActivePoint] } {
            # for CBug we need to do _icl_StackList -up|-down N
            if {[info exists Var(UpStack)]}   {
                set options "{-up} {$Var(UpStack)}"
            } else {
                set options "{-down} {$Var(DownStack)}"
            }
            set followActiveScope $config::FollowActiveScope
            set config::FollowActiveScope 0
            set iclRtn [ synUtils::sendTool -active _icl_stackList $options]
            set config::FollowActiveScope $followActiveScope
            if { ! [info exists Var(Quiet)] } {
                ucliCore::refreshSourceLocation 0
            }
            return $iclRtn
        } else {
            set frame [synEnv::getValue frame]
            if { $frame == "" } { set frame 0 }
            set newFrame [expr $frame $Var(Move)]

            set thread [synEnv::getValue thread]
            set options "{$thread}"
            set cmd "synUtils::sendTool -active _icl_stackList $options"
            if { [catch {synUtils::_evalHiddenCmd $cmd} rtn ] } {
                if {$_stTrace} {puts "Failed to execute hidden '$cmd'"}
                return -code error [synUtils::ucliMsgReport UCLI-087 extreme]
            } else {
                set str [_formatSingleOutput $newFrame $rtn]
                _updateCurrentInfo $newFrame $str
                return $newFrame
            }
        }

    }

    # get the list of current tool stacks
    set thread [synEnv::getValue thread]
    set options "{$thread}"
    set iclRtn [ synUtils::sendTool -active _icl_stackList $options]
    # CBug formatting is different
    if { [ucliCore::cbugActivePoint] } {
        set str [_formatCBugOutput $iclRtn]
        return $str
    } else {
        set str [_formatListOutput $iclRtn]
        return $str
    }
}


;#
;#  Format the output in a user readable form
;#
proc stack::_formatListOutput { iclRtn } {
    variable _stTrace

    ;# VERA bug - strip off extra braces {{ {id line file scope} {..} }}
    while { ([llength $iclRtn] == 1) &&
        [string equal -length 1 $iclRtn "\{"] &&
        [string equal -length 1 [string index $iclRtn end] "\}" ]} {
        set iclRtn [string range $iclRtn 1 end-1]
    }

    ;# The response string has the id, lineno, filename and scope
    ;# tokens each on separate lines.  There may be multiple groups
    ;# of these 4-line sequences.

    set str ""
    set result [split $iclRtn \n]
    set n -1
    while { 1 } {
        set id [lindex $result [incr n]]
        if { $id == "" } break  ;# end of list
        set line [lindex $result [incr n]]
        set file [lindex $result [incr n]]
        set scope [list [lindex $result [incr n]]]
        if { $_stTrace } {
            puts "id='$id' line='$line' file='$file' scope='$scope'"
        }
        append str "$id : -line $line -file $file -scope $scope\n"
    }
    return $str
}

;#
;#  Format CBug output in a user readable form
;#
proc stack::_formatCBugOutput { iclRtn } {
    if { [info exists ::env(CBUG_RAW_STACK)] } {
        return $iclRtn
    }

    set str ""
    foreach ele [split $iclRtn \n] {
        if { [ regexp "^(\[^:]*):" $ele match frame] } {
            if { ! [ regexp -- "-file (\[^ ]*)" $ele match file] } {
                set file "without-g.txt"
            }
            if { ! [ regexp -- "-line (\[^ ]*)" $ele match line] } {
                set line 1
            }
            if { ! [ regexp -- "-scope (\[^ ]*)" $ele match scope] } {
                set scope "<unknown>"
            }
            if { [ regexp "without-g.txt" $file match] } {
                append str "$frame: $scope\n"
            } else {
                append str "$frame: $scope ($file, line $line)\n"
            }
        }
    }
    return $str
}


;#
;#  Format the output to return a single entry
;#
proc stack::_formatSingleOutput { frame iclRtn } {
    variable _stTrace

    set raw [_formatListOutput $iclRtn]
    foreach ele [split $raw \n] {
        if { ! [ regexp "^(\[0-9\.]*)( : )" $ele match id] } {
            if {$_stTrace} {puts "failed to parse list correctly"}
            return
        }
        if {$_stTrace} {puts "match is '$match' id is '$id'"}

        # look for match on 'frame'
        if { [string equal $frame $id] } {
            return $ele
        }
    }
    return
}


#
#  Given a 'str' in the form
#   <id> : -line <nbr> -file <name> -scope <scope>
#  update the current info with these details
#
proc stack::_updateCurrentInfo { newFrame str } {
    variable _stTrace

    if {[string length $str] == 0} { return }

    set file ""; set line ""; set scope ""

    # get new current file
    set f_id [lsearch $str "\-file"]
    if { [expr $f_id >= 0] } {set file [lindex $str [expr $f_id + 1]] }

    # get new current line
    set l_id [lsearch $str "\-line"]
    if { [expr $l_id >= 0] } {set line [lindex $str [expr $l_id + 1]] }

    # get new current scope
    set s_id [lsearch $str "\-scope"]
    if { [expr $s_id >= 0] } {
        set scope [lindex $str [expr $s_id + 1]]
    }

    if { [string length $file] && [string length $line] && [string length $scope]} {
        if {$_stTrace} {puts "Updating file/line/scope with new stack pos" }
        synEnv::setValue file $file
        synEnv::setValue line $line
        synEnv::setValue scope $scope
        synEnv::setValue frame $newFrame
    }
    return
}


;#
;#  Format the output in a user readable form
;#
proc stack::_formatOutput { iclRtn } {
    return $iclRtn
}


#-----------------------------------------------------------------
#  Man/help for 'stack'
#-----------------------------------------------------------------

helpdoc set {synopsys::stack} {
    brief    [stack::_manStackText]
    usage    [stack::_manStackUsage]
    examples [stack::_manStackExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: stack::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc stack::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manStackText ] }
        info { append msg [_manStackInfo ] }
        full { append msg [_manStackFull ] }
        examples { append msg [_manStackExamples ] }
        default { append msg [_manStackInfo] }
    }
    return $msg
}

proc stack::_manStackText { } {
    return "Display thread information or move the call stack"
}

;#
;#  Return the valid options for the command '-info'
;#
proc stack::_manStackInfo { } {
    set msg "[_manStackText]\n"
    append msg "usage: \n"
    append msg "[_manStackUsage]\n"
    return [string trim $msg]
}

proc stack::_manStackUsage { } {
    append msg [_manStackList]
    append msg [_manStackActive]
    append msg [_manStackUpDown]
    return [string trimright $msg]
}


;#
;#  Full help for stack (help -full stack)
;#
proc stack::_manStackFull {} {
    set msg "[_manStackInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manStackExamples]"
    return $msg
}

;#
;#  Man for 'stack'
;#
proc stack::_manStackList {} {
    variable _ICL

    if { ! [synUtils::checkSupported list _ICL] } { return }
    set msg "    stack \n"
    append msg "            ;# list the current call stack information\n"
    return $msg
}

;#
;#  Man for 'stack -active'
;#
proc stack::_manStackActive {} {
    set msg "    stack -active \n"
    append msg "            ;# move the 'current' point to the 'active' point\n"
    append msg "            ;# within the tool\n"
    return $msg
}

;#
;#  Man for 'stack -up|down <id>'
;#
proc stack::_manStackUpDown {} {
    variable _ICL

    if { ! [synUtils::checkSupported list _ICL] } { return }
    set msg "    stack -up|down \[intnbr\]  ;# move the 'current' point up/down the stack frame\n"
    append msg "        where 'intnbr' is an integer number relative to the current stack point\n"
    return $msg
}


;#
;#  Stack examples
;#
proc stack::_manStackExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "stack \n"
    append msg "0 : -line 8 -file stack1.vr -scope P.P \n"
    append msg" 1 : -line 22 -file stack1.vr -scope P.hw_task \n"


    # check if '-list' supported
    if { [synUtils::checkSupported list  _ICL] } {
        ;# append msg "$prompt" "stack -up 1\n"
        ;# append msg "1\n"
    }
    append msg "$prompt" "stack -active \n"
    append msg "\n"

    return $msg
}



;#
;#  Man for 'stack -active'
;#
proc stack::_manStackActiveDep {} {
    set msg "usage: stack ?-active?\n"
    append msg "    set the 'stack' to the 'active' point within the tool\n"
    return $msg
}
