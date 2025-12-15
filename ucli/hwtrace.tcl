#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    hwtrace.tcl
#    Summary: Synopsys hwtrace package
#             Routines associated with the runtime hardware trace
#             For example:
#                    hwtrace -create 
#                    hwtrace -stop 
#
#    NOTE: runtime hardware trace
#
#    Author: Guoying Jin

package require Tcl 8.3

package provide hwtrace 1.0


;#
;#  Extend the 'synopsys' package to support 'hwtrace'
;#
namespace eval synopsys {

    proc hwtrace { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "hwtrace" ]
        if {$validState != "OK"} {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::hwtrace]
        }

        if { ![info exists synopsys::env(hasZebu)] } {
            return -code error [synUtils::ucliMsgReport UCLI-170 hwtrace]
        }

        register::preExists "synopsys::hwtrace" [list $args]

        # parse command and options
        eval hwtrace::_parseOptions $args

        # send ICL to the tool and get a tool response
        set iclRtn [hwtrace::_issueICL]
        register::postExists "synopsys::hwtrace" $iclRtn [list $args]

        return $iclRtn
    }
}


;# -----------------------------------------------------------
;#  hwtrace namespace
;# -----------------------------------------------------------

namespace eval hwtrace {
    variable Var ;# array containning args from cmd line
    variable Action; # array containning action from cmd line
}

;# -----------------------------------------------------------
;#  hwtrace initialization routines
;# -----------------------------------------------------------

proc hwtrace::_init { } { }
namespace eval hwtrace { 
    _init 
}   ;# force initial settings


;# -----------------------------------------------------------
;#  hwtrace procedures
;# -----------------------------------------------------------
proc hwtrace::_parseOptions { args } {
    variable Var
    variable Action

    array unset Var
    array unset Action

    set argCount [ llength $args ] 
    for { set idx  0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -add_value_set {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag hwtrace]
                }
                incr idx; set Var(AddVS) $nxt
            }
            -capture_delta {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag hwtrace]
                }
                incr idx; set Var(CaptureDelta) $nxt
            }
            -close {
                set Action(Close) 1
            } 
            -count {
                if ![catch {synUtils::getNextArg $idx $argCount $args} Var(Count)] {
                    incr idx;
                }
            }
            -create {
                set Action(Create) 1
                if ![info exists Var(AddVS)] { set Var(AddVS) "" }
                if ![info exists Var(Sample)] { set Var(Sample) "" }
            }
            -dram {
                if ![catch {synUtils::getNextArg $idx $argCount $args} Var(Ufpfile)] {
                    incr idx;
                }
                set Action(Mode) 1
            }
            -id {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag hwtrace]
                }
                incr idx; set Var(Id) $nxt
            }
            -sample {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag hwtrace]
                }
                incr idx; set Var(Sample) $nxt; set Action(Sample) 1
            }
            -segSize {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag hwtrace]
                }
                incr idx; set Var(SegSize) $nxt
            }
            -size {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag hwtrace]
                }
                incr idx; set Var(Size) $nxt
            }
            -snapshot {
                set Action(Snapshot) 1
            }
            -stream {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag hwtrace]
                }
                incr idx; set Var(Ufpfile) $nxt; set Action(Mode) 0
            }
            -time {
                if ![catch {synUtils::getNextArg $idx $argCount $args} Var(Time)] {
                    incr idx;
                }
            }
            -upload {
                if ![catch {synUtils::getNextArg $idx $argCount $args} Var(Ufpfile)] {
                    incr idx;
                }
                set Action(Upload) 1
            }
            default {
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag hwtrace]
            }
        }
    }
    # verify legal argument combinations
    return [ _verifyArgCombo ]
}

proc hwtrace::_verifyArgCombo {} {
    variable Var
    variable Action
}

proc hwtrace::_issueICL { } {
    variable Var
    variable Action

    set rst ""
    if { [ info exists Action(Create) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_hwtrace 0 $Var(AddVS) $Var(Sample)} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Var(Ufpfile) ] } {
        if { [ info exists Action(Upload) ] } {
            if { [ info exists Var(Count) ] } {
                getWindowFromTo $Var(Count) from to
                set mode 1
            } elseif { [ info exists Var(Time) ] } {
                getWindowFromTo $Var(Time) from to
                set mode 2
            } else {
                set from ""
                set to ""
                set mode 0
            }
            if [catch {synUtils::sendTool2 _icl_simxlzebu_hwtrace 1 $Var(Ufpfile) $mode $from $to} rst] {
                return -code error $rst
            }
        } elseif { [ info exists Action(Mode) ] } {
            if [catch {synUtils::sendTool2 _icl_simxlzebu_hwtrace 1 $Var(Ufpfile) $Action(Mode)} rst] {
                return -code error $rst
            }
        }
        return $rst
    }
    if { [ info exists Action(Close) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_hwtrace 2} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Action(Snapshot) ] } {
        if { [ info exists Var(Size) ] } {
            set sz $Var(Size)
        } else {
            set sz ""
        }
        if { [ info exists Var(SegSize) ] } {
            set ssz $Var(SegSize)
        } else {
            set ssz ""
        }
        set cap ""
        if { [ info exists Var(CaptureDelta) ] } {
            if {$Var(CaptureDelta) == "off"} {
                set cap 0
            } elseif {$Var(CaptureDelta) == "on"} {
                set cap 1
            }
        }
        if { [ info exists Var(Id) ] } {
            if [catch {synUtils::sendTool2 _icl_simxlzebu_hwtrace 3 $Var(Id) $sz $ssz $cap} rst] {
                return -code error $rst
            }
        }
        return $rst
    }
    if { [ info exists Var(Id) ] } {
        if { [ info exists Var(AddVS) ] } {
            if [catch {synUtils::sendTool2 _icl_simxlzebu_hwtrace 4 $Var(Id) $Var(AddVS)} rst] {
                return -code error $rst
            }
        }
    }
    return $rst
}

proc hwtrace::getWindowFromTo { w f t } {
    upvar $f from
    upvar $t to
    set l [split $w :]
    set from [lindex $l 0]
    if [llength $l]>1 {
        set to [lindex $l 1]
    } else {
        set to ""
    }
}

;#-------------------------------------------------------------------
;#  Man/help for 'hwtrace'
;#-------------------------------------------------------------------

helpdoc set {synopsys::hwtrace} {
    brief    [hwtrace::_manHwtraceText]
    usage    [hwtrace::_manHwtraceUsage]
    options  { subst }
}

;#  Callable from outside
;#  usage: hwtrace::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc hwtrace::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manHwtraceText ] }
        info { append msg [_manHwtraceInfo ] }
        default { append msg [_manHwtraceInfo] }
    }
    return $msg
}

proc hwtrace::_manHwtraceText { } {
    return "Create/control hardware trace. This command is available in SimXL mode only"
}

;#
;#  Return the valid options for the command '-info'
;#
proc hwtrace::_manHwtraceInfo { } {
    set msg "hwtrace\t\t"
    append msg "[_manHwtraceText]\n"
    append msg "usage:\n"
    append msg "[_manHwtraceUsage]\n"
    return [string trim $msg]
}

proc hwtrace::_manHwtraceUsage { } {
    append msg "[_manHwtraceCreate] \n"
    append msg [_manHwtraceUpload]
}

proc hwtrace::_manHwtraceCreate { } {
    variable _ICL

    set msg "      hwtrace -create -add_value_set <value_set> \[-sample <sample_id>\]"
    return $msg
}

proc hwtrace::_manHwtraceUpload { } {
    variable _ICL

    set msg "      hwtrace -upload"
    return $msg
}
