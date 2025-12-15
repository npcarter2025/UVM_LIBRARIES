##############################################################################
#
#
# FILE:         auxx/syn/.dc_common_procs.tcl
#
# ABSTRACT:     These procedures are part of the PrimeTime and DC
#               user interface.
#               They are loaded by .synopsys_pt.setup and .synopsys_dc.setup.
#
##############################################################################
#
#


##############################################################################
#
#
#  PROCEDURE:   group_variable
#
#  ABSTRACT:    Add a variable to the specified variable group.
#               This command is typically used by the system
#               administrator only.
#
#               Below the proc is the command which creates the command
#               help information and semantic data for the argument.
#
#  RETURNS:     1 if it is successful.
#               error code if the variable does not exist.
#               error code of the variable is already in the group.
#
#  SYNTAX:      group_variable group_name variable_name
#
##############################################################################
#


proc group_variable { args } {
    global _Variable_Groups

    parse_proc_arguments -args $args resarr
    set group $resarr(group)
    set var $resarr(variable_name)

    if { ![info exists _Variable_Groups($group)] } {
        set _Variable_Groups($group) ""
    }

    # Verify that var exists as a global variable

    set cmd "uplevel #0 \{info exists $var\}"
    if { ![eval $cmd] } {
        return -code error "Variable '$var' is not defined."
    }

    # Only add it if it's not already there

    if { [lsearch $_Variable_Groups($group) $var] == -1 } {
        lappend _Variable_Groups($group) $var
    }

    return 1
}

define_proc_attributes group_variable \
        -info "Add a variable to a variable group"  \
        -command_group "Builtins" -permanent -dont_abbrev \
        -define_args {
    {group "Variable group name" group}
{variable_name "Variable name" variable_name}}

##############################################################################
#
#
#  PROCEDURE:   print_variable_group
#
#  ABSTRACT:    Shows variables and their values defined in the given group.

#
#               Below the proc is the command which creates the command
#               help information and semantic data for the argument.
#
#  RETURNS:     1 if it is successful.
#               error code of the variable group does not exist.
#
#  SYNTAX:      print_variable_group group_name
#
##############################################################################
#

proc print_variable_group { args } {
    global _Variable_Groups

    parse_proc_arguments -args $args resarr
    set group $resarr(group)

    if { [string compare $group "all"] == 0 } {
        set cmd "uplevel #0 \{printvar\}"
        return [eval $cmd]
    }

    if { ![info exists _Variable_Groups($group)] } {
        return -code error "Variable group '$group' does not exist."
    }

    # Print out each global variable in the list. To be totally bulletproof,
    # test that each variable in the group is still defined.  If not, remove
    # it from the list.

    foreach var [lsort $_Variable_Groups($group)] {
        set cmd "uplevel #0 \{info exists $var\}"
        if { ![eval $cmd] } {
            # Remove it
            set n [lsearch $_Variable_Groups($group) $var]
            set $_Variable_Groups($group) [lreplace $_Variable_Groups($group) $n $n]
        } else {
            # Print it.
            set cmd "uplevel #0 \{set $var\}"
            set val [eval $cmd]
            echo [format "%-25s = \"%s\"" $var $val]
        }
    }

    return 1
}

define_proc_attributes print_variable_group \
        -info "Print the contents of a variable group"  \
        -command_group "Builtins" -permanent  \
        -define_args {{group "Variable group name" group}}
