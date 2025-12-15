#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    cmdReg.tcl
#    Summary: CoMmanD REGistration utility routines
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide cmdReg 1.0

namespace eval cmdReg {

    variable Cmd          ;# array containing cmd/options/icl

    variable crTrace 0    ;# turn on tracing of debug trace info
}


proc cmdReg::register { cmdName icl options } {
    variable Cmd
    variable crTrace

    ;#puts "cr::register '$cmdName' '$icl' '$options'"
    foreach i $options {
        lappend Cmd($cmdName,$i) $icl
        ;#set Cmd($cmdName,$i) $icl
    }

    if { $crTrace } { puts "cr::register '$cmdName' '[array get Cmd]'" }
}
