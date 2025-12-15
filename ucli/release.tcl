#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    release.tcl
#    Summary: Synopsys release package
#             Routines associated with releasing value(s) on signal/variable
#             For example:
#                    release  <nid>
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide release 1.0


;#
;#  Extend the 'synopsys' package to support 'release'
;#
namespace eval synopsys {

    ;#
    ;# Release net or register from the value assigned previously
    ;#  using a 'force' command
    ;#
    proc release { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "release" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        if [synUtils::matches "-help" $args] {
            return [help synopsys::release]
        }

        set arglen [llength $args]
        if { $arglen != 1 } {
            return -code error [synUtils::ucliMsgReport UCLI-052 release $arglen 1]
        }

        set name [string trimleft [lindex $args 0]]
        register::preExists "synopsys::release" $name

        set scope  [ synEnv::getValue scope ]
        set frame  [ synEnv::getValue frame ]
        set thread [ synEnv::getValue thread ]
        set tclFileName [synopsys::status file]                                                                                                                                                          
        set tclLineInfo [synopsys::status line]

        set iclRtn [ synUtils::sendTool2 _icl_valueRelease \
                $name $scope $frame $thread $tclFileName $tclLineInfo]

        register::postExists "synopsys::release" $iclRtn $name

        if { [synUtils::getCodeType] == "watch"} {
            set id [synUtils::getCodeLabel]   ;# index of watch pt
            if { [watch::isKindContinue $id] && \
                        [watch::getEntryAttribute $id quiet] == ""} {
                synUtils::caughtStopStatus
            } else {
                if { $iclRtn != "" } { append iclRtn "\n" }
                append iclRtn [synUtils::caughtStopStatus]
            }
        }

        return $iclRtn
    }
}


;# -----------------------------------------------------------
;#  Release namespace
;# -----------------------------------------------------------

namespace eval release {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { release    _icl_valueRelease }

    # debug variables
    variable _fTrace 0
}

;# -----------------------------------------------------------
;#  Release initialization routines
;# -----------------------------------------------------------
proc release::_init { } { }

namespace eval release { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Release procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'release'
;#-------------------------------------------------------------------

helpdoc set {synopsys::release} {
    brief    [release::_manReleaseText]
    usage    [release::_manReleaseBase]
    examples [release::_manReleaseExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: release::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' gives example usage
proc release::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manReleaseText ] }
        info { append msg [_manReleaseInfo ] }
        full { append msg [_manReleaseFull ] }
        examples { append msg [_manReleaseExamples ] }
        default { append msg [_manReleaseInfo] }
    }
    return $msg
}

proc release::_manReleaseText { } {
    return "Release a variable from the value assigned using 'force'"
}

;#
;#  Return the valid options for the command '-info'
;#
proc release::_manReleaseInfo { } {
    set msg "[_manReleaseText]\n"
    append msg "usage: \n"
    append msg "[_manReleaseBase]\n"
    return [string trim $msg]
}

proc release::_manReleaseBase { } {
    variable _ICL

    if { ! [synUtils::checkSupported release _ICL] } { return }
    set    msg "    release <nid>\n"
    append msg "        where 'nid' is a nested identifier (hierarchical path name)\n"
    return $msg
}


;#
;#  Full help for release (help -full release)
;#
proc release::_manReleaseFull {} {
    set msg "[_manReleaseInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manReleaseExamples]"
    return $msg
}


;#
;#  Release examples
;#
proc release::_manReleaseExamples {} {
    variable _ICL

    if { ! [synUtils::checkSupported release _ICL] } { return }

    set prompt [help::getPrompt]

    append msg "$prompt" "release clock \n"
    append msg "\n"
    append msg "$prompt" "release top.i1.w \n"
    append msg "\n"

    return $msg
}
