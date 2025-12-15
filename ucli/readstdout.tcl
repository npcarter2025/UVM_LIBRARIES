#
# Copyright (c) 2003 Synopsys...
#
# File:    readstdout.tcl
# Summary: Synopsys readstdout package
#          Routine for reading and processing stdout from the tool
#          For example:
#         synopsys::readstdout
#
#    Author:  JHD

package require Tcl 8.3

package provide readstdout 1.0

namespace eval synopsys {

    proc readstdout { args } {

        if { ( [synEnv::getValue state] == "stopped" ) } {
            if { [info exists ucliCore::subjobOut] } {
                set iclRtn [ ucliCore::_getsub $ucliCore::subjobOut]
            }
            if { [info exists ucliCore::subjob_cbug] } {
                set iclRtn [ ucliCore::_getsub $ucliCore::subjob_cbug]
            }
        }

        # return empty output
        return ""
    }
}
