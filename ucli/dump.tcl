#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    dump.tcl
#    Summary: Synopsys UCLI dump command details
#
#    Author:  Leigh Brady

package require Tcl 8.3
package require ucliGUI
package require ucliCore
package require config

package provide dump 1.0


;#
;#  Extend the 'synopsys::' package to support 'dump' and 'fanin'
;#
namespace eval synopsys {
    proc dump { args } {
        if [info exists synopsys::env(tbOnly)] {
            return -code error [synUtils::ucliMsgReport SIMXL_TB_DUMP_ONLY]
        }
        if { $args == "" || [synUtils::matches "-help" $args] } {
            return [help synopsys::dump]
        }

        dump::unsetVarsUsed

        eval register::preExists "synopsys::dump" {$args}
        set rtn [ eval dump::dumpProcessing $args ]
        eval register::postExists "synopsys::dump" {$rtn} {$args}
        return $rtn
    }

    proc fanin { args } {

        if { $args == "" || [synUtils::matches "-help" $args] } {
            return [dump::help_fanin info]
        }

        set siglist {}
        set level 0
        set aggregates 0
        set filter 0
        set scope [list [synEnv::getValue scope]]
        set arglen [llength $args]
        set opts ""
        set listopt "-faninlist"

        for {set i 0} {$i < $arglen} {incr i} {
            set arg [lindex $args $i]
            if { [synUtils::matches "-dump" $arg] || [synUtils::matches "-list" $arg]} {
                if {[synUtils::matches "-dump" $arg]} {
                    set listopt "-dump"
                }
                if { [incr i] == $arglen } {
                    ;#flag combination incomplete
                    return -code error [synUtils::ucliMsgReport  UCLI-005  "-fanin" "-dump" dump]
                }
                ;# accept multiple -dump <sig> flags ... accumulate sigs
                set siglist [list [concat $siglist [lindex $args $i]]]

            } elseif { [synUtils::matches "-level" $arg] } {
                if { [incr i] == $arglen } {
                    ;#flag combination incomplete
                    return -code error [synUtils::ucliMsgReport  UCLI-005  "-fanin" "-level"  dump ]
                }
                ;# last -level specified wins
                set level [lindex $args $i]

            } elseif { [synUtils::matches "-scope" $arg] } {
                if { [incr i] == $arglen } {
                    return -code error [synUtils::ucliMsgReport  UCLI-005  "-fanin" "-scope"  dump ]
                }
                ;# last -scope specified wins
                set scope [list [lindex $args $i]]

            } elseif { [synUtils::matches "-fid" $arg] } {
                if { [incr i] == $arglen } {
                    ;#flag combination incomplete
                    return -code error [synUtils::ucliMsgReport  UCLI-005  "-fanin" "-fid"  dump ]
                }
                set opts "$opts -fid [list [lindex $args $i]]"

            } elseif { [synUtils::matches "-aggregates" $arg] } {
                set opts "$opts -aggregates"

            } elseif { [string match "-filter*" $arg] } {
                set opts "$opts -filter"

            } elseif { [string match "-showfilter" $arg] } {
                set opts "$opts -showfilter"

            } else {
                ;#illegal fanin flag combination
                return -code error [synUtils::ucliMsgReport  UCLI-014 ]
            }
        }

        if { $siglist == {} } {
            return -code error [synUtils::ucliMsgReport  UCLI-001   "-fanin" "" "scope/signal list" dump]
        }

        ;# The purpose of passing -fromFanin is for the dump proc to tell
        ;# weather itself is being called internally by fanin, or it
        ;# is the user that is directly calling 'dump -fanin' which
        ;# should be flagged as an error
        set iclRtn [eval synopsys::dump -fromFanin -fanin $siglist -depth $level -scope $scope $opts $listopt]
        return $iclRtn

    }

}


;# ------------------------------------------------------------
;#  Dump namespace
;# ------------------------------------------------------------

namespace eval dump {

    ;# package variables
    variable Var         ;# array containing arguments from cmd line
    variable _ICL        ;# store ICL with command options

    ;# Fill ICL supported  -- match cmd options with ICL
    array set _ICL {
        file      _icl_dumpFile
        delta     _icl_dumpDeltaCycle
        force_event _icl_dumpForceEvent
    }

    ;# outside package option parsing
    variable varsUsed    ;# array indicates recognized options
    variable varsArgs    ;# specify the number of args for outside option 0/1

    variable fileID      ;# array storing next 'file_index' available
    ;# for a particular type (VPD 0)
    variable fidToType   ;# array containing key of 'fileID' return 'type'

    variable openFiles   ;# name/value list of FID/filenames (VPD0 dump.vpd)
    variable dumpIndex   ;# given a index return signal/scope list
    variable fidToMsv    ;# fid/value list of FID/(dump msv on or off) (FSDB0 on), used only for dump fsdb
    variable zebuFid     ;# UCLI dump fid to zebu real fid (returned by zebu api)
    variable ztdb2fsdb   ;# ztdb fid to its corresponding fsdb fid
    variable ztdbOriginalType ;# ztdb original type
    variable ztdbStatus  ;# record ztdb status (default off)
    variable ztdbDrvClk  ;# record the -driverClk used on ztdb
    variable simxlAlwaysDumpOn -1 ;# unset; 0: default; 1: with runtime option -simxl=ucli_always_dump_on, need to record ZTDB fids that pending '-enable' in run/next/step
    variable ztdbFidPendingEnable "" ;# list of ZTDB fids that pending '-enable' in run/next/step

    variable dump        ;# array containing dump information
    variable dumpList    ;# array containing dump id/signal-scope list
    ;# e.g. key (VPD0,1) / signal-scope (clock)
    ;#        {VPD0,1 clock}

    set dump(index) 1    ;# next available dump index

    variable NeedFlush 0 ;# true if files need to be flushed

    ;# debug variables
    variable _dTrace 0

    ;# default dump msv
    variable defaultDumpMsv on

    proc _regr_mode {} {
        if { [info exists ::env(VCS_RUNNING_REGRESSION)] } { return 1 }
        if { [info exists ::env(SCSIM_RUNNING_REGRESSION)] } { return 1 }
        if { [info exists ::env(VCS_RUNNING_BENCHMARK)] } { return 1 }
        return 0
    }

    ;# -----------------------------------------------------------
    ;#  Dump initialization routines
    ;# -----------------------------------------------------------
    proc _init { } {
        global config::env
        set is_regress [_regr_mode]
        if { $is_regress == 0 } {
            if { [info exists ::env(VERDI_HOME)] } { set config::env(dumpdefault) FSDB
            } else { set config::env(dumpdefault) VPD }
        } else { set config::env(dumpdefault) VPD }
        if { [info exists ::env(SNPS_SIM_DEFAULT_GUI)] } {
            if { [string compare -nocase $::env(SNPS_SIM_DEFAULT_GUI) "verdi"] == 0 } {
                set config::env(dumpdefault) FSDB
            } elseif { [string compare -nocase $::env(SNPS_SIM_DEFAULT_GUI) "dve"] == 0} {
                set config::env(dumpdefault) VPD
            }
        } elseif { [info exists ::env(VC_HOME)] } {
            set config::env(dumpdefault) FSDB
        }
    }
    _init

    proc _initFID {} {
        variable fileID

        array set fileID {
            VCD  0
            EVCD 0
            VPD  0
            FSDB 0
            ZTDB 0
        }
    }
    _initFID

} ;# namespace dump

;# return zebu internal dump id from FID
;# -1 is returned is not found
proc dump::getZebuDumpId { fid } {
    variable zebuFid
    if [info exists zebuFid($fid)] {
        return $zebuFid($fid)
    }
    return -1
}

proc dump::vpdFileExists {} {
    variable fileID
    if { [info exist fileID(VPD)] && $fileID(VPD) != 0 } {
        return 1
    }
    return 0
}

proc dump::vpdDumpFilename {} {
    return  [synUtils::sendTool _icl_dumpFileName]
}

# If $save save/restore, return restore filename.
proc dump::staskRestoreFilename {} {
    return  [synUtils::sendTool _icl_staskRestoreFilename]
}

# Return first argument for "dump::restore",
# which will be put into restore .ucli file.
proc dump::save {} {
    variable openFiles
    return [array get openFiles]
}

# Return second argument for "dump::restore",
# which will be put into restore .ucli file.
proc dump::saveFidToMsv {} {
    variable fidToMsv
    return [array get fidToMsv]
}


# Clear all dump info.
proc dump::clear_info {} {
    variable openFiles
    variable fidToType
    variable fileID
    variable fidToMsv
    variable zebuFid

    array unset openFiles
    array unset fidToType
    array unset fileID
    array unset fidToMsv
    array unset zebuFid

    array set fileID {
        VCD  0
        EVCD 0
        VPD  0
        FSDB 0
        ZTDB 0
    }
}


# This function is called from <state>.ucli file.
# It is added to .ucli file by 'save::storeSaveUcliFile'.
# The function needs to restore the state of some TCL variables
# used for dumping as it was by 'save'.
# As an argument it gets a list returned by 'dump::save', 'dump::saveFidToMsv', '[config dumpdefault]'
# (see above) by state save:
# "<has '-save' switch> <openFiles array content>"
proc dump::restore { args saveFidToMsv dType } {
    variable openFiles
    variable fidToMsv
    variable fileID
    variable fidToType
    variable Var

    synUtils::sendTool _icl_RestoreDone
    # restore openFiles
    clear_info
    array unset openFiles
    array set openFiles [lrange $args 0 end]
    array unset fidToMsv
    array set fidToMsv [lrange $saveFidToMsv 0 end]
    config dumpdefault $dType

    set hasGui 0
    if { [info exists ucliGUI::GUI] && $ucliGUI::GUI == 1 } {
        set hasGui 1
    }

    # Find last opened VPD file.
    set fids [array names openFiles]
    if { [llength $fids] > 0 } {
        #clear_info
        foreach fid $fids {
            if { [regexp {([A-Z]*)([0-9]+$)} $fid whole type i] == 0 } {
                continue
            }
            if { $fileID($type) <= $i && $type != "VPD" } {
                set fileID($type) [incr i]
            }
            set fidToType($fid) $type
            if { $type == "VPD" } {
                set Var(Type) $type
                set restoreMode [dump::staskRestoreFilename]
                set vpdFileName [synUtils::sendTool _icl_dumpFileName]
                # use file opened during save else supplied by DVE
                if { [string equal $vpdFileName ""] } {
                    if {$hasGui} {
                        set Var(File) [lindex $args 1]
                        #array set openFiles "{$fid} {$openFiles($fid)}"
                        set synopsys::env(vpdFile) $openFiles($fid)
                        _openFile
                    }
                } else {
                    set Var(File) $vpdFileName
                    array set openFiles "{$fid}  {$vpdFileName}"
                    #set synopsys::env(vpdFile) $openFiles($fid)
                    _incrFileID [_getFileType]
                    set type [_getFileType]
                }
            }
        }
    }
}


;# this is called before sending 'restore' to the tool
;# This closes all open dump files
proc dump::prerestore {} {
    variable Var
    variable openFiles

    if { ![info exists openFiles]} {
        return
    }

    set names [array names openFiles]
    foreach id $names {
        set Var(Close) $id
        catch {_closeDumpFile}
    }
}

;#  Options recognized by an outside package set their
;#  options to 'one' in 'varsUsed.
;#  At the end of arg processing errors are reported for
;#  options not recognized.
;#  Example: ucliGUI adds '-wave' ; set varsUsed(-wave) 1
proc dump::unsetVarsUsed {} {
    variable varsUsed

    array unset varsUsed
    return
}

;#  Entry 'TRUE' for recognized options from outside package
proc dump::setVarsUsedEntry { entry } {
    variable varsUsed

    set varsUsed($entry) 1
    return
}


;#  Specify the number of arguments to the option from an
;#   outside package
;#  example: dumpe -wave  ==> setVarsUsedNumArgs "-wave" 0
proc dump::setVarsUsedNumArgs { entry nbr } {
    variable varsArgs

    if {$nbr < 0 } { return }
    set varsArgs($entry) $nbr
    return
}


#  Query to see if any dump file(s) are open.
proc dump::queryDumping {} {
    variable openFiles

    if { [info exists openFiles] && [llength [array names openFiles]]} {
        return 1
    }
    return 0
}


#  Prior to executing 'synopsys::finish' force a
#    dump -flush
#    dump -close
#  foreach open file
# since simulator will write vpd file beforce quit so we couldn't close
# the vpd files here.
proc dump::finishCleanUp {} {
    variable openFiles
    variable Var
    variable dump
    variable fidToType
    variable fidToMsv
    variable zebuFid

    if {[info exists Var]} {unset Var}  ;# clear the Var array
    if { [info exist ucliCore::tool(PID)] } {
        catch _flushAllFiles
    }

    if {[info exists Var]} {unset Var}
    if {[info exists openFiles]} { array unset openFiles}
    if {[info exists fidToType]} { array unset fidToType}
    if {[info exists fidToMsv]} { array unset fidToMsv}
    if {[info exists zebuFid]} { array unset zebuFid}
    set dump(index) 1
    return
}

;#
;# display opened files for zebu
;# consider the fsdbDumpvars cannot be called in simXL flow
;# skip the filed opened in design
;#
proc dump::_displayDumpFileZebu { } {
    variable openFiles
    variable fidToMsv
    variable ztdbOriginalType
    variable ztdbStatus
    if { [info exists openFiles] && [array size openFiles] } {
        set rtn "Fid\tName\tType\tStatus\tMSV\n"
        set size [array size openFiles]
        set i 0
        foreach id [array names openFiles] {
            append rtn "$id\t$openFiles($id)\t"
            if [info exists ztdbOriginalType($id)] {
                append rtn "$ztdbOriginalType($id)\t"
            } else { append rtn "\t"}
            if [info exists ztdbStatus($id)] {
                append rtn "$ztdbStatus($id)\tunset"
            } else { append rtn "\t" }
            if { $i != $size - 1 } {
                append rtn "\n"
            }
            incr i
        }
    } else {
        set rtn "No dump file opened."
    }
    return $rtn
}

;#
;# display the current opened dump info
;#
proc dump::_displayDumpFile { } {
    variable openFiles
    variable fidToMsv

    if [info exists synopsys::env(hasZebu)] { return [_displayDumpFileZebu] }
    set rtn ""
    set all_names ""
    if { [catch {fsdbQueryInfo "opened_fsdb_names"} all_names] } {
        set all_names ""
    }
    if { [llength $all_names] || [info exists openFiles] && [array size openFiles] } {
        set rtn "Fid\tName\tMSV\n"
        set size [array size openFiles]
        set i 0
        if { [info exists openFiles] && [array size openFiles] } {
            foreach id [array names openFiles] {
                if [info exists fidToMsv($id)] {
                    append rtn "$id\t$openFiles($id)\t$fidToMsv($id)"
                } else {
                    append rtn "$id\t$openFiles($id)\tunset"
                }
                set j [lsearch $all_names $openFiles($id)]
                if { $j != -1} {
                    set all_names [lreplace $all_names $j $j] 
                }
                if { $i != $size - 1 } {
                    append rtn "\n"
                }
                incr i
            }
        }
        set size [llength $all_names]
        if { $size > 0 } {
            if { $i > 0 } {
                append rtn "\n"
            }
            set i 0
            foreach n $all_names {
                append rtn " \t$n\tunknown"
                if { $i != $size - 1 } {
                    append rtn "\n"
                }
                incr i
            }
        }
    } else {
        set rtn "No dump file opened."
    }
    return $rtn
}

proc dump::dumpProcessing { args } {
    variable Var
    variable varsUsed  ;# add any options recognized by outside package
    variable varsArgs  ;# contains number args associated with pkg option
    variable openFiles
    variable fileID
    variable fidToType
    variable fidToMsv
    variable dump
    variable defaultDumpMsv
    variable ztdb2fsdb
    variable ztdbDrvClk
    variable ztdbOriginalType

    # clear the variables of 'var'
    array unset Var

    # get the -fid <fid> from the list first, may get null for fid
    set arglist_exclude_fid $args
    set arglist_length [ llength $arglist_exclude_fid ]
    set arglist ""
    set i 0
    set is_add 0
    while { $i < $arglist_length } {
        set location [ lindex $arglist_exclude_fid $i ]
        if [ regexp -nocase (^-fid\$) $location ] {
            if { [info exist Var(Fid)] } {
                ;#multiple file id
                return -code error [synUtils::ucliMsgReport UCLI-002 "-fid" ]
            }
            set Var(Fid) [ lindex $arglist_exclude_fid [incr i] ]
            if { $Var(Fid) != "" } {
                set Var(Fid) [_verifyFID $Var(Fid) ]
            } else {
                return -code error [synUtils::ucliMsgReport  UCLI-001  "-fid" ""  "a fid" dump]
            }
            incr i
            continue
        } elseif [ regexp -nocase (^-add\$) $location ] {
            set is_add 1
        }
        lappend arglist $location
        incr i
    }
    if { $is_add && [info exists synopsys::env(hasZebu)] && [info exists Var(Fid)] && [info exists ztdb2fsdb($Var(Fid))] } {
        if [ info exists ztdbDrvClk($Var(Fid)) ] {
            synUtils::ucliMsgReportWarn UCLI-DUMP-ADD-DRIVERCLK
            return -code ok
        }
        if { $ztdb2fsdb($Var(Fid)) == -1 } {
            set Var(File) "$openFiles($Var(Fid))/simxl.fsdb"
            set Var(Type) FSDB
            set tmp $Var(Fid)
            unset Var(Fid)
            set ztdb2fsdb($tmp) [_openFile]
            array unset Var
            set Var(Fid) $ztdb2fsdb($tmp)
            _disableDumpFile ;#disable FSDB by default
            set Var(Fid) $tmp
        }
        set Var(Fid) $ztdb2fsdb($Var(Fid))
        incr is_add
    }

    set arglist_length [ llength $arglist ]

    for { set i 0 } { $i < $arglist_length } { incr i } {
        set location [ lindex $arglist $i ]

        if [info exists synopsys::env(hasZebu)] {
            switch -- $location {
                -add_value_set {
                    _dumpCheckSingleOptions $i $arglist_length $location
                    if $arglist_length==1 {
                        return -code error [synUtils::ucliMsgReport UCLI-079 $location dump]
                    }
                    set Var(Add_value_set)   [ lindex $arglist 1 ]
                    set is_add -1
                    break
                }
                -capture_delta {
                    if [catch {synUtils::getNextArg $i $arglist_length $arglist} nxt] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 $location dump]
                    }
                    if [string equal "on" $nxt] {
                        set Var(Capture_delta) 1
                    } elseif [string equal "off" $nxt] {
                        set Var(Capture_delta) 0
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-001 $location $nxt "on/off" dump ]
                    }
                    incr i
                    continue
                }
                -delta_window {
                    if [catch {synUtils::getNextArg $i $arglist_length $arglist} Var(Delta_window)] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 $location dump]
                    }
                    incr i
                    continue
                }
                -driverClk {
                    set Var(driverClk) 1
                    continue
                }
                -from {
                    if [catch {synUtils::getNextArg $i $arglist_length $arglist} nxt] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 $location dump]
                    }
                    synUtils::check_for_trailing_unit nxt i arglist
                    set Var(From) [watch::_analyzeTime $nxt "dump"]
                    if {$Var(From) == {}} {
                        return -code error [synUtils::ucliMsgReport UCLI-001 $location $nxt "a positive simulation time" dump]
                    }
                    incr i
                    continue
                }
                -load_selection {
                    _dumpCheckSingleOptions $i $arglist_length $location
                    if $arglist_length==1 {
                        set Var(Load_selection) ""
                    } else {
                        set Var(Load_selection) [ lindex $arglist 1 ]
                    }
                    set is_add -2
                    break
                }
                -mode {
                    if [catch {synUtils::getNextArg $i $arglist_length $arglist} nxt] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 $location dump]
                    }
                    if [string equal "circular" $nxt] {
                        set Var(Mode) 1
                    } elseif [string equal "streaming" $nxt] {
                        set Var(Mode) 0
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-001 $location $nxt "circular/streaming" dump ]
                    }
                    incr i
                    continue
                }
                -sampling_clock {
                    if ![catch {synUtils::getNextArg $i $arglist_length $arglist} Var(Sampling_clock)] {
                        incr i
                    }
                    if {[llength $Var(Sampling_clock)] != 2 || \
                        [lindex $Var(Sampling_clock) 0] != "posedge" || \
                        [lindex $Var(Sampling_clock) 1] != "driverClk"} {
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-sampling_clock" $Var(Sampling_clock) "\"posedge driverClk\"" dump]
                    }
                    continue
                }
                -sequential {
                    set Var(Sequential) 1
                    continue
                }
                -to {
                    if [catch {synUtils::getNextArg $i $arglist_length $arglist} nxt] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 $location dump]
                    }
                    synUtils::check_for_trailing_unit nxt i arglist
                    set Var(To) [watch::_analyzeTime $nxt "dump"]
                    if {$Var(To) == {}} {
                        return -code error [synUtils::ucliMsgReport UCLI-001 $location $nxt "a positive simulation time" dump]
                    }
                    incr i
                    continue
                }
            }
        }

        ;#
        ;#  'file/type/limit' combination'
        ;#
        if [ regexp -nocase (^-file\$) $location ] {
            set Var(File) [ lindex $arglist [ incr i ] ]
            if { $Var(File) == "" } {
                ;#flag value missing or incorrect type
                return -code error [synUtils::ucliMsgReport  UCLI-001  "-file" ""  "a filename" dump]
            }
        } elseif [ regexp -nocase (^-type\$) $location ] {
            set Var(Type) [ lindex $arglist [ incr i ] ]
        } elseif [ regexp -nocase (^-limit\$) $location ] {
            set Var(Limit) [ lindex $arglist [ incr i ] ]
        } elseif [ regexp -nocase (^-locking\$) $location ] {
            ;# deprecated
        } elseif [ regexp -nocase (^-nolocking\$) $location ] {
            ;# deprecated

            ;#
            ;#  '-ports'
            ;#
        } elseif [ regexp -nocase (^-ports\$) $location ] {
            set Var(PortsIN) 1
            set Var(PortsOUT) 1
            set Var(PortsINOUT) 1
            ;#
            ;#  '-in'
            ;#
        } elseif [ regexp -nocase (^-in\$) $location ] {
            set Var(PortsIN) 1
            ;#
            ;#  '-out'
            ;#
        } elseif [ regexp -nocase (^-out\$) $location ] {
            set Var(PortsOUT) 1
            ;#
            ;#  '-inout'
            ;#
        } elseif [ regexp -nocase (^-inout\$) $location ] {
            set Var(PortsINOUT) 1
            ;#
            ;#  '-filter'
            ;#
        } elseif [ regexp -nocase (^-filter*) $location ] {
            set Var(Filter) 1
            if [ regexp -nocase {(^-filter=)(.*)} $location dummy0 dummy1 fList ]  {
                set Var(FilterList) $fList
            }
            ;#
            ;#  '-showfilter'
            ;#
        } elseif [ regexp -nocase (^-showfilter\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-showfilter"
            set Var(ShowFilter) 1
            ;#
            ;#  '-aggregates'
            ;#
        } elseif [ regexp -nocase (^-aggregates\$) $location ] {
            set Var(Aggregates) 1

            ;#
            ;#  '-forceEvent'
            ;#
        } elseif [ regexp -nocase (^-forceEvent\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-forceEvent"
            if {[synUtils::matches "\-forceEvent" $location]} {
                set Var(ForceEvent)  [ lindex $arglist [ incr i ] ]
            } else {
                ;#flag value missing or incorrect
                return -code error [synUtils::ucliMsgReport  UCLI-001  "-forceEvent" "$location" "on/off" dump ]
            }
        } elseif [ regexp -nocase (^-scope\$) $location ] {
            set Var(Scope) [ lindex $arglist [ incr i ] ]

            ;#
            ;#  'add'
            ;#
        } elseif [ regexp -nocase (^-add\$) $location ] {
            set Var(Add)   [ lindex $arglist [ incr i ] ]
            if { [info exists Var(Autoflush)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004  "-add" "-autoflush"  dump ]
            }
            ;#
            ;#  'dynamic'
            ;#
        } elseif [ regexp -nocase (^-dynamic\$) $location ] {
            set Var(Dynamic)   [ lindex $arglist [ incr i ] ]
            ;#
            ;#  'frame_id'
            ;#
        } elseif [ regexp -nocase (^-frame_id\$) $location ] {
            set Var(FrameId)   [ lindex $arglist [ incr i ] ]
            ;#
            ;#  'fanin'
            ;#
        } elseif [ regexp -nocase (^-fanin\$) $location ] {
            set Var(Fanin)   [ lindex $arglist [ incr i ] ]
            ;#
            ;# 'fanin -list'
            ;#
        } elseif [ regexp -nocase (^-faninlist\$) $location ] {
            set Var(FaninList) 1
            ;#
            ;# 'fanin -dump'
            ;#
        } elseif [ regexp -nocase (^-dump\$) $location ] {
            set Var(FaninList) 0
            ;#
            ;# internal use
            ;#
        } elseif [ regexp -nocase (^-fromFanin\$) $location ] {
            set Var(FromFanin) 1
        } elseif [ regexp -nocase (^-depth\$) $location ] {
            set Var(Depth) [ lindex $arglist [ incr i ] ]
        } elseif [ regexp -nocase (^-fid\$) $location ] {
            set Var(Fid)   [ lindex $arglist [ incr i ] ]
            ;#
            ;#  'action'
            ;#
            ;# not currently supported
        } elseif [ regexp -nocase (^-enable\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-enable"
            set Var(Enable)  [ lindex $arglist [ incr i ] ]
        } elseif [ regexp -nocase (^-disable\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-disable"
            set Var(Disable) [ lindex $arglist [ incr i ] ]
        } elseif [ regexp -nocase (^-delete\$) $location ] {
            ;# deprecated

            ;#
            ;#  'autoflush'
            ;#
        } elseif [ regexp -nocase (^-autoflush\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-autoflush"
            set Var(Autoflush)  [ lindex $arglist [ incr i ] ]
            if { [info exists Var(Add)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004  "-add" "-autoflush"  dump ]
            }
            ;#
            ;#  'flush'
            ;#
        } elseif [ regexp -nocase (^-flush\$) $location ] {
            if [info exists synopsys::env(hasZebu)] {
                if ![catch {synUtils::getNextArg $i $arglist_length $arglist} Var(Flush)] {
                    incr i
                }
            } else {
                _dumpCheckSingleOptions $i $arglist_length "-flush"
                set Var(Flush)  [ lindex $arglist [ incr i ] ]
            }
            if { $Var(Flush) == "" } {
                if [ info exists Var(Fid) ] {
                    set Var(Flush) [_verifyFID $Var(Fid)]
                } elseif { [array size openFiles] == 1 } {
                    set Var(Flush) [lindex [array names openFiles] 0]
                } elseif { [array size openFiles] > 1 } {
                    return -code error [synUtils::ucliMsgReport UCLI-046 ]
                }
            } else {
                ;# error for multi fid
                if { [info exists Var(Fid)] && $Var(Flush) != $Var(Fid) } {
                    return -code error [synUtils::ucliMsgReport UCLI-004 "-fid $Var(Fid)"  "-flush $Var(Flush)" dump]
                }
            }
            ;#
            ;#  'interval'
            ;#
        } elseif [ regexp -nocase (^-interval\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-interval"
            set Var(Interval)  [ lindex $arglist [ incr i ] ]
            set Var(IsIntervalSimTime) 0
            ;#
            ;#  'interval_simTime'
            ;#
        } elseif [ regexp -nocase (^-interval_simTime\$) $location ] {
            if { $i > 0} {
                ;# not the first option
                return -code error [synUtils::ucliMsgReport UCLI-060 "-interval_simTime" dump]
            }
            set Var(Interval)  [ lindex $arglist [ incr i ] ]
            synUtils::check_for_trailing_unit Var(Interval) i arglist
            if { $arglist_length > [expr $i + 1]} {
                ;# extra options 
                return -code error [synUtils::ucliMsgReport UCLI-060 "-interval_simTime" dump]
            }
            set _time [watch::_analyzeTime $Var(Interval) "dump"]
            if {$_time == {}} {
                return -code error [synUtils::ucliMsgReport UCLI-001 "-interval_simTime" $Var(Interval) "a positive simulation interval time" dump]
            }
            set Var(Interval) $_time
            set Var(IsIntervalSimTime) 1
            ;#
            ;#  'close' or 'switch'
            ;#
        } elseif [ regexp -nocase (^-close\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-close"
            set Var(Close)  [ lindex $arglist [ incr i ] ]
            if { $Var(Close) == "" } {
                if { [info exists Var(Fid)] } {
                    set Var(Close) $Var(Fid)
                } else {
                    set Var(Close) "all"
                    set Var(Fid) "all"
                }
            }
        } elseif [ regexp -nocase (^-switch\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-switch"
            set Var(Switch)  [ lindex $arglist [ incr i ] ]
            if { $Var(Switch) == "" } {
                return -code error [synUtils::ucliMsgReport  UCLI-001   "-switch" "" "filename" dump]
            }
            ;#
            ;#  'power'
            ;#
        } elseif [ regexp -nocase (^-power\$) $location ] {
            if {[synUtils::matches "\-power" $location]} {
                if [info exists Var(Add)] {
                    set Var(AddPower) "on"
                    ;# Error message for 'dump -add xxx -power on'
                    set tmpidx [expr $i+1]
                    if { $tmpidx < $arglist_length } {
                        set tmpval  [ lindex $arglist $tmpidx ]
                        if { ! [ regexp -nocase (^-\$) $tmpval ] } {
                            incr i
                            return -code error [synUtils::ucliMsgReport  UCLI-139  "$tmpval" ]
                        }
                    }
                } else {
                    set Var(Power)  [ lindex $arglist [ incr i ] ]
                    if { ($arglist_length>2) && ($i < $arglist_length || $i !=2) } {
                        return -code error [synUtils::ucliMsgReport  UCLI-140 ]
                    }
                }
            } elseif {![info exists Var(Add)]} {
                ;#flag value missing or incorrect
                return -code error [synUtils::ucliMsgReport  UCLI-001  "-power" "$location" "on/off" dump ]
            }
            ;#
            ;#  'powerstate'
            ;#
        } elseif [ regexp -nocase (^-powerstate\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-powerstate"
            if {[synUtils::matches "\-powerstate" $location]} {
                set Var(PowerState)  [ lindex $arglist [ incr i ] ]
            } else {
                ;#flag value missing or incorrect
                return -code error [synUtils::ucliMsgReport  UCLI-001  "-powerstate" "$location" "on/off" dump ]
            }
            ;#
            ;#  'deltaCycle' capture on/off
            ;#
        } elseif [ regexp -nocase (^-delt*) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-deltaCycle"
            if {[synUtils::matches "\-deltaCycle" $location]} {
                set Var(Delta)  [ lindex $arglist [ incr i ] ]
            } else {
                ;#Unknown flag
                return -code error [synUtils::ucliMsgReport  UCLI-003  $location  dump ]
            }

        } elseif [ regexp -nocase (^-fsdb_opt\$) $location ] {
            if [ info exist Var(fsdbOpt) ] {
                lappend Var(fsdbOpt) [lindex $arglist [incr i] ]
            } else {
                set Var(fsdbOpt) [ lindex $arglist [incr i] ]
            }
        } elseif [ regexp -nocase (^-opened\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-opened"
            return [_displayDumpFile]
        } elseif [ regexp -nocase (^-suppress_file\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-suppress_file"
            set Var(SuppressFile) [ lindex $arglist [incr i] ]
            if { $Var(SuppressFile) == "" } {
                return -code error [synUtils::ucliMsgReport  UCLI-001  "-suppress_file" ""  "a filename" dump]
            }
        } elseif [ regexp -nocase (^-suppress_instance\$) $location ] {
            set Var(SuppressInstances) [ lrange $arglist [incr i] end ]
            set i $arglist_length
            if { $Var(SuppressInstances) == "" } {
                return -code error [synUtils::ucliMsgReport  UCLI-001  "-suppress_instance" ""  "a scope name or a list of scopes" dump]
            }
        } elseif [ regexp -nocase (^-glitch\$) $location ] {
            _dumpCheckSingleOptions $i $arglist_length "-glitch"
            ;# -glitch works same with the -deltaCycle
            set Var(Delta) [ lindex $arglist [incr i] ]
        } elseif [regexp -nocase (^-msv\$) $location] {
            set Var(MSV) [lindex $arglist [incr i]]
            if { $Var(MSV) == "" } {
                set Var(MSV) "on"
            } elseif { ![ string match -nocase $Var(MSV) "on" ] && ![ string match -nocase $Var(MSV) "off" ] } {
                if { [string match "-*" $Var(MSV)] } {
                    incr i -1
                    set Var(MSV) "on"
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-001 "-msv" $Var(MSV) "on/off" dump]
                }
            }
        } elseif { [regexp -nocase (^-i\[0-9\]*\$) $location] || [regexp -nocase (^-iall\$) $location] || [regexp -nocase (^-isub\$) $location] } {
            if [info exists Var(I)] {
                append Var(I) " " [string range $location 2 end]
            } else {
                set Var(I) [string range $location 2 end]
            }
        } elseif { [regexp -nocase (^-va\[i|v\]*\$) $location] } {
            set va [string range $location 3 end]
            if { $va != "" } {
                if { ![string compare -nocase "i" $va] && ![string compare -nocase "v" $va] } {
                    return -code error [synUtils::ucliMsgReport  UCLI-001 "-va" $va "i|v|null"  dump ]
                }
            }
            if [info exists Var(VA)] {
                append Var(VA) " " $va
            } else {
                set Var(VA) $va
            }
        } elseif { [regexp -nocase (^-v\[0-9\]*\$) $location] || [regexp -nocase (^-vall\$) $location] } {
            if [info exists Var(V)] {
                append Var(V) " " [string range $location 2 end]
            } else {
                set Var(V) [string range $location 2 end]
            }
        } else {
            if [info exists varsUsed($location)] {
                if [info exists varsArgs($location) ] {
                set i [expr $i + $varsArgs($location)] }
            } else {
                ;#unknown or misspelled flag
                return -code error [synUtils::ucliMsgReport  UCLI-003  "$location"  dump ]
            }
        }
    }

    # Check whether the command is even valid to run at this stage.
    if { [info exists Var(Dynamic)] } {
        set validState [ synUtils::validateCmdToRun "dump" ]
    } else {
        set validState [ synUtils::validateCmdToRun "dumpAdd" ]
    }
    if {$validState != "OK" } {
        return -code error $validState
    }

    if { [info exists Var(Fanin) ]  && ![info exists Var(FromFanin)] } {
        ;# pretend don't know -fanin option, since it should be hidden from user.
        ;#Unknown or misspelled flag
        return -code error [synUtils::ucliMsgReport  UCLI-003  "-fanin"  dump ]
    }

    if { [info exists Var(Aggregates)] &&
        ( ! [info exists Var(Add)] ) &&
        ( ! [info exists Var(Fanin)] ) } {
        ;#flag combination incomplete
        return -code error [synUtils::ucliMsgReport  UCLI-005  "-aggregate" "-add"  dump ]
    }

    if { [info exists Var(Filter)]    &&
        [info exists Var(Add)]       &&
        [info exists Var(Aggregates)]   } {
        synUtils::ucliMsgReportWarn UCLI-FILTER-AGG
    }

    if { ( [info exists Var(PortsIN)] ||
        [info exists Var(PortsOUT)] ||
        [info exists Var(PortsINOUT)] ) &&
        ( ! [info exists Var(Add)] ) &&
        ( ! [info exists Var(Fanin)] ) } {
        ;#flag combination incomplete
        return -code error [synUtils::ucliMsgReport  UCLI-005   "-ports/-in/-out/-inout" "-add"  dump ]
    }

    if { [info exists Var(Dynamic)] && $Var(Dynamic) == "" } {
        set msg "Flag -dynamic is missing a value."
        return -code error [synUtils::ucliMsgReport  UCLI-001   "-dynamic" "" "varname" dump]
    }

    if { [info exists Var(Add)] && $Var(Add) == "" } {
        set msg "Flag -add is missing a value."
        return -code error [synUtils::ucliMsgReport  UCLI-001   "-add" "" "scope/signal name list" dump]
    }

    ;#
    ;#  File/Type/Limit
    ;#
    if { [info exists Var(File)] || [info exists Var(Type)] ||
        [info exists Var(Limit)]} {
        _testIllegalOptions FILE
        set fid [_openFile]
        if [info exists Var(MSV)] {
            _checkAndSetMSV $fid
        }
        if [info exists Var(I)] {
            set msg "\'-i$Var(I)\' is used with \'-file\' option"
            synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
        }
        if [info exists Var(V)] {
            set msg "\'-v$Var(V)\' is used with \'-file\' option"
            synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
        }
        if [info exists Var(VA)] {
            set msg "\'-va$Var(VA)\' is used with \'-file\' option"
            synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
        }
        return $fid
    }

    ;# global check for no fid given and multi file opened
    if { ![info exists Var(MSV)] && ![info exists Var(Fid)] && [array size openFiles] > 1 && ![info exist Var(fsdbOpt)]
        && ![info exists Var(Close)] && ![info exists Var(Flush)]
        && ![info exists Var(SuppressInstances)] && ![info exists Var(SuppressFile)] } {
        return -code error [synUtils::ucliMsgReport UCLI-046 ]
    }

    ;#
    ;#  Flush
    ;#
    if [info exists Var(Flush)] {
        if [info exists synopsys::env(hasZebu)] {
            _testIllegalOptions FLUSH
        }
        return [_flushProcess]
    }

    ;#
    ;#  Interval
    ;#
    if [info exists Var(Interval)] {
        return [_intervalProcess]
    }

    ;#
    ;#  Autoflush
    ;#
    if [info exists Var(Autoflush)] {
        return [_autoflushProcess]
    }

    ;#
    ;# Delta Cycle  on/off
    ;#
    if [info exists Var(Delta)] { return [_deltaCycleCapture] }

    ;#
    ;#  Enable/Disable force event dumping
    ;#
    if [info exists Var(ForceEvent)] {
        return [_forceEventCapture]
    }

    ;#
    ;#  dump -power on/off, not any other flag
    ;#
    if { [info exists Var(Power)] } {
        set ret [_dumpPower]
        return $ret
    }

    ;#
    ;#  dump -powerstate on/off
    ;#
    if [info exists Var(PowerState)] {
        set ret [_dumpPowerState]
        _flushAllFiles
        return $ret
    }

    ;#
    ;# deal with the -fsdb_opt
    ;#
    if { [info exist Var(fsdbOpt)] && $Var(fsdbOpt) != "" } {
        if { [info exist Var(Fid)] && [_getType $Var(Fid)] != "FSDB" } {
            return -code error [synUtils::ucliMsgReport UCLI-DUMP-TYPE-INVALID "-fsdb_opt" "[_getType $Var(Fid)]" ]
        } else {
            set fsdb_opt_list [split $Var(fsdbOpt) +]
            set i 0
            set fsdb_opt_len [llength $fsdb_opt_list]
            set Var(fsdbOptParsed) ""
            while { $i < $fsdb_opt_len } {
                set location [lindex $fsdb_opt_list $i]
                if { $location == "" } {
                    incr i
                    continue
                }
                switch -glob -- $location {
                    mda -
                    packedmda -
                    struct -
                    strength -
                    parameter -
                    power -
                    trace_process -
                    Reg_Only -
                    IO_Only -
                    IE_Only -
                    IE_All -
                    IE_All_Only -
                    all -
                    functions -
                    vams -
                    string -
                    class -
                    object_level=\[0-9\]* -
                    sc_plain -
                    sc_struct -
                    sc_fifo -
                    sc_mda -
                    skip_cell_instance=* -
                    max_var_elem=*
                    {
                        append Var(fsdbOptParsed) "\{+$location\} "
                    }
                    sva {
                        set Var(dumpSVA) 1
                    }
                    sva_upf_checker {
                        set Var(dumpSVA_UPF_CHECKER) 1
                    }
                    fsdb -
                    fsdbfile {
                        set fname [lindex $fsdb_opt_list [incr i]]
                        if { $fname == "" } { set fname "inter.fsdb" }
                        set ffid ""
                        if { [info exists openFiles] } {
                            foreach id [array names openFiles] {
                                if { $openFiles($id) == $fname } {
                                    set ffid $id
                                    break;
                                }
                            }
                        }
                        if { $ffid != "" && [info exists Var(Fid)] } {
                            ;# ignore the different +fsdb+filename, give warning
                            set Var(Fid) [_verifyFID $Var(Fid)]
                            if { $ffid != $Var(Fid) } {
                                set msg "\'+$location+$fname\' is used with -fsdb_opt but a fid is already exists"
                                synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
                            }
                        } elseif { $ffid != "" }  {
                            set Var(Fid) $ffid
                        } elseif { [info exists Var(Fid)] } {
                            if { $fname != $openFiles($Var(Fid)) } {
                                set msg "\'+$location+$fname\' is used with -fsdb_opt but a fid is already exists"
                                synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
                            }
                        } else {
                            if { [catch {eval fsdbDumpfile $fname} msg] } {
                                return -code error $msg
                            } else {
                                set Var(File) $fname
                                set rtn "FSDB$fileID(FSDB)"
                                _incrFileID "FSDB"
                                set Var(Fid) $rtn
                                unset Var(File)
                                puts $Var(Fid)
                            }
                        }
                    }
                    by_file=* {
                        set Var(fsdbByFile) [string range $location 8 end]
                        if { $Var(fsdbByFile) == "" } {
                            return -code error [synUtils::ucliMsgReport UCLI-001 "+by_file=" "" "a file name" dump]
                        }
                    }
                    msv {
                        if { [info exist Var(MSV)] && [string compare -nocase "on" $Var(MSV)] } {
                            ;# warning message for the conflict using -msv option
                            ;# with +msv=* in fsdb_opt
                            set msg "\'+$location\' is used with -fsdb_opt conflict with the \'-msv $Var(MSV)\'"
                            synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
                        }
                        ;# -msv take priority than +msv=*
                        if { ![info exists Var(MSV)] } {
                            set Var(MSV) "on"
                        }
                    }
                    v -
                    v=all -
                    v=\[0-9\]* {
                        ;# -v=N (N=1, 2, ...), -vall is same with -msv when used in -fsdb_opt or use as options
                        set v [string range $location 2 end]
                        if { ![info exists Var(V)] } {
                            set Var(V) $v
                        } else {
                            append Var(V) " " $v
                        }
                    }
                    va -
                    vai -
                    vaI -
                    vav -
                    vaV {
                        set va [string range $location 2 end]
                        if { ![info exists Var(VA)] } {
                            set Var(VA) $va
                        } else {
                            append Var(VA) " " $va
                        }
                    }
                    i -
                    i=all -
                    isub -
                    i=\[0-9\]* {
                        ;# same as -v
                        if { [string compare -nocase $location "isub"] == 0 } {
                            set current [string range $location 1 end]
                        } else {
                            set current [string range $location 2 end]
                        }
                        if { ![info exists Var(I)] } {
                            set Var(I) $current
                        } else {
                            append Var(I) " " $current
                        }
                    }
                    ;# mem
                    ;# ignore_vhdl_complex
                    default {
                        ;# unknown fsdb option
                        if { [info exists Var(fsdbOptUnknown)] } {
                            set Var(fsdbOptUnknown) "+$location"
                        } else {
                            append Var(fsdbOptUnknown) "+$location"
                        }
                    }

                }
                incr i
            }
            if { [info exists Var(fsdbOptUnknown)] && [info exists Var(fsdbOptUnknown)] != "" } {
                ;# warning message for unknown fsdp options
                set msg "unknown options \'$Var(fsdbOptUnknown)\' are used with -fsdb_opt"
                synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
            }
        }
    }

    ;# zebu check for add_value_set and load_selection
    ;# dynamic_probe is not allowed with -add_value_set
    ;# qiwc/fwc is not allowed with -load_selection
    if { [info exists synopsys::env(hasZebu)] && ($is_add < 0) && [info exists Var(Fid)] && [string equal -nocase -length 4 $Var(Fid) "ZTDB"] } {
        if { ($is_add == -1) && [string equal -nocase "dynamic_probe" $ztdbOriginalType($Var(Fid))] } {
            return -code error [synUtils::ucliMsgReport UCLI-DUMP-ADD-VALUE-SET]
        }
        if { ($is_add == -2) && ![string equal -nocase "dynamic_probe" $ztdbOriginalType($Var(Fid))] } {
            return -code error [synUtils::ucliMsgReport UCLI-DUMP-LOAD-SELECTION-NA $ztdbOriginalType($Var(Fid))]
        }
    }

    ;#
    ;#  Add scope/signals
    ;#
    if { [info exists Var(Add)] || [info exists Var(Fanin)] ||
        [info exists Var(Depth)] || $is_add ||
        [info exists Var(PortsIN] || [info exists Var(PortsOUT] ||
        [info exists Var(PortsINOUT] || [info exists Var(Dynamic)] ||
        [info exists Var(fsdbOpt)] ||
        [info exists Var(I)] || [info exists Var(V)] || [info exists Var(VA)] } {
        set ret [_addToDumpFile]
        if { [info exists dump($ret)] && [string equal -length 4 $dump($ret) "ZTDB"] || ($is_add == 2) || [info exists Var(Load_selection)] } {
            return $ret
        }
        if { [info script] != "" || [::synopsys::macro_is_running] > 0 } {
            _registerForFlushCB
        } else {
            _flushAllFiles
        }
        return $ret
    }

    if [info exists Var(MSV)] {
        if [info exists Var(Fid)] {
            set fid [_verifyFID $Var(Fid)]
            if { [info exists fidToType($fid)] && ([string compare -nocase $fidToType($fid) "FSDB"] == 0) } {
                set fidToMsv($fid) $Var(MSV)
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-DUMP-TYPE-INVALID "-msv $Var(MSV)" "[_getFileType]" ]
            }
        } else {
            set defaultDumpMsv $Var(MSV)
            foreach fid [array names fidToMsv] {
                set fidToMsv($fid) $Var(MSV)
            }
        }
    }

    ;#
    ;#  Change the global filter
    ;#
    if { [info exists Var(Filter)] && ![info exists Var(Add)]} {
        set fid ""
        if [info exists Var(Fid)] {
            set fid $Var(Fid)
        }
        if { [array size openFiles] > 0 } {
            set fid [_verifyFID $fid]
        }
        if { $fid != "" && [_getType $fid] != "VPD" } {
            return -code error [synUtils::ucliMsgReport UCLI-DUMP-TYPE-INVALID "-filter" "[_getType $fid]" ]
        }
        set ret [_changeDefaultFilter]
        set filterStr [_getFilterStr $ret]
        set retStr "New Default VPD Filter:$filterStr"
        return $retStr
    }

    ;#
    ;#  Get the global filter
    ;#
    if { [info exists Var(ShowFilter)] } {
        set ret [_getDefaultFilter]
        if { [expr $ret & 0x0ffff] == 0 } {
            set retStr "No Default Filters Set"
        } else {
            set filterStr [_getFilterStr $ret]
            set retStr "Default VPD Filter:$filterStr"
        }
        return $retStr
    }

    ;#
    ;#  Close/switch
    ;#
    if [info exists Var(Close)] {
        return [_closeDumpFile]
    }

    ;# -switch to a new VPD file
    if [info exists Var(Switch)] {
        return [_switchDumpFile]
    }

    ;# -disable/-enable the whole vpd/vcd dumping
    if { [info exists Var(Disable)] } {
        return [_disableDumpFile]
    }
    if { [info exists Var(Enable)] } {
        return [_enableDumpFile]
    }

    ;# -suppress_file <filename> for all the fsdb
    if [info exists Var(SuppressFile)] {
        return [_suppressFSDBFile]
    }

    ;# -suppress_instance <nids> for all the fsdb
    if [info exists Var(SuppressInstances)] {
        return [_suppressFSDBInstances]
    }

    # need to catch that no args match
    return
}

# --------------------------------------------------------------------
#  Internal procedures
# --------------------------------------------------------------------
proc dump::_testIllegalOptions { form } {
    variable Var

    switch $form {
        FILE {
            #
            set validOpts "-file -type -limit -msv"
            if [info exists synopsys::env(hasZebu)] {
                append validOpts " -driverClk -sequential -delta_window -mode -capture_delta"
            }
            return [dump::_testOptionsInList $validOpts]
        }
        FLUSH {
            if [string equal -nocase -length 4 $Var(Flush) "ZTDB"] {
                set validOpts "-flush -from -to -fid"
                return [dump::_testOptionsInList $validOpts]
            } else {
                set array_size [array size Var]
                if {$array_size > 2 || ($array_size == 2 && ![info exists Var(Fid)])} {
                    return -code error [synUtils::ucliMsgReport UCLI-060 "-flush" dump]
                }
            }
        }
        ADD {
        }
    }
}

;#
proc dump::_dumpCheckSingleOptions { i len opt} {
    if { $i > 0} {
        ;# not the first option
        return -code error [synUtils::ucliMsgReport UCLI-060 "$opt" dump]
    }
    if { $len > 2 } {
        ;# extra options 
        return -code error [synUtils::ucliMsgReport UCLI-060 "$opt" dump]
    }
}

;#
;# dump -suppress_file <suppress file name>
;#
proc dump::_suppressFSDBFile { } {
    variable Var
    variable openFiles
    variable dumpList
    if { [file exists $Var(SuppressFile)] } {
        ;# has fsdb file opened
        if [llength [array names openFiles "FSDB*"] ] {
            ;# no dump add has been done before
            if { [llength [array names dumpList "FSDB*"] ] == 0 } {
                set cmdStr "fsdbSuppress $Var(SuppressFile)"
                if { [catch { eval $cmdStr } msg] } {
                    return -code error $msg
                }
            } else {
                ;# dump add has been used with fsdb file
            }
        } else {
            ;# error for no fsdb file opened in UCLI
            ;# should we check if we have fsdbfile opened in design
        }
    } else {
        ;# error out for unexists filename
    }
}

;#
;# dump -suppress_instance <nids>
;#
proc dump::_suppressFSDBInstances { } {
    variable Var
    variable openFiles
    variable dumpList
    ;# has fsdb file opened
    if [llength [array names openFiles "FSDB*"] ] {
        ;# no dump add has been done before
        if { [llength [array names dumpList "FSDB*"] ] == 0} {
            set cmdStr "fsdbSuppress "
            set len [llength $Var(SuppressInstances)]
            set i 0
            while { $i < $len } {
                set sig [lindex $Var(SuppressInstances) $i]
                if { $sig == "." || $sig == "/" } {
                    append cmdStr " \{/\}"
                    incr i
                    continue
                }
                set showCmd "show -fullname $sig"
                set showMsg ""
                if { ![catch {eval $showCmd} showMsg] } {
                    set sig [lindex $showMsg 1]
                }
                append cmdStr " \{$sig\}"
                incr i
            }
            if { [catch { eval $cmdStr } msg] } {
                return -code error $msg
            }
        } else {
            ;# dump add has been called on fsdb
        }
    } else {
        ;# no fsdb file has been opened
    }
}

proc dump::_testOptionsInList { valid_opts } {
    variable Var

    set array_size [array size Var]
    set opts_list [array get Var]
    set i 0

    while {$i < $array_size*2} {
        set location [lindex $opts_list $i]
        if { ![regexp -nocase $location $valid_opts ] } {
            set loc [string tolower "-$location"]
            return -code error [synUtils::ucliMsgReport UCLI-004  $loc $valid_opts dump ]
        }
        incr i 2
    }

    return -code ok
}

;#
;# get current opened file's fid by type
;# if no file opened return null
;# if multi file opened return null
;# if only one file return fid
;#
proc dump::_getFidByType { type } {
    variable openFiles
    set type_list [array names openFiles "$type*"]
    set len [llength $type_list]
    if { $len == 1 } {
        return [lindex $type_list 0]
    }
    return ""
}

;#
;# after dump file created, check the -msv and set properly
;#
proc dump::_checkAndSetMSV { arg } {
    variable fidToType
    variable fidToMsv
    variable Var

    set type $fidToType($arg)
    if { $type != "FSDB" } {
        ;# warning message -msv used with type other than fsdb, ignore
        set msg "\'-msv\' is used with type other than \'FSDB\'"
        synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
        return
    }
    set fidToMsv($arg) $Var(MSV)
}

;#
;#  Open a dump file using the name and type (and limit) specified.
;#  Return a 'fid' -- composite of type and number of files of that type.
;#
proc dump::_openFile {} {
    variable Var
    variable fileID
    variable openFiles
    variable zebuFid
    variable ztdb2fsdb
    variable fidToMsv
    variable defaultDumpMsv
    variable ztdbOriginalType
    variable ztdbStatus
    variable ztdb2fsdb
    variable ztdbDrvClk

    ;# check if the requested file has been opened
    if { [info exists openFiles] } {
        foreach fid [array names openFiles] {
            if { $openFiles($fid) == $Var(File) } {
                return $fid ;# already opened, just return the fid
            }
        }
    }

    set type [_getFileType]
    if { $type == "VPD" } {
        ;# Check if VPD filename initially set by runtime arg.
        set runtimeVpdName [ synUtils::sendTool _icl_getRTVpdFileName ]
        if { ($runtimeVpdName != "") && $runtimeVpdName != $Var(File) } {
            synUtils::ucliMsgReportWarn UCLI-INITIAL-VPD-FILE-NAME $Var(File) $runtimeVpdName
            set Var(File)  $runtimeVpdName
        }
    }

    ;# we only support one VPD and one VCD file
    ;# and multi fsdb files
    set fid [_getFidByType $type]
    if { $type != "FSDB" && $type != "ZTDB" && $fid != "" } {
        set curType [_getType $fid]
        if { $curType == $type } {
            set msg " Only one file of type $curType open at once supported."
            return -code error [synUtils::ucliMsgReport UCLI-015 $openFiles($fid) $msg]
        }
    }
    ;# 'file' field are required
    if { ![info exists Var(File)] } {
        return -code error [synUtils::ucliMsgReport UCLI-001 "-file" "" "a file name" dump]
    }

    ;# limit is optional

    if [info exists Var(Limit)] {
        if { ![string equal -nocase $type "FSDB"] } {
            set Var(Limit) ""
            ;# puts "'-limit' is not supported at this time -- ignoring"
        } else {
            set result  [regexp {[+]?([0-9]+)} $Var(Limit) match filesize]
            if { ![string equal $Var(Limit) $match] } {
                return -code error [synUtils::ucliMsgReport UCLI-001 "-limit" $Var(Limit) "a positive 'number' file size value"  dump]
            } else {
                set Var(fsdbLimit) $filesize
            }
        }
    } else {
        set Var(Limit) ""
    }

    if { $type == "FSDB" } {
        set cmdStr "fsdbDumpfile $Var(File) "
        if [info exists Var(fsdbLimit)] {
            append cmdStr " $Var(fsdbLimit)"
        }
        if { [catch {eval $cmdStr} msg] } {
            return -code error $msg
        } else {
            set rtn $type$fileID($type)
            _incrFileID $type
            if { [info exists Var(MSV)] } {
                set fidToMsv($rtn) $Var(MSV)
            } else {
                set fidToMsv($rtn) $defaultDumpMsv
            }
            return $rtn
        }
    }

    if { $type == "ZTDB" } {
        if {![string match *.ztdb $Var(File)]} {
            puts -nonewline {".ztdb" was added to the argument of -file }
            puts "$Var(File) to ensure the filename ends with .ztdb"
            set Var(File) $Var(File).ztdb
        }
        if { [info exists Var(driverClk)] || [info exists Var(Sampling_clock)] } {
            set isDriverClk 1
            if { ![string equal -nocase "dynamic_probe" $Var(Type)] && \
                (![info exists ::env(ZEBU_TXTOR_MODE)] || $::env(ZEBU_TXTOR_MODE) != 2) } {
                return -code error [synUtils::ucliMsgReport UCLI-DUMP-FILE-DRIVERCLK $Var(Type)]
            }
        } else {
            set isDriverClk 0
        }
        if [info exists Var(Delta_window)] {
            set deltaWd $Var(Delta_window)
        } else {
            set deltaWd ""
        }
        if [info exists Var(Mode)] {
            set mode $Var(Mode)
        } else {
            set mode ""
        }
        if [info exists Var(Capture_delta)] {
            set cpDelta $Var(Capture_delta)
        } else {
            set cpDelta ""
        }
        if {[catch {synUtils::sendTool _icl_simxlzebu_dump "FILE" $Var(File) $Var(Type) \
            $isDriverClk [info exists Var(Sequential)] $deltaWd $mode $cpDelta } err]} {
            return -code error $err
        }
        set rtn $type$fileID($type)
        _incrFileID $type
        set zebuFid($rtn) $err
        set ztdbOriginalType($rtn) $Var(Type)
        if $isDriverClk { set ztdbDrvClk($rtn) 1 }
        ;# create file for dynamic_probe
        if { [string equal -nocase $ztdbOriginalType($rtn) "dynamic_probe"] && ![file exists $Var(File)] } {
            catch {file mkdir $Var(File)}
        }
        ;# other dump command will override items in array Var
        set fname $Var(File)
        if [string equal -nocase $ztdbOriginalType($rtn) "fwc"] {
            catch {file delete $fname/constants.wcs} ;# work-around for fwc constst signals
        }
        set ztdbStatus($rtn) "off"
        ;#set ztdb2fsdb($rtn) [dump -file $fname/simxl.fsdb -type fsdb]
        set ztdb2fsdb($rtn) -1
        return $rtn
    }

    if { $::config::env(expandvectors) == "on" } {
        set options "{$Var(File)} {$type} {$Var(Limit)-expandvectors}"
    } else {
        set options "{$Var(File)} {$type} {$Var(Limit)}"
    }
    synUtils::sendTool _icl_dumpFile $options

    set rtn $type$fileID($type)
    _incrFileID $type
    return $rtn
}


;#
;#  Store away the mapping between a fileID and its 'type'
;#
proc dump::_storeType { fid type } {
    variable fidToType

    set fidToType($fid) $type
}


;#
;#  Given a 'fid' return the 'type'
;#
proc dump::_getType { fid } {
    variable fidToType

    if [info exists fidToType($fid)] { return $fidToType($fid) }
    return UNKNOWN
}


;#
;#  Remove an entry from the table for a particular 'fid'
;#
proc dump::_removeType { fid } {
    variable fidToType

    if [info exists fidToType($fid)] {
        array unset fidToType $fid
    }
    return
}


;#
;#  Increment the count of open files of a particular type.
;#  Add the fileID and filename to list of open files.
;#  Called when opening a dump file.
;#
proc dump::_incrFileID {type} {
    variable Var
    variable fileID
    variable openFiles

    # shouldn't ever happen
    if { ! [info exists fileID($type) ] } {
        ;#Illegal file type
        return -code error [synUtils::ucliMsgReport UCLI-044 $type "vpd or evcd or fsdb"]
    }

    # store away the filename along with 'type'
    set openFiles($type$fileID($type)) $Var(File)

    ;# add entry in mapping table for given a fileID get its type
    ;# example usage:      _storeType VPD0 VPD
    _storeType  $type$fileID($type) $type   ;#

    ;# load 'env' array with file name
    append fileName [string tolower $type] "File"
    synEnv::setValue "$fileName" $Var(File)

    incr fileID($type)     ;# incr counter for particular type

    return
}



;#
;#  Decrement the count of open files of a particular type.
;#  Remove the fileID and filename from list of open files.
;#  Called when closing a dump file.
;#
proc dump::_decrFileID { fid type } {
    variable fileID
    variable openFiles

    # shouldn't ever happen
    if { ! [info exists fileID($type) ] } {
        ;#Illegal file type
        return -code error [synUtils::ucliMsgReport UCLI-044 $type "vpd or evcd or fsdb"]
    }
    array unset openFiles $fid
    set fileID($type) [expr $fileID($type) - 1]

    return
}


;#
;#  Verify that the file type given is one of known types
;#  if not return error, if yes return uppercase type
;#
proc dump::_getFileType {} {
    variable Var

    if { ! [info exists Var(Type)] } {
        ;#file type not specified, assuming VPD
        ;#synUtils::ucliMsgReportWarn UCLI-043
        ;#set Var(Type) [config dumpdefault]
        set Var(Type) $::config::env(dumpdefault)
    }

    if [ string equal -nocase "vcd" $Var(Type) ] { set type VCD
    } elseif [ string equal -nocase "evcd" $Var(Type) ] { set type EVCD
    } elseif [ string equal -nocase "vpd" $Var(Type) ] { set type VPD
    } elseif [ string equal -nocase "fsdb" $Var(Type) ] { set type FSDB
    } elseif [info exists synopsys::env(hasZebu)] {
        if [ string equal -nocase "dynamic_probe" $Var(Type) ] { set type ZTDB
        } elseif [ string equal -nocase "fwc" $Var(Type) ] { set type ZTDB
        } elseif [ string equal -nocase "qiwc" $Var(Type) ] { set type ZTDB
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-044 $Var(Type) "vpd, evcd, fsdb, or ZEBU format dynamic_probe, fwc, qiwc"]
        }
    } else {
        return -code error [synUtils::ucliMsgReport UCLI-044 $Var(Type) "vpd or evcd or fsdb"]
    }

    return $type
}


;#
;#transfer judge, if the string equal with its transferred string, equal return 0, other return 1
;#
proc dump::_isEqualAfterTransfer { first last } {
    set n ""
    if { [catch {string compare $first $last} n] == 0} {
        if { $n == 0 } {
            return 0
        }
    }
    return 1
}

;#
;# Add signals/scopes to the specified dump file (via FileID)
;#
proc dump::_addToDumpFile {} {
    variable Var
    variable fileID
    variable openFiles
    variable force
    variable fanin
    variable ports
    variable faninlist
    variable enable_force_event
    variable disable_force_event
    variable poweronoff
    variable fidToMsv
    variable zebuFid
    variable defaultDumpMsv
    variable ztdbStatus
    variable ztdbOriginalType
    variable ztdb2fsdb
    variable ztdbFidPendingEnable

    set type ""
    ;# verify that a fileID was given
    if { ! [info exists Var(Fid)] } {
        ; # If no fid specified and no -fsdb_opt, go old flow 
        ; # If only one VPD or EVCD file has been opened, pick that file;
        ; # If no file has been opened, check for runtime arg '-vpd_file'.
        ; # If not, open a default one with: name == "inter.vpd", type == VPD
        ; # If multiple files have been opened, error out
        ; # If -fsdb_opt exists, then try find the only fsdb fid
        ; # If no fsdb fid or multi fsdb fids, error out
        if { [info exists Var(fsdbOpt)] } {
            set Var(Type) "FSDB"
        }
        set type [_getFileType]
        set fid [_getFidByType $type]
        if { $fid == "" && $type == "VPD" } {
            ;# try EVCD
            set type "EVCD"
            set fid [_getFidByType $type]
            if { $fid == "" } {
                set Var(File)  [synUtils::sendTool _icl_getRTVpdFileName ]
                if { $Var(File) == "" } {
                    set Var(File) "inter.vpd"
                }
                set Var(Type) "VPD"
                set fid [_openFile]
                set type "VPD"
            }
        } elseif { $fid == "" && $type == "FSDB"
            && [ llength [array names openFiles "FSDB*"] ] == 0 } {
            set Var(Type) "FSDB"
            set Var(File) "inter.fsdb"
            set fid [_openFile]
        } elseif { $fid == "" } {
            return -code error [synUtils::ucliMsgReport UCLI-046 ]
        }
    } else {
        # verify a valid 'fid' was given
        set fid [_verifyFID $Var(Fid)]
    }

    if { $type == "" } {
        set type [ _getType $fid ]
    }
    set force 0
    if { [info exists Var(Aggregates)] && $Var(Aggregates) == 1 } {
        if { $type == "FSDB" } {
            set Var(dumpSVA) 1
            set Var(dumpMDA) 1
        } else {
            set force 1
        }
    }
    if { [info exists Var(Filter)] && $Var(Filter) == 1 } {
        if { $type == "FSDB" } {
            ;# warning for -filter with fsdb, ignore
            set msg "\'-filter=* \' are used"
            synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
        } else {
            set aggregateForce $force
            set dumpAddFlag  [expr 0x04000000 ]
            if {[info exists Var(FilterList)]} {
                set force [expr [ eval _decodeFilterOptions] + $dumpAddFlag]
            } else {
                set force [ expr 0x1fe + $dumpAddFlag]
            }
            if { $aggregateForce == 1 } {
                incr force
            }
        }
    }

    set enable_force_event 0
    if { [info exists Var(EnableForceEvent)] && $Var(EnableForceEvent) == 1 } {
        set enable_force_event 1
    }

    set disable_force_event 0
    if { [info exists Var(DisableForceEvent)] && $Var(DisableForceEvent) == 1 } {
        set disale_force_event 1
    }
    set fanin 0
    if { [info exists Var(Fanin)] } {
        set fanin 1
    }

    set faninlist 0
    if { [info exists Var(FaninList)] } {
        set faninlist $Var(FaninList)
    }

    set ports 0
    if { [info exists Var(PortsIN)] && $Var(PortsIN) == 1 } {
        set ports [expr $ports + 1]
    }
    if { [info exists Var(PortsOUT)] && $Var(PortsOUT) == 1 } {
        set ports [expr $ports + 2]
    }
    if { [info exists Var(PortsINOUT)] && $Var(PortsINOUT) == 1 } {
        set ports [expr $ports + 4]
    }
    if { $type == "FSDB" && $ports > 0 } {
        ;# warning for -port with fsdb, ignore
        set msg "\'-ports|-in|-out|-inout\' are used"
        synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
    }

    set poweronoff "off"
    if { [info exists Var(AddPower)] } {
        if { $type == "FSDB" } {
            if [info exists Var(fsdbOptParsed)] {
                set Var(fsdbOptParsed) " \{+power\} "
            } else {
                append Var(fsdbOptParsed) " \{+power\} "
            }
        } else {
            set poweronoff $Var(AddPower)
        }
    }


    ;# set depth -- if none given use 0 e.g. everything below
    if { ! [info exists Var(Depth)] } {
        set depth 0
    } else {
        # test that a valid positive integers was given
        if { ! [string is integer -strict $Var(Depth)] } {
            ;# flag value incorrect
            return -code error [synUtils::ucliMsgReport UCLI-001 "-depth" $Var(Depth) "a positive integer" dump]
        }
        set depth $Var(Depth)

        # allow 'dump -fid <fid> -depth <intNbr>' without '-add <nid>'
        #  default to current scope
        # Equivalent to 'dump -deep'
        if { ! [info exists Var(Add)] && ! [info exists Var(Fanin)] } {
            set Var(Add) [synEnv::getValue scope]
        }
    }

    ;# Use current scope if none specified
    if { [info exists Var(Scope)] } {
        set scope $Var(Scope)
    } else {
        set scope [synEnv::getValue scope]
    }

    ;# CORRECT ICL CALL
    set frame [synEnv::getValue frame]
    set thread [synEnv::getValue thread]

    if { [info exists Var(Add)] } {
        set siglist $Var(Add)
    } elseif { [info exists Var(Fanin)] } {
        set siglist $Var(Fanin)
    }

    if { [info exists Var(Dynamic)] } {
        if { [info exists Var(FrameId)] } {
            set frame_id $Var(FrameId)
        } else {
            set frame_id ""
        }

        set iclRtn [synUtils::sendTool2 _icl_dumpDynamic $Var(Dynamic) $scope $frame_id $openFiles($fid) $type]
        return $iclRtn
    }

    if { [info exists siglist] && $type != "FSDB" && $type != "ZTDB" } {
        set siglist [string trim $siglist]
        regsub -all {\n} $siglist { } siglist
        set count [llength $siglist]
        set valCmd [list synUtils::sendTool2 _icl_dumpAdd $scope $frame $thread $depth \
                $openFiles($fid) $type $force $fanin $ports {} $faninlist $poweronoff $count]

        ;# the {} around siglist when count == 1 preserves escaped identifiers. Fixes star 9000212517.
        ;# dump -add {\inst/l1/l2 }  -- This did not work before the fix
        ;# dump -add {{\inst/l1/l2 } {\escaped/l1/l2/l3 }}  -- This worked before fix and still does.
        ;# dump -add {{\inst/l1/l2 }}  -- This worked before fix and still does.
        ;# so now dump a,dump {a},dump {a b c} work where a,b,c can be escaped {\inst/l1/l2 }

        if { $count == 1 && [string match {\{*\}} $siglist] == 0 } {
            ;# only one object;
            ;# not has {} already;
            ;# esc_id(for example: dump -add {\a? }), or has [] inside (dump -add {a[0]}), or with \{ \}inside
            ;# star 9000563362, Inconsistency in "dump -add" command
            ;# dump -add { \dut/[1] } -- This did not work before fix, but can work after fix.
            ;# dump -add { \dut/1 } -- But this does work before fix and after fix.
            ;# To fix the inconsistency, when $count == 1 and id not with {} around,try to dump the id twice.
            ;# At the first time, it dump the id with no transfer, if dump success, return.
            ;# If the first dump fail and the {$id} is different with "$id" under Tcl, do the second time dump.
            ;# If both dump fail, then report twice object not found error.
            ;# But if it is a Tcl error, it will not report.
            if { [catch {eval $valCmd " {$siglist}"} iclRtn] } {
                set doublerTry 0
                if { [string match {*Error-*} $iclRtn ] } {
                    if { [string match {*UCLI-DUMP-OBJ-NOT-FOUND*} $iclRtn] && [ _isEqualAfterTransfer $siglist [list $siglist] ] } {
                        set doublerTry 1
                    }
                } else {
                    set doublerTry 1
                }
                if { $doublerTry } {
                    set msg1 $iclRtn
                    if { [catch {eval $valCmd " $siglist"} iclRtn] } {
                        if { [string match {*Error-*} $iclRtn] } {
                            append msg1 "\n$iclRtn"
                        }
                        set iclRtn $msg1
                        return -code error $iclRtn
                    }
                } else {
                    return -code error $iclRtn
                }
            }
        } else {
            append valCmd " $siglist"
            set iclRtn [eval $valCmd]
        }

        ;# add file/line info if cbug is active
        ;# add class members if cbug is active
        if {[ucliCore::cbugActive]} {
            cbug::auto_add_sc_source_info
        }

        if { $fanin == 1} {
            return $iclRtn
        } elseif { $iclRtn != "" } {
            puts "$iclRtn"
        }
        ;# store the list of signals/scopes added and associate an index
        set rtn [_storeAddList $siglist $fid]

    } elseif { $type == "FSDB" } {
        if [info exists Var(fsdbByFile)] {
            set cmdStr "fsdbDumpvarsByFile \"$Var(fsdbByFile)\" \{+fsdbfile+$openFiles($fid)\}"
            if { [catch {eval $cmdStr} msg] } {
                return -code error $msg
            }
        }
        if [info exist Var(dumpSVA_UPF_CHECKER)] {
            set cmdStr "fsdbDumpSVA +sva_upf_checker \{+fsdbfile+$openFiles($fid)\} "
            if { [catch {eval $cmdStr} msg] } {
                return -code error $msg
            }
        } elseif [info exist Var(dumpSVA)] {
            set cmdStr "fsdbDumpSVA \{+fsdbfile+$openFiles($fid)\} "
            if { [catch {eval $cmdStr} msg] } {
                return -code error $msg
            }
        }
        if [info exists siglist] {
            if [info exists Var(fsdbOptParsed)] {
                append Var(fsdbOptParsed) " \{+fsdbfile+$openFiles($fid)\} "
            } else {
                set Var(fsdbOptParsed) " \{+fsdbfile+$openFiles($fid)\} "
            }
            ;# priority:
            ;# add global msv on/off switch, default on
            ;# -msv on/off with no fid will enable/disable all the fsdb files and affect the files not opened yet
            ;# -msv on command line is higher than -msv run before
            ;# -msv off -fid $fid (command line or run before) is higher than -i -v
            ;# if no -msv run before and no -msv on command line, -i, -v will do -msv on
            if { [info exists Var(MSV)] && ![string compare -nocase $Var(MSV) "off"] } {
                ;# not pass +msv+v to fsdbDumpvars and set the fidToMsv($fid)
                ;# to off
                set $fidToMsv($fid) "off"
            } elseif { [info exists synopsys::env(hasAnalog)] && (([info exists Var(MSV)] && ![string compare -nocase $Var(MSV) "on"]) ||
                ([string compare -nocase $defaultDumpMsv "off"] && ![info exists fidToMsv($fid)]) || ([info exists fidToMsv($fid)] && [string compare -nocase $fidToMsv($fid) "off"])) } {
                set needExtraMsv 1
                set foundI 0
                set foundV 0
                set foundVaI 0
                set foundVaV 0
                if [info exists Var(I)] {
                    set foundI 1
                    foreach i [split $Var(I) " "] {
                        if { [string compare -nocase $i "sub"] == 0 } {
                            append Var(fsdbOptParsed) " \{+msv+i$i\}"
                        } elseif { $i == "" } {
                            append Var(fsdbOptParsed) " \{+msv+i\}"
                        } else {
                            append Var(fsdbOptParsed) " \{+msv+i=$i\}"
                        }
                    }
                    if { $Var(I) == "" } {
                        append Var(fsdbOptParsed) " \{+msv+i\}"
                    }
                    set needExtraMsv 0
                }
                if [info exists Var(V)] {
                    set foundV 1
                    foreach v [split $Var(V) " "] {
                        if { $v == "" } {
                            append Var(fsdbOptParsed) " \{+msv+v\}"
                        } else {
                            append Var(fsdbOptParsed) " \{+msv+v=$v\}"
                        }
                    }
                    if { $Var(V) == "" } {
                        append Var(fsdbOptParsed) " \{+msv+v\}"
                    }
                    set needExtraMsv 0
                }
                if [info exists Var(VA)] {
                    foreach va [split $Var(VA) " "] {
                        if { ($va == "i") || ($va == "I") } {
                            set foundVaI 1
                            append Var(fsdbOptParsed) " \{+msv+vaI\}"
                        } elseif { ($va == "v") || ($va == "V") } {
                            set foundVaV 1
                            append Var(fsdbOptParsed) " \{+msv+vaV\}"
                        } else {
                            append Var(fsdbOptParsed) " \{+msv+va$va\}"
                        }
                    }
                    if { $Var(VA) == "" } {
                        append Var(fsdbOptParsed) " \{+msv+va\}"
                    }
                    set needExtraMsv 0
                }
                if { $needExtraMsv } {
                    append Var(fsdbOptParsed) " \{+msv+v\}"
                    set foundV 1
                }
                if { ($foundI && !$foundVaI) || ($foundV && !$foundVaV) } {
                    append Var(fsdbOptParsed) " \{+msv+va=unify\}"
                }
                set fidToMsv($fid) "on"
            }
            if [info exist Var(dumpMDA)] {
                append Var(fsdbOptParsed) " \{+mda\} \{+packedmda\}"
            }
            set siglist [string trim $siglist]
            regsub -all {\n} $siglist { } siglist
            set len [llength $siglist]
            set i 0
            set cmdStr "fsdbDumpvars \{$depth\} "
            set badSignals ""
            set goodSignals ""
            set badSigNum 0
            if { $len == 1 && [string match {\{*\}} $siglist] == 0 } {
                if { $siglist == "/" || $siglist == "." } {
                    append cmdStr " {/} $Var(fsdbOptParsed)"
                } else {
                    set showCmd "show -fullname \{$siglist\}"
                    set showMsg ""
                    if { ![catch {eval $showCmd} showMsg] } {
                        set head [string length $cmdStr]
                        set tail [string length $Var(fsdbOptParsed)]
                        foreach {name fullname} $showMsg {
                            if { $head + $tail + 1 + [string length $goodSignals] + [string length $fullname] > 1024 } {
                                set cmdStrTmp $cmdStr
                                append cmdStrTmp "$goodSignals"
                                append cmdStrTmp " $Var(fsdbOptParsed)"
                                if { [catch {eval $cmdStrTmp} msg] } {
                                    return -code error $msg
                                }
                                set goodSignals "{$fullname} "
                            } else {
                                append goodSignals "{$fullname} "
                            }
                        }
                        append cmdStr "$goodSignals"
                        append cmdStr " $Var(fsdbOptParsed)"
                    } else {
                        append cmdStr "\"$siglist\" $Var(fsdbOptParsed)"
                    }
                }
                if { [catch {eval $cmdStr} msg] } {
                    return -code error $msg
                }
                ;# store the list of signals/scopes added and associate an index
                set rtn [_storeAddList $siglist $fid]
            } else {
                while { $i < $len } {
                    ;# FIXME : need to handle the escaped id
                    set sig [lindex $siglist $i]
                    if { $sig == "/" || $sig == "." } {
                        append goodSignals " {/} "
                        incr i
                        continue
                    }
                    set showCmd "show -fullname {$sig}"
                    set showMsg ""
                    if { ![catch {eval $showCmd} showMsg] } {
                        set head [string length $cmdStr]
                        set tail [string length $Var(fsdbOptParsed)]
                        foreach {name fullname} $showMsg {
                            if { $head + $tail + 1 + [string length $goodSignals] + [string length $fullname] > 1024 } {
                                set cmdStrTmp $cmdStr
                                append cmdStrTmp "$goodSignals"
                                append cmdStrTmp " $Var(fsdbOptParsed)"
                                if { [catch {eval $cmdStrTmp} msg] } {
                                    return -code error $msg
                                }
                                set goodSignals "{$fullname} "
                            } else {
                                append goodSignals "{$fullname} "
                            }
                        }
                    } else {
                        if { $badSignals == "" } {
                            append badSignals $sig
                        } else {
                            append badSignals ", $sig"
                        }
                        incr badSigNum
                    }
                    incr i
                }
                if { $badSigNum > 0 } {
                    if { $badSigNum > 1 } {
                        set badSignals ": Objects $badSignals are not found"
                    } else {
                        set badSignals ": Object $badSignals is not found"
                    }
                }
                if { $goodSignals != "" || $len == 0 } {
                    if { $badSignals != "" } {
                        puts "Warning$badSignals. Ignored."
                    }
                    append cmdStr " $goodSignals $Var(fsdbOptParsed) "
                    if { [catch {eval $cmdStr} msg] } {
                        return -code error $msg
                    }
                    ;# store the list of signals/scopes added and associate an index
                    set rtn [_storeAddList $siglist $fid]
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-DUMP-OBJ-NOT-FOUND "Error$badSignals"]
                }
            }
        }
    } elseif { $type == "ZTDB" } {
        if [info exists Var(Load_selection)] { ;# must be dynamic_probe for now
            if [catch {synUtils::sendTool _icl_simxlzebu_dump "LOADSELECTION" $Var(Load_selection)} err] {
                return -code error $err
            }
            if {[isSimxlAlwaysDumpOn] && [lsearch -exact $ztdbFidPendingEnable $fid]==-1} {
                lappend ztdbFidPendingEnable $fid
            }
            return $err
        }
        if [info exists Var(Add_value_set)] {
            set do_add 0
            set siglist $Var(Add_value_set)
        } else {
            set do_add 1
        }
        if { [string equal -nocase $ztdbOriginalType($fid) "qiwc"]  && $do_add } {
            if { [catch {synUtils::sendTool _icl_simxlzebu_dump "ADD" $zebuFid($fid) $siglist $depth "qiwc" [synopsys::env scope] $openFiles($ztdb2fsdb($fid))} err] } {
                return -code error $err
            }
        } else {
            if { [catch {synUtils::sendTool _icl_simxlzebu_dump "ADD" $zebuFid($fid) $siglist} err] } {
                return -code error $err
            }
        }
        if {[isSimxlAlwaysDumpOn] && [lsearch -exact $ztdbFidPendingEnable $fid]==-1} {
            lappend ztdbFidPendingEnable $fid
        }
        set rtn [_storeAddList $siglist $fid]
    }
}

;#
;# Change the Default vpd dump filter
;#
proc dump::_changeDefaultFilter {} {
    variable force
    variable Var
    set dumpFilterFlag  [expr 0x02000000 ]
    if {[info exists Var(FilterList)]} {
        set force [expr [ eval _decodeFilterOptions] + $dumpFilterFlag]
    } else {
        set force [ expr 0x1fe + $dumpFilterFlag]
    }

    set rtn [synUtils::sendTool _icl_dumpFilter 1 $force]

    return $rtn
}

;#
;# get the Default vpd dump filter
;#
proc dump::_getDefaultFilter {} {

    set rtn [synUtils::sendTool _icl_dumpFilter 0 0]

    return $rtn
}

;#
;#  tuck away the list of signals/scopes associated with a particular index
;#
proc dump::_storeAddList {elements fid} {
    variable dump
    variable dumpList
    variable _dTrace

    set dumpList($fid,$dump(index)) $elements
    set dump($dump(index)) $fid,$dump(index)

    set rtnValue $dump(index)
    incr dump(index)


    if { $_dTrace } {
        puts "entry dumpList($fid,$dump(index)) has '$dumpList($fid,$dump(index))'"
        puts "max dump(index) is now '$dump(index)'"
    }

    return $rtnValue
}


;#
;#  Display the information for a specific dump index or ALL
;#
proc dump::_listing {index} {
}


;#
;#  Close a dump file using the fid specified.
;#  Return ok on success, error on failure.
;#
proc dump::_closeDumpFile {} {
    variable Var
    variable openFiles
    variable fidToType
    variable fidToMsv
    variable zebuFid
    variable ztdb2fsdb
    variable ztdbOriginalType
    variable ztdbStatus
    variable ztdbFidPendingEnable

    set fid $Var(Close)
    if [string match -nocase $Var(Close) "ALL"] {
        set fsdb 0
        foreach fid [array names openFiles] {
            if { $fidToType($fid) == "FSDB" } {
                incr fsdb
                set file $openFiles($fid)
                set type $fidToType($fid)
                _removeType $fid
                _decrFileID $fid $type

            } else {
                set Var(Close) $fid
                _closeDumpFile
            }
        }
        if { $fsdb > 0 && [catch {eval "fsdbDumpFinish"} msg]} {
            return -code error $msg
        }
        if [info exists fidToMsv] { array unset fidToMsv }
    } else {
        set fid [_verifyFID $fid]
        set file $openFiles($fid)
        set type [ _getType $fid ]
        if { $type == "FSDB" } {
            set msg "'dump -close' on specified FSDB file"
            synUtils::ucliMsgReportWarn UCLI-DUMP-FSDB-IGNORE $msg
            return
        } elseif { $type == "ZTDB" } {
            if { [catch {synUtils::sendTool _icl_simxlzebu_dump "CLOSE" $zebuFid($fid)} err] } {
                return -code error $err
            }
            if { [set ztdb2fsdb($fid)] != -1 } {
                dump -flush -fid [set ztdb2fsdb($fid)]
                dump -disable -fid [set ztdb2fsdb($fid)]
                array unset ztdb2fsdb $fid
            }
            _removeType $fid
            _decrFileID $fid $type
            if {[isSimxlAlwaysDumpOn] && [set idx [lsearch -exact $ztdbFidPendingEnable $fid]]!=-1} {
                set ztdbFidPendingEnable [lreplace $ztdbFidPendingEnable $idx $idx]
            }
            array unset ztdbOriginalType $fid
            array unset ztdbStatus $fid
            return
        }
        set options "{$file} {$type}"

        set type [_getType $fid]
        _removeType $fid   ;# delete entr btw fid -> type

        ;# remove dump filename from 'env' array
        append fileName [string tolower $type] "File"
        ;#synEnv::setValue $fileName ""
        synEnv::unsetValue $fileName

        _decrFileID $fid $type
        return [synUtils::sendTool _icl_dumpClose $options]
    }
}


;#
;#  Switch VPD files, on return update the new name in use.
;#
proc dump::_switchDumpFile {} {
    variable Var
    variable openFiles

    if [info exists Var(Fid)] {
        set fid $Var(Fid)
    } else {
        set fid [_verifyFID {}]
    }
    set type [_getType $fid]

    if { $type == "FSDB" } {
        foreach id [array names openFiles "FSDB*"] {
            if { $openFiles($id) == $Var(Switch) } {
                return -code error [synUtils::ucliMsgReport UCLI-015 $Var(Switch) " "]
            }
        }
        set cmdStr "fsdbSwitchDumpfile $Var(Switch) +fsdbfile+$openFiles($fid)"
        if { [catch {eval $cmdStr} msg] } {
            return -code error $msg
        }
        set openFiles($fid) $Var(Switch)
        return $fid
    }
    if { ! [string equal -nocase $type VPD] } {
        return -code error [synUtils::ucliMsgReport UCLI-016 VPD]
    }
    if { ! [info exists openFiles($fid)] } {
        ;# dump file not open
        return -code error [synUtils::ucliMsgReport UCLI-016 ""]
    }

    set rtn [eval synUtils::sendTool _icl_dumpSwitch $Var(Switch) ]

    ;#  For PVPD, we don't support 'dump -switch' command, and we return a
    ;#  special string "__pvpd__". Keep the old file name
    if { [string equal "$rtn" "__pvpd__"] } {
        set rtn $openFiles($fid)
    } elseif { [string equal "$rtn" ""] } {
        ;#dump file switch failed
        return -code error [synUtils::ucliMsgReport UCLI-017]
    }

    set openFiles($fid) $rtn
    return $rtn
}

;#
;# dump -power on/off
;#
proc dump::_dumpPower {} {
    variable Var
    variable openFiles
    # verify that a legal value was specified
    if { ! ([synUtils::matches "on"  $Var(Power)] || \
                [synUtils::matches "off" $Var(Power)] ) } {
        ;#flag value missing or incorrect
        return -code error [synUtils::ucliMsgReport  UCLI-001  "-power" $Var(Power) "on/off" dump]
    }
    set fid ""
    if [info exists Var(Fid)] {
        set fid $Var(Fid)
    }
    set fid [_verifyFID $fid]
    if { [_getType $fid] != "FSDB" } {
        set rtn [synUtils::sendTool _icl_dumpPower $Var(Power)]
    } else {
        if { [string match -nocase $Var(Power) "on"] } {
            set cmdStr "fsdbDumpvars \{+power\} \{+fsdbfile+$openFiles($fid)\}"
            if { [catch { eval $cmdStr} rtn] } {
                return -code error $rtn
            }
        } else {
            synUtils::ucliMsgReportWarn UCLI-DUMP-POWER-UNSUP
        }
        set rtn ""
    }
    return $rtn
}

;#
;#  dump -powerstate on/off. Dump Low Power Power Domain State signals, PST signals, and PST supply signals
;#
proc dump::_dumpPowerState {} {
    variable Var
    variable openFiles

    # verify that a legal value was specified
    if { ! ([synUtils::matches "on"  $Var(PowerState)] || \
                [synUtils::matches "off" $Var(PowerState)] ) } {
        ;#flag value missing or incorrect
        return -code error [synUtils::ucliMsgReport  UCLI-001  "-powerstate" $Var(PowerState) "on/off" dump]
    }
    ;# verify that a fileID was given
    if { ! [info exists Var(Fid)] } {
        ; # If only one file has been opened, pick that file;
        ; # If no file has been opened, check for runtime arg '-vpd_file'.
        ; # If not, open a default one with name == "inter.vpd", type == VPD
        ; # If multiple files have been opened, error out
        if { ![info exists openFiles] || [array size openFiles] == 0 } {
            set Var(File)  [synUtils::sendTool _icl_getRTVpdFileName ]
            if { $Var(File) == "" } {
                set Var(File) "inter.vpd"
            }
            set Var(Type) "VPD"
            _openFile
        }
        if { [array size openFiles] != 1 } {
            ;#multiple file id
            return -code error [synUtils::ucliMsgReport UCLI-046 ]
        }
        ; # pick the only fid as default
        foreach index [array names openFiles] {
            set fid $index;
            ; # Verify its type must be VPD
            set type [ _getType $fid ]
            if { $type != "VPD"} {
                return -code error [synUtils::ucliMsgReport UCLI-156 ]
            }
            break;
        }
    } else {
        # verify a valid 'fid' was given
        set fid [_verifyFID $Var(Fid)]
    }

    if { [synUtils::matches "off" $Var(PowerState)] } {
        if { [_getType $fid] != "FSDB" } {
            ;# execute UCLI command "ucli% call {$vcdpluspowerstateoff}"
            return [call {$vcdpluspowerstateoff}]
        } else {
            synUtils::ucliMsgReportWarn UCLI-DUMP-POWER-UNSUP
            return
        }
    }

    if { [_getType $fid] == "FSDB" } {
        set cmdStr "fsdbDumpvars \{+power\} \{+fsdbfile+$openFiles($fid)\}"
        if { [catch { eval $cmdStr} rtn] } {
            return -code error $rtn
        }
        set rtn ""
    } else {
        set rtn [synUtils::sendTool _icl_dumpPowerState $openFiles($fid)]
    }
    return $rtn
}

;#
;#  Enable force event dumping.
;#  Return ok on success, error on failure.
;#
proc dump::_forceEventCapture {} {
    variable Var
    variable openFiles

    # verify that a legal value was specified
    if { ! ([synUtils::matches "on"  $Var(ForceEvent)] || \
                [synUtils::matches "off" $Var(ForceEvent)] ) } {

        ;#flag value missing or incorrect
        return -code error [synUtils::ucliMsgReport  UCLI-001  "-forceEvent" $Var(ForceEvent) "on/off" dump ]
    }

    # can't be combined with -add etc.
    if { [info exists Var(Add)] ||
        [info exists Var(Fanin)] } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-forceEvent" "-add" dump]
    }

    set force_event $Var(ForceEvent)

    # verify a valid 'fid' was given
    if [ info exists Var(Fid) ] {
        set fid [_verifyFID $Var(Fid)]
    } else {
        set fid [_verifyFID ""]
    }
    set file $openFiles($fid)
    set type [ _getType $fid ]
    if { $type == "FSDB" } {
        return -code error [synUtils::ucliMsgReport UCLI-DUMP-TYPE-INVALID "-forceEvent" "$type" ]
    }
    set options "{$force_event} {$file} {$type}"
    if {[catch {synUtils::sendTool _icl_dumpForceEvent $options} rtn]} {
        return -code error $msg
    } else { return $force_event }



    return $rtn
}

;#
;#  Disable a dump file using the fid specified.
;#  Return ok on success, error on failure.
;#
proc dump::_disableDumpFile {} {
    variable Var
    variable openFiles
    variable fidToType
    variable zebuFid
    variable ztdb2fsdb
    variable ztdbStatus
    variable ztdbOriginalType
    variable ztdbFidPendingEnable

    ;# if Var(Fid) exists ==> fid
    ;# if not, try fid in Var(Disable) 
    set fid ""
    if [info exists Var(Fid)] {
        set fid [_verifyFID $Var(Fid)]
    }
    if { $fid == "" } {
        if [info exists Var(Disable)] {
            set fid $Var(Disable)
        }
    }
    if [string match -nocase $fid "ALL"] {
        foreach id [array names openFiles] {
            if { $fidToType($id) == "FSDB" } {
                set cmdStr "fsdbDumpoff \{+fsdbfile+$openFiles($id)\}"
                if [catch {eval $cmdStr} rtn] {
                    return -code error $rtn
                }
            } elseif { $fidToType($id) == "ZTDB" } {
                if ![catch {synUtils::sendTool  _icl_simxlzebu_dump "DISABLE" $zebuFid($id)} rtn] {
                    set ztdbStatus($id) "off"
                }
            } else {
                set options "\{$openFiles($id)\}"
                set rtn [synUtils::sendTool _icl_dumpDisable $options]
            }
        }
        set ztdbFidPendingEnable ""
    } else {
        set fid [_verifyFID $fid]
        set file $openFiles($fid)
        set options "{$file}"
        set type $fidToType($fid)

        if { $type == "FSDB" } {
            set cmdStr "fsdbDumpoff \{+fsdbfile+$file\}"
            if [catch {eval $cmdStr} rtn] {
                return -code error $rtn
            }
        } elseif { $type == "ZTDB" } {
            if { [catch {synUtils::sendTool  _icl_simxlzebu_dump "DISABLE" $zebuFid($fid)} rtn] } {
                return -code error $rtn
            }
            if { [info exists ztdb2fsdb($fid)] && ($ztdb2fsdb($fid) != -1) } {
                dump -disable -fid [set ztdb2fsdb($fid)]
            }
            set ztdbStatus($fid) "off"
            if {[isSimxlAlwaysDumpOn] && [set idx [lsearch -exact $ztdbFidPendingEnable $fid]]!=-1} {
                set ztdbFidPendingEnable [lreplace $ztdbFidPendingEnable $idx $idx]
            }
        } else {
            set rtn [synUtils::sendTool _icl_dumpDisable $options]
        }

        return $rtn
    }
}

;#
;#  Enable a dump file using the fid specified.
;#  Return ok on success, error on failure.
;#
proc dump::_enableDumpFile {} {
    variable Var
    variable openFiles
    variable fidToType
    variable zebuFid
    variable ztdb2fsdb
    variable ztdbStatus
    variable ztdbOriginalType
    variable ztdbFidPendingEnable

    ;# if Var(Fid) exists ==> fid
    ;# if not, try fid in Var(Disable)
    set fid ""
    if [info exists Var(Fid)] {
        set fid [_verifyFID $Var(Fid)]
    }
    if { $fid == "" } {
        if [info exists Var(Enable)] {
            set fid $Var(Enable)
        }
    }
    if [string match -nocase $fid "ALL"] {
        foreach id [array names openFiles] {
            if { $fidToType($id) == "FSDB" } {
                set cmdStr "fsdbDumpon \{+fsdbfile+$openFiles($id)\}"
                if [catch {eval $cmdStr} rtn] {
                    return -code error $rtn
                }
            } elseif { $fidToType($id) == "ZTDB" } {
                if ![catch {synUtils::sendTool  _icl_simxlzebu_dump "ENABLE" $zebuFid($id)} rtn] {
                    set ztdbStatus($id) "on"
                }
            } else {
                set options "\{$openFiles($id)\}"
                set rtn [synUtils::sendTool _icl_dumpEnable $options]
            }
        }
        set ztdbFidPendingEnable ""
    } else {
        set fid [_verifyFID $fid]
        set file $openFiles($fid)
        set options "{$file}"
        set type $fidToType($fid)

        if { $type == "FSDB" } {
            set cmdStr "fsdbDumpon \{+fsdbfile+$file\}"
            if [catch {eval $cmdStr} rtn] {
                return -code error $rtn
            }
        } elseif { $type == "ZTDB" } {
            if { [catch {synUtils::sendTool  _icl_simxlzebu_dump "ENABLE" $zebuFid($fid)} rtn] } {
                return -code error $rtn
            }
            if { [info exists ztdb2fsdb($fid)] && ($ztdb2fsdb($fid) != -1) } {
                dump -enable -fid $ztdb2fsdb($fid)
            }
            set ztdbStatus($fid) "on"
            if {[isSimxlAlwaysDumpOn] && [set idx [lsearch -exact $ztdbFidPendingEnable $fid]]!=-1} {
                set ztdbFidPendingEnable [lreplace $ztdbFidPendingEnable $idx $idx]
            }
        } else {
            set rtn [synUtils::sendTool _icl_dumpEnable $options]
        }

        return $rtn
    }
}

proc dump::isSimxlAlwaysDumpOn {} {
    variable simxlAlwaysDumpOn
    variable ztdbFidPendingEnable
    if $simxlAlwaysDumpOn==-1 {
        if { ![catch {synUtils::sendTool _icl_simxlzebu_dump "IS_ALWAYS_DUMP_ON"} rtn] && $rtn == 1 } {
            # need to record ZTDB fids that pending '-enable' in run/next/step
            set simxlAlwaysDumpOn 1
        } else {
            set simxlAlwaysDumpOn 0
        }
        set ztdbFidPendingEnable ""
    }
    return $simxlAlwaysDumpOn
}

proc dump::SimXLPendingEnable {} {
    variable zebuFid
    variable ztdb2fsdb
    variable ztdbStatus
    variable ztdbFidPendingEnable
    watch::simXLAdvanceTickClockWithStopMask
    if ![isSimxlAlwaysDumpOn] return
    foreach fid $ztdbFidPendingEnable {
        if ![catch {synUtils::sendTool  _icl_simxlzebu_dump "ENABLE" $zebuFid($fid)} rtn] {
            if { [info exists ztdb2fsdb($fid)] && ($ztdb2fsdb($fid) != -1) } {
                catch {dump -enable -fid $ztdb2fsdb($fid)}
            }
            set ztdbStatus($fid) "on"
        }
    }
    set ztdbFidPendingEnable ""
}

;#
;#   Turn on/off delta cycle capture
;#
proc dump::_deltaCycleCapture {} {
    variable Var
    variable openFiles

    # verify that a legal value was specified
    if { ! ([synUtils::matches "on"  $Var(Delta)] || \
                [synUtils::matches "off" $Var(Delta)] ) } {
        return -code error [synUtils::ucliMsgReport UCLI-001 "-deltaCycle" $Var(Delta) "on/off" dump]
    }

    # can't be combined with -add etc.
    if { [info exists Var(Add)] ||
        [info exists Var(Fanin)] } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-deltaCycle" "-add" dump]
    }

    # ready to send command to the tool
    set delta $Var(Delta)
    # verify a valid 'fid' was given
    if [ info exists Var(Fid) ] {
        set fid [_verifyFID $Var(Fid)]
    } else {
        set fid [_verifyFID ""]
    }
    set file $openFiles($fid)
    set type [ _getType $fid ]
    if { $type == "FSDB" } {
        if { $delta == "on" } {
            set cmdStr "fsdbDumpon +glitch +fsdbfile+$file"
        } else {
            set cmdStr "fsdbDumpoff +glitch +fsdbfile+$file"
        }
        if { [catch { eval $cmdStr } msg] } {
            return -code error $msg
        }
        return $delta
    }
    set options "{$delta} {$file} {$type}"
    if {[catch {synUtils::sendTool _icl_dumpDeltaCycle $options} rtn]} {
        set msg "Error processing request '-delta $delta'"
        return -code error $msg
    } else { return $delta }
}


;#
;#  Verify that a valid FID was passed in.
;#  Return the FID converted to uppercase (as needed by 'openFiles')
;#
proc dump::_verifyFID { fid } {
    variable openFiles
    set fid [string toupper $fid]
    if { $fid == "" } {
        if { [array size openFiles] == 1} {
            foreach index [array names openFiles] {
                set fid $index;
                break;
            }
        }
    }
    if {![info exists openFiles($fid)]} {
        return -code error [synUtils::ucliMsgReport UCLI-065 $fid ]
    }
    return $fid
}

;#
;# Interval Flush
;#
proc dump::_intervalProcess {} {
    variable Var
    variable openFiles

    if [ info exists Var(Fid) ] {
        set fid [_verifyFID $Var(Fid)]
    } else {
        set fid [_verifyFID ""]
    }
    set type [_getType $fid]
    if { $type == "ZTDB" } {
        return
    }
    set file $openFiles($fid)
    if { $Var(IsIntervalSimTime) == 1 } {
        ;# dump -interval_simTime
        if { $type == "FSDB" } {
            set cmdStr "fsdbDumpflush \{+fsdbfile+$openFiles($fid)\} \{+sim_period+$Var(Interval)\}"
            if { [catch {eval $cmdStr} rtnval] } {
                return -code error $rtnval
            }
            return
        } else {
            return [synUtils::sendTool _icl_dumpInterval $Var(Interval) $file 1]
        }
    }

    if { $Var(Interval) == "" } {
        return -code error [synUtils::ucliMsgReport UCLI-001 "-interval" "" "a positive 'seconds' time value" dump ]
    }

    set result  [regexp {[+]?([0-9]+)} $Var(Interval) match seconds ]
    if { [string equal $Var(Interval) $match] } {
        if { $type == "FSDB" } {
            set cmdStr "fsdbDumpflush \{+fsdbfile+$openFiles($fid)\} \{+period+$Var(Interval)\}"
            if { [catch {eval $cmdStr} rtnval] } {
                return -code error $rtnval
            }
            return
        } else {
            return [synUtils::sendTool _icl_dumpInterval $seconds $file 0]
        }

    } else {
        return -code error [synUtils::ucliMsgReport UCLI-001 "-interval" $Var(Interval) "a positive 'seconds' time value"  dump]
    }
}

;#  Force a flush of a particular file
proc dump::_flushProcess { {isFlushAll 0} } {
    variable Var
    variable openFiles
    variable zebuFid
    variable ztdb2fsdb

    ;# verify that the 'fid' given was not 'all' (future support)
    if { [string match -nocase "all" $Var(Flush)] } {
        return -code error [synUtils::ucliMsgReport UCLI-001 "-flush" all "a particular 'fid'"  dump]
    }

    # verify a valid 'fid' was given
    set fid [_verifyFID $Var(Flush)]
    set type [ _getType $fid ]
    set options "{$openFiles($fid)} {$type}"
    if { ($type != "FSDB") && ($type != "ZTDB") } {
        set rtnval [synUtils::sendTool _icl_dumpFlush $options]
    } elseif { $type == "FSDB" } {
        ;# set cmdStr "fsdbDumpflush \{+fsdbfile+$openFiles($fid)\} "
        set cmdStr "fsdbDumpflush"
        if { [catch {eval $cmdStr} rtnval] } {
            return -code error $rtnval
        }
    } else {
        set from ""
        set to ""
        if !$isFlushAll {
            if [info exist Var(From)] { set from $Var(From) }
            if [info exist Var(To)] { set to $Var(To) }
        }
        if { [catch {synUtils::sendTool  _icl_simxlzebu_dump "FLUSH" $zebuFid($fid) $from $to} rtnval] } {
            return -code error $rtnval
        }
        if { !$isFlushAll && [set ztdb2fsdb($fid)] != -1 } {
            dump -flush -fid [set ztdb2fsdb($fid)]
        }
        if { $rtnval != "" } {
            watch::_processZebuCallbacks $rtnval 1
            set rtnval ""
        }
        # C API with from/to not working for now
        # Hence just return the input from/to values
        # TODO: get from/to return values from simv
        if { $from != "" || $to != "" } {
            if { $from == "" } { set from 0 }
            if { $to == "" } { set to 0 }
            set rtnval "$from $to"
        }
    }
    return $rtnval
}

proc dump::_flushAllFiles {} {
    variable Var
    variable openFiles
    set names [array names openFiles]
    foreach id $names {
        set Var(Flush) $id
        _flushProcess 1
    }
}

proc dump::flushAllFilesOnce { args } {
    variable NeedFlush
    if { $NeedFlush & 1 } {
        _flushAllFiles
        set NeedFlush 2
    }
}
;#
;# This routine is called when processing batch files that have a
;# long sequence of "dump -add" calls.  One flush is done for the
;# first -add call, and then one flush is done just prior to a run,
;# step or next cmd.  (Batch mode performance is improved by
;# suppressing the intermediate flush calls.)
;#
proc dump::_registerForFlushCB {} {
    variable NeedFlush

    if { ( $NeedFlush & 1 ) == 0 } {
        ;# first call ... flush all files
        _flushAllFiles
        set NeedFlush [expr $NeedFlush | 1]

    } elseif { ( $NeedFlush & 2 ) == 0 } {
        ;# second call ... register for flush callback
        foreach cmd { run step next } {
            register::preCommandAdd synopsys::$cmd dump::flushAllFilesOnce
        }
        set NeedFlush [expr $NeedFlush | 2]
    }
}

;#
;#  Process an 'autoflush' specification
;#  Autoflush requests that dump files get flush whenever tool stops
;#
proc dump::_autoflushProcess {} {
    variable Var
    variable openFiles

    if [ string match -nocase $Var(Autoflush) "on" ] {
        _registerAutoflush
    } elseif [ string match -nocase $Var(Autoflush) "off" ] {
        _removeAutoflush
    } else {
        return -code error [synUtils::ucliMsgReport UCLI-001 "-autoflush" $Var(Autoflush) "on/off" dump]
    }
}


proc dump::_registerAutoflush {} {
    variable Var
    variable fileID
    variable openFiles

    ;# if no '-fid' is specified then ALL files are autoflushed
    if [ info exists Var(Fid)] {
        if [string match -nocase $Var(Fid) "ALL"] {
            puts "'-autoflush $Var(Autoflush) -fid $Var(Fid)' not supported"
            return
        }
    } else {
        set Var(Fid) "" ;# soften -fid requirement if only one file open
    }

    # verify a valid 'fid' was given
    set fid [_verifyFID $Var(Fid)]
    set file $openFiles($fid)
    set type [ _getType $fid ]
    if { $type == "FSDB" } {
        return -code error [synUtils::ucliMsgReport  UCLI-DUMP-TYPE-INVALID  "-autoflush" "$type" ]
    }

    set cmd "synUtils::autoFlush $file $type"
    synUtils::registerStopEvent flush,$file $cmd

    # cause a flush to occur now
    set rtn [synUtils::autoFlush $file $type]

    return
}


proc dump::_removeAutoflush {} {
    variable Var
    variable openFiles

    # remove the specific registered 'autoflush'
    if { ![ info exists Var(Fid)] } {
        set Var(Fid) ""
    }

    #verify a valid 'fid' was given
    set fid [_verifyFID $Var(Fid)]
    set file $openFiles($fid)
    set type [ _getType $fid ]
    if { $type == "FSDB" } {
        return -code error [synUtils::ucliMsgReport UCLI-DUMP-TYPE-INVALID  "-autoflush" "$type" ]
    }
    synUtils::removeRegisterStopEvent flush,$file
    return
}



;#  decode the xxx and yyy args in ump -add -filter=xxx,yyy
;#  Variable  - will not dump VHDL variables  <= 0x0002
;#  Generic - will not dump VHDL generics <= 0x0004
;#  Constant - will not dump VHDL variables <= 0x0008
;#  Pack_VH  - will not dump VHDL package internals   <= 0x0010
;#  Parameter - will not dump verilog Parameters  <= 0x0020
;#  Define_Cell  - will dump only ports of 'celldefine modules  <= 0x0040
;#  Y_Cell_Lib   - will dump only ports of simv -y libraries  <= 0x0080
;#  Specify -  will dump only ports of modules with specify blocks <= 0x0100
;#  CellInternal -  conbines Specidy + Y_Cell_Lib + Define_Cell <= 0x01c0
;#  Child_Cell -  will dump not dump ports of children of cells requires Celldefine, Y_Cell_Lib or Specify <= 512
;#  Real  - will not dump verilog reals <= 0x0400
;#
;#  Note numerical values for filters need to match values in vspcommon__.h
proc dump::_decodeFilterOptions {} {
    variable Var

    set VarArg 0
    set GenArg 0
    set ConstArg 0
    set PackArg 0
    set ParamArg 0
    set CellDefArg 0
    set YCellArg 0
    set SpecArg 0
    set SubCellArg 0
    set RealArg 0

    if {![ info exists Var(FilterList)]} {
        return 0
    }

    set optCommaList  $Var(FilterList)

    set optSpaceList  [string map { , " "} $optCommaList]

    foreach curArg $optSpaceList {

        set filerLen [string length $curArg ]

        if { $filerLen <= 8 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Variable" $curArg ] == 0 } {
            set VarArg     [expr 0x002 ]
        } elseif { $filerLen <= 7 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Generic" $curArg ] == 0 } {
            set GenArg     [expr 0x004 ]
        } elseif { $filerLen <= 8 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Constant" $curArg ] == 0 } {
            set ConstArg   [expr 0x008 ]
        } elseif { $filerLen <= 7 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Pack_VH" $curArg ] == 0 } {
            set PackArg    [expr  0x010 ]
        } elseif { $filerLen <= 9 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Parameter" $curArg ] == 0 } {
            set ParamArg   [expr  0x020 ]
        } elseif { $filerLen <= 11 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Define_Cell" $curArg ] == 0 } {
            set CellDefArg [expr  0x040 ]
        } elseif { $filerLen <= 10 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Y_Cell_Lib" $curArg ] == 0 } {
            set YCellArg   [expr  0x080 ]
        } elseif { $filerLen <= 7 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Specify" $curArg ] == 0 } {
            set SpecArg    [expr  0x100 ]
        } elseif { $filerLen <= 10 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Child_Cell" $curArg ] == 0 } {
            set SubCellArg [expr  0x200 ]
        } elseif { $filerLen <= 7 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "Real" $curArg ] == 0 } {
            set RealArg    [expr  0x400 ]
        } elseif { $filerLen <= 11 && $filerLen >= 3 && [ string compare -nocase -length $filerLen "CellInternal" $curArg ] == 0 } {
            set CellDefArg [expr  0x040 ]
            set YCellArg   [expr  0x080 ]
            set SpecArg    [expr  0x100 ]
        } else {
            ;#arg  unknown or misspelled
            return -code error [synUtils::ucliMsgReport  UCLI-001  $curArg "dump -add ... -filter=<flags>" "Variable, Generic, Constant, Pack_VH, Parameter, Real, Define_Cell, Y_Cell_Lib, Specify, CellInternal and/or, Child_Cell " "dump"]
        }
    }

    return [expr $VarArg + $GenArg + $ConstArg + $PackArg + $ParamArg + $CellDefArg + $YCellArg + $SpecArg + $SubCellArg + $RealArg]
}

;#  convert number into string
proc dump::_getFilterStr { filterNum } {
    set msg " "
    set curNum $filterNum
    set needComma 0
    for {set i 0} {$i < 11} {incr i} {
        set nextNum [expr $curNum/2]
        if { [expr $curNum - ($nextNum * 2)]  == 1 } {
            if { $needComma == 1 } {
                append msg ", "
            }
            switch $i {
                1 { append msg "Variable" }
                2 { append msg "Generic" }
                3 { append msg "Constant" }
                4 { append msg "Pack_VH" }
                5 { append msg "Parameter" }
                6 { append msg "Define_Cell" }
                7 { append msg "Y_Cell_Lib" }
                8 { append msg "Specify" }
                9 { append msg "Child_Cell" }
                10 { append msg "Real" }
            }
            set needComma 1
        }
        set curNum $nextNum
    }
    return $msg
}

#-----------------------------------------------------------------
#  Man/help for 'fanin'
#-----------------------------------------------------------------

helpdoc set {synopsys::fanin} {
    brief    [dump::_manFaninText]
    usage    [dump::_manFaninUsage]
    options  { subst hidden }
}

proc dump::help_fanin { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg  [_manFaninText ] }
        info { append msg [_manFaninInfo ] }
        usage { append msg [_manFaninUsage ] }
        full { append msg [_manFaninInfo ] }
        examples { append msg [_manFaninInfo ] }
        default { append msg [_manFaninInfo] }
    }
    return $msg
}

proc dump::_manFaninText { } {
    set msg "Extract the fanin cone of the specified signal(s).\n"
    return [string trim $msg]
}

proc dump::_manFaninInfo { } {
    set msg "[_manFaninText]\n"
    append msg "usage:\n"
    append msg "[_manFaninUsage]\n"
    return [string trim $msg]
}

proc dump::_manFaninUsage { } {
    append msg "    fanin <-dump|-list> <list_of_signals> \[-level <levels>\] \[-aggregates\] \[-filter\]\n"
    append msg "        where -dump will dump all the fanin into the vpd, -list (which is the default) will only list the fanin signals.\n"
    append msg "              'list_of_signals' is one or more signal names.\n"
    append msg "              'levels' is the number of logic levels to trace back.\n"
    append msg "                  level=0 (the default) traces all levels of logic.\n"
    append msg "              '-aggregates' includes complex data types.\n"
    append msg "              '-filter' limits type of object dumpped.\n"
    return [string trimright $msg]
}

#-----------------------------------------------------------------
#  Man/help for 'dump'
#-----------------------------------------------------------------

helpdoc set {synopsys::dump} {
    brief    [dump::_manDumpText]
    usage    [dump::_manDumpUsage]
    examples [dump::_manDumpExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: dump::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc dump::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg  [_manDumpText ] }
        info { append msg [_manDumpInfo ] }
        full { append msg [_manDumpFull ] }
        examples { append msg [_manDumpExamples ] }
        default { append msg [_manDumpInfo] }
    }
    return $msg
}

proc dump::_manDumpText { } {
    return "Create/manipulate/close dump value change file information"
}

;#
;#  Return the valid options for the command '-info'
;#
proc dump::_manDumpInfo { } {
    set msg "[_manDumpText]\n"
    append msg "usage: \n"
    append msg "[_manDumpUsage]\n"
    return [string trim $msg]
}

proc dump::_manDumpUsage { } {
    append msg [_manDumpFile]
    append msg [_manDumpAdd]
    append msg [_manDumpClose]
    append msg [_manDumpFlush]
    append msg [_manDumpAutoflush]
    append msg [_manDumpInterval]
    append msg [_manDumpDeltacycle]
    append msg [_manDumpSwitch]
    append msg [_manDumpForceEvent]
    append msg [_manDumpFilter]
    append msg [_manDumpShowFilter]
    append msg [_manDumpPower]
    append msg [_manDumpPowerState]
    append msg [_manDumpSuppressFile]
    append msg [_manDumpSuppressInstance]
    append msg [_manDumpEnable]
    append msg [_manDumpDisable]
    append msg [_manDumpGlitch]
    append msg [_manDumpMsv]
    append msg [_manDumpOpened]
    if [info exists synopsys::env(hasZebu)] { append msg [_manDumpSimXL] }
    return [string trimright $msg]
}


;#
;#  Full help for dump (help -full dump)
;#
proc dump::_manDumpFull {} {
    set msg "[_manDumpInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manDumpExamples]"
    return $msg
}


;#
;#  Dump examples
;#
proc dump::_manDumpExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    # create a dump file
    append msg "$prompt" "set fid \[dump -file dump.vpd -type VPD\]\n"
    append msg "VCD+ Writer 4.4R6 Copyright 1993-2004 Synopsys Inc.\n"
    append msg "VPD0\n"
    # add signals/scopes to dump file
    append msg "$prompt" "dump -add \[senv scope\] -depth 2 -fid \$fid \n"
    append msg "1\n"
    append msg "$prompt" "dump -add top.design.CPU -depth 0 -fid \$fid \n"
    append msg "2\n"
    # turn on autoflushing
    append msg "$prompt" "dump -autoflush on -fid \$fid \n\n"
    # check if '-deltaCycle' supported
    if { [synUtils::checkSupported delta _ICL] } {
        append msg "$prompt" "dump -deltaCycle on -fid VPD0 \n"
        append msg "on\n"
    }
    # advance simulation
    append msg "$prompt" "run -relative 100\n"
    append msg "Run point triggered at time 100; \n"
    # switch to another file
    append msg "$prompt" "dump -switch next.vpd\n"
    append msg "next.vpd"
    # close the file
    append msg "$prompt" "dump -close\n"
    # force event
    append msg "$prompt" "dump -forceEvent on \$fid\n"
    append msg "on\n"
    append msg "\n"

    return $msg
}

#  Display dump -file <name> -type <file_type>
proc dump::_manDumpFile { } {
    set msg ""
    if [info exists synopsys::env(hasZebu)] { 
        append msg "    dump -file <name> \[-type <file_type>\] \[-msv on|off\] \[-driverClk\]\n"
    } else {
        append msg "    dump -file <name> \[-type <file_type>\] \[-msv on|off\]\n"
    }
    append msg "        where 'name' is a filename (e.g. dump.vpd)\n"
    append msg "              'file_type' currently only VPD, EVCD and FSDB are supported.\n"
    append msg "                  if '-type <file_type>' is not used, it will use the default dump type.\n"
    append msg "                  Default dump type is [config dumpdefault].\n"
    append msg "                  When SNPS_SIM_DEFAULT_GUI env var is set to verdi, then the default dump is set FSDB.\n"
    append msg "                  When SNPS_SIM_DEFAULT_GUI env var is set to dve, then the default dump is set VPD.\n"
    append msg "              'file_type' should be FSDB when '-msv' is used, or '-msv' will be ignored and give warnings.\n"
    if [info exists synopsys::env(hasZebu)] {
        append msg "              '-driverClk' can be used for dynamic_probe waveform, see ZEBU docs\n"
    }
    append msg "        The result of this command is a file ID (fid)\n"
    return $msg
}

#  Display dump -add <list_of_signals> -fid <fid> -depth <levels>
proc dump::_manDumpAdd { } {
    set msg    "    dump -add <list_of_nids> -fid <fid> -depth <levels> \[-aggregates\] \[-filter\[=<filter list>\]\] \[-ports|-in|-out|-inout\] \[-power\] \[-fsdb_opt <options>\] \[-msv on|off\] \[-i<N>|-iall\] \[-v<N>|-vall\] \[-limit <lim>\] \[-dynamic\] \[-frame_id <fid>\] \[-scope <sn>\]\n"
    append msg "        where 'list_of_nids' is a list of scope or signals\n"
    append msg "              'fid' is a file ID returned when the file was opened 'dump -file'\n"
    append msg "              'levels' is the number of scope levels to dump (only applies to VPD)\n"
    append msg "                    0 dumps all levels of the hierarchy from the current level\n"
    append msg "              '-aggregates' if specified, all complex data types will be dumped too\n"
    append msg "              '-filter\[=<filter list>\]' if specified, limits what is dumpped (see \"dump -filter\")\n"
    append msg "		  '-ports' if specified, only ports will be dumped \n"
    append msg "		  '-ports|-in|-out|-inout' if specified, only (in/out/inout) ports will be dumped\n"
    append msg "              '-power' if specified, low power scopes/signals specified with 'dump -add' will be dumped into VPD file\n"
    append msg "                     irrespective of whether 'dump -power on' is called or not\n"
    append msg "              '-fsdb_opt' if specified, the signals belongs to the options are dumped into FSDB file by fsdbDumpvars\n"
    append msg "              '-msv on' if specified, the analog signals will be dumped into FSDB file by fsdbDumpvars\n"
    append msg "              '-i<N>|-iall|-isub|-v<N>|-vall' if specified, the voltage or current to specific MOS terminal will be dumped by fsdbDumpvars\n"
    append msg "              '-va|-vai|-vav' if specified, the verilog-A objects will be dumped by fsdbDumpvars\n"
    append msg "              '-limit <lim>' limit the size of the FSDB file to 'lim'\n"
    append msg "              '-dynamic indicates the 'list_of_nids' must be class variables\n"
    append msg "              '-frame_id lookup the 'list_of_nids' class variables based on frame ID <fid>\n"
    append msg "              '-scope <sn>' dump the 'list_of_nids' based on the scope named 'sn', if this option is not specifed then the current UCLI scope is assumed.\n"
    return $msg
}

#  Display dump -flush <fid>
proc dump::_manDumpFlush { } {
    set msg    "    dump -flush <fid> \[-fid <fid>\]\n"
    append msg "        where 'fid' is the file ID returned from 'dump -file'\n"
    return $msg
}

#  Display dump -interval <seconds> -fid <fid>
proc dump::_manDumpInterval { } {
    set msg    "    dump -interval <seconds> -fid <fid>\n"
    append msg "        where 'fid' is the file ID returned from 'dump -file'\n"
    append msg "              'seconds' specifies how often to flush the file (wallclock\n"
    append msg "                         time); use zero to disable flushing\n"
    append msg "    dump -interval_simTime <time> -fid <fid>\n"
    append msg "        where 'fid' is the file ID returned from 'dump -file'\n"
    append msg "              'time' specifies how often to flush the file (simulation\n"
    append msg "                         time); use zero to disable flushing\n"
    append msg "              'time' is a <number>\[.<number>\]\[<unit>\]\n"
    append msg "              'unit' is one of \[ s | ms | us | ns | ps | fs \]\n"
    return $msg
}

#  Display dump -autoflush <on | off>
proc dump::_manDumpAutoflush { } {
    set msg    "    dump -autoflush <on | off> -fid <fid> \n"
    append msg "              force a flush of specified dump file \n"
    append msg "              each time control is passed from tool to UCLI\n"
    return $msg
}

#  Display dump -deltaCycle <on | off>
proc dump::_manDumpDeltacycle { } {
    set msg    "    dump -deltaCycle <on | off> -fid <fid> \n"
    append msg "                 turn on/off delta cycle dumping\n"
    return $msg
}
#  Display dump -forceEvent <on | off>
proc dump::_manDumpForceEvent { } {
    ;#set msg    "    dump -forceEvent <on | off> -fid <fid> \n"
    set msg    "    dump -forceEvent <on | off>\n"
    append msg "                 turn on/off force event dumping (VPD only)\n"
    return $msg
}


#  Display dump -close <fid>
proc dump::_manDumpClose { } {
    set msg    "    dump -close\n"
    append msg "        close the VPD file that is currently open.\n"
    return $msg
}

#  Display dump -switch [newName]
proc dump::_manDumpSwitch { } {
    set msg    "    dump -switch \[<newName>\]\n"
    append msg "        where <newName> is the name to use for the new VPD file.\n"
    return $msg
}

#  Display dump -filter[=<filter list>]
proc dump::_manDumpFilter { } {
    set msg    "    dump -filter\[=<filter list>\]\n"
    append msg "        where <filter list> is a comma seperated list without spaces of the following:\n"
    append msg "        Variable, Generic, Constant, Pack_vh, Parameter, Define_cell, Y_cell_lib,\n"
    append msg "        Real, Specify, CellInternal, and Child_Cell \n"
    return $msg
}

#  Display dump -showfilter
proc dump::_manDumpShowFilter { } {
    set msg    "    dump -showfilter\n"
    append msg "        dispays the current default filter in same format as 'dump -filter'.\n"
    return $msg
}

#  Display dump -power on/off
proc dump::_manDumpPower { } {
    set msg    "    dump -power <on | off>\n"
    append msg "        globally turn on/off dump low power scopes/signals into VPD file  in 'dump -add' command.\n"
    return $msg
}

#  Display dump -powerstate on/off
proc dump::_manDumpPowerState { } {
    set msg    "    dump -powerstate <on | off>\n"
    append msg "        turn on/off dump low power Power Domain state signals, PST signals, and PST supply signals into VPD file.\n"
    return $msg
}

#  Display dump -suppress_file
proc dump::_manDumpSuppressFile { } {
    set msg    "    dump -suppress_file <filename>\n"
    append msg "        specify the scopes in file that will not be dumped into FSDB file.\n"
    return $msg
}

#  Display dump -suppress_instance
proc dump::_manDumpSuppressInstance { } {
    set msg    "    dump -suppress_instance <nids>\n"
    append msg "        specify the nids that will not be dumped into FSDB file.\n"
    return $msg
}

#  Display dump -enable
proc dump::_manDumpEnable { } {
    set msg    "    dump -enable \[-fid <fid>\]\n"
    append msg "        enable the specified dump file by fid.\n"
    return $msg
}

#  Display dump -disable
proc dump::_manDumpDisable { } {
    set msg    "    dump -disable \[-fid <fid>\]\n"
    append msg "        disable the specified dump file by fid.\n"
    return $msg
}

#  Display dump -glitch
proc dump::_manDumpGlitch { } {
    set msg    "    dump -glitch <on | off> \[-fid <fid>\]\n"
    append msg "        turn on/off the delta cycle dumping.\n"
    return $msg
}

# Display dump -msv
proc dump::_manDumpMsv { } {
    set msg    "    dump -msv <on | off> \[-fid <fid>\]\n"
    append msg "        turn on/off the analog signal dumping in FSDB\n"
    return $msg
}

#  Display dump -opened
proc dump::_manDumpOpened { } {
    set msg    "    dump -opened\n"
    append msg "        list current opened dump files, fids and dump msv enable or not.\n"
    return $msg
}

# newly added switch for simXL flow
proc dump::_manDumpSimXL { }  {
    set msg    "    These options only apply to simXL and multiple ZTDB are supported:\n"
    append msg "        dump -add_value_set <value_set> -fid <fid>\n"
    append msg "            Adds Value-Sets to a given fid. This command is supported by both FWC and\n"
    append msg "            QiWC technologies. Multiple Value-Set can be added.\n"
    append msg "        dump -load_selection \[<file>\] -fid <fid>\n"
    append msg "            Loads a Selection File to a given fid\n"
    return $msg
}
