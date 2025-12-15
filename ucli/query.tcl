#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    query.tcl
#    Summary: GUI package to query cmds and options within a tool
#             called fom ucliGUI::query
#             For example:
#                 ucliGUI::query -cmd <name> -option <name> -tool <toolname>
#                 ucliGUI::query -cmd <name> -alloptions -tool <toolname>
#
#                 ucliGUI::query -cmd dump -option add -tool VCS
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide query 1.0

;#
;#  Extend the 'ucliGUI' package to support 'query'
;#
namespace eval ucliGUI {

    proc query { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "query" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        puts "query starting..."
        #  Ensure that a <nid> was specified
        if { $args == "" } {
            set msg "At least one argument expected to 'query'\n"
            append msg [ query::_manQuery ]
            return [ error $msg "" error ]
        }

        ;#register::preExists "ucliGUI::query" [list $args]

        # parse command and options
        eval query::_parseOptions $args

        # lookup request
        set rtn [ query::_lookup ]

        register::postExists "ucliGUI::query" $rtn [list $args]

        # no output to format
        return [ query::_formatOutput $rtn ]
    }
}


;# -----------------------------------------------------------
;#  Query namespace
;# -----------------------------------------------------------

namespace eval query {

    variable Var          ;# array containing args from cmd line

    # debug variables
    variable qrTrace 1
}


;# -----------------------------------------------------------
;#  Query procedures
;# -----------------------------------------------------------
proc query::_parseOptions { args } {
    variable qrTrace
    variable Var

    puts "q::_pO - args are '$args'"
    array unset Var
    set type ""

    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -a* {
                if { ![synUtils::matches "-alloptions" $flag]} {
                set type alloptions; break}
                set Var(AllOptions) 1
            }
            -c* {
                if { ![synUtils::matches "-cmd" $flag]} {
                set type command; break}
                incr idx; set Var(Cmd) [lindex $args $idx]
            }
            -o* {
                if { ![synUtils::matches "-options" $flag]} {
                set type options; break}
                incr idx; set Var(Options) [lindex $args $idx]
            }
            -t* {
                if { ![synUtils::matches "-tool" $flag]} {
                set type tool; break}
                incr idx; set Var(Tool) [lindex $args $idx]
            }
            -* {
                set type all; break
            }
            default {
                set type all; break
            }
        }
    }

    # test for errors
    if [ string length $type] {
        set usage [ _manQuery $type ]
        return -code error "unknown flag '$flag': should be\n$usage"
    }

    #  debug - show Var array
    if { $qrTrace } { puts "Var contains '[array get Var]'" }

    #  verify legal argument combinations
    return [ _verifyArgCombo ]
}


#
#  Test for illegal argument combinations
#
proc query::_verifyArgCombo { } {
    variable Var
    variable qrTrace

    if { [info exists Var(AllOptions)] && [info exists Var(Options)] } {
        set msg    "Illegal argument combination:\n"
        append msg "       '-alloptions' and 'options <name>' are not supported together\n"
        append msg [_manQueryOptions]
        return -code error $msg
    }

    #  if neither '-alloptions' or '-options' given; default to 'alloptions'
    if { ! ([info exists Var(AllOptions)] || [info exists Var(Options)]) } {
        set Var(AllOptions) 1
    }

    # Require: '-cmd <name>' must be given at the very least
    if { ! [ info exists Var(Cmd) ] } {
        set msg "A command name to query options must be specified"
        append msg [_manQueryOptions]
        return -code error $msg
    }

    # Check that a 'tool' was specified; if not verify that only
    # one tool running
    if { ! [info exists Var(Tool)] } {
        set tools [synUtils::getRunningToolNames]

        if { [llength $tools] == 0 } {
            set msg "Error: no tool running"
            return -code error $msg
        }
        ;# multiple tools running;
        if { [llength $tools] > 1 } {
            set msg "Error: multiple tools running; specify a single tool"
            return -code error $msg
        }
        ;# only one tool present, use that one
        set Var(Tool) $tools

    } else {
        ;# verify that only one tool specified
        if { [llength $Var(Tools)] > 1 } {
            set msg "Error: multiple tools specified; query limited to one"
            return -code error $msg
        }
    }
    if { $qrTrace } { puts "query tool '$Var(Tool)' for cmd '$Var(Cmd)'" }

    return
}


#
#  Lookup up the request
#
proc query::_lookup { } {
    variable Var

    #  return the list of all options supported by a tool
    #  for a particular tool
    if { [ info exists Var(AllOptions) ] } {
    }

    if { [ info exists Var(Option) ] } {
        set rtn [ cmdReg::isOptionSupported $Var(Option) $Var(Tool) ]
    }
}


;#
;#  Format the output in a user readable form
;#
proc query::_formatOutput { iclRtn } {
    variable qrTrace

    return $iclRtn
}
