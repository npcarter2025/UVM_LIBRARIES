#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    synEnv.tcl
#    Summary: Synopsys UCLI Environment Array package
#             Utility routines used by a variety of packages
#             to manipulate the synopsys env array
#             For example:
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide synEnv 1.0

namespace eval synEnv {

    # package variables
    variable channel
    variable need_env_array_update 0
    variable followActiveScopeChanged 0
    variable disableActiveValueResponse 1

    variable envSetBegan 0

    # debug variables
    variable _seTrace 0
}


;#  'unset' an entry in the synopsys env array
proc synEnv::unsetValue { name } {

    if [ info exists synopsys::env($name) ] {
        array unset synopsys::env $name
    }
    return
}

proc synEnv::processAndSetValue { nameValPair } {
    variable envSetBegan
    set itemList $nameValPair
    set key [ lindex $itemList 0 ]
    set val [ join [ lrange $itemList 1 end ] " "]
    if { $key == "ucliSVInitPrompt" } {
        ucli::setUcliPrompt $val
    } else {
        set retVal [ synEnv::setValue $key $val ]
    }
    if { $envSetBegan == 0 && $ucliCore::ucTraceICL >= 4 } {
        set curLine "<n!@#%&>"
        ucliCore::_debugICL $curLine "senv begin-marker"
        set envSetBegan 1
    } elseif { $ucliCore::ucTraceICL >= 4 } {
        set envValPair [ join $nameValPair " " ]
        ucliCore::_debugICL $envValPair "name-value pair"
    }
}

proc synEnv::commitEnvValues { args } {
    variable envSetBegan
    ;# trigger callbacks waiting for simulation to stop
    ucliCore::icl_response_cb

    ;# may have new scope info ... update if necessary
    if { $config::FollowActiveScope == 1 } {
        synEnv::activeIsCurrent
    }
    if {$ucliCore::ucTraceICL >= 4 } {
        set curLine "<!n@#%&>"
        ucliCore::_debugICL $curLine "senv end-marker"
    }
    set envSetBegan 0
}

;#  Set a value in the synopsys env array
proc synEnv::setValue { name value } {
    variable need_env_array_update
    variable disableActiveValueResponse

    ;# turn on FollowActiveScope if it is set to "auto"
    ;# and "hasTB" is set to 1
    if { $config::FollowActiveScope == 0 &&
        $name == "hasTB"         &&
        $value == "1" &&
        [config followactivescope] == "auto" } {
        config::changeFollowActiveScope 1
    }
    if {$name == "needEnvUpdate"} {
        set need_env_array_update 1
        set disableActiveValueResponse [expr !($config::FollowActiveScope == 1 || [ucliGUI::guiActive]) ]
    } else {
        set synopsys::env($name) $value
    }
}

;#  Get a value in the synopsys env array
proc synEnv::getValue { name } {
    variable _seTrace

    if { [ucliGUI::isPostProcessMode] == 1 } {
        if { $_seTrace } { puts "synEnv::getValue $name PPscope = [ucliGUI::getPPScope]" }
        if { $name == "scope" } {
            return [ucliGUI::getPPScope]
        } elseif { $name == "thread" } {
            return "0"
        } elseif { $name == "frame" } {
            return "0"
        }
    }

    if { [info exists synopsys::env($name)] } {
        if { $_seTrace } { puts "synEnv::getValue $name = [synopsys::env $name]" }
        return [synopsys::env $name]
    }
    return ""
}
;#
;# Getting active env array values is a performance bottleneck. (activeLine,activeFile,activeScope ...)
;# This fix made one user script run in 8 minutes, rather than 2 hours. We always return activeValues
;# for step, next, however default is to not return active values for run command. Active values for
;# run are returned, when FollowActiveScopes == 1.
;#
;# The active values are not returned by run command when disableActiveValueResponse is true. They will be
;# updated when senv command is executed.
;# When disableActiveValueResponse is false, active values are always returned in run command response.
;# DisableActiveValueResponse state is maintained on tool side, to determine when active values are to
;# be returned in a response.
;#
proc synEnv::updateEnvArray {} {
    variable need_env_array_update
    variable disableActiveValueResponse
    if {$ucliCore::tool(blocking) || [ucliGUI::guiActive]} {
        return
    }
    if { $need_env_array_update } {
        set need_env_array_update 0
        if {[synUtils::getCodeType] != "finish"} {
            set disableActiveValueResponse [expr !($config::FollowActiveScope == 1) ]
            synUtils::sendTool2 _icl_env $disableActiveValueResponse
        }
    }
}
;# Update env state if FollowActiveScope has changed
proc synEnv::followActiveScopeEnvUpdate {args} {
    variable followActiveScopeChanged
    variable disableActiveValueResponse

    if { !$followActiveScopeChanged || [ucliGUI::guiActive]} {
        return
    }
    set followActiveScopeChanged 0
    set old $disableActiveValueResponse
    set disableActiveValueResponse [expr !($config::FollowActiveScope == 1 ) ]

    if { $old != $disableActiveValueResponse } {
        synUtils::sendTool2 _icl_env $disableActiveValueResponse state
    }
}
;#state of FollowActiveScope has changed.
proc synEnv::setEnvFollowUpdate {} {
    variable followActiveScopeChanged

    set followActiveScopeChanged 1
}
;# Special routine when start or restart.
proc  synEnv::followActiveScopeStart {} {
    variable followActiveScopeChanged
    variable disableActiveValueResponse
    if {$config::FollowActiveScope == 1 } {
        set followActiveScopeChanged 1
        set disableActiveValueResponse 1
    }

}


;#  Update 'current' array elements to be the same as 'active'
proc synEnv::activeIsCurrent {} {

    setValue file    [getValue activeFile]
    setValue line    [getValue activeLine]
    if {[getValue activeScope]!="<calling-C-domain>"} {
        if {[getValue activeScope] != ""} {
            setValue scope   [getValue activeScope]
        }
    }
    setValue frame   [getValue activeFrame]
    setValue thread  [getValue activeThread]

    return
}


;#  Clear active and current points
proc synEnv::clearActiveCurrent {} {
    # clear current point
    setValue file          ""
    setValue line          ""
    setValue scope         ""
    setValue frame         ""
    setValue thread        ""

    # clear active point
    setValue activeFile    ""
    setValue activeLine    ""
    setValue activeScope   ""
    setValue activeFrame   ""
    setValue activeThread  ""
    setValue activeDomain  ""
}

proc synEnv::clearActive {} {
    # clear active point
    setValue activeFile    ""
    setValue activeLine    ""
    setValue activeScope   ""
    #        setValue activeFrame   ""
    setValue activeThread  ""
    setValue activeDomain  ""
}

;#  Some environment settings should persist across save/restore
proc synEnv::save {} {
    return [array get synopsys::env scope]
}
proc synEnv::save1 {} {
    return [array get synopsys::env timePrecision]
}
proc synEnv::save2 {} {
    variable disableActiveValueResponse
    return $disableActiveValueResponse
}

proc synEnv::restore { args } {
    if { [info exists synopsys::env(scope)] == 0 || $ucliCore::nativeUcliMode == 1 } {
        array set synopsys::env $args
    }
}
proc synEnv::restore1 { args } {
    array set synopsys::env $args
}
proc synEnv::restore2 { args } {
    variable disableActiveValueResponse
    variable followActiveScopeChanged
    set disableActiveValueResponse $args
    set followActiveScopeChanged 0
}


;# -----------------------------------------------------------------
;#  Code no longer used below this point
;# -----------------------------------------------------------------
;#
;#  Open a file based on a specific synopsys::env array element
;#
proc synEnv::openFile { element name } {
    variable channel
    variable _seTrace

    # check that the element exists in array
    if [ info exists synopsys::env($element) ] {

        ;# does a file with this name already exist?
        if [ file exists $name ] {
        puts "file '$name' already exists -- overwrite file" }

        set fchan [_attemptOpen $name "w"]  ;# attempt of open file

        ;# store filename into 'env' array
        synEnv::setValue $element $name

        ;# store away the channel associated with 'element'
        set channel($element) $fchan

        return $fchan
    }
    return 0
}


;#
;#  Attempt to open a file
;#   return channel on success; 'error' on failure
;#
proc synEnv::_attemptOpen { name attributes } {
    variable _seTrace

    set errorCode ""
    if { [catch { set chan [open $name $attributes] } result] } {
        # failed to open file correctly
        set myStr [lindex $errorCode 2]
        set errStr [ join $myStr " "]
        if {$_seTrace} {
            puts "se::openFile - failed to open logfile '$file'"
            puts "se::openFile - catch-result was '$result'"
        }
        return -code error [synUtils::ucliMsgReport UCLI-085 $file $errStr "senv"]
    }
    if {$_seTrace} {
        puts "se::openFile - successfully opened file '$name'"
        puts "             - return with channel '$chan'"
    }
    return $chan
}


proc synEnv::getFileChannel { element } {
    variable channel
    variable _seTrace

    if [ info exists channel($element) ] {
        return $channel($element)
    } else {
        if {$_seTrace} {
        puts "se::getFileChannel - unable to get channel for '$element'"}
        return 0
    }
}


;#  Return the channel for 'env(logFilename)' element
proc synEnv::getLogChannel {} {
    return [synEnv::getFileChannel logFilename]
}


#
# synEnv::hasFataled
#
# Return 1 if we know sure that the simulation has previously fataled
# (aka crashed, core dumped). Note that we can detect this only if CBug
# was attached at the time when the crash happened and was not detached
# since then. Return 0 in all other cases.
#
proc synEnv::hasFataled {} {
    set val [getValue hasFataled]
    if {$val==1} {
        return 1
    } else { ;# could be an empty string if not defined so far
        return 0
    }
}


# Return 1 when simulation is in "finished" state.
proc synEnv::isFinished {} {
    set finished [synUtils::sendTool -active "_icl_reverseDebug -simulation_finished"]
    return $finished
}


#-----------------------------------------------------------------
#  Man/help for 'senv'
#-----------------------------------------------------------------

helpdoc set {synopsys::env} {
    brief { Display one or all synopsys::env array elements }
    usage {
        senv [name]
            where 'name' is a synopsys environment entry
    }
    examples {
        cmd% senv
        activeFile: source/buf.v
        activeFrame:
        activeLine: 7
        activeScope: test.i1.glitchy_buf2
        activeThread:
        file: source/monitor.v
        frame:
        fsdbFilename:
        inputFilename:
        keyFilename:
        line: 24
        logFilename:
        scope: test.i1
        state: stopped
        thread:
        time: 4
        timePrecision: 100 ps
        vcdFilename:
        vpdFilename:
        cmd% senv scope         ;# get current scope
        test.i1
        cmd% senv activeScope   ;# get active scope
        test.i1.glitchy_buf2
        cmd% senv time          ;# get global simulation time
        4
        cmd% senv timePrecision ;# get design time precision
        100 ps
    }
}
