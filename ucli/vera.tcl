#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    vera.tcl
#    Summary: Synopsys VERA extensions package
#             Routines associated with VERA
#             For example:
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide vera 1.0

package require stack
package require thread

;# -----------------------------------------------------------
;#  VERA namespace
;# -----------------------------------------------------------
namespace eval vera {

    variable vrTrace 0
}
