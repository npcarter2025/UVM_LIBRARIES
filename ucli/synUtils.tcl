#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    synUtils.tcl
#    Summary: Synopsys UCLI Utility package
#             Utility routines used by a variety of packages
#             to perform generic operations
#             For example:
#                 parsing unique, aggregate, and direct response
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide synUtils 1.0

namespace eval synUtils {

    #  Layout of ICL response
    #  set response = { status code message info }
    #      where code == { type label tool msg }
    # fully expanded response is:
    #  set response = { status {type label tool msg} message info}

    # package variables
    variable Rtn           ;# array names { result state }
    variable State         ;# array names { status code message info }
    variable Code          ;# array names { type label tool msg }
    variable TempStop 0    ;# set if upcoming or most recent extr_int was
    ;# intended as a temporary stop (usually done by
    ;# GUI, e.g. when user sets a BP while the tool
    ;# is running)

    variable RegEvent    ;# array of registered events to execute whn tool stops

    variable ICLSuppoted ;# array with tool as index and list of ICL commands
    ;# 'tool' is one of [MASTER VCS SCIR VERA...]
    variable toolName    ;# name of know tools with full name and abreviated name
    variable toolLanguage  ;# language associated with a tool
    variable arch        ;# platform/architecture: linux, sparcOS5, ...

    variable go 0        ;# STL : non-zero when response code is "go".
    variable ran 0       ;# STL : non-zero when sim stops after "go".
    variable msgReport 0

    # debug variables
    variable suTrace        0
    variable compileDebugSupport 1
    variable mergeLinesMode 0
    variable vcsMxFlow 0
    variable ucliSlaveMode 0
    variable svInitDebugEnabled 0
    variable vcsCompFullPath 0

    variable dveInitPhase 0 ;# be set to 1 in DVE init phase

    variable skipLinesCnt 0

    variable saveBlock 0

    variable stopReasonEnabled 0  ;# if true add "stopReason" to senv array
    variable stopReasonValue      ;# value to add

    ;# holds a copy of the stop type and label
    array set StopCode {
        type ""
        label ""
    }

    variable comlog_on 0       ;# comlog enabled?
    variable comlog_fp stdout  ;# where to write comlog file
    variable comlog_last ""    ;# store last string, used to skip same lines
    variable loadFsdbDone 0

    proc setVcsMxFlow {} {
        variable vcsMxFlow
        set vcsMxFlow 1
        #puts "Initiating UCLI from VCS MX"
    }

    proc beginSaveBlock {} {
        variable saveBlock
        set saveBlock 1
        ;#puts "Have set Save Bloc as $saveBlock in synUtils in beginSaveBlock"
    }

    proc endSaveBlock {} {
        variable saveBlock
        set saveBlock 0
        ;#puts "Have set Save Bloc as $saveBlock in synUtils in endSaveBlock"
    }

    proc isSaveBlockOn {} {
        variable saveBlock
        ;#puts "Save Bloc is $saveBlock in synUtils in isSaveBlockOn"
        return $saveBlock
    }

    ;# If the design is not compiled with debug support, we will still support minimal
    ;# UCLI feature, implemented for Native Ucli
    proc setNoDebugFeature {} {
        variable compileDebugSupport
        set compileDebugSupport 0
        #puts "Setting compile debug support to false in synUtils..."
    }

    proc isDebugFeatureOn {} {
        variable compileDebugSupport
        return $compileDebugSupport
    }

    ;# Check and set for -ucliMergeLines mode
    proc setMergeLines {} {
        variable mergeLinesMode
        set mergeLinesMode 1
    }

    proc isMergeLinesOn {} {
        variable mergeLinesMode
        return $mergeLinesMode
    }


    proc isSVInitDebugEnabled {} {
        variable svInitDebugEnabled
        return $svInitDebugEnabled
    }

    proc setDVEInitPhase { flag } {
        variable dveInitPhase
        config dumpdefault VPD
        set dveInitPhase $flag
    }

    proc setPromptCLE {} {
        global tcl_prompt1
        global tcl_prompt2

        set tcl_prompt1 ucli::tcl_prompt1
        set tcl_prompt2 ucli::tcl_prompt2

        lappend ucliCore::_vars_list sh_line_editing_mode
    }

    proc setUcliSlaveMode { {flag 1} } {
        variable ucliSlaveMode
        ;# default flag is 1: called by nativeUcli.c and noGuiMain.cxx
        ;# set flag to 0: in case of DVE loading a none-slavemode simv after slavemode simv
        set ucliSlaveMode $flag
    }

    ;#  List of know tools with full and abreviated names
    proc _initToolName {} {
        variable toolName

        array set toolName {
            MASTER    MASTER
            MIXEDHDL  MIXEDHDL
            OVA       OVA
            SCIROCCO  SCIROCCO
            SD        "Smart Debug"
            VCS       VCS
            VERA      VERA
            CBug      CBug
        }
    }

    proc _initToolLanguage {} {
        variable toolLanguage

        array set toolLanguage {
            MASTER    ""
            MIXEDHDL  ""
            OVA       OVA
            SCIROCCO  VHDL
            SD        ""
            VCS       VERILOG
            VERA      VERA
            CBug      C
        }
    }

    _initToolName
    _initToolLanguage
}


proc synUtils::setSkipLines { args } {
    variable skipLinesCnt
    set skipLinesCnt $args
}

proc synUtils::getSkipLinesCnt {} {
    variable skipLinesCnt
    return $skipLinesCnt
}

proc synUtils::dumpIclDebug { args } {
    if { [llength $args] == 1 } { set args [lindex $args 0] }
    # send ICL command down to tool
    # only the icl_command -- no arguments (e.g. _icl_step)
    if {[llength $args] == 1} {
        if { $ucliCore::ucTraceICL } { puts "<<==ICL sent: '$args'" }
        ;# flush it since this is meant for internal debugging, no performance concern
        ;# and we do not want miss any ICL commands, especially not the last one!
    } elseif { [string match "readn *" [lindex $args 0]] } {
        if { $ucliCore::ucTraceICL>=2 } {            ;# verbose debug
            set ln "'[lindex $args 0]'"
            puts [format "<<==ICL sent: %-30s // num lines to read" $ln]
            for { set i 1 } { $i < [llength $args] } { incr i } {
                set ln "'[lindex $args $i]'"
                if { $i == 1 } {
                    puts [format "<<==ICL sent: %-30s // command" $ln]
                } else {
                    puts [format "<<==ICL sent: %-30s // arg [expr $i - 1]" $ln]
                }
            }
        } elseif { $ucliCore::ucTraceICL } {    ;# simple debug
            puts "<<==ICL sent: '$args'"
        }
    } else  {  puts "<<==ICL sent: '$args'" }
    flush stdout
}
;#
;#  Send an ICL command string to the tool,
;#  parse the unique response, and
;#  return the unique repoonse
;#
proc synUtils::sendTool { args } {
    variable suTrace

    ;#puts "Came to synUtils sendTool with Args = $args"

    if { $suTrace } {
        puts "synUtils::sendTool arglen=[llength $args] '$args'"
    }

    ;#puts "Came to sendTool With Args : $args"

    ;# replace newline characters to ensure we send out ICL
    ;# command in one line. STAR# TRS0305375
    regsub -all {\n} $args {} args

    set response ""

    if { $ucliCore::nativeUcliMode == 1 } {
        ;#puts "Executing from synUtils sendTool"
        set rm_arg1 1

        if { [regexp {^(\:[^:]+\:)(_.*)} [lindex $args 0] a0 a1 a2] } {
            if {$a1==":CBug:"} { set tg -cbug } else {set tg -tool}
            set args [concat $tg $a2 [lrange $args 1 end]]
        }

        if { $args!="" } {
            # when extending this list, also check synUtils::_format_args
            switch -exact  -- [ lindex $args 0 ] {
                -active    { ; }
                -cbug      { ; }
                -tool      { ; }
                -active_first { ; }
                -tool_first_cbug_auto { ; }
                -tool_first { ; }
                -cbug_first { ; }
                default     { set rm_arg1 0 }
            }
        }
        if { $rm_arg1 } { set args [lrange $args 1 end ] }

        set iclCmd ""
        set iclArgs {}
        set options {}

        ;# a single argument was passed in; strip off braces surrounding braces
        if { [llength $args] == 1 } { set args [lindex $args 0] }

        if {[llength $args] == 1} {
            set iclCmd [lindex $args 0]
            set iclArgs {}
        } elseif { [string match "readn *" [lindex $args 0]] } {
            set iclCmd [lindex $args 1]
            set iclArgs [lrange $args 2 end]
        } else {
            set iclCmd [lindex $args 0]
            set options [lrange $args 1 end]
            set iclArgs $options

            # {take braces off around arguments}
            if {[llength $options] == 1} { set options [lindex $options 0] }

        }

        set iclArgs "$iclCmd $options"

        if {[string match $iclCmd "_icl_checkpoint"]} {
            if {[ucliCore::_regr_mode]} {
                puts "_icl_checkpoint cannot be called in the native ucli flow."
                puts [synUtils::display_call_stack]
            }
        }

        ;#set iclArgs [ join $args " " ]
        if { $ucliCore::ucTraceICL } { synUtils::dumpIclDebug $iclArgs }
        set response [ myExecCurIclCmd $iclArgs ]
        ;#if { $ucliCore::ucTraceICL } { synUtils::dumpIclDebug $args }
        ;#set response [ myExecCurIclCmd $args ]
        if { $ucliCore::ucICLout } {
            puts $ucliCore::ICL_chanOut "$iclArgs"
            flush $ucliCore::ICL_chanOut
        }
    } else {
        set response [ eval ucliCore::sendTool $args ]
    }

    if { $suTrace } {
        puts "su::sendTool ($args): response = '$response'"
    }

    set retVal [synUtils::createUniqueRtn $response]

    return $retVal
}

proc synUtils::isNativeUcliMode { args } {
    return $ucliCore::nativeUcliMode
}

proc synUtils::_format_args { args } {
    variable suTrace

    ;# replace newline characters to ensure we send out ICL
    ;# command in one line. STAR# TRS0305375
    regsub -all {\n} $args { } args

    set target ""
    switch -regexp -- [lindex $args 0] {
        {^-(cbug|tool|active)} {
            set target [lindex $args 0]
            set args [lrange $args 1 end]
        }
    }

    ;# use old ICL format (command+args all on one line)
    if { [info exists ::env(USE_OLD_ICL_FORMAT)] } {
        set arglist $args

        ;# use new ICL format (command+args on separate lines)
    } else {
        set arglist [concat "{readn [llength $args]}" $args]
    }


    if {$target != ""} {
        set arglist [concat $target $arglist]
    }
    if { $suTrace } {
        puts "synUtils::_format_args returning $arglist"
    }
    return $arglist
}

;#
;#  Send an ICL2 command string to the tool and
;#  return the unique result
;#
proc synUtils::sendTool2 { args } {
    variable suTrace
    variable nativeCmdResponse ""

    ;#puts "came to synUtils sendTool2 with args = $args "
    if { $ucliCore::nativeUcliMode } {
        set rm_arg1 1

        if { [regexp {^(\:[^:]+\:)(_.*)} [lindex $args 0] a0 a1 a2] } {
            if {$a1==":CBug:"} { set tg -cbug } else {set tg -tool}
            set args [concat $tg $a2 [lrange $args 1 end]]
        }

        if { $args!="" } {
            # when extending this list, also check synUtils::_format_args
            switch -exact  -- [ lindex $args 0 ] {
                -active    { ; }
                -cbug      { ; }
                -tool      { ; }
                -active_first { ; }
                -tool_first_cbug_auto { ; }
                -tool_first { ; }
                -cbug_first { ; }
                default     { set rm_arg1 0 }
            }
        }
        if { $rm_arg1 } { set args [lrange $args 1 end ] }
    }

    if { $suTrace } {
        puts "synUtils::sendTool2 arglen=[llength $args] '$args'"
    }

    set arglist  [eval synUtils::_format_args $args]
    set response ""

    if { $ucliCore::nativeUcliMode == 1 } {
        set argCount [ llength $arglist ]
        set newArgCount [ expr $argCount -1 ]
        set retVal [ setCurIclCmdArgCount $newArgCount ]
        for {set x 1} {$x < $argCount} {incr x} {
            set curArg [ lindex $arglist $x ]
            set retVal [ setCurIclCmdArg $curArg ]
        }
        if { $ucliCore::ucTraceICL } { synUtils::dumpIclDebug $arglist }
        if { [ catch { set response [ myExecCurIclCmd ] } err_msg ] } {
            puts $err_msg
        }
        if { $ucliCore::ucICLout } {
            for {set x 0} {$x < $argCount} {incr x} {
                set curArg [ lindex $arglist $x ]
                puts $ucliCore::ICL_chanOut "$curArg"
            }
            flush $ucliCore::ICL_chanOut
        }
    } else {
        set response [eval ucliCore::sendTool $arglist]
    }

    if { $suTrace } {
        puts "su::sendTool2 ($arglist): response = '$response'"
    }

    set retVal [synUtils::createUniqueRtn $response]

    return $retVal
}

;#
;#  Send an ICL2 command string to the tool and
;#  return the response string.
;#
proc synUtils::sendTool3 { args } {

    ;#puts "Came to synUtils sendTool3 with Args = $args"
    set arglist [eval synUtils::_format_args $args]

    set response ""

    if { $ucliCore::nativeUcliMode == 1 } {
        set rm_arg1 1

        if { [regexp {^(\:[^:]+\:)(_.*)} [lindex $args 0] a0 a1 a2] } {
            if {$a1==":CBug:"} { set tg -cbug } else {set tg -tool}
            set args [concat $tg $a2 [lrange $args 1 end]]
        }

        if { $args!="" } {
            # when extending this list, also check synUtils::_format_args
            switch -exact  -- [ lindex $args 0 ] {
                -active    { ; }
                -cbug      { ; }
                -tool      { ; }
                -active_first { ; }
                -tool_first_cbug_auto { ; }
                -tool_first { ; }
                -cbug_first { ; }
                default     { set rm_arg1 0 }
            }
        }
        if { $rm_arg1 } { set args [lrange $args 1 end ] }
        set argCount [ llength $args ]
        set iclArgs $args

        set arglist  [eval synUtils::_format_args $iclArgs]
        set argCount [ llength $iclArgs ]
        set retVal [ setCurIclCmdArgCount $argCount ]
        for {set x 0} {$x < $argCount} {incr x} {
            set curArg [ lindex $iclArgs $x ]
            set retVal [ setCurIclCmdArg $curArg ]
        }
        if { $ucliCore::ucTraceICL } { synUtils::dumpIclDebug $arglist }
        if { [ catch { set response [ myExecCurIclCmd ] } err_msg ] } {
            puts $err_msg
        }
        if { $ucliCore::ucICLout } {
            for {set x 0} {$x < $argCount} {incr x} {
                set curArg [ lindex $arglist $x ]
                puts $ucliCore::ICL_chanOut "$curArg"
            }
            flush $ucliCore::ICL_chanOut
        }
    } else {
        set response [eval ucliCore::sendTool $arglist]
    }
    return $response
}

;#
;#  unset the arrays containing response information
;#   (done so old array settings are not merged with new)
;#
proc synUtils::clearRtnArrays { } {
    variable Rtn
    variable State
    variable Code

    array unset Rtn
    array unset State
    array unset Code

    return
}


;#  Fill the return array with error
proc synUtils::_fillRtnArrayErrorEmpty {} {
    variable Rtn       ;# array names [ result State ]
    variable State     ;# array names [ status Code message info ]
    variable Code      ;# array names [ type label tool msg ]

    set State(status)  "error"
    set State(code)    {}
    set State(message) "No response was returned from the tool."
    set State(info)    {}

    set Rtn(result)    {}
    set Rtn(state)     [ array get State ]

    return
}


;#  create Unique return
proc synUtils::createUniqueRtn { response } {
    variable Rtn       ;# array names [ result State ]
    variable State     ;# array names [ status Code message info ]
    variable Code      ;# array names [ type label tool msg ]
    variable suTrace

    parseUniqueResponse $response

    set info ""
    set status ""
    set message ""

    # obtain the 'status'
    if { [info exists State(status)] } { set status $State(status) }

    # obtain the 'message'
    if { [info exists State(message)] } { set message $State(message) }

    if { [string equal -nocase $status "error"] } {
        if { [info exists Code(msg)] } {
            if { [string length $message] > 0 } {
                append message [string trim "; $Code(msg)"]
            } else {
                append message "$Code(msg)"
            }
        }
        return -code error $message
    }

    # Mare sure 'Rtn' exists ; May mean tool died
    if { ! [info exists Rtn(result)]} {
        clearRtnArrays          ;# clean out previous values
        set msg "Error processing result"
        return -code error $msg
    }

    set codeMsgLength [ string length $Code(msg) ]

    if { $codeMsgLength == 0 || [ string compare $Code(msg) " " ] == 0 } {
        return $Rtn(result)
    }
    if { [ string length $Rtn(result) ] == 0 } {
        return $Code(msg)
    }

    set retStr ""
    append retStr $Code(msg) "\n" $Rtn(result)
    return $retStr

    ;#return $Rtn(result)
}


;#  Given a Rtn' list as a set of name/value pairs
;#  parse the list into the three array structures
;#  return the 'result'
;# (only if 'status' is NOT error)
proc synUtils::getUniqueReturn { stateArray } {
    upvar $stateArray state

    # parse and load the three arrays - Rtn State Code
    foreach {i j} $stateArray { set Rtn($i) $j }
    foreach {i j} $Rtn(state) { set State($i) $j }
    foreach {i j} $State(code) { set Code($i) $j }

    if { [info exists State(status)] } { set status $State(status) }

    set msg ""
    if { [string match -nocase $status "error"] } {
        if { [ array names Code msg ] != "" } { set msg "$Code(msg); " }
        if { [ array names State message ] != "" } {
            append msg $State(message)
        }
        return [ error $msg "" error ]
    }

    # send back the 'State(status)' and 'Rtn(result)'
    set rtn "{$status} {$Rtn(result)}"
    return $rtn
}


;#  Is the State(status) == 'stop'
proc synUtils::isStopState {} {
    variable State
    variable suTrace

    if { [ string equal $State(status) "stop" ] } {
        if {$suTrace} {puts "su::parseStopResponse - found a 'stop'"}
        return 1
    }
    return 0
}


;#
;#  Parse an ICL 'stop' response
;#
proc synUtils::parseStopResponse { response } {
    variable Rtn
    variable State
    variable suTrace

    if {$suTrace} {puts "su::parseStopResponse - response is '$response'"}
    parseUniqueResponse $response

    ;#puts "su::parseStopResponse - response is '$response'"
    ;#puts "su::parseStopResponse - State is '[ array get State ]'"
    ;#puts "su::parseStopResponse - Rtn is '[ array get Rtn ]'"

    if { [ string equal [lindex [ array get State status ] 1 ] "stop" ] } {
        if { [ string equal $State(status) "stop" ] } {
            if {$suTrace} {puts "su::parseStopResponse - found a 'stop'"}
            return 1
        }
    }

    return 0
}

proc synUtils::wasErrorResponse {} {
    variable Rtn
    variable State
    variable suTrace

    if { [ string equal [lindex [ array get State status ] 1 ] "error" ] } {
        if { [ string equal $State(status) "error" ] } {
            return 1
        }
    }
    return 0
}

;#  Return one if 'error' response
;#         zero if 'ok'
proc synUtils::parseErrorResponse { response } {
    variable Rtn
    variable State
    variable suTrace

    parseUniqueResponse $response

    if { [ string equal [lindex [ array get State status ] 1 ] "error" ] } {
        if { [ string equal $State(status) "error" ] } {
            return 1
        }
    }

    return 0
}

proc synUtils::display_call_stack { args } {   ;# debugging routine
    puts "vvvvvvvvvvvvvvvvvvvvvvvvvvv"
    if { [llength $args] } {
        puts [join $args]
    }
    for {set i [::expr [info level] - 1]} {$i > 0} {incr i -1} {
        puts "$i [info level $i]"
    }
    puts "^^^^^^^^^^^^^^^^^^^^^^^^^^^"
}

;# debugging routine, display some/all vars in specified namespace
proc synUtils::display_vars { namespace { pattern "*" } } {
    if { ![string match {::*} $namespace] } {
        set namespace "::${namespace}"
    }
    if { ![string match {*::} $namespace] } {
        set namespace "${namespace}::"
    }
    foreach var [lsort [info vars ${namespace}${pattern}]] {
        if { [array exists $var] } {
            foreach name [lsort [array names $var]] {
                set vname [format "\$%s(%s)" $var $name]
                eval "set value $vname"
                puts "${var}($name)\t = $value"
            }
        } elseif { [info exists $var] } {
            set vname [format "\$%s" $var]
            eval "set value $vname"
            puts "$var\t = $value"
        }
    }
}

proc synUtils::parseErrorFinish { } {
    variable Rtn
    variable State
}

proc synUtils::getStopCode {} {
    variable StopCode
    return [array get StopCode]
}

proc synUtils::clearStopCode {} {
    variable StopCode
    set StopCode(type)  ""
    set StopCode(label) ""
}

proc synUtils::setTempStop {} {
    set synUtils::TempStop 1
}

proc synUtils::clearTempStop {} {
    set synUtils::TempStop 0
}

proc synUtils::isTempStop {} {
    variable TempStop
    variable StopCode
    if {$TempStop && $synUtils::StopCode(type) == "external_intr"} {
        return 1
    } else {
        return 0
    }
}

proc synUtils::caughtStopStatus {} {
    variable State
    variable Code
    variable suTrace
    variable StopCode
    if {[info commands resetInterruptCount] != ""} resetInterruptCount

    if {$suTrace} {
        puts "caughtStopStatus - Code is '[array get Code]'"
        foreach { key value } [array get Code] {
            puts "  Code($key) = $value"
        }
        puts "caughtStopStatus - State is '[array get State]'"
        foreach { key value } [array get State] {
            puts "  State($key) = $value"
        }
    }

    ;#
    ;# Save a copy of the code type and label.  The 'do' command will
    ;# need these later.  (We need a copy because the Code array may
    ;# be overwritten before 'do' gets a chance to use it.)
    ;#
    set StopCode(type)  $Code(type)
    set StopCode(label) $Code(label)

    if { $suTrace } { puts "su::caughtStopStatus - called; found a STOP " }
    if { [ string equal [array get Code type] "" ] } {
        if { $suTrace } { puts "su::caughtStopStatus - ERROR" }
        return -code error {}
    }

    # for MIXEDHDL and Scirocco do NOT make the active == current
    # for all others update 'current' env variables to match 'active'
    #  This should be changed to be done via a resource variable
    # CHANGE: vcs now acts line MX/Scirocco
    ;#        if { ! [isToolMXorSCIR ] } { synEnv::activeIsCurrent }

    # swith on code type and return
    switch -exact -- $Code(type) {
        step -
        next
        {
            set stopType "stepNext"
        }
        external_intr
        {
            set stopType "externIntr";
        }
        internal_intr
        {
            set stopType "internIntr";
        }
        cosim_intr
        {
            set stopType "cosimIntr";
        }
        watch
        {
            set stopType "watch";
        }
        finish
        {
            set stopType "finish";
        }
        nostop
        {
            set stopType "nostop";
        }
        vcbp
        {
            set stopType "vcbp";
        }
        default
        {
            # execute any registered event when the tool stops
            ;#_checkEventRegistry

            set stopType "nothing"
        }
    }

    set save::_stopReason $Code(type);
    if { $Code(type) == "watch" } {
        if { $Code(label) == 0 } {
            set save::_stopReason "run";
        } elseif {[watch::getEntryAttribute $Code(label) relative] != "" || [watch::getEntryAttribute $Code(label) absolute] != ""} {
            set save::_stopReason "watch_time";
        }
    }

    if { $suTrace } { puts "su::caughtStopStatus - type is '$stopType'" }
    if {$stat::on} {
        set id "<stopped in [senv activeDomain] by $stopType>"
        stat::begin $id
        stat::end   $id
    }

    return [synUtils::$stopType]
}


;#
;#  Cmds to execute when 'step' or 'next' triggered
;#
proc synUtils::stepNext {} {
    variable suTrace
    if {$suTrace} {puts "su::stepNext called" }

    catch { listing::showCurrentLocation } rtn

    _checkEventRegistry
    if { [synEnv::getValue state] != "terminated" } {
        synEnv::setValue state "stopped"   ;# change env(state) -> stopped
    }

    return $rtn
}


;#
;#  An external interrupt occured -- execute a set of commands
;#    (for example 'kill -s SIGINT(aka 2)', ctrl-C)
;#
proc synUtils::externIntr {} {
    variable StopCode
    if [info exists synopsys::env(hasZebu)] {
        set callbackList [synUtils::sendTool2 _icl_simxlzebu_swNotifierList]
        if {$callbackList != ""} {
            watch::_processZebuCallbacks $callbackList
        }
    }
    if !$::run::runkeep_status ucliCore::abortDoScriptsCheck
    return [interrupt]
}


;#
;#  An internal interrupt occured -- execute a set of commands
;#   (for example a '%stop' was reached
;#
proc synUtils::internIntr {} {
    return [interrupt]
}

;#
;#  An cosimulator interrupt occured -- execute a set of commands
;#   (for example Vera stopped the simulation)
;#
proc synUtils::cosimIntr {} {
    return [interrupt]
}

;#
;#  Cmds to execute when 'interrupt' triggered
;#    either internal or external
;#
proc synUtils::interrupt {} {
    variable Code
    variable suTrace

    if {$suTrace} {puts "su::interrupt called" }

    listing::printCurrentLocation
    _checkEventRegistry

    if { [synEnv::getValue state] != "terminated" } {
        ;# Note: use 'catch' to avoid the mysterious TCL error:
        ;# can't set "synopsys::env(state)": stopped
        if { [catch {synEnv::setValue state "stopped"}] } {
            synEnv::setValue state "stopped"
        }
    }
    return
}


;#
;#  Cmds to execute when 'watch' triggered
;#
proc synUtils::watch {} {
    variable Code
    variable suTrace

    if {$suTrace} {puts "su::watch called" }

    set id $Code(label)   ;# index of watch pt

    if { [synEnv::getValue state] != "terminated" } {
        synEnv::setValue state "stopped"   ;# change env(state) -> stopped
        set ucliGUI::state [synEnv::getValue state]
    }

    # Perform 'stop' actions, e.g. create checkpoint on breakpoint hit
    # or execute 'stop -command' TCL-code.
    set oldInsideStopActions [watch::getInsideStopActions] 
    watch::setInsideStopActions 1
    # msg is an output argument below.
    if {[catch "watch::stopActions $id msg" result]} {
        watch::setInsideStopActions $oldInsideStopActions
        return -code error $result
    }

    watch::setInsideStopActions $oldInsideStopActions
    if {$result} {
        return $msg         ;# don't stop ... continue simulation
    }

    _checkEventRegistry                 ;# execute registered cmds
    return $msg
}


;#
;#  Cmds to execute when 'finish' triggered
;#
proc synUtils::finish {} {
    variable suTrace
    if {$suTrace} {puts "su::finish called" }
    update idle

    catch { checkpoint::simFinished }

    ;# close tool communication fifos
    ucliCore::_stopService
}


;#
;#  Generic 'stop' catch other than 'step/next/interrupt/watch'
;#
proc synUtils::nothing {} {
    variable suTrace
    if {$suTrace} {puts "su::nothing called" }
}

;#
;#  'nostop' means data sent back from tool
;#
proc synUtils::nostop { resp result } {

    set id [lindex $resp 2]

    if { [string equal $id "simtime"] } {
        synEnv::setValue time $result
        if {[info exists synopsys::env(ptu)]} {incr synopsys::env(ptu)}

    } elseif { [string equal $id "flush"] } {
        synEnv::setValue flushed $result
        if {[info exists synopsys::env(flushcount)]} {incr synopsys::env(flushcount)}

    } elseif { [string equal $id "status"] } {
        synEnv::setValue status $result

    } elseif { [string equal $id "vcbp_out_of_scope"] } {
        watch::c_vcbp_update_out_of_scope $result
    }

}

;#
;#  VCBP: special case of value-change breakpoint
;#
proc synUtils::vcbp {} {
    variable suTrace
    if {$suTrace} {puts "su::vcbp called" }
    watch::c_vcbp_stopped_out_of_scope $synUtils::StopCode(label)
}

proc synUtils::buildErrorResponse { msg { tool "" } } {
    return "{{} {{error} {{} {} {$tool} {$msg}} {} {}}}"
}

proc synUtils::printIclBeginMarker { args } {
    if {$ucliCore::ucTraceICL < 4 } { return }
    set curLine "<b!@#%&>"
    ucliCore::_debugICL $curLine "ICL begin-marker"
}

proc synUtils::printIclEndMarker { args } {
    if {$ucliCore::ucTraceICL < 4 } { return }
    set curLine "<e!@#%&>"
    ucliCore::_debugICL $curLine "ICL end-marker"
}

proc synUtils::dumpIclResponse { args } {
    variable Rtn       ;# array names [ result State ]
    variable State     ;# array names [ status Code message info ]
    variable Code      ;# array names [ type label tool msg ]

    if {$ucliCore::ucTraceICL < 4 } { return }


    set curLine "<r!@#%&>"
    ucliCore::_debugICL $curLine "response begin-marker"
    set curLine [ synUtils::getStateStatus ]
    ucliCore::_debugICL $curLine "status"
    set curLine [ synUtils::getCodeType ]
    ucliCore::_debugICL $curLine "code.type"
    set curLine [ synUtils::getCodeLabel ]
    ucliCore::_debugICL $curLine "code.label"
    set curLine $Code(tool)
    ucliCore::_debugICL $curLine "code.tool"
    if { [ string equal $Code(msg) "" ] == 0 } {
        set curLine "<m!@#%&>"
        ucliCore::_debugICL $curLine "code.msg begin-marker"
        set codeMsgs $Code(msg)
        set codeMsgTexts [ split $codeMsgs "\n" ]
        for { set i 0 } { $i < [llength $codeMsgTexts] } { incr i } {
            set curLine [ lindex $codeMsgTexts $i ]
            ucliCore::_debugICL $curLine "code.msg text"
        }
        set curLine "<!m@#%&>"
        ucliCore::_debugICL $curLine "code.msg end-marker"
    }
    set resultTexts [ split $Rtn(result) "\n" ]
    for { set i 0 } { $i < [llength $resultTexts] } { incr i } {
        set curLine [ lindex $resultTexts $i ]
        ucliCore::_debugICL $curLine "result text"
    }
    set curLine "<!r@#%&>"
    ucliCore::_debugICL $curLine "response end-marker"
    set curLine "<e!@#%&>"
    ucliCore::_debugICL $curLine "ICL end-marker"
}

proc synUtils::do_response { tdresp tdinfo tdmsg tdresult tdmessage } {
    variable Rtn       ;# array names [ result State ]
    variable State     ;# array names [ status Code message info ]
    variable Code      ;# array names [ type label tool msg ]

    # revert ">" back.
    set tdresult [ string map {"\\062" ">"} $tdresult ]

    ;#puts "Came to do_response with : $tdresp, $tdinfo, $tdmsg, $tdresult, $tdmessage"

    if { 0 } {
        puts "response:  [list $tdresp]"
        puts "info:      $tdinfo"
        puts "msg:       $tdmsg"
        puts "message:   $tdmessage"
        puts "result:    $tdresult"
    }

    ;# A "nostop" response is processed and then discarded.
    ;# (there's no need to store it in the Rtn array)
    if { [string match "stop nostop *" $tdresp] } {
        synUtils::nostop $tdresp $tdresult
        set ucliCore::tool(nostop) 1
        if {$synUtils::comlog_on} {
        synUtils::comlog -print "<-- stop/nostop $tdresp $tdresult" }
        return ""
    }

    clearRtnArrays     ;# clean out previous values

    set Code(type)     [lindex $tdresp 1]
    set Code(label)    [lindex $tdresp 2]
    set Code(tool)     [lindex $tdresp 3]
    set Code(msg)      [string trim $tdmsg]

    set State(status)  [lindex $tdresp 0]
    set State(code)    [array get Code]
    set State(message) [string trim $tdmessage]
    set State(info)    [string trim $tdinfo]

    set Rtn(state)     [array get State]
    set Rtn(result)    $tdresult

    set ::tool::response "{{$Rtn(result)} {{$State(status)} {{$Code(type)} {$Code(label)} {$Code(tool)} {$Code(msg)}} {$State(message)} {$State(info)}}}"

    _updateGoRanState

    if {$ucliCore::nativeUcliMode == 1 && $ucliCore::ucTraceICL >= 4 } { synUtils::dumpIclResponse }

    if { $ucliCore::nativeUcliMode == 1 && [string equal "init" [synUtils::getCodeType]] &&
        ![string equal "stop" [synUtils::getStateStatus]] } {

        if { $synUtils::Code(tool) != "" } {
            set toolName $synUtils::Code(tool)
            synUtils::storeICL $toolName [synUtils::getResult]
        }

        ;# don't toggle tool(init) flag yet, wait for POST marker
        set ucliCore::tool(initseen) 1

        if { [synEnv::getValue state] != "terminated" } {
            synEnv::setValue state "stopped" ;# change env(state) -> stopped
        }
    }

    if { [string equal "init" [synUtils::getCodeType]] ||
        [string equal "stop" [synUtils::getStateStatus]] } {

        set synUtils::stopReasonValue [synUtils::getCodeType]

        if { $synUtils::stopReasonEnabled } {
            synEnv::setValue stopReason $synUtils::stopReasonValue
        }
    }

    if { [synUtils::hasError] && [synEnv::getValue state] != "terminated" } {
        catch {synEnv::setValue state "stopped"} ;# change env(state) -> stopped
    }

    return $::tool::response
}

;#
;# Enable or disable the code that inserts stopReason into the
;# public synopsys::env array.
;#
proc synUtils::stopReason { enable } {
    variable stopReasonEnabled
    variable stopReasonValue

    if { $enable == "enable" } {
        set stopReasonEnabled 1
        synEnv::setValue stopReason $stopReasonValue

    } elseif { $enable == "disable" } {
        set stopReasonEnabled 0
        synEnv::unsetValue stopReason

    } else {
        error "synUtils::stopReason: bad arg \"$enable\": must be enable or disable"
    }

    return
}

;#
;#  Parse an ICL response for a 'Unique' command
;#
proc synUtils::parseUniqueResponse { response } {
    variable Rtn
    variable suTrace

    if {$suTrace} { puts "su::pUR - response is '$response'" }

    if { [info exists ::tool::response] && $response == $::tool::response } {
        return [ array get Rtn ]       ;# no need to reparse
    }

    # empty response -- error
    if { [ string length $response ] == 0 } {
        if {$suTrace} { puts "su::parseUniqueResponse - illegal response"}
        return _fillRtnArrayErrorEmpty
    }

    clearRtnArrays          ;# clean out previous values
    _parseUnique $response  ;# parse the new
    if {$suTrace} {puts "su::parseUniqueResponse-Rtn is '[array get Rtn]'"}
    return [ array get Rtn ]
}



;#  Parse a 'Unique' response
proc synUtils::_parseUnique { resp } {
    variable Rtn       ;# array names [ result State ]
    variable State     ;# array names [ status Code message info ]
    variable Code      ;# array names [ type label tool msg ]
    variable suTrace

    set Rtn(result) ""
    set Rtn(state) ""
    if { [catch { llength $resp } ] } {
        # $resp is {{result} {status}}
        # unmatched open brace in 'result'
        set resp [string trim "$resp"]
        if { [string match "\{*" "$resp"] == 0 } {
            puts "ERROR parsing unique"
            return;
        }
        while { [string match "\{\{*\}" "$resp"] == 1} {
            set resp [string trim [string range "$resp" 1 end-1]]
        }
        if { [string match "*\}" "$resp"] == 1 } {
            # to find matched left-brace for 'status'
            set tmps "$resp"
            while { 1 } {
                set rst_end [string last "\} \{" "$tmps"]
                if {$rst_end == -1} {
                    puts "ERROR parsing unique"
                    return;
                } else {
                    set tmp_status [string range "$resp" [expr $rst_end+2] end]
                    if { ![catch { llength $tmp_status } tmpi] && $tmpi == 1} {
                        set Rtn(result) [ string range "$resp" 1 [expr $rst_end-1] ]
                        set Rtn(state)  [ _parseUState [ string range "$resp" [expr $rst_end+3] end-1 ]]
                        break;
                    } else {
                        set tmps [string range "$resp" 0 $rst_end]
                    }
                }
            }
        } else {
            set rst_end [string last "\} " "$resp"]
            if {$rst_end == -1} {
                puts "ERROR parsing unique"
                return;
            } else {
                set Rtn(result) [ string range "$resp" 1 [expr $rst_end-1] ]
                set Rtn(state)  [ _parseUState [ string range "$resp" [expr $rst_end+2] end ]]
            }
        }
    } else {
        # if 'resp' is a list of one - take off outside braces
        while { [ llength $resp ] == 1 } { set resp [ lindex $resp 0 ] }
        if { ! [ llength $resp ] == 2 } { puts "ERROR parsing unique"; return; }

        set Rtn(result) [ lindex $resp 0 ]
        set Rtn(state)  [ _parseUState [ lindex $resp 1 ] ]
    }

    if {$suTrace} {
        ;#puts "su::_parseUnique - Rtn(state) is '[array get Rtn ]'"
    }
    return
}

proc synUtils::clearResult {} {
    variable Rtn
    set Rtn(result)    {}
}

proc synUtils::getResult {} {
    variable Rtn

    set index [ lsearch [ array get Rtn result ] result ]
    if { $index >= 0 } {
        return [lindex [ array get Rtn result ] [incr index]]
    } else {
        return     ;# should NEVER happen
    }
}


;#  Obtain the 'state' portion of the response
;#    where State == { status code message info }
;#
proc synUtils::getState {} {
    variable State

    return [ array get State ]
}


;#  Obtain the 'code' portion of the response
;#   where Code == { type label tool msg }
;#
proc synUtils::getCode {} {
    variable Code

    return [ array get Code ]
}


;#  Obtain the 'state(status)' from the response
;#   one of 'ok stop error'
proc synUtils::getStateStatus {} {
    variable State

    if { [info exists State(status)] } { return $State(status) }
    return
}


;#  Obtain the 'Code(type)' from the response
;#   one of 'watch run internal_intr external_intr cosim_intr step next'
proc synUtils::getCodeType {} {
    variable Code

    if { [info exists Code(type)] } { return $Code(type) }
    return
}

proc synUtils::getCodeLabel {} {
    variable Code
    if { [info exists Code(label)] } { return $Code(label) }
    return
}


;#
;#  Verify if an error state exists in the 'State' array
;#   (means that the return status is 'error')
;#
proc synUtils::hasError {} {
    variable State

    set rtn 0
    if { [ array names State status ] != "" } {
        if { [string equal -nocase $State(status) "error"] } { set rtn 1 }
    }
    return $rtn
}


;#  Check for an 'error' return code.
;#  If error report problem using msg passed in PLUS tool error msg
proc synUtils::checkForError { msg } {

    # Test for error and return 0 if one exists
    if { [synUtils::hasError] } {
        if {$msg == ""} {
            return [ error \
                    [ synUtils::getErrorMsg ] "" error ]
        } else {
            return [ error \
                    [ concat "$msg; "\
                    [ synUtils::getErrorMsg ]] "" error ]
        }
    }
    return
}



;#  Get the error message associated with an 'error' status
proc synUtils::getErrorMsg {} {
    variable State
    variable Code

    set msg ""
    if { [ array names State message ] != "" && $State(message) != "" } {
        set msg $State(message)
    } elseif { [ array names Code msg ] != "" && $Code(msg) != "" } {
        set msg $Code(msg)
    }
    return $msg
}


;#
;#  Parse the 'state' portion of a response
;#  Namely, 'status code={type label tool msg} message info'
;#             1     2                            3     4
proc synUtils::_parseUState { stateList } {
    variable Rtn       ;# array names [ result State ]
    variable State     ;# array names [ status Code message info ]
    variable Code      ;# array names [ type label tool msg ]
    variable suTrace

    ;#if { $suTrace } { puts "sU:_parseUState - stateList is '$stateList'" }
    switch [llength $stateList] {
        1
        {
            set State(status) [lindex $stateList 0]
        }
        2
        {
            set State(status) [lindex $stateList 0]
            set State(code)   [lindex $stateList 1]
        }
        3
        {
            set State(status)   [lindex $stateList 0]
            set State(code)     [lindex $stateList 1]
            set State(message)  [lindex $stateList 2]
        }
        4
        {
            set State(status)   [lindex $stateList 0]
            set State(code)     [lindex $stateList 1]
            set State(message)  [lindex $stateList 2]
            set State(info)     [lindex $stateList 3]
        }
        default
        {
        }
    }
    ;# process the code into name/value pairs (if one exists)
    if { [llength [array get State code]] } {
        set State(code) [_parseUCode $State(code)]
    }

    if { $suTrace  } {
        puts "su:_parseUState - State contains '[array get State]'"
    }
    return [array get State]
}

proc synUtils::_parseUCode { codeList } {
    variable Rtn       ;# array names [ result State ]
    variable State     ;# array names [ status Code message info ]
    variable Code      ;# array names [ type label tool msg ]
    variable suTrace

    ;#if { $suTrace } { puts "sU:_parseUCode - codeList is '$codeList'" }
    switch [llength $codeList] {
        1
        {
            set Code(type)   [lindex $codeList 0]
        }
        2
        {
            set Code(type)   [lindex $codeList 0]
            set Code(label)  [lindex $codeList 1]
        }
        3
        {
            set Code(type)   [lindex $codeList 0]
            set Code(label)  [lindex $codeList 1]
            set Code(tool)   [lindex $codeList 2]
        }
        4
        {
            set Code(type)   [lindex $codeList 0]
            set Code(label)  [lindex $codeList 1]
            set Code(tool)   [lindex $codeList 2]
            set Code(msg)    [lindex $codeList 3]
        }
        default
        {
        }
    }
    if { $suTrace  } {
        puts "su:_parseUCode - Code contains '[array get Code]'"
    }

    _updateGoRanState

    return [array get Code]
}

proc synUtils::_updateGoRanState {} {
    variable go
    variable ran
    variable State     ;# array names [ status Code message info ]
    variable Code      ;# array names [ type label tool msg ]

    if { [info exists Code(type)] && [info exists State(status)] } {
        if { $go } {
            if { $Code(type) != "nostop" && $State(status) == "stop" } {
                setRan 1
            }
        } elseif { $Code(type)=="go" } {
            setGo 1
        }
    }
}

proc synUtils::setGo { value } {
    variable go
    set go $value
}

proc synUtils::setRan { value } {
    variable ran
    set ran $value
}

# -----------------------------------------------------------------

# -----------------------------------------------------------------
#  'Stop' Command Registration
# -----------------------------------------------------------------

;#
;#  Register an event to fire each time the simulator
;#  returns control to UCLI with a reason of 'stop'.
;#
proc synUtils::registerStopEvent { name cmd } {
    variable RegEvent

    ;#puts "su::registerStopEvent - name = '$name' cmd = '$cmd'"
    set RegEvent($name) $cmd
    return
}


proc synUtils::removeRegisterStopEvent { name } {
    variable RegEvent

    ;#puts "su::removeRegisterStopEvent - name = '$name' "
    array unset RegEvent $name
    return
}


;#  Identified that an error occured
proc synUtils::releaseVwaits {} {
}


;#  Turn debug trace messages ON/OFF
proc synUtils::_setTraceDebug { debug } {
    variable suTrace

    set suTrace $debug
    return
}

;# -----------------------------------------------------------------
;# Internal Routines
;# -----------------------------------------------------------------

;#
;#  Execute a command within the tool under the covers
;#   Purpose is to perform some operation with the tool
;#   that doesn't need to be reported back to customer.
;#
proc synUtils::_evalHiddenCmd { cmd } {
    variable suTrace

    ;#set suTrace 1
    if {$suTrace} {
    puts "su::_evalHiddenCmd - synEnv::getValue = [synEnv::getValue state]"}
    set rtn [eval $cmd]
    if {$suTrace} {
    puts "su::_evalHiddenCmd - after eval synEnv::getValue = [synEnv::getValue state]" }
    ;#set suTrace 0
    return $rtn
}


;#
;#  Execute any events that have been registered to be executed
;#  whenever the tool stops with a 'reason' of 'stop'
;#
proc synUtils::_checkEventRegistry {} {
    variable RegEvent
    variable suTrace

    ;#        set suTrace 1

    set element [array get RegEvent]
    if { $suTrace } { puts "element = '$element'" }

    foreach {name cmd} $element {
        if { $suTrace } { puts "name = '$name' cmd = '$cmd'" }
        if { [catch {_evalHiddenCmd $cmd } rtn] } {
            if {$suTrace} { puts "su::_cER - Tool ERROR: '$rtn'"}
        }
    }

    ;#        set suTrace 0
}


;#
;#  Force a flush of a particular file and type
;#    The ICL routine takes a 'filename' and 'type'
;#
proc synUtils::autoFlush { file type } {
    if { $ucliCore::nativeUcliMode == 1 } {
        ;#puts "Executing from synUtils autoFlush"
        set args _icl_dumpFlush
        append args " " $file " " $type
        set response [ myExecCurIclCmd $args ]
        if { $ucliCore::ucICLout } {
            puts $ucliCore::ICL_chanOut "$args"
            flush $ucliCore::ICL_chanOut
        }
    } else {
        set rtn [synUtils::sendTool2 _icl_dumpFlush $file $type]
    }
}


;#
;#  Obtain the directory path where tool executable lives
;#
proc synUtils::getToolDirPath {} {
    return [ucliCore::getToolInfo dirPath]
}


;#    ;#  Register commands and options
;#    proc synUtils::registerCmdOptions { nSpace cmd options } {
;#        variable cmds
;#        variable ICLcmds
;#    }


;#  Add (register) a new option to a command
;#    proc synUtils::registerNewCmdOption { cmd option } {
;#    }


;#
;#  Get the list of 'active' tools
;#  upon initialization the ICL associated with a tools is registered
;#  return the list of registered tools
;#
proc synUtils::getActiveTools { } {
    variable ICLSupported

    return [ array names ICLSupported ]
}


;#
;#  Test if the tool is VCS
;#    (used to determine if the active point is
;#      overlayed over the current point)
;#
proc synUtils::isToolVCS {} {
    variable ICLSupported

    # an initial response has not been processed yet
    if { ! [ info exists ICLSupported ] } { return 0 }

    # get the active tools in current simulation
    set tools [ array names ICLSupported ]

    foreach tool $tools {
        if { [ string match -nocase $tool "VCS"] } {
            return 1
        }
    }
    return 0
}


;#
;#  Test if the tool is <tool>
;#
proc synUtils::isTool { toolname } {
    variable ICLSupported

    # an initial response has not been processed yet
    if { ! [ info exists ICLSupported ] } { return 0 }

    # get the active tools in current simulation
    set tools [ array names ICLSupported ]

    foreach tool $tools {
        if { [ string match -nocase $tool $toolname] } {
            return 1
        }
    }
    return 0
}


;#
;#  Test if the tool is MIXEDHDL or Scirocco
;#    (used to determine if the active point is
;#      overlayed over the current point)
;#
proc synUtils::isToolMXorSCIR {} {
    variable ICLSupported

    # an initial response has not been processed yet
    if { ! [ info exists ICLSupported ] } { return 0 }

    # get the active tools in current simulation
    set tools [ array names ICLSupported ]

    foreach tool $tools {
        if { [ string match -nocase $tool "MIXEDHDL"] ||
            [ string match -nocase $tool "SCIROCCO"] } {
            return 1
        }
    }
    return 0
}


;#
;#  Look for a particular tool by name
;#
proc synUtils::isToolName { toolname } {
    variable ICLSupported

    # an initial response has not been processed yet
    if { ! [ info exists iCLSupported ] } { return 0 }

    # get the active tools in current simulation
    set tools [ array names ICLSupported ]

    foreach tool $tools {
        if { [ string match -nocase $tool $toolname] } { return 1 }
    }
    return 0
}


;#  Store away the ICL commands supported by each tool
proc synUtils::storeICL { tool iclRoutines } {
    variable ICLSupported
    variable suTrace

    if {[string length $tool] == 0} { set tool MASTER }
    if {([string length $iclRoutines]==0) && ( $tool=="MASTER")} { return }

    # append versus 'set' which would over write the previous
    append ICLSupported($tool) $iclRoutines

    if { $suTrace } {
        puts "su::storeICL - ICLSupported($tool) == '$ICLSupported($tool)'"
    }

    return
}

;#  Query if the ICL is supported by any of the tools registered
proc synUtils::isICLSupported { iclRoutine } {
    variable ICLSupported

    foreach tool [ array names ICLSupported ] {
        if {[lsearch $ICLSupported($tool) $iclRoutine] >= 0} { return 1}
    }
    return 0
}

;#  Query if the ICL is supported by CBug
proc synUtils::isICLSupportedByCBug { iclRoutine } {
    variable ICLSupported

    if { ![ucliCore::cbugActive] } { return 0}
    if {[lsearch $ICLSupported(CBug) $iclRoutine] >= 0} { return 1}
    return 0
}


# check if ICL is supported looking in command array
#  arguments: array label == iclTag
#             command ICL array
#  returns : 0 or 1
proc synUtils::checkSupported { iclTag iclArray } {
    upvar $iclArray _ICL

    set icl ""
    if { [info exists _ICL($iclTag)] } { set icl $_ICL($iclTag) }
    return [synUtils::isICLSupported $icl]
}


;#
;#  Return the list of tools registered in this session
;#  Exclude the 'MASTER' from the list
;#
proc synUtils::getRunningToolNames { } {
    variable ICLSupported
    variable suTrace

    # no tool's registered
    if { ! [info exists ICLSupported] } { return "" } ;# an empty list

    set tools [ array names ICLSupported ]
    # strip out 'MASTER'
    set idx [lsearch $tools MASTER]

    ;#  'MASTER' wasn't in list; should not ever happen
    if { $idx < 0 } { return "" }

    if { $idx == 0 } {  ;# 'MASTER' first element in list
        set toolnames [lrange $tools 1 end]
    } elseif { $idx == [expr [llength $tools] - 1] } {;# MASTER last element
        set toolnames [lrange $tools 0 end-1]
    } else { ;# MASTER somewhere in middle
        set toolnames [lrange $tools 0 [expr $idx - 1] ]
        set toolnames [concat $toolnames [lrange $tools [expr $idx + 1 ] end]]
    }

    if { $suTrace } { puts "tools running are: '$tools'" }

    return $toolnames
}


proc synUtils::_getToolAbrev { name } {
    variable toolName
}

#  Given an language abreviation return the full name
#  example: VER returns VERILOG
#  BUG:     given 'V' input 'VERILOG' is returned;
#           'V' is ambiguous, might be Verilog of Vhdl
proc synUtils::getLanguageLong { abrevName } {
    variable toolLanguage

    set language [ string toupper $abrevName ]
    foreach name [array names toolLanguage] {
        if {[synUtils::matches $toolLanguage($name) $language]} {
        return $toolLanguage($name) }
    }
    # did not find a match
    return "{}"
}



;#
;#  Return the primary language associated with a tool
;#
proc synUtils::getToolLanguage { tool } {
    variable toolName
    variable toolLanguage

    #  is the 'tool' passed in recognized?
    if { ! [info exists toolName($tool)] } { return "" }

    if { [ info exists toolLanguage($tool) ] } {
        return $toolLanguage($tool)
    }

    # no match found
    return ""
}


;#
;#  Given the active tools list the 'valid' languages
;#
proc synUtils::getValidLanguages {} {
    variable toolName      ;# list of active tools
    variable toolLanguage  ;# list of active tools

    set tools [ getActiveTools ]
    set knownLangs ""

    foreach { tool } $tools {
        set lang $toolLanguage($tool)
        if { [llength $lang] > 0} { append knownLangs "$lang "}
    }
    return $knownLangs
}


;#
;#  Verify if the 'language' passed in is recognized
;#
proc synUtils::isRecognizedLanguage { language } {
    variable toolLanguage

    set language [ string toupper $language ]
    foreach name [array names toolLanguage] {
        if {[synUtils::matches $toolLanguage($name) $language]} { return 1 }
    }
    ;#        if { [lsearch [array get toolLanguage] $lang] >= 0 } { return 1 }
    return 0
}


;#  Given the language identify the associating tool
proc synUtils::fromLangGetTool { language } {
    variable toolLanguage

    set language [string toupper $language]
    set index [lsearch [array get toolLanguage] $language]
    set tool [lindex [array get toolLanguage] [expr $index -1]]
    return $tool
}


;#  Match a pattern to a string;
;#  If two strings match return '1' else return '0'
;#  Used for parsing command options e.g. watch -a
;#  _match -add -a
proc synUtils::matches { pattern str } {

    set len [string length $str]
    ;# str has no  length ; can't match
    if { !$len } { return 0 }

    return [string equal -length $len $str $pattern]
}


#
# compose an error response
#
proc synUtils::composeErrorMessage { tool msg message} {
    set x3 [list {} {} $tool $message]
    set x2 [list "error" $x3 $msg {}]
    return [list {} $x2]
}


;# Support spaces in a time-spec value, eg:
;#   10ns           // one token
;#   10 ns          // two tokens
proc synUtils::check_for_trailing_unit { upVar upIdx upArgs } {
    upvar $upVar var
    upvar $upIdx idx
    upvar $upArgs args

    ;# make sure first token doesn't already have a unit spec
    if { ! [string match -nocase "*s" $var] } {
        set uspec [lindex $args [expr $idx + 1]]  ;# get next token
        switch -- [string tolower $uspec] {
            fs - ps - ns - us - ms - s {
                append var $uspec
                incr idx
            }
        }
    }
}


;# -----------------------------------------------------------------
;# NOT USED
;# -----------------------------------------------------------------
proc synUtils::returnError {} {
    variable Rtn
    variable State

    _fillRtnArrayErrorEmpty

    set code [lindex [array get State status] 1]

    ;#puts "su::returnError - about to return"
    return -code $code \
            -errorcode [ array get Code ] \
            -errorinfo [lindex [array names State message] 1] \
            $Rtn(result)
}


#  Called while parsing command options to check for illegal combinations
#  Scan the expected args looking for 'illegal' ones
#  where 'cmd' is the calling command (e.g. step, next, ..)
#        'key' is _Map entry key
#        'var' is  Var array in calling namespace
#        'map' is _Map array in calling namespace
proc synUtils::lookForExtras {cmd key var map} {
    upvar $var Var
    upvar $map _Map

    # from the '_Map' array get the legal cmd line combination
    set possArgs $_Map($key)

    set names [array names Var]
    foreach id $possArgs {
        set index [lsearch $names $id]
        set names [lreplace $names $index $index]
    }

    # if any remaining names then illegal combination
    if {[llength $names]} {
        set msg "Extra command options specified "
        foreach id $names {append msg "'\-[string tolower $id] $Var($id)' "}
        ;#append msg "\n[synopsys::help $cmd]"
        return -code error $msg
    }
    return
}

#  Check for too many of a particular type specified
#  for example '-rel 3 -abs 2' or '-change foo -posedge bar'
proc synUtils::checkForTooMany { var } {
    upvar $var Var

    set size [array size Var] 
    if { [info exists Var(Reverse)] } {
        # Allow '-reverse' with other options.
        set size [expr $size - 1]
    } elseif { [info exists Var(Keep)] } {
        incr size -1
    }

    # check that only one 'type' was given
    if {$size > 1} {
        set msg "Illegal usage; extra command options specified "
        foreach id [array names Var] {
            if [string equal $id Reverse] continue
            if [string equal $id Keep] continue
            append msg "'\-[string tolower $id]' "
        }
        return -code error $msg
    }
    return
}

proc synUtils::getCompFullPath {} {
    variable vcsCompFullPath
    variable vcsMxFlow
    if {$vcsMxFlow == 1} { return "" }
    if {$vcsCompFullPath != 0} { return $vcsCompFullPath }
    if { ![catch {synUtils::sendTool2 _icl_getCompFullPath} rst] } {
        set vcsCompFullPath $rst
        return $rst
    }
    return ""
}

proc synUtils::setSimvVerdiStatus { {newSt -1} {showRst ""} } {
    set rst [synUtils::sendTool2 _icl_setUcliVerdiStatus $newSt]
    if {[llength $watch::resultTagsForVerdiBP] && !$newSt} {
        # !$newSt means ucliNoVerdi (defined in DVE/Prod/NoGui/noGuiMain.h)
        # Reset watch::verdiHasOnbreak and watch::supportVerdiBP
        # after detaching from Verdi
        set watch::verdiHasOnbreak 0
        set watch::resultTagsForVerdiBP ""
    }
    if { $showRst == "-quiet" } { return "" }
    return $rst
}

# Search for a file in multiple locations:
# (1)  try pathname as is
# (2)  try <tool-dir>/pathname (this usually works for vcs files)
# (3)  try each config <search-dir>/pathname (if defined)
# (4)  try each config <search-dir>/filename (relative path is stripped off)
# (5)  strip off prefix "../" if any, e.g. try "x.c" instead of "../x.c"
#      This might be needed because VCS may compile within the csrc
#      directory, so "x.c" becomes "../x.c"
# Return filename (+ path) when found
#
proc synUtils::resolveSourceFilename { pathname } {

    if { $pathname == "" } { return "" }

    if { [file exists $pathname] } {
        return $pathname
    }

    if { [file pathtype $pathname] == "absolute" } {
        return $pathname     ;# no need to search further
    }

    ;# try tool's compilation directory + relative pathname
    if { [synUtils::getToolDirPath] != "" } {
        set path [file join [synUtils::getToolDirPath] $pathname]
        if { [file exists $path] } {
            return $path
        }
    }

    ;# try with vcs compile fullpath which is obtained from simv
    if { [synUtils::getCompFullPath] != "" } {
        set path [file join [synUtils::getCompFullPath] $pathname]
        if { [file exists $path] } {
            return $path
        }
    }

    set filename [file tail $pathname]  ;# strip relative part

    ;# try the config search directories
    if { [synopsys::config sourcedirs] != "" } {
        ;# first search using dir + relative pathname
        foreach dir [synopsys::config sourcedirs] {
            set path [file join $dir $pathname]
            if { [file exists $path] } {
                return $path
            }
        }
        ;# search again with dir + simple filename
        if { $filename != $pathname } {
            foreach dir [synopsys::config sourcedirs] {
                set path [file join $dir $filename]
                if { [file exists $path] } {
                    return $path
                }
            }
        }
    }

    ;# try with just simple filename
    if { [file exists $filename] } {
        return $filename
    }

    # not found: use filename passed in (doesn't make matters worse)
    return $pathname
}


#
# synUtils::getArch
#
# Return the architecture (linux, sparcOS5, hp32, ...) on which we are
# running. Cache value in intenral variable for faster access.
#
# This proc is updated to:
# (1) return the possible string getting from simv/env/DVE/[exec vcs -platform].
# (2) Set arch to the string if it is surely true.
#
# The useage of this proc for setting arch:
# (1) in noGuiUcliLoad.tcl or ucliLoadCci.tcl: set arch in the flow of "simv -ucli2Proc/-gui"
# (2) in proc ucliCore::tool_has_started: set arch as soon as simv is started, by sending _icl_getArchString.
#
# The useage of this proc for getting arch:
# (1) loading cbug: it must after simv executed, so the arch is ok.
# (2) ucliMsgReport/Warn: [exec vcs -platform] is ok for it. There's no need to get strict arch string.
#

proc synUtils::getArch {} {
    variable arch
    global ucliPlatform ;# from the internal arg -ucliplatform=<arch> in simv -ucli/-gui flow
    global platform     ;# set in noGuiUcliLoad.tcl or ucliLoadCci.tcl, [exec vcs -platform]

    if { [info exists arch] } {
        return $arch
    }
    if { [info exists ucliPlatform] } {
        set arch $ucliPlatform
        unset ucliPlatform
    } elseif { [ucliCore::isSimRunning] } {
        ;# If simv is running, set arch to the value obtained from simv
        set arch [synUtils::sendTool2 _icl_getArchString]
    } elseif { [info exists ::env(VCS_TARGET_ARCH)] } {
        set arch $::env(VCS_TARGET_ARCH)
    } elseif { [info exists platform] } {
        ;# it may not be correct, so do not set arch
        return $platform
    } elseif { [ catch { set value [exec vcs -platform] } ] && \
                [ catch { set value [exec vcs -platform -full64] } ] } {
        return -code error "Cannot determine architecture. Please check your VCS_HOME environment or set the VCS_TARGET_ARCH environment."
    } else { ;# return [exec vcs -platform] if there is no other way
        set arch $value
    }

    return $arch
}

#
# load fsdb tcl commands
#
proc synUtils::loadFSDBDumpCmd { args } {
    ;# use catch to check if the novas is loaded correctly.
    variable loadFsdbDone
    if { $loadFsdbDone } {
        return 0
    }
    if { $args != "" || [info exists ::env(VERDI_HOME)] || [info exists ::env(NOVAS_HOME)] } {
        set path ""
        if { $args != "" } {
            set path "$args/share/PLI/VCS"
        } elseif { [info exists ::env(VERDI_HOME)] } {
            set path "$::env(VERDI_HOME)/share/PLI/VCS"
        } else {
            set path "$::env(NOVAS_HOME)/share/PLI/VCS"
        }
        switch -glob -- [synUtils::getArch] {
            linux {
                set path "$path/LINUX"
            }
            amd64 -
            linux64 {
                set path "$path/LINUXAMD64"
            } 
            suse32 {
                set path "$path/SUSE32"
            }
            suse64 {
                set path "$path/SUSE64"
            }
            sparcOS5 {
                set path "$path/SOLARIS2"
            }
            sparc64 {
                set path "$path/SOL7"
            }
            aarch64 {
                set path "$path/aarch64"
            }
            default {
                set msg "the architecture is undetermined. Please check your VCS_HOME environment or set the VCS_TARGET_ARCH environment."
                return -code error [synUtils::ucliMsgReport UCLI-FSDB-LOAD-FAIL $msg]
            }
        }
        ;# add path to LD_LIBRARY_PATH
        if { ! [info exists ::env(LD_LIBRARY_PATH)] } {
            set ::env(LD_LIBRARY_PATH) ""
        }
        set old_ld_library_path $::env(LD_LIBRARY_PATH)
        set ::env(LD_LIBRARY_PATH) "$path:$::env(LD_LIBRARY_PATH)"
        set path "$path/libnovas.so"
        if { [catch {loaddl -simv $path LoadFSDBDumpCmd} res] } {
            set ::env(LD_LIBRARY_PATH) $old_ld_library_path
            return -code error [synUtils::ucliMsgReport UCLI-FSDB-LOAD-FAIL "load verdi library failed. $res"]
        }
        set res [LoadFSDBDumpCmd]
        set loadFsdbDone 1
        set ::env(LD_LIBRARY_PATH) $old_ld_library_path
        return 0
    }
    return -code error [synUtils::ucliMsgReport UCLI-FSDB-LOAD-FAIL "VERDI_HOME is not set."]
}

#
# synUtils::fname_is_mixed_C_HDL_domain
#
# Return 1 if the file name has an extension that is typically
# used in both C and HDL domain:
#     h
# Examples:
#    my_file.h   --> 1
#    my_file.cpp --> 0
#    my_file.vh  --> 0

proc synUtils::fname_is_mixed_C_HDL_domain { fname } {
    if { [regexp {\.(h)$} $fname all ext] } {
        return 1
    } else {
        return 0
    }
}

#
# synUtils::fname_is_C_domain
#
# Return 1 if the file name has an extension that is typically
# used in the C domain. Also return 1 is typically used in both
# HDL and C domain.
#     c|cc|C|cpp|cxx|h
# Examples:
#    my_file.h     --> 1
#    my_file.cpp   --> 1
#    my_file.vh    --> 0

proc synUtils::fname_is_C_domain { fname } {
    if { [regexp {\.(c|cc|C|cpp|cxx)$} $fname all ext] } {
        return 1
    } else {
        if {[synUtils::fname_is_mixed_C_HDL_domain $fname]} { return 1 }
        return 0
    }
}


#
# Give the UCLI command for a given IC command, if possible
# Return ICL command if UCLI is not known
#
proc synUtils::icl2ucli { iclCmd } {
    switch $iclCmd {
        _icl_save { return "synopsys::save" }
        default   { return $iclCmd }
    }
}



# -------------------------------------------------------------
#
# ICL communication and UCLI status log file
#
# See synUtils::_comlog_help for most information
#
# Internal variables:
# comlog_on 0       is comlog enabled?
# comlog_fp stdout  where to write comlog file
# comlog_last ""    store last string, used to skip same lines
# -------------------------------------------------------------

proc synUtils::comlog { args } {
    if {[llength $args]==0} {
        # no args: show if enabled or disable
        return $synUtils::comlog_on
    }
    set arg0 [lindex $args 0]
    set args [lrange $args 1 end]
    switch -exact -- $arg0 {
        -help { _comlog_help }
        -enable { return [_comlog_enable $args] }
        -disable {
            if {$synUtils::comlog_on} {
                if {$synUtils::comlog_fp!="stdout"} {
                    catch { close $synUtils::comlog_fp }
                }
                set synUtils::comlog_on 0
            }
            return
        }
        -print { return [_comlog_print $args] }
        default {
            return [error "Unknown option \"$arg0\". Try option -help to find out usage." "" error]
        }
    }
}

proc synUtils::_comlog_help {} {
    set msg ""
    append msg " comlog: ICL communication and UCLI status log file\n"
    append msg "\n"
    append msg " This feature creates a log file that shows the most important\n"
    append msg " ICL activity and UCLI/ICL status flags. It is supposed to be human readable\n"
    append msg " such that it can be used during debugging purposes to quickly see\n"
    append msg " what is going on. It is also intended for remote debugging when the user\n"
    append msg " sends back the log file after problems occured. The amount of information\n"
    append msg " inside this log file is a compromise between the ability to debug and\n"
    append msg " the size of the file. As a rule of thumb, two text lines are created\n"
    append msg " for each UCLI (ICL) command, so the log file does not grow too much.\n"
    append msg " The log file is flushed after each line.\n"
    append msg "\n"
    append msg " API:\n"
    append msg "  synUtils::comlog -enable \[<filename>\]\n"
    append msg "  synUtils::comlog -disable\n"
    append msg "  synUtils::comlog -print <msg>\n"
    append msg "  \n"
    append msg " Writing into the logfile is turned on/off with options\n"
    append msg " -enable/-disable. Default filename for -enable is\n"
    append msg " DVEfiles/communication.log (if directory DVEfiles exists and is\n"
    append msg " writeable) or communication.log. Existing files will be\n"
    append msg " overwritten. Enabling is allowed during any point in time.\n"
    append msg " Use option -print to print any arbitrary message.\n"
    append msg "\n"
    append msg " The comlog is not enabled by default.\n"

    puts $msg
}

#
# synUtils::_comlog_status_string
#
# internal procedure of comlog:
# get nicely formatted string showing internal status
#
proc synUtils::_comlog_status_string { {what ""} {prefix ""}} {
    if {$what=="header"} {
        set res ""
        append res "${prefix}\n"
        append res "${prefix}iclState                               blocking               \n"
        append res "${prefix}I tool active?                         I init                 \n"
        append res "${prefix}I I CBug active?                       I I init_cbug          \n"
        append res "${prefix}I I I                                  I I I                  \n"
        append res "${prefix}v v v                                  v v v                  \n"
        append res "${prefix} |   | ucliGUI  |synEnv |    ucliCore | ICL |what?              \n"
        append res "${prefix} |   |  state   | state | state  focus|flags|-->ICL send, <--response\n"
        append res "${prefix}-+---+----------+-------+-------------+-----|-----------------\n"
        #                    C|1 0|running   |running|cbugtool cbug|0 1 1|
        return $res;
    }
    set tool_active [expr [ucliCore::getToolPID] > 0]
    if {$what!=""} {
        # keep what as is
    } elseif {$ucliCore::tool(blocking) || $ucliCore::cur_icl_cmd!=""} {
        set what "--> $ucliCore::cur_icl_cmd"
    } else {
        set stat [synUtils::getStateStatus]
        set what "$stat/[synUtils::getCodeType]"
        if {$what=="/"} {
            set what ""
        } else {
            set x $ucliCore::tool(lastRespondingChannel)
            set what "<-- $x: $what"
            if {$stat=="stop"} {append what " at [synEnv::getValue time]"}
        }
    }
    return [format "%s%s|%d %d|%-10s|%-7s|%-8s %-4s|%s %s %s|%-60s" \
            $prefix \
            $ucliCore::iclState \
            $tool_active \
            [ucliCore::cbugActive] \
            $ucliGUI::state \
            [synEnv::getValue state] \
            $ucliCore::state \
            $ucliCore::focus \
            $ucliCore::tool(blocking) \
            $ucliCore::tool(init) \
            $ucliCore::tool(init_cbug) \
            $what
    ]
}

#
# synUtils::_comlog_status
#
# internal procedure of comlog:
# Return information about the UCLI/ICL status. Return value is an array:
#   element 0  did status change since last call?
#   element 1  status string
#   element 2  status string fit for printing : also contains time string,
#                may have a header and clips long lines
#
# If optional argument 'what' is specified, then $what is printed in the main
# filed. If not specified (or empty), then the field is filled automatically
# which is usually the current ICL command or its response status
#
proc synUtils::_comlog_status { {what ""} } {
    variable comlog_last

    set newstat [synUtils::_comlog_status_string $what]
    if {$newstat == $comlog_last} {
        return [list 0 $comlog_last ""]
    }
    set comlog_last $newstat
    set result ""
    append result "[clock format [clock seconds]]|"
    append result [string range $comlog_last 0 499]
    return [list 1 $comlog_last $result]
}

#
# synUtils::_comlog_print
#
# internal procedure of comlog:
# print one line showing status and message
#
proc synUtils::_comlog_print { {msg ""} } {
    if {! $synUtils::comlog_on} {return}
    puts $synUtils::comlog_fp [lindex [synUtils::_comlog_status $msg] 2]
    flush $synUtils::comlog_fp
}

#
# synUtils::_comlog_enable <fname>
#
# internal procedure of comlog:
# enable = start writing log file. Default file name
# is DVEfiles/communication.log (first choice) or
# communication.log (2nd choice).
#
proc synUtils::_comlog_enable { {fname "" } } {
    if {$synUtils::comlog_on} {catch {comlog -disable}}
    if {$fname == "stdout"} {
        set result stdout
    } else {
        set synUtils::comlog_on 0
        set def 0
        if {$fname==""} {
            set fname "DVEfiles/communication.log"
            set def 1
        }
        if { [catch { open $fname "w" } result] } {
            if {!$def} {return [ error $result "" error ]}
            set fname "communication.log"
            if { [catch { open $fname "w" } result] } {
                return [ error $result "" error ]
            }
        }
    }
    set synUtils::comlog_fp $result
    set synUtils::comlog_on 1
    puts $synUtils::comlog_fp [synUtils::_comlog_status_string header "[clock format [clock seconds]]|"]
}

proc synUtils::ucliMsgReport { errorCode args } {  ;#NOLINT[build/msgreport]
    variable msgReport
    if {$msgReport == 0} {
        set arch [synUtils::getArch]
        if { ! [info exists ::env(VCS_HOME)] } {
            return [ error "VCS_HOME must be set" "" error ]
        }
        set d [format "%s/%s" $::env(VCS_HOME) $arch]
        if { [llength $arch] > 0 && [file isdirectory $d] } {
            set msgReport [format "%s/%s/bin/vcsMsgReport" $::env(VCS_HOME) $arch]
        } else {
            set msgReport [format "%s/bin/vcsMsgReport" $::env(VCS_HOME)]
        }
    }
    if { ! [file executable $msgReport] } {
        return [ error "Can not execute msgReport at $msgReport" "" error ]
    }
    if { [ucliGUI::guiActive] } {
        set gui_mode 1
    } else {
        set gui_mode 0
    }
    set count [llength $args]
    for {set i 0} {$i < $count} {incr i} {
        set arg [lindex $args $i]
        if {[llength $arg] == 0} {
            set args  [lreplace $args $i $i null]
        }
        if { $gui_mode && ([string index $arg 0] == " " || [string index $arg 0] == "-")} {
            set arg " $arg"
            set args  [lreplace $args $i $i $arg]
        }
    }
    if { $gui_mode } {
        gui_msg_report -code $errorCode $args
    } else {
        set cmd "exec $msgReport $errorCode $args"
        eval $cmd
    }
}
proc synUtils::ucliMsgReportWarn { errorCode args } {  ;#VCSMSG_EXCLUDE
    variable msgReport
    if {$msgReport == 0} {
        set arch [synUtils::getArch]
        if { ! [info exists ::env(VCS_HOME)] } {
            return [ error "VCS_HOME must be set" "" error ]
        }
        set d [format "%s/%s" $::env(VCS_HOME) $arch]
        if { [llength $arch] > 0 && [file isdirectory $d] } {
            set msgReport [format "%s/%s/bin/vcsMsgReport" $::env(VCS_HOME) $arch]
        } else {
            set msgReport [format "%s/bin/vcsMsgReport" $::env(VCS_HOME)]
        }
    }
    if { ! [file executable $msgReport] } {
        return [ error "Can not execute msgReport at $msgReport" "" error ]
    }
    if { [ucliGUI::guiActive] } {
        set gui_mode 1
    } else {
        set gui_mode 0
    }
    if { $gui_mode } {
        gui_msg_report -code $errorCode $args
    } else {
        set cmd "exec $msgReport $errorCode $args"
        puts [eval $cmd]
    }
}
# Validates whether the cmd tro be run should be allowed now or not.
# string OK is returned from the procedure if the command is allowed to be run now.
proc synUtils::validateCmdToRun { args { opts "" } } {
    variable compileDebugSupport
    variable vcsMxFlow
    variable ucliSlaveMode
    variable dveInitPhase
    #puts "synUtils::validateCmdToRun command is '$args'. compileDebugSupport is '$compileDebugSupport'.\n"
    #puts "VCS MX FLOW = $vcsMxFlow"

    set cmp1 [string compare "runWithArg" $args]
    set cmpCmd [string compare "run" $args]
    set cmp2 $cmpCmd
    set finishCmd [string compare "finish" $args]
    set cmp3 $finishCmd
    set cmp4 [string compare "config" $args]
    set cmp5 [string compare "dumpAdd" $args]
    ;# allow callFsdbCmd in UCLI minimal mode for dump fsdb
    set cmp6 [string compare -length 11 "callFsdbCmd" $args]

    #puts "Cmp1 = $cmp1"
    #puts "Cmp2 = $cmp2"
    #puts "Cmp3 = $cmp3"
    #cd Loputs "Cmp4 = $cmp4"

    #puts "Came to validateCmdToRun with args = $args"
    #puts "compileDebugSupport = $compileDebugSupport"
    #puts "vcsMxFlow = $vcsMxFlow"
    #puts "Cmp1 = $cmp1"
    #puts "Cmp2 = $cmp2"
    #puts "Cmp3 = $cmp3"
    #puts "Cmp4 = $cmp4"
    #puts "Cmp5 = $cmp5"

    if {$compileDebugSupport == 0} {
        if {$vcsMxFlow == 1} {
            if {$cmp1 != 0 && $cmp2 != 0 && $cmp3 != 0 && $cmp4 != 0 && $cmp5 != 0 && $cmp6 != 0} {
                return -code error [synUtils::ucliMsgReport UCLI-117]
            }
        } elseif { $cmp2 != 0 && $cmp3 != 0 && $cmp5 != 0 && $cmp6 != 0} {
            return -code error [synUtils::ucliMsgReport UCLI-117]
        }
    }
    #if { $compileDebugSupport == 0 && $cmpCmd != 0 && $finishCmd != 0 } {
    #    return -code error [synUtils::ucliMsgReport UCLI-117]
    #}

    #puts "VALIDATION PASSED!!!!"

    #puts "came to validate : $args"

    if { $ucliSlaveMode } {
        if { $args == "save" || $args == "restore" || $args == "restart" } {
            return -code error [synUtils::ucliMsgReport UCLI-UNSUPP-CMD-SLAVE-MODE $args ]
        }
    }

    if { $ucli::ucliPrompt == "init% " } {
        if { $args == "save" || $args == "restore" ||
            $args == "force" || $args == "release" ||
            $args == "change" || $args == "call" || $args == "callFsdbCmd" ||
            $args == "memory" || ($args == "dump" && $dveInitPhase == 0) ||
            $args == "assertion" || $args == "coverage" || $args == "find_forces"} {
            return -code error [synUtils::ucliMsgReport UCLI-INVALID-CMD-SV-INIT $args ]
        }
    }

    if {[reverse::canRunCommand $args]==0} {
        return -code error [synUtils::ucliMsgReport UCLI-REV-RO $args]
    }

    if {[ucliCore::cbugActive] && [synEnv::hasFataled]} {
        if { ($args == "run" && $opts != "-reverse") ||
            ($args == "next" && $opts != "-reverse") ||
            ($args == "step" && $opts != "-reverse") ||
            $args == "call" ||
            $args == "continue" } {
            return -code error [synUtils::ucliMsgReport CBUG-NO-CMD-FATALED]
        }
    }

    if { $ucliCore::executedTclPli == 0 } {
        return "OK"
    }
    if { $args == "run" || $args == "runWithArg" || $args == "continue" || $args == "step" || $args == "next" || $args == "finish" } {
        return -code error [synUtils::ucliMsgReport UCLI-114 $args ]
    }
    if { $args == "call" } {
        return -code error [synUtils::ucliMsgReport UCLI-116 ]
    }
    if { !$cmp6 } {
        if { [synUtils::matches "on" [config::getEntry ckptfsdbcheck]] && [checkpoint::anyCheckpointCreated] } {
            return -code error [synUtils::ucliMsgReport UCLI-CHECKPOINT-FSDB]
        }
        ;# else return OK for fsdb*
    }
    if { $args == "checkpoint" } {
        return -code error [synUtils::ucliMsgReport UCLI-136 ]
    }
    return "OK"
}

#
# synUtils::file_is_internal fileName:
#   return 1 if the file is a VCS internal file,
#   meaning a file that should not be shown to the user
#
proc synUtils::file_is_internal { fileName } {
    if { $fileName == "__vcs_internal_sc_hdl_wrap__" } {
        return 1
    }
    return 0
}

# truncate output string if it is too long
proc synUtils::truncOutputToLimitSize { output lenLimit } {
    if { [string is integer -strict $lenLimit] && \
                $lenLimit > 0 && [string length $output] > $lenLimit } {
        set truncMsg " ...\[Output string too long and truncated\]"
        set truncPos [expr $lenLimit - 1 - [string length $truncMsg]]
        if { $truncPos >= 0 } {
            return "[string range $output 0 $truncPos]$truncMsg"
        } ;# else lenLimit is too small to show the truncMsg
    }
    return $output ;# return the original output
}

proc synUtils::ucliMsgReport4SimStopped { args } {
    array set stop [synUtils::getStopCode]
    if { $stop(type) == "finish" } {
        return  [synUtils::ucliMsgReport UCLI-018 "finished successfully" $args]
    } else {
        return  [synUtils::ucliMsgReport UCLI-018 "terminated due to an error" $args]
    }
}

proc synUtils::getNextArg { idx arglen argsList } {
    ;# there isn't another argument specified
    if { $arglen <= [expr $idx + 1] } { return -code error {} }

    incr idx;
    set element [lindex $argsList $idx]
    ;# return empty string if next arg starts with das '-'
    if { [string equal -length 1 "-" $element] } {return -code error {} }

    return $element
}

#
# uncomment the following lines to enable comlog by default
#
#namespace eval synUtils {
#    if {[catch {synUtils::comlog -enable} err ]} {
#       puts "WARNING: $err"
#    }
#}

proc mem_debug { args } {
    set target ""
    switch -regexp -- [lindex $args 0] {
        {^-(dump)} {
            if {[llength $args] != 2} {
                return "check number of arguments"
            }
            set target [lindex $args 0]
            set arglist [lrange $args 1 end]
            set rtn [synUtils::sendTool2 _icl_mem_debug  $target $arglist ]
        }
        default {
            set rtn [synUtils::sendTool2 _icl_mem_debug  $args ]
        }
    }
}

# ========================================
# Statistics over UCLI commands
# ========================================

package provide stat 1.0

namespace eval stat {
    variable on 0;
    variable filelog_on 0;
    variable filelog_fp 0;
    variable filelog_fp_status 0;
    variable indent_ctr  0;
    variable cid ""; # current ID
    variable cmds ;  # array {#num calls, sum time, start time, max time, max time args}
    array set cmds {}

}


#
# stat::report_processes
#   Report information about Unix processes involved in
#   this debug session:
#     * tool     : the simulator itself, e.g. simv
#     * DVE+UCLI : the UCLI Tcl layer (if simv -ucli2Proc)
#                  or UCL Tcl  + DVE  (if simv -gui)
#     * CBug1    : CBug harness controlling GDB (if CBug is attached)
#     * GDB      : GDB process (if CBug is attached)
#
#   Infos are obtained with Unix command 'ps' and returned as
#   a single string. This proc here does not print to stdout.
#
proc stat::report_processes {} {

    set pids {}
    set msg ""
    append msg "=== Status of Unix processes related to the debug session ===\n"

    if {[ucliGUI::guiActive]} {set dve "DVE+"} else {set dve ""}
    append msg "PID of ${dve}UCLI: [pid]\n"
    set pids [lappend pids [pid]]

    set pid_simv [ucliCore::getToolPID]
    if { $pid_simv <= 0 } {
        append msg "simulation is not running\n"
    } else {
        append msg "PID of simulation: $pid_simv\n"
        set pids [lappend pids $pid_simv]
    }

    if {[ucliCore::cbugActive]} {
        append msg "PID of CBug1: [ucliCore::getToolPID_CBUG]\n"
        set pids [lappend pids [ucliCore::getToolPID_CBUG]]
    }

    set pid [cbug::getPID_GDB]
    if {$pid > 0} {
        append msg "PID of GDB: $pid\n"
        set pids [lappend pids $pid]
    }

    if {[llength $pids] > 0} {
        set arch [synUtils::getArch]
        switch $arch {
            sparcOS5 -
            sparc64 { set res [exec /usr/bin/ps -o pid,user,etime,time,vsz,osz,comm -p $pids] }
            default { set res [exec ps -o pid,user,etime,cputime,vsz,sz,comm -p $pids] }
        }
        append msg "\n$res\n"
    }
    return $msg
}

#
# print exactly one line into a file
#
proc stat::filelog_print { {msg ""} } {
    if {! $stat::filelog_on} {return}
    puts $stat::filelog_fp $msg
    flush $stat::filelog_fp
}

#
# filelog_enable: start writing log file. Default file name
# is DVEfiles/profiling.log (first choice) or
# profiling.log (2nd choice).
# Kept as simple as possible
proc stat::filelog_enable { {fname "" } } {
    set stat::filelog_on 0
    set def 0
    if {! $stat::filelog_fp_status } {
        if {$fname==""} {
            set fname "DVEfiles/profiling.log"
            set def 1
        }
        if { [catch { open $fname "w" } result] } {
            if {!$def} {return [ error $result "" error ]}
            set fname "profiling.log"
            if { [catch { open $fname "w" } result] } {
                return [ error $result "" error ]
            }
        }
        set stat::filelog_fp $result
    }
    set stat::filelog_on 1
    set stat::filelog_fp_status 1
}

proc stat::begin { {id -} } {
    set indent_ws ""
    if {! $stat::on} { return }
    if {! [info exists stat::cmds($id)]} {
        set stat::cmds($id) [list 0 0 [clock clicks -millisec] 0]
    } else {
        set ctx $stat::cmds($id)
        set start [lindex $ctx 2]
        if {$start>0} {
            puts "WARNING, $id started again before completing"
        }
        set stat::cmds($id) [lreplace $ctx 2 2 [clock clicks -millisec]]
    }
    set stat::cid $id

    for {set x 0} {$x<$stat::indent_ctr} {incr x} {
        append indent_ws "  "
    }
    filelog_print "PROF B$indent_ws [clock format [clock seconds]] $id"
    set stat::indent_ctr [expr $stat::indent_ctr+1]
}

proc stat::end { {id -} {args {}}} {
    set indent_ws ""
    if {! $stat::on} { return }
    set now [clock clicks -millisec]
    if {$id=="-"} {set id $stat::cid; set stat::cid ""}
    if {! [info exists stat::cmds($id)]} {
        if {$stat::cid!=""} {
            set ctx $stat::cmds(-)
            set stat::cid ""
        } else {
            puts "WARNING, $id ends without earlier start"
            return
        }
    } else {
        set ctx $stat::cmds($id)
    }
    set num   [lindex $ctx 0]
    set sum   [lindex $ctx 1]
    set beg [lindex $ctx 2]
    set max [lindex $ctx 3]
    set m_args [lindex $ctx 4]
    set diff [expr $now - $beg]
    incr num 1
    incr sum $diff
    if {$diff > $max} {
        set max $diff
        set len [string length $args]
        if {$len>50} {
            set a0 [string range $args 0 30]
            set a1 [string range $args [expr $len-10] end]
            set m_args "$a0...$a1 ($len bytes)"
        } else {
            set m_args $args
        }
    }
    set stat::cmds($id) [list $num $sum 0 $max $m_args]

    set stat::indent_ctr [expr $stat::indent_ctr-1]
    for {set x 0} {$x<$stat::indent_ctr} {incr x} {
        append indent_ws "  "
    }

    filelog_print "PROF E$indent_ws delta elapsed $diff msec $id $m_args"
}

proc stat::_adapt_cmd_name { cmd } {
    set adapted_cmd ""
    if {$cmd=="config"} { append adapted_cmd "synopsys::" }
    append adapted_cmd $cmd
    return $adapted_cmd
}
#
# proc stat::_enter   (internal proc)
#   called by trace upon entry of traced cmd
#
proc stat::_enter { cmd_w_args op } {
    set cmd [lindex $cmd_w_args 0]
    set cmd [_adapt_cmd_name $cmd]
    if {[_skip_this_call $cmd $cmd_w_args]} {return}
    stat::begin $cmd
}

#
# proc stat::_leave   (internal proc)
#   called by trace upon exit of traced cmd
#
proc stat::_leave { cmd_w_args code result op } {
    set cmd [lindex $cmd_w_args 0]
    set cmd [_adapt_cmd_name $cmd]
    if {[_skip_this_call $cmd $cmd_w_args]} {return}
    stat::end $cmd [lrange $cmd_w_args 1 end]
}

#
# proc stat::_skip_this_call   (internal)
#   return 1 if this cmd+arg should not be profiled
#
proc stat::_skip_this_call { cmd cwargs } {
    switch $cmd {
        synopsys::watch {
            if {[llength $cwargs]==2 && [lindex $cwargs 1]=="-raw"} {
                return 1
            } else {
                return 0
            }
        }
        default { return 0 }
    }
}

#
# stat::_lremove   (internal)
#   remove $id from $listVariable
#
proc stat::_lremove {listVariable id} {
    upvar 1 $listVariable var
    set idx [lsearch -exact $var $id]
    set var [lreplace $var $idx $idx]
}

#
# stat::_list_of_ucli_cmds   (internal proc)
#   list of UCLI commands to profile
#
proc stat::_list_of_ucli_cmds {} {
    set cmds [info commands ::synopsys::*]

    # prune list
    stat::_lremove cmds "::synopsys::env"               ;# called too often by DVE
    stat::_lremove cmds "::synopsys::macro_is_running"  ;# irrelevant
    stat::_lremove cmds "::synopsys::cbug"              ;# attach is tracked directly
    stat::_lremove cmds "::synopsys::stop"              ;# redundant; tracked by watch
    stat::_lremove cmds "::synopsys::do"                ;# already tracked by individual UCLI-cmds

    return $cmds
}

#
# stat::set_callbacks   (internal proc)
#   called by 'stat on':  register traces on cmds to be profiled
#   called by 'stat off': remove traces
#
proc stat::set_callbacks { op } {
    switch $op {
        add {}
        remove {}
        default {
            return -code error "illegal argument '$op' for stat::set_callbacks"
        }
    }
    foreach cmd [stat::_list_of_ucli_cmds] {
        if {[catch {
                trace $op execution $cmd enter stat::_enter
                trace $op execution $cmd leave stat::_leave
            } err]} {
            puts "stat: $op callback for $cmd failed: $err"
        }
    }
}


# what: "icl", "ucli", "all", decided which elements to print
# header: print header or not
# sum:    print summary of printed elements

proc stat::report_ids {what header sum} {
    set message ""
    if {$header} {
        append message "\n"
        append message "======= Statistics of '$what' commands =========\n"
        append message "  num        time        time        time  \n"
        append message " calls      total    per call    max call          command                command args\n"
        append message "           (msec)      (msec)      (msec)                                 of max call \n"
        append message "------ ---------- ----------- ----------- ---------------------------- -------------------"
        puts $message
        filelog_print $message
    }
    set all_tot 0
    set all_num 0
    foreach {id ctx} [array get stat::cmds] {
        if { $id=="-" } {
            continue
        }
        set is_icl 0
        set is_int 0
        set is_ucli 0
        if {[string compare -length 4 $id "_icl"] == 0} {
            set kind "icl"
        } elseif {[string index $id 0] == "<"} {
            set kind "misc"
        } else {
            set kind "ucli"
        }

        if { $what != "all" } {
            if {$what!=$kind} {continue}
        }
        set num [lindex $ctx 0]
        set tot [lindex $ctx 1]
        set max [lindex $ctx 3]
        set m_args [lindex $ctx 4]
        if {$num>0} {set avg [expr $tot / $num]} else {set avg 0}
        incr all_num $num
        incr all_tot $tot
        puts [format "%6d %10d %10d %10d     %-27s %s" $num $tot $avg $max $id $m_args]
        filelog_print [format "%6d %10d %10d %10d     %-27s %s" $num $tot $avg $max $id $m_args]
    }
    if {$sum} {
        puts "Altogether, $all_num calls with [format "%6.2f" [expr $all_tot/1000.]] sec elapsed time"
        filelog_print "Altogether, $all_num calls with [format "%6.2f" [expr $all_tot/1000.]] sec elapsed time\n"
    }
}

proc stat::report {{what {}}} {
    switch $what {
        all {
            stat::report_ids all 1 1
        }
        default {
            stat::report_ids ucli 1 1
            stat::report_ids icl  1 1
            stat::report_ids misc 1 1
        }
    }
}

proc stat { cmd } {
    set msg "\n"
    switch $cmd {
        on  {
            if {! $stat::on } {
                stat::set_callbacks add
            }
            set stat::on 1
            catch {cbug::pconfig_add -exec statCBugMode1 "ucliCore::cbugMode cbug_profiling on"}
            puts "Collecting statistic data is enabled,"
            puts "print a summary with 'stat report' any time you want."
        }
        off {
            set stat::on 0
            stat::set_callbacks remove
            catch {cbug::pconfig_add -exec statCBugMode1 "ucliCore::cbugMode cbug_profiling off"}
            puts "Collecting statistic data is disabled,"
            puts "existing data is kept."
        }
        reset {
            if { $stat::filelog_on } {
                stat::filelog_print "PROF RESET [clock format [clock seconds]]"
            }
            if {[ucliCore::cbugActive] } {
                ucliCore::sendTool -cbug _icl_mode cbug_profiling reset
            }
            array unset stat::cmds
            array set stat::cmds {}
            puts "Statistic data has been reset to 0,"
            puts "collecting state is kept."
        }
        report {
            stat::report
            if {[ucliCore::cbugActive] } {
                ucliCore::sendTool -cbug _icl_mode cbug_profiling report
            }
            if { $stat::on } {
                append msg  [stat::report_processes ]
                puts "$msg"
                stat::filelog_print $msg
            }
            return
        }
        single_call_on  {
            set fn ""
            if {! $stat::on } {
                stat::set_callbacks add
            }
            set stat::on 1
            stat::filelog_enable $fn
            catch {cbug::pconfig_add -exec statCBugMode2 "ucliCore::cbugMode cbug_profiling single_call_on"}
            puts "Collecting statistic data and logging of individual commands is enabled."
            puts "The individual command data is printed in the file 'DVEfiles/dve_cbug.log' and"
            puts "in the file 'DVEfiles/profiling.log'."
        }
        single_call_off  {
            set stat::filelog_on 0
            ;#            stat::set_callbacks remove
            catch {cbug::pconfig_add -exec statCBugMode2 "ucliCore::cbugMode cbug_profiling single_call_off"}
            puts "Collecting statistic data is disabled for single call logging"
        }
        help {
            puts "Disclaimer: This is a Synopsys internal use only tool and is not intended for customers."
            puts "Commands that advance the simulation such as 'run', 'step', 'next' may give"
            puts "unpredictable timing results."
            puts "Profile API"
            puts "stat on              : Enables collecting of statistic data. If cbug is attached"
            puts "                       cbug/gdb related data is collected as well."
            puts "stat off             : Disables collecting of statistic data. If cbug is attached"
            puts "                       collection of cbug/gdb related data is disabled too."
            puts "stat reset           : All statistic data is reset to 0. Collection state is kept."
            puts "stat report          : Prints out collected statistic data."
            puts "stat single_call_on  : Enables logging of individual commands. The start and finish time"
            puts "                       of each command is printed into a log file. ICL/UCLI related commands"
            puts "                       are logged in file 'DVEfiles/profiling.log',  cbug related commands"
            puts "                       in file 'DVEfiles/dve_cbug.log' (if cbug logging is enabled)."
            puts "                       Also enables collecting statistic data, like command 'stat on'."
            puts "stat single_call_off : Disables logging of individual commands. Does not disable collecting"
            puts "                       of statistic data."
        }
        default {
            return -code error "unknown stat command '$cmd'"
        }
    }
}

namespace eval find_identifier {

    variable Var
    variable vcs_find_exec
    variable fsearch_db
    variable check_fsearch_db
    variable isInit 0
    variable vcs_find_args
    variable doubledash
    variable help
}


proc find_identifier::_init { } {
    set isInit 0
}

namespace eval find_identifier { _init }

proc find_identifier::_setup { } {
    variable isInit

    if { $find_identifier::isInit != 0 } { return }
    set toolPath [format "%s/%s" [ucliCore::getToolInfo dirPath] [ucliCore::getToolInfo exeName]]
    set find_identifier::check_fsearch_db [format "%s.daidir/debug_dump/fsearch/check_fsearch_db" $toolPath]
    if { [file executable $find_identifier::check_fsearch_db] } {
        exec $find_identifier::check_fsearch_db
    }
    set find_identifier::check_fsearch_db [format "%s.daidir/fsearch/check_fsearch_db" $toolPath]
    if { [file executable $find_identifier::check_fsearch_db] } {
        exec $find_identifier::check_fsearch_db
    }
    set find_identifier::fsearch_db [format "%s.daidir/debug_dump/fsearch/fsearch.db" $toolPath]
    if { ! [file isfile $find_identifier::fsearch_db] } {
        set find_identifier::fsearch_db [format "%s.daidir/fsearch/fsearch.db" $toolPath]
    }
    if { ! [file isfile $find_identifier::fsearch_db] } {
        return -code error [synUtils::ucliMsgReport UCLI-162 ]
    }

    set find_identifier::vcs_find_exec [format "%s/bin/vcsfind" $::env(VCS_HOME)]
    if { ! [file executable $find_identifier::vcs_find_exec] } {
        return -code error [synUtils::ucliMsgReport UCLI-163 ]
    }

    set isInit 1
}


proc find_identifier::_parseOptions { args } {
    variable vcs_find_args

    set argCount [ llength $args ]
    set find_identifier::vcs_find_args ""
    set find_identifier::doubledash 0
    set find_identifier::help 0

    for { set idx 0 } { $idx < $argCount } { incr idx } {
        set flag [lindex $args $idx]

        if { $flag == "--" } {
            set find_identifier::doubledash 1
        } elseif { $flag == "-h" || $flag == "-help" || $flag == "--help" } {
            set find_identifier::help 1
        }
        set find_identifier::vcs_find_args [format "%s %s" $find_identifier::vcs_find_args $flag]
    }
}

proc find_identifier::_call { } {
    if { $find_identifier::help == 1 } {
        set vcsfind_cmd [format "%s -u -H" $find_identifier::vcs_find_exec]
    } elseif { $find_identifier::doubledash == 0 } {
        set vcsfind_cmd [format "%s -f %s -u -r -p -- %s" $find_identifier::vcs_find_exec $find_identifier::fsearch_db $find_identifier::vcs_find_args]
    } else {
        set vcsfind_cmd [format "%s -f %s -u -r -p %s" $find_identifier::vcs_find_exec $find_identifier::fsearch_db $find_identifier::vcs_find_args]
    }
    set io [open "| $vcsfind_cmd 2>@stdout" r]
    return [read $io]
}

namespace eval synopsys {

    proc find_identifier { args } {
        find_identifier::_setup

        eval find_identifier::_parseOptions $args

        return [find_identifier::_call]
    }

}
