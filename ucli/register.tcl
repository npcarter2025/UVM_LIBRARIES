#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    register.tcl
#    Summary: Synopsys UCLI Register Utility package
#             Registration utility routines used to
#             register pre and post commands
#             For example:
#                 register pre/post commands
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide register 1.0

namespace eval register {

    # package variables
    variable pre         ;# array containing installed pre actions
    variable post        ;# array containing installed post actions
    variable callback    ;# array containing installed 'stop' actions

    # debug variables
    variable reTrace        0
}


;#
;#  Register a 'pre' event for a particular command
;#  Arguments:
;#    command - the name of the UCLI command (e.g. 'synopsys::step')
;#    action  - the action to perform (e.g. procedure to call)
;#  Returns:
;#    return  - the entry number of the registered command (e.g. 1, 2...)
;#
;#  Each registered proc must accept an argument;
;#    'args' the original command arguments
;#  The registered command may choose to ignore the args
proc register::preCommandAdd { command action } {
    variable pre

    lappend pre($command) $action
    return [llength $pre($command)]
}


;#
;#  Register a 'post' event for a particular command
;#  Arguments:
;#    command - the name of the UCLI command (e.g. 'synopsys::step')
;#    action  - the action to perform (e.g. procedure to call)
;#  Returns:
;#    return  - the entry number of the registered command (e.g. 1, 2...)
;#
;#  Each registered proc must accept two arguments;
;#    'rtn' the return value of the 'command' and the
;#    'args' the original command arguments
;#  The registered command may choose to ignore the two args
;#
proc register::postCommandAdd { command action } {
    variable post

    lappend post($command) $action
    return [llength $post($command)]
}


#
#  See if any pre commands were registered
#  if yes then execute each one in turn.
#  Routine accepts
#    'command' - the UCLI command name (e.g. 'synopsys::step')
#    'args'    - the UCLI command arguments
#
proc register::preExists { command args } {
    variable pre
    variable reTrace

    set saveCmd [ string match "*synopsys::save*" $command ]
    set restoreCmd [ string match "*synopsys::restore*" $command ]
    set saveOrRestore [ expr $saveCmd || $restoreCmd ]

    if { [info exists pre($command)] } {
        if { $reTrace } {
        puts "re::preExists - pre($command) is '$pre($command)'" }
        foreach i $pre($command) {
            if { $reTrace } {
                puts "re::preExists - i is '$i'" 
            }
            uplevel #0 $i $args
        }
    }
    return
}


#
#  See if any 'post' commands were registered
#  if yes then execute each one in turn.
#  Routine accepts
#    'command' - the UCLI command name (e.g. 'synopsys::step')
#    'rtn'     - the UCLI return value
#    'args'    - the UCLI command arguments
#
proc register::postExists { command rtn args } {
    variable post
    variable reTrace

    set saveCmd [ string match "*synopsys::save*" $command ]
    set restoreCmd [ string match "*synopsys::restore*" $command ]
    set saveOrRestore [ expr $saveCmd || $restoreCmd ]

    # revert ">" back.
    set rtn [ string map {"\\062" ">"} $rtn ]

    if { [info exists post($command)] } {
        if { $reTrace } {
        puts "re::postExists - post($command) is '$post($command)'" }

        foreach i $post($command) {
            if { $reTrace } {
            puts "re::postExists - i is '$i'" }
            set cbugCmd [ string match "* cbug::*" $post($command) ]
            if { $ucliCore::nativeUcliMode == 1 && $cbugCmd == 1 && $saveOrRestore == 1 } { continue }
            uplevel #0  $i [list $rtn] $args
        }
    }
    return $rtn
}


#
#  Remove a pre command entry
#
proc register::removePreEntry { command entry } {
    variable pre
    variable reTrace

    if { [info exists pre($command) ] } {
        if { [llength $pre($command)] < $entry} {return}

        if {$reTrace} {
            puts "re::rPE -pre($command) starts as '$pre($command)'"
        }

        set index [expr $entry - 1]
        set startList [lrange $pre($command) 0 [expr $index - 1]]
        set endList [lrange $pre($command) [expr $index +1] end]
        set pre($command) [concat $startList $endList]

        if {$reTrace} {
            puts "re::rPE -pre($command) ends as '$pre($command)'"
        }
    }
    return
}


#
#  Remove a post command entry
#
proc register::removePostEntry { command entry } {
    variable post
    variable reTrace

    if { [info exists post($command) ] } {
        if { [llength $post($command)] < $entry} {return}

        if {$reTrace} {
            puts "re::rPE -post($command) starts as '$post($command)'"
        }

        set index [expr $entry - 1]
        set startList [lrange $post($command) 0 [expr $index - 1]]
        set endList [lrange $post($command) [expr $index + 1] end]
        set post($command) [concat $startList $endList]

        if {$reTrace} {
            puts "re::rPE -post($command) ends as '$post($command)'"
        }
    }
    return
}


;# --------------------------------------------------------------------
;#  Allow for commands to be executed when the tool stops with a
;#   particular 'type'
;#  routines to support this:
;#    - install for a particular stop type a routine to call
;#    - remove an installed routine for a particular stop type
;#    - execute the installed routine when the tools stops
;# --------------------------------------------------------------------

#
#  Register callback whenever tool stops for particular 'stop' reasons
#  'reason' is the type of 'stop' for example
#    'stop' 'finish' 'step' 'next' 'internal_intr' 'external_intr'  ...
#  'action' is the code to be executed
#  Return nothing  (installer must remember command installed)
#
proc register::installStopReasonCallback { reason action } {
    variable callback

    lappend callback($reason) $action
    return
}


#
#  Remove a registered command for a particular stop type
#
proc register::removeStopReasonCallback { reason action } {
    variable callback
    variable reTrace

    if { [info exists callback($reason) ] } {
        ;#set cmdList [array get callback $reason]
        set cmdList $callback($reason)
        set index [lsearch -exact $cmdList $action]

        if { $index < 0 } {
            if {$reTrace} {
            puts "r::rSRC Failed to find '$action' associated with '$reason'"}
            return
        }
        set startList [lrange $cmdList 0 [expr $index -1]]
        append startList " " [lrange $cmdList [expr $index + 1] end]
        set startList [string trimright $startList]
        set startList [string trimleft $startList]

        if {[string length $startList] == 0} {
            unset callback($reason)
        } else {
            set callback($reason) $startList
            if { $reTrace } {
            puts "r::rSRC 'callback($reson) now contains '$callback($reason)'"}
        }
    }
    return
}


#
#  Execute the installed routine
#    where
#      'reason' is the stop reason ('step' 'next' 'finish' 'stop'
#      'data' is any data associated with the 'stop' (e.g. stop id)
#
proc register::executeStopReasonCallback { reason data } {
    variable callback
    variable reTrace

    if { [info exists callback($reason)] } {
        if { $reTrace } {
        puts "re::eCallback - callback($reason) is '$callback($reason)'" }

        foreach cmd $callback($reason) {
            if { $reTrace } { puts "re::executeCallback - cmd is '$cmd'" }
            if {$cmd != ""} {uplevel #0  $cmd [list $data]}
        }
    }
    return
}
