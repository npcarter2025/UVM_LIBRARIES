#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    specman.tcl
#    Summary: Synopsys specman package
#             Routines associated with sending specman CLI commands
#                 to a Synopsys tool
#             For example:
#                 specman::specman <cmd> <args> // send an 'sn' command to tool
#                 specman::specman              // passed control to specman
#
#    Author:  Leigh Brady

package require Tcl 8.3
package require ucli

package provide specman 1.0

;# -----------------------------------------------------------
;#  Specman namespace
;# -----------------------------------------------------------


;#
;#  Create a 'specman' package
;#
namespace eval specman {
    # debug variables
    variable _spTrace 0
    variable _specmanMode 0
    variable _counter 0    ;# used to trigger first sn command
}


#  initialization proc
proc specman::_init {} {
    # add an alias for specman
    interp alias {} sn {} specman::specman

    return
}
namespace eval specman { _init }


proc specman::specman { args } {
    variable _spTrace
    variable _counter

    ;# set magic variable to keep specman from clashing with
    ;# ucli's stdin
    set ::env(SPECMAN_OUTPUT_TO_TTY) 1

    if { [ucliGUI::guiActive] } {
        set guiType "DVE"
    } else {
        set guiType "UCLI"
    }

    if { $args == "" } {
        set ucliCore::readStdoutNB 1
        puts "$guiType is transferring simulation control to the Specman UI."
    }

    # check setting of 'config endofsim'
    if { ! $_counter } { _setFinishAction }
    incr _counter

    register::preExists "specman::specman" [list $args]

    # no parsing of command line and options

    # send ICL to tool and get tool response
    set iclRtn [ eval specman::_issueICL $args ]

    register::postExists "specman::specman" $iclRtn [list $args]

    if { $args == "" } {
        set ucliCore::readStdoutNB 0
        puts "The Specman UI has returned simulation control to $guiType."
    }

    # format output
    return [ specman::_formatOutput $iclRtn ]
}


#  Test the setting for 'endofsim' in the synopsys::config array
#  if not set then set to 'noexit'
#
proc specman::_setFinishAction {} {
    variable _spTrace

    set state [synopsys::config endofsim]
    if {$state == "exit"} {
        if { [catch {synopsys::config -endofsim noexit} prob] } {
            if {$_spTrace} { puts "Catch triggered for 'config -endofsim' with '$prob'" }
        }
    }
    return
}

#
#  Send the individual specman command down to the tool
#  which then gets sent to specman.
#  Specman output is written to stdout.
#  The tool returns an ICL response if all went OK
#
proc specman::_issueICL { args } {
    variable _spTrace
    set iclRtn ""

    append  options "{sm} "
    foreach i $args {
        append options "{$i} "
        if {$_spTrace} { puts "s::_issueICL option now '$options'" }
    }
    set iclRtn [synUtils::sendTool _icl_sn $options]
    if { $_spTrace} { puts "s::_issueICL return with '$iclRtn'" }

    return $iclRtn
}


#
#  Send the specman ICL to the tool but don't wait for a response
#
proc specman::_sendSpecman { args } {
    variable _spTrace

    if {$_spTrace} { puts "S:_sS About to send '$args' to Specman" }
    if {$_spTrace} { ucliCore::_traceICL 1 }

    if [ catch { puts $ucliCore::subjob $args } result ] {
        return [ toolChannelVanished $ucliCore::subjob $result ]
    } else {
        if {$_spTrace} { puts "S::sS sent specman command to specman via tool" }
        if {$_spTrace} { puts "S::sS result is '$result'" }
    }

    # clear tool status and arrays
    synUtils::clearRtnArrays

    return
}


#
#  Place holder in case we need to massage the return value
#
proc specman::_formatOutput { rtn } {

    # change the prompt

    return $rtn
}

proc specman::getSpecmanMode {} {
    variable _specmanMode
    return [$_specmanMode]
}


#
#  NOT USED CURRENTLY
#
proc specman::unknown { args } {
    variable _spTrace

    if {$_spTrace} {
        puts "S::unknown called with '$args'"
        puts "specman::unknown args = '$args'"
        puts "specman::unknown cmd = '$cmd'"

        puts "ucliLoad::unknown specmanMode = '[ucliGUI::getSpecmanMode]'"
    }
    if {[getSpecmanMode]} {
        append newArgs "sn " $args
        if {$_spTrace} { puts "ucliLoad::unknown newArgs == '$newArgs'" }

        return [ evalAvistaCmd $args ]
    }
    return [::unknown $args]
}
