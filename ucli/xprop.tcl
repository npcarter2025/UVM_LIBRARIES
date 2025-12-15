#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    xprop.tcl
#    Summary: Synopsys xprop package
#             Routines associated with the runtime query and control of xprop merge modes
#             For example:
#                    xprop {-is_active [inst_name] | -merge_mode  {vmerge|tmerge|xmerge|xprop} }
#
#    NOTE: runtime set or query xprop merge modes
#
#    Author: Saurin Shroff

package require Tcl 8.3

package provide xprop 1.0


;#
;#  Extend the 'synopsys' package to support 'xprop'
;#
namespace eval synopsys {

    proc xprop { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "xprop" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::xprop]
        }

        set argCount [ llength $args ]
        if { $argCount < 1 } {
            return -code error [synUtils::ucliMsgReport UCLI-080 one xprop xprop]
        }
        if { $argCount > 2 } {
            return -code error [synUtils::ucliMsgReport UCLI-052 xprop $argCount "2 or less"]
        }

        ## parse the command line
        set arg0 [ lindex $args 0]
        set isQuery 0
        set isMergeMode 0
        set queryInst "none"
        set mergeMode "invalid"

        if { [synUtils::matches "-is_active" $arg0] } {
            set isQuery 1
            if { $argCount == 2} {
                set queryInst [lindex $args 1]
            }
        } elseif { [synUtils::matches "-merge_mode" $arg0] } {
            set isMergeMode 1
            if { $argCount != 2} {
                return -code error [synUtils::ucliMsgReport UCLI-021 xprop xprop]
            }
            set mergeMode [lindex $args 1]
            if {($mergeMode != "vmerge") && ($mergeMode != "tmerge") &&
                ($mergeMode != "xmerge") && ($mergeMode != "xprop") } {
                return -code error [synUtils::ucliMsgReport UCLI-063 xprop xprop]
            }
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-063 xprop xprop]
        }

        set scope  [ synEnv::getValue scope ]
        set frame  [ synEnv::getValue frame ]
        set thread [ synEnv::getValue thread ]

        set rtn [ synUtils::sendTool2 _icl_xprop $isQuery $queryInst $isMergeMode $mergeMode $scope $frame $thread]
    }
}


;# -----------------------------------------------------------
;#  Xprop namespace
;# -----------------------------------------------------------

namespace eval xprop {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { xprop    _icl_xprop }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  Xprop initialization routines
;# -----------------------------------------------------------

proc xprop::_init { } { }
namespace eval xprop { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Xprop procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'xprop'
;#-------------------------------------------------------------------

helpdoc set {synopsys::xprop} {
    brief    [xprop::_manXpropText]
    usage    [xprop::_manXpropBase]
    options  { subst }
}

;#  Callable from outside
;#  usage: xprop::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc xprop::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manXpropText ] }
        info { append msg [_manXpropInfo ] }
        default { append msg [_manXpropInfo] }
    }
    return $msg
}

proc xprop::_manXpropText { } {
    return "Set or query xprop merge mode"
}

;#
;#  Return the valid options for the command '-info'
;#
proc xprop::_manXpropInfo { } {
    set msg "xprop\t\t"
    append msg "[_manXpropText]\n"
    append msg "usage:\n"
    append msg "[_manXpropBase]\n"
    return [string trim $msg]
}

proc xprop::_manXpropBase { } {
    variable _ICL

    set msg "      xprop -is_active \[inst_name\] | -merge_mode  {vmerge|tmerge|xmerge|xprop}"
    return $msg
}
