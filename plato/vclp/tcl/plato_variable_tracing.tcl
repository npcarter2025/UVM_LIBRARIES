######## To support mixed add_power_state syntax ########################################################################
namespace eval plato {
    array set APS { 20 snps_upf_2_0_add_power_state 21 snps_upf_2_1_add_power_state}
    array set SPA { 20 snps_upf_2_0_set_port_attributes 21 snps_upf_2_1_set_port_attributes}
    array set SDA { 20 snps_upf_2_0_set_design_attributes 21 snps_upf_2_1_set_design_attributes}
    array set MRC { 20 snps_upf_2_0_map_retention_cell 21 snps_upf_2_1_map_retention_cell}
}

proc plato::tcl_getArrayValueAsList {&array_var} {
    upvar 1 ${&array_var} var;
    set array_var_list "";
    if {[array exists var]} {
        foreach {key value} "[array get var ]" {
            lappend array_var_list "$key $value";
        }
    } else {
        lappend array_var_list "$var";
    }
    return $array_var_list;
}

proc plato::getAllGlobalsAsList {} {
    set globals_value_list "";
    foreach varname [lsort [info globals]] {
        upvar "#0" $varname var
        lappend globals_value_list "$varname [getArrayValueAsList var]"
    }
    return $globals_value_list
}



proc plato::add_power_state_version args {
    #puts "plato::add_power_state_version : $args"
    set len [llength $args]

    set stateIdx [lsearch -exact $args -state]
    if { $stateIdx < 0 } {
        return 20
    }

    incr stateIdx 1
    if { $stateIdx >= $len } {
        return 20
    }

    # state value 1
    set stateValue [lindex $args $stateIdx]
    if { [llength $stateValue ] > 1 } {
        set stateValue [string trimleft $stateValue]
        # Currently default add_power_state processor is 2.0, so when the first string start with '-', we return 20 for purpose of minimum impact on regression
        if { [string index $stateValue 0] == "-" } {
            return 20
        }
        return 21
    }

    # state value 2
    incr stateIdx 1
    if { $stateIdx >= $len } {
        return 21
    }

    set stateValue [lindex $args $stateIdx]
    if { [llength $stateValue ] == 1 } {
        # When $stateValue is -supply|-domain|-complete, we return 2.1, default 2.0
        switch -exact $stateValue {
            -supply {
                return 21
            }
            -domain {
                return 21
            }
            -complete {
                return 21
            }
            -state {
                return 21
            }
            default {
                return 20
            }
        }
    }

    return 20
}

SNPS_rename add_power_state snps_upf_2_0_add_power_state
# TRICKY:  keep add_power_state proc body in 1 line, avoid line number caculation offset issue based on call stack
proc add_power_state args {uplevel $plato::APS([eval plato::add_power_state_version $args ]) $args}

######## To support mixed set_port_attributes syntax ########################################################################
proc plato::set_port_attributes_version args {
    set len [llength $args]

    set attrIdx [lsearch -exact $args -attribute]
    if { $attrIdx < 0 } {
        return 20
    }

    incr attrIdx 1
    if { $attrIdx >= $len } {
        return 20
    }

    # attribute value 1
    set attrValue [lindex $args $attrIdx]
    if { [llength $attrValue ] > 1 } {
        return 21
    }

    return 20
}

SNPS_rename set_port_attributes snps_upf_2_0_set_port_attributes
# TRICKY:  keep set_port_attributes proc body in 1 line, avoid line number caculation offset issue based on call stack
proc set_port_attributes args {uplevel $plato::SPA([eval plato::set_port_attributes_version $args ]) $args}

######## To support mixed set_design_attributes syntax ########################################################################
proc plato::set_design_attributes_version args {
    #puts "plato::set_design_attributes_version : $args"
    set len [llength $args]

    set attrIdx [lsearch -exact $args -attribute]
    if { $attrIdx < 0 } {
        return 20
    }

    incr attrIdx 1
    if { $attrIdx >= $len } {
        return 20
    }

    # attribute value 1
    set attrValue [lindex $args $attrIdx]
    if { [llength $attrValue ] > 1 } {
        return 21
    }

    return 20
}

SNPS_rename set_design_attributes snps_upf_2_0_set_design_attributes
# TRICKY:  keep set_design_attributes proc body in 1 line, avoid line number caculation offset issue based on call stack
proc set_design_attributes args {uplevel $plato::SDA([eval plato::set_design_attributes_version $args ]) $args}

######## To support mixed map_retention_cell syntax ########################################################################
proc plato::map_retention_cell_version args {
    #puts "plato::map_retention_cell_version : $args"
    set len [llength $args]

    set portmapIdx [lsearch -exact $args -port_map]
    if { $portmapIdx >= 0 } {
        return 21
    }

    return 20
}

SNPS_rename map_retention_cell snps_upf_2_0_map_retention_cell
# TRICKY:  keep map_retention_cell proc body in 1 line, avoid line number caculation offset issue based on call stack
proc map_retention_cell args {uplevel $plato::MRC([eval plato::map_retention_cell_version $args ]) $args}

################################################################################################################################

# TRICKY:  keep trace proc body in 1 line, avoid line number caculation offset issue based on call stack
#proc plato::traceProcEnter args { snps_tcl_trace_proc enter }
#proc plato::traceUpfCommandEnter args { snps_tcl_trace_upf_command enter }
#proc plato::traceUpfCommandLeave args { snps_tcl_trace_upf_command leave }
#proc plato::traceSetCommand args { uplevel 1 snps_tcl_trace_var }
#proc plato::traceArrayCommand args { uplevel 1 snps_tcl_trace_var }
#proc plato::traceForeachCommand args { uplevel 1 snps_tcl_trace_var }

#foreach cmd [snps_all_upf_commands] {
#    trace add execution $cmd enter plato::traceUpfCommandEnter
#    trace add execution $cmd leave plato::traceUpfCommandLeave
#}

#if { [ snps_disable_variable_tracing ] == 0 } {
#    trace add execution set enter plato::traceSetCommand
#    trace add execution array enter plato::traceArrayCommand
#    trace add execution foreach enter plato::traceForeachCommand
#}

#trace add execution proc enter plato::traceProcEnter
