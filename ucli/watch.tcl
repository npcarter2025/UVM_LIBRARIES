#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    watch.tcl
#    Summary: Synopsys UCLI watch command details
#    Examples:
#             synopsys::stop -relative | absolute <time><precision>
#             synopsys::stop -file <file> -line <nbr> [-instance <nid>]
#                                         [-thread <id>] [-cond <expr>]
#                                         [-object <var>] [-object_id <oid>]
#                                         [-fuzzy <nbr>]
#             synopsys::stop -posedge | negedge | change <nid>  [-one_event]
#             synopsys::stop -rising  | falling | event <nid>  [-one_event]
#             synopsys::stop -in <task|function> [-thread <tid>] [-cond <expr>]
#                                         [-object <var>] [-object_id <oid>] [-end]
#             synopsys::stop -thread <tid> [-enter|-end]
#             synopsys::stop -condition <expr> [-change | -true] [-one_event]
#             synopsys::stop -mailbox <id> [-thread <tid>]
#             synopsys::stop -semaphore <id> [-thread <tid>]
#             synypsys::stop -checkpoint <id>
#
#    Author:  Leigh Brady
#
#    Modifications:
#
#     ---------------------------------------------------------------
#     10-Oct-2008: The stop command will now accept multiple -event type
#     flags on the command line.  When multiple signals are specified,
#     watchpoints are created for each signal.  Although multiple stop
#     points are created, only one stop point (the "parent") is known
#     to the user.  The additional stop points (the "children") are
#     handled internally, for example:
#
#       ucli% stop -event a -event b -posedge carry
#       1
#       ucli% stop
#       1: -posedge sim.carry -change sim.a -change sim.b
#       ucli% stop -children
#       1: -posedge sim.carry -children {2 3}
#       2: -change sim.a -parent 1
#       3: -change sim.b -parent 1
#
#     #1 is a parent with two children (#2 #3).
#     #2 is a child of parent #1.
#     #3 is a child of parent #1.
#
#     Modifying an existing parent watchpoint also modifies it's children.
#     This improves the performance of break point callbacks.
#
#       ucli% stop -command {puts hi} 1
#       1
#       ucli% stop -children
#       1: -posedge sim.carry -command {puts hi} -children {2 3}
#       2: -change sim.a -command {puts hi} -parent 1
#       3: -change sim.b -command {puts hi} -parent 1
#
#     Deleting a parent stop point will also delete the children:
#
#       ucli% stop -del 1
#       1
#       ucli% stop
#       No stop points are set
#
#     ---------------------------------------------------------------
#     10-Oct-2008: The stop command will now accept the -condition flag
#     by itself.  In this case, signal names are extracted from the
#     conditional expression and entered into the Var(Change) list.
#     This processing is only invoked when no other 'create' type flags
#     (or breakpoint #'s) are specified - this avoids breaking existing
#     user scripts.
#
#     ---------------------------------------------------------------
#     13-Oct-2008: Non-repeating ("-once" type) stop points are now
#     deleted after the first firing.  Previously they were kept in
#     the watch list after they fired.
#
#     ---------------------------------------------------------------
#     19-Nov-2008: added a -scope argument so the [restart] command
#     can cd to the original scope where the stop command was issued.
#     This is needed for cmds that use -cond <expr>, because <expr>
#     may contain local signal names.
#

package require Tcl 8.3

package provide watch 1.0
;#
;#  Extend the 'synopsys' package to support 'stop'
;#
namespace eval synopsys {

    proc watch { args } {
        variable reverseExecution

        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "watch" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        array unset watch::Var

        ;# display stop points
        if { $args == "" } { return [watch::display] }

        if { [synUtils::matches "-raw" $args] } {
            return [watch::displayRaw]

        } elseif { [string equal "-children" $args] } {
            return [watch::display -children]
        }

        if { [synUtils::matches "-help" $args] } {
            return [help synopsys::stop]
        }

        ucliCore::Verify_Sim_Tool_Is_Attached "'stop'"

        # During reverse execution temporary breakpoints
        # are created and deleted. Existing breakpoints
        # are disabled/enabled.
        # Avoid that registered callbacks are triggered for all this.
        set reverseExecution [reverse::executingReverseCommand]
        if {!$reverseExecution} {
            register::preExists "synopsys::watch" [list $args]
        }

        ;# set a stop point
        set index [eval watch::watchProcessing $args]

        if {!$reverseExecution} {
            register::postExists "synopsys::watch" $index $args
        }

        if [info exists watch::Var(isDynamic)] {
            return [lindex $watch::Var(isDynamic) 1]
        }

        watch::setReverseAttributes $index

        return $index
    } ;# watch

} ;# namespace eval synopsys

;# -----------------------------------------------------------
;#  Watch namespace
;# -----------------------------------------------------------
namespace eval watch {

    ;# package variables
    variable watch          ;# array containing watch information
    variable watchList      ;# array containing watch id/type
    variable Var            ;# array containing watch arg from cmd line
    variable _Map           ;# array containing legal cmd line combinations
    variable _ICL
    variable _reverseDepthCall ;# nested depth counter for reverse commands
    variable bpCBugFile ".bpCBugFile.ucli"

    # Array containg ids for value change breakpoints
    # converted to file/line breakpoints.
    variable converted_

    variable isAll 0        ;# if "all" or "*" is given as watch id

    ;# The condPattern variable defines the pattern used to parse
    ;# signal names out of a conditional expression.
    ;# The pattern defined here supports hierarchical vhdl and
    ;# verilog names, eg, "[/]name[/name]" and "name[.name]".
    ;# It doesn't handle escaped or expanded names.  For those
    ;# you must use explicit -event/-posedge/-negedge flags.
    variable condPattern {([a-zA-Z_/][a-zA-Z_0-9\./]*)}

    ;# The condSkipWords variable defines words that can match the
    ;# condPattern above, but should be ignored. (Use a hierarchical
    ;# path to match signals with these names, eg, "sim.sla")
    variable condSkipWords { and nand or nor xor xnor not true false
    sll srl rol ror sla sra to downto / }

    ;# Fill mapping array
    set _Map(flit)   "File Line Instance Thread Allthreads"
    set _Map(time)   "Relative Absolute"
    set _Map(change) "Posedge Negedge Change Rising Falling Event"
    set _Map(it)     "In Thread"
    set _Map(object) "Mailbox Semaphore Thread Allthreads Checkpoint"

    ;# Fill ICL supported  -- match cmd options with ICL
    array set _ICL {
        flit         _icl_stopFLIT
        time         _icl_stopAbsolute
        change       _icl_stopEvent
        it           _icl_stopIn
        thread       _icl_stopThread
        object       _icl_stopObject
        condition    _icl_stopCondition
        solver       _icl_stopSolver
        covergroup   _icl_stopCovergroup
        cel          _icl_simxlzebu_stopcel
    }

    variable flagCombo      ;# detect illegal flag combinations

    ;# outside package option parsing
    variable varsUsed       ;# array indicates recognized options
    variable varsArgs       ;# specify the number of args for outside opt

    set watch(index) 1
    set _reverseDepthCall 0

    ;# for Verdi handling "-command <cmd>" and 'onbreak'
    variable resultTagsForVerdiBP ""     ;# set by Verdi {<tagHead> <tagTail>}
    variable verdiHasOnbreak 0           ;# set by Verdi handling 'onbreak'
    variable verdi_command_stack_index 0 ;# stack index for Verdi handling '-command <cmd>'

    variable simxlDyntrigMask {}      ;# i.e. SimXL active DynTrig Id List 
    variable simxlDyntrigMaskPrev {}  ;# the previous mask
    variable simxlTickClockStarted 0  ;# set 1 if TickClock is started

    ;# debug variables
    variable wTrace 0

    ;#
    ;# register cmd line options with associating ICL
    ;#
    set pkg synopsys::watch
    cmdReg::register $pkg _icl_stopFLIT [list file line instance thread]
    cmdReg::register $pkg _icl_stopAbsolute [list absolute]
    cmdReg::register $pkg _icl_stopAbsolute [list relative]
    cmdReg::register $pkg UCLI [list enable disable halt continue]

    variable uvmBreakpointBuild 0
    variable uvmBreakpointRun 0

    set uvmBreakpointError 0
    set uvmBreakpointFatal 0

    variable original_id 0
    variable reverseExecution 0
    variable insideStopActions 0   ;# Set to 1 when executing actions on breakpoint hit.
    variable stopActionsEnabled 1

    variable vcbp_silent_oos_cnt 0     ;# C-VCBP went silently out of scope: num since last info
    variable vcbp_silent_oos_limit 1000 ;# Limit when to report CBUG-BP-17

    variable vcbp_str_len_limit_of_get_value 0 ;# when hitting value change BP, the value obtained by [get <id>] will be shown. Truncated the value string to this limit if it is too long. Default is 0 which means no trunc needed


    register::postCommandAdd synopsys::restart { watch::createUvmErrorCheckpointsWhenNeeded }
} ;# namespace eval watch

;# -----------------------------------------------------------
;#  Stop initialization routines
;# -----------------------------------------------------------
proc watch::_init { } { 
    variable bpCBugFile

    if { [file exists $bpCBugFile] } {
        catch {file delete -force $bpCBugFile}
    }
}

namespace eval watch { 
    _init 
    watch::_init
}   ;# force initial settings


proc watch::setInsideStopActions {flag} {
    variable insideStopActions
    set insideStopActions $flag
}


proc watch::getInsideStopActions {} {
    variable insideStopActions
    return $insideStopActions
}


proc watch::enableStopActions {flag} {
    variable stopActionsEnabled
    set stopActionsEnabled $flag
}


;#  Clear the watch list
;#  Needed if the customer re-runs the simulation by
;#  issueing a second 'synopsys::start' command
proc watch::clearWatchList {} {
    variable watchList
    variable watch
    variable converted_

    array unset watchList
    array unset converted_
    array unset watch

    ;# re-initialize with startup values
    set watch(index) 1

    return
} ;# watch::clearWatchList

;#  Display watch info
;#   return a 'pretty' list (one item per line)
proc watch::display { args } {

    set rawList [watch::displayRaw $args]
    if { ![llength $rawList] } {
        set msg "No stop points are set"
        return $msg
    }

    foreach item $rawList { append wList "$item\n" }
    set wList [string trimright $wList]

    return $wList
} ;# watch::display


;#  Display information on active/existing stop points
;#  return a list of lists
proc watch::displayRaw { args } {
    variable watchList
    variable Var

    ;# nothing to display
    if { ![array size watchList] } { return {} }

    set disp_children [expr [lsearch $args "-children"] != -1]
    set is_restart [expr [lsearch $args "-restart"] != -1]

    ;# internal-use-only
    set includeHidden [expr [lsearch $args "-include_hidden"] != -1]

    set bpfile [expr [lsearch $args "-bpfile"] != -1]

    ;# internal-use-only
    set cbugOnly [expr [lsearch $args "-cbug_only"] != -1]
    set noCbug [expr [lsearch $args "-no_cbug"] != -1]

    ;# internal-use-only
    set watchImpl [expr [lsearch $args "-watch_impl"] != -1]

    if { $watchImpl && [info exists Var(Show)] } {
        # Called from 'stop -show <id>" implementation.
        set idList $Var(Index)
        set user_spec 1
    } else {
        set idList [lsort -integer [array name watchList]]
        set user_spec 0
    }

    set listAll ""
    foreach element $idList {
        array unset Entry
        array set Entry [getEntry $element]
        if {!$includeHidden && [info exists Entry(hidden,$element)]} {
            continue
        }
        if {$cbugOnly || $noCbug} {
            ;# create a list with only cbug watchpoints, or create a list
            ;# without any cbug watchpoints
            if { [info exists Entry(_tool,$element)] } {
                if {$cbugOnly && ![string equal $Entry(_tool,$element) "CBug"]} {
                    continue
                }
                if {$noCbug && [string equal $Entry(_tool,$element) "CBug"]} {
                    continue
                }
            }
        }
        set ischild [info exists Entry(mbparent,$element)]
        if { $user_spec || $disp_children || !$ischild } {
            lappend listAll [_display $element Entry $disp_children $is_restart $bpfile ]
        }
    }

    return $listAll
} ;# watch::displayRaw


# Return info, which is passed to 'watch::restore' by restore.
proc watch::save {} {
    variable watchList
    return [array get watchList]
} ;# watch::save


proc watch::restore { args } {
    variable watchList
    array unset watchList ;# reset
    array set watchList $args ;# restore
    return
} ;# watch::restore


# Return info, which is passed to 'watch::restore1' by restore.
proc watch::save1 {} {
    variable watch
    return $watch(index)
} ;# watch::save1


proc watch::restore1 { args } {
    variable watch

    set watch(index) $args

    ;# the following is just a "dry run" to inform the GUI about breakpoints
    ;# we just restored.
    if { [info exists ucliGUI::GUI] && $ucliGUI::GUI == 1 } {
        set listAll [watch::displayRaw]
        foreach item $listAll {
            regexp -- {^([0-9]*): (.*)$} $item match index stopOptions
            if { [info exists match] } {
                register::postExists "synopsys::watch" $index $stopOptions
            }
        }
    }

    return
} ;# watch::restore1


# Return ids of UVM breakpoints to be saved.
proc watch::saveUvmBreakpoints {} {
    variable uvmBreakpointError 
    variable uvmBreakpointFatal 
    return "$uvmBreakpointError $uvmBreakpointFatal"
}


# Restore ids of UVM breakpoints.
proc watch::restoreUvmBreakpoints {i1 i2} {
    variable uvmBreakpointError 
    variable uvmBreakpointFatal 

    set uvmBreakpointError $i1
    set uvmBreakpointFatal $i2
}


proc watch::startBreakpointsForReverse { } {
    variable _reverseDepthCall
    variable bpCBugFile

    if { $config::env(reverse_cbreakpoints) == "on" } {
        if { [file exists $bpCBugFile] } {
            catch {file delete -force $bpCBugFile}
        }
        return
    }

    ;# store the current status of CBug breakpoints in a file
    ;# disable all CBug breakpoints. To be enabled when cbug is being attached
    if { $_reverseDepthCall == 0 } {
        set cbugWatchList [watch::displayRaw -include_hidden -bpfile -cbug_only]
        if { $cbugWatchList != "" } {
            set myID [open $bpCBugFile w]
            foreach sitem $cbugWatchList {
                regexp -- {^([0-9]*):} [lindex $sitem 0] match index
                puts $myID "catch {watch::setWatchIndex $index}"
                set watchItem [lrange $sitem 1 end]
                puts $myID "catch {synopsys::watch $watchItem}"
            }
            flush $myID
            close $myID
        }
        deleteAllCBugBreakpoints
    }
    incr _reverseDepthCall
}

proc watch::endBreakpointsForReverse { } {
    variable _reverseDepthCall
    if { $_reverseDepthCall == 0 && $config::env(reverse_cbreakpoints) == "on" } {
        catch {cbug -auto --silent}
    } else {
        variable bpCBugFile

        if { [file exists $bpCBugFile] } {
            if { [file readable $bpCBugFile] } {
                catch {source $bpCBugFile}
            }
            catch {file delete -force $bpCBugFile}
        }
    }
    incr _reverseDepthCall -1
}


proc watch::enableRunBreakpoints { args } {
    variable watchList

    set enList ""
    set childList ""
    set foundList ""

    set idList [lsort -integer [array name watchList]]
    foreach element $idList {
        array unset Entry
        array set Entry [getEntry $element]
        set isElem 0
        foreach item $args {
            if { $element == $item } {
                set isElem 1
                set childList ""
                lappend foundList $item

                if { [info exists Entry(mbchildren,$element)] } {
                    set childList $Entry(mbchildren,$element)
                }
            }
        }

        if {![info exists Entry(state,$element)] 
            && ![isaChild $element]
            && $isElem == 0 
            && [lsearch $childList $element] < 0 } {
            lappend enList $element
        }
    }

    if { $foundList == "" } {
        return "" 
    }

    foreach element $enList {
        stop -disable $element

    }
    return $enList
}

proc watch::restoreRunBreakpoints { args } {

    foreach line $args {
        set elements [split $line " "]
        foreach element $elements {
            stop -enable $element
        }
    }
}

proc watch::deleteAllCBugBreakpoints { } {
    variable watchList
    stop
    set delList ""
    set idList [lsort -integer [array name watchList]]
    foreach element $idList {
        array unset Entry
        array set Entry [getEntry $element]

        if { [info exists Entry(_tool,$element)] && $Entry(_tool,$element) == "CBug"} {
            lappend delList $element
        }
    }
    foreach element $delList {
        stop -delete $element
    }
}

#
# watch::setWatchIndex
#
# This function is called exactly on checkpoint.
# Do not call it manually except you know what
# you are doing.
#
proc watch::setWatchIndex { arg } {
    variable watch
    set watch(index) $arg
} ;# watch::setWatchIndex

#
# watch::reattach_cbug_breakpoints
#
# This function is called exactly once on cbug start, it's called
# from synopsys::cbug.  Do not call it manually except you know what
# you are doing.
#
proc watch::reattach_cbug_breakpoints { } {
    if { ![ucliCore::cbugActive] } {
        # error message in case the user calls this routine
        # manually and CBug is detached:
        # "CBug is not active. Command cannot be executed."
        return -code error [synUtils::ucliMsgReport UCLI-053 ]
    }

    variable watchList
    set idList [lsort -integer [array name watchList]]
    foreach element $idList {
        array unset Entry
        array set Entry [getEntry $element]
        if { [info exists Entry(_tool,$element)] } {
            set isCBug [string equal $Entry(_tool,$element) "CBug"]
            set isEnabled 1
            if { [info exists Entry(state,$element)] } {
                set isEnabled [string equal $Entry(state,$element) "enable"]
            }
            if { $isEnabled && [info exists Entry(c_expression,$element)] } {
                # 
                # special treatment of C_VCBPs:
                # We do NOT re-activate C-VCBPs if ...
                #
                # - it has a controlling line BP, or
                # - it has the -location flag, or
                # - it is currently not reachable (tested by gdb: print sizeof(a) )
                #
                # If we indeed re-instantiate the VCBP, we remove the
                # out_of_scope attribute in stateOOS.
                #
                if { [info exists Entry(associate_lbp,$element)] 
                    || [info exists Entry(location,$element)]
                } {
                    set isEnabled 0
                    set Entry(stateOOS,$element) "out_of_scope"
                    set watchList($element) [array get Entry]
                } else {
                    set exp [lindex $Entry(list,$element) 1]
                    if {![_is_valid_c_expression $exp]} {
                        set isEnabled 0
                        set Entry(stateOOS,$element) "out_of_scope"
                        set watchList($element) [array get Entry]
                    } elseif { [ info exists Entry(stateOOS,$element)] } {
                        unset Entry(stateOOS,$element)
                        set watchList($element) [array get Entry]
                    }
                }
            }
            if { $isCBug && $isEnabled } {
                set iclCmd $Entry(_ICL,$element)
                set response [eval synUtils::sendTool3 -cbug $iclCmd]
                array set Rtn [synUtils::parseUniqueResponse $response]

                if { [synUtils::hasError] } {
                    ;# fill local arrays with 'rtn' values
                    set Result(result) $Rtn(result)
                    foreach {i j} $Rtn(state)  { set State($i) $j }
                    foreach {i j} $State(code) { set Code($i) $j }

                    ;# catch 'error' return and display msg
                    set msg [synUtils::getErrorMsg]
                    # Internal error has occurred. Problem with sendTool or channel for "%s".
                    synUtils::ucliMsgReportWarn UCLI-030 "$iclCmd\"\nMessage: \"$msg"

                    _updateWatchState disable $element
                }
            }
        }
    }
}


proc watch::isNumeric { x } {
    expr ![catch {expr $x*1}]
} ;# watch::isNumeric

proc watch::setReverseAttributes { id } {
    variable Var

    ;# puts [stop]

    if { $config::env(reversedebug) != "on" } {
        ;# puts "No reversedebug active"
        return
    }
    if { ! [watch::isKindCBug $id ] } {
        ;# puts "bp is not a cbug bp $id"
        return
    }

    set theList [getEntryAttribute $id list]

    if { [string match {*_reversedebug_hitbreakpoint*} $theList] } {
        ;# puts "condition already set: $theList"
        return
    }
    array unset watch::Var
    ucliCore::setFocus cbug;

    set currentCondition [watch::getCondition $id]
    set newCondition " ((int) _reversedebug_hitbreakpoint()) == 1 "

    if { ($currentCondition != "") && ($currentCondition != $newCondition) } {
        ;# this doesn't work yet: adding a condition together with the hitbreakpoint
        ;# ends up at an incorrect location (not matching the user's condition
        ;# also, switching of the order of conditions didn't work out
        ;# set newCondition "($currentCondition) && (_reversedebug_hitbreakpoint() == 1)"
        synUtils::ucliMsgReportWarn UCLI-REV-C-BPS-COND
    } 
    set localindex [eval watch::watchProcessing -condition \{ $newCondition \} $id]
}

proc watch::getCondition { id } {
    array unset Entry
    array set Entry [getEntry $id]
    if { [info exists Entry(condition,$id)] } {
        return $Entry(condition,$id)
    }
    return ""
}

;#
;#  Process command line options specified for 'watch'
;#  and execute the appropriate ICL command
;#
proc watch::watchProcessing { args } {
    variable watch
    variable Var
    eval _parseOptions $args

    if [info exists Var(isDynamic)] { return [lindex $Var(isDynamic) 0] }

    if { [info exists Var(Scope)] } {
        ;# the restart command needs to jump to the scope where
        ;# a stop command was originally issued so local variables
        ;# will be referenced correctly
        set Var(OldScope) [synEnv::getValue scope]
        catch { synopsys::scope $Var(Scope) }
    }

    ;# Run the command
    set id  [string trim [_issueICL]]

    if { [info exists Var(OldScope)] } {
        ;# jump back to the original scope
        catch { synopsys::scope $Var(OldScope) }
    }

    return $id
} ;# watch::watchProcessing

;#
;#  Scan the argument given; determine if valid
;#  Load the 'Var' array with arguments
;#
proc watch::_parseOptions { args } {
    variable watchList
    variable Var
    variable varsUsed
    variable varsArgs
    variable flagCombo
    variable isAll

    set flagCombo {}       ;# detect illegal flag combinations
    array set flagsUsed {} ;# detect duplicate flags
    set type ""            ;# detect misspelled flags
    set indexOk 0          ;# allow "-flag <stopindex>" format
    set nameOk 0           ;# allow "-flag <stopname>" format
    set isAll 0

    set argCount [llength $args]
    for {set idx 0} {$idx < $argCount} {incr idx} {
        set check_for_duplicate_flag 1
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -ab* {
                if { ![synUtils::matches "-absolute" $flag] } {set type Time; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-absolute" stop]
                }
                incr idx; set Var(Absolute) $nxt
                synUtils::check_for_trailing_unit Var(Absolute) idx args
            }
            -action {
                if [info exists synopsys::env(hasZebu)] {
                    if [catch {_getNextArg $idx $argCount $args} nxt] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 "-action" stop]
                    }
                    if { ![string equal ::$nxt [info proc ::$nxt]] || ([llength [info args $nxt]] != 3) } {
                        return -code error [synUtils::ucliMsgReport UCLI-079 "-action" stop]
                    }
                    incr idx; set Var(Action) $nxt
                    set indexOk 1 ; set nameOk 1
                    lappend flagCombo "-action"
                } else {
                    set type Info; break
                }
            }
            -al* {
                if { ![synUtils::matches "-allthreads" $flag] } {set type In; break}
                set Var(Allthreads) ""
            }
            -an* {
                if { ![synUtils::matches "-any" $flag] } { set type Info; break}
                append Var(AssertType) "+start+success+failure"
            }
            -+start+success+failure {
                ;# flag name that comes from a restart
                append Var(AssertType) "+start+success+failure"
            }
            -associated* {
                if { ![synUtils::matches "-associated_by" $flag] } {set type Info; break}
                ;# internal-use-only
                incr idx; set Var(Associated_by) [lindex $args $idx]
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-associated_by"
            }
            -asso* {
                if { ![synUtils::matches "-associate" $flag] } {set type Info; break}
                ;# internal-use-only
                incr idx; set Var(Associate) [lindex $args $idx]
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-associate"
            }
            -as* {
                if { ![synUtils::matches "-assert" $flag] } {set type Info; break}
                set Var(IsAssert) 1
                lappend flagCombo "-assert"
            }
            #-at* {
            #    if { ![synUtils::matches "-attempt" $flag] } {set type Info; break}
            #    set Var(AssertType) "attempt"
            #}
            -base_depth {
                ;# internal-use-only: used for reverse debug
                incr idx; set Var(BaseDepth) [lindex $args $idx]
            }
            -c_ex* {
                if { ![synUtils::matches "-c_expression" $flag] } {set type EVENT; break}
                ;# internal-use-only
                set Var(C_Expression) "c_expression"
                lappend flagCombo "-c_expression"
            }
            -cel {
                if [info exists synopsys::env(hasZebu)] {
                    if [catch {_getNextArg $idx $argCount $args} nxt] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 "-cel" stop]
                    }
                    incr idx; set Var(Cel) $nxt
                } else {
                    set type Info; break;
                }
            }
            -cha* {
                if { ![synUtils::matches "-change" $flag] } {set type Event; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-change" stop]
                }
                incr idx; lappend Var(Change) $nxt
                set check_for_duplicate_flag 0   ;# this flag can be repeated
            }
            -checkpoint_label {
                ;# internal-use-only
                incr idx; 
                set Var(CheckpointLabel) [lindex $args $idx]
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-checkpoint_label"
            }
            -checkpoint {
                set Var(Checkpoint) "add"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-checkpoint"
            }
            -com* {
                if { ![synUtils::matches "-command" $flag] } {set type Command; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-command" stop]
                }
                incr idx; set Var(Command) [string trim $nxt]
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-command"
            }
            -cond* {
                if { ![synUtils::matches "-condition" $flag] } {set type Condition; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-condition" stop]
                }
                incr idx; set Var(Condition) $nxt
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-condition"
            }
            -cont* {
                if { ![synUtils::matches "-continue" $flag] } {set type Kind; break}
                check_conflict Kind continue
                set Var(Kind) "continue"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-continue"
            }
            -conversion_info {
                ;# internal-use-only: used for reverse debug
                incr idx
                set Var(ConversionInfo) [lindex $args $idx]
            }
            -counter {
                ;# internal-use-only: used for reverse debug
                incr idx
                set Var(Counter) [lindex $args $idx]
            }
            -de* {
                if { ![synUtils::matches "-delete" $flag] } {set type Delete; break}
                set Var(Delete) "delete"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-delete"
            }
            -di* {
                if { ![synUtils::matches "-disable" $flag] } {set type State; break}
                check_conflict State disable
                set Var(State) "disable"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-disable"
            }
            -dupok {
                ;# Internal use only.
                ;# Duplicate OK flag.  This is passed in by the GUI to notify UCLI
                ;# that it is OK if the given ID is a duplicate of the current one
                ;# (since the GUI will be deleting it if the create works).
                incr idx; set Var(DupOK) [lindex $args $idx]
            }
            -ena* {
                if { ![synUtils::matches "-enable" $flag] } {set type State; break}
                check_conflict State enable
                set Var(State) "enable"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-enable"
            }
            -end {
                if { ![synUtils::matches "-end" $flag] } {set type Info; break}
                append Var(AssertType) "+success+failure"
                set Var(End) 1
                set Var(ThreadEvent) "end"
            }
            -+success+failure {
                ;# flag name that comes from a restart
                append Var(AssertType) "+success+failure"
            }
            -ent* {
                if { ![synUtils::matches "-enter" $flag] } {set type Info; break}
                set Var(ThreadEvent) "enter"
            }
            -ev* {
                if { ![synUtils::matches "-event" $flag] } {set type Event; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-event" stop]
                }
                incr idx; lappend Var(Change) $nxt
                set check_for_duplicate_flag 0   ;# this flag can be repeated
            }
            -expression {
                if [info exists synopsys::env(hasZebu)] {
                    if [catch {_getNextArg $idx $argCount $args} nxt] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 "-expression" stop]
                    }
                    incr idx; set Var(Expression) $nxt
                } else {
                    set type Info; break;
                }
            }
            -fai* {
                if { ![synUtils::matches "-failure" $flag] } {set type Info; break}
                append Var(AssertType) "+failure"
            }
            -+failure {
                ;# flag name that comes from a restart
                append Var(AssertType) "+failure"
            }
            -fal* {
                if { ![synUtils::matches "-falling" $flag] } {set type Event; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-falling" stop]
                }
                incr idx; lappend Var(Negedge) $nxt
                set check_for_duplicate_flag 0   ;# this flag can be repeated
            }
            -fid {
                if [info exists synopsys::env(hasZebu)] {
                    if [catch {_getNextArg $idx $argCount $args} nxt] {
                        return -code error [synUtils::ucliMsgReport UCLI-079 "-fid" stop]
                    }
                    incr idx; set Var(fid) $nxt;
                    if { ![info exists dump::ztdbOriginalType($nxt)] || ($dump::ztdbOriginalType($nxt) == "dynamic_probe") } {
                        return -code error [synUtils::ucliMsgReport UCLI-059 "-fid $nxt" "ZTDB qiwc or fwc type" watch]
                    }
                    set Var(Fid) $nxt
                    if { $Var(Fid) < 0 } {
                        return -code error [synUtils::ucliMsgReport UCLI-065 $nxt ]
                    }
                } else {
                    set type Info; break
                }
            }
            -fi* {
                if { ![synUtils::matches "-file" $flag] } {set type FLIT; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-file" stop]
                }
                incr idx; set Var(File) $nxt
            }
            -fuzzy { ;# only internally used by Verdi when re-setting BP after 'restart'
                incr idx; set Var(Fuzzy) [lindex $args $idx]
            }
            -ha* {
                if { ![synUtils::matches "-halt" $flag] } {set type Kind; break}
                check_conflict Kind halt
                set Var(Kind) "halt"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-halt"
            }
            -hi* {
                if { ![synUtils::matches "-hidden" $flag] } {set type Hidden; break}
                set Var(Hidden) 1
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-hidden"
            }
            -inc* {
                if { ![synUtils::matches "-inconsistency" $flag] } {set type Inconsistency; break}
                check_conflict SolverCondType inconsistency
                set Var(SolverCondType) "inconsistency"
                set Var(Inconsistency) "inconsistency"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-inconsistency"
            }
            -ins* {
                if { ![synUtils::matches "-instance" $flag] } {set type FLIT; break}
                check_conflict InstOrPath inst
                set Var(Instance) [lindex $args [incr idx]]
                set Var(InstOrPath) inst
                if {$idx == $argCount || ([string equal -length 1 "-" $Var(Instance)] && \
                            ![string equal "-all" $Var(Instance)])} {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-instance" stop]
                }
            }
            -in {
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-in" stop]
                }
                incr idx; set Var(In) $nxt
            }
            -is_dynamic {
                if [info exists synopsys::env(hasZebu)] {
                    if { $argCount == 2 } {
                        if [catch {_getNextArg $idx $argCount $args} nxt] {
                            return -code error [synUtils::ucliMsgReport UCLI-079 "-is_dynamic" stop]
                        }
                        if ![set id [_getIndexFromName $nxt]] {
                            set Var(isDynamic) [list 0 0]
                        } else {
                            set Var(isDynamic) [list $id [string equal [getEntryAttribute $id type] "simxl_dyntrig"]]
                        }
                        return
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-060 "-is_dynamic" stop]
                    }
                } else {
                    set type Info; break;
                }
            }
            -li* {
                if { ![synUtils::matches "-line" $flag] } {set type FLIT; break}
                set Var(Line) [lindex $args [incr idx]]
                if {$idx == $argCount} {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-line" stop]
                }
                if { (![regexp {^[0-9]+$} $Var(Line)]) || !$Var(Line) } {
                    return -code error [synUtils::ucliMsgReport UCLI-001 "-line" $Var(Line) "line number > 0" stop]
                }
            }
            -lo* {
                if { ![synUtils::matches "-location" $flag] } {set type FLIT; break}
                ;# internal-use-only
                check_conflict State disable
                set Var(Location) "location"
                lappend flagCombo "-location"
            }
            -cov_d* {
                if { ![synUtils::matches "-cov_defn" $flag] } {set type COVG; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-cov_defn" stop]
                }
                incr idx; set Var(CovgDefn) $nxt
            }
            -cov_i* {
                if { ![synUtils::matches "-cov_inst" $flag] } {set type COVG; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-cov_inst" stop]
                }
                incr idx; set Var(CovgInst) $nxt
            }
            -dumpDB {
                set Var(DumpDB) 1
            }
            -ma* {
                if { ![synUtils::matches "-mailbox" $flag] } {set type Mailbox; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-mailbox" stop]
                }
                incr idx; set Var(Mailbox) $nxt
            }
            -na* {
                if { ![synUtils::matches "-name" $flag] } {set type Name; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-name" stop]
                }
                incr idx; set Var(Name) $nxt
                if { $Var(Name) == "*" || $Var(Name) == "all" } {
                    ;# Illegal flag value
                    return -code error [synUtils::ucliMsgReport UCLI-001 "-name" $Var(Name) "alpha numeric name other that '*' or 'all'" stop]
                }
                set indexOk 1
                lappend flagCombo "-name"
            }
            -ne* {
                if { ![synUtils::matches "-negedge" $flag] } {set type Event; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-negedge" stop]
                }
                incr idx; lappend Var(Negedge) $nxt
                set check_for_duplicate_flag 0   ;# this flag can be repeated
            }
            -frame_id {
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-frame_id" stop]
                }
                incr idx; set Var(FrameID) $nxt
            }
            -object {
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-object" stop]
                }
                incr idx; set Var(Object) $nxt
            }
            -object_id {
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-object_id" stop]
                }
                incr idx; set Var(ObjectID) $nxt
            }
            -min* {
                if { ![synUtils::matches "-mindex" $flag] } { break }
                ;# internal-use-only by DVE and Verdi
                incr idx; set Var(MIndex) [lindex $args $idx]
            }
            -moff* {
                if { ![synUtils::matches "-moffset" $flag] } { break }
                ;# internal-use-only by DVE and Verdi
                incr idx; set Var(MOffset) [lindex $args $idx]
            }
            -poff* {
                if { ![synUtils::matches "-poffset" $flag] } { break }
                ;# internal-use-only by DVE and Verdi
                incr idx; set Var(POffset) [lindex $args $idx]
            }
            -start_* {
                if { ![synUtils::matches "-start_col" $flag] } { break }
                ;# internal-use-only by DVE and Verdi
                incr idx; set Var(StartCol) [lindex $args $idx]
            }
            -end_* {
                if { ![synUtils::matches "-end_col" $flag] } { break }
                ;# internal-use-only by DVE and Verdi
                incr idx; set Var(EndCol) [lindex $args $idx]
            }
            -onc* {
                if { ![synUtils::matches "-once" $flag] } {set type Frequency; break}
                check_conflict Frequency once
                set Var(Frequency) "once"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-once"
            }
            -one* {
                if { ![synUtils::matches "-one_event" $flag] } { break }
                set Var(OneEvent) 1
            }
            -ou* {
                if { ![synUtils::matches "-out_of_scope" $flag] } {set type StateOOS; break}
                ;# internal-use-only
                set Var(StateOOS) "out_of_scope"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-out_of_scope"
            }
            -pos* {
                if { ![synUtils::matches "-posedge" $flag] } {set type Event; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-posedge" stop]
                }
                incr idx; lappend Var(Posedge) $nxt
                set check_for_duplicate_flag 0   ;# this flag can be repeated
            }
            -qu* {
                if { ![synUtils::matches "-quiet" $flag] } {set type Quiet; break}
                check_conflict Quiet quiet {0 verbose} {1 quiet}
                set Var(Quiet) 1
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-quiet"
            }
            -rel* {
                if { ![synUtils::matches "-relative" $flag] } {set type Time; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-relative" stop]
                }
                incr idx; set Var(Relative) $nxt
                synUtils::check_for_trailing_unit Var(Relative) idx args
            }
            -rep* {
                if { ![synUtils::matches "-repeat" $flag] } {set type Frequency; break}
                check_conflict Frequency repeat
                set Var(Frequency) "repeat"
                if { [info exists synopsys::env(hasZebu)] } {
                    if { ![catch {_getNextArg $idx $argCount $args} nxt] } {
                        if { ![string is integer $nxt] || ($nxt <= 0) } { return -code error [synUtils::ucliMsgReport  UCLI-001 "-repeat" $nxt "a positive integer" stop] }
                        incr idx; set Var(Repeat) $nxt
                    }
                }
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-repeat"
            }
            -ri* {
                if { ![synUtils::matches "-rising" $flag] } {set type Event; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-rising" stop]
                }
                incr idx; lappend Var(Posedge) $nxt
                set check_for_duplicate_flag 0   ;# this flag can be repeated
            }
            -scope {                ;# internal flag
                incr idx; set Var(Scope) [lindex $args $idx]
            }
            -path {
                set Var(Instance) "__SnPs__"
                set instName [lindex $args [incr idx]]
                check_conflict InstOrPath path
                append Var(Instance) $instName
                set Var(InstOrPath) path
                #Using same variable as -instance, just adding prefix
                if {$idx == $argCount || ([string equal -length 1 "-" $instName] && \
                            ![string equal "-all" $instName])} {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-path" stop]
                }
            }
            -sem* {
                if { ![synUtils::matches "-semaphore" $flag] } {set type Semaphore; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-semaphore" stop]
                }
                incr idx; set Var(Semaphore) $nxt
            }
            -sh* {
                if { ![synUtils::matches "-show" $flag] } {set type Show; break}
                set Var(Show) 1
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-show"
            }
            -sk* {
                if { ![synUtils::matches "-skip" $flag] } {set type Skip; break}
                incr idx; set Var(Skip) [lindex $args $idx]
                if { ![regexp {^[0-9]+$} $Var(Skip)] } {
                    return -code error [synUtils::ucliMsgReport UCLI-001 "-skip" $Var(Skip) "integer >= 0" stop]
                }
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-skip"
            }
            -sta* {
                if { ![synUtils::matches "-start" $flag] } {set type Info; break}
                append Var(AssertType) "+start"
            }
            -+start {
                ;# flag name that comes from a restart
                append Var(AssertType) "+start"
            }
            -sto* {
                ;# backward support for -stop (new name is -halt)
                if { ![synUtils::matches "-stop" $flag] } {set type Kind; break}
                check_conflict Kind halt
                set Var(Kind) "halt"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-halt"
            }
            -su* {
                if { ![synUtils::matches "-success" $flag] } {set type Info; break}
                append Var(AssertType) "+success"
            }
            -+success {
                ;# flag name that comes from a restart
                append Var(AssertType) "+success"
            }
            -th* {
                if { ![synUtils::matches "-thread" $flag] } {set type FLIT; break }
                set thread [lindex $args [incr idx]]
                if {$idx == $argCount} {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-thread" stop]
                }
                if { (![regexp {^[0-9]+$} $thread]) && (![string match "C-*" $thread]) } {
                    return -code error [synUtils::ucliMsgReport UCLI-001 "-thread" $thread "a positive integer" stop]
                }
                set Var(Thread) $thread
            }
            -te* {
                ;# internal-use-only
                if { ![synUtils::matches "-test" $flag] } {set type FLIT; break }
                set Var(Test) "test"
            }
            -tr* {
                if { ![synUtils::matches "-true" $flag] } {set type Condition; break }
                set Var(True) "true"
            }
            -ti* {
                if { ![synUtils::matches "-timeout" $flag] } {set type Timeout; break}
                check_conflict SolverCondType timeout
                set Var(SolverCondType) "timeout"
                set Var(Timeout) "timeout"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-timeout"
            }
            -solver {
                if { ![synUtils::matches "-solver" $flag] } {set type Solver; break}
                check_conflict Solver solver
                set Var(Solver) "solver"
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-solver"
            }
            -ser* {
                if { ![synUtils::matches "-serial" $flag] } {set type SerialNo; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-serial" stop]
                }
                incr idx; set Var(SerialNo) $nxt
            }
            -cla* {
                if { ![synUtils::matches "-class" $flag] } {set type Class; break}
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-class" stop]
                }
                incr idx; set Var(Class) $nxt
            }
            -random_o* {
                if { ![synUtils::matches "-random_objects" $flag] } {set type RandomObjects; break}
                set Var(RandomObjects) "random_objects" 
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-random_objects"
            }
            -solver_c* {
                if { ![synUtils::matches "-solver_cond" $flag] } {set type SolverCond; break}
                check_conflict SolverCondType solver_cond
                set Var(SolverCondType) "solver_cond"
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-solver_cond" stop]
                }
                incr idx; set Var(SolverCond) $nxt
            }
            -value {
                ;# internal-use-only: used for reverse debug
                incr idx; set Var(Value) [lindex $args $idx]
            }
            -ve* {
                if { ![synUtils::matches "-verbose" $flag] } {set type Quiet; break}
                check_conflict Quiet verbose {0 verbose} {1 quiet}
                set Var(Quiet) 0
                set indexOk 1 ; set nameOk 1
                lappend flagCombo "-verbose"
            }
            -uvm {
                if [catch {_getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 "-uvm" stop]
                }
                incr idx; set Var(Uvm) $nxt
            }
            -* {
                if { [info exists varsUsed($flag)] } {
                    if { [info exists varsArgs($flag)] } {
                        set idx [expr $idx + $varsArgs($flag)]
                    }
                } else {
                    set type Info; break
                }
            }
            default {
                ;#
                ;# Handle: stop -<flag> (<stop-id>|<stop-name>|"*"|"all")
                ;#
                ;# If arg is a <stop-index>/<stop-name>/"*"/"all", or
                ;# a list of the above, we're modifying an existing stop
                ;# point.  Verify that the id's exist.
                ;#
                if { [info exists Var(IsAssert)] } {
                    if { [info exists Var(Assert)] } { ;# stop -assert only support one single id
                        return -code error [synUtils::ucliMsgReport UCLI-113 stop]
                    } else {
                        set Var(Assert) $flag
                    }
                } else {
                    foreach id $flag {
                        if { $indexOk && [info exists watchList($id)] } {
                            lappend Var(Index) $id

                        } elseif { $nameOk && [set _id [_getIndexFromName $id]] } {
                            lappend Var(Index) $_id

                        } elseif { $nameOk && ($id == "*" || $id == "all") } {
                            eval lappend Var(Index) [getAllUserBreakpoints]
                            set isAll 1

                        } elseif { $indexOk || $nameOk } {
                            ;# stop id not found
                            return -code error [synUtils::ucliMsgReport UCLI-009 $id]
                        } else {
                            return -code error [synUtils::ucliMsgReport UCLI-010 $id]
                        }
                    }
                }
            }
        } ;# switch

        if { [string match {-*} $flag] } {
            if { $check_for_duplicate_flag && [info exists flagsUsed($flag)] } {
                ;# duplicate use of flag.
                return -code error [synUtils::ucliMsgReport UCLI-002 $flag]
            }
            set flagsUsed($flag) 1
        }

    } ;# for loop

    if { [string length $type] } {
        ;#Unknown flag.
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag stop ]
    }

    if $isAll { set Var(Index) [lsort -unique $Var(Index)] }

    ;# verify legal combinations
    return [_verifyArgCombo]

} ;# watch::_parseOptions

;#
;# return child's parent
;#
proc watch::getParent { id } {
    array set Entry [getEntry $id]
    if { [info exists Entry(mbparent,$id)] } {
        return $Entry(mbparent,$id)
    }
    return -code error "getParent: stop point $id doesn't have a parent"
} ;# watch::getParent


;#
;# return parent's children (a list)
;#
proc watch::getChildren { id } {
    array set Entry [getEntry $id]
    if { [info exists Entry(mbchildren,$id)] } {
        return $Entry(mbchildren,$id)
    }
    return ""
}


;#
;# returns true if this watchpoint has a parent
;#
proc watch::isaChild { id } {
    array set Entry [getEntry $id]
    if { [info exists Entry(mbparent,$id)] } {
        return 1
    }
    return 0
} ;# watch::isaChild


# Return value for the corresponding breakpoint entry.
# Return empty string is the entry doesn't exists.
proc watch::getBreakpointInfo {id bpEntry} {
    array set Entry [getEntry $id]
    if { [info exists Entry($bpEntry,$id)] } {
        return $Entry($bpEntry,$id)
    } else {
        return ""
    }
}


;#
;# returns true if this watchpoint has children
;#
proc watch::isaParent { id } {
    array set Entry [getEntry $id]
    if { [info exists Entry(mbchildren,$id)] } {
        return 1
    }
    return 0
} ;# watch::isaParent

;#
;# returns true if this watchpoint has multiple events
;#
proc watch::hasMultipleEvents { id } {
    array set Entry [getEntry $id]
    if { [info exists Entry(mbchildren,$id)] } {
        return 1
    }
    if { [info exists Entry(mbparent,$id)] } {
        return 1
    }
    return 0
} ;# watch::hasMultipleEvents

;#
;# return a list of all entries that are not children
;#
proc watch::getAllExceptChildren {} {
    variable watchList
    set idList {}
    foreach id [array names watchList] {
        array unset Entry
        array set Entry [getEntry $id]
        if { ![info exists Entry(mbparent,$id)] } {
            lappend idList $id
        }
    }
    return $idList
} ;# watch::getAllExceptChildren


# Return 1 if breakpoint is enabled.
proc watch::isEnabled {id} {
    array unset Entry
    array set Entry [getEntry $id]
    set isEnabled 1
    if { [info exists Entry(stateOOS,$id)] } {
        set isEnabled 0
    } elseif { [info exists Entry(state,$id)] } {
        set isEnabled [string equal $Entry(state,$id) "enable"]
    }
    return $isEnabled
}


# Return id list of all enabled breakpoints.
proc watch::getEnabledBreakpoints {} {
    set ids [watch::getAllExceptChildren]
    set result {}
    foreach id $ids {
        set isEnabled [watch::isEnabled $id]
        if {$isEnabled && [getEntryAttribute $id runkeep_index] == ""} {
            lappend result $id
        }
    }
    return $result
}


# Return id list of all breakpoints, created by the user.
# I.e. skip "hidden" breakpoints created by the tool.
proc watch::getAllUserBreakpoints {} {
    set ids [watch::getAllExceptChildren]
    set result {}
    foreach id $ids {
        array set e [getEntry $id]
        if { ![info exists e(hidden,$id)] } {
            lappend result $id
        }
    }
    return $result
}


;#
;# parents keep a list of their children.
;# this routine will remove a child from that list.
;#
proc watch::_removeChild { parent child } {
    variable watchList
    set new_brood {}
    array set Entry [getEntry $parent]
    foreach ch $Entry(mbchildren,$parent) {
        if { $ch != $child } {
            lappend new_brood $ch
        }
    }
    if { [llength $new_brood] == 0 } {
        array unset Entry mbchildren,$parent
    } else {
        set Entry(mbchildren,$parent) $new_brood
    }
    set watchList($parent) [array get Entry]
} ;# watch::_removeChild

proc watch::_verifyArgCombo {} {
    variable Var
    variable flagCombo

    if { [info exists Var(ThreadEvent)] } {
        set msg [_checkThreadEventOption]
        if { [string length $msg] > 0 } {
            if { [info exists Var(Thread)] } {
                return -code error [synUtils::ucliMsgReport UCLI-060 $msg "stop"]
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-005 "-$Var(ThreadEvent)" $msg "stop"]
            }
        }
    }

    ;# test that at least one BP type specified
    if { [_verifyBPSpecified] } {
        ;# verify that an index list was not also given
        if { [_verifyBPActionSpecified] } {
            ;#Incorrect stop index list
            return -code error [synUtils::ucliMsgReport UCLI-013]
        }
        if { [info exists Var(IsAssert)] } {
            if { ! [info exists Var(Assert)] } { ;# -assert without assert_id
                return -code error [synUtils::ucliMsgReport UCLI-112 {stop -assert} {[assertion_id]} stop]
            }
        }
        if { [info exists Var(Solver)] && [info exists Var(Frequency)] && [info exists Var(Index)] } {
            # -once is only applied either of <stop id> or -solver.
            return -code error [synUtils::ucliMsgReport  UCLI-004 "-solver -once" "<stop -id>" stop]
        }
        if { [info exists Var(Cel)] } {
            if { ![info exists Var(Fid)] } {
                return -code error [synUtils::ucliMsgReport UCLI-005 "-cel" "-fid" "stop"]
            }
        }
    } elseif { ! [_verifyNoCond] } {
        ;# no BP specification means we're modifying an existing stop point.

        ;# make sure we got one or more indices along with the flag.
        if { ![info exists Var(Index)] } {
            if { [info exists Var(DupOK)] } {
                ;# If the DupOK flag is given, the GUI is just checking to see if
                ;# that flag can be used (for backward compatability), so no error.
                return {}
            } else {
                set name [lindex $flagCombo 0]
                set msg "a stop point number or BP spec"
                ;#flag specification incomplete
                return -code error [synUtils::ucliMsgReport UCLI-008 $name $msg stop]
            }
        }
        ;# make sure we don't have multiple flags.
        if { [llength $flagCombo] > 1 } {
            ;# illegal flag combination
            return -code error [synUtils::ucliMsgReport  UCLI-004  [lindex $flagCombo 0] [lindex $flagCombo 1]  stop]
        }
    }

    if { [info exists Var(Name)] && $Var(Name) != "" } {
        set index [_getIndexFromName $Var(Name)]
        if { $index } {
            return -code error [synUtils::ucliMsgReport  UCLI-011  $Var(Name) "stop ID #$index" "stop -name"]
        }
    }

    ;# it's not legal to modify child stop points
    if { [info exists Var(Index)] } {
        foreach id $Var(Index) {
            if { [isaChild $id] } {
                return -code error [synUtils::ucliMsgReport UCLI-009 $id]
            }
        }
    }

    return {}
} ;# watch::_verifyArgCombo

;#
;# Check for conflicting combinations, eg: -halt and -continue
;#
proc watch::check_conflict { var accept args } {
    variable Var
    if { [info exist Var($var)] } {
        set curval $Var($var)
        if { [llength $args] } {
            ;# map the Var's actual value to it's flag name
            foreach arg $args {
                foreach { n v } $arg {
                    if { $curval == $n } {
                        set curval $v
                        break
                    }
                }
            }
        }
        if { $curval != $accept } {
            ;#illegal flag combination
            return -code error [synUtils::ucliMsgReport UCLI-004 "-$curval" "-$accept"  stop ]
        }
    }
    return {}
} ;# watch::check_conflict


;#
;#  Interpret the options specified and issue the correct ICL
;#  routine to the tool(s)
;#
proc watch::_issueICL { } {
    variable Var
    variable isAll

    ;# ---------------------------------------------------------------
    ;# check for empty id list
    ;# ---------------------------------------------------------------
    if { [info exists Var(Index)] && [llength $Var(Index)] == 0 } {
        return "No stop points are set"
    }

    ;# ---------------------------------------------------------------
    ;# check for a -show <stop-id> command
    ;# ---------------------------------------------------------------
    if { [info exists Var(Show)] } {
        return [watch::display -watch_impl]
    }

    ;# ===============================================================
    ;# First handle different stop types - only one of these can be
    ;# processed per command.
    ;# ===============================================================

    ;# ---------------------------------------------------------------
    ;#  Time stop points (absolute/negative)
    ;#  watch -absolute|-relative <time>
    ;# ---------------------------------------------------------------
    if { [info exists Var(Absolute)] || [info exists Var(Relative)] } {
        return [_setupTime]
    }

    ;# stop -counter <kind> -value <number> [-thread <tid> -base_depth <int>]
    if { [info exists Var(Counter)] } {
        return [_setupCounter]
    }

    ;# ---------------------------------------------------------------
    ;#  File/Line/Instance/Thread stop points
    ;#  watch -file <filenm> -line <nbr> [-instance <name>] [-thread <id>]
    ;#        [-test]
    ;# ---------------------------------------------------------------
    if { [info exists Var(File)] || [info exists Var(Line)] } {
        return [_setupFLIT]
    }

    ;# ---------------------------------------------------------------
    ;#  RoutineName/Thread stop points
    ;#  watch -in <name> -thread <id> | -allthreads
    ;# ---------------------------------------------------------------
    if { [info exists Var(In)] } {
        return [_setupIT]
    }

    ;# ---------------------------------------------------------------
    ;#  Posedge/Negedge/Change stop points
    ;#  watch -posedge|negedge|change <name>
    ;# ---------------------------------------------------------------
    if { [info exists Var(Posedge)] ||
        [info exists Var(Negedge)] ||
        [info exists Var(Change)] } {
        return [_setupEvent]
    }

    ;# ---------------------------------------------------------------
    ;#  Mailbox or Semaphore stop points
    ;#  stop -mailbox|semaphore <id> [-thread <tid>]
    ;# ---------------------------------------------------------------
    if { [info exists Var(Mailbox)] || [info exists Var(Semaphore)] } {
        return [_setupObject]
    }

    ;# ---------------------------------------------------------------
    ;#  Thread ONLY stop points
    ;#  stop -thread <tid>
    ;# ---------------------------------------------------------------
    if { [info exists Var(Thread)] } {
        return [_setupThread]
    }

    ;# ---------------------------------------------------------------
    ;#  OVA/Vera extension
    ;#  watch -assert [<id>] [-start | -success | -failure]
    ;# ---------------------------------------------------------------
    if { [info exists Var(Assert)] } {
        set assertType "+start+success+failure"
        if { [info exists Var(AssertType)] } {set assertType $Var(AssertType)}
        return [_addAssert $assertType $Var(Assert)]
    }

    ;# ---------------------------------------------------------------
    ;#  Constraint randomize stop points
    ;#  stop -solver [-serial <num>]
    ;# ---------------------------------------------------------------
    if { [info exists Var(Solver)] || [info exists Var(SerialNo)] } {
        return [_setupSolver]
    }

    ;# ---------------------------------------------------------------
    ;#  Covergroup stop points
    ;#  stop -cov_defn <defn_name> [-cov_inst <inst_name>]
    ;# ---------------------------------------------------------------
    if { [info exists Var(CovgDefn)] || [info exists Var(CovgInst)] } {
        return [_setupCovergroup]
    }

    ;# ---------------------------------------------------------------
    ;#  UVM stop points
    ;#  stop -uvm (error | fatal)
    ;# ---------------------------------------------------------------
    if { [info exists Var(Uvm)] } {
        return [_setupUvm $Var(Uvm)]
    }

    ;# ---------------------------------------------------------------
    ;# zebu sw notifier -cel 
    ;# ---------------------------------------------------------------
    if { [info exists Var(Cel)] } {
        return [_setupCel]
    }

    ;# ---------------------------------------------------------------
    ;# zebu sw dynamic trigger -expression
    ;# ---------------------------------------------------------------
    if { [info exists Var(Expression)] } {
        return [_setupDynTrig]
    }

    ;# ---------------------------------------------------------------
    ;#  Update Condition attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Condition)] } {
        if { [info exists Var(Index)] } {
            set index $Var(Index)
        } else {
            set index -1
        }

        return [_registerWatchCondition 0 $index]
    }

    ;# ---------------------------------------------------------------
    ;# check for just a "-instance <i>" flag
    ;# ---------------------------------------------------------------
    if { [info exists Var(Instance)] } {
        return "stop -instance $Var(Instance); requires -line or -thread"
    }

    ;# ===============================================================
    ;# If we get this far, we're modifying existing stop point(s)
    ;# ===============================================================

    ;# ---------------------------------------------------------------
    ;#  Delete stop point
    ;# ---------------------------------------------------------------
    if { [info exists Var(Delete)] } {
        _deleteWatchPoints $Var(Index) $isAll
        return $Var(Index)
    }

    ;# ---------------------------------------------------------------
    ;#  Enable/Disable stop point
    ;# ---------------------------------------------------------------
    if { [info exists Var(State)] } {
        return [_updateWatchState $Var(State) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;#  out_of_scope stop point
    ;# ---------------------------------------------------------------
    if { [info exists Var(StateOOS)] } {
        return [_updateWatchState $Var(StateOOS) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;#  associate controller and controllee BPs
    ;# ---------------------------------------------------------------
    if { [info exists Var(Associate)] } {
        return [_setupAssociate $Var(Index) 1 ]
    }
    if { [info exists Var(Associated_by)] } {
        return [_setupAssociatedBy $Var(Index) 1 ]
    }

    ;# ---------------------------------------------------------------
    ;#  Update Once/Repeat attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Frequency)] } {
        if { ![info exists Var(Solver)] } {
            return [_updateWatchFrequency $Var(Frequency) $Var(Index)]
        }
    }

    ;# ---------------------------------------------------------------
    ;#  Update Stop/Continue attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Kind)] } {
        return [_updateWatchKind $Var(Kind) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;# Update Checkpoint attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Checkpoint)] } {
        if [ucliCore::isNativeUcliMode] {
            return -code error [synUtils::ucliMsgReport UCLI-132]
        }
        return [_updateWatchCheckpoint $Var(Checkpoint) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;# Update CheckpointLabel attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(CheckpointLabel)] } {
        if [ucliCore::isNativeUcliMode] {
            return -code error [synUtils::ucliMsgReport UCLI-132]
        }
        return [_updateWatchCheckpoint $Var(CheckpointLabel) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;#  Update Command attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Command)] } {
        return [_updateWatchCommand $Var(Command) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;#  Update Name attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Name)] } {
        ;# Names must be uniq so only one index is allowed, not a list.
        if { [llength $Var(Index)] > 1 } {
            return -code error "only one stop point id allowed with -name flag"
        }
        return [_updateWatchName $Var(Name) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;#  Update Quiet attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Quiet)] } {
        return [updateWatchAttribute "quiet" $Var(Quiet) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;#  Update "hidden" attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Hidden)] } {
        return [updateWatchAttribute "hidden" $Var(Hidden) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;#  Update Skip attribute
    ;# ---------------------------------------------------------------
    if { [info exists Var(Skip)] } {
        return [_updateWatchSkip $Var(Skip) $Var(Index)]
    }

    ;# ---------------------------------------------------------------
    ;#  If -dupok flag given by itself, it is OK.  The GUI is just
    ;#  checking if the flag can be used.
    ;# ---------------------------------------------------------------
    if { [info exists Var(DupOK)] } {
        return "0"
    }

    ;#Internal error
    return -code error [synUtils::ucliMsgReport UCLI-006 "stop _issueICL"]
} ;# watch::_issueICL


;# ----------------------------------------------------------------------
;# ----------------------------------------------------------------------
;#   Internal utility routines
;# ----------------------------------------------------------------------
;# ----------------------------------------------------------------------


;#
;#  Check if the next argument starts with a dash '-'
;#    if yes then return
;#    else place the 'argument' in item array
;#
proc watch::_getNextArg { idx arglen argsList } {

    ;# there isn't another argument specified
    if { $arglen <= [expr $idx + 1] } { return -code error {} }

    incr idx;
    set element [lindex $argsList $idx]
    ;# return empty string if next arg starts with das '-'
    if { [string equal -length 1 "-" $element] } {return -code error {} }

    return $element
} ;# watch::_getNextArg

proc watch::_setupCheckpointIfNeeded { idx } {
    variable Var

    if { [info exists Var(Checkpoint)] } {
        if { [string is integer -strict $idx] } {
            _updateWatchCheckpoint "add" $idx
        }
    }
} ;# watch::_setupCheckpointIfNeeded

;#-------------------------------------------------------------------
;#  Man/help for 'watch'
;#-------------------------------------------------------------------

helpdoc set {synopsys::stop} {
    brief    [watch::_manWatchText]
    usage    [watch::_manWatchInfo]
    examples [watch::_manWatchExamples]
    options  { subst noindent }
}

proc watch::_manWatchText { } {
    return "Add, delete or display simulation breakpoints"
} ;# watch::_manWatchText


;#
;#  Return the valid options for the command '-info'
;#
proc watch::_manWatchInfo { } {
    append msg "    stop \[-children\]  ;# display list of currently set stop points\n"
    append msg "                        ;# for 'event' stop points, display any child 'event' stop points\n"
    append msg "Stop types:\n"
    append msg [_manWatchFLIT]
    append msg [_manWatchTime]
    append msg [_manWatchEvent]
    append msg [_manWatchIn]
    append msg [_manWatchThread]
    append msg [_manWatchMailbox]
    append msg [_manWatchSemaphore]
    append msg [_manWatchConditionType]
    append msg [_manWatchAssert]
    append msg [_manWatchSolver]
    append msg [_manWatchCovergroup]
    append msg [_manWatchUvm]
    if [info exists synopsys::env(hasZebu)] {
        append msg [_manWatchSimXL]
    }

    append msg "Stop actions:\n"
    append msg [_manWatchShow]
    append msg [_manWatchDelete]
    append msg [_manWatchState]
    append msg [_manWatchFrequency]
    append msg [_manWatchKind]
    append msg [_manWatchQuiet]
    append msg [_manWatchHidden]
    append msg [_manWatchCommand]
    append msg [_manWatchCondition]
    append msg [_manWatchName]
    append msg [_manWatchSkip]
    append msg [_manWatchCheckpoint]
    append msg "    Use '*' to match all <stop-ids>\n"

    return [string trimright $msg]
} ;# watch::_manWatchInfo


;#  Man for 'stop -file <file> -line <line> -instance <inst> -thread <tid>'
proc watch::_manWatchFLIT {} {
    variable _ICL

    if { ![synUtils::checkSupported flit _ICL] } { return {} }
    set msg "    stop -line <lineno> \[-file <file>\] \[-instance <nid>\] \[-thread <tid> | -allthreads\] \[-cond <expr>\] \[-object <var>\] \[-object_id <oid>\] \[-checkpoint\]\n"
    append msg "        where 'lineno' is a line number\n"
    append msg "              'file' is a file name\n"
    append msg "              'nid' is a nested identifier (hierarchical path name)\n"
    append msg "              'tid' is a thread id\n"
    append msg "              '-allthreads' apply the stop point to all threads (default)\n"
    append msg "              'expr' is the expression to evaluate the expression whenever the BP is triggered.\n"
    append msg "              'var' is a class variable referencing a class object.\n"
    append msg "              'oid' is a class object ID and overrides the -object <var> option.\n"
    append msg "              '-checkpoint' creates one when hit.\n"
    return $msg
} ;# watch::_manWatchFLIT

;#  Man for 'stop -absolute | relative <time>'
proc watch::_manWatchTime {} {
    variable _ICL

    if { ![synUtils::checkSupported time _ICL] } { return {} }
    set msg "    stop -absolute | -relative <time> \[-checkpoint\]\n"
    append msg "        where 'time' is a <number>\[.<number\]\[unit\]\n"
    append msg "              'unit' is one of \[ s | ms | us | ns | ps | fs \]\n"
    append msg "              '-checkpoint' creates one when hit\n"
    return $msg
} ;# watch::_manWatchTime

;#  Man for 'stop -posedge | negedge | change <nid>'
proc watch::_manWatchEvent {} {
    variable _ICL

    if { ![synUtils::checkSupported change _ICL] } { return {} }
    set msg    "    stop -posedge <nid> | -rising <nid> \[-one_event\] \[-checkpoint\] \[-frame_id <fid>\]\n"
    append msg "    stop -negedge <nid> | -falling <nid> \[-one_event\] \[-checkpoint\] \[-frame_id <fid>\]\n"
    append msg "    stop -change  <nid> | -event <nid> \[-one_event\] \[-checkpoint\] \[-frame_id <fid>\]\n"
    append msg "        where 'nid' is a nested identifier (hierarchical path name)\n"
    ;#for star 9000191495 - zhhuang
    append msg "        posedge means 0-->1 and negedge means 1-->0\n"
    append msg "        multiple specs will create an OR condition\n"
    append msg "        one_event allows the simulation to stop for only \"one event\" per simulation time.\n"
    append msg "        '-checkpoint' creates one when hit\n"
    append msg "        'frame_id <fid>' looks up 'nid' based on the frame ID.\n"
    return $msg
} ;# watch::_manWatchEvent

;#  Man for 'stop -thread <tid>'
proc watch::_manWatchThread {} {
    variable _ICL
    if { ![synUtils::checkSupported thread _ICL] } { return {} }
    set    msg "    stop -thread <tid> \[-enter|-end\] \[-checkpoint\]\n"
    append msg "        where 'tid' is a valid tool thread identifier\n"
    append msg "              '-enter' means thread creating and resuming\n"
    append msg "              '-end' means thread terminating\n"
    append msg "              '-checkpoint' creates one when hit\n"
    return $msg
} ;# watch::_manWatchThread

;#  mailbox usage (e.g. '-mailbox <id> [-thread <tid> | -allthreads]')
proc watch::_manWatchMailbox {} {
    variable _ICL
    if { ![synUtils::checkSupported object _ICL] } { return {} }
    set msg "    stop -mailbox <mid> \[-thread <tid> | -allthreads\] \[-checkpoint\]\n"
    append msg "        where 'mid' is a valid tool mailbox identifier\n"
    append msg "              'tid' is a valid tool thread identifier\n"
    append msg "              '-allthreads' apply the stop point to all threads (default)\n"
    append msg "              '-checkpoint' creates one when hit\n"
    return $msg
} ;# watch::_manWatchMailbox

;#  semaphore usage (e.g. '-semaphore <id> [-thread <tid> | -allthreads]')
proc watch::_manWatchSemaphore {} {
    variable _ICL
    if { ![synUtils::checkSupported object _ICL] } { return {} }
    set msg "    stop -semaphore <sid> \[-thread <tid> | -allthreads\] \[-checkpoint\]\n"
    append msg "        where 'sid' is a valid tool semaphore identifier\n"
    append msg "              'tid' is a valid tool thread identifier\n"
    append msg "              '-allthreads' apply the stop point to all threads (default)\n"
    append msg "              '-checkpoints' creates one when hit\n"
    return $msg
} ;# watch::_manWatchSemaphore

;#  Man for 'stop -in <name> -thread <tid>'
proc watch::_manWatchIn {} {
    variable _ICL

    if { ![synUtils::checkSupported it _ICL] } { return {} }
    set msg "    stop -in <name> \[-thread <tid> | -allthreads\] \[-cond <expr>\] \[-object <var>\] \[-object_id <oid>\] \[-end\] \[-checkpoint\]\n"
    append msg "        where 'name' is a task/function routine\n"
    append msg "              'tid' is a thread identifier\n"
    append msg "              '-allthreads' apply the stop point to all threads (default)\n"
    append msg "              'expr' is the expression to evaluate the expression whenever the BP is triggered.\n"
    append msg "              'var' is a class variable referencing a class object.\n"
    append msg "              'oid' is a class object ID and overrides the -object <var> option.\n"
    append msg "              '-end' apply the stop point to the end of the task/function.\n"
    append msg "              '-checkpoint' creates one when hit.\n"
    return $msg
} ;# watch::_manWatchIn

# newly added switch for simXL flow
proc watch::_manWatchSimXL {} {
    set    msg "    These stop types are only supported in simXL:\n"
    append msg "    stop -cel <file> -fid <fid> \[-action <action>\] \[-once | -repeat \[num\]\]\n"
    append msg "        where 'file' is the Complex Event Language (CEL) FSM file\n"
    append msg "              'fid' is a ZTDB file ID returned when the file was opened by 'dump -file'\n"
    append msg "              'action' is a Tcl procedure to be executed when the stop point triggers\n"
    append msg "    stop -expression <expr> -name <name>\n"
    append msg "        where 'expr' is an equation\n"
    append msg "              'name' is the dynamic trigger name and the instantiation path\n"
    return $msg
} ;# watch::_manWatchExpression

;#  show usage
proc watch::_manWatchShow {} {
    set msg "    stop -show <stop-id>\n"
    append msg "               display the specified stop points\n"
    return $msg
} ;# watch::_manWatchShow

;#  delete usage
proc watch::_manWatchDelete {} {
    set msg "    stop -delete <stop-id>\n"
    append msg "               remove an existing stop point\n"
    return $msg
} ;# watch::_manWatchDelete

;#  'state' usage (e.g. 'enable | disable')
;#  'stateOOS' usage (e.g. 'out_of_scope')
proc watch::_manWatchState {} {
    set msg "    stop -enable | -disable <stop-id>\n"
    append msg "               enable or disable an existing stop point\n"
    return $msg
} ;# watch::_manWatchState

;#  'kind' usage (e.g. 'halt | continue')
proc watch::_manWatchKind {} {
    set msg    "    stop -halt | -continue <stop-id>|<stop-specification>\n"
    append msg "               determines action when stop point triggers\n"
    return $msg
} ;# watch::_manWatchKind

;#  'frequency' usage (e.g. 'once | repeat')
proc watch::_manWatchFrequency {} {
    if [info exists synopsys::env(hasZebu)] {
        set msg    "    stop -once | -repeat \[N\] <stop-id>|<stop-specification>\n"
    } else {
        set msg    "    stop -once | -repeat <stop-id>|<stop-specification>\n"
    }
    append msg "               controls the number of times the stop point triggers\n"
    return $msg
} ;# watch::_manWatchFrequency

proc watch::_manWatchQuiet {} {
    set msg    "    stop -quiet | -verbose <stop-id>|<stop-specification>\n"
    append msg "               disable or enable message printed when stop point triggers\n"
    return $msg
} ;# watch::_manWatchQuiet

proc watch::_manWatchHidden {} {
    set msg    "    stop -hidden <stop-id>|<stop-specification>\n"
    append msg "               don't show stop point in stop point listing.\n"
    return $msg
}

;#  'skip' usage, eg, "-skip 5"
proc watch::_manWatchSkip {} {
    set msg "    stop -skip <num> <stop-id>|<stop-specification>\n"
    append msg "               skip <num> times before stopping\n"
    return $msg
} ;# watch::_manWatchSkip

proc watch::_manWatchCheckpoint {} {
    set msg "    stop -checkpoint <stop-id>\n"
    append msg "               create a checkpoint when breakpoint is hit\n"
    return $msg
} ;# watch::_manWatchCheckpoint

proc watch::_manWatchName {} {
    set msg    "    stop -name <string> <stop-id>|<stop-specification>\n"
    append msg "               specify a name for this stop point\n"
    return $msg
} ;# watch::_manWatchName

;#  'command' usage
proc watch::_manWatchCommand {} {
    set msg "    stop -command { tcl_script } <stop-id>|<stop-specification>\n"
    append msg "        where 'tcl_script' contains Tcl commands to\n"
    append msg "               execute when the stop point triggers\n"
    return $msg
} ;# watch::_manWatchCommand

;#  'condition' usage
proc watch::_manWatchConditionType {} {
    set msg "    stop -condition { tool_condition } \[-one_event\]\n"
    append msg "        where 'tool_condition' is an expression (containing\n"
    append msg "               only static scalar variables) to evaluate to\n"
    append msg "               determine if the stop point triggers.\n"
    append msg "               Simulation will stop for only \"one event\" per simulation time.\n"
    return $msg
} ;# watch::_manWatchConditionType
proc watch::_manWatchCondition {} {
    set msg "    stop -condition { tool_condition } \[<stop-id>|<stop-specification>\]\n"
    append msg "        where 'tool_condition' is an expression to\n"
    append msg "               evaluate to determine if the stop point triggers.\n"
    return $msg
} ;# watch::_manWatchCondition

;#  Man for 'stop -assert <assert_id> [<assert_stop_type> ...]'
proc watch::_manWatchAssert {} {
    set    msg "    stop -assert <assert_id> \[<assert_stop_type> ...\] \[-checkpoint\]\n"
    append msg "        where 'assert_id' is a valid OVA/SVA identifier\n"
    append msg "               only one identifier is allowed and required\n"
    append msg "              'assert_stop_type' is the type of the assertion\n"
    append msg "               stop point (or callback). It could be one of -start|-success\n"
    append msg "               |-failure|-end|-any\n"
    append msg "               \"-end\" is same as \"-success -failure\"\n"
    append msg "               \"-any\" is same as \"-start -end\" (default)\n"
    append msg "               '-checkpoint' creates one when hit\n"
    return $msg
} ;# watch::_manWatchAssert

;# Man for 'stop -cov_defn <covergroup_name> |-cov_inst <covergroup_inst_name>'
proc watch::_manWatchCovergroup {} {
    set    msg "    stop -cov_defn <name> | -cov_inst <inst_name> \[-dumpDB\] \[-checkpoint\]\n"
    append msg "        where 'name' is the name of one covergroup definition. \n"
    append msg "                          When its instances finish sampling, \n"
    append msg "                          the stop point triggers. \n"
    append msg "              'inst_name' is the name of one covergroup instance. \n"
    append msg "                          When this instance finishes sampling, \n"
    append msg "                          the stop point triggers. \n"
    append msg "              '-dumpDB' dumps coverage database when hit.\n"
    append msg "              '-checkpoint' creates one when hit.\n"
    return $msg
} ;# watch::_manWatchSolver


# Man for 'stop -uvm'.
proc watch::_manWatchUvm {} {
    set    msg "    stop -uvm (error | fatal) \[-checkpoint\]\n"
    append msg "              Stop at UVM error or fatal message.\n"
    append msg "              '-checkpoint' creates one when hit.\n"
    return $msg
}


;# Man for 'stop -solver [-once | -serial <num>]'
proc watch::_manWatchSolver {} {
    set    msg "    stop -solver \[-once | -serial <num>| -skip <snum> | -condition {<expr>} \] \[-checkpoint\]\n"
    append msg "    stop -solver \[-class <name>\] \[-random_objects\] \[-solver_cond {<expr>}\] \[-checkpoint\]\n"
    append msg "    stop -solver \[-object_id <id>\] \[-solver_cond {<expr>}\] \[-checkpoint\]\n"
    append msg "        where 'num' is the valid serial number of a randomize call \n"
    append msg "              'snum' skip times before stopping\n"
    append msg "              'name' is the class name that the built-in randomize method belongs to. \n"
    append msg "              'id' is a class object ID. \n"
    append msg "              'expr' is the expression to evaluate to determine if the stop point triggers.\n"
    append msg "              'random_objects' is switch to check active object set.\n"
    append msg "              'checkpoint' creates one when hit.\n"
    append msg "    stop -solver -inconsistency\n"
    append msg "        Set a breakpoint for when solver inconsistency errors occur\n"
    append msg "    stop -solver -timeout\n"
    append msg "        Set a breakpoint for when solver timeout errors occur\n"
    return $msg
} ;# watch::_manWatchSolver

;#
;#  Watch examples
;#
proc watch::_manWatchExamples {} {
    variable _ICL

    set prompt [help::getPrompt]
    append msg "    $prompt" "stop -posedge clock -once -command {puts \"clock changed\" ; my_routine}\n"
    append msg "    1\n"
    append msg [_manWatchExampleTime $prompt]
    append msg "    $prompt" "stop -disable 1\n"
    append msg "    1\n"
    append msg "    $prompt" "stop -event carry -name watchC -command {\n"
        append msg "        if { \[get carry\] == \"1\" } {\n"
            append msg "           puts \"Sig carry goes high at \[senv time\]\"\n"
            append msg "           stop -delete watchC  ;# remove this trace\n"
        append msg "        }\n"
    append msg "     } -repeat -continue ;# run until high\n"

    return $msg
} ;# watch::_manWatchExamples

proc watch::_manWatchExampleTime { {prompt "ucli% "}} {
    variable _ICL
    if { ![synUtils::checkSupported time _ICL] } { return {} }
    append msg "    $prompt" "stop -relative 100 -repeat\n"
    append msg "    2\n"
    return $msg
} ;# watch::_manWatchExampleTime

;#
;#  Add a 'file/line' stop point (either file/line or line)
;#   return the stop point index
;#
proc watch::_setupFLIT {} {
    variable Var

    ;# verify that not attempting to add time or event also
    if { [_verifyNoTime] || [_verifyNoEvent] } {
        ;# Only one form of stop point may be added at a time
        return -code error [synUtils::ucliMsgReport  UCLI-012]
    }

    ;# set 'file' based on what was passed in or current env array
    if { [info exists Var(File)] } { set file $Var(File)
    } else {
        set file [synEnv::getValue file]
        set actFile [synEnv::getValue activeFile]
        if { [string compare $file $actFile] } {
            ;# actveFile is not same as current File
            ;# current File is the default file in which line BP is set
            synUtils::ucliMsgReportWarn UCLI-STOP-CURRENT-FILE $file $actFile
        }
    }

    ;# set 'line' based on what was passed in
    if { [info exists Var(Line)] } {
        set line $Var(Line)
    } else {
        return -code error [synUtils::ucliMsgReport  UCLI-001 "-line" "" "line number > 0" stop]
    }

    ;# set 'fuzzylinelist' to {line+1 line-1 line+2 line-2 ... line+fuzzy line-fuzzy}
    set fuzzylinelist ""
    if { [info exists Var(Fuzzy)]} {
        if { [catch {expr int($Var(Fuzzy))} fuzzynum] == 0} {
            for {set i 1} {$i <= $fuzzynum} {incr i} {
                lappend fuzzylinelist [expr $line + $i]
                set j [expr $line - $i]
                if { $j > 0 } {lappend fuzzylinelist $j}
            }
        }
    }

    # When to ask tool or CBug or both? Also when to automatically
    # attach CBug? There subtle rules which depend on the file extension
    # and if this "set BP" of "check if line is breakable"
    set target1 -tool_first
    set target2 {}

    if { [info exists Var(Test)] && [info exists Var(File)] } {
        if { [synUtils::fname_is_C_domain $Var(File)] } {
            if { [synUtils::fname_is_mixed_C_HDL_domain $Var(File)] } {
                # test breakable line in mixed domain, e.g. foo.h :
                # don't attach cbug, check tool first, combine
                set target1 -tool
                set target2 -cbug
            } else {
                # test breakable line in C domain, e.g. foo.c :
                # attach cbug, check cbug first, combine
                catch { cbug -auto }
                set target1 -cbug
                set target2 -tool
            }
        } else {
            # test breakable line in HDL domain, e.g. foo.v :
            # check tool only
            set target1 -tool
            set target2 {}
        }
        if {$target2=="-cbug" && ![ucliCore::cbugActive] } { set target2 {} }
    }
    if { ![info exists Var(Test)] && [info exists Var(File)] } {
        if { [synUtils::fname_is_C_domain $Var(File)] } {
            if { [synUtils::fname_is_mixed_C_HDL_domain $Var(File)] } {
                # set BP in mixed domain:
                # try tool first, attach&try CBug if tool fails
                set target1 -tool_first_cbug_auto
                set target2 {}
            } else {
                # set BP in C domain: try CBug first
                catch { cbug -auto }
                set target1 -cbug_first
                set target2 {}
            }
        } else {
            # set BP in HDL domain: try tool first
            set target1 -tool_first
            set target2 {}
        }
    }

    if { [info exists Var(Instance)] } { set instance $Var(Instance)
    } else {
        ;# Default is the empty string
        set instance "\"\""
    }

    ;# catch '-thread <tid>' and 'allthreads'
    set foomsg [_verifyThreadAllthreads]
    if { [string length $foomsg] } {
        return -code error $foomsg
    }

    ;# set 'thread' based on what was passed in
    if { [info exists Var(Thread)] } {
        set thread $Var(Thread)
    } else { set thread "" }

    ;# set 'condition' based on what was passed in
    if { [info exists Var(Condition)] } {
        set condition $Var(Condition)
    } else { 
        set condition "" 
    }

    ;# set 'object' or object_id based on what was passed in
    if { [info exists Var(ObjectID)] } {
        set object_id $Var(ObjectID)
        set object ""
    } elseif { [info exists Var(Object)] } {
        set object_id ""
        set object $Var(Object)
    } else {
        set object_id ""
        set object ""
    }
    ;# set 'mindex' based on what was passed in
    if { [info exists Var(MIndex)] } {
        set mindex $Var(MIndex)
    } else {
        set mindex ""
    }

    ;# set 'moffset' based on what was passed in
    if { [info exists Var(MOffset)] } {
        set moffset $Var(MOffset)
    } else {
        set moffset ""
    }

    ;# set 'poffset' based on what was passed in
    if { [info exists Var(POffset)] } {
        set poffset $Var(POffset)
    } else {
        set poffset ""
    }

    if { [info exists Var(StartCol)] } {
        set start_col $Var(StartCol)
    } else {
        set start_col ""
    }

    if { [info exists Var(EndCol)] } {
        set end_col $Var(EndCol)
    } else {
        set end_col ""
    }

    if { [info exists Var(Checkpoint)] } {
        set checkpoint "add"
    } else {
        set checkpoint ""
    }

    set foomsg [_verifyMacroIndexOffset]
    if { [string length $foomsg] } {
        return -code error $foomsg
    }
    ;# set 'test' based on what was passed in
    if { [info exists Var(Test)] } {
        set test $Var(Test)
    } else { set test "\"\"" }

    if { $target2 == {} } {
        # let uclCore::sendTool deal with -tool_first, -cbug_first, ...
        # if necessary, then it will ask both and combine
        if { [catch {_addFLIT $file $line $instance $thread $target1 $test $condition $object $object_id $mindex $moffset $poffset $start_col $end_col $checkpoint} flbpresult ] == 0 } {
            return $flbpresult
        } else {
            foreach l $fuzzylinelist {
                if { [catch {_addFLIT $file $l $instance $thread $target1 $test $condition $object $object_id $mindex $moffset $poffset $start_col $end_col $checkpoint} flbpsucc] == 0 } {
                    puts "Note: BP is set on Line $l instead of Line $line because source code is modified"
                    return $flbpsucc
                }
            }
            return -code error $flbpresult
        }

    } else {
        # Ask both and combine response
        if { ![info exists Var(Test)] } {
            set msg "watch::_setupFLIT: use target2 only for -test"
            return -code error [synUtils::ucliMsgReport  UCLI-006 $msg]
        }
        if { [catch { _addFLIT $file $line $instance $thread $target1 $test $condition $object $object_id $mindex $moffset $poffset $start_col $end_col $checkpoint } result1 ]} {
            set result1 "E"
        }
        set result1 [watch::_strip_breakable_response $result1]
        if { $result1=="1"} {
            # line is breakable, it won't get any better than that
            return $result1
        }
        if { [catch { _addFLIT $file $line $instance $thread $target2 $test $condition $object $object_id $mindex $moffset $poffset $start_col $end_col $checkpoint } result2 ]} {
            set result2 "E"
        }
        set result2 [watch::_strip_breakable_response $result2]
        # 1=breakble, 0=not breakable, 2=unknown, E=error response
        set twinval "$result1$result2"
        switch -glob -- $twinval {
            1* -
            *1 { return 1 }
            00 -
            0E -
            E0 { return 0 }
            20 -
            22 -
            2E -
            02 -
            E2 -
            EE { return 2 }
            default { # puts "unhandled value $twinval";
            return 2 }
        }
    }
} ;# watch::_setupFLIT

;# make sure result is just "0", "1" or "2", use "E" in unrecognizable
proc watch::_strip_breakable_response { value } {
    switch -glob $value {
        0* { return "0" }
        1* { return "1" }
        2* { return "2" }
        default { return "E" }
    }
} ;# watch::_strip_breakable_response

proc watch::_verifyMacroIndexOffset {} {
    variable Var

    if { ![info exists Var(MIndex)] && ![info exists Var(MOffset)] } {
        return;
    }

    ;#  Illegal if not specify '-mindex ' and '-moffset' together
    if { ![info exists Var(MIndex)] } {
        return [synUtils::ucliMsgReport UCLI-001 "-mindex" null "used together with -moffset" stop]
    } elseif { ![info exists Var(MOffset)] } {
        return [synUtils::ucliMsgReport UCLI-001 "-moffset" null "used together with -mindex" stop]
    }

    ;#  "-mindex" should >= 0
    if { $Var(MIndex) < 0 || int($Var(MIndex)) != double($Var(MIndex)) } {
        return [synUtils::ucliMsgReport UCLI-001 "-mindex" $Var(MIndex) "macro index number >= 0" stop]
    }
    ;#  "-moffset" should >= 1
    if { $Var(MOffset) < 1 || int($Var(MOffset)) != double($Var(MOffset)) } {
        return [synUtils::ucliMsgReport UCLI-001 "-moffset" $Var(MOffset) "macro offset number >= 1" stop]
    }

    return
} ;# watch::_verifyMacroIndexOffset

;#  Illegal to specify '-thread <tid>' and '-allthreads' together
proc watch::_verifyThreadAllthreads {} {
    variable Var
    if { [info exists Var(Thread)] && [info exists Var(Allthreads)] } {
        return [synUtils::ucliMsgReport  UCLI-004 "-thread" "-allthreads" stop]
    }
    return
} ;# watch::_verifyThreadAllthreads

;#
;#  Add a file/line/instance stop point
;#
proc watch::_addFLIT { file line instance thread target test condition object object_id mindex moffset poffset start_col end_col checkpoint} {
    variable watch
    variable Var
    if { $mindex == "" } {
        set hasMacro 0
    } else {
        set hasMacro 1
    }

    if { $poffset == "" } {
        set hasProtect 0
    } else {
        set hasProtect 1
    }

    set index $watch(index)
    if { $hasMacro == 0 } {
        if { $hasProtect == 0 } {
            set options [list $file $line $instance $thread watch $index $condition $object $object_id $test $start_col $end_col]
        } else {
            set options [list $file $line $instance $thread watch $index $condition $object $object_id $poffset "" $test $start_col $end_col]
        }
    } else {
        set options [list $file $line $instance $thread watch $index $condition $object $object_id $mindex $moffset $test $start_col $end_col]
    }
    set Var(_ICLcmd) "_icl_stopFLIT $options"

    set followActiveScope $config::FollowActiveScope
    set config::FollowActiveScope 0
    if { $hasMacro == 0 } {
        if { $hasProtect == 0 } {
            set response [synUtils::sendTool3 $target _icl_stopFLIT \
                    $file $line $instance $thread watch $index $condition $object $object_id $test $start_col $end_col]
        } else {
            set response [synUtils::sendTool3 $target _icl_stopFLIT \
                    $file $line $instance $thread watch $index $condition $object $object_id $poffset "" $test $start_col $end_col]
        }
    } else {
        set response [synUtils::sendTool3 $target _icl_stopFLIT \
                $file $line $instance $thread watch $index $condition $object $object_id $mindex $moffset $test $start_col $end_col]
    }

    set config::FollowActiveScope $followActiveScope
    array set Rtn [synUtils::parseUniqueResponse $response]

    if { $test == "\"\"" } {
        if { $instance != "\"\"" } {
            if { [synUtils::hasError] } {
                ;# try a scope.instance variant
                set ninstance [ synopsys::env scope ]
                append ninstance "."
                append ninstance $instance

                if { $hasMacro == 0 } {
                    if { $hasProtect == 0 } {
                        set response [synUtils::sendTool3 $target _icl_stopFLIT \
                                $file $line $ninstance $thread watch $index $condition $object $object_id $test]
                    } else {
                        set response [synUtils::sendTool3 $target _icl_stopFLIT \
                                $file $line $ninstance $thread watch $index $condition $object $object_id $poffset "" $test]
                    }
                } else {
                    set response [synUtils::sendTool3 $target _icl_stopFLIT \
                            $file $line $ninstance $thread watch $index $condition $object $object_id $mindex $moffset $test]
                }
                array set Rtn [synUtils::parseUniqueResponse $response]

                if { [synUtils::hasError] } {
                    ;# instance not found at all. So do the first attempt again
                    ;# to get the correct message (otherwise the instance reported
                    ;# is of the form: top.a.top.a not found)

                    if { $hasMacro == 0 } {
                        if { $hasProtect == 0 } {
                            set response [synUtils::sendTool3 $target _icl_stopFLIT \
                                    $file $line $instance $thread watch $index $condition $object $object_id $test]
                        } else {
                            set response [synUtils::sendTool3 $target _icl_stopFLIT \
                                    $file $line $instance $thread watch $index $condition $object $object_id $poffset "" $test]
                        }
                    } else {
                        set response [synUtils::sendTool3 $target _icl_stopFLIT \
                                $file $line $instance $thread watch $index $condition $object $object_id $mindex $moffset $test]
                    }
                    array set Rtn [synUtils::parseUniqueResponse $response]
                }
            }
        }
    }

    if { $start_col == "" } {
        synEnv::setValue startCol 0
        synEnv::setValue endCol 0
    }
    ;# fill local arrays with 'rtn' values
    set Result(result) $Rtn(result)
    foreach {i j} $Rtn(state)  { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    if { $test == "\"\"" } {
        ;# catch 'error' return and display msg
        set msg ""
        synUtils::checkForError $msg

        ;# store away which 'tool' installed the BP
        if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

        ;# add the index to watch list
        set str [list -line $line -file $file]
        if { $instance != "\"\"" } { lappend str -instance $instance }
        if { $thread != "" } { lappend str -thread [list $thread] }
        if { $object_id != "" } {
            if { $object != "" } {
                lappend str -object [list $object]
            }
            lappend str -object_id $object_id
        } elseif { $object != "" } {
            lappend str -object [list $object]
            set response [synUtils::sendTool3 _icl_stopGetObjId $index]
            array set Rtn [synUtils::parseUniqueResponse $response]
            lappend str -object_id $Rtn(result)
        }
        if { $mindex != "" } { lappend str -mindex [list $mindex] }
        if { $moffset != "" } { lappend str -moffset [list $moffset] }
        if { $poffset != "" } { lappend str -poffset [list $poffset] }
        if { $start_col != "" } { lappend str -start_col [list [synEnv::getValue startCol]] }
        if { $end_col != "" } { lappend str -end_col [list [synEnv::getValue endCol]] }
        _registerWatchIndex $index flit $str "" $condition

        ;# create a checkpoint if needed
        _setupCheckpointIfNeeded $result

        ;# all seems well so increment the index counter
        incr watch(index)
    }

    if { [info exists Var(Associated_by)] } {
        ;# ---------------------------------------------------------------
        ;#  associate controller and controllee BPs
        ;# ---------------------------------------------------------------
        foreach lbp $result {
            _setupAssociatedBy $lbp 0
        }
    }

    return $result
} ;# watch::_addFLIT


;#
;#  Add a 'in/thread' stop point
;#   return the stop point index
;#
proc watch::_setupIT {} {
    variable Var

    ;# verify that not attempting to add time or event also
    if { [_verifyNoTime] || [_verifyNoEvent] || [_verifyNoLine] } {
        ;# incorrect stop flag combination
        return -code error [synUtils::ucliMsgReport  UCLI-012]
    }
    ;# set 'routineName' based on what was passed in
    if { [info exists Var(In)] } { set inName $Var(In) }

    ;# may not specify '-thread <id> -allthreads' together
    if { [info exists Var(Thread)] && [info exists Var(Allthreads)] } {
        return -code error [synUtils::ucliMsgReport  UCLI-004  "-thread" "-allthreads" stop]
    }

    ;# set 'thread' based on what was passed in
    if { [info exists Var(Thread)] } {
        set thread $Var(Thread)
    } else {
        ;# no thread or -allthreads now means: stop on any thread
        set thread ""
    }

    ;# set 'condition' based on what was passed in
    if { [info exists Var(Condition)] } {
        set condition $Var(Condition)
    } else { set condition "" }

    ;# set 'object' or object_id based on what was passed in
    if { [info exists Var(ObjectID)] } {
        set object_id $Var(ObjectID)
        set object ""
    } elseif { [info exists Var(Object)] } {
        set object_id ""
        set object $Var(Object)
    } else {
        set object_id ""
        set object ""
    }

    ;# set 'end' based on what was passed in
    if { [info exists Var(End)] } {
        set end 1
    } else { set end 0 }

    set scope  [synEnv::getValue scope]

    ;# 9000137654: use "." if scope is illegal
    if {$scope==""} { set scope "." }

    return [_addIT $inName $scope $thread $condition $object $object_id $end]
} ;# watch::_setupIT


;#
;#  Add a '-in <routine_name> [-thread <id> | -allthreads]' stop point
;#
proc watch::_addIT { inName scope newThread condition object object_id end } {
    variable watch
    variable Var
    ;# get 'current' point details
    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]

    set index $watch(index)
    set options \
            [list $inName $newThread $scope $frame $thread watch $condition $object $object_id $index $end]
    set Var(_ICLcmd) "_icl_stopIn $options"

    set response [synUtils::sendTool3 _icl_stopIn \
            $inName $newThread $scope $frame $thread watch $condition $object $object_id $index $end]
    array set Rtn [synUtils::parseUniqueResponse $response]

    ;# fill local arrays with 'rtn' values
    set Result(result) $Rtn(result)
    foreach {i j} $Rtn(state)  { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    ;# catch 'error' return and display msg
    set msg ""
    synUtils::checkForError $msg

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    ;# store away which 'tool' installed the BP
    if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

    ;# add the index to watch list
    if { $newThread == "" } {
        set str [list -in $inName -allthreads]
    } else {
        set str [list -in $inName -thread $newThread]
    }
    if { $object_id != "" } {
        if { $object != "" } {
            lappend str -object [list $object]
        }
        lappend str -object_id $object_id
    } elseif { $object != "" } {
        lappend str -object [list $object]
        set response [synUtils::sendTool3 _icl_stopGetObjId $index]
        array set Rtn [synUtils::parseUniqueResponse $response]
        lappend str -object_id $Rtn(result)
    }
    if { $end == 1 } { lappend str "-end" }
    if { [info exists Var(Checkpoint)] } { lappend str -checkpoint }
    if { [info exists Var(CheckpointLabel)] } { 
        lappend str -checkpoint_label
        lappend str "$Var(CheckpointLabel)"
    }
    _registerWatchIndex $index it $str "" $condition

    ;# update the watchpoint with the checkpoint
    if { [info exists Var(Checkpoint)] } {
        _updateWatchCheckpoint $Var(Checkpoint) $index
    }

    ;# all seems well so increment the index counter
    incr watch(index)

    return $result
} ;# watch::_addIT


;#
;#  Add a 'thread' ONLY stop point
;#   return the stop point index
;#
proc watch::_setupThread {} {
    variable Var

    ;# verify that not attempting to add time or event also
    if { [_verifyNoTime] || [_verifyNoEvent] || [_verifyNoLine] } {
        return -code error [synUtils::ucliMsgReport  UCLI-012]
    }

    ;# set 'thread' based on what was passed in
    if { [info exists Var(Thread)] } {
        set thread $Var(Thread)
    }

    ;# set 'condition' based on what was passed in
    if { [info exists Var(Condition)] } {
        set condition $Var(Condition)
    } else {
        set condition ""
    }

    return [_addThread $thread $condition]
} ;# watch::_setupThread


;#
;#  Add a '-thread <id>' stop point
;#
proc watch::_addThread { newThread cond } {
    variable watch
    variable Var
    ;# get 'current' point details
    set scope  [synEnv::getValue scope]
    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]
    if { [info exists Var(ThreadEvent)] } {
        set type $Var(ThreadEvent)
    } else {
        set type "all"
    }

    set index $watch(index)
    set options [list $newThread $type $scope $frame $thread $cond watch $index]
    set Var(_ICLcmd) "_icl_stopThread $options"

    set response [synUtils::sendTool3 _icl_stopThread \
            $newThread $type $scope $frame $thread $cond watch $index]
    array set Rtn [synUtils::parseUniqueResponse $response]

    ;# fill local arrays with 'rtn' values
    set Result(result) $Rtn(result)
    foreach {i j} $Rtn(state)  { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    ;# catch 'error' return and display msg
    set msg ""
    synUtils::checkForError $msg

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    ;# store away which 'tool' installed the BP
    if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

    ;# add the index to watch list
    set str [list -thread $newThread]
    if { $type != "all" } { lappend str -$type }
    if { [info exists Var(Checkpoint)] } { lappend str -checkpoint }
    if { [info exists Var(CheckpointLabel)] } {
        lappend str -checkpoint_label
        lappend str "$Var(CheckpointLabel)"
    }
    _registerWatchIndex $index thread $str "" $cond

    ;# update the watchpoint with the checkpoint
    if { [info exists Var(Checkpoint)] } {
        _updateWatchCheckpoint $Var(Checkpoint) $index
    }

    ;# all seems well so increment the index counter
    incr watch(index)

    return $result
} ;# watch::_addThread

;#
;#  Add a 'time' stop point (either absolute or relative)
;#   return the stop point index
;#
proc watch::_setupTime {} {
    variable Var
    if { [_verifyNoLine] || [_verifyNoEvent] } {
        ;# incorrect stop flag combination
        return -code error [synUtils::ucliMsgReport  UCLI-012]
    }
    if { [info exists Var(Absolute)] && [info exists Var(Relative)] } {
        return -code error [synUtils::ucliMsgReport  UCLI-004  "-relative" "-absolute"  stop ]
    }

    ;# set 'condition' based on what was passed in
    if { [info exists Var(Condition)] } {
        set condition $Var(Condition)
        set scope [synEnv::getValue scope]
    } else {
        set condition ""
        set scope ""
    }

    ;# set 'object' or object_id based on what was passed in
    ;# Absolute time BP
    if { [info exists Var(Absolute)] } {
        set absTime $Var(Absolute)
        set time [_absoluteTime $absTime 0 0]
        set index [_addAbsolute $time $condition $scope]
    }

    ;# Relative time BP
    if { [info exists Var(Relative)] }  {
        set time [_relativeTime $Var(Relative) 0]
        set index [_addAbsolute $time $condition $scope]
    }

    return $index
} ;# watch::_setupTime


# Add a stop point on specified counter.
# Return the stop point index.
proc watch::_setupCounter {} {
    variable watch
    variable Var

    set counter $Var(Counter)
    set value $Var(Value)
    set index $watch(index)

    if {$counter=="previous"} {
        set thread $Var(Thread)
        set baseDepth $Var(BaseDepth)
        set options "{$index} {$counter} {$value} {$thread} {$baseDepth}"
    } elseif {$counter=="thread"} {
        set thread $Var(Thread)
        set options "{$index} {$counter} {$value} {$thread}"
    } else {
        set options "{$index} {$counter} {$value}"
    }

    set command "_icl_stopCounter $options"
    ucliCore::sendTool $command

    if {$counter=="previous"} {
        set str [list -counter $counter -value $value -thread $thread -base_depth $baseDepth]
    } elseif {$counter=="thread"} {
        set str [list -counter $counter -value $value -thread $thread]
    } else {
        set str [list -counter $counter -value $value]
    }
    _registerWatchIndex $index counter $str "" ""
    incr watch(index)

    return $index
}


;#
;#  Setup an 'event' breakpoint
;#   example: watch -[posedge | negedge | change] <nid>
;#            watch -[rising  | falling | event]  <nid>
;#
proc watch::_setupEvent {} {
    variable Var
    variable watchList
    variable watch

    set idList ""
    set mbparent ""

    set currentIndex $watch(index)
    ;# We may be setting multiple events ... so wrap the whole setup
    ;# loop in a catch.  (We need to remove any stop points that are
    ;# successfully created if an error occurs.)
    if { [catch {
            foreach type { Posedge Negedge Change } {
                if { [info exists Var($type)] } {
                    foreach nid $Var($type) {
                        set mbparent [lindex $idList 0]
                        set eventType [string tolower $type]
                        append idList [_addEvent $eventType $nid $mbparent $currentIndex]
                    }
                }
            }
        } errmsg] } {
        ;# had an error ... clean up
        foreach id $idList {
            _deletePoint "watch" $id
        }
        return -code error $errmsg
    }

    if { $mbparent != "" } {
        ;# this event is a parent breakpoint ...
        ;# store the id's of it's children
        array set Entry [getEntry $mbparent]
        set Entry(mbchildren,$mbparent) [lrange $idList 1 end]
        set watchList($mbparent) [array get Entry]

        ;# just return the top-level (parent) id
        set idList $mbparent\n
    }

    if { [info exists Var(Change)] && [info exists Var(C_Expression)]} {
        foreach nid $idList {
            ;# ---------------------------------------------------------------
            ;#  out_of_scope stop point
            ;# ---------------------------------------------------------------
            if { [info exists Var(StateOOS)] } {
                _updateWatchState $Var(StateOOS) $nid
            }

            ;# ---------------------------------------------------------------
            ;#  associate controller and controllee BPs
            ;# ---------------------------------------------------------------
            if { [info exists Var(Associate)] } {
                _setupAssociate $nid 0
            }
        }
    }
    return $idList
} ;# watch::_setupEvent


;#
;#  Setup an 'event' breakpoint
;#   example: watch -[posedge | negedge | change] <nid>
;#            watch -[rising  | falling | event]  <nid>
;#
proc watch::_setupAssociate {vcbp strict} {
    variable Var
    variable watchList
    variable watch

    set lbp $Var(Associate)
    if { [_is_C_VCBP $lbp] && ! [_is_C_VCBP $vcbp] } {
        # 
        # the user exchanged the two numbers; we swap them
        #
        set tmp $vcbp
        set vcbp $lbp
        set lbp $tmp
    }
    if { [string length $Var(Associate) ] } {
        # 
        # create association
        #
        if {[catch {
                setEntryAttribute $vcbp associate_lbp $lbp
            } result] 
        } {
            return -code error [synUtils::ucliMsgReport UCLI-009 $vcbp]
        }
        if { [info exists watchList($lbp)] } {
            set associate_vcbps {}
            if {[catch {
                    if { [haveEntryAttribute $lbp associate_vcbps] } {
                        set associate_vcbps [getEntryAttribute $lbp associate_vcbps]
                    }
                    lappend associate_vcbps $vcbp
                } result] 
            } {
                catch { unsetEntryAttribute $vcbp associate_lbp }
                return -code error [synUtils::ucliMsgReport UCLI-010 $lbp]
            }
            if {[catch {
                    setEntryAttribute $lbp associate_vcbps $associate_vcbps
                } result] 
            } {
                catch { unsetEntryAttribute $vcbp associate_lbp }
                return -code error [synUtils::ucliMsgReport UCLI-010 $lbp]
            }
            stop -command " catch {set bps \[watch::_getControlledEnabledVCBPs $lbp\]; stop -disable \$bps; stop -enable \$bps} " $lbp
            stop -quiet $lbp
            stop -continue $lbp
        } else {
            if { $strict } {
                return -code error [synUtils::ucliMsgReport UCLI-009 $vcbp]
            }
        }
    } else {
        # 
        # delete association
        #
        set associate_lbp 0
        if {[haveEntryAttribute $vcbp associate_lbp] } {
            set associate_lbp [getEntryAttribute $vcbp associate_lbp]
            unsetEntryAttribute $vcbp associate_lbp
            if {[catch {
                    _unregisterControlledVCBP $associate_lbp $vcbp
                } result] 
            } {
                if { $strict } {
                    return -code error [synUtils::ucliMsgReport UCLI-010 $associate_lbp]
                }
            }
        }
    }
    return "0"
} ;# watch::_setupAssociate


;#
;#  Setup an 'event' breakpoint
;#   example: watch -[posedge | negedge | change] <nid>
;#            watch -[rising  | falling | event]  <nid>
;#
proc watch::_setupAssociatedBy {lbp strict} {
    variable Var
    variable watchList
    variable watch

    set vcbps $Var(Associated_by)
    if { [llength $vcbps] == 1 && [llength $lbp] == 1} {
        set vcbp [lindex $vcbps 0]
        if { [_is_C_VCBP $lbp] && ! [_is_C_VCBP $vcbp] } {
            # 
            # the user exchanged the two numbers; we swap them
            #
            set tmp $vcbp
            set vcbp $lbp
            set vcbps $lbp
            set lbp $tmp
        }
    }
    if { [llength $vcbps] } {
        # 
        # create associations
        #
        if {[catch {
                setEntryAttribute $lbp associate_vcbps $vcbps
            } result] 
        } {
            return -code error [synUtils::ucliMsgReport UCLI-009 $lbp]
        }
        foreach vcbp $vcbps {
            if { [info exists watchList($vcbp)] } {
                if {[catch {
                        if { [haveEntryAttribute $vcbp associate_lbp] } {
                            set associate_lbp [getEntryAttribute $vcbp associate_lbp]
                            if { $associate_lbp != $lbp } {
                                _unregisterControlledVCBP $associate_lbp $vcbp
                            }
                        }
                    } result] 
                } {
                    if { $strict } {
                        catch { unsetEntryAttribute $lbp associate_vcbps }
                        return -code error [synUtils::ucliMsgReport UCLI-010 $vcbp]
                    }
                }
                if {[catch {
                        setEntryAttribute $vcbp associate_lbp $lbp
                    } result] 
                } {
                    if { $strict } {
                        catch { unsetEntryAttribute $lbp associate_vcbps }
                        return -code error [synUtils::ucliMsgReport UCLI-010 $vcbp]
                    }
                }
            } else {
                if { $strict } {
                    return -code error [synUtils::ucliMsgReport UCLI-009 $vcbp]
                }
            }
        }
        stop -command " set bps \[watch::_getControlledEnabledVCBPs $lbp\]; stop -disable \$bps; stop -enable \$bps " $lbp
        stop -quiet $lbp
        stop -continue $lbp
    } else {
        # 
        # delete associations
        #
        set associate_vcbps 0
        if {[haveEntryAttribute $lbp associate_vcbps] } {
            set associate_vcbps [getEntryAttribute $lbp associate_vcbps]
            unsetEntryAttribute $lbp associate_vcbps
            foreach vcbp $vcbps {
                if {[catch {
                        if { [haveEntryAttribute $vcbp associate_lbp] &&
                            [string equal [getEntryAttribute $vcbp associate_lbp] $lbp]
                        } {
                            unsetEntryAttribute $vcbp associate_lbp
                        }
                    } result] 
                } {
                    if { $strict } {
                        return -code error [synUtils::ucliMsgReport UCLI-010 $vcbp]
                    }
                }
            }
        }
    }
} ;# watch::_setupAssociatedBy


;#
;#  Setup a '-solver' stop point for randomize call
;#
proc watch::_setupSolver {} {
    variable Var

    set serialNo 0
    set once ""
    set scond ""
    set sclass ""
    set incons ""
    set timeout ""
    set robjects ""

    if { [info exists Var(SolverCond)] } {
        set scond $Var(SolverCond)
    }
    if { [info exists Var(Class)] } {
        set sclass $Var(Class)
    }
    if { [info exists Var(RandomObjects)] } {
        set robjects $Var(RandomObjects)
        ;# Have '-random_objects' but '-class' is missing
        if { ![info exists Var(Class)] } {
            set msg "'-class' is required for -random_objects"
            return -code error $msg
        }
    }
    if { [info exists Var(SerialNo)] } {
        set serialNo $Var(SerialNo)
        ;# Have '-serial <num>' but '-solver' is missing
        if { ![info exists Var(Solver)] } {
            set msg "'-solver' is required for -serial <num>"
            return -code error $msg
        }
        ;# <num> is not a integer
        if { ![string is integer -strict $serialNo] } {
            return -code error [synUtils::ucliMsgReport  UCLI-001 "-serial" $serialNo "a positive integer" stop]
        }

        ;# -serial <num> and -once together
        if { [info exists Var(Frequency)] } {
            return -code error [synUtils::ucliMsgReport  UCLI-004  "-serial" "-once/-repeat"  stop ]
        }

    }

    if { [info exists Var(Frequency)] && [string equal "once" $Var(Frequency)] } {
        set once "once"
    }

    if { [info exists Var(Inconsistency)] && [string equal "inconsistency" $Var(Inconsistency)] } {
        set incons "inconsistency"
    }

    if { [info exists Var(Timeout)] && [string equal "timeout" $Var(Timeout)] } {
        set timeout "timeout"
    }

    return [_addSolver $once $serialNo $sclass $robjects $scond $incons $timeout]
} ;# watch::_setupSolver

;#
;#  Add a '-solver' stop point for randomize call
;#
proc watch::_addSolver { once serialNo sclass robjects scond incons timeout} {
    variable watch
    variable Var
    set scope [synEnv::getValue scope]
    set index $watch(index)

    ;# set 'condition' based on what was passed in
    if { [info exists Var(Condition)] } {
        set condition $Var(Condition)
    } else { set condition "" }

    if { [info exists Var(ObjectID)] } {
        set object_id $Var(ObjectID)
        if { $sclass != "" } {
            return -code error [synUtils::ucliMsgReport UCLI-004 "-object_id" "-class" stop]
        }
    } else { set object_id "null" }

    ;# for the ICL request and store it away
    set options "{$scope} {$condition} {$once} {$serialNo} {$sclass} {$robjects} {$object_id} {$scond} {$incons} {$timeout} {watch} {$index}"
    set Var(_ICLcmd) "_icl_stopSolver $options"
    set response [ucliCore::sendTool $Var(_ICLcmd)]
    array set Rtn [synUtils::parseUniqueResponse $response]

    ;# fill local arrays with 'rtn' values
    set Result(result) $Rtn(result)
    foreach {i j} $Rtn(state)  { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    ;# catch 'error' return and display msg
    set msg ""
    synUtils::checkForError $msg

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    ;# store away which 'tool' installed the BP
    if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

    ;# add the index to watch list
    if { $serialNo == "0" } {
        set str [list -solver]
    } else {
        set str [list -solver -serial $serialNo]
    }

    if { $once != "" } { lappend str -once }
    if { $sclass != "" } { lappend str -class $sclass }
    if { $robjects != "" } { lappend str -random_objects }
    if { $object_id != "null" } { lappend str -object_id $object_id }
    if { $scond != "" } { lappend str -solver_cond $scond }
    if { $incons != "" } { lappend str -inconsistency }
    if { $timeout != "" } { lappend str -timeout }
    if { [info exists Var(Checkpoint)] } { lappend str -checkpoint }
    if { [info exists Var(CheckpointLabel)] } {
        lappend str -checkpoint_label
        lappend str "$Var(CheckpointLabel)"
    }

    _registerWatchIndex $index solver $str "" $condition

    ;# update the watchpoint with the checkpoint
    if { [info exists Var(Checkpoint)] } {
        _updateWatchCheckpoint $Var(Checkpoint) $index
    }

    ;# all seems well so increment the index counter
    incr watch(index)

    return $result

} ;# watch::_addSolver


;#
;#  Setup a stop point for covergroup
;#
proc watch::_setupCovergroup {} {
    variable Var

    set covgDefn ""
    set covgInst ""
    set once ""
    ;# verify that not attempting to add time or event also
    if { [_verifyNoTime] || [_verifyNoEvent] || [_verifyNoLine]
        || [_verifyNoIT] || [_verifyNoAssert]
        || [_verifyNoObject] || [_verifyNoSolver] } {
        return -code error [synUtils::ucliMsgReport  UCLI-012]
    }

    if { [info exists Var(CovgDefn)] && [info exists Var(CovgInst)] } {
        return -code error [synUtils::ucliMsgReport  UCLI-167]
    }

    if { [info exists Var(CovgDefn)] } {
        set covgDefn $Var(CovgDefn)
    }

    if { [info exists Var(CovgInst)] } {
        set covgInst $Var(CovgInst)
    }

    set dumpDB 0
    if { [info exists Var(DumpDB)] } {
        set dumpDB $Var(DumpDB)
    }

    return [_addCovergroup $covgDefn $covgInst $dumpDB]
} ;# watch::_setupCovergroup

proc watch::_addCovergroup {covgDefn covgInst dumpDB} {
    variable watch
    variable Var
    set index $watch(index)
    set options [list $covgDefn $covgInst $dumpDB watch $index]
    set Var(_ICLcmd) "_icl_stopCovergroup $options"

    set response [synUtils::sendTool3 _icl_stopCovergroup \
            $covgDefn $covgInst $dumpDB watch $index]
    array set Rtn [synUtils::parseUniqueResponse $response]

    ;# fill local arrays with 'rtn' values
    set Result(result) $Rtn(result)
    foreach {i j} $Rtn(state)  { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    ;# catch 'error' return and display msg
    set msg ""
    synUtils::checkForError $msg

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    ;# store away which 'tool' installed the BP
    if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

    ;# add the index to watch list
    if { $covgDefn != "" } {
        set str [list -cov_defn $covgDefn]
    }
    if { $covgInst != "" } { lappend str -cov_inst $covgInst }
    if { $dumpDB != 0 } { lappend str -dumpDB }
    if { [info exists Var(Checkpoint)] } { lappend str -checkpoint }
    if { [info exists Var(CheckpointLabel)] } {
        lappend str -checkpoint_label
        lappend str "$Var(CheckpointLabel)"
    }
    _registerWatchIndex $index covergroup $str "" ""

    ;# update the watchpoint with the checkpoint
    if { [info exists Var(Checkpoint)] } {
        _updateWatchCheckpoint $Var(Checkpoint) $index
    }

    ;# all seems well so increment the index counter
    incr watch(index)

    return $result
}


# Make sure the given breakpoint is hit before other breakpoints
# set on the same task/function.
proc watch::makeHitFirst {bp} {
    if {$bp <= 0} {
        return
    }

    synUtils::sendTool _icl_stopConfigure $bp "hit_first" 

    set children [getChildren $bp]
    foreach child $children {
        synUtils::sendTool _icl_stopConfigure $child "hit_first" 
    }
}


# Create 'stop -uvm (error | fatal)' breakpoint.
proc watch::_setupUvm {kind} {
    variable watchList
    variable watch
    variable Var
    variable uvmBreakpointError 
    variable uvmBreakpointFatal 

    if {$kind!="error" && $kind!="fatal"} {
        return -code error [synUtils::ucliMsgReport  UCLI-001 "-uvm" $kind \
                "one of: 'error' or 'fatal'" stop]
    }

    set scope "uvm_pkg"
    set thread ""
    set condition ""
    set object ""
    set object_id ""

    # Always stop at the start of the error reporting function.
    # The end of the function might not be reached even
    # for UVM error. E.g. when error count limit is reached.
    set end 0

    set inName "uvm_report_object::uvm_report_$kind"
    set mainIndex $watch(index)
    if {[catch {_addIT $inName $scope $thread $condition $object $object_id $end} result]} {
        if {[string first "UCLI-STOP-UNABLE-FIND-SCOPE" $result]} {
            # This means the current design doesn't have UVM code.
            return -code error [synUtils::ucliMsgReport UCLI-STOP-NOUVM $kind]
        }
        else {
            return -code error $result
        }
    }

    set inName "uvm_sequence_item::uvm_report_$kind"
    set index $watch(index)
    set result2 [_addIT $inName $scope $thread $condition $object $object_id $end]

    set userCommand [list -uvm $Var(Uvm)]
    if { [info exists Var(Checkpoint)] } { lappend userCommand -checkpoint }
    if { [info exists Var(CheckpointLabel)] } { 
        lappend userCommand -checkpoint_label
        lappend userCommand "$Var(CheckpointLabel)"
    }

    array set mainEntry [getEntry $mainIndex]
    set mainEntry(mbchildren,$mainIndex) $index
    set mainEntry(list,$mainIndex) $userCommand
    set watchList($mainIndex) [array get mainEntry]

    array set childEntry [getEntry $index]
    set childEntry(mbparent,$index) $mainIndex
    set watchList($index) [array get childEntry]

    # Make sure internal breakpoints fire 
    # before the user ones.
    makeHitFirst $uvmBreakpointError
    makeHitFirst $uvmBreakpointFatal

    return $result
}


# If argument is an access to an interface member through virtual interface,
# convert the path to the hierarchical path using real interface instance.
proc watch::convertPath {nid} {
    set physpath ""
    if { [catch {synUtils::sendTool _icl_stopGetStr get-physical-path $nid} physpath ] } {
        ; # ignore the error
    } else {
        if { $physpath != "(null)" } {
            if { [catch {show $physpath}] } {
                ; # doesn't exist
            } else {
                set nid $physpath
            }
        }
    }

    # remove the array slices: since we cannot set Value-change breakpoint on these
    # like for {top.d1.intf.mda[5:4]}
    set nid [_remove_array_slices $nid]
    return $nid
}


;#
;#  Add an 'event' stop point
;#     _icl_stopEvent <event_type> <nid> <scope> <type> <index> <frame> <thread> <one_event> $condition $frame_id $has_command $conversion_info
;#
proc watch::_addEvent { eventType nid_d mbparent currentIndex } {
    variable watch
    variable watchList
    variable Var
    set index $watch(index)
    set scope [synEnv::getValue scope]
    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]
    set target "-active_first"

    set nid [convertPath $nid_d]

    ;#set fullname before protectID, since show cmd will also protect ext id.
    if { ([info exists Var(VarHasFullname)] || ([regexp {^.+@[0-9]+.*} $nid])) && ! [info exists Var(C_Expression)] } {
        set fullName $nid
    } else {
        if {[catch {set fullName [lindex [synopsys::show -fullname $nid] end]} err1] || [info exists Var(C_Expression)] } {
            # Does fullname refer to a local C expression in CBug?
            if {![_is_valid_c_expression $nid]} {
                # fullname is neither HDL scope nor local C expr
                if { ! [info exists Var(C_Expression)] } {
                    error $err1
                } else {
                    set Var(StateOOS) "out_of_scope"
                    synUtils::clearRtnArrays
                    append scope "@@cbug"
                    set target "-cbug"
                    set fullName $nid
                }
            } else {
                # <nid> refers most likely to a C variable/expression (CBug)
                append scope "@@cbug"
                set target "-cbug"
                set fullName $nid
                set Var(C_Expression) "c_expression"
            }
        }
    }

    ;# set 'one_event' based on existence of what was passed in and if multiple events
    if { ($currentIndex != "") && [info exists Var(OneEvent)] } {
        set one_event $currentIndex
    } else {
        set one_event ""
    }

    ;# set 'condition' based on what was passed in
    if { [info exists Var(Condition)] } {
        set condition $Var(Condition)
    } else {
        set condition ""
    }

    if { [info exists Var(FrameID)] } {
        set frame_id $Var(FrameID)
    } else {
        set frame_id ""
    }

    if { [info exists Var(Command)] } {
        set has_command 1
    } else {
        set has_command 0
    }

    if {[info exists Var(ConversionInfo)]} {
        set conversionInfo $Var(ConversionInfo)
    } else {
        set conversionInfo ""
    }

    set options [list $eventType $nid $scope watch $index $frame $thread $one_event $condition $frame_id $has_command $conversionInfo]

    set Var(_ICLcmd) "_icl_stopEvent $options"
    set scope_ $scope
    if { [info exists Var(Location)] } {
        append scope_ "@@location"
    }
    if { ! [info exists Var(StateOOS)] } {
        set response [synUtils::sendTool3 $target _icl_stopEvent \
                $eventType $nid $scope_ watch $index $frame $thread $one_event $condition $frame_id $has_command $conversionInfo]
        array set Rtn [synUtils::parseUniqueResponse $response]

        ;# fill local arrays with 'rtn' values
        set Result(result) $Rtn(result)
        foreach {i j} $Rtn(state)  { set State($i) $j }
        foreach {i j} $State(code) { set Code($i) $j }

        if { 0 } {
            puts "State is '[array get State]'"
            puts "Code  is '[array get Code]'"
            ;# State is 'status {} info {} message {} code {label {} tool VCS type {} msg {}}'
            ;# Code  is 'label {} type {} tool VCS msg {}
        }
    } else {
        set Result(result) $watch(index)
    }

    ;# catch 'error' return and display msg
    set msg ""
    synUtils::checkForError $msg

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    ;# store away which 'tool' installed the BP
    if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

    ;# add the index to watch list
    set str [list -$eventType $fullName]
    if { $frame_id != "" } { lappend str -frame_id $frame_id }
    if { $one_event != "" } { lappend str -one_event }
    if { [info exists Var(Checkpoint)] } { lappend str -checkpoint }
    if { [info exists Var(CheckpointLabel)] } {
        lappend str -checkpoint_label
        lappend str "$Var(CheckpointLabel)"
    }
    _registerWatchIndex $index event $str $mbparent $condition

    ;# update the watchpoint with the checkpoint
    if { [info exists Var(Checkpoint)] } {
        _updateWatchCheckpoint $Var(Checkpoint) $index
    }

    set parentId $index
    ;# all seems well so increment the index counter
    incr watch(index)

    return $result
} ;# watch::_addEvent

;#  Setup an 'object' stop point
;#  where 'object' is a one of 'mailbox' or 'semaphore'
proc watch::_setupObject {} {
    variable Var
    variable _Map

    ;# check for 'extra' options that are illegal
    synUtils::lookForExtras stop object Var _Map
    if { [info exists Var(Mailbox)] && [info exists Var(Semaphore)] } {
        return -code error [synUtils::ucliMsgReport  UCLI-004  "-mailbox" "-semaphore"  stop ]
    }

    set objType "" ; set id ""
    set newThread ""
    set help "Info"

    if { [info exists Var(Mailbox)] } {
        set objType "mbox"
        set id $Var(Mailbox)
        set help "Mailbox"
    }
    if { [info exists Var(Semaphore)] } {
        set objType "sema"
        set id $Var(Semaphore)
        set help "Semaphore"
    }

    ;# catch '-thread <tid>' and 'allthreads'
    set foomsg [_verifyThreadAllthreads]
    if { [string length $foomsg] } {
        return -code error $foomsg
    }
    ;# obtain 'thread' (optionally specified)
    if { [info exists Var(Thread)] } { set newThread $Var(Thread)
    } else { set newThread "" }

    ;# set 'condition' based on what was passed in
    if { [info exists Var(Condition)] } {
        set condition $Var(Condition)
    } else {
        set condition ""
    }

    return [_addObject $objType $id $newThread $condition]
} ;# watch::_setupObject


;#
;#  Add a '-mailbox <id> | -semaphore <id> [-thread <id>] -cond <expr>' stop point
;#
proc watch::_addObject { type id newThread cond } {
    variable watch
    variable Var

    ;# get 'current' point details
    set scope  [synEnv::getValue scope]
    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]

    set index $watch(index)
    set options [list $type $id $newThread $scope $frame $thread $cond watch $index]
    set Var(_ICLcmd) "_icl_stopObject $options"

    set response [synUtils::sendTool3 _icl_stopObject \
            $type $id $newThread $scope $frame $thread $cond watch $index]
    array set Rtn [synUtils::parseUniqueResponse $response]

    ;# fill local arrays with 'rtn' values
    set Result(result) $Rtn(result)
    foreach {i j} $Rtn(state)  { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    ;# catch 'error' return and display msg
    set msg ""
    synUtils::checkForError $msg

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    ;# store away which 'tool' installed the BP
    if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

    ;# "mbox" is for ICL, for user level use "mailbox". Same for "sema".
    if { $type == "mbox" } { set type "mailbox" }
    if { $type == "sema" } { set type "semaphore" }

    ;# add the index to watch list
    set str [list -$type $id]
    if { $newThread != "" } { lappend str -thread [list $newThread] }
    if { [info exists Var(Checkpoint)] } { lappend str -checkpoint }
    if { [info exists Var(CheckpointLabel)] } {
        lappend str -checkpoint_label
        lappend str "$Var(CheckpointLabel)"
    }
    _registerWatchIndex $index object $str "" ""

    ;# update the watchpoint with the checkpoint
    if { [info exists Var(Checkpoint)] } {
        _updateWatchCheckpoint $Var(Checkpoint) $index
    }

    ;# all seems well so increment the index counter
    incr watch(index)

    return $result
} ;# watch::_addObject


;#
;#  Add an 'assert' stop point
;#     _icl_stopAssert <assertType> <id> <scope> <type=stop> <index>
;#
;#   stop -assert [<id>] [-start | failure | success]
proc watch::_addAssert { assertType assertId } {
    variable watch
    variable Var
    set index $watch(index)
    set scope [synEnv::getValue scope]
    set options [list $assertType $assertId $scope watch $index]
    set Var(_ICLcmd) "_icl_stopAssert $options"

    set response [synUtils::sendTool3 _icl_stopAssert \
            $assertType $assertId $scope watch $index]
    array set Rtn [synUtils::parseUniqueResponse $response]

    ;# fill local arrays with 'rtn' values
    set Result(result) $Rtn(result)
    foreach {i j} $Rtn(state)  { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    ;# catch 'error' return and display msg
    set msg ""
    synUtils::checkForError $msg

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    ;# store away which 'tool' installed the BP
    if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

    ;# add the index to watch list
    set str [list -assert $assertId]
    if { $assertType != "" } { lappend str -$assertType }
    if { [info exists Var(Checkpoint)] } { lappend str -checkpoint }
    if { [info exists Var(CheckpointLabel)] } {
        lappend str -checkpoint_label
        lappend str "$Var(CheckpointLabel)"
    }

    _registerWatchIndex $index assert $str "" ""

    ;# update the watchpoint with the checkpoint
    if { [info exists Var(Checkpoint)] } {
        _updateWatchCheckpoint $Var(Checkpoint) $index
    }

    ;# all seems well so increment the index counter
    incr watch(index)

    return $result
} ;# watch::_addAssert

;#
;#  Verify that a line watch wasn't specified
;#
proc watch::_verifyNoLine {} {
    variable Var
    if { [info exists Var(File)] ||
        [info exists Var(Line)] ||
    [info exists Var(Instance)] } { return 1 }
    return 0
} ;# watch::_verifyNoLine

;#
;#  Verify that an event watch wasn't specified
;#
proc watch::_verifyNoEvent {} {
    variable Var

    if { [info exists Var(Posedge)] ||
        [info exists Var(Negedge)] ||
    [info exists Var(Change)] } { return 1 }
    return 0
} ;# watch::_verifyNoEvent

;#
;#  Verify that an absolute or relative watch wasn't specified
;#
proc watch::_verifyNoTime {} {
    variable Var

    if { [info exists Var(Absolute)] } { return 1 }
    if { [info exists Var(Relative)] } { return 1 }
    return 0
} ;# watch::_verifyNoTime


# Verify that counter breakpoint was specified.
proc watch::_verifyCounter {} {
    variable Var

    if { [info exists Var(Counter)] } { return 1 }
    return 0
}

;#
;# verify if a zebu sw notifier 'stop -cel'
;#
proc watch::_verifyNoCel {} {
    variable Var
    if { [info exists Var(Cel)] } {
        return 1
    }
    return 0
}

;#
;#  Verify if a 'stop -in <task_fn> [-thread <tid>]'
;#
proc watch::_verifyNoIT {} {
    variable Var

    if { [info exists Var(In)] } { return 1 }
    return 0
} ;# watch::_verifyNoIT

;#
;#  Verify if a 'stop -thread <tid> [-enter|-end]'
;#
proc watch::_verifyNoThread {} {
    variable Var

    if { [info exists Var(Thread)] } { return 1 }
    return 0
} ;# watch::_verifyNoThread

;#
;#  Verify if a 'stop -condition <expr>' given
;#
proc watch::_verifyNoCond {} {
    variable Var

    if { [info exists Var(Condition)] } { return 1 }
    return 0
} ;# watch::_verifyNoCond

;#
;#  Verify if a 'stop -expression <expr>' given
;#
proc watch::_verifyNoExpr {} {
    variable Var

    if { [info exists Var(Expression)] } { return 1 }
    return 0
} ;# watch::_verifyNoExpr

;#
;#  Verify if a 'stop -mailbox <id> | -semaphore <id>'
;#
proc watch::_verifyNoObject {} {
    variable Var

    if { [info exists Var(Mailbox)] ||
    [info exists Var(Semaphore)] } { return 1 }
    return 0
} ;# watch::_verifyNoObject

proc watch::_verifyNoAssert {} {
    variable Var
    if { [info exists Var(IsAssert)] } { return 1 }
    return 0;
} ;# watch::_verifyNoAssert

proc watch::_verifyNoSolver {} {
    variable Var
    if { [info exists Var(Solver)] } { return 1 }
    return 0;
} ;# watch::_verifyNoSolver

proc watch::_verifyNoCovergroup {} {
    variable Var
    if { [info exists Var(CovgDefn)] ||
    [info exists Var(CovgInst)] } { return 1 }
    return 0;
} ;# watch::_verifyNoCovergroup

;#  Check if a major BP type was specified
;#   one of FLIT/Event/time/In/Expression/mailbox/semaphore
proc watch::_verifyBPSpecified { } {
    variable Var
    if { [_verifyNoLine] || [_verifyNoEvent] ||
        [_verifyNoTime] || [_verifyNoIT] ||
        [_verifyCounter] || 
        [_verifyNoThread] ||
        [_verifyNoObject] || [_verifyNoAssert] ||
        [_verifyNoExpr] || [_verifyNoSolver]
        || [_verifyNoCovergroup] 
        || [info exists Var(Uvm)] || [_verifyNoCel] } { 
        return 1 
    }

    return 0
} ;# watch::_verifyBPSpecified

;# Check if -enter/-end is valid in this command with/without -thread
;# return value is used to report error msg
proc watch::_checkThreadEventOption {} {
    variable Var

    if { ![info exists Var(Thread)] } {
        if { ![string compare $Var(ThreadEvent) "enter"] } {
            # -enter without -thread
            return "-thread"
        } elseif { ![_verifyNoAssert] && ![_verifyNoIT] } {
            # -end without -assert|-in|-thread
            return "-assert|-in|-thread"
        }
    } else {
        if { ![string compare $Var(ThreadEvent) "enter"] } {
            # -thread <tid> -enter only works for thread BP
            if { [_verifyNoLine] || [_verifyNoEvent] ||
                [_verifyNoTime] || [_verifyNoIT] ||
                [_verifyNoObject] || [_verifyNoAssert] ||
            [_verifyNoExpr] || [_verifyNoSolver] } { return "-enter" }
        } else {
            # -thread <tid> -end only works for thread/in BP
            if { [_verifyNoLine] || [_verifyNoEvent] ||
                [_verifyNoTime] ||
                [_verifyNoObject] || [_verifyNoAssert] ||
            [_verifyNoExpr] || [_verifyNoSolver] } { return "-end" }
        }
    }
    return ""
}

;# check if an index list was given
proc watch::_verifyBPActionSpecified {} {
    variable Var
    if { [info exists Var(Index)] } { return 1 }
    return 0
} ;# watch::_verifyBPActionSpecified


;#
;#  Display all the information regarding an entry
;#
proc watch::_entryText { index entry addstate children restart bpfile } {
    upvar $entry Entry
    variable Var

    if { [info exists Entry(relative,$index)] } {
        set listing "-relative $Entry(relative,$index) "
    } elseif { [info exists Entry(absolute,$index)] } {
        set listing "-absolute $Entry(absolute,$index) "
    } else {
        set listing "$Entry(list,$index) "
    }

    set uvm 0
    if {[string first "-uvm" $listing] >= 0} {
        set uvm 1
    }

    if {!$uvm && !$children && [info exists Entry(mbchildren,$index)]} {
        foreach child $Entry(mbchildren,$index) {
            array set e [getEntry $child]
            if { ![info exists e(hidden,$child)] } {
                append listing "$e(list,$child) "
            }
        }
    }

    if { [info exists Entry(location,$index)] } {
        append listing "-location "
    }

    if { $addstate && [info exists Entry(c_expression,$index)] } {
        if { ! $restart } {
            append listing "(is C VCBP) "
        } else {
            append listing "-c_expression "
        }
    }

    ;# display STATE enable|disable|out_of_scope|disable+out_of_scope
    if { $addstate && [info exists Entry(state,$index)] } {
        append listing "-$Entry(state,$index) "
    } else {
        if { ! $bpfile && ! $restart && [info exists Entry(_tool,$index)] } {
            if { $Entry(_tool,$index) == "CBug" && ![ucliCore::cbugActive] } {
                append listing "(cbug detached) "
            }
        }
    }

    if { $addstate && [info exists Entry(stateOOS,$index)] } {
        if { ! $restart } {
            append listing "(out of scope) "
        } else {
            append listing "-out_of_scope "
        }
    }

    if { $addstate && [haveEntryAttribute $index associate_lbp] } {
        getEntryAttribute $index associate_lbp
        if { ! $restart } {
            append listing "(controlled by BP [getEntryAttribute $index associate_lbp]) "
        } else {
            append listing "-associate [getEntryAttribute $index associate_lbp] "
        }
    }

    if { $addstate && [haveEntryAttribute $index associate_vcbps] } {
        getEntryAttribute $index associate_vcbps
        if { ! $restart } {
            append listing "(controlling VCBPs {[getEntryAttribute $index associate_vcbps]} ) "
        } else {
            append listing "-associated_by {[getEntryAttribute $index associate_vcbps]} "
        }
    }

    if { [array get Entry kind,$index] != {} } {
        append listing "-$Entry(kind,$index) "
    }

    if { [info exists Entry(frequency,$index)] } {
        append listing "-$Entry(frequency,$index) "
        if [info exists Entry(_repeat,$index)] {
            append listing "$Entry(_repeat,$index) "
        }
    }

    if { [info exists Entry(skip,$index)] } {
        append listing "-skip $Entry(skip,$index) "
    }

    if { [info exists Entry(command,$index)] } {
        append listing "-command [list $Entry(command,$index)] "
    }

    if { [info exists Entry(condition,$index)] } {
        append listing "-condition [list $Entry(condition,$index)] "
    }

    if { [info exists Entry(name,$index)] } {
        append listing "-name [list $Entry(name,$index)] "
    }

    if { [info exists Entry(quiet,$index)] } {
        append listing "-quiet "
    }

    if { [info exists Entry(hidden,$index)] } {
        append listing "-hidden "
    }

    if { $restart && [info exists Entry(scope,$index)] } {
        append listing "-scope [list $Entry(scope,$index)] "
    }

    if { [info exists Entry(relative,$index)] || [info exists Entry(absolute,$index)]} {
        if { [info exists Entry(checkpoint,$index)] } {
            append listing "-checkpoint "
        }
    }

    if { $children } {
        ;# display a parent's children
        if { [info exists Entry(mbchildren,$index)] } {
            append listing "-children " [list $Entry(mbchildren,$index)] " "
        }
        ;# display a child's parent
        if { [info exists Entry(mbparent,$index)] } {
            append listing "-parent " $Entry(mbparent,$index) " "
        }
    }

    if {$bpfile} {
        set conversionInfo [synUtils::sendTool -active \
                "_icl_stopQuery $index conversion_info"]
        if {[string length $conversionInfo] > 0} {
            append listing "-conversion_info [list $conversionInfo]"
        }
    }

    set listing [string trimright $listing]
    return $listing
} ;# watch::_entryText

;#
;#  Display all the information (including index number) regarding an entry
;#
proc watch::_display { index entry children restart bpfile } {
    upvar $entry Entry
    return [concat $index:  [_entryText $index Entry 1 $children $restart $bpfile]]
} ;# watch::_display

;#
;#  Add an absolute time stop point
;#
proc watch::_addAbsolute { absTime cond scope } {
    variable watch
    variable Var
    set index $watch(index)

    set time $absTime

    ;# for the ICL request and store it away
    set options "{$time} {$cond} {$scope} {watch} {$index}"
    set Var(_ICLcmd) "_icl_stopAbsolute $options"

    set response [ucliCore::sendTool $Var(_ICLcmd)]
    array set Rtn [synUtils::parseUniqueResponse $response]

    ;# fill local arrays with 'rtn' values
    set Result(result) $Rtn(result)
    foreach {i j} $Rtn(state)  { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    ;#puts "State is '[array get State]'"
    ;#puts "Code is '[array get Code]'"
    ;#puts "Result is '[array get Result]'"

    ;# catch 'error' return and display msg
    set msg ""
    synUtils::checkForError $msg

    ;# get the watch index
    set result {}
    if { [info exists Result(result)] } { set result $Result(result)\n }

    ;# store away which 'tool' installed the BP
    if { [info exists Code(tool)] } { set Var(_tool) $Code(tool) }

    ;# add the index to watch list
    set str [list -absolute $time]
    if { $cond != "" } { lappend str -condition $cond }
    ;# Note: There is no scope option.  Scope is the current scope at the time
    ;# the BP is created.  We need to save this scope for the "repeat" option.
    if { $scope != "" } { lappend str -scope $scope }
    if { [info exists Var(Checkpoint)] } { lappend str -checkpoint }
    if { [info exists Var(CheckpointLabel)] } {
        lappend str -checkpoint_label
        lappend str "$Var(CheckpointLabel)"
    }

    _registerWatchIndex $index time $str "" ""

    ;# update the watchpoint with the checkpoint
    if { [info exists Var(Checkpoint)] } {
        _updateWatchCheckpoint $Var(Checkpoint) $index
    }

    ;# all seems well so increment the index counter
    incr watch(index)

    return $result
} ;# watch::_addAbsolute


;#
;#  Store the stop point details in an array
;#
proc watch::_registerWatchIndex { index type listing mbparent condition} {
    variable watchList
    variable watch
    variable Var
    variable resultTagsForVerdiBP

    set Entry(type,$index) $type      ;# type of watch time/source/event
    set Entry(list,$index) $listing   ;# cmd entered by user
    set Entry(count,$index) 0         ;# number times bp triggers

    if { $condition != "" } {
        set Entry(condition,$index) $condition
    }

    ;# point to parent (if this is a child)
    if { $mbparent != "" } {
        set Entry(mbparent,$index) $mbparent
    }

    ;# see if stop point was given a name
    if { [info exists Var(Name)] } {
        set existingIndex [_getIndexFromName $Var(Name)]
        if { $existingIndex == 0 } {
            set Entry(name,$index) $Var(Name)
        }
    }

    ;# see if stop point should issue a message when it fires
    if { [info exists Var(Quiet)] && $Var(Quiet) } {
        set Entry(quiet,$index) 1
    }

    ;# see if stop point should be hidden
    if { [info exists Var(Hidden)] && $Var(Hidden) } {
        set Entry(hidden,$index) 1
    }

    ;# 'kind' == 'halt/continue'
    if { [info exists Var(Kind)] } {
        if { $Var(Kind) == "continue" } {
            set Entry(kind,$index) $Var(Kind)
        }
    }

    ;# 'frequency' == 'once/repeat'
    if { [info exists Var(Frequency)] } {
        set Entry(frequency,$index) $Var(Frequency)
        if { ($type == "time") && [info exists Var(Relative)] } {
            set Entry(_interval,$index) $Var(Relative)
        }
        if { ($type == "simxl_cel") && [info exists Var(Repeat)] } {
            set Entry(_repeat,$index) $Var(Repeat)
        }
    }

    ;# if relative, add an entry for stop point display
    if { ($type == "time") && [info exists Var(Relative)] } {
        set Entry(relative,$index) $Var(Relative)
    }

    if { ($type == "time") && [info exists Var(Absolute)] } {
        set Entry(absolute,$index) $Var(Absolute)
    }

    ;# 'command' was specified -- store away the commands to execute later
    if { [info exists Var(Command)] } {
        set Entry(command,$index) $Var(Command)
    }

    ;# add the current scope to this stop point
    set Entry(scope,$index) [synEnv::getValue scope]

    ;# if skip was given, store skip count
    if { [info exists Var(Skip)] } {
        if { $Var(Skip) > 0 } {
            set Entry(skip,$index) $Var(Skip)
        }
    }

    ;# location applies to C-VCBP only and results in GDB 'watch -location <expr>'
    if { [info exists Var(Location)] } {
        set Entry(location,$index) location
    }

    ;# store away ICL and tool info
    if { [info exists Var(_ICLcmd)] } {
        set Entry(_ICL,$index) $Var(_ICLcmd)
    }
    if { [info exists Var(_tool)] } {
        set Entry(_tool,$index) $Var(_tool)
    }

    ;# if we're reading a -i/-do script, record the file/line where this
    ;# stop point is declared.  if there's an error in the -command script
    ;# (which won't be discovered until later during the run), we can
    ;# point back to the declaration point, instead of just the current
    ;# line, which will likely be a run command.

    if { [ucliCore::getScriptInfo fname lineno] } {
        set Entry(_script,$index) [list $fname $lineno]
    }

    set Entry(uvm_mode,$index) "default"

    if { [info exists Var(CheckpointLabel)] } {
        set Entry(checkpointLabel,$index) $Var(CheckpointLabel)
        if {$Var(CheckpointLabel)=="UVM error" || $Var(CheckpointLabel)=="UVM fatal"} {
            set Entry(uvm_mode,$index) $Var(CheckpointLabel)
        }
    }

    if { [info exists Var(C_Expression)] } {
        set Entry(c_expression,$index) $Var(C_Expression)
    }

    if [llength $resultTagsForVerdiBP]==2 {
        set Entry(_verdi,$index) 1
    }

    set watchList($index) [array get Entry]

    ;# 'state' == 'enable/disable/out_of_scope/disable+out_of_scope'
    if { [info exists Var(State)] } {
        _updateWatchState $Var(State) $index
    }
    if { [info exists Var(StateOOS)] } {
        _updateWatchState $Var(StateOOS) $index
    }

} ;# watch::_registerWatchIndex


;#
;#  Attach a condition to the index
;#
proc watch::_registerWatchCondition { newStopPoint idList } {
    variable watchList
    variable watch
    variable Var
    variable wTrace

    if { ![info exists watch(index)] } { set watch(index) 1 }

    ;# was a condition specified?
    if { ![info exists Var(Condition)] } { return {} }

    if {$wTrace} {puts "Var(Condition) is '$Var(Condition)'"}

    ;#  is 'condition' a tcl or tool condition?
    ;#  Assume only 'tool' conditions for now

    ;# request tool to handle condition
    set type "watch"
    set condition $Var(Condition)

    ;# replace each newline char with a space
    regsub -all {\n} $condition { } condition

    set scope  [synEnv::getValue scope]
    set frame  [synEnv::getValue frame]

    ;# set 'thread' based on what was passed in
    if { [info exists Var(Thread)] } {
        set thread $Var(Thread)
    } else { set thread "" }

    ;# set 'one_event' based on existence of what was passed in
    if { [info exists Var(OneEvent)] } {
        set one_event 1
    } else {
        set one_event 0
    }

    if { $newStopPoint } {
        set change 1
        if { [info exists Var(True)] } {
            set change 0
        }
    } else {
        set change 0
    }

    if { [info exists Var(FrameID)] } {
        set frame_id $Var(FrameID)
    } else {
        set frame_id ""
    }

    ;# check to see if this is a stand-alone BP
    if {$idList == -1} {
        set id $watch(index)

        set options [list $condition $change $scope $frame $thread $one_event $frame_id $type $id]
        set Var(_ICLcmd) "_icl_stopCondition $options"
        set cmd "synUtils::sendTool2 _icl_stopCondition $options"

        if { [catch { synUtils::_evalHiddenCmd $cmd } response] }  {
            set msg "$response\nFailed to add conditional stop point '$id'"
            return -code error $msg
        }

        ;# add the index to watch list
        set str [list -condition $condition]
        if { $frame_id != "" } { lappend str -frame_id $frame_id }
        if { $one_event != 0 } { lappend str -one_event }
        _registerWatchIndex $id cond $str "" ""
        incr watch(index)

        return $id
    }

    if { [catch {
            foreach id $idList {

                ;# evalHiddenCmd will fail if bp is disable, so
                ;# enable if necessary and then re-disable later
                if { [isStateDisable $id] } {
                    set need_to_disable $id
                    set need_to_state [_getState $id]
                    _updateWatchState enable $id
                }

                set options [list $condition $change $scope $frame $thread $one_event $frame_id $type $id]
                set cmd "synUtils::sendTool2 _icl_stopCondition $options"

                if { [catch { synUtils::_evalHiddenCmd $cmd } response] }  {
                    if { $newStopPoint } { return -code error $response }
                    set msg "$response\nFailed to add condition to stop point '$id'"
                    return -code error $msg
                }
                set Var(_ICLcmdcond) "_icl_stopCondition $options"

                array unset Entry
                array set Entry [getEntry $id]

                if { $condition != "" } {
                    set Entry(condition,$id) $condition

                } elseif { [info exists Entry(condition,$id)] } {
                    array unset Entry condition,$id
                }

                set Entry(_ICLcond,$id) $Var(_ICLcmdcond)

                ;# remove the 'condition' from the line description: 
                ;# will be later on added again
                set str $Entry(list,$id)
                if { [regexp { \-condition \{.*\}} $str theCondition] } {
                    regsub {\-condition \{.*\}} $str {} str
                    set Entry(list,$id) $str
                }

                ;# update 'watchList' with 'condition' info
                set watchList($id) [array get Entry]

                ;# if watchpoint has children, update those also
                if { [info exists Entry(mbchildren,$id)] } {
                    _registerWatchCondition $newStopPoint $Entry(mbchildren,$id)
                }

                if { [info exists need_to_disable] } {
                    _updateWatchState $need_to_state $id
                    unset need_to_disable
                    unset need_to_state
                }

            }
        } errmsg] } {
        ;# had an error ... clean up
        ;#  if these are new stop points then delete them.
        ;#  if they're existing stop points being modified don't delete them.
        if { $newStopPoint } {
            foreach id $idList {
                catch { _deletePoint "watch" $id }
                catch { _removeWatchIndex $id }
            }

        } elseif { [info exists need_to_disable] } {
            _updateWatchState $need_to_state $need_to_disable
            unset need_to_disable
            unset need_to_state
        }
        return -code error $errmsg
    }

    return $idList
} ;# watch::_registerWatchCondition

;#
;# Search for -name <name>, return index if found, 0 otherwise
;#
proc watch::_getIndexFromName { name } {
    variable watchList

    foreach watchpoint [array names watchList] {
        foreach {n v} $watchList($watchpoint) {
            ;# puts "$watchpoint: '$n' = '$v'"
            if { [string equal "name,$watchpoint" $n] } {
                if { [string equal $name $v] } {
                    return $watchpoint
                }
            }
        }
    }
    return 0
} ;# watch::_getIndexFromName

;#
;# Return the -name name or "#<stop-id>"
;#
proc watch::_getNameOrId { index } {
    set name [getEntryAttribute $index name]
    if { $name == "" } {
        set name "#$index"
    }
    return $name
} ;# watch::_getNameOrId

;#
;#  Remove the stop point details from an array
;#
proc watch::_removeWatchIndex { index } {
    variable watchList
    unset watchList($index)

    variable converted_
    if {[info exists converted_($index)]} {
        unset converted_($index)
    }
}


# Return 1 if the breakpoint with such index exists.
proc watch::breakpointExists {index} {
    variable watchList
    return [info exists watchList($index)]
}


;#  Verify that a stop point matching this index exists
proc watch::_verifyValidIndex { index } {
    variable watchList

    if { [info exists watchList($index)] } { return $index }

    set idx [_getIndexFromName $index]
    if { $idx } { return $idx }

    set msg "Unknown index or name specified: '$index'"
    return -code error $msg
} ;# watch::_verifyValidIndex

;#
;#  Frequency can be "once" or "repeat"
;#
proc watch::_updateWatchFrequency { freq idList } {
    variable Var
    variable watchList

    set result ""

    ;# interate over id list
    foreach id $idList {
        array unset Entry
        array set Entry [getEntry $id]
        set Entry(frequency,$id) $freq
        if { $freq == "once" } {
            ;# reset count, so it will delete after one more hit.
            set Entry(count,$id) 0
            if [info exists Entry(_repeat,$id)] {
                array unset Entry "_repeat,$id"
            }
        } elseif [info exists Var(Repeat)] {
            set Entry(count,$id) 0
            set Entry(_repeat,$id) $Var(Repeat)
        } else {
            if [info exists Entry(_repeat,$id)] {
                array unset Entry "_repeat,$id"
            }
        }
        set watchList($id) [array get Entry]
        lappend result $id
        ;# if watchpoint has children, update those also
        if { [info exists Entry(mbchildren,$id)] } {
            _updateWatchFrequency $freq $Entry(mbchildren,$id)
        }
    }

    return $result
} ;# watch::_updateWatchFrequency

;#
;#  Kind can be "halt" or "continue"
;#
proc watch::_updateWatchKind { kind idList } {
    variable Var
    variable watchList

    set result ""

    ;# interate over id list
    foreach id $idList {
        array unset Entry
        array set Entry [getEntry $id]
        if { $kind == "continue" } {
            set Entry(kind,$id) $kind
        } elseif { [info exists Entry(kind,$id)] } {
            array unset Entry kind,$id
        }
        set watchList($id) [array get Entry]
        lappend result $id
        ;# if watchpoint has children, update those also
        if { [info exists Entry(mbchildren,$id)] } {
            _updateWatchKind $kind $Entry(mbchildren,$id)
        }
    }

    return $result
} ;# watch::_updateWatchKind

;#
;#  Update Command script
;#
proc watch::_updateWatchCommand { command idList } {
    variable Var
    variable watchList

    set result ""

    ;# interate over id list
    foreach id $idList {
        array unset Entry
        array set Entry [getEntry $id]
        if { $command != "" } {
            set Entry(command,$id) $command
        } elseif { [info exists Entry(command,$id)] } {
            array unset Entry command,$id
        }
        if [string equal $Entry(type,$id) "simxl_dyntrig"] {
            # SimXL dynamic trigger "-command": internal 'enable' the BP with 'action'
            if [isStateDisable $id] {
                array unset Entry state,$id
                simXLUpdateStopMask $id 1
            }
            ucliCore::sendTool _icl_simxlzebu_swchangestatus enable $Entry(name,$id) $command
        }
        set watchList($id) [array get Entry]
        lappend result $id
        ;# if watchpoint has children, update those also
        if { [info exists Entry(mbchildren,$id)] } {
            _updateWatchCommand $command $Entry(mbchildren,$id)
        }
    }

    return $result
} ;# watch::_updateWatchCommand

;#
;#  Update checkpoint attribute
;#
proc watch::_updateWatchCheckpoint { checkpoint idList } {
    variable Var
    variable watchList

    set result ""

    ;# interate over id list
    foreach id $idList {
        array unset Entry
        array set Entry [getEntry $id]
        if { $checkpoint != "" } {
            set Entry(checkpoint,$id) $checkpoint
            if { [string first -checkpoint $Entry(list,$id)] < 0 } {
                set Entry(list,$id) "$Entry(list,$id) -checkpoint"
            }
        } elseif { [info exists Entry(checkpoint,$id)] } {
            array unset Entry checkpoint,$id
        }
        set watchList($id) [array get Entry]
        lappend result $id
        ;# if watchpoint has children, update those also
        if { [info exists Entry(mbchildren,$id)] } {
            _updateWatchCheckpoint $checkpoint $Entry(mbchildren,$id)
        }
    }

    return $result
} ;# watch::_updateWatchCommand


# Update the given watch attribute.
proc watch::updateWatchAttribute { attribute value idList } {
    variable Var
    variable watchList

    set result ""
    foreach id $idList {
        array unset Entry
        array set Entry [getEntry $id]
        if { $value } {
            set Entry($attribute,$id) $value
        } elseif { [info exists Entry($attribute,$id)] } {
            array unset Entry $attribute,$id
        }
        set watchList($id) [array get Entry]
        lappend result $id
        # If breakpoint has children, update those as well.
        if { [info exists Entry(mbchildren,$id)] } {
            updateWatchAttribute $attribute $value $Entry(mbchildren,$id)
        }
    }

    return $result
}


;#
;#  Update Skip attribute
;#
proc watch::_updateWatchSkip { skip idList } {
    variable Var
    variable watchList

    set result ""

    ;# interate over id list
    foreach id $idList {
        array unset Entry
        array set Entry [getEntry $id]
        if { $skip > 0 } {
            set Entry(skip,$id) $skip
        } elseif { [info exists Entry(skip,$id)] } {
            array unset Entry skip,$id
        }
        set watchList($id) [array get Entry]
        lappend result $id
        ;# if watchpoint has children, update those also
        if { [info exists Entry(mbchildren,$id)] } {
            _updateWatchSkip $skip $Entry(mbchildren,$id)
        }
    }

    return $result
} ;# watch::_updateWatchSkip

;#
;#  Update Name attribute
;#
proc watch::_updateWatchName { name id } {
    variable Var
    variable watchList

    array set Entry [getEntry $id]
    if { $name != "" } {
        set Entry(name,$id) $name
    } elseif { [info exists Entry(name,$id)] } {
        array unset Entry name,$id
    }
    set watchList($id) [array get Entry]
    ;# if watchpoint has children, update those also
    if { [info exists Entry(mbchildren,$id)] } {
        _updateWatchName $name $Entry(mbchildren,$id)
    }

    return $id
} ;# watch::_updateWatchName

;#
;#  Update State attribute (enable/disable/out_of_scope/disable+out_of_scope)
;#
proc watch::_updateWatchState { state idList } {
    variable Var
    variable watchList
    variable wTrace

    set result ""

    ;# interate over id list
    foreach id $idList {

        array unset Entry
        array set Entry [getEntry $id]

        ;# if watchpoint has children, update those also (quietly)
        if { [info exists Entry(mbchildren,$id)] } {
            catch { _updateWatchState $state $Entry(mbchildren,$id) }
        }

        set tool ""
        if { [info exists Entry(_tool,$id)] } { set tool $Entry(_tool,$id) }

        ;#
        ;# Request 'disable' of BP; remove BP in tool
        ;#
        if { $state == "disable" } {

            ;# check that state is not already 'disable'
            if { [info exists Entry(state,$id)] } {
                if { [string equal "disable" $Entry(state,$id)] } {
                    append result "stop point '$id' already set to '$state'\n"
                    continue
                }
                ;# clear out the current setting
                array unset Entry state,$id
            }

            if { ![info exists Entry(stateOOS,$id)] } {
                ;# check if the tool supports enable/disable of BP
                ;#  (should be done querying ICL supported)
                if { [catch { _disablePoint "watch" $id $tool } response] } {
                    if {$wTrace} { puts "Unable to 'disable'; try to 'remove'" }
                    ;# ELSE remove the BP in the tool (disable)
                    _removePoint "watch" $id $tool
                }
            }

            # puts "level 0 = [info level 0]"
            # puts "level [expr [info level] - 1] = [info level [expr [info level] - 1]]"
            # puts [synUtils::display_call_stack]
            if { [lindex [info level [expr [info level] - 1]] 0] != [lindex [info level 0] 0] } {
                set Entry(state,$id) $state
                set watchList($id) [array get Entry]
                set lbp [_getControllingBP $id]
                if { [string length $lbp] } {
                    if {$wTrace} { puts "Found a controlling BP #$lbp, see if we have to disable it." }
                    # now take care of the associated line BP for this VCBP
                    if { ! [isStateDisable $lbp] && ! [llength [_getControlledEnabledVCBPs $lbp]] } {
                        if {$wTrace} { puts "Yep, BP #$lbp is enabled but has no enabled VCBPs left." }
                        _updateWatchState disable $lbp
                    }
                }
                set vcbps [getEntryAttribute $id associate_vcbps]
                foreach vcbp $vcbps {
                    if { ! [isStateDisable $vcbp] } {
                        _updateWatchState disable $vcbp
                    }
                }
            }
        }

        ;#
        ;# Request 'enable' of BP; re-install BP in tool
        ;#
        if { $state == "enable" } {

            ;# check if attempt to 'enable' already enabled BP
            if { ![info exists Entry(state,$id)] && ![info exists Entry(stateOOS,$id)] } {
                append result "stop point '$id' already set to '$state'\n"
                continue
            } else {
                set was_out_of_scope [info exists Entry(stateOOS,$id)]
                ;# clear out the current setting
                array unset Entry state,$id
                array unset Entry stateOOS,$id
            }

            ;# check if 'repeat' BP and adjust time (if needed)
            if { [string equal "repeat" [_getFrequency $id]] &&
                [string equal "time" $Entry(type,$id)] } {

                set bpTime [lindex $Entry(list,$id) 1]
                set curTime [synEnv::getValue time]

                ;# the 'disabled' BP time has passed; update
                if { $bpTime < [synEnv::getValue time] } {

                    ;# tool supports 'enable' but time is wrong
                    ;# need to do more work e.g.
                    ;# enable the BP then delete it and apply with correct time
                    ;# code needed

                    ;# re-apply BP with update time
                    _frequencyActionRepeat $id
                    array unset Entry
                    array set Entry [getEntry $id]  ;# Entry changed
                    ;# clear out the current setting
                    array unset Entry state,$id  ;# redundant?
                    array unset Entry stateOOS,$id  ;# redundant?
                    set watchList($id) [array get Entry]

                    append result $id\n
                    continue
                }
            }

            ;# check if the tool supports enable/disable of BP
            ;#  (for repeating relative time BP this could be a bug)
            if { [catch { _enablePoint "watch" $id $tool } response] } {
                if {$wTrace} { puts "Unable to 'enable'; try to 're-install'" }

                set expr_in_scope 1
                if { [info exists Entry(c_expression,$id)] && [info exists Entry(list,$id)] } {
                    set mode $Entry(list,$id)
                    if [string equal [lindex $mode 0] "-change"] {
                        set nid [lindex $mode 1]
                        if {$wTrace} { puts "Found -change stop point; verify that the expression {$nid} is in scope." }
                        if {[_is_valid_c_expression $nid]} {
                            set tool "CBug"
                        } else {
                            # fullname is neither HDL scope nor local C expr
                            append result "stop point '$id' out of scope,\n"
                            set Entry(stateOOS,$id) "out_of_scope"
                            set expr_in_scope 0
                        }
                    }
                }

                if { $expr_in_scope } {
                    ;# ELSE re-install the BP in the tool
                    set ICL ""
                    if { [info exists Entry(_ICL,$id)] } {set ICL $Entry(_ICL,$id)}
                    if { ![_reinstallPoint "watch" $id $tool $ICL] } {
                        if { [info exists Entry(c_expression,$id)] && $was_out_of_scope } {
                            set Entry(stateOOS,$id) "out_of_scope"
                        }
                    }

                    ;# check if a '-condition' associated with BP
                    if { [info exists Entry(_ICLcond,$id)] } {
                        _reinstallCondition "watch" $id $tool $Entry(_ICLcond,$id)
                    }
                }
            }

            # puts "level 0 = [info level 0]"
            # puts "level [expr [info level] - 1] = [info level [expr [info level] - 1]]"
            # puts [synUtils::display_call_stack]
            if { [lindex [info level [expr [info level] - 1]] 0] != [lindex [info level 0] 0] } {
                set lbp [_getControllingBP $id]
                if { [string length $lbp] } {
                    if {$wTrace} { puts "Found a controlling BP #$lbp, enabling it" }
                    # now take care of the associated line BP for this VCBP
                    if { [isStateDisable $lbp] } {
                        _updateWatchState enable $lbp
                    }
                }
                set vcbps [getEntryAttribute $id associate_vcbps]
                foreach vcbp $vcbps {
                    if { [isStateDisable $vcbp] } {
                        _updateWatchState enable $vcbp
                    }
                }
            }
        }

        ;#
        ;# Request 'enable' of BP; re-install BP in tool
        ;#
        if { $state == "out_of_scope" } {
            ;# check that stateOOS is not already 'out_of_scope'
            if { [info exists Entry(stateOOS,$id)] } {
                if { [string equal "out_of_scope" $Entry(stateOOS,$id)] } {
                    append result "stop point '$id' already set to '$state'\n"
                    continue
                }
                ;# clear out the current setting
                array unset Entry stateOOS,$id
            }

            ;# remove the stop point from the tool, but not from the BP listing
            if { [catch { _removePoint "watch" $id $tool } response] } {
                if {$wTrace} { puts "Unable to 'remove'" }
            }

        }

        ;#
        ;# Just notify out_of_scope, don't issue ICL commands
        ;#
        if { [info exists Entry(c_expression,$id)] && $state == "notify:out_of_scope" } {
            set Entry(stateOOS,$id) "out_of_scope"
        }

        append result $id\n

        ;# update the 'Entry' and store updated entry back in 'watchList'
        ;# only store a state of 'disable'
        if { $state == "disable" } { set Entry(state,$id) $state }
        if { [info exists Entry(c_expression,$id)] && $state == "out_of_scope" } {
            set Entry(stateOOS,$id) $state
        }

        set watchList($id) [array get Entry]
    }

    return [string trim $result]
} ;# watch::_updateWatchState

;# Obtain the 'state' value
;# one of [enable | disable | out_of_scope] if the Entry exists,
;# or return "" if Entry is not found.
;# NOTE:  state 'out_of_scope' does not discriminate enable/disable
proc watch::_getState {id} {
    variable watchList
    if { [info exists watchList($id)] } {
        array set Entry [getEntry $id]
        if { [info exists Entry(state,$id)] } {
            return $Entry(state,$id)
        } elseif { [info exists Entry(stateOOS,$id)] } {
            return $Entry(stateOOS,$id)
        } else {
            return "enable"
        }
    }
    return ""
} ;# watch::_getState


proc watch::_getStateOOS {index} {
    set stateOOS [getEntryAttribute $index stateOOS]
    return $stateOOS
} ;# watch::_getStateOOS


;# Determine if a watch state is 'disable'
proc watch::isStateDisable { index } {
    if { [string equal "disable" [_getState $index]] } {return 1}
    return 0
} ;# watch::isStateDisable

;# Determine if a watch point is a value change BP
proc watch::_is_C_VCBP { index } {
    variable watchList
    if { [info exists watchList($index)] } {
        array set Entry [getEntry $index]
        if { [info exists Entry(c_expression,$index)] && [info exists Entry(list,$index)] } {
            return [string equal [lindex $Entry(list,$index) 0] "-change"]
        }
    }
    return 0
} ;# watch::_is_C_VCBP

;# Determine if a watch state is 'disable'
proc watch::isOutOfScope { index } {
    return [string equal "out_of_scope" [_getStateOOS $index]]
} ;# watch::isOutOfScope

;# get the controlling LBP for a given VCBP
proc watch::_getControllingBP { index } {
    return [getEntryAttribute $index associate_lbp]
} ;# watch::_getControllingBP

;# add a vcbp to the list of controlled VCBPs of a given line BP
# proc watch::_registerControlledVCBP { index vcbp } {
#     return [addEntryAttribute $index associate_vcbps]
# } ;# watch::_registerControlledVCBP

;# remove a vcbp from the list of controlled VCBPs of a given line BP
proc watch::_unregisterControlledVCBP { index vcbp } {
    set associate_vcbps [getEntryAttribute $index associate_vcbps]
    set ix [lsearch $associate_vcbps $vcbp]
    if { $ix >= 0 } {
        set associate_vcbps [lreplace $associate_vcbps $ix $ix]
        if { [llength $associate_vcbps] } {
            setEntryAttribute $index associate_vcbps $associate_vcbps
        } else {
            unsetEntryAttribute $index associate_vcbps
        }
    }
    return $associate_vcbps
} ;# watch::_unregisterControlledVCBP

;# get the list of controlled VCBPs of a given line BP
proc watch::_getControlledVCBPs { index } {
    return [getEntryAttribute $index associate_vcbps]
} ;# watch::_getControlledVCBPs

;# get the list of controlled and enabled VCBPs of a given line BP
proc watch::_getControlledEnabledVCBPs { index } {
    set vcbps [getEntryAttribute $index associate_vcbps]
    set result {}
    foreach vcbp $vcbps {
        if { ! [isStateDisable $vcbp] } {
            lappend result $vcbp
        }
    }
    return $result
} ;# watch::_getControlledEnabledVCBPs

;# See if we should skip this stop point
;#
;# Note: it would be more efficient to send the skip count
;# to the tool and have it skip there, but then we wouldn't
;# know how many skips are left when the user displays the
;# stop points.  One fix might be to send a "nostop" response
;# from the tool to ucli to update the skip count.  Not sure
;# how much faster this would be than the current implementation.
;#
proc watch::_checkSkipNum { id } {
    variable watchList

    set skip 0
    if { [info exists watchList($id)] } {
        array set Entry [getEntry $id]
        if { [info exists Entry(skip,$id)] } {
            set skip 1
            incr Entry(skip,$id) -1  ;# decrement
            if { $Entry(skip,$id) <= 0 } {
                array unset Entry skip,$id
            }
            set watchList($id) [array get Entry]
        }
    }
    return $skip
} ;# watch::_checkSkipNum


;#
;# Obtain the 'frequency' value
;#  one of [once | repeat]
;#
proc watch::_getFrequency { index } {
    set frequency [getEntryAttribute $index frequency]
    return $frequency
} ;# watch::_getFrequency

;#
;# Obtain the 'kind' of watch
;#  one of [ halt | continue ]
;#
proc watch::_getKind { index } {
    set kind [getEntryAttribute $index kind]
    return $kind
} ;# watch::_getKind

proc watch::_getTool { index } {
    set tool [getEntryAttribute $index _tool]
    return $tool
} ;# watch::_getTool

;#
;#  Do necessary work for 'repeat'
;#  (only '-rel <time>' is relevant)
;#
proc watch::_updateTimeIfRepeat { index } {
    if { [string equal "repeat" [_getFrequency $index]] } {
        _frequencyActionRepeat $index
    }
    return
} ;# watch::_updateTimeIfRepeat

;#  check if relative time repeat
;#  need to add next time increment
proc watch::_frequencyActionRepeat { id } {
    variable wTrace

    set type watch
    set tool ""
    array set Entry [getEntry $id]

    ;# return if NOT relative Time BP
    if { ![string equal "time" $Entry(type,$id)] } { return }

    if { [info exists Entry(_tool,$id)] } { set tool $Entry(_tool,$id) }

    ;# remove the BP that just fired (may not be necessary)
    _removePoint $type $id $tool

    if { [info exists Entry(_interval,$id)] } {
        set time [_relativeTime $Entry(_interval,$id) 0]
        set iclPreCmd "synUtils::sendTool "
        if { $tool != "" } { append iclPreCmd ":" "$tool:" }

        set cond  [getEntryAttribute $id condition]
        set scope [getEntryAttribute $id scope]
        set options "{$time} {$cond} {$scope} {watch} {$id}"
        set iclCmd "_icl_stopAbsolute $options"
        append iclPreCmd $iclCmd

        if { [catch { synUtils::_evalHiddenCmd $iclPreCmd } response] } {
            if { $wTrace } {
                puts "tool ERROR: failed to add new repeat BP '$id'"
                puts "_frequencyActionRepeat: tool response was '$response'"
            }
        } else {
            variable watchList
            ;# update text show when BP displayed
            set Entry(list,$id) "\-absolute $time"
            set Entry(_ICL,$id) $iclCmd
            set watchList($id) [array get Entry]
        }
    }
    return
} ;# watch::_frequencyActionRepeat


;# is the 'kind' type 'continue' (verses 'halt')
proc watch::isKindContinue { index } {
    if { [string equal "continue" [_getKind $index]] } { return 1 }
    return 0
} ;# watch::isKindContinue

;# is the 'kind' type 'CBug'
proc watch::isKindCBug { index } {
    if { [string equal "CBug" [_getTool $index]] } { return 1 }
    return 0
}

proc watch::hasCBreakpoints { } {
    variable watchList

    foreach item [array name watchList] {
        array unset wp
        array set wp $watchList($item)
        if { [info exists wp(_tool,$item)] && [string equal $wp(_tool,$item) "CBug"] && ! [info exists wp(state,$item)] } {
            return 1
        }
    }
    return 0
}


# Return 1 if there are any breakpoint
# with '-command' switch.
proc watch::hasBreakpointsWithCommand {} {
    variable watchList

    foreach item [array name watchList] {
        array unset wp
        array set wp $watchList($item)
        if {[info exists wp(command,$item)]} {
            return 1
        }
    }
    return 0
}


;#  Obtain the 'commands' to execute
proc watch::_getCommand { index } {
    variable watchList

    set cmd ""          ;# init string to empty
    set cmd [getEntryAttribute $index command]
    return $cmd
} ;# watch::_getCommand

;# Dummy Run Proc that replaces original run command temporarily for xlrm compatibility
proc watch::_dummyRun { args } {
    puts "Command used to advance simulation ignored"
}

;# was a '-command <cmds>' specified along with BP?
;#  if yes, then execute those commands
proc watch::_runCommandScript { index } {
    variable resultTagsForVerdiBP
    variable verdi_command_stack_index

    ;# a 'command' setting exists
    set cmd [_getCommand $index]

    ;# a 'command' was not registered
    if { $cmd == "" } { return 0 }

    if { ($::config::env(ignore_run_in_proc) == "on")
        && ([watch::isKindContinue $index] == 1) } {
        alias run watch::_dummyRun
    }

    set rcode 0
    ;# execute commands
    synEnv::setValue stopID $index
    set saveStartCol [synEnv::getValue startCol]
    set saveEndCol [synEnv::getValue endCol]
    if [isVerdiBP $index] { ;# Verding handle '-command <cmd>'
        incr verdi_command_stack_index
        puts "[lindex $resultTagsForVerdiBP 0]$index,$verdi_command_stack_index[lindex $resultTagsForVerdiBP 1]"
        synopsys::do -pause
        if [info exist watch::verdiBPCommandRcode($verdi_command_stack_index)] {
            set rcode $watch::verdiBPCommandRcode($verdi_command_stack_index)
            unset watch::verdiBPCommandRcode($verdi_command_stack_index)
        }
        incr verdi_command_stack_index -1
    } elseif { [catch { namespace eval :: $cmd } result] } {
        set name [_getNameOrId $index]
        set msg "Error while running stop point $name command script: $result"

        ;# see if this stop point came from a script file
        set location [getEntryAttribute $index _script]
        if { [llength $location] == 2 } {
            set file [lindex $location 0]
            set line [lindex $location 1]
            append msg "\nStop point $name is defined in file $file, line $line"
        }
        ;# fix star 9000213383. Assure that wave window has latest vpd data when error.
        if { [ucliGUI::guiActive] } {
            dump -flush
        }

        if { ($::config::env(ignore_run_in_proc) == "on")
            && ([watch::isKindContinue $index] == 1) } {
            alias run synopsys::run
        }
        synEnv::unsetValue stopID
        synEnv::setValue startCol $saveStartCol
        synEnv::setValue endCol $saveEndCol
        return -code error $msg
    }
    synEnv::setValue startCol $saveStartCol
    synEnv::setValue endCol $saveEndCol

    synEnv::unsetValue stopID
    if { ($::config::env(ignore_run_in_proc) == "on")
        && ([watch::isKindContinue $index] == 1) } {
        alias run synopsys::run
    }

    if $rcode { return -code $rcode }
    if { [info exists synopsys::env(hasZebu)]
        && ![string equal -length 5 [getEntryAttribute $index type] "simxl"]
        && ([watch::isKindContinue $index] == 1) } {
        # BP with '-continue -command <cmd>'
        dump::SimXLPendingEnable
    }
    return 1
} ;# watch::_runCommandScript


;#
;#  Obtain ALL the information for an 'Entry'
;#  as a list
;#
proc watch::getEntry { id } {
    variable watchList

    if { ![info exists watchList($id)] } { return {} }
    set entryItems $watchList($id)
    foreach {name value} $entryItems {
        set Entry($name) $value
    }
    return [array get Entry]
} ;# watch::getEntry


;#
;#  Return the BP list text
;#    (e.g. '-absolute 10')
proc watch::getEntryList { id } {
    variable watchList

    ;# this routine is exiting here due to 'id' being
    ;# surrounded by culry braces this is a bug smv 3742
    ;#  id == '{<number>}' id should be '<number>'
    if { ![info exists watchList($id)] } { return }

    set entryItems $watchList($id)
    foreach {name value} $entryItems {
        set Entry($name) $value
    }
    return $Entry(list,$id)
} ;# watch::getEntryList


;#
;#  Obtain value for specified watch attribute
;#
proc watch::haveEntryAttribute { id attribute } {
    variable watchList
    if { [info exists watchList($id)] } {
        array set Entry [getEntry $id]
        if { [info exists Entry($attribute,$id)] } {
            return 1
        }
    }
    return 0
} ;# watch::haveEntryAttribute

;#
;#  Obtain value for specified watch attribute
;#
proc watch::getEntryAttribute { id attribute } {
    variable watchList
    if { [info exists watchList($id)] } {
        array set Entry [getEntry $id]
        if { [info exists Entry($attribute,$id)] } {
            return $Entry($attribute,$id)
        }
    }
    return ""
} ;# watch::getEntryAttribute

;#
;#  Set value for specified watch attribute
;#
proc watch::setEntryAttribute { id attribute value } {
    variable watchList
    array set Entry [getEntry $id]
    set Entry($attribute,$id) $value
    set watchList($id) [array get Entry]
} ;# watch::setEntryAttribute

;#
;#  Unset value for specified watch attribute
;#
proc watch::unsetEntryAttribute { id attribute } {
    variable watchList
    array set Entry [getEntry $id]
    unset Entry($attribute,$id)
    set watchList($id) [array get Entry]
} ;# watch::unsetEntryAttribute

;# ----------------------------------------------------------------------
;#   watch -absolute
;#          usage:  'watch -absolute <time>
;#                   where <time> ::= <number>[ '.' <number>][<unit>]
;#          support: s, ms, us, ns, ps, fs
;#
;# ----------------------------------------------------------------------
proc watch::_absoluteTime {absoluteTime fromRun reverseRun} {
    variable wTrace

    if {$wTrace} { puts "watch::_AbsoluteTime absoluteTime=$absoluteTime" }
    if { ![string length $absoluteTime] } {
        ;# Problem -- no absolute time was specified
        return -code error [synUtils::ucliMsgReport UCLI-001 "-absolute" "" "absolute simulation time" stop]
    }
    set simAbsoluteTime [_analyzeTime $absoluteTime "-absolute"]

    if { $simAbsoluteTime == {} } { return {} }

    if {$reverseRun} {
        if { [mpexpr $simAbsoluteTime > $synopsys::env(time)] } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "-absolute" $simAbsoluteTime {"time less than current simulation time"} stop]
        }
    } else {
        # Allow to set a breakpoint in past, this is useful in 
        # reverse debug, checkpoint/rewind and restart flows.
        # (see Star 9001096247).
        if {$fromRun} {
            if { [mpexpr $simAbsoluteTime <= $synopsys::env(time)] } {
                return -code error [synUtils::ucliMsgReport UCLI-001 "-absolute" $simAbsoluteTime {"time greater than current simulation time"} stop]
            }
        }
    }

    if { $wTrace } { puts "w::_absoluteTime - rtr with '$simAbsoluteTime'" }
    return $simAbsoluteTime
} ;# watch::_absoluteTime


# Convert the given relative to the absolute time.
proc watch::_relativeTime { relativeTime reverse } {

    set simRelativeTime [_analyzeTime $relativeTime  ]

    if { $simRelativeTime == {} } { return {} }

    if {$reverse} {
        if { [mpexpr $simRelativeTime > $synopsys::env(time)] } {
            synUtils::ucliMsgReportWarn UCLI-REV-RT $simRelativeTime $synopsys::env(time)
            set simAbsoluteTime 0
        } else {
            set simAbsoluteTime [mpexpr $synopsys::env(time) - $simRelativeTime]
        }
    } else {
        set simAbsoluteTime [mpexpr $synopsys::env(time) + $simRelativeTime]

        if { [mpexpr $simAbsoluteTime <= $synopsys::env(time)] } {
            ;#relative time incorrect
            return -code error [synUtils::ucliMsgReport UCLI-070 $simRelativeTime]
        }
    }
    return $simAbsoluteTime
} ;# watch::_relativeTime


;# ----------------------------------------------------------------------

proc watch::_unitExp { unit } {
    switch [string tolower $unit] {
        1   { return 0 }
        10  { return 1 }
        100 { return 2 }
        s   { return 0 }
        ms  { return -3 }
        us  { return -6 }
        ns  { return -9 }
        ps  { return -12 }
        fs  { return -15 }
    }
} ;# watch::_unitExp


proc watch::_userToSimExp { userUnit } {
    variable wTrace

    set globalMultiple [lindex $synopsys::env(timePrecision) 0]
    set globalUnit [lindex $synopsys::env(timePrecision) 1]


    set expDiff [expr [config::_unitExp $userUnit] - [config::_unitExp $globalUnit]]

    return [expr $expDiff - [config::_unitExp $globalMultiple]]
} ;# watch::_userToSimExp


proc watch::_convertUserTimeToSimTime { userTime userUnit } {
    variable wTrace

    set e [_userToSimExp $userUnit]
    if { $e == {} } { return {} }
    set mul [mpexpr pow(10,$e)]
    set simTime [mpexpr $userTime * $mul]
    if { $wTrace } { puts "e=$e mul=$mul simTime=$simTime" }
    return $simTime
} ;# watch::_convertUserTimeToSimTime


;#  Take a user specified time value and normalize it
;#  to a global simulation time string
proc watch::_analyzeTime { timeVal {flag ""} } {

    variable wTrace
    if { ![regexp "^(\[0-9\.]*)(\[mMuUnNpPfF]?\[sS])?\$" $timeVal junk timeNum unit] || ($timeNum == {}) || ($timeNum == ".") } {
        if {$flag == "dump"} { return {} }
        if {$flag == "-absolute"} {
            set msg "absolute simulation time"
            return -code error [synUtils::ucliMsgReport UCLI-001 $flag $timeVal $msg stop]
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-070 "time > 0"]
        }
    }
    if { $wTrace } { puts " ------------- timeNum=$timeNum unit=$unit" }

    if { $unit == {} } { ;# xgli ...
        set unit [synopsys::config timebase]
        if { $unit == {} } {
            set simTime $timeNum
        } else {
            set simTime [_convertUserTimeToSimTime $timeNum $unit]
            if { $simTime == {} } { return {} }
        }
    } else {
        set simTime [_convertUserTimeToSimTime $timeNum $unit]
        if { $simTime == {} } { return {} }
    }

    set timePair [split $simTime '.']
    set integralSimTime [lindex $timePair 0]
    set fractionalSimTime [lindex $timePair 1]

    if { ![regexp "^\[0]*$" $fractionalSimTime junk] } {
        ;#Warning-Time is too precise for simulator
        synUtils::ucliMsgReportWarn UCLI-007 $fractionalSimTime
    }
    return $integralSimTime
} ;# watch::_analyzeTime

;#
;#  Delete a single watch point
;#
proc watch::_deletePoint { type index } {
    variable wTrace

    ;# verify that index give exists in the list
    set index [_verifyValidIndex $index]

    if { [isOutOfScope $index] } {
        if { $wTrace } {puts "BP is out_of_scope/deleted already in tool" }
        _removeWatchIndex $index
        return $index
    }

    set options "{$type} {$index}"

    set response ""
    set bptype [getEntryAttribute $index type]
    if ![string equal -length 5 $bptype "simxl"] {
        set response [ucliCore::sendTool _icl_stopDelete $options]
    } elseif [string equal $bptype "simxl_dyntrig"] {
        set response [ucliCore::sendTool _icl_simxlzebu_swchangestatus disable [getEntryAttribute $index name]]
        simXLUpdateStopMask $index -1
    }
    set rtn [ synUtils::parseUniqueResponse $response ]

    ;# catch 'error' return and display msg
    set msg "Failed to delete watch point '$index'"
    if { [catch { synUtils::checkForError $msg } response ] } {
        ;# was the BP disabled or '-once'? Yes then *may* not an error
        if { ([_getState $index] == "disable") ||
            ([_getFrequency $index] == "once") } {
            if { $wTrace } {puts "BP is disabled/deleted already in tool" }
            _removeWatchIndex $index
            return $index
        } else {
            ;# failed to delete BP AND BP state was not disabled (e.g. deleted)
            return -code error $response
        }
    } else { if {$wTrace} {puts "BP deleted OK"} }

    _removeWatchIndex $index

    return $index
} ;# watch::_deletePoint

;# "stop -delete *" improvement only supports normal BPs
;# which are sending _icl_stopDelete to simv.
;# For other BPs like Cbug/SimXL, still go to orignal flow.
proc watch::_isOtherKindBP { id } {
    array set Entry [getEntry $id]
    if {[info exists Entry(_tool,$id)] && [string equal $Entry(_tool,$id) "CBug"]} { return 1 }
    if ![info exists synopsys::env(hasZebu)] { return 0 }
    return [string equal -length 5 $Entry(type,$id) "simxl"]
}
proc watch::_isAllNormalBP { idList } {
    foreach id $idList {
        if [_isOtherKindBP $id] { return 0 }
    }
    return 1
}

;#
;# delete specified watchpoints and their relatives
;#
proc watch::_deleteWatchPoints { idList {delAllDepth 0} } {
    variable Var
    variable wTrace
    variable watchList
    variable converted_

    if $delAllDepth==1 {
        if {[_isAllNormalBP $idList] && \
            [llength $idList] == [array size watchList] && \
            $idList == [lsort [array names watchList]]} {
            ;# $idList is matching all BPs in watchList
            ;# i.e. no children BP, no hiddern BP
            catch {ucliCore::sendTool _icl_stopDelete watch all}
            array unset watchList
            array unset converted_
            return
        }
    }
    if $delAllDepth { incr delAllDepth } ;# recursive call depth for 'delete *'

    foreach id $idList {
        array unset Entry
        array set Entry [getEntry $id]

        ;# if this entry is a parent, delete it's children
        if { [info exists Entry(mbchildren,$id)] } {
            catch { _deleteWatchPoints $Entry(mbchildren,$id) $delAllDepth }
        }

        ;# if this entry is a child, update it's parent's list-of-children
        # note: it's no longer legal to delete children directly,
        # you can only do it by deleting the parent.
        #            if { [info exists Entry(mbparent,$id)] } {
        #                _removeChild $Entry(mbparent,$id) $id
        #            }

        if { $delAllDepth && ![_isOtherKindBP $id] } {
            ;# "stop -delete *" improvement for normal BPs:
            ;# only update TCL but not send _icl for each BP in the loop.
            ;# will send one _icl at the end.
            _removeWatchIndex $id
            continue
        }

        set lbp [_getControllingBP $id]
        set vcbps [_getControlledVCBPs $id]

        _deletePoint "watch" $id

        if { [string length $lbp] && [info exists watchList($lbp)] } {
            if {$wTrace} { puts "Found a controlling BP #$lbp, see if we have to delete it." }
            # now take care of the associated line BP for this VCBP
            _unregisterControlledVCBP $lbp $id
            if { ! [llength [_getControlledVCBPs $lbp]] && ([lsearch $idList $lbp] == -1)} {
                if {$wTrace} { puts "Yep, BP #$lbp has no VCBPs left.  Deleting it." }
                # stop -delete $lbp
                _deleteWatchPoints $lbp
            }
        }
        if { [llength $vcbps] } {
            foreach vcbp $vcbps {
                if { [haveEntryAttribute $vcbp associate_lbp] &&
                    [string equal [getEntryAttribute $vcbp associate_lbp] $id]
                    && ([lsearch $idList $vcbp] == -1)
                } {
                    if {$wTrace} { puts "BP #$id controls VCBP #$vcbp.  Deleting #$vcbp." }
                    unsetEntryAttribute $vcbp associate_lbp
                    _deleteWatchPoints $vcbp
                }
            }
        }

    }
    if $delAllDepth==2 {
        ;# Send _icl after all user BPs and their children BPs are updated in TCL
        if ![array size watchList] {
            ;# all BPs are deleted in TCL
            catch {ucliCore::sendTool _icl_stopDelete watch all}
        } else {
            ;# have hidden BPs remaining
            ;# send _icl to simv to delete all BPs expect hidden BPs
            catch {ucliCore::sendTool _icl_stopDelete "watch except [lsort -integer [array names watchList]]"}
        }
    }
    return ""
} ;# watch::_deleteWatchPoints


;#
;#  Disable the 'stop' point in the tool
;#
proc watch::_disablePoint { type index tool } {
    variable wTrace

    if ![catch {_getZebuBPName $index -1} name] {
        return [ucliCore::sendTool _icl_simxlzebu_swchangestatus disable $name]
    }
    set cmd "synUtils::sendTool "
    set options "{$type} {$index}"
    if { [llength $tool] } { append cmd  ":" "$tool:" }
    ;#append cmd  ":" "$tool:_icl_stopDisable $options"
    append cmd "_icl_stopDisable $options"

    if {$wTrace} {puts "_disablePoint: about to send cmd '$cmd'" }
    ;#
    if { [catch { synUtils::_evalHiddenCmd $cmd } response] } {
        if { $wTrace } {
            puts "tool ERROR: failed to disable BP '$index'"
            puts "_disablePoint: tool response was '$response'"
        }
        return -code error $response
    } else { if {$wTrace } {puts "disable BP in the tool OK" }}

    return {}
} ;# watch::_disablePoint


;#  Remove the 'stop' point from the tool
;#  (called ONLY when a BP is disabled and the tool does NOT
;#   support disableing BP within the tool)
;#  The BP will be put back on the tool side iff customer
;#   does an '-enable'.
;#  Remove != delete (the BP is deleted in the tool but
;#    not from the BP listing)
proc watch::_removePoint { type index tool } {
    variable wTrace

    if [string equal -length 5 [getEntryAttribute $index type] "simxl" ] { return }
    set options "{$type} {$index}"
    if { [llength $tool] } {
        append cmd  ":" "$tool:_icl_stopDelete $options"
    } else {
        set cmd "_icl_stopDelete $options"
    }
    if { [catch { ucliCore::sendTool $cmd } response] } {
        if { $wTrace } { puts "tool ERROR: failed to remove BP '$index'" }
    } else {
        if { $wTrace } { puts "removed BP in the tool OK" }
    }

    return
} ;# watch::_removePoint


;#
;#  Enable the BP in the tool
;#
proc watch::_enablePoint { type index tool } {
    variable wTrace

    if ![catch {_getZebuBPName $index 1} name] {
        return [ucliCore::sendTool _icl_simxlzebu_swchangestatus enable $name]
    }
    set cmd "synUtils::sendTool "
    if { [llength $tool] } { append cmd  ":" "$tool:" }
    append cmd "_icl_stopEnable $type $index"

    if {$wTrace} {puts "_enablePoint: about to send cmd '$cmd'" }
    if { [catch { synUtils::_evalHiddenCmd $cmd } response] } {
        if { $wTrace } {
            puts "tool ERROR: failed to enable BP '$index'"
            puts "_enablePoint: tool response was '$response'"
        }
        return -code error $response
    } else { if {$wTrace } {puts "enable BP in the tool OK" }}

    return {}
} ;# watch::_enablePoint

;#  Re-install the BP in the tool
;#  Proc called when '-enable <id>' issued
proc watch::_reinstallPoint { type index tool ICL } {
    variable wTrace

    if { [llength $tool] } { append cmd  ":" "$tool:" }
    if { [llength $ICL] } { append cmd "$ICL" }

    if { [catch { ucliCore::sendTool $cmd } response] } {
        if { $wTrace } {
            puts "tool ERROR: failed to re-install BP '$index'"
        }
        return 0
    } else { if {$wTrace } {puts "re-install BP in the tool OK" } }

    return 1 ;# success
} ;# watch::_reinstallPoint


;#  Re-install the condition;
;#  The BP was 'disabled' and now request to have it 'enabled'
;#  The BP was re-installed, now need to re-install 'condition'
proc watch::_reinstallCondition { type id tool ICL } {
    variable wTrace

    if { [llength $tool] } { append cmd  ":" "$tool:" }
    if { [llength $ICL] } { append cmd "$ICL" }

    if { [catch { ucliCore::sendTool $cmd } response] } {
        if { $wTrace } {puts "tool ERROR: failed to re-install BP condition '$id'"}
    } else { if {$wTrace } {puts "re-install BP in the tool OK" } }

    return
} ;# watch::_reinstallCondition


;#
;#  Increment the counter each time a stop point is triggered
;#  Not counted are:
;#    triggers but disabled
;#
proc watch::incrCounter { id } {
    variable watchList
    variable wTrace

    ;# not a recognized 'id'
    if { ![info exists watchList($id)] } { 
        return 
    }

    array set Entry [getEntry $id]
    incr Entry(count,$id)

    ;# update the 'watchList' entry for 'id'
    set watchList($id) [array get Entry]
    if {$wTrace} { puts "w::incrCounter - Entry == '[array get Entry]'"}

    return
} ;# watch::incrCounter

proc watch::appendTimeUnit { cTime } {
    set curTimeWithUnit $cTime
    set TPMult [lindex $synopsys::env(timePrecision) 0]
    set TPUnit [lindex $synopsys::env(timePrecision) 1]
    if { $TPMult == 1 } {
        append curTimeWithUnit " $TPUnit"
    } elseif { $TPMult == 10 } {
        if {$cTime == 0} {
            append curTimeWithUnit " $TPUnit"
        } else {
            append curTimeWithUnit "0 $TPUnit"
        }
    } elseif { $TPMult == 100 } {
        if {$cTime == 0} {
            append curTimeWithUnit " $TPUnit"
        } else {
            append curTimeWithUnit "00 $TPUnit"
        }
    }
    return $curTimeWithUnit
} ;# watch::appendTimeUnit


# Return additional info to be printed when simulation is stopped
# at value change breakpoint.
proc watch::getStopInfoVC {idFullName childId converted} {
    variable vcbp_str_len_limit_of_get_value
    set query $idFullName
    if { [_is_C_VCBP $childId] } {
        # C_VCBP: We can't query the value in all cases but CBug has
        # cached the last value reported by GDB. Query that with
        # a pseudo function call
        set query "@cbug_c_vcbp_get_last_value($childId)"
    } else {
        if {$converted} {
            # Converted breakpoint will stop before the change.
            # Displaying old value might be confusing to the user.
            return "before change of $idFullName"
        }
    }

    set outputText ""
    if { [catch { synopsys::get $query } result1] } {
        if { [catch {synopsys::show -type $idFullName} varType] } {
            if { [regexp {.* event} $varType] == 1 } {
                set outputText "$idFullName = <event change>"
            } else {
                # Can happen when tracing complete dynamic arrays
                # (as class members).
                # Don't display the value in this case.
                set outputText "$idFullName"
            }
        } else {
            # Can happen when tracing dynamic array elements.
            # Don't display the value in this case.
            set outputText "$idFullName"
        }
    } else {
        ;# truncate the result of [get <id>] if its length > vcbp_str_len_limit_of_get_value
        set result1 [synUtils::truncOutputToLimitSize $result1 $vcbp_str_len_limit_of_get_value]
        set outputText "$idFullName = $result1"
    }
    return $outputText
}


# Return 1 if the given value change breakpoint is converted to
# file/line breakpoints.
proc watch::isConverted {id} {
    variable converted_

    set result 0
    if {[info exists converted_($id)]} {
        set result $converted_($id)
    } else {
        # No info have been queried yet.
        set result [synUtils::sendTool -active \
                "_icl_stopQuery $id converted_to_line"]
        set converted_($id) $result
    }
    return $result
}


;#
;#  Actions performed when a 'watch' command fires
;#  Return 1 if execution should continue ("stop -continue ..."),
;#  return 0 otherwise
;#
proc watch::stopActions { id varMsg } {
    variable wTrace
    upvar 1 $varMsg msg
    variable original_id
    variable reverseExecution
    variable verdiHasOnbreak
    variable resultTagsForVerdiBP
    variable stopActionsEnabled
    set msg ""

    if {!$stopActionsEnabled} {
        return 0
    }

    ;#
    ;# verify if really need to stop
    ;#
    ;# if set to disable then 'continue'
    if { [watch::isStateDisable $id] } { return 1 }

    ;#
    ;# apply the rest of the actions to the parent bp
    ;#
    set original_id $id
    if {!$reverseExecution} {
        if { [isaChild $id] } {
            set id [getParent $id]
        }
    }

    ;#  update counter for this 'stop' index
    watch::incrCounter $id
    set isLastTime [_checkIfLastWithRepeatTime $id]

    ;# if 'repeat' BP, set the next relative time
    _updateTimeIfRepeat $id

    ;# check for skip value
    if { [watch::_checkSkipNum $id] } {
        set run::auto_continue_after_bp 1
        if { [synEnv::getValue state] != "terminated" } {
            synEnv::setValue state "running"
            set ucliGUI::state [synEnv::getValue state]
        }
        return 1
    }

    ;# test for '-continue' specfied ... the BP may be deleted
    ;# by watch::_runCommandScript
    set stopCont [watch::isKindContinue $id]

    ;# see comment in run.tcl, routine run::run
    set run::auto_continue_after_bp $stopCont

    set converted 0
    set needQueryConverted 0
    if {[ucliCore::getActive]=="tool"} {
        # C-Bug value change breakpoints are never converted.
        # Don't send ICL command for them to avoid that 
        # focus is changed to the tool.
        set needQueryConverted 1
    }

    set bptype [getEntryAttribute $id type]

    ;# if it's a one-shot, disable it
    ;# so that the BP will not be fired again
    ;# by watch::_runCommandScript
    if { ([_getFrequency $id] == "once") || ($isLastTime == 1) } {
        if { ![string equal "time" $bptype]
            && ![string equal -length 5 $bptype "simxl"] } {
            # Don't disable time breakpoints for a better performance.
            # It will be deleted later anyway.
            if {$needQueryConverted} {
                # Need to do this before disabling 'once' breakpoint.
                set converted [watch::isConverted $original_id]
                set needQueryConverted 0
            }
            _updateWatchState disable $id
        }
    }

    ;# test for a command(s) to be executed
    watch::_runCommandScript $id

    # Handle checkpoint creation on breakpoint hit.
    checkpoint::commandImpl "add_by_hit" $id

    ;# test for a registered callback
    register::executeStopReasonCallback watch $id

    ;# format text for the stop reason
    set cTime [synEnv::getValue time]
    if { $id > 0 } {
        set quiet [getEntryAttribute $id quiet]
        if { $quiet == "" } {
            ;# Check for event-type BP's using the original id, so that
            ;# breakpoints monitoring multiple signals will display the
            ;# name of the signal that triggered the stop.
            ;# Notes:
            ;#  - if this is a -change BP, display the new value.
            ;#  - if this is a -rising or -falling BP, only display the
            ;#    signal name if there are multiple signals that could
            ;#    have caused the stop.
            set EntryList [watch::getEntryList $original_id]
            set event_type [lindex $EntryList 0]
            if { $event_type == "-change" ||
                ( ( $event_type == "-posedge" || $event_type == "-negedge" ) &&
                ( [hasMultipleEvents $original_id] ) ) } {
                set idFullName [lindex $EntryList 1]
                if {$needQueryConverted} {
                    set converted [watch::isConverted $original_id]
                }
                set outputText [watch::getStopInfoVC $idFullName $original_id $converted]
            } elseif { $event_type == "-condition" } {
                set outputText "$EntryList"
            } else {
                set outputText " "
            }

            set stopname [_getNameOrId $id]
            set msg "\nStop point $stopname @ $cTime; $outputText"
        } else {
            ;# runkeep internal BP must have '-quiet'
            set runkeep_idx [getEntryAttribute $id runkeep_index]
            if { $runkeep_idx != "" } {
                run::runkeep_hitbp $runkeep_idx
            }
        }

    } else {        ;#  RUN (e.g. synopsys::run ) not watch
        set msg $cTime
    }

    ;# if it's a one-shot, remove it
    if { ([_getFrequency $id] == "once") || ($isLastTime == 1) } {
        catch { _deleteWatchPoints $id }
    }

    ;# return 1 on a -continue BP
    ;# otherwise return 0
    if {$stopCont} {
        if { $id > 0 && $quiet == "" && $msg != "" } {
            puts $msg
        }
        return 1
    }

    if { [string length $msg ] != 0 && ([ucliGUI::guiActive] || [string equal -length 5 $bptype "simxl"]) } {
        puts "$msg" ;
        set msg ""
    }

    if { $verdiHasOnbreak && $id && [isVerdiBP $id] } { ;# Verdi Handling 'onbreak'
        puts "[lindex $resultTagsForVerdiBP 0]onbreak[lindex $resultTagsForVerdiBP 1]"
        synopsys::do -pause
    }

    return 0
} ;# watch::stopActions


;#  Options recognized by an outside package set their
;#  options to 1 in 'varsUsed.
;#  At the end of arg processing errors are reported for
;#  options not recognized.
;#  Example: vera adds '-asser' ; set varsUsed(-assert) 1

proc watch::unsetVarsUsed {} {
    variable varsUsed
    array unset varsUsed
    return
} ;# watch::unsetVarsUsed


;#  Entry 'TRUE' for recognized options from outside package
proc watch::setVarsUsedEntry { entry } {
    variable varsUsed
    set varsUsed($entry) 1
    return
} ;# watch::setVarsUsedEntry


;#  Specify the number of arguments to the option from an
;#   outside package
;#  example: watch -assert ==> setVarsUsedNumArgs "-assert" 0
proc watch::setVarsUsedNumArgs { entry nbr } {
    variable varsArgs
    if {$nbr < 0 } { return }
    set varsArgs($entry) $nbr
    return
} ;# watch::setVarsUsedNumArgs

;#  Create a time breakpoint at the next possible time:
;#  current time + time resolution
;#  Return the BP number
proc watch::createTimeBPatNextPossibleTime {} {
    set tres_num  [lindex $synopsys::env(timePrecision) 0]
    set tres_unit [lindex $synopsys::env(timePrecision) 1]
    return [stop -relative $tres_num [string tolower $tres_unit]]
} ;# watch::createTimeBPatNextPossibleTime


# When 'flag' is true, create special breakpoints, which will 
# generate checkpoints for UVM build and run phases. 
# When 'flag' is false, delete these breakpoints.
proc watch::createUvmCheckpoints {flag} {
    variable uvmBreakpointBuild
    variable uvmBreakpointRun

    if {$flag} {
        catch {stop -in uvm_root::build_phase -continue -quiet -checkpoint -checkpoint_label "UVM build" -hidden} bp1
        catch {stop -in uvm_root::run_phase -continue -quiet -checkpoint -checkpoint_label "UVM run" -hidden} bp2

        # In case the design doesn't have UVM, an error message is stored into $bp1 and $bp2.
        if {[string is integer -strict $bp1]} {
            set uvmBreakpointBuild $bp1
        }
        if {[string is integer -strict $bp2]} {
            set uvmBreakpointRun $bp2
        }
    } else {
        # Switching config off, eventually need delete UVM breakpoints.
        if {$uvmBreakpointBuild>0} {
            stop -delete $uvmBreakpointBuild
        }
        if {$uvmBreakpointRun>0} {
            stop -delete $uvmBreakpointRun
        }
    }
}

#
# After a restart, this one is called to re-establish the watchpoints
# but only in reverse-mode and when enabled
#
proc watch::createUvmErrorCheckpointsWhenNeeded { args } {
    if {$config::env(reversedebug) == "on" && $config::env(uvmdebugpoints) == "on" } {
        createUvmErrorCheckpoints 1
    }
}

# When 'flag' is true, create special breakpoints, which will 
# generate checkpoints for UVM errors.
# When 'flag' is false, delete these breakpoints.
proc watch::createUvmErrorCheckpoints {flag} {
    variable uvmBreakpointError 
    variable uvmBreakpointFatal 

    if {$flag} {
        catch {stop -uvm error -quiet -continue -checkpoint -checkpoint_label "UVM error" -hidden} bp1
        catch {stop -uvm fatal -quiet -continue -checkpoint -checkpoint_label "UVM fatal" -hidden} bp2

        # In case the design doesn't have UVM, an error message is stored into $bp1 and $bp2.
        if {[string is integer -strict $bp1]} {
            set uvmBreakpointError $bp1
        }
        if {[string is integer -strict $bp2]} {
            set uvmBreakpointFatal $bp2
        }
    } else {
        # Switching config off, eventually need delete UVM breakpoints.
        if {$uvmBreakpointError>0} {
            stop -delete $uvmBreakpointError
            set uvmBreakpointError 0
        }
        if {$uvmBreakpointFatal>0} {
            stop -delete $uvmBreakpointFatal
            set uvmBreakpointFatal 0
        }
    }
}


;# ====== C-VCBP = value-change-breakpoints in C domain ================

;#
;# Report that a C-VCBP went out of scope
;#
proc watch::c_vcbp_update_out_of_scope { ids } {
    _updateWatchState notify:out_of_scope $ids
}

;#
;# Sim stopped because one or more C-VCBP went out of scope
;#
proc watch::c_vcbp_stopped_out_of_scope { ids } {
    set should_continue 1
    foreach id $ids {
        if { ! [ haveEntryAttribute $id associate_lbp ] } {
            set should_continue 0
            break
        } else {
            incr watch::vcbp_silent_oos_cnt
        }
    }
    if {$should_continue} {
        # make simv keep going: don't issue 'run' command from here as this 
        # would create a -potentially infinite- resursion within Tcl.
        # See comments in run.tcl
        set run::auto_continue_after_bp $should_continue

        # simv busy silently hitting C-VCBPs going out-of-scope over and over again?
        if {$watch::vcbp_silent_oos_cnt >= $watch::vcbp_silent_oos_limit} {
            puts [synUtils::ucliMsgReport CBUG-BP-17 $watch::vcbp_silent_oos_limit]
            set watch::vcbp_silent_oos_cnt 0
        }

    } else {
        set cTime [synEnv::getValue time]
        if { [llength $ids] > 1 } {
            puts "\nStop points #{$ids} @ $cTime go out of scope."
        } else {
            puts "\nStop point #$ids @ $cTime goes out of scope."
        }
    }
}


;#
;# Create pair of C-VCBP
;# Example:
;# stop::create_persistent_c_vcbp  -change LL -file my_DPI.c -line 100
;#
;# FIXME: prototype implementation. Arguments are not fully checked
;#        instead we assume that they come in exact order as example
;#
proc watch::create_persistent_c_vcbp { args } {
    variable Var
    variable watchList

    array set flagsUsed {} ;# detect duplicate flags
    set indexOk 0          ;# allow "-flag <stopindex>" format
    set nameOk 0           ;# allow "-flag <stopname>" format

    set argCount [llength $args]
    array unset Var
    set want_help [expr $argCount == 0]
    for {set idx 0} {$idx < $argCount} {incr idx} {
        set check_for_duplicate_flag 1
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -c* {
                if { ![synUtils::matches "-change" $flag] } { set err003 $flag; break}
                incr idx; lappend Var(Change) [lindex $args $idx]
                set check_for_duplicate_flag 0   ;# this flag can be repeated
            }
            -f* {
                if { ![synUtils::matches "-file" $flag] } { set err003 $flag; break}
                incr idx; set Var(File) [lindex $args $idx]
            }
            -h* {
                if { ![synUtils::matches "-help" $flag] } { set err003 $flag; break}
                set want_help 1
            }
            -l* {
                if { ![synUtils::matches "-line" $flag] } { set err003 $flag; break}
                incr idx; set Var(Line) [lindex $args $idx]
            }
            default {
                set err003 $flag
            }
        } ;# switch

        if { [string match {-*} $flag] } {
            if { $check_for_duplicate_flag && [info exists flagsUsed($flag)] } {
                ;# duplicate use of flag.
                return -code error [synUtils::ucliMsgReport UCLI-002 $flag]
            }
            set flagsUsed($flag) 1
        }

    } ;# for loop

    set cmd_name "watch::create_persistent_c_vcbp"
    set arg_spec "-file <fn> -line <n> -change <expr> \[-change...\]"
    if { $want_help } {
        append msg  "watch::create_persistent_c_vcbp    Create a pair of C-VCBP and Line BP\n"
        append msg  "Usage:\n"
        append msg  "    $cmd_name $arg_spec\n"
        return $msg
    }
    if { [info exists err003] } {
        return -code error [synUtils::ucliMsgReport UCLI-003 $err003 $cmd_name]
    }
    if { ! [info exists Var(File)] || ! [info exists Var(Line)] || [llength Var(Change)] == 0 } {
        return -code error [synUtils::ucliMsgReport UCLI-005 [array names flagsUsed] $arg_spec $cmd_name]
    }

    set fname $Var(File)
    set line  $Var(Line)
    set exprs  $Var(Change)

    set idList [lsort -integer [array name watchList]]
    set lbp {}
    foreach element $idList {
        array unset Entry
        array set Entry [getEntry $element]

        if { ! [info exists Entry(associate_vcbps,$element)] } { continue }
        # set associate_vcbps $Entry(associate_vcbps,$element)
        # set ix [lsearch $associate_vcbps $vcbp]
        # if { $ix < 0 } { continue }

        if { ! [info exists Entry(list,$element)] } { continue }
        set str $Entry(list,$element)
        if { ! [string equal [lindex $str 0] "-line"]} { continue }
        if { [lindex $str 1] != $line} { continue }
        if { ! [string equal [lindex $str 2] "-file"]} { continue }
        if { ! [string equal [lindex $str 3] $fname]} { continue }
        set lbp $element
        break
    }
    if { ! [llength $lbp] } {
        if {[catch {set lbp [stop -file $fname -line $line]} err]} {
            catch {stop -delete $vcbp}
            return $err
        }
    }
    set bps $lbp
    foreach exp $exprs {
        if {[catch {set vcbp [stop -change $exp -c_expression ]} err]} {
            return $err
        }
        stop -associate $lbp $vcbp
        lappend bps $vcbp
    }
    return $bps
}

;#
;# Is this <nid> a C expression, e.g. a local C var or some other 
;# expression that will GDB understand for setting a C-VCBP?
;#

proc watch::_is_valid_c_expression { nid } {

    # *0xabc1288
    if {[regexp {^\*0x[0-9a-fA-F]+$} $nid]} {
        return 1
    }

    set c "synopsys::get -cbug {sizeof($nid)}"
    if {[catch $c err]} {
        return 0
    } else {
        return 1
    }
}

proc watch::_remove_array_slices { nid } {
    set hdlnid [synUtils::sendTool _icl_stopGetStr get-hdl-name $nid]
    if { $hdlnid == "(null)" } {
        ## to avoid escaping double quotes, like in /top/uut/x="1000"
        return $nid
    }
    return $hdlnid
}

proc watch::isVerdiBP { id } {
    variable resultTagsForVerdiBP
    if [llength $resultTagsForVerdiBP]!=2 { return 0 }
    return [haveEntryAttribute $id _verdi]
}

proc watch::getVerdiPauseFilename {} {
    if ![info exists ::watch::verdi_pause_filename] {
        set ::watch::verdi_pause_filename ".verdi_internal_pause_dummy."
        if [info exists ::env(LOGNAME)] {
            append ::watch::verdi_pause_filename "${::env(LOGNAME)}."
        }
        append ::watch::verdi_pause_filename "tcl"
    }
    return $::watch::verdi_pause_filename
}

proc watch::_checkIfLastWithRepeatTime { id } {
    set maxT [getEntryAttribute $id _repeat]
    if { $maxT == "" } { return 0 }
    set c [getEntryAttribute $id count]
    if { [incr maxT] == $c } {
        return 1
    }
    return 0
}

proc watch::_setupCel { } {
    variable Var
    variable watch
    set fname $Var(Cel)
    set fid $Var(Fid)
    set str [list -cel $fname -fid $Var(fid)]
    set action ""
    if { [info exists Var(Action)] } {
        set action $Var(Action)
        lappend str -action [set action]
    }
    ;# for -once ==> 1(default), -repeat N ==> N+1, -repeat ==> 0(forever)
    set frequency 1 
    if { [info exists Var(Frequency)]
        && $Var(Frequency) == "repeat" } {
        set frequency 0
        if [info exists Var(Repeat)] {
            set frequency [expr $Var(Repeat)+1]
        }
    }
    set index $watch(index)
    set needDisable 0
    if { [info exists dump::ztdbStatus($fid)] && ($dump::ztdbStatus($fid) == "on") } {
        set needDisable 1
    }
    if { $needDisable } { dump -disable -fid $fid }
    set rep [synUtils::sendTool _icl_simxlzebu_stopcel $index $fname [dump::getZebuDumpId $fid] $action $frequency]
    if { $needDisable } { dump -enable -fid $fid }
    if { $rep != "" } {
        _registerWatchIndex $index simxl_cel $str "" ""
        _updateWatchName $rep $index
        incr watch(index)
        return $index
    } else {
        return -code error [synUtils::ucliMsgReport UCLI-STOP-UNABLE-SET-POINT "Please check correct cel path specified"]
    }
}

proc watch::_processZebuCallbacks { callbackList {stopAfterAction 0} } {
    variable simxlTickClockStarted
    set callbackList [split $callbackList \n]
    set hasCbAction 0
    set skipTickClockCheck $stopAfterAction
    foreach idL $callbackList {
        set idx [string first " " $idL]
        if $idx==-1 {
            set id $idL
            set cmd ""
        } else {
            set id [string range $idL 0 $idx-1]
            set cmd [string trim [string range $idL $idx+1 end]]
        }
        if {!$skipTickClockCheck
            && $simxlTickClockStarted
            && [string equal [getEntryAttribute $id type] "simxl_dyntrig"]} {
            set simxlTickClockStarted 0
        }
        if {$cmd != ""} {
            set hasCbAction 1
            if { [catch { namespace eval :: $cmd } result] } {
                set name [_getNameOrId $id]
                set msg "Error while running stop point $name action script: $result"

                ;# see if this stop point came from a script file
                set location [getEntryAttribute $id _script]
                if { [llength $location] == 2 } {
                    set file [lindex $location 0]
                    set line [lindex $location 1]
                    append msg "\nStop point $name is defined in file $file, line $line"
                }
                return -code error $msg
            }
        } elseif {!$hasCbAction && [getEntryAttribute $id command]!=""} {
            set hasCbAction 1
        }
        if { [watch::stopActions $id msg] } {
            ;#return $msg
        } else {
            set stopAfterAction 1
        }
    }
    if !$stopAfterAction {
        if $hasCbAction dump::SimXLPendingEnable
        set run::auto_continue_after_bp 1
    }
}

proc watch::_getZebuBPName { id {st 0}} {
    variable watchList
    if ![info exists synopsys::env(hasZebu)] { return -code error }
    array set Entry [getEntry $id]
    if ![string equal -length 5 $Entry(type,$id) "simxl"] { return -code error }
    if [info exists Entry(name,$id)] {
        if {$st && [string equal $Entry(type,$id) "simxl_dyntrig"]} {
            # update dynamic trigger mask when this proc is
            # called by _disablePoint with $st==-1
            # or called by _enablePoint with $st==1
            simXLUpdateStopMask $id $st
        }
        return $Entry(name,$id)
    }
    return -code error
}

proc watch::_setupDynTrig {} {
    variable Var
    variable watch
    set index $watch(index)
    if [catch {synUtils::sendTool _icl_simxlzebu_stopdyntrig $index $Var(Name) $Var(Expression)} rst] {
        return -code error $rst
    }
    set str [list -expression $Var(Expression)]
    _registerWatchIndex $index simxl_dyntrig $str "" ""
    _updateWatchName $Var(Name) $index
    incr watch(index)
    simXLUpdateStopMask $index 1
    return $index
}

proc watch::simXLUpdateStopMask { id st } {
    variable simxlDyntrigMask
    if $st==1 { ;# -expression|-enable|-command
        lappend simxlDyntrigMask $id
    } else { ;# ==-1 -disable|-delete
        set i [lsearch -integer $simxlDyntrigMask $id]
        if $i==-1 return
        set simxlDyntrigMask [lreplace $simxlDyntrigMask $i $i]
    }
}

proc watch::simXLAdvanceTickClockWithStopMask {} {
    variable simxlDyntrigMask
    variable simxlDyntrigMaskPrev
    variable simxlTickClockStarted
    if {$simxlDyntrigMask=="" && $simxlDyntrigMaskPrev==""} return ;# no active dynamic trigger
    if {[lsort -integer $simxlDyntrigMask] !=
        [lsort -integer $simxlDyntrigMaskPrev]} {
        ucliCore::sendTool _icl_simxlzebu_swchangestatus
        set simxlTickClockStarted 1
        set simxlDyntrigMaskPrev $simxlDyntrigMask
    }
}
