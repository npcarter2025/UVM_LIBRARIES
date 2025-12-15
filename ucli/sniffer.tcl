#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    sniffer.tcl
#    Summary: Synopsys sniffer package
#             Routines associated with the runtime create and stop of sniffer
#             For example:
#                    sniffer -create [label_name] 
#                    sniffer -stop 
#
#    NOTE: runtime create or stop sniffer
#
#    Author: Saurabh Jain

package require Tcl 8.3

package provide sniffer 1.0


;#
;#  Extend the 'synopsys' package to support 'sniffer'
;#
namespace eval synopsys {

    proc sniffer { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "sniffer" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::sniffer]
        }

        if { ![info exists synopsys::env(hasZebu)] } {
            return -code error [synUtils::ucliMsgReport UCLI-170 sniffer]
        }

        set argCount [ llength $args ]
        if { $argCount < 1 } {
            return -code error [synUtils::ucliMsgReport UCLI-080 one sniffer sniffer]
        }

        register::preExists "synopsys::sniffer" [list $args]

        # parse command and options
        eval sniffer::_parseOptions $args

        # send ICL to the tool and get a tool response
        set iclRtn [sniffer::_issueICL]
        register::postExists "synopsys::sniffer" $iclRtn [list $args]

        return $iclRtn
    }
}


;# -----------------------------------------------------------
;#  sniffer namespace
;# -----------------------------------------------------------

namespace eval sniffer {
    variable Var ;# array containning args from cmd line
    variable Action; # array containning action from cmd line

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { 
        create    _icl_simxlzebu_snifferCreateFrame
        stop     _icl_simxlzebu_snifferStop
    }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  sniffer initialization routines
;# -----------------------------------------------------------

proc sniffer::_init { } { }
namespace eval sniffer { 
    _init 
}   ;# force initial settings


;# -----------------------------------------------------------
;#  sniffer procedures
;# -----------------------------------------------------------
proc sniffer::_parseOptions { args } {
    variable Var
    variable Action

    array unset Var
    array unset Action

    set argCount [ llength $args ] 
    for { set idx  0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -at_speed {
                set Action(At_speed) 1
            }
            -auto_create {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag sniffer]
                }
                if ![regexp {^([0-9]+)([hms]?)$} $nxt tm t1 t2] {
                    return -code error [synUtils::ucliMsgReport UCLI-001 $flag $nxt {<seconds>s|<minutes>[m]|<hours>h} sniffer]
                }
                switch $t2 {
                    s {set Action(Auto_create) $t1}
                    h {set Action(Auto_create) [expr $t1*3600]}
                    default {set Action(Auto_create) [expr $t1*60]}
                }
                incr idx
            }
            -config {
                if [catch {synUtils::getNextArg $idx $argCount $args} Action(Config)] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag sniffer]
                }
                incr idx
                set noNxt [catch {synUtils::getNextArg $idx $argCount $args} nxt]
                if [_verifyConfigValue $Action(Config) $noNxt $nxt] {
                    incr idx
                }
            }
            -create {
                synUtils::ucliMsgReportWarn "UCLI-CMD-FLAG-DEP" \
                        "Flag '-create' of UCLI sniffer command" -start_frame
                if ![catch {synUtils::getNextArg $idx $argCount $args} Action(Create)] {
                    incr idx
                }
            }
            -dbs {
                set Var(Dbs) 1
            }
            -info {
                if ![catch {synUtils::getNextArg $idx $argCount $args} Action(Info)] {
                    incr idx
                }
            }
            -list {
                if ![catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    set Var(List) $nxt
                    incr idx
                }
                set Action(List) 1
            }
            -prefix {
                if [catch {synUtils::getNextArg $idx $argCount $args} Var(Prefix)] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag sniffer]
                }
                incr idx
            }
            #-runtime {
            #    if [catch {synUtils::getNextArg $idx $argCount $args} Var(Runtime)] {
            #        return -code error [synUtils::ucliMsgReport UCLI-079 $flag sniffer]
            #    }
            #    incr idx
            #}
            -start_frame {
                if ![catch {synUtils::getNextArg $idx $argCount $args} Action(Create)] {
                    incr idx
                }
            }
            -status {
                set Action(Status) 1
            }
            -stop {
                set Action(Stop) 1
            }
            default {
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag sniffer]
            }
        }
    }
    # verify legal argument combinations
    return [ _verifyArgCombo ]
}

proc sniffer::_verifyConfigValue {cfgName noNxt nxt} {
    variable Var
    switch $cfgName {
        keep_frames {
            if {$noNxt || ![string is integer $nxt] || $nxt < 0} {
                return -code error [synUtils::ucliMsgReport UCLI-001 "-config $cfgName" $nxt "integer >= 0" sniffer]
            }
            set Var(Config) $nxt
            return 1
        }
        output_record {
            if $noNxt {
                set Var(Config) 1
            } ;# else: TODO if it accepts opt value like on/off
            return 0
        }
        no_memory_copy {
            if $noNxt {
                set Var(Config) 0
            } ;# else: TODO if it accepts opt value like on/off
            return 0
        }
        save_state_at_stop {
            if $noNxt {
                set Var(Config) 1
            } ;# else: TODO if it accepts opt value like on/off
            return 0
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-001 "-config" $cfgName \
                "one of keep_frames, output_record, no_memory_copy, save_state_at_stop" sniffer]
        }
    }
}

proc sniffer::_verifyArgCombo {} {
    variable Var
    variable Action
    set varCount [array size Var]
    set actCount [array size Action]
    if { [ info exists Action(Create) ] } {
        if { $actCount == 1 && $varCount == 0 } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -start_frame sniffer]
    }
    if { [ info exists Action(Stop) ] } {
        if { $actCount == 1 && $varCount == 0 } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -stop sniffer]
    }
    if { [ info exists Action(Status) ] } {
        if { $actCount == 1 && $varCount == 0 } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -status sniffer]
    }
    if { [ info exists Action(Info) ] } {
        if { $actCount == 1 && $varCount == 0 } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -info sniffer]
    }
    if { [ info exists Action(At_speed) ] } {
        if { $actCount == 1 && $varCount == 0 } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -at_speed sniffer]
    }
    if { [ info exists Action(List) ] } {
        if { $actCount == 1 && ($varCount == 0 || ($varCount == 1 && \
            ([info exists Var(List)] || [info exists Var(Dbs)]))) } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -list sniffer]
    }
    if { [ info exists Action(Config) ] } {
        if { $actCount == 1 && ($varCount == 1 && \
            [info exists Var(Config)]) } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -config sniffer]
    }
    if { [ info exists Action(Auto_create) ] } {
        if { $actCount == 1 && ($varCount == 0 || ($varCount == 1 && \
            [info exists Var(Prefix)])) } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -config sniffer]
    }
    # $actCount must be 0 here, i.e. no Action(*)
    if { $varCount == 0 } return ;# no Var(*)
    if [info exists Var(Dbs)] {
        return -code error [synUtils::ucliMsgReport UCLI-005 -dbs -list sniffer]
    }
    if [info exists Var(Prefix)] {
        return -code error [synUtils::ucliMsgReport UCLI-005 -prefix -auto_create sniffer]
    }
}

proc sniffer::_issueICL { } {
    variable Var
    variable Action

    set rst ""
    if { [ info exists Action(Create) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_snifferCreateFrame $Action(Create)} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Action(Stop) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_snifferStop} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Action(Status) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_sniffer 0} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Action(Info) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_sniffer 1 $Action(Info)} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Action(List) ] } {
        if [info exists Var(Dbs)] {
            set arg1 1
            set arg2 ""
        } elseif [info exists Var(List)] {
            set arg1 2
            set arg2 $Var(List)
        } else {
            set arg1 0
            set arg2 ""
        }
        if [catch {synUtils::sendTool2 _icl_simxlzebu_sniffer 2 $arg1 $arg2} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Action(Config) ] } {
        switch $Action(Config) {
            keep_frames    {set arg1 0}
            output_record  {set arg1 1}
            no_memory_copy {set arg1 2}
            save_state_at_stop {set arg1 3}
        }
        if [catch {synUtils::sendTool2 _icl_simxlzebu_sniffer 3 $arg1 $Var(Config)} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Action(Auto_create) ] } {
        if [info exists Var(Prefix)] {
            set prf $Var(Prefix)
        } else {
            set prf ""
        }
        if [catch {synUtils::sendTool2 _icl_simxlzebu_sniffer 4 $Action(Auto_create) $prf} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Action(At_speed) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_sniffer 5} rst] {
            return -code error $rst
        }
        return $rst
    }
    # should not be here
    return $rst
}

;#-------------------------------------------------------------------
;#  Man/help for 'sniffer'
;#-------------------------------------------------------------------

helpdoc set {synopsys::sniffer} {
    brief    [sniffer::_manSnifferText]
    usage    [sniffer::_manSnifferUsage]
    options  { subst }
}

;#  Callable from outside
;#  usage: sniffer::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc sniffer::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manSnifferText ] }
        info { append msg [_manSnifferInfo ] }
        default { append msg [_manSnifferInfo] }
    }
    return $msg
}

proc sniffer::_manSnifferText { } {
    return "Create/stop the frame. This command is available in SimXL mode only"
}

;#
;#  Return the valid options for the command '-info'
;#
proc sniffer::_manSnifferInfo { } {
    set msg "sniffer\t\t"
    append msg "[_manSnifferText]\n"
    append msg "usage:\n"
    append msg "[_manSnifferUsage]\n"
    return [string trim $msg]
}

proc sniffer::_manSnifferUsage { } {
    append msg "[_manSnifferCreate] \n"
    append msg [_manSnifferAutoCreate]
    append msg [_manSnifferConfig]
    append msg [_manSnifferList]
    append msg [_manSnifferInfo]
    append msg [_manSnifferStatus]
    append msg [_manSnifferAtSpeed]
    append msg [_manSnifferStop]
}

proc sniffer::_manSnifferCreate { } {
    variable _ICL

    set msg "      sniffer -start_frame \[label_name\]"
    return $msg
}

proc sniffer::_manSnifferAutoCreate { } {
    set msg "      sniffer -auto_create \<minutes\>|\<seconds\>s|\<minutes\>m|\<hours\>h \[-prefix <prefix>\]\n"
    return $msg
}

proc sniffer::_manSnifferConfig { } {
    set msg "      sniffer -config keep_frames <num>\n"
    append msg "      sniffer -config no_memory_copy\n"
    append msg "      sniffer -config output_record\n"
    append msg "      sniffer -config save_state_at_stop\n"
    return $msg
}

proc sniffer::_manSnifferList { } {
    set msg "      sniffer -list \[-dbs | <db_name>\]\n"
    return $msg
}

proc sniffer::_manSnifferInfo { } {
    set msg "      sniffer -info \[name\]\n"
    return $msg
}

proc sniffer::_manSnifferStatus { } {
    set msg "      sniffer -status\n"
    return $msg
}

proc sniffer::_manSnifferAtSpeed { } {
    set msg "      sniffer -at_speed\n"
    return $msg
}

proc sniffer::_manSnifferStop { } {
    variable _ICL

    set msg "      sniffer -stop"
    return $msg
}
