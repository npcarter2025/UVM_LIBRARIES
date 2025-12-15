#!/usr/bin/wish -f

cd [lindex $argv 0]

exec Verdi -tkName [lindex $argv 1] [lindex $argv 2] &

set loopout 1200
while {0 > $loopout} {
    set s [winfo interps]
    if {-1 != [string first [lindex $argv 0] $s]} {
        break;
    }
    after 500
    incr loopout - 1
}

exit 0
