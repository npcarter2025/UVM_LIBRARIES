#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    scope.tcl
#    Summary: Synopsys scope package
#             Routines associated with setting, getting, and moving
#             around the design.
#
#             For example:
#                 synopsys::scope               // return the current scope
#                 synopsys::scope <nid>         // move to scope specified
#                 synopsys::scope -up [int]     // move up the scope hierarchy
#                 synopsys::scope -active       // move to the active point
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide scope 1.0

;#
;#  Extend the 'synopsys' package to support 'scope'
;#
namespace eval synopsys {

    proc scope { args } {
        variable env
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "scope" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::scope]
        }

        #  Query the 'current' scope
        if { $args == "" } {
            # the env array contains the 'current' scope
            if {[string length $env(scope)] > 0} {
            return [synopsys::env scope] }

            # no 'current' scope in env array; query tool
            # shouldn't happen
            ;#return [ scope::_scopeGet ]
        }

        # translate "scope ../<more>" into "scope -up; scope <more>"
        if { [ string first {../} "$args"] == 0 } {
            synopsys::scope -up
            set dest [string range "$args" 3 end]
            return [synopsys::scope $dest]
        }
        # translate "scope .." into "scope -up"
        if { [ string equal {..} "$args"] } {
            set args "-up"
        }

        eval scope::_parseOptions $args

        set iclRtn [ scope::_issueICL ]
        return $iclRtn
        ;#return [ scope::_formatOutput $iclRtn ]
    }
}


;# -----------------------------------------------------------
;#  Scope namespace
;# -----------------------------------------------------------

namespace eval scope {

    variable Var       ;# array containingg args from command line
    variable _ICL      ;# store ICL with command options
    array set _ICL { up _icl_scopeUp }  ;# match cmd options with ICL

    # debug variables
    variable scTrace 0
}

;# -----------------------------------------------------------
;#  Scope initialization routines
;# -----------------------------------------------------------
proc scope::_init { } {


    ;#        # register the ICL/options
    ;#        set pkg "synopsys::scope"
    ;#        cmdReg::register $pkg _icl_scopeUp [list up]   ;# scope -up <int>
    ;#        ;# scope -active done locally
    ;#        ;#cmdReg::register $pkg _icl_scopeQuery [list NID]  ;# scope <nid>
}

namespace eval scope { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Scope manipulation routines
;# -----------------------------------------------------------


;# ======================
;# DEPRICATED
;# ======================
;#
;#  Query the tool for it's current scope
;#
proc scope::_scopeGet {} {
    variable scTrace

    set rtn [ synUtils::sendTool _icl_scopeGet ]
    return $rtn

}


;# ======================
;# DEPRICATED
;# ======================
;#
;#  Depricated
;#  Set the scope w/i the tool
;#
proc scope::_scopeSet { args } {

    ;# should really be arg (and let tcl deal with too many args
    if { [ llength $args ] > 1 } {
        ;#One argument expected
        return -code error [synUtils::ucliMsgReport UCLI-062 scope]
    }

    # Old ICL doen't match the document
    set rtn [ synUtils::sendTool2 _icl_scopeSet $args ]

    return $rtn

}

;# Note, scope command always need to work with interactive scope
;# Since synEnv::getValue scope would return PP scope in PP mode.
;# We will directly use synopsys::env to get scope
proc scope::_getSimScope { } {
    if { [info exists synopsys::env(scope)] } {
        return [synopsys::env scope]
    }
    return ""
}

;#
;#  Parse the command line arguments
;#
proc scope::_parseOptions { args } {
    variable Var

    # clear the elements of array 'Var'
    array unset Var
    set type ""

    set argCount [llength $args]
    for {set idx 0} {$idx < $argCount} {incr idx} {
        set flag [lindex $args $idx]

        switch -glob -- $flag {
            -a* {
                # option doesn't match '-active'
                if {![synUtils::matches "-active" $flag]} {
                set type Active; break }
                set Var(Active) [synEnv::getValue activeScope]
            }
            -u* {
                # option doesn't match '-up'
                if {![synUtils::matches "-up" $flag]} {set type Up; break}

                # was a number specified? '-up <number>'
                if { $idx < [expr $argCount - 1] } {

                    # was an integer given? ''scope -up 2'
                    set next [ lindex $args [ expr $idx + 1]]

                    if { [ string is integer -strict $next ] } {
                        incr idx; set Var(Up) $next
                    } else {
                        ;# illegal option type
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-up" $next "integer >= 0" scope]
                    }
                } else {
                    ;# no number; use default of '1'; '-up'
                    set Var(Up) 1
                }
            }
            -* { set type Info; break }
            default {
                # only one nid per scope request
                if {[info exists Var(Scope)]} {set type Basic; break}
                set Var(Scope) $flag
            }
        }
    }

    # test for errors
    if { [string length $type] } {
        ;#Unknown flag or misspelled flag
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag scope ]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo ]
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc scope::_verifyArgCombo {} {
    variable Var
    set msg ""

    if { ([info exists Var(Up)] && [info exists Var(Scope)]) } {
        ;#Illegal flag combination
        return -code error [synUtils::ucliMsgReport UCLI-004 "-up" "scope name" scope]
    }

    # can not specify '-active -up' together
    if { ([info exists Var(Up)] && [info exists Var(Active)]) } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-up" "-active" scope]
    }
    return
}


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc scope::_issueICL { } {
    variable Var

    set iclRtn ""

    ;# reset to the 'active' point
    if { [info exists Var(Active)] } {
        synEnv::activeIsCurrent
        return $Var(Active)
    }

    set scope  [scope::_getSimScope]
    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]

    if { [info exists Var(Up)] } {
        set iclRtn [ synUtils::sendTool2 _icl_scopeUp \
                $Var(Up) $scope $frame $thread ]
    }

    if { [info exists Var(Scope)] } {
        set iclRtn [ synUtils::sendTool2 _icl_scopeQuery \
                $Var(Scope) $scope $frame $thread ]
    }

    return [ scope::_formatOutput $iclRtn ]
}


;#
;#  Return the new/existing scope
;#
proc scope::_formatOutput { iclRtn } {

    ;# Iterate throught the list of name-value pairs and
    ;# update the synopsys::env array

    set iclRtn [string trim $iclRtn]

    foreach line [split $iclRtn \n] {
        if { [regexp {^([^\s]+) (.*)$} $line match name value] } {
            synEnv::setValue $name $value
        } else {
            return -code error "internal: bad scope result: $line"
        }
    }
    return [scope::_getSimScope]
}


#-----------------------------------------------------------------
#  Man/help for 'scope'
#-----------------------------------------------------------------

helpdoc set {synopsys::scope} {
    brief    [scope::_manScopeText]
    usage    [scope::_manScopeUsage]
    examples [scope::_manScopeExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: scope::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc scope::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manScopeText ] }
        info { append msg [_manScopeInfo ] }
        full { append msg [_manScopeFull ] }
        example { append msg [_manScopeExamples ] }
        default { append msg [_manScopeInfo] }
    }
    return $msg
}

proc scope::_manScopeText { } {
    return "Get or change the current scope"
}

;#
;#  Return the valid options for the command '-info'
;#
proc scope::_manScopeInfo { } {
    set msg "[_manScopeText]\n"
    append msg "usage: \n"
    append msg "[_manScopeUsage]\n"
    return [string trim $msg]
}

proc scope::_manScopeUsage { } {
    append msg "    scope                  ;# get the current scope\n"
    append msg [_manScopeBasic]
    append msg [_manScopeActive]
    append msg [_manScopeUp]
    return [string trimright $msg]
}

proc scope::_manScopeBasic {} {
    append msg "    scope \[nid\]            ;# change the current scope\n"
    append msg "        where <nid> is a nested identifier (hierarchical path name)\n"
    return $msg
}
proc scope::_manScopeActive {} {
    ;# no need to test is 'active' is supported done w/i UCLI
    append msg "    scope \[\-active\]        ;# change the current scope to the 'active' scope\n"
    return $msg
}

proc scope::_manScopeUp {} {
    variable _ICL

    # check if '-up' ICL is supported on tool side
    if { ! [synUtils::checkSupported up _ICL] } { return }

    append msg "    scope \[\-up \[integer\]\]  ;# move up one or N levels\n"
    return $msg
}


;#
;#  Full help for scope (help -full scope)
;#
proc scope::_manScopeFull {} {
    set msg "[_manScopeInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manScopeExamples]"
    return $msg
}

;#
;#  Scope examples
;#
proc scope::_manScopeExamples {} {
    set prompt [help::getPrompt]

    append msg "$prompt" "scope           ;# obtain the current scope\n"
    append msg "apex\n"
    append msg "$prompt" "scope topOfTop0 ;# change the current scope\n"
    append msg "apex.topOfTop0\n"
    append msg "$prompt" "scope -active   ;# move the current scope to the active point\n"
    append msg "apex.top0.fir_top1.fir_data0\n"

    if { [synUtils::checkSupported up _ICL] } {
        append msg "$prompt" "scope -up 2     ;# move up two levels in the hierarchy\n"
        append msg "apex.top0\n"
        append msg "$prompt" "scope -up       ;# climb one level up the hierarchy\n"
        append msg "apex\n"
    }
    return $msg
}
