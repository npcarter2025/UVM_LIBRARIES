#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    expr.tcl
#    Summary: Synopsys expr package
#             Routines associated with evaluatng an expression for a variable
#             usage:
#                 synopsys::sexpr <nid> [-radix <radix>]
#             For example:
#                 synopsys::sexpr foo
#                 synopsys::sexpr foo -radix [binary | octal | hex | decimal | symbolic]
#                 synopsys::sexpr foo+bar
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide expr 1.0

;#
;#  Extend the 'synopsys' package to support 'sexpr'
;#
namespace eval synopsys {

    proc sexpr { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "sexpr" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        ;# remove attemp to call Tcl expr (for now -- until performance numbers calc
        ;#            # Try Tcl 'expr'; return result if successful
        ;#            if { ! [ catch {::expr $args} result] } {
        ;#                ;#puts "CATCH failed! - result is '$result'"
        ;#                return $result
        ;#            }


        #  Ensure that a <nid> was specified
        if { $args == "" } {
            ;#At least one argument expected to 'sexpr'
            return -code error [synUtils::ucliMsgReport UCLI-080 one sexpr sexpr]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::sexpr]
        }

        register::preExists "synopsys::sexpr" [list $args]

        # parse command and options
        eval expr::_parseOptions $args

        # send ICL to the tool and get a tool response
        if {[catch {config::getEntry uclisexprretvalue} cfgSexprRet] == 1} {
            set cfgSexprRet "on"
        }
        if { $cfgSexprRet != "off" } {
            set iclRtn [ expr::_issueICL ]
        } else {
            catch { expr::_issueICL } iclRtn
        }

        register::postExists "synopsys::sexpr" $iclRtn [list $args]

        # format output
        return [ expr::_formatOutput $iclRtn ]
    }

}  ;# end of namespace


;# -----------------------------------------------------------
;#  Expr namespace
;# -----------------------------------------------------------

namespace eval expr {

    variable Var          ;# array containing args from cmd line
    variable Radix        ;# array containing valid radix
    variable _ICL         ;# store ICL with command options

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                sexpr      _icl_evaluate \
            }

    set Radix { binary decimal octal hexadecimal | symbolic }

    # debug variables
    variable _evTrace    0

}


;# -----------------------------------------------------------
;#  Expr procedures
;# -----------------------------------------------------------

;#
;#  Parse the arguments to 'synopsys::sexpr'
;#  Store the information in the 'Var' array
;#
proc expr::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""
    set doOnce 0

    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -r* {
                if { ![synUtils::matches "-radix" $flag]} {
                set type Info; break }
                incr idx; set Var(Radix) [lindex $args $idx]
            }
            default {
                if { $doOnce == 1 } {
                    ;# 2 possible expression arguments?
                    return -code error [synUtils::ucliMsgReport UCLI-003 $flag sexpr]
                }

                set doOnce 1
                set Var(Expr) $flag
            }
        }
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag sexpr]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo ]
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc expr::_verifyArgCombo {} {
    variable Var

    ;#  an expression must have been passed in
    if { ! [info exists Var(Expr)] } {
        ;#expressionn must be specified
        return -code error [synUtils::ucliMsgReport UCLI-088 sexpr sexpr]
    }

    # 'get -radix [ binary | octal | hexadecimal | decimal | symbolic ]'
    if { [info exists Var(Radix)] } {
        set radix [ _isLegalRadix $Var(Radix) ]
    }

    return
}


;#
;#  check that a valid radix was specified
;#
proc expr::_isLegalRadix { radixIn } {
    variable Radix
    variable Var

    set radixIn [ string tolower $radixIn ]
    set radixFull [ _matchRadix $radixIn ]  ;# expand text

    set Var(Radix) $radixFull   ;# store away full option for ICL
    return
}


;#
;#  Match the string passed in the list of valid radix.
;#  If a match found return the full radix text
;#  else return an error
;#
proc expr::_matchRadix { radixGiven } {
    variable Radix

    foreach legalRadix $Radix {
        if { [synUtils::matches $legalRadix $radixGiven] } {
            return $legalRadix
        }
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 "-radix" $radixGiven "'binary or decimal or octal or hexadecimal or symbolic'" expr]
}


;#
;#  Issue the correct ICL command given teh arguments specified
;#
proc expr::_issueICL { } {
    variable Var

    ;#  establish the 'radix'
    if {[info exists Var(Radix)]} { set radix $Var(Radix)
    } else {
        # get default 'radix' set using 'config -rad <radix>'
        if {[catch {config::getEntry radix} radix]} { set radix "decimal" }
    }

    set scope [ synEnv::getValue scope ]
    set frame [ synEnv::getValue frame ]
    set thread [ synEnv::getValue thread ]

    set iclRtn [ synUtils::sendTool2 _icl_evaluate \
            $Var(Expr) $scope $frame $thread $radix ]

    return $iclRtn
}


;#
;#  Format the output
;#
proc expr::_formatOutput { iclRtn } {

    # check for error and return 'nice' message

    return $iclRtn
}


;#-------------------------------------------------------------------
;#  Man/help for 'expr'
;#-------------------------------------------------------------------

helpdoc set {synopsys::sexpr} {
    brief    [expr::_manExprText]
    usage    [expr::_manExprUsage]
    examples [expr::_manExprExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: expr::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc expr::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manExprText ] }
        info { append msg [_manExprInfo ] }
        full { append msg [_manExprFull ] }
        examples { append msg [_manExprExamples ] }
        default { append msg [_manExprInfo] }
    }
    return $msg
}

proc expr::_manExprText { } {
    return "Evaluate an expression in the tool"
}

;#
;#  Return the valid options for the command '-info'
;#
proc expr::_manExprInfo { } {
    set msg "[_manExprText]\n"
    append msg "usage: \n"
    append msg "[_manExprUsage]\n"
    return [string trim $msg]
}

proc expr::_manExprUsage { } {
    append msg "    sexpr <exprStr> \[-radix <radix>\] \n"
    append msg "        where 'exprStr' is an expression \n"
    append msg "              'radix' is one of \[ binary | decimal | octal | hexadecimal | symbolic \]\n"
    append msg "                      If no radix is specified config::radix is used\n"
    append msg "                      If config::radix is not set, the radix defaults to decimal\n"
    return [string trimright $msg]
}


;#
;#  Full help for expr (help -full expr)
;#
proc expr::_manExprFull {} {
    set msg "[_manExprInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manExprExamples]"
    return $msg
}


;#
;#  Expr examples
;#
proc expr::_manExprExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "sexpr wa  ;# return the value of 'wa' \n"
    append msg "1\n"
    append msg "$prompt" "sexpr \{top.bvw2 AND X\"80800003\" - X\"00000001\"\}\n"
    append msg "0\n"

    # check if '-xxx' supported
    ;#if { [synUtils::checkSupported xxx _ICL] } {
    ;#}

    return $msg
}
