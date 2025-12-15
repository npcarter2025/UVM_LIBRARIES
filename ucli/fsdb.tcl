#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    fsdb.tcl
#    Summary: Synopsys fsdb package
#             Routines support the commands set of fsdb dumping
#             For example:
#                    fsdb <debussy-cmd>
#
#    NOTE: Evaluate the commands associated with fsdb dumping
#
#    Author: Jing Yao

package require Tcl 8.3

package provide fsdb 1.0

;#
;#  Extend the 'synopsys' package to support 'fsdb'
;#

namespace eval synopsys {

    proc fsdb { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "fsdb" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        # Ensure that a <debussy-cmd> was specified
        if { $args == "" } {
            append msg "[help synopsys::fsdb]\n"
            return -code error $msg
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::fsdb]
        }

        if { [ucliCore::isNativeUcliMode] == 0 && [synUtils::matches "on" [config::getEntry ckptfsdbcheck]] } {
            set numCheckpoints [llength [synopsys::checkpoint -tclList]]
            if { $numCheckpoints != 0 } {
                set errMsg "Checkpoints present in the design, fsdb command is not supported"
                return -code error $errMsg
            }
        }

    }
}

;# -----------------------------------------------------------
;#  Fsdb namespace
;# -----------------------------------------------------------

namespace eval fsdb {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    # array set _ICL { fsdb   _icl_fsdb }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  Fsdb initialization routines
;# -----------------------------------------------------------

proc fsdb::_init { } {

    if [catch {synopsys::alias fsdb synopsys::fsdb}] {
        interp alias {} fsdb {} synopsys::fsdb
    }

    ;# the same with the procs export by LoadFSDBDumpCmd in novas library.
    interp alias {} fsdbDumpvars {} fsdb::fsdb fsdbDumpvars
    interp alias {} fsdbDumpvarsES {} fsdb::fsdb fsdbDumpvarsES
    interp alias {} fsdbDumpMDA {} fsdb::fsdb fsdbDumpMDA
    interp alias {} fsdbDumpMDAByFile {} fsdb::fsdb fsdbDumpMDAByFile
    interp alias {} fsdbDumpSVA {} fsdb::fsdb fsdbDumpSVA
    interp alias {} fsdbDumpvarsByFile {} fsdb::fsdb fsdbDumpvarsByFile
    interp alias {} fsdbSuppress {} fsdb::fsdb fsdbSuppress
    interp alias {} fsdbDumpon {} fsdb::fsdb fsdbDumpon
    interp alias {} fsdbDumpoff {} fsdb::fsdb fsdbDumpoff
    interp alias {} fsdbSwitchDumpfile {} fsdb::fsdb fsdbSwitchDumpfile
    interp alias {} fsdbDumpfile {} fsdb::fsdb fsdbDumpfile
    interp alias {} fsdbAutoSwitchDumpfile {} fsdb::fsdb fsdbAutoSwitchDumpfile
    interp alias {} fsdbDumpFinish {} fsdb::fsdb fsdbDumpFinish
    interp alias {} fsdbDumpflush {} fsdb::fsdb fsdbDumpflush
    interp alias {} fsdbAddRuntimeSignal {} fsdb::fsdb fsdbAddRuntimeSignal
    interp alias {} fsdbDumpSC {} fsdb::fsdb fsdbDumpSC
    interp alias {} fsdbDumpvarsToFile {} fsdb::fsdb fsdbDumpvarsToFile
    interp alias {} fsdbDumplimit {} fsdb::fsdb fsdbDumplimit
    interp alias {} fsdbDisplay {} fsdb::fsdb fsdbDisplay
    interp alias {} fsdbDumpMem {} fsdb::fsdb fsdbDumpMem
    interp alias {} fsdbDumpMemNow {} fsdb::fsdb fsdbDumpMemNow
    interp alias {} fsdbDumpMemInScope {} fsdb::fsdb fsdbDumpMemInScope
    interp alias {} fsdbDumpMDANow {} fsdb::fsdb fsdbDumpMDANow
    interp alias {} fsdbDumpMDAOnChange {} fsdb::fsdb fsdbDumpMDAOnChange
    interp alias {} fsdbDumpMDAInScope {} fsdb::fsdb fsdbDumpMDAInScope
    interp alias {} fsdbDumpMemInFile {} fsdb::fsdb fsdbDumpMemInFile
    interp alias {} fsdbDumpPSL {} fsdb::fsdb fsdbDumpPSL
    interp alias {} fsdbDumpPSLon {} fsdb::fsdb fsdbDumpPSLon
    interp alias {} fsdbDumpPSLoff {} fsdb::fsdb fsdbDumpPSLoff
    interp alias {} fsdbDumpSVAon {} fsdb::fsdb fsdbDumpSVAon
    interp alias {} fsdbDumpSVAoff {} fsdb::fsdb fsdbDumpSVAoff
    interp alias {} fsdbDumpStrength {} fsdb::fsdb fsdbDumpStrength
    interp alias {} fsdbDumpSingle {} fsdb::fsdb fsdbDumpSingle
    interp alias {} fsdbDumpIO {} fsdb::fsdb fsdbDumpIO    
    interp alias {} fsdbDumpPattern {} fsdb::fsdb fsdbDumpPattern
    interp alias {} fsdbSubstituteHier {} fsdb::fsdb fsdbSubstituteHier
    interp alias {} fsdbDumpClassObject {} fsdb::fsdb fsdbDumpClassObject
    interp alias {} fsdbQueryInfo {} fsdb::fsdb fsdbQueryInfo
    interp alias {} ridbDump {} fsdb::fsdb ridbDump

    ;# install help page
    _help_init
}

proc fsdb::fsdb { args } {

    register::preExists "fsdb::fsdb" [list $args]

    ;# parse command and options
    ;# eval fsdb::_parseOptions $args
    synUtils::loadFSDBDumpCmd

    # send ICL to tool and get tool response
    set iclRtn [ eval fsdb::_parseOptions $args ]

    register::postExists "fsdb::fsdb" $iclRtn [list $args]

    return  $iclRtn
}

;# -----------------------------------------------------------
;#  Fsdb procedures
;# -----------------------------------------------------------

proc fsdb::_parseOptions { args } {

    set fsdb_cmd [ lindex $args 0 ]
    set argList ""
    set argCount [ llength $args ]

    if { [synUtils::matches "on" [config::getEntry ckptfsdbcheck]] && [checkpoint::anyCheckpointCreated] } {
        return -code error [synUtils::ucliMsgReport UCLI-CHECKPOINT-FSDB]
    }

    switch -glob -- $fsdb_cmd {

        fsdbDumpvars -
        fsdbDumpvarsES -
        fsdbDumpMDA -
        fsdbDumpMDAByFile -
        fsdbDumpSVA -
        fsdbDumpvarsByFile -
        fsdbSuppress -
        fsdbDumpon -
        fsdbDumpoff -
        fsdbSwitchDumpfile -
        fsdbDumpfile -
        fsdbAutoSwitchDumpfile -
        fsdbDumpFinish -
        fsdbDumpflush -
        fsdbAddRuntimeSignal -
        fsdbDumpSC -
        fsdbDumpvarsToFile -
        fsdbDumplimit -
        fsdbDisplay -
        fsdbDumpMem -
        fsdbDumpMemNow -
        fsdbDumpMemInScope -
        fsdbDumpMDANow -
        fsdbDumpMDAOnChange -
        fsdbDumpMDAInScope -
        fsdbDumpMemInFile -
        fsdbDumpPSL -
        fsdbDumpPSLon -
        fsdbDumpPSLoff -
        fsdbDumpSVAon -
        fsdbDumpSVAoff -
        fsdbDumpStrength -
        fsdbDumpSingle -
        fsdbDumpIO -
        fsdbDumpPattern -
        fsdbSubstituteHier -
        fsdbDumpClassObject -
        fsdbQueryInfo -
        ridbDump {
            append argList "mhpiUcli$fsdb_cmd "
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-FSDB-ERROR $fsdb_cmd "The command \'$fsdb_cmd\' is not supported."]
        }
    }
    for {set idx 1} {$idx < $argCount} {incr idx}  {
        set flag [lindex $args $idx]
        append argList "\{$flag\} "
    }
    set rtn [call $argList]
    return $rtn
}

;#-------------------------------------------------------------------
;#  Man/help for 'fsdb'
;#-------------------------------------------------------------------

proc fsdb::_help_init {} {
    helpdoc set {synopsys::fsdb} {
        brief [fsdb::_manFsdbText]
        usage {
            [string trim [fsdb::_manFsdbBase]]
                where <fsdbdump-cmd> is one of:
            [string trim [lsort [fsdb::_manFsdbCmd]]]
        }
        options subst
    }
}

;#  Callable from outside
;#  usage: fsdb::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc fsdb::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manFsdbText ] }
        info { append msg [_manFsdbInfo ] }
        default { append msg [_manFsdbInfo] }
    }
    return $msg
}

proc fsdb::_manFsdbText { } {
    return "Debussy FSDB Command Set for VCS(-MX) "
}

proc fsdb::_manFsdbCmd { } {

    set cmd "fsdbDumpFinish fsdbDumpMDANow fsdbDumpMemNow fsdbDumpSC fsdbDumpStrength fsdbDumpon"
    append cmd " fsdbSubstituteHier fsdbAddRuntimeSignal fsdbDumpIO fsdbDumpMDAOnChange fsdbDumpPSL fsdbDumpSVA"
    append cmd " fsdbDumpfile fsdbDumpvars fsdbSuppress fsdbAutoSwitchDumpfile fsdbDumpMDA fsdbDumpMem fsdbDumpPSLoff"
    append cmd " fsdbDumpSVAoff fsdbDumpflush fsdbDumpvarsByFile fsdbSwitchDumpfile fsdbDisplay fsdbDumpMDAByFile"
    append cmd " fsdbDumpMemInFile fsdbDumpPSLon fsdbDumpSVAon fsdbDumplimit fsdbDumpvarsES fsdbDumpClassObject"
    append cmd " fsdbDumpMDAInScope fsdbDumpMemInScope fsdbDumpPattern fsdbDumpSingle fsdbDumpoff fsdbDumpvarsToFile"

    return $cmd
}

;#
;#  Return the valid options for the command '-info'
;#
proc fsdb::_manFsdbInfo { } {
    set msg "[_manFsdbText]\n"
    append msg "[_manFsdbCmd]\n"
    append msg "Usage:\n"
    append msg "[_manFsdbBase]\n"
    return [string trim $msg]
}

proc fsdb::_manFsdbBase { } {

    set    msg "      <fsdbdump-cmd> \[options\] \[-help\] \n"
    return $msg
}

