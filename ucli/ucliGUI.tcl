#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    ucliGUI.tcl
#    Summary: Synopsys GUI extnsions to UCLI.
#             When Synopsys GUI is present a variable gets set and
#             UCLI behaviour changes to recognize GUI's presence.
#
#    Author:

package require Tcl 8.3

package provide ucliGUI 1.0

namespace eval ucliGUI {

    # package veriables
    variable GUI 0          ;# set to ONE when Synopsys GUI active
    variable curCmdDesignator     ;# empty means default/current design
    variable cmdArgs
    variable commands
    variable vpdAddHierarchy
    variable state
    variable debugPPCmd       ;# debug flag for pp mode comamnds
    variable PPModeCommands   ;# list of PP mode commands

    ;# inputFileLineNumber will be updated by dve as it reads
    ;# a -i file, and reset to 0 at the end
    variable inputFileLineNumber 0

    ;# export only those procs visible from outside
    namespace export guiIsActive guiIsClosing vpdAddHierarchy inputFileLineNo

    ;# global settings

    set debugPPCmd 0
    set state -
    set curCmdDesignator {}

    proc _initCmdOpt {} {
        variable PPModeCommands

        ;#cmdReg::registerCmdOpt ucliGUI ucliGUI::vpdAddHierarchy \
        ;#    {{REQ {-file ASCII} {-depth NBR}} {OPT {-scope ASCII}}} \
        ;#    _icl_vpdAddHierarchy ucliGUI::_parseVPDAddHier \
        ;#    ucliGUI::manvpdAddHier

        set PPModeCommands {}
        lappend PPModeCommands _icl_valueGet
        lappend PPModeCommands _icl_driversGet
        lappend ucliGUI::PPModeCommands _icl_loadsGet

        lappend ucliGUI::PPModeCommands _icl_showFullName
        lappend ucliGUI::PPModeCommands _icl_showParent
        lappend ucliGUI::PPModeCommands _icl_showObject
        lappend ucliGUI::PPModeCommands _icl_showType
        lappend ucliGUI::PPModeCommands _icl_showWhere
        lappend ucliGUI::PPModeCommands _icl_showDomain
        lappend ucliGUI::PPModeCommands _icl_showMailbox
        lappend ucliGUI::PPModeCommands _icl_showSemaphore
        lappend ucliGUI::PPModeCommands _icl_showWildcard
        lappend ucliGUI::PPModeCommands _icl_hasWildCard
        lappend ucliGUI::PPModeCommands _icl_search
        lappend ucliGUI::PPModeCommands _icl_showAssertions
        lappend ucliGUI::PPModeCommands _icl_showEvent
        lappend ucliGUI::PPModeCommands _icl_threadList
        lappend ucliGUI::PPModeCommands _icl_showLocals
    }

    _initCmdOpt


    ;#  Process the '-wave' option to 'dump'
    proc dumpWaveSupport { args } {

        # was '-wave' specified?
        if {[lsearch $args "\-wave"] < 0} { return }

        # acknowledge '-wave' as an option
        dump::setVarsUsedEntry "-wave"
        dump::setVarsUsedNumArgs "-wave" 0

        return
    }


    ;#  Execute the correct actions for '-wave'
    proc dumpWaveExecute { rtn args } {

        set addIndex [lsearch $args "-add"]
        if { $addIndex >=0 } {
            set sigList [lindex $args [expr $addIndex + 1]]
        }
        ;# real work done here by 'rename ucliGUI::dumpWaveExecute'
    }


    ;#  Register pre/post commands to 'synopsys::dump' to support '-wave'
    register::preCommandAdd synopsys::dump { ucliGUI::dumpWaveSupport }
    register::postCommandAdd synopsys::dump { ucliGUI::dumpWaveExecute }
}


proc ucliGUI::inputFileLineNo {} {
    variable inputFileLineNumber
    return $inputFileLineNumber
}

;#
;#  Acknowledge that GUI is present
;#
proc ucliGUI::guiIsActive {} {
    variable GUI

    set GUI 1
}


;#
;#  GUI is shutting down
;#
proc ucliGUI::guiIsClosing {} {
    variable GUI

    set GUI 0
}


;#
;#  Check if GUI is present
;#
proc ucliGUI::guiActive {} {
    variable GUI

    return $GUI
}


;# =======================================================================
;#
;#  Add hierarchy to the VPD file
;#    (No value change information is added.)
;#
proc ucliGUI::vpdAddHierarchy { args } {

    set usage "ucliGUI::vpdAddHierarchy -file dumpfilenm -depth nbr ?-scope name?"
    set argCount [llength $args]
    if {$argCount < 1} {
        return -code error [synUtils::ucliMsgReport UCLI-088 vpdAddHierarchy vpdAddHierarchy]
    }

    ;# a depth of '0' dumps the entire design
    eval _parseVPDAddHier $args

    return [_verifyVPDAddHier]
}

#
#  Parse the command line args to command
#  return parse values in 'Var' array
#
proc ucliGUI::_parseVPDAddHier { args } {
    variable Var
    array unset Var

    set usage "ucliGUI::vpdAddHierarchy -file filenm -depth nbr ?-scope name?"

    set argCount [llength $args]
    for {set idx 0} {$idx < $argCount} {incr idx} {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -f* {
                if [synUtils::matches "-file" $flag] {
                    incr idx; set Var(File) [lindex $args $idx]
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-110 $flag $usage]
                }
            }
            -d* {
                if [synUtils::matches "-depth" $flag] {
                    incr idx; set Var(Depth) [lindex $args $idx]
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-110 $flag $usage]
                }
            }
            -s* {
                if [synUtils::matches "-scope" $flag] {
                    incr idx; set Var(Scope) [lindex $args $idx]
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-110 $flag $usage]
                }
            }
            -* {
                return -code error [synUtils::ucliMsgReport UCLI-110 $flag $usage]
            }
            default {
                # done with the flags
                break
            }
        }
    }
    return
}


;#
;#  Verify that the required arguments were specified
;#  Issue call to ICL command
;#
proc ucliGUI::_verifyVPDAddHier { args } {
    variable Var

    if { [info exists Var(File)] && [info exists Var(Depth)] } {
        if { ! [info exists Var(Scope)] } { set Var(Scope) "" }

        set rtn [ synUtils::sendTool2 _icl_vpdAddHierarchy \
                $Var(File) $Var(Scope) $Var(Depth) ]

        ;# add file/line info for SystemC objects
        ;# add class members for SystemC objects
        cbug::auto_add_sc_source_info

        return $rtn;
    } else {
        set msg "Illegal options specified; '-file' and '-depth' required"
        return [ error $msg "" error]
    }
}

;# =======================================================================

proc ucliGUI::_breakableLinesFromFile { file } {
    set errorCode ""
    if { [ catch { open $file r } f ] } {
        set myStr [lindex $errorCode 2]
        set errStr [ join $myStr " "]
        return -code error [synUtils::ucliMsgReport UCLI-085 $file $errStr "breakableLines" ]
    }

    set i 0
    set text "$file {"
        while { [gets $f line] >= 0 } {
            incr i

            if { [regexp -- {^\s*$} $line] } {
                ;# empty line
            } elseif { [regexp -- {^\s*//} $line] } {
                ;# C++ comment
            } elseif { [regexp -- {^#} $line] } {
                ;# pragma
            } else {
                append text "$i "
            }

        }
        close $f
    append text "}"
    return $text
}

proc ucliGUI::breakableLines { args } {
    variable Var
    array unset Var

    if { $args == "" } {
        ;#At least one argument expected
        return -code error [synUtils::ucliMsgReport UCLI-088 breakableLines breakableLines]
    }

    set arglen [llength $args]
    for { set i 0 } { $i < $arglen } { incr i } {
        set arg [lindex $args $i]
        if [ synUtils::matches "-file" $arg] {
            set Var(File) [ lindex $args [incr i]]
            if { $Var(File) == "" } {
                return -code error [synUtils::ucliMsgReport UCLI-001 "-file" null "<filename>" breakableLines]
            }

        } elseif [synUtils::matches "-scope" $arg] {
            set Var(Scope) [lindex $args [incr i]]
            if { $Var(Scope) == "" } {
                return -code error [synUtils::ucliMsgReport UCLI-001 "-scope" null "<scope>" breakableLines ]
            }

        } else {
            return -code error [synUtils::ucliMsgReport UCLI-060 $arg breakableLines ]
        }
    }

    if { [info exists Var(File)] && [info exists Var(Scope)] } {
        return -code error [synUtils::ucliMsgReport UCLI-060 "-scope" breakableLines ]
    }

    ;# NOT supported on tool side. Heuristical parsing of C/C++ file.
    if [info exists Var(File)] {
        if { ! [file exists $Var(File)] || ! [file isfile $Var(File)] } {
            return -code error [synUtils::ucliMsgReport UCLI-083 $Var(File) "breakableLines -file"]
        }

        set iclRtn [ _breakableLinesFromFile $Var(File) ]
    }

    if [info exists Var(Scope)] {
        set iclRtn [ synUtils::sendTool2 \
                _icl_breakableLinesGet scope $Var(Scope) ]
    }

    return $iclRtn
}


#
#  Request tool(s) to send periodic time updates while the
#  tool is running. Note: this function is obsolete, has no
#  effect and is also not needed anymore.
#
proc ucliGUI::periodicTimeUpdate { wallTime } {
    return -code error "ucliGUI::periodicTimeUpdate is obsolete and not needed anymore"
}


proc ucliGUI::getNaString { str } {
    switch -glob -- $str {
        *\\[VPI-TU_*     { return "Untagged" }
        *SC-VIRTIO-CBUG* { return "NA-in-Innovator-Coupling" }
        default          { return "NA-ERROR" }
    }
    return ""
}

;#
proc ucliGUI::getSignalValues { args } {

    set values ""
    set radText ""

    if {$args == ""} { return "{}" }

    # check if a scope was specified
    set sIndex [lsearch $args "\-s*"]
    if { ($sIndex >= 0) && \
                ([synUtils::matches "-scope" [lindex $args $sIndex] ]) } {
        set scope [_adjustArgs $sIndex "scope"]

        # is 'scope' specified different then current scope?
        if { $scope != [synEnv::getValue scope] } {
            ;#puts "Scopes differ '$scope' '[senv scope]'"
            set oldCscope [synEnv::getValue scope]
            set oldCfile [synEnv::getValue file]
            set oldCline [synEnv::getValue line]

            # if different then attempt to change scope to 'new' scope
            if { [ catch { synopsys::scope $scope } scopeProb ] } {
                set txt "Invalid scope specified '$scope'"
                return -errorcode error $txt
            }
        }
    }

    set lIndex [lsearch $args "\-li*"]
    if { ($lIndex < 0) } {
        # check if a 'radix' was specified
        set rIndex [lsearch $args "\-r*"]
        if { ($rIndex >= 0) && \
                    ([synUtils::matches "\-radix" [lindex $args $rIndex]]) } {
            set radix [_adjustArgs $rIndex "radix"]
            set radText [concat -radix $radix]
        }

        # loop thru the list getting values
        foreach id $args {
            if { ! [catch { eval synopsys::get {$id} $radText } value] } {
                append result "{ $id $value } "
            } else {
                append result "{ $id [getNaString $value] } "
            }
        }
    } else {
        # check if a 'radix' was specified
        set rIndex [lsearch $args "\-r*"]
        if { ($rIndex >= 0) } {
            set radix [_adjustArgs $rIndex "radix"]
        }

        # check if 'list' was specified
        set lIndex [lsearch $args "\-li*"]
        if { ($rIndex >= 0) } {
            set list [_adjustArgs $lIndex "list"]
        }

        # loop thru the list getting values
        foreach id $list rad $radix {
            # save away the ID text requested
            set nid $id
            # manipulate ID text for passing to get
            #catch [regsub -all --  {(\[)} $id {\\[} nid]
            set radText [concat -radix $rad]

            set options "$id $radText"
            if { ! [catch { eval synopsys::get -tool_first {$nid} $radText } value] } {
                append result "{ $id $value } "
            } else {
                append result "{ $id [getNaString $value] } "
            }
            #puts "synopsys::get {$nid} $radText"
        }
    }
    set result [ string trim $result]

    # return scope back to before routine called (if necessary)
    if { [info exists oldCscope] } {
        synEnv::setValue scope $oldCscope
        synEnv::setValue file $oldCfile
        synEnv::setValue line $oldCline
    }

    return [list $result]
}

proc ucliGUI::_adjustArgs { index sText } {
    upvar args text

    set last [expr $index + 1]
    set argTxt [lindex $text $last]
    set nArgs [lrange $text 0 [expr $index - 1]]
    append nArgs " " [lrange $text [expr $index + 2 ] end]
    set text $nArgs

    return $argTxt
}

;#
;# this method checks if iclCmd is one of supported PP mode command
;#
proc ucliGUI::canHandlePPModeCmd { iclCmd options } {
    variable GUI
    variable debugPPCmd
    variable PPModeCommands

    if { ! $GUI } { return 0 }
    if { [isPostProcessMode] != 1 } {
        if { $debugPPCmd } { puts "canHandlePPModeCmd: DVE is not in post-process mode" }
        return 0
    }

    if { $debugPPCmd > 1 } {
        puts "canHandlePPModeCmd: iclCmd: '$iclCmd' "
        puts "canHandlePPModeCmd: options: '$options' "
    }
    if { [lsearch $PPModeCommands $iclCmd] >= 0} {
        if { $debugPPCmd } { puts "canHandlePPModeCmd: $iclCmd is a PP mode command" }
        return 1
    }
    if { $debugPPCmd } { puts "canHandlePPModeCmd: $iclCmd is NOT a PP mode command" }
    return 0
}

;#
;# wrapper method to execute PP mode commands
;# called from ucliore
;#
proc ucliGUI::processPPCmd { iclCmd iclCmdArg } {
    variable debugPPCmd
    variable curCmdDesignator

    set response ""
    catch {ucliGUI::DVEProcessICLCmd $iclCmd $iclCmdArg $curCmdDesignator} response
    set curCmdDesignator {}

    if { $debugPPCmd } {
        puts "ucliGUI::processPPCmd resetting curCmdDesignator";
    }
    return $response
}

;#
;# if nid has designator name (e.g, V1:test.asim1), save 'V1'
;# as current design which is passed back to DVE for getting
;# current scope.
;#
;# This is a kludge so that PP commands can work with multiple
;# databases.
;#
proc ucliGUI::checkPPDesignator { nid } {
    variable curCmdDesignator
    variable debugPPCmd
    set curCmdDesignator {}
    if { $debugPPCmd } {
        puts "ucliGUI::checkPPDesignator resetting curCmdDesignator (nid = '$nid')";
    }

    set idx [ucliGUI::DVEGetDesignatorIdx $nid]
    if { $debugPPCmd } { puts "ucliGUI::checkPPDesignator: designator idx = '$idx'" }

    if { $idx > 0 } {
        set curCmdDesignator [string range $nid 0 [expr $idx - 2]]
        set nid [string range $nid $idx end]
        if { $debugPPCmd } { puts "ucliGUI::checkPPDesignator: setting curCmdDesignator = '$curCmdDesignator', new nid = '$nid'" }
    }
    return $nid
}

proc ucliGUI::getCurCmdDesignator { } {
    variable curCmdDesignator
    return $curCmdDesignator
}

;# used by show command to maingain current designator across multiple commands
proc ucliGUI::setCurCmdDesignator { d } {
    variable curCmdDesignator
    variable debugPPCmd
    if { $debugPPCmd } {
        puts "ucliGUI::ucliGUI::setCurCmdDesignator '$d'";
    }
    set curCmdDesignator $d
}

;#
;# First check current designator then ask DVE
;#
proc ucliGUI::isPostProcessMode { } {
    variable curCmdDesignator
    variable debugPPCmd

    if { $debugPPCmd > 3 } {
        puts "ucliGUI::isPostProcessMode: curCmdDesignator = $curCmdDesignator"
    }

    ;# special case -- interactive design
    if { $curCmdDesignator == "Sim" } {
        return 0
    }

    ;# curCmdDesignator is set by PP mode commands if there
    ;# is a designator prepended to signal name
    if { [string length $curCmdDesignator] } {
        return 1
    }

    ;# ask DVE about current mode
    return [ucliGUI::DVEIsPostProcessMode]
}

;#
proc ucliGUI::getPPScope { } {
    variable curCmdDesignator
    variable debugPPCmd

    if { $debugPPCmd > 3 } {
        puts "ucliGUI::getPPScope: curCmdDesignator = $curCmdDesignator"
    }
    set scope ""
    if { [catch {ucliGUI::DVEGetDesignatorScope $curCmdDesignator} scope] } {
        ;# scope contains error message from DVE
        if { $debugPPCmd } {
            puts "Warning: $scope"
        }
        ;# setting scope to empty string
        return ""
    }
    if { $debugPPCmd } {
        puts "ucliGUI::getPPScope: scope = $scope"
    }
    return $scope
}

;#
;# dummy method which gets overridden by DVE
;# DVE uses mdb-interface to execute this command synchronously (without any wait)
;#
proc ucliGUI::DVEProcessICLCmd { iclCmd iclCmdArg curCmdDesignator } {
    return -code error [synUtils::ucliMsgReport UCLI-107 $iclCmd]
}

;#
;# DVE overrides this method
;#
proc ucliGUI::DVEGetDesignatorIdx { nid } {
    return 0
}

;#
;# DVE override this implementation
;#
proc ucliGUI::DVEIsPostProcessMode { } {
    return 0
}

;#
;# DVE will override this method
;#
;# this method needs to return current scope for given designator
;#
proc ucliGUI::DVEGetDesignatorScope { designator } {
    return ""
}

;# =======================================================================
;#  CODE not used
;# =======================================================================

;#  Verify that arguments give are 'legal'
;#  return error if illegal argument specified
;#  otherwise return proc to call
proc ucliGUI::_verifyLegalArgs { procName args } {
    variable vpdAddHierarchy
    variable commands

    ;# check for case of no arguments
    if [ string equal $args {}] {
        if {[lsearch -glob $commands($procName,options) {}] == -1 } {
            set msg "'$procName' expects at least one argument'"
            return [ error $msg "" error ]
        }
        return {{}{}}
    }

    foreach i $args { append arglist "$i" }
    set arglist [ string trimright $arglist ]
    set arglist_len [ llength $arglist ]

    set i 0
    while { $i < $arglist_len } {
        set position [ lindex $arglist $i ]

        if {[lsearch -glob $commands($procName,options) $position] == -1 } {
            set msg "Illegal argument '$position' specifed to '$procName'"
            return [ error $msg "" error ]
        }
        lappend rtnList [list $position [lindex $arglist [ incr i]]]
        incr i
    }
    return $rtnList
}


;#namespace export ucliGUI::isPresent ucliGUI:;isClosing
