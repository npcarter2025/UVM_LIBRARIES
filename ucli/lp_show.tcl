#
#    Copyright (c) 2012 Synopsys...
#
#
#    File:    lp_show.tcl
#    Summary: Synopsys lp_show package
#    Author:  Subbu M

package require Tcl 8.3

package provide lp_show 1.0


;#
;#  Extend the 'synopsys' package to support 'lp_show'
;#
namespace eval synopsys {

    proc lp_show { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "lp_show" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        array unset lp_show::Var

        if { $args == "" } {
            ;#At least one argument expected to 'lp_show'
            return -code error [synUtils::ucliMsgReport UCLI-080 one lp_show lp_show]
        }

        register::preExists "synopsys::lp_show" [list $args]

        if { [synUtils::matches "-help" $args] } {
            return [lp_show::help info]
        }
        # parse options
        eval lp_show::_parseOptions $args

        if { $lp_show::Var(type) == "help" } {
            return [lp_show::help info];
        }
        # issue the command
        set thisRtn [lp_show::_issueICL]

        register::postExists "synopsys::lp_show" $thisRtn [list $args]

        return $thisRtn
    }
}


;# -----------------------------------------------------------
;#  lp_show namespace
;# -----------------------------------------------------------

namespace eval lp_show {

    variable Var          ;# array containing args from cmd line
    variable _ICL         ;# store ICL with command options

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL {   \
                lp_show _icl_lp_show
    }

    # debug variables
    variable _cTrace 0
}

;# -----------------------------------------------------------
;#  power initialization routines
;# -----------------------------------------------------------
proc lp_show::_init { } {
    help::register "synopsys::lp_show" "lp_show::help"
}


namespace eval lp_show { _init }   ;# force initial settings

;#
;#  Parse the arguments to 'synopsys::lp_show'
;#  Store the information in the 'Var' array
;#
proc lp_show::_parseOptions { args } {
    variable Var

    array unset Var

    set argCount [ llength $args ]

    set flag [lindex $args 0]

    # String not present implies error condition
    if { ![string length $flag] } {
        return -code error [synUtils::ucliMsgReport UCLI-063 "\"$args\"" lp_show]
    }

    switch -glob -- $flag {
        -power_top {
            set Var(type) "power_top"
            if {$argCount > 1} {
                set msg "'<-power_top>'"
                return -code error [synUtils::ucliMsgReport UCLI-008  $flag $msg lp_show]
            }
        }
        -all_power_domains {
            set Var(type) "all_power_domains"
            if {$argCount != 1 && $argCount != 3} {
                set msg "'<-all_power_domains> [-scope <scopeName>]'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            if {$argCount == 3} {
                set type [lindex $args 1]
                if {$type != "-scope"} {
                    set msg "'<-all_power_domains> [-scope <scopeName>]'"
                    return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
                }
                set Var(scope) [getNextArg 1 $argCount $args]
            }
        }
        -all_power_scopes {
            set Var(type) "all_power_scopes"
            if {$argCount != 1} {
                set msg "'<-all_power_scopes>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
        }
        -all_isolations {
            set Var(type) "all_isolations"
            if {$argCount != 1} {
                set msg "'<-all_isolations>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
        }
        -all_retentions {
            set Var(type) "all_retentions"
            if {$argCount != 1} {
                set msg "'<-all_retentions>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
        }
        -all_level_shifters {
            set Var(type) "all_level_shifters"
            if {$argCount != 1} {
                set msg "'<-all_level_shifters>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
        }
        -all_power_switches {
            set Var(type) "all_power_switches"
            if {$argCount != 1} {
                set msg "'<-all_power_switches>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
        }
        -power_ground {
            set Var(type) "power_ground"
            if {$argCount != 3 } {
                set msg "'<-power_ground> <-element> <objectName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set type [lindex $args 1]
            if {$type != "-element"} {
                set msg "'<-power_ground> <-element> <objectName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(element) [getNextArg 1 $argCount $args]
        }
        -power_domain {
            set Var(type) "power_domain"
            if {$argCount != 3 } {
                set msg "'<-power_domain> <-element> <elementName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set type [lindex $args 1]
            if {$type != "-element"} {
                set msg "'<-power_domain> <-element> <elementName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(element) [getNextArg 1 $argCount $args]
        }
        -isolation {
            set Var(type) "isolation"
            if {$argCount != 3 } {
                set msg "'<-isolation> <-domain> <domainName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set type [lindex $args 1]
            if {$type != "-domain"} {
                set msg "'<-isolation> <-domain> <domainName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(domain) [getNextArg 1 $argCount $args]
        }
        -retention {
            set Var(type) "retention"
            if {$argCount != 3 } {
                set msg "'<-retention> <-domain> <domainName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set type [lindex $args 1]
            if {$type != "-domain"} {
                set msg "'<-retention> <-domain> <domainName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(domain) [getNextArg 1 $argCount $args]
        }
        -level_shifter {
            set Var(type) "level_shifter"
            if {$argCount != 3 } {
                set msg "'<-level_shifter> <-domain> <domainName>'"
            }
            set type [lindex $args 1]
            if {$type != "-domain"} {
                set msg "'<-level_shifter> <-domain> <domainName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(domain) [getNextArg 1 $argCount $args]
        }
        -power_switch {
            set Var(type) "power_switch"
            if {$argCount != 3 } {
                set msg "'<-power_switch> <-domain> <domainName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set type [lindex $args 1]
            if {$type != "-domain"} {
                set msg "'<-power_switch> <-domain> <domainName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(domain) [getNextArg 1 $argCount $args]
        }
        -all_supply_sets {
            set Var(type) "all_supply_sets"
            set Var(explicit) 0
            set Var(implicit) 0
            set Var(scope) ""

            for {set idx 1} {$idx < $argCount} {incr idx} {
                set subOpt [lindex $args $idx]
                switch -glob -- $subOpt {
                    -explicit {
                        set Var(explicit) 1
                    }
                    -implicit {
                        set Var(implicit) 1
                    }
                    -scope {
                        set Var(scope) [getNextArg $idx $argCount $args]
                    }
                    -* {
                        return -code error [synUtils::ucliMsgReport UCLI-003 $subOpt lp_show]
                    }
                }
            }

            if { 0 == [string compare $Var(scope) ""] } {
                set msg "'<-all_supply_sets> \[-implicit|-explicit\] <-scope> <scopeName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            if { $Var(explicit) ==0 && $Var(implicit) ==0 } {
                set Var(explicit) 1
                set Var(implicit) 1
            }
        }
        -power_state {
            set Var(type) "power_state"
            set Var(supply_set) ""
            for {set idx 1} {$idx < $argCount} {incr idx} {
                set subOpt [lindex $args $idx]
                switch -glob -- $subOpt {
                    -supply_set {
                        set Var(supply_set) [getNextArg $idx $argCount $args]
                    }
                    -* {
                        return -code error [synUtils::ucliMsgReport UCLI-003 $subOpt lp_show]
                    }
                }
            }
            if { 0 == [string compare $Var(supply_set) ""] } {
                set msg "'<-power_state> <-supply_set> <supply_set_name>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
        }
        -all_psts {
            set Var(type) "all_psts"
            if {$argCount != 1 && $argCount != 3} {
                set msg "'<-all_psts> \[-scope <ScopeName>\]'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            if {$argCount == 3} {
                set type [lindex $args 1]
                if {$type != "-scope"} {
                    set msg "'<-all_psts> \[-scope <ScopeName>\]'"
                    return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
                }
                set Var(scope) [getNextArg 1 $argCount $args]
            }
        }
        -cur_pst_state {
            set Var(type) "cur_pst_state"
            if {$argCount != 3 || [lindex $args 1] != "-pst"} {
                set msg "'<-cur_pst_state> <-pst> <PSTName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(pst) [getNextArg 1 $argCount $args]
        }
        -all_port_states {
            set Var(type) "all_port_states"
            if {$argCount != 3 || [lindex $args 1] != "-port"} {
                set msg "'<-all_port_states> <-port> <SupplyPortName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(port) [getNextArg 1 $argCount $args]
        }
        -info {
            set Var(type) "info"
            set type [lindex $args 1]
            switch -glob -- $type {
                -pst {
                    if {$argCount != 3 } {
                        set msg "'<-info> <-pst> <PSTName>'"
                        return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
                    }
                    set Var(pst) [getNextArg 1 $argCount $args]
                }
                -pst_state {
                    if {$argCount != 5 || [lindex $args 3] != "-pst"} {
                        set msg "'<-info> <-pst_state> <PSTStateName> <-pst> <PSTName>'"
                        return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
                    }
                    set Var(pst_state) [getNextArg 1 $argCount $args]
                    set Var(pst) [getNextArg 3 $argCount $args]
                }
                -port_state {
                    if {$argCount != 5 || [lindex $args 3] != "-port"} {
                        set msg "'<-info> <-port_state> <SupplyPortStateName> <-port> <SupplyPortTName>'"
                        return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
                    }
                    set Var(port_state) [getNextArg 1 $argCount $args]
                    set Var(port) [getNextArg 3 $argCount $args]
                }
                -domain {
                    set Var(domain) [getNextArg 1 $argCount $args]
                }
                -psw {
                    set Var(psw) [getNextArg 1 $argCount $args]
                }
                -iso_strategy {
                    set Var(iso_strategy) [getNextArg 1 $argCount $args]
                }
                -ret_strategy {
                    set Var(ret_strategy) [getNextArg 1 $argCount $args]
                }
                #-element {
                #    set Var(infoelement) [getNextArg 1 $argCount $args]
                #}
                -cell {
                    set Var(cell) [getNextArg 1 $argCount $args]
                }
                -supply_set {
                    set Var(supply_set) [getNextArg 1 $argCount $args]
                }
                default {
                    set msg "'<-info> '"
                    return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
                }
            }
        }
        -psw_state {
            set Var(type) "psw_state"
            if {$argCount != 3 } {
                set msg "'<-psw_state> <-psw> <PowerSwitchName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set type [lindex $args 1]
            if {$type != "-psw"} {
                set msg "'<-psw_state> <-psw> <PowerSwitchName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(psw) [getNextArg 1 $argCount $args]
        }
        -simstate {
            set Var(type) "simstate"
            for {set idx 1} {$idx < $argCount} {incr idx} {
                set subOpt [lindex $args $idx]
                switch -glob -- $subOpt {
                    -supply_set {
                        set Var(supply_set) [getNextArg $idx $argCount $args]
                    }
                    -domain {
                        set Var(domain) [getNextArg $idx $argCount $args]
                    }
                    -* {
                        return -code error [synUtils::ucliMsgReport UCLI-003 $subOpt lp_show]
                    }
                }
            }
        }
        -supply_on {
            set Var(type) "supply_on"
            if {$argCount != 3} {
                set msg "'<-supply_on> <SupplyPadName> <Voltage>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(supply_pad) [getNextArg 0 $argCount $args]
            set Var(voltage) [getNextArg 1 $argCount $args]
        }
        -supply_off {
            set Var(type) "supply_off"
            if {$argCount != 2} {
                set msg "'<-supply_off> <SupplyPadName>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(supply_pad) [getNextArg 0 $argCount $args]
        }
        -mode {
            set Var(type) "mode"
            if {$argCount != 2} {
                set msg "'<-mode> <TCL_LIST || DEFAULT>'"
                return -code error [synUtils::ucliMsgReport UCLI-008 $flag $msg lp_show]
            }
            set Var(mode) [getNextArg 0 $argCount $args]
        }
        -* {
            return -code error [synUtils::ucliMsgReport UCLI-003 $flag lp_show]
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-003 $flag lp_show]
        }
    } ;#switch
}

;#
;#  issue ICL command
;#
proc lp_show::_issueICL {} {

    variable Var

    set scope  [synEnv::getValue scope]
    switch -exact -- $Var(type) {
        power_top {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type)]
        }
        all_power_domains {
            if { [info exists Var(scope)] } {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(scope)]
            }
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type)]
        }
        all_power_scopes {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type)]
        }
        all_isolations {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type)]
        }
        all_retentions {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type)]
        }
        all_level_shifters {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type)]
        }
        all_power_switches {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type)]
        }
        power_ground {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(element)]
        }
        power_domain {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(element)]
        }
        isolation {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(domain)]
        }
        retention {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(domain)]
        }
        level_shifter {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(domain)]
        }
        power_switch {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(domain)]
        }
        all_psts {
            if { [info exists Var(scope)] } {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(scope) ]
            }
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) ]
        }
        cur_pst_state {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(pst) ]
        }
        all_supply_sets {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(scope) $Var(explicit) $Var(implicit)]
        }
        all_port_states {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(port) ]
        }
        power_state {
            return  [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(supply_set)]
        }
        simstate {
            if {[info exists Var(domain)] } {
                return [ synUtils::sendTool2 _icl_lp_show $Var(type) "-domain" $Var(domain)]
            }
            if {[info exists Var(supply_set)] } {
                return [ synUtils::sendTool2 _icl_lp_show $Var(type) "-supply_set" $Var(supply_set)]
            }
        }
        psw_state {
            return [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(psw)]
        }
        info {
            if {[info exists Var(pst)] } {
                if {[info exists Var(pst_state)] } {
                    return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-pst" $Var(pst) "-pst_state" $Var(pst_state)]
                }
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-pst" $Var(pst)]
            }
            if {[info exists Var(port_state)] && [info exists Var(port)] } {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-port_state" $Var(port_state) "-port" $Var(port)]
            }
            if {[info exists Var(domain)] } {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-domain" $Var(domain)]
            }
            if {[info exists Var(psw)] } {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-psw" $Var(psw)]
            }
            if {[info exists Var(iso_strategy)] } {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-iso_strategy" $Var(iso_strategy)]
            }
            if {[info exists Var(ret_strategy)] } {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-ret_strategy" $Var(ret_strategy)]
            }
            #if { [info exists Var(infoelement)] } {
            #    return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-element" $Var(infoelement)]
            #}
            if {[info exists Var(cell)]} {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-cell" $Var(cell)]
            }
            if {[info exists Var(supply_set)]} {
                return  [ synUtils::sendTool2 _icl_lp_show $Var(type) "-supply_set" $Var(supply_set) ]
            }
        }
        supply_on {
            return [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(supply_pad) $Var(voltage)]
        }
        supply_off {
            return [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(supply_pad)]
        }
        mode {
            return [ synUtils::sendTool2 _icl_lp_show $Var(type) $Var(mode)]
        }
    }
}

;# -----------------------------------------------------------
;# lp_show procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'lp_show'
;#-------------------------------------------------------------------


;#  Callable from outside
;#  usage: lp_show::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc lp_show::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manPowerText ] }
        info { append msg [_manPowerInfo ] }
        full { append msg [_manPowerFull ] }
        examples { append msg [_manPowerExamples ] }
        default { append msg [_manPowerInfo] }
    }
    return $msg
}

proc lp_show::_manPowerText { } {
    return "Native Low Power (NLP) related commands"
}

;#
;#  Return the valid options for the command '-info'
;#
proc lp_show::_manPowerInfo { } {
    set msg "[_manPowerText]\n"
    append msg "Usage: \n"
    append msg "[_manPowerPowerTop]\n"
    append msg "[_manPowerAllPowerDomains]\n"
    append msg "[_manPowerAllPowerScopes]\n"
    append msg "[_manPowerAllIsolations]\n"
    append msg "[_manPowerAllRetentions]\n"
    append msg "[_manPowerAllLevelShifters]\n"
    append msg "[_manPowerAllPowerSwitches]\n"
    append msg "[_manPowerPowerDomain]\n"
    append msg "[_manPowerPowerGround]\n"
    append msg "[_manPowerIsolation]\n"
    append msg "[_manPowerRetention]\n"
    append msg "[_manPowerLevelShifter]\n"
    append msg "[_manPowerPowerSwitch]\n"
    append msg "[_manPowerAllPSTs]\n"
    append msg "[_manPowerAllSupplySets]\n"
    append msg "[_manPowerPowerState]\n"
    append msg "[_manPowerPDSimstate]\n"
    append msg "[_manPowerSSSimstate]\n"
    append msg "[_manPowerCurPSTState]\n"
    append msg "[_manPowerAllPortStates]\n"
    append msg "[_manPowerInfoPST]\n"
    append msg "[_manPowerInfoPSTState]\n"
    append msg "[_manPowerInfoPortState]\n"
    append msg "[_manPowerInfoDomain]\n"
    append msg "[_manPowerInfoSwitch]\n"
    append msg "[_manPowerInfoIsoStrategy]\n"
    append msg "[_manPowerInfoRetStrategy]\n"
    #append msg "[_manPowerInfoElement]\n"
    append msg "[_manPowerInfoSupplySet]\n"
    append msg "[_manPowerInfoCell]\n"
    append msg "[_manPowerSupplyOn]\n"
    append msg "[_manPowerSupplyOff]\n"
    append msg "[_manPowerMode]\n"
    return [string trim $msg]
}

;#
;#  Return the valid options for the command lp_show -power_top
;#
proc lp_show::_manPowerPowerTop { } {
    set    msg "    lp_show -power_top \n"
    append msg "        Lists the power top for the given lowpower design.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_power_domains
;#
proc lp_show::_manPowerAllPowerDomains { } {
    set msg "    lp_show -all_power_domains \[-scope <PowerScopeName>\]\n"
    append msg "        Lists all power domains - if a power scope is specified lists all the power domains in the given power scope.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_power_scopes
;#
proc lp_show::_manPowerAllPowerScopes { } {
    set msg "    lp_show -all_power_scopes \n"
    append msg "        Lists all power scopes present in the given lowpower design.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_isolations
;#
proc lp_show::_manPowerAllIsolations { } {
    set msg "    lp_show -all_isolations \n"
    append msg "        Lists all isolation strategies present in the given lowpower design.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_retentions
;#
proc lp_show::_manPowerAllRetentions { } {
    set msg "    lp_show -all_retentions \n"
    append msg "        Lists all retentions present in the given lowpower design.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_level_shifters
;#
proc lp_show::_manPowerAllLevelShifters { } {
    set msg "    lp_show -all_level_shifters \n"
    append msg "        Lists all level shifters present in the given lowpower design.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_power_switches
;#
proc lp_show::_manPowerAllPowerSwitches { } {
    set msg "    lp_show -all_power_switches \n"
    append msg "        Lists all power switches present in the given lowpower design.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -power_domain -element <elemname>
;#
proc lp_show::_manPowerPowerDomain { } {
    set msg "    lp_show -power_domain -element <objectName> \n"
    append msg "        Lists the power domain for the objectName which could be an instance name or node name.\n"
    return $msg
}

;#
;#  TODO Return the valid options for the command lp_show -design_attr
;#
#proc lp_show::_manPowerDesignAttr { } {
#    set msg "    lp_show -design_attr \[-domain <DomainName>|-module <ModuleName>\] \n"
#    append msg "    Shows all design attributes applied globally. If -domain|-module is provided, show attribute for given domain or module.\n"
#}

;#
;#  Return the valid options for the command lp_show -power_ground
;#
proc lp_show::_manPowerPowerGround { } {
    set msg "    lp_show -power_ground -element <objectName> \n"
    append msg "        Lists the power and ground for the objectName which could be "
    append msg "an instance name or node name.\n"
}

;#
;#  Return the valid options for the command lp_show -isolation
;#
proc lp_show::_manPowerIsolation { } {
    set msg "    lp_show -isolation -domain <Power Domain Name> \n"
    append msg "        Lists all the isolation strategies for the given Power Domain. \n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -isolation
;#
proc lp_show::_manPowerIsolation { } {
    set msg "    lp_show -isolation -domain <Power Domain Name> \n"
    append msg "        Lists all the isolation strategies for the given Power Domain. \n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -retention
;#
proc lp_show::_manPowerRetention { } {
    set msg "    lp_show -retention -domain <Power Domain Name> \n"
    append msg "        Lists all the retention strategies for the given Power Domain. \n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -level_shifter
;#
proc lp_show::_manPowerLevelShifter { } {
    set msg "    lp_show -level_shifter -domain <Power Domain Name> \n"
    append msg "        Lists all the level shifter strategies for the given Power Domain. \n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -power_switch
;#
proc lp_show::_manPowerPowerSwitch { } {
    set msg "    lp_show -power_switch -domain <Power Domain Name> \n"
    append msg "        Lists all the power switches for the given Power Domain. \n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_supply_sets
;#
proc lp_show::_manPowerAllSupplySets { } {
    set    msg "    lp_show -all_supply_sets \[-implicit|-explicit\] -scope <PowerScopeName> \n"
    append msg "        Lists all the supply sets for the given Power Scope. \n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -power_state
;#
proc lp_show::_manPowerPowerState { } {
    set    msg "    lp_show -power_state -supply_set <SupplySetName> \n"
    append msg "        Lists the power state for the given Supply Set. \n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -simstate
;#
proc lp_show::_manPowerSSSimstate { } {
    set    msg "    lp_show -simstate -supply_set <SupplySetName> \n"
    append msg "        Lists the simstate for the given Supply Set. \n"
    return $msg
}

proc lp_show::_manPowerPDSimstate { } {
    set    msg "    lp_show -simstate -domain <DomainName> \n"
    append msg "        Lists the simstate for the given Power Domain. \n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_psts
;#
proc lp_show::_manPowerAllPSTs { } {
    set    msg "    lp_show -all_psts \[-scope <ScopeName>\] \n"
    append msg "        Lists all the power state tables. If -scope is provided, show all power state tables under that scope.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -cur_pst_state
;#
proc lp_show::_manPowerCurPSTState { } {
    set    msg "    lp_show -cur_pst_state -pst <PSTName> \n"
    append msg "        Lists the current state of the pst.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -pst
;#
proc lp_show::_manPowerInfoPST { } {
    set    msg "    lp_show -info -pst <PSTName> \n"
    append msg "        Lists the Supply Nets and PST states for the specified PST.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -all_port_states -port
;#
proc lp_show::_manPowerAllPortStates { } {
    set    msg "    lp_show -all_port_states -port <SupplyPortName> \n"
    append msg "        Lists all the port states defined for the supply using add_port_state.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -pst_state -pst
;#
proc lp_show::_manPowerInfoPSTState { } {
    set    msg "    lp_show -info -pst_state <PSTStateName> -pst <PSTName> \n"
    append msg "        Lists the Supply Ports vs the port state info for the specified PST state.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -port_state -port
;#
proc lp_show::_manPowerInfoPortState { } {
    set    msg "    lp_show -info -port_state <SupplyPortStateName> -port <SupplyPortName> \n"
    append msg "        Lists the port state and voltage for the specified port state and port combination.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -domain
;#
proc lp_show::_manPowerInfoDomain { } {
    set    msg "    lp_show -info -domain <DomainName> \n"
    append msg "        Lists the Primary Supplies, Simstate and top level design elements for the power domain.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -iso_strategy
;#
proc lp_show::_manPowerInfoIsoStrategy { } {
    set    msg "    lp_show -info -iso_strategy <IsoStrategyName> \n"
    append msg "        Lists the info for the isolation strategy.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -ret_strategy
;#
proc lp_show::_manPowerInfoRetStrategy { } {
    set    msg "    lp_show -info -ret_strategy <RetStrategyName> \n"
    append msg "        Lists the info for the retention strategy.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -domain
;#
proc lp_show::_manPowerInfoSwitch { } {
    set    msg "    lp_show -info -psw <SwitchName> \[-psw_state\]\n"
    append msg "        Lists the input/output supply ports, control ports, ack ports, switch states for the power switch.\n"
    append msg "        -psw_state also lists the current switch state for the power switch.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -element
;#
#proc lp_show::_manPowerInfoElement { } {
#    set    msg "    lp_show -info -element <Signal/Module/InstanceName> \n"
#    append msg "        Lists the infomation of the given signal/module/instance .\n"
#    return $msg
#}

;#
;#  Return the valid options for the command lp_show -info -cell
;#
proc lp_show::_manPowerInfoCell { } {
    set    msg "    lp_show -info -cell <CellName> \n"
    append msg "        Lists the info for the Cell.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -info -supply_set
;#
proc lp_show::_manPowerInfoSupplySet { } {
    set    msg "    lp_show -info -supply_set <SupplySetName> \n"
    append msg "        Lists the info for the Supply Set.\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -supply_on
;#
proc lp_show::_manPowerSupplyOn { } {
    set    msg "    lp_show -supply_on <SupplyPadName> <voltage> \n"
    append msg "        Sets the given supply pad to the mentioned voltage\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -supply_off
;#
proc lp_show::_manPowerSupplyOff { } {
    set    msg "    lp_show -supply_off <SupplyPadName>\n"
    append msg "        Resets the supply for the given supply pad\n"
    return $msg
}

;#
;#  Return the valid options for the command lp_show -mode
;#
proc lp_show::_manPowerMode { } {
    set    msg "    lp_show -mode <TCL_LIST || DEFAULT>\n"
    append msg "        Sets the mode to TCL_LIST or DEFAULT\n"
    return $msg
}

;#
;#  lp_show examples
;#
proc lp_show::_manPowerExamples {} {
    set prompt [help::getPrompt]
    append msg "$prompt" "lp_show -power_top \n"
    append msg "$prompt" "lp_show -all_power_domains \n"
    append msg "$prompt" "lp_show -all_power_scopes \n"
    append msg "$prompt" "lp_show -all_isolations \n"
    append msg "$prompt" "lp_show -all_retentions \n"
    append msg "$prompt" "lp_show -all_level_shifters \n"
    append msg "$prompt" "lp_show -all_power_switches \n"
    append msg "$prompt" "lp_show -all_power_domains -scope /tb/dut \n"
    append msg "$prompt" "lp_show -power_domain -element /tb/top/inst1 \n"
    append msg "$prompt" "lp_show -power_ground -element /tb/top/inst1 \n"
    append msg "$prompt" "lp_show -isolation -domain /tb/top/PD1 \n"
    append msg "$prompt" "lp_show -retention -domain /tb/top/PD1 \n"
    append msg "$prompt" "lp_show -level_shifter -domain /tb/top/PD1 \n"
    append msg "$prompt" "lp_show -power_switch -domain /tb/top/PD1 \n"
    append msg "$prompt" "lp_show -all_supply_sets -explicit -implicit -scope /tb/top \n"
    append msg "$prompt" "lp_show -power_state -supply_set /tb/top/PD1.primary \n"
    append msg "$prompt" "lp_show -simstate -domain /tb/top/PD1 \n"
    append msg "$prompt" "lp_show -simstate -supply_set /tb/top/PD1.primary \n"
    append msg "$prompt" "lp_show -all_psts -scope tb/dut \n"
    append msg "$prompt" "lp_show -cur_pst_state -pst tb/dut/pst \n"
    append msg "$prompt" "lp_show -all_port_states -port tb/dut/VDD \n"
    append msg "$prompt" "lp_show -info -pst tb/dut/pst \n"
    append msg "$prompt" "lp_show -info -pst_state ALL_HV1 -pst tb/dut/pst \n"
    append msg "$prompt" "lp_show -info -port_state MV -port tb/dut/VDD \n"
    append msg "$prompt" "lp_show -info -domain tb/top/PD1 \n"
    append msg "$prompt" "lp_show -info -psw tb/top/PSW \n"
    append msg "$prompt" "lp_show -info -iso_strategy tb/top/ISO1 \n"
    append msg "$prompt" "lp_show -info -ret_strategy tb/top/RET1 \n"
    #append msg "$prompt" "lp_show -info -element tb/dut/pst \n"
    append msg "$prompt" "lp_show -info -supply_set /tb/top/PD.primary \n"
    append msg "$prompt" "lp_show -info -cell /tb/dut/cellInst \n"
    append msg "$prompt" "lp_show -supply_on VDD 1.2 \n"
    append msg "$prompt" "lp_show -supply_off VDD \n"
    append msg "$prompt" "lp_show -mode TCL_LIST \n"
    return $msg
}

;#
;#  power examples
;#
proc lp_show::_manPowerFull {} {
    set msg "[_manPowerInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manPowerExamples]"
    return $msg
}

;#
;#  Check if the next argument starts with a dash '-'
;#    if yes then return
;#    else place the 'argument' in item array
;#
proc lp_show::getNextArg { idx arglen argsList } {

    ;# there isn't another argument specified
    if { $arglen <= [expr $idx + 1] } { return }

    incr idx;
    set element [lindex $argsList $idx]
    # return empty string if next arg starts with dash '-'
    if { [string equal -length 1  $element "-"] } {return}
    ;#puts "ELEMENT is '$element'"
    return $element
}
