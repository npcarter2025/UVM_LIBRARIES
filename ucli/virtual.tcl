#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    virtual.tcl
#    Summary: Synopsys virtual package
#             Routines associated with virtual
#             For example:
#                  virtual signal <nid> <vsigname> // create a vsig named vsigname composite by nid
#
#    Author:  Yong Liu

package require Tcl 8.3

package provide virtual 1.0


;#
;#  Extend the 'synopsys' package to support 'virtual'
;#
namespace eval synopsys {

    ;#
    ;#  creat a virtual object
    ;#
    proc virtual { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "virtual" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        array unset virtual::Var

        register::preExists "synopsys::virtual" [list $args]

        if { [synUtils::matches "-help" $args] } {
            return [help synopsys::virtual]
        }

        # parse options
        set type [eval virtual::_parseOptions $args]

        if { $type == "Help" } {
            return [help synopsys::virtual]
        }
        # issue the command
        set thisRtn [ eval virtual::_issueICL $type ]

        register::postExists "synopsys::virtual" $thisRtn [list $args]

        return $thisRtn
    }
}


;# -----------------------------------------------------------
;#  virtual namespace
;# -----------------------------------------------------------

namespace eval virtual {

    variable Var          ;# array containing args from cmd line
    variable _ICL         ;# store ICL with command options

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL {   \
                virtual _icl_virtual \
                delete  _icl_virtualDelete \
            }

    # debug variables
    variable _cTrace 0
}

;# -----------------------------------------------------------
;#  virtual initialization routines
;# -----------------------------------------------------------
proc virtual::_init { } {
}


namespace eval virtual { _init }   ;# force initial settings

;#
;#  Parse the arguments to 'synopsys::virtual'
;#  Store the information in the 'Var' array
;#
proc virtual::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""  ;# type could be Create, Inquire, Delete, List, Help
    set finish 0

    set argCount [ llength $args ]
    set Var(Type) [lindex $args 0]

    if { $Var(Type) != "bus" } {
        ;#Only support virtual bus
        return -code error [synUtils::ucliMsgReport UCLI-071]
    }
    set Var(Scope) [ synEnv::getValue scope ]
    set Var(InstallScope) $Var(Scope)
    set Var(Delay) 0
    for { set idx 1 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -e* {
                if { [synUtils::matches "-env" $flag] } {
                    set type [virtual::_checkConflict $type Create $flag];
                    incr idx; set Var(Scope) [lindex $args $idx]
                } elseif { [synUtils::matches "-expand" $flag] } {
                    set type [virtual::_checkConflict $type Inquire $flag];
                    incr idx; set Var(Name) [lindex $args $idx]
                    set finish 1
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-003 $flag virtual]
                }
            }
            -s* {
                if { [synUtils::matches "-scope" $flag] } {
                    set type [virtual::_checkConflict $type "Create" $flag];
                    incr idx; set Var(Scope) [lindex $args $idx];
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-003 $flag virtual]
                }
            }
            -i* {
                if { [synUtils::matches "-install" $flag] } {
                    set type [virtual::_checkConflict $type Create $flag];
                    incr idx; set Var(InstallScope) [lindex $args $idx]
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-003 $flag virtual]
                }

            }
            -d* {
                if { [synUtils::matches "-delay" $flag] } {
                    set type [virtual::_checkConflict $type Create $flag];
                    incr idx; set Var(Delay) [lindex $args $idx]
                } elseif { [synUtils::matches "-delete" $flag] } {
                    set type [virtual::_checkConflict $type Delete $flag];
                    incr idx; set Var(Name) [lindex $args $idx]
                    set finish 1
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-003 $flag virtual]
                }
            }
            -h* {
                if { [synUtils::matches "-help" $flag] } {
                    set type Help;
                    return $type;
                }
            }
            -* {
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag virtual]
            }
            default {
                if { [string length $type ] ==  0 } {
                    if {$argCount == 2} { ;#Inquire
                        set type Inquire;
                        set Var(Name) [lindex $args $idx];
                        set finish 1;
                    } else {
                        set type Create;
                        set Var(Expr) [lindex $args $idx];
                        incr idx; set Var(Name) [lindex $args $idx];
                        set finish 1;
                    }
                } else {
                    switch -exact -- $type {
                        Inquire {
                            set Var(Name) [lindex $args $idx]; set finish 1
                        }
                        Create {
                            set Var(Expr) [lindex $args $idx];
                            incr idx; set Var(Name) [lindex $args $idx];
                            set finish 1
                        }
                        default {
                        }
                    }
                }
            }
        }
        if { $finish == 1 } {
            if { $idx < $argCount  - 1} {
                ;#Warning: extra options ignored
                synUtils::ucliMsgReportWarn UCLI-072
            }
            break
        }

    }

    # check finished
    if { $finish == 0 } {
        if { [string length $type] } {
            ;#arguments incomplete
            return -code error [synUtils::ucliMsgReport UCLI-073 virtual]
        } else {
            set type List
        }

    }
    return $type

}

;#
;#  check the conflict of args, return new type
;#
proc virtual::_checkConflict { type newType flag  } {
    if { [string length $type] != 0 } {
        if { $type != $newType } {
            return -code error [synUtils::ucliMsgReport UCLI-074 $flag virtual]
        }
    }
    return $newType
}

;#
;#  issue ICL command
;#
proc virtual::_issueICL { type } {

    variable Var

    ;# Check if need to update env array because FollowActiveScopes changed
    synEnv::followActiveScopeEnvUpdate

    switch -exact -- $type {
        Inquire {
            if { [info exists Var(Name)] && [string length $Var(Name)] } {
                return  [ synUtils::sendTool2 _icl_virtual\
                        $Var(Type) $Var(Name) $Var(Scope)]
            } else {
                ;#Missing virtual bus name
                return -code error [synUtils::ucliMsgReport UCLI-075 virtual ]
            }
            break
        }
        Create {
            if { [info exists Var(Name)] && [info exists Var(Expr)] && [string length $Var(Name)] && [string length $Var(Expr)]} {
                if { [catch { synUtils::sendTool2 _icl_virtual\
                            $Var(Type) $Var(Expr) $Var(Name) $Var(Delay) $Var(Scope) $Var(InstallScope)} msg]} {
                    return -code error "$msg"
                } else {
                    ;# DVE needs fullname of vbus echoed
                    set fullname ""
                    if { [info exists ucliGUI::GUI] && $ucliGUI::GUI == 1 } {
                        if { [catch {synopsys::show -fullname $Var(Name)} fullname]} {
                            set fullname ""
                        }
                        set fullname [lindex $fullname end]
                    }
                    if { [info exists ucliGUI::GUI] && $ucliGUI::GUI == 1 } {
                        return $fullname
                    } else {
                        return
                    }
                }
            } else {
                ;#Virtual bus name or expr needed
                return -code error [synUtils::ucliMsgReport UCLI-076 virtual]
            }
            break
        }
        List {
            return  [ synUtils::sendTool2 _icl_virtual\
                    $Var(Type) ]
            break
        }
        Delete {
            if { [info exists Var(Name)] && [string length $Var(Name)] } {
                set fullname ""
                if { [info exists ucliGUI::GUI] && $ucliGUI::GUI == 1 } {
                    if { [catch {synopsys::show -fullname $Var(Name)} fullname]} {
                        set fullname ""
                    }
                    set fullname [lindex $fullname end]
                }
                if { [catch { synUtils::sendTool2 _icl_virtualDelete\
                            $Var(Type) $Var(Name) $Var(Scope)} msg]} {
                    return -code error "$msg"
                } else {
                    ;# DVE needs fullname of vbus echoed
                    if { [info exists ucliGUI::GUI] && $ucliGUI::GUI == 1 } {
                        return $fullname
                    } else {
                        return
                    }
                }
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag virtual]
            }
            break
        }
        default {
            ;#unknown options
            return -code error [synUtils::ucliMsgReport UCLI-077 virtual]
            break
        }
    }
}

;# -----------------------------------------------------------
;#  virtual procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'virtual'
;#-------------------------------------------------------------------

helpdoc set {synopsys::virtual} {
    brief { Create, delete or display a virtual object }
    usage {
        virtual bus [-install <scope>] [-env <scope>]  [-delay <val>] <expression> <name>
            where 'expression':       the signal and subelement concatenation.
                  'name':             the name of virtual bus.
                  '-install <scope>': install scope of the virtual bus,default is current scope
                  '-env <scope>':     scope of the actual signal in the expression, default is current scope
                  '-delay <val>':     delay the value changes of the virtual object

        virtual bus -delete <name>
            where 'name': the name of virtual signal.

        virtual bus [-expand] <name>
            where 'name': the name of virtual signal.

        virtual bus
            display all the created virutal bus
    }
    examples {
        cmd% virtual bus -install / -env / {a&b} vsig_a
        cmd% virtual bus -delete vsig_a
        cmd% virtual bus -expand vsig_a
        cmd% virtual bus
    }
}
