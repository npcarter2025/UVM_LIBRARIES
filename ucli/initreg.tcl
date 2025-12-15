#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    initreg.tcl
#    Summary: Synopsys initreg fileName
#             usage:
#                 synopsys::initreg fileName
#
#    Author: Alok Sinha

package require Tcl 8.3

package provide initreg 1.0

;#
;#  Extend the 'synopsys' package to support 'initreg'
;#
namespace eval synopsys {

    proc initreg { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "initreg" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        ;# fix for wrapper in DVE/auxx/gui/dve/ucliLoad.tcl
        if { [llength $args] == 1 } {
            set args [lindex $args 0]
        }

        if { [llength $args] != 1 } {
            return -code error [synUtils::ucliMsgReport UCLI-062 initreg]
        }
        if { [regexp {^-.*} $args] } {
            #return [initreg::help $args]
            return [help synopsys::initreg]
        }
        set retVal [initreg::safeInitregPlace $initreg::_stopReason]
        if {$retVal != ""} {
            return -code error $retVal;
        }

        set fileName $args

        register::preExists "synopsys::initreg" [list $args]
        set rtn [synUtils::sendTool _icl_initreg $fileName]
        register::postExists "synopsys::initreg" $rtn [list $args]
        return $rtn
    }
}


;# -----------------------------------------------------------
;#  Initreg namespace
;# -----------------------------------------------------------

namespace eval initreg {

    variable _ICL         ;# store ICL with command options

    # Fill ICL supported
    array set _ICL { initreg _icl_initreg }

    # debug variables
    variable _cTrace 0
    # flag indicate that hit a break point
    variable _stopReason "";
}

;# ----------------------------------------------------------
;# Initreg check routins
;# ----------------------------------------------------------
proc initreg::safeInitregPlace {stopReason} {
    switch -exact -- $stopReason {
        watch 
        {
            return [synUtils::ucliMsgReport UCLI-123];
        }
    }
    return "";
}

;# -----------------------------------------------------------
;#  Initreg initialization routines
;# -----------------------------------------------------------
proc initreg::_init { } {
}

namespace eval initreg { _init }   ;# force initial settings



;#
;#  Format the output
;#
proc initreg::_formatOutput { iclRtn } {

    # check for error and return 'nice' message
    ;#        if {$iclRtn==""} { return [list $iclRtn] }

    return $iclRtn
}

;#-------------------------------------------------------------------
;#  Man/help for 'memory'
;#-------------------------------------------------------------------

helpdoc set {synopsys::initreg} {
    brief    [initreg::_manInitregText]
    usage    [initreg::_manInitregUsage]
    examples [initreg::_manInitregExamples]
    options  { subst }
}


;#  Callable from outside
;#  usage: initreg::help [text|info|full|example]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' display examples
proc initreg::help { {type text} } {
    variable _ICL
    set msg ""
    # return if 'initreg' not registered
    ;# if { ! [synUtils::checkSupported initreg _ICL] } { return }

    switch -glob -- $type {
        text { append msg  [_manInitregText ] }
        info { append msg [_manInitregInfo ] }
        full { append msg [_manInitregFull ] }
        example { append msg [_manInitregExamples ] }
        default { append msg [_manInitregInfo] }
    }
    return $msg
}

proc initreg::_manInitregText { } {
    return "Initialize Register/Memory based on a configuration file"
}

;#
;#  Return the valid options for the command '-info'
;#
proc initreg::_manInitregInfo { } {
    set msg "[_manInitregText]\n"
    append msg "usage: \n"
    append msg "[_manInitregUsage]\n"
    return [string trim $msg]
}

proc initreg::_manInitregUsage { } {
    append msg "    initreg <file>\n"
    return [string trimright $msg]
}


;#
;#  Full help for initreg (help -full initreg)
;#
proc initreg::_manInitregFull {} {
    set msg "[_manInitregInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manInitregExamples]"
    return $msg
}

;#
;#  Initreg examples
;#
proc initreg::_manInitregExamples {} {

    set prompt [help::getPrompt]

    append msg "$prompt" "initreg config.txt\n"

    return $msg
}
