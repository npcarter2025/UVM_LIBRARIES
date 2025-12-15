#!/usr/bin/wish -f
# 
# @return=0, if exists
# @return=1, if not exist
if {[tk appname [lindex $argv 0]] ne [lindex $argv 0]} {
    exit 0
}
exit 1

