#
#    Copyright (c) 2011 Synopsys...
#
#
#    File:    synannex.tcl
#    Summary: Synopsys extension package
#             This package is NOT loaded by default.
#             Users must call "package reguire synannex".
#

package require Tcl 8.3

package require synUtils
package require ucliCore

package provide synannex 1.0

;#
;# Enable synopsys::env(stopReason)
;#
synUtils::stopReason enable

;#
;# Add synopsys::env() values simArgs, simName and simPath
;#
ucliCore::setSimArgs
