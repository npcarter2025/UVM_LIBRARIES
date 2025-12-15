#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    tblog.tcl
#    Summary: This functionality has been deprecated for 15.09.  Use msglog instead.

package require Tcl 8.3

package provide tblog 1.0

;#
;#  Extend the 'synopsys' package to support 'tblog'
;#
namespace eval synopsys {

    proc tblog { args } {
        return -code error [synUtils::ucliMsgReport  VPD_OBSOLETE  "UCLI tblog command" "The UCLI tblog command" "UCLI msglog command" ]
    }

}  ;# end of namespace

