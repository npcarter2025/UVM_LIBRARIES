#
#    Copyright (c) 2011 Synopsys...
#
#
#    File:    constraints.tcl
#    Summary: Synopsys constraints show package
#             Routines associated with getting show constraint information
#             For example:
#    Usage:
#
#        Objects:     -object -variables -vars <name...> -file <fileName>...
#        Attributes:  -on/off -view -block  -related...
#
#        Other:       -inconsistent
#                     -partition
#
#
#    Author:  Aijun Hu

package require Tcl 8.3

package provide constraints 1.0

;#
;#  Extend the 'synopsys' package to support 'constraints'
;#
namespace eval synopsys {

    proc constraints { args } {
        variable env
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "constraints" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        set Var(Type) [lindex $args 0]
        if { [synEnv::getValue activeDomain] != "RandomizeCall" &&
            $Var(Type) != "disable" &&
            $Var(Type) != "enable"  &&
            $Var(Type) != "add"     &&
            $Var(Type) != "delete"  &&
            $Var(Type) != "change" } {
            if {[synUtils::matches "-help" $args]} {
                return [help synopsys::constraints]
            } else {
                return -code error "'constraints $Var(Type) ' only works in constraint solver debug mode"
            }
        }

        if {[synUtils::matches "-help" $args]} {
            return [help synopsys::constraints]
        } else {
            set count [llength $args]
            if { $count == 2 } {
                set type [lindex $args 0]
                set flag [lindex $args 1]
                if { [synUtils::matches "-help" $flag]} {
                    return [constraints::help info $type]
                }
            }
        }

        # register callbacks
        register::preExists "synopsys::constraints" $args

        # parse command and options
        eval constraints::_parseOptions $args

        # send ICL to tool and get tool response
        set iclRtn [constraints::_issueICL]

        # register post callback
        register::postExists "synopsys::constraints" $iclRtn $args

        # output
        return $iclRtn
    }
}


;# -----------------------------------------------------------
;#  cshow namespace
;# -----------------------------------------------------------

namespace eval constraints {

    variable Var          ;# array containing args from cmd line
    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                where         _icl_constraintsWhere \
                filterType    _icl_constraintsFilterType \
                filterVars    _icl_constraintsFilterVars \
                objName       _icl_constraintsObjName \
                vars          _icl_constraintsVars \
                varStats     _icl_constraintsVarStats \
                extract       _icl_constraintsExtract \
                dumpdist      _icl_constraintsDumpDist \
                savechange    _icl_constraintsSaveChange \
                settimeout    _icl_constraintsSetAnalyzeTimeout \
                gettimeout    _icl_constraintsGetAnalyzeTimeout \
            }


    # debug variables
    variable _shTrace 0
}

;# -----------------------------------------------------------
;#  Show initialization routines
;# -----------------------------------------------------------
proc constraints::_init { } { }

namespace eval constraints { _init }   ;# force initial settings

;# -----------------------------------------------------------
;#  Show procedures
;# -----------------------------------------------------------

proc constraints::_parseOptions { args } {
    variable Var
    variable OptsforDefaulCommand ;#record for constraint type
    array unset Var

    set type ""

    set OptsforDefaulCommand {}
    set argCount [ llength $args ]
    set Var(Type) [lindex $args 0]
    set Var(BType) 0
    if { $Var(Type) != "show" && $Var(Type) != "extract"
        && $Var(Type) != "disable" && $Var(Type) != "enable"
        && $Var(Type) != "delete" && $Var(Type) != "change"
        && $Var(Type) != "dumpdist"
        && $Var(Type) != "savechange"
        && $Var(Type) != "add"
        && $Var(Type) != "settimeout"
        && $Var(Type) != "gettimeout"} {
        ;#Must be 'constraints show' or 'constraints extract'
        ;# 'constraint disable' or 'constraint enable'
        return -code error [synUtils::ucliMsgReport UCLI-008 "constraints" "show/extract/dumpdist/disable/enable/add/delete/change/savechange/settimeout/gettimeout" "constraints show/extract/dumpdist/disable/enable/add/delete/change/savechange/settimeout/gettimeout"]
    }

    if { $Var(Type) == "show" } {
        for { set idx 1 } { $idx < $argCount } { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -w* {
                    if { ![synUtils::matches "-where" $flag]} { set type Where; break }
                    set Var(Where) ""
                }
                -on* {
                    if { ![synUtils::matches "-on" $flag]} { set type Mode; break }
                    check_conflict Mode on
                    set Var(Mode) "on"
                }
                -of* {
                    if { ![synUtils::matches "-off" $flag]} { set type Mode; break }
                    check_conflict Mode off
                    set Var(Mode) "off"
                }
                -bl* {
                    if { ![synUtils::matches "-block" $flag]} { set type BType; break }
                    set Var(BType) [expr { $Var(BType) + 0x1 }]
                }
                -vi* {
                    if { ![synUtils::matches "-view" $flag]} { set type BType; break }
                    set Var(BType) [expr { $Var(BType) + 0x2 }]
                }
                -ord* {
                    if { ![synUtils::matches "-order" $flag]} { set type BType; break }
                    set Var(BType) [expr { $Var(BType) + 0x4 }]
                }
                -sof* {
                    if { ![synUtils::matches "-soft" $flag]} { set type BType; break }
                    set obj [getNextArg $idx $argCount $args]
                    incr idx
                    if {$obj != ""} {
                        if {$obj == "honored"} {
                            set Var(BType) [expr { $Var(BType) + 0x8}]
                        } elseif {$obj == "dropped"} {
                            set Var(BType) [expr { $Var(BType) + 0x10}]
                        } else {
                            return -code error [synUtils::ucliMsgReport UCLI-003 $obj constraints]
                        }
                    } else {
                        set Var(BType) [expr { $Var(BType) + 0x20}]
                    }
                }
                -ov* {
                    if { ![synUtils::matches "-overwritten" $flag]} { set type Overwritten; break }
                    set Var(Overwritten) 1
                }
                -dr* {
                    if { ![synUtils::matches "-dropped" $flag]} { set type Dropped; break }
                    set Var(Dropped) 1
                }
                -par* {
                    if { ![synUtils::matches "-partition" $flag]} { set type Problem; break }
                    incr idx; set Var(Problem) [lindex $args $idx]
                    if { ![string is integer -strict $Var(Problem)] } {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-partition" $Var(Problem) "a positive integer" constraints]
                    }
                }
                -solved_v* {
                    if { ![synUtils::matches "-solved_var" $flag]} { set type SolvedVar; break }
                    set obj [getNextArg $idx $argCount $args]
                    incr idx
                    if {$obj != ""} {
                        set Var(SolvedVar) $obj
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-solved_var" "" "a variable name" constraints]
                    }

                    lappend OptsforDefaulCommand "-solved_var"
                }
                -ori* {
                    if { ![synUtils::matches "-original" $flag]} { set type Original; break }
                    set Var(Original) 1
                    lappend OptsforDefaulCommand "-original"
                }
                -in* {
                    if { ![synUtils::matches "-inconsistent" $flag]} { set type Inconsis; break }
                    set Var(Inconsis) 1
                }
                -fi* {
                    if { ![synUtils::matches "-file" $flag]} { set type File; break }
                    set obj [getNextArg $idx $argCount $args]
                    incr idx
                    if {$obj != ""} {
                        set Var(File) $obj
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-file" "" "a file name" constraints]
                    }

                }
                -vars* {
                    if { ![synUtils::matches "-vars" $flag]} { set type Vars; break }
                    set obj [getNextArg $idx $argCount $args]
                    incr idx
                    if {$obj != ""} {
                        set Var(Vars) $obj
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-vars" "" "a variable list" constraints]
                    }

                }
                -ob* {
                    if { ![synUtils::matches "-object" $flag]} { set type Object; break }
                    set obj [getNextArg $idx $argCount $args]
                    incr idx
                    if {$obj != ""} {
                        set Var(Object) $obj
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-object" "" "a object name" constraints]
                    }

                }
                -vari* {
                    if { ![synUtils::matches "-variables" $flag]} { set type Variables; break }
                    set Var(Variables) ""
                }
                -ra* {
                    if { ![synUtils::matches "-rand" $flag]} { set type Rand; break }
                    check_conflict Rand rand
                    set Var(Rand) "rand"
                }
                -state {
                    if {![synUtils::matches "-state" $flag]} { set type Rand; break }
                    check_conflict Rand state
                    set Var(Rand) "state"
                }
                -var_* {
                    if {![synUtils::matches "-var_stats" $flag]} { set type VarStats; break }
                    set Var(VarStats) ""

                }
                -re* {
                    if { ![synUtils::matches "-related" $flag]} { set type Related; break }
                    set Var(Related) 1
                }
                -solved_t* {
                    if { ![synUtils::matches "-solved_together"  $flag]} { set type STogether; break }
                    set Var(STogether) 1
                }
                -stats {
                    if { ![synUtils::matches "-stats"  $flag]} { set type Stats; break }
                    set Var(Stats) ""
                }
                -ver* {
                    if { ![synUtils::matches "-verbosity" $flag]} { set type Verb; break }
                    incr idx; set obj [lindex $args $idx]
                    if { $obj == "low" } {
                        set Var(Verb) 0
                    } elseif { $obj == "medium" } {
                        set Var(Verb) 1
                    } elseif { $obj == "high" } {
                        set Var(Verb) 2
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-003 $obj constraints]
                    }
                }

                -* { set type Info }
                default {
                    set Var(VarName) $flag
                }
            }
        }
    } elseif { $Var(Type) == "dumpdist" || $Var(Type) == "savechange" } {
        for { set idx 1 } { $idx < $argCount } { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -fi* {
                    if { ![synUtils::matches "-file" $flag]} { set type File; break }
                    incr idx; set obj [lindex $args $idx]
                    if {$obj != ""} {
                        set Var(File) $obj
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-file" "" "a file name" constraints]
                    }
                }
                -* { set type Info }
                default {
                }
            }
        }

        if {![info exists Var(File)]} {
            if { $Var(Type) == "dumpdist" } {
                return -code error [synUtils::ucliMsgReport  UCLI-021 "constraints dumpdist" "constraints dumpdist"]
            }
        }
    } elseif { $Var(Type) == "extract" } {
        set hasAll 0
        set hasPartition 0
        for { set idx 1 } { $idx < $argCount } { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -a* {
                    if { ![synUtils::matches "-all" $flag]} { set type Problem; break }
                    set hasAll 1
                    set Var(Problem) 0
                }
                -par* {
                    if { ![synUtils::matches "-partition" $flag]} { set type Problem; break }
                    incr idx; set Var(Problem) [lindex $args $idx]
                    if { ![string is integer -strict $Var(Problem)] } {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-partition" $Var(Problem) "a positive integer" constraints]
                    }
                    set hasPartition 1
                }
                -di* {
                    if { ![synUtils::matches "-dir" $flag]} { set type Dir; break }
                    incr idx; set obj [lindex $args $idx]
                    if {$obj != ""} {
                        set Var(Dir) $obj
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-dir" "" "a dir name" constraints]
                    }
                }
                -fi* {
                    if { ![synUtils::matches "-file" $flag]} { set type File; break }
                    incr idx; set obj [lindex $args $idx]
                    if {$obj != ""} {
                        set Var(File) $obj
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-file" "" "a file name" constraints]
                    }
                }
                -rer* {
                    if {![synUtils::matches "-rerand" $flag]} { set type Rerand; break }
                    set Var(IsRerand) 1
                }
                -* { set type Info }
                default {
                }
            }
        }

        if {[info exists Var(File)] && !$hasPartition} {
            #if -file is specified, partition must be specified
            return -code error [synUtils::ucliMsgReport  UCLI-005 "-file <filename>" "-partition <num>" "constraints extract"]
        }
        if { $hasAll && $hasPartition } {
            return -code error [synUtils::ucliMsgReport  UCLI-004 "-all" "-partition <num>" "constraints extract"]
        } elseif { !$hasAll && !$hasPartition } {
            set Var(Problem) 0
        }
        if {![info exists Var(IsRerand)]} {
            set Var(IsRerand) 0
        }
    } elseif { $Var(Type) == "disable" || $Var(Type) == "enable" || $Var(Type) == "add" || $Var(Type) == "delete"|| $Var(Type) == "change" } {
        for { set idx 1 } { $idx < $argCount } { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -ob* {
                    if { ![synUtils::matches "-object" $flag]} { set type Object; break }
                    set obj [getNextArg $idx $argCount $args]
                    incr idx
                    if {$obj != ""} {
                        set Var(Object) $obj
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-object" "" "a object name" constraints]
                    }
                }
                -blo* {
                    if { ![synUtils::matches "-block" $flag]} { set type Block; break }
                    set block [getNextArg $idx $argCount $args]
                    incr idx
                    if {$block != ""} {
                        set Var(Block) $block
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-block"  "" "a block name" constraints]
                    }
                }
                -i* {
                    if { ![synUtils::matches "-id" $flag]} { set type ID; break }
                    set id [getNextArg $idx $argCount $args]
                    incr idx
                    if {$id != ""} {
                        set Var(ID) $id
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-id"  "" "a id number" constraints]
                    }
                }
                -e* {
                    if { ![synUtils::matches "-expr" $flag]} { set type Expr; break }
                    set cexpr [getNextArg $idx $argCount $args]
                    incr idx
                    if {$cexpr != ""} {
                        set Var(Expr) $cexpr
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-expr"  "" "a constraint expression" constraints]
                    }
                }
                -* { set type Info }
                default {
                }

            }
        }
    } elseif { $Var(Type) == "settimeout"} {
        for { set idx 1 } { $idx < $argCount } { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -ti* {
                    if { ![synUtils::matches "-time" $flag]} { set type Time; break }
                    incr idx; set timelimit [lindex $args $idx]
                    if {$timelimit != ""} {
                        set Var(Time) $timelimit
                    } else {
                        return -code error [synUtils::ucliMsgReport  UCLI-001 "-time" "" "a number" constraints]
                    }
                }
                -* { set type Info }
                default {
                }
            }
        }
        if {![info exists Var(Time)]} {
            return -code error [synUtils::ucliMsgReport  UCLI-021 "constraints settimeout" "constraints settimeout"]
        }
    }

    # test for errors
    if { [string length $type] } {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag constraints]
    }
    # verify legal argument combination
    return [ _verifyArgCombo ]
}


;#
;#  Check if the next argument starts with a dash '-'
;#    if yes then return
;#    else place the 'argument' in item array
;#
proc constraints::getNextArg { idx arglen argsList } {
    variable ShowOptions

    ;# there isn't another argument specified
    if { $arglen <= [expr $idx + 1] } { return }

    incr idx;
    set element [lindex $argsList $idx]
    # return empty string if next arg starts with dash '-'
    if { [string equal -length 1  $element "-"] } {return}

    return $element
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc constraints::_verifyArgCombo {} {
    variable Var
    variable OptsforDefaulCommand

    if { $Var(Type) == "show" } {
        if { ![info exists Var(Vars)] } {
            if { [info exists Var(Mode)] } {
                lappend OptsforDefaulCommand "-on/off"
            }
            if { [info exists Var(Overwritten)] } {
                lappend OptsforDefaulCommand "-overwritten"
            }
            if { [info exists Var(Dropped)] } {
                lappend OptsforDefaulCommand "-dropped"
            }

        }

        # options for showing constraints instead of variables
        if { [llength $OptsforDefaulCommand] } {
            if { [info exists Var(Vars)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 $Var(Vars) [lindex $OptsforDefaulCommand 0] "constraints show"]
            }
            if { [info exists Var(Object)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 [lindex $OptsforDefaulCommand 0] "-object" "constraints show"]
            }
            if { [info exists Var(Variables)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 [lindex $OptsforDefaulCommand 0] "-variables" "constraints show"]
            }
            if { [info exists Var(VarStats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 [lindex $OptsforDefaulCommand 0] "-var_stats" "constraints show"]
            }
            if { [info exists Var(Stats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 [lindex $OptsforDefaulCommand 0] "-stats" "constraints show"]
            }


        }

        # options for showing variables
        if { [info exists Var(Vars)] } {
            if { [info exists Var(Object)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 $Var(Vars) "-object" "constraints show"]
            }
            if { [info exists Var(Variables)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 $Var(Vars) "-variables" "constraints show"]
            }
            if { [info exists Var(VarStats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 $Var(Vars) "-var_stats" "constraints show"]
            }
            if { [info exists Var(Stats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 $Var(Vars) "-stats" "constraints show"]
            }

        }

        if { [info exists Var(Object)] } {
            if { [info exists Var(Variables)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-object" "-variables" "constraints show"]
            }
            if { [info exists Var(VarStats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-object" "-var_stats" "constraints show"]
            }
            if { [info exists Var(Stats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-object" "-stats" "constraints show"]
            }
            if { [info exists Var(Inconsis)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-object" "-inconsistent" "constraints show"]
            }
        }

        if { [info exists Var(Variables)] } {
            if { [info exists Var(VarStats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-variables" "-var_stats" "constraints show"]
            }
            if { [info exists Var(Stats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-variables" "-stats" "constraints show"]
            }
        }

        if { [info exists Var(VarStats)] } {
            if { [info exists Var(Stats)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-var_stats" "-stats" "constraints show"]
            }
            if { ![info exists Var(VarName)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-var_stats" "\"<var_name>\"" "constraints show"]
            }
        }

        if { [info exists Var(Inconsis)] } {
            if { [info exists Var(Problem)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-partition" "-inconsistent" "constraints show"]
            }
            if { [info exists Var(Mode)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-on/off" "-inconsistent" "constraints show"]
            }
            if { [info exists Var(Overwritten)] || [info exists Var(Dropped)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-overwritten/-dropped" "-inconsistent" "constraints show"]
            }
            if { [info exists Var(STogether)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-004 "-solved_together" "-inconsistent" "constraints show"]
            }
        }

        # Set the defult command if the command option can not be detected for which commands.
        # for example, 'cshow -file'
        if { ![llength $OptsforDefaulCommand] && ![info exists Var(Variables)] &&
            ![info exists Var(Vars)] && ![info exists Var(Object)] &&
            ![info exists Var(VarStats)] && ![info exists Var(Stats)] } {
            lappend OptsforDefaulCommand "constraints show"

            if { [info exists Var(VarName)] } {
                return -code error [synUtils::ucliMsgReport  UCLI-008 "$Var(VarName)" "-var_stats" "constraints show"]
            }
        }
    } elseif { $Var(Type) == "extract" } {
        if { ![info exists Var(Problem)] } {
            return -code error [synUtils::ucliMsgReport  UCLI-021 "constraints extract" "constraints extract"]
        }
    }

    return {}
}

;#
;# Check for conflicting combinations, eg: -halt and -continue
;#
proc constraints::check_conflict { var accept args } {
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


proc constraints::_constrWhere {} {
    variable Var
    set iclRtn [ synUtils::sendTool2 _icl_constraintsWhere $Var(Verb) 1 ]
    return $iclRtn
}

proc constraints::_constrFilterCType {} {
    variable Var
    #        set scope  [synEnv::getValue scope]
    #        set frame  [synEnv::getValue frame]
    #        set thread [synEnv::getValue thread]

    set iclRtn [ synUtils::sendTool2 _icl_constraintsFilterType $Var(Mode) $Var(BType) $Var(Overwritten) $Var(Dropped) \
            $Var(Problem) $Var(SolvedVar) $Var(Original) $Var(Inconsis) $Var(File) $Var(Verb)]
    return $iclRtn
}

proc constraints::_constrFilterVarType {} {
    variable Var

    #        set scope  [synEnv::getValue scope]
    #        set frame  [synEnv::getValue frame]
    #        set thread [synEnv::getValue thread]

    set iclRtn [ synUtils::sendTool2 _icl_constraintsFilterVars $Var(Vars) $Var(Mode) $Var(BType) $Var(Overwritten) \
            $Var(Inconsis) $Var(File) $Var(Verb)]
    return $iclRtn

}

proc constraints::_constrObjects {} {
    variable Var
    set scope [synEnv::getValue scope]
    if {$Var(Type) == "add" || $Var(Type) == "change"} {
        set cexpr $Var(Expr);
    } else {
        set cexpr "";
    }
    if {$Var(Type) != "add"} {
        set cid $Var(ID);
    } else {
        set cid -1;
    }
    set iclRtn [ synUtils::sendTool2 _icl_constraintsObjName $scope $Var(Object) $Var(File) $Var(Verb) $Var(Block) $cexpr $Var(constrFlag) $cid]
    return $iclRtn
}

proc constraints::_constrVariables {} {
    variable Var
    set iclRtn [ synUtils::sendTool2  _icl_constraintsVars $Var(Rand) $Var(Problem) \
            $Var(Inconsis) $Var(File) $Var(Verb)]

    return $iclRtn
}

proc constraints::_constrVarStats {} {
    variable Var
    #        set scope  [synEnv::getValue scope]
    #        set frame  [synEnv::getValue frame]
    #        set thread [synEnv::getValue thread]

    set iclRtn [ synUtils::sendTool2 _icl_constraintsVarStats $Var(VarName) $Var(Related) \
            $Var(STogether) $Var(Inconsis) $Var(File) $Var(Verb)]
    return $iclRtn
}

proc constraints::_constrStats {} {
    variable Var

    set iclRtn [ synUtils::sendTool2 _icl_constraintsStats $Var(Problem) \
            $Var(Inconsis) $Var(File) $Var(Verb)]
    return $iclRtn
}

proc constraints::_constrExtract {} {
    variable Var
    set iclRtn [ synUtils::sendTool2 _icl_constraintsExtract $Var(Problem) \
            $Var(Dir) $Var(File) $Var(IsRerand)]
    return $iclRtn
}

proc constraints::_constrDumpDist {} {
    variable Var
    set iclRtn [ synUtils::sendTool2 _icl_constraintsDumpDist $Var(File) ]
    return $iclRtn
}

proc constraints::_constrSaveChange {} {
    variable Var
    set iclRtn [ synUtils::sendTool2 _icl_constraintsSaveChange $Var(File) ]
    return $iclRtn
}

proc constraints::_constrSetTimeout {} {
    variable Var
    set iclRtn [ synUtils::sendTool2 _icl_constraintsSetAnalyzeTimeout $Var(Time) ]
    return $iclRtn
}


proc constraints::_constrGetTimeout {} {
    variable Var
    set iclRtn [ synUtils::sendTool2 _icl_constraintsGetAnalyzeTimeout ]
    return $iclRtn
}

;#
;#  Issue the correct ICL command given the arguments specified
;#   (only one 'if' should be true by this point)
;#
proc constraints::_issueICL {} {

    variable Var
    variable OptsforDefaulCommand

    if {$Var(Type) == "extract"} {
        if { ![info exists Var(Problem)] } {
            set Var(Problem) 0
        }
        if { ![info exists Var(Dir)] } {
            set Var(Dir) "-"
        }
        if { ![info exists Var(File)] } {
            set Var(File) "-"
        }
        return [_constrExtract]
    } elseif { $Var(Type) == "dumpdist" } {
        return [_constrDumpDist]
    } elseif { $Var(Type) == "savechange" } {
        if { ![info exists Var(File)] } {
            set Var(File) "-"
        }
        return [_constrSaveChange]
    } elseif { $Var(Type) == "settimeout" } {
        return [_constrSetTimeout]
    } elseif { $Var(Type) == "gettimeout" } {
        return [_constrGetTimeout]
    }

    ;# constrFlag:0 -- show    constraint
    ;# constrFlag:1 -- disable constraint
    ;# constrFlag:2 -- enable  constraint
    ;# constrFlag:3 -- add     constraint
    ;# constrFlag:4 -- delete  constraint
    ;# constrFlag:5 -- change  constraint
    if {$Var(Type) != "disable" && $Var(Type) != "enable"} {
        if {$Var(Type) == "add"} {
            set Var(ID) -1;
            if { ![info exists Var(Object)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-object" "constraints add" "constraints add"]
            }
            if { ![info exists Var(Block)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-block" "constraints add" "constraints add"]
            }
            if { ![info exists Var(Expr)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-expr" "constraints add" "constraints add"]
            }
            set Var(constrFlag) 3;
        } elseif {$Var(Type) == "delete"} {
            if { ![info exists Var(Object)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-object" "constraints delete" "constraints delete"]
            }
            if { ![info exists Var(Block)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-block" "constraints delete" "constraints delete"]
            }
            if { ![info exists Var(ID)] } {
                set Var(ID) -1;
            }
            set Var(constrFlag) 4;
        } elseif {$Var(Type) == "change"} {
            if { ![info exists Var(Object)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-object" "constraints change" "constraints change"]
            }
            if { ![info exists Var(Block)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-block" "constraints change" "constraints change"]
            }
            if { ![info exists Var(Expr)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-expr" "constraints change" "constraints change"]
            }
            if { ![info exists Var(ID)] } {
                return -code error [synUtils::ucliMsgReport UCLI-008 "-id" "constraints change" "constraints change"]
            }
            set Var(constrFlag) 5;
        } else {
            set Var(constrFlag) 0;
            set Var(Expr) ""
        }
    } elseif {$Var(Type) == "disable"} {
        set Var(constrFlag) 1;
        set Var(Expr) ""
        if { ![info exists Var(Object)] } {
            return -code error [synUtils::ucliMsgReport UCLI-008 "-object" "constraints disable" "constraints disable"]
        }
        if { ![info exists Var(Block)] } {
            return -code error [synUtils::ucliMsgReport UCLI-008 "-block" "constraints disable" "constraints disable"]
        }
        if { ![info exists Var(ID)] } {
            return -code error [synUtils::ucliMsgReport UCLI-008 "-id" "constraints disable" "constraints disable"]
        }
    } else {
        if { ![info exists Var(Object)] } {
            return -code error [synUtils::ucliMsgReport UCLI-008 "-object" "constraints enable" "constraints enable"]
        }
        if { ![info exists Var(Block)] } {
            return -code error [synUtils::ucliMsgReport UCLI-008 "-block" "constraints enable" "constraints enable"]
        }
        if { ![info exists Var(ID)] } {
            return -code error [synUtils::ucliMsgReport UCLI-008 "-id" "constraints enable" "constraints enable"]
        }
        set Var(constrFlag) 2;
        set Var(Expr) ""
    }

    if {![info exist Var(Mode)]} {
        set Var(Mode) -1
    } elseif { $Var(Mode) == "on"} {
        set Var(Mode) 1
    } else {
        set Var(Mode) 0
    }
    if {![info exist Var(Overwritten)]} {
        set Var(Overwritten) 0
    }
    if {![info exist Var(Dropped)]} {
        set Var(Dropped) 0
    }
    if {![info exist Var(Inconsis)]} {
        set Var(Inconsis) 0
    }
    if {![info exist Var(Problem)]} {
        set Var(Problem) 0
    }
    if {![info exist Var(SolvedVar)]} {
        set Var(SolvedVar) "-"
    }
    if {![info exist Var(Original)]} {
        set Var(Original) 0
    }
    if {![info exist Var(File)]} {
        set Var(File) "-"
    }
    if {![info exist Var(Rand)]} {
        set Var(Rand) -1
    } elseif { $Var(Rand) == "rand" } {
        set Var(Rand) 1
    } else {
        set Var(Rand) 0
    }
    if {![info exist Var(Related)]} {
        set Var(Related) 0
    }
    if {![info exist Var(STogether)]} {
        set Var(STogether) 0
    }
    if {![info exist Var(Verb)]} {
        set Var(Verb) 1
    }

    if { [info exists Var(Where)] } {
        return [_constrWhere]
    }
    if { [llength $OptsforDefaulCommand] } {
        return [_constrFilterCType]
    }
    if { [info exists Var(Vars)] } {
        return [_constrFilterVarType]
    }
    if { [info exists Var(Object)] } {
        return [_constrObjects]
    }
    if { [info exists Var(Variables)] } {
        return [_constrVariables]
    }
    if { [info exists Var(VarStats)] } {
        return [_constrVarStats]
    }
    if { [info exists Var(Stats)] } {
        return [_constrStats]
    }

    return ""
}


#-----------------------------------------------------------------
#  Man/help for 'constraints'
#-----------------------------------------------------------------

helpdoc set {synopsys::constraints} {
    brief    [constraints::_manHelpText]
    usage    [constraints::_manHelpUsage]
    options  { subst }
}

;#  Callable from outside
;#  usage: constraints::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc constraints::help { {type text} {itype all}} {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manHelpText ] }
        info {
            switch -glob -- $itype {
                show { append msg [ _manShowInfo ] }
                extract { append msg [ _manExtractInfo ] }
                dumpdist { append msg [ _manDumpDistInfo ] }
                add     { append msg [ _manAddInfo ] }
                disable { append msg [ _manDisableInfo ] }
                enable  { append msg [ _manEnableInfo ] }
                delete  { append msg [ _manDeleteInfo ] }
                change  { append msg [ _manChangeInfo ] }
                savechange { append msg [ _manSaveChangeInfo ] }
                settimeout { append msg [ _manSetTimeoutInfo ] }
                gettimeout { append msg [ _manGetTimeoutInfo ] }
                default { append msg [ _manHelpInfo ] }
            }
        }
        default { append msg [_manHelpInfo] }
    }
    return $msg
}

proc constraints::_manHelpText { } {
    return "Display design information , disable/enable/add/delete/change constraints, or extract testcase(s) for constraints debug"
}

proc constraints::_manHelpInfo { } {
    set msg "[_manHelpText]\n\n"
    append msg "[ _manShowInfo ]\n\n"
    append msg "[ _manExtractInfo ]\n\n"
    append msg "[ _manDumpDistInfo ]\n\n"
    append msg "[ _manAddInfo ]\n\n"
    append msg "[ _manDisableInfo ]\n\n"
    append msg "[ _manEnableInfo ]\n\n"
    append msg "[ _manDeleteInfo ]\n\n"
    append msg "[ _manChangeInfo ]\n\n"
    append msg "[ _manSaveChangeInfo ]\n\n"
    append msg "[ _manSetTimeoutInfo ]\n\n"
    append msg "[ _manGetTimeoutInfo ]\n\n"
    return $msg
}

proc constraints::_manHelpUsage { } {
    append msg "[_manShowUsage]\n"
    append msg "[_manExtractUsage]\n"
    append msg "[_manDumpDistUsage]\n"
    append msg "[_manAddUsage]\n"
    append msg "[_manDisableUsage]\n"
    append msg "[_manEnableUsage]\n"
    append msg "[_manDeleteUsage]\n"
    append msg "[_manChangeUsage]\n"
    append msg "[_manSaveChangeUsage]\n"
    append msg "[_manSetTimeoutUsage]\n"
    append msg "[_manGetTimeoutUsage]\n"
    return [string trimright $msg]
}

;#
;#  Return the valid options for the command '-info'
;#
proc constraints::_manShowInfo { } {
    set msg "[_manShowText]\n"
    append msg "usage: \n"
    append msg "[_manShowUsage]\n"
    return [string trim $msg]
}

proc constraints::_manShowUsage { } {
    append msg [_manShowConstraints]
    append msg [_manShowVarsConstraints]
    append msg [_manShowObjects]
    append msg [_manShowVariables]
    append msg [_manShowVarStats]
    append msg [_manShowStats]
    return [string trimright $msg]
}

proc constraints::_manShowText { } {
    return "Display design information for constraints or variables"
}

;#
;#  Man for 'constraints show -on/off -view etc'
;#
proc constraints::_manShowConstraints {} {
    append msg "    constraints show -where \[-verbosity <level>\]\n"
    append msg "        where <level> is any of \[high|medium|low\]. the verbosity level is set as medium by default. \n\n"
    append msg "    constraints show \[-<mode>\] \[-<type>\] \[-soft \[<softmode>\]\] \[-overwritten\] \[-dropped\] \[-partition <n>\]\n"
    append msg "                     \[-solved_var <varname>\] \[-original\] \[-inconsistent\] \[-file <filename>\] \[-verbosity <level>\]\n"
    append msg "        where <mode> is any of \[on|off\] for constraint mode.  \n"
    append msg "              <type> is any of \[block|view|order\] for constraint type. \n"
    append msg "              <softmode> is any of \[honored|dropped\] for soft constraint. \n"
    append msg "              <n> is the No. of a certain partition. \n"
    append msg "              <varname> is the rand variable name. \n"
    append msg "              <filename> is the specified file that output data will be dumped into.\n"
    append msg "              <level> is any of \[high|medium|low\]. the verbosity level is set as medium by default. \n\n"
    return $msg
}

proc constraints::_manShowVarsConstraints {} {
    append msg "    constraints show -vars <name1,name2,...,nameN> \[-<mode>\] \[-<type>\] \[-soft \[<softmode>\]\] \[-overwritten\] \n"
    append msg "                     \[-inconsistent\] \[-file <filename>\] \[-verbosity <level>\]\n"
    append msg "        where <name1,name2,...,nameN> is the rand variable name list. \n"
    append msg "              <mode> is any of \[on|off\] for constraint mode.  \n"
    append msg "              <type> is any of \[block|view|order\] for constraint type. \n"
    append msg "              <softmode> is any of \[honored|dropped\] for soft constraint. \n"
    append msg "              <filename> is the specified file that output data will be dumped into.\n"
    append msg "              <level> is any of \[high|medium|low\]. the verbosity level is set as medium by default. \n\n"
    return $msg
}

proc constraints::_manShowObjects {} {
    append msg "    constraints show -object <full_hierarchical_name> \[-file <filename>\] \[-verbosity <level>\] \n"
    append msg "        where <full_hierarchical_name> is the hierarchical object of a class. \n"
    append msg "              <level> is any of \[high|medium|low\]. the verbosity level is set as medium by default. \n\n"
    return $msg
}

proc constraints::_manShowVariables {} {
    append msg "    constraints show -variables \[-partition <n>\] \[-<mode>\] \[-file <filename>\] \[-verbosity <level>\]\n"
    append msg "    constraints show -variables -inconsistent \[-<mode>\] \[-file <filename>\] \[-verbosity <level>\]\n"
    append msg "        where <n> is the No. of a certain partition. \n"
    append msg "              <mode> is any of \[rand|state\].\n "
    append msg "              <filename> is the specified file that output data will be dumped into.\n"
    append msg "              <level> is any of \[high|medium|low\]. the verbosity level is set as medium by default. \n\n"
    return $msg
}

proc constraints::_manShowVarStats {} {
    append msg "    constraints show -var_stats \[-related\] \[-solved_together\] \n"
    append msg "                   \[-inconsistent\] \[-file <filename>\] \[-verbosity <level>\] <var_name> \n"
    append msg "        where <filename> is the specified file that output data will be dumped into.\n"
    append msg "              <level> is any of \[high|medium|low\]. \n"
    append msg "              <var_name> is the variable name for related variable. \n\n"
}

proc constraints::_manShowStats {} {
    append msg "    constraints show -stats \[-partition <n>\] \n"
    append msg "                   \[-inconsistent\] \[-file <filename>\] \[-verbosity <level>\]\n"
    append msg "        where <n> is the No. of a certain partition. \n"
    append msg "              <filename> is the specified file that output data will be dumped into.\n"
    append msg "              <level> is any of \[high|medium|low\]. the verbosity level is set as medium by default. \n\n"
    return $msg
}

proc constraints::_manAddInfo { } {
    set msg "Add constraints for constraint debug\n"
    append msg "usage: \n"
    append msg [_manAddUsage]
    return $msg
}

proc constraints::_manAddUsage { } {
    append msg "    constraints add -object <object_name> -block <block_name> -expr { <constraint_expression> }\n"
    append msg "        where <object_name> is the hierarchical class object name in which constraints will be added. \n"
    append msg "              <block_name> is the constraint block name. \n"
    append msg "              <constraint_expression> is one or multiple constraint expressions. \n\n"

    return [string trimright $msg]
}

proc constraints::_manDisableInfo { } {
    set msg "Disable constraints for constraint debug\n"
    append msg "usage: \n"
    append msg [_manDisableUsage]
    return $msg
}

proc constraints::_manDisableUsage { } {
    append msg "    constraints disable -object <object_name> -block <block_name> -id <no>\n"
    append msg "        where <object_name> is the hierarchical class object name in which constraints will be disabled. \n"
    append msg "              <block_name> is the constraint block name. \n"
    append msg "              <no> is the ID number of given constraint expression. \n\n"

    return [string trimright $msg]
}

proc constraints::_manDeleteInfo { } {
    set msg "Delete constraints for constraint debug\n"
    append msg "usage: \n"
    append msg [_manDeleteUsage]
    return $msg
}

proc constraints::_manDeleteUsage { } {
    append msg "    constraints delete -object <object_name> -block <block_name> \[-id <no>\]\n"
    append msg "        where <object_name> is the hierarchical class object name in which constraints will be enabled. \n"
    append msg "              <block_name> is the constraint block name. Only runtime constraint block is allowed. \n"
    append msg "              <no> is the ID number of given constraint expression. Only runtime constraint expression is allowed. \n\n"

    return [string trimright $msg]
}

proc constraints::_manChangeInfo { } {
    set msg "Change constraints for constraint debug\n"
    append msg "usage: \n"
    append msg [_manChangeUsage]
    return $msg
}

proc constraints::_manChangeUsage { } {
    append msg "    constraints change -object <object_name> -block <block_name> -id <no> -expr <constraint_expression>\n"
    append msg "        where <object_name> is the hierarchical class object name in which constraints will be enabled. \n"
    append msg "              <block_name> is the constraint block name. Only runtime constraint block is allowed. \n"
    append msg "              <no> is the ID number of given constraint expression. Only runtime constraint expression is allowed. \n\n"
    append msg "              <constraint_expression> is one or multiple constraint expressions. \n\n"

    return [string trimright $msg]
}

proc constraints::_manEnableInfo { } {
    set msg "Enable constraints for constraint debug\n"
    append msg "usage: \n"
    append msg [_manEnableUsage]
    return $msg
}

proc constraints::_manEnableUsage { } {
    append msg "    constraints enable -object <object_name> -block <block_name> -id <no>\n"
    append msg "        where <object_name> is the hierarchical class object name in which constraints will be enabled. \n"
    append msg "              <block_name> is the constraint block name. \n"
    append msg "              <no> is the ID number of given constraint expression. \n\n"

    return [string trimright $msg]
}


proc constraints::_manExtractInfo { } {
    set msg "Extract testcase(s) for constraint debug\n"
    append msg "usage: \n"
    append msg [_manExtractUsage]
    return $msg
}

proc constraints::_manExtractUsage { } {
    append msg "    constraints extract \[-all\] \[-partition <n>\] \n"
    append msg "                   \[-dir <dirname>\] \[-file <filename>\]\n"
    append msg "        where <n> is the No. of a certain GP partition. \n"
    append msg "              <dir> is the specified directory where file(s) will be generated.\n"
    append msg "              <filename> is the specified file that output data will be dumped into.\n\n"

    return [string trimright $msg]
}

proc constraints::_manDumpDistInfo { } {
    set msg "Dump distribution rerandomize results to specified file in CSV format\n"
    append msg "usage: \n"
    append msg [_manDumpDistUsage]
    return $msg
}

proc constraints::_manDumpDistUsage { } {
    append msg "    constraints dumpdist -file <filename>\n"
    append msg "        where <filename> is the specified file that output data will be dumped into.\n\n"
    return [string trimright $msg]
}


proc constraints::_manSaveChangeInfo { } {
    set msg "Save constraint changes for current randomize call to specified file in SystemVerilog format.\n"
    append msg "usage: \n"
    append msg [_manSaveChangeUsage]
    return $msg
}

proc constraints::_manSaveChangeUsage { } {
    append msg "    constraints savechange \[-file <filename>\]\n"
    append msg "        where <filename> is the specified file that output data will be dumped into.\n\n"
    return [string trimright $msg]
}

proc constraints::_manSetTimeoutInfo { } {
    set msg "Set timeout limit for anlayzing soft constraint dropped causes.\n"
    append msg "usage: \n"
    append msg [_manSetTimeoutUsage]
    return $msg
}

proc constraints::_manSetTimeoutUsage { } {
    append msg "    constraints settimeout \[-time <limit>\]\n"
    append msg "        where <limit> is the specified number that analysis will stop if it takes longer than this number of seconds.\n\n"
    return [string trimright $msg]
}

proc constraints::_manGetTimeoutInfo { } {
    set msg "Get timeout limit for anlayzing soft constraint dropped causes.\n"
    append msg "usage: \n"
    append msg [_manGetTimeoutUsage]
    return $msg
}

proc constraints::_manGetTimeoutUsage { } {
    append msg "    constraints gettimeout \n"
    return [string trimright $msg]
}
