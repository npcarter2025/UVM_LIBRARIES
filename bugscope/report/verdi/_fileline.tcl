#!/usr/bin/wish -f

send [lindex $argv 0] "debImport [lindex $argv 1]"
set ret [send [lindex $argv 0] "srcShowFile -file [lindex $argv 1] -line [lindex $argv 2]"]

# $return, 1 for successful, otherwise 0
exit $ret

