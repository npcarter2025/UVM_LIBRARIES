
# This script traverses the design hierarchy below a given root and
# generate $dumpvars. 
# It is intended to test the $dumpvars support.
# As this is intended for use in tests, we suppress the tid copyright
# notice in order to avoid having to filter version strings out in compares.

proc Err { msg } {
	puts stderr $msg
	exit 1
}

namespace eval strav {

	variable _scopeStack

	set scopeStack {}
	
	proc inScope { s } {
		variable _scopeStack
		lappend _scopeStack $s
        global fo
        set dot "."
        set scopename "[string trimleft $s $dot]"
        puts $fo $scopename
		return "ALL"
	}

	proc outScope { s } {
		variable _scopeStack
		set _scopeStack [lrange $_scopeStack 0 end-1]
	}

	proc node { n } {
        variable _scopeStack
        variable name
        set name "[lindex $_scopeStack end].$n"
        set ti [tid::type $name]
        set dot "."
        set modname "[string trimleft $name $dot]"
        if {![regexp "unnamed" $modname]} {
            global fo
            puts $fo "$modname"
        }


	}
    
}; # end of namespace strav
	
set at 0
set zw {}
set root {}
set verbose 0
set sum 0
set scr 0
set outfile {}

array set _data {
	did 0
	scope 0
	node 0
	neq 0
	errs 0
}

while { $at < [llength $argv] } {
	set flag [lindex $argv $at]
	switch -exact -- $flag {
		"-w" { set zw [lindex $argv [incr at]] }
		"-root" - "-r" {
			set root [lindex $argv [incr at]]
		}
		"-o" {
			set outfile [lindex $argv [incr at]]
		}
        "-zcuiwork" - "-zw" {
			set zw [lindex $argv [incr at]]
        }
		"-verbose" - "-v" {
			set verbose 1
		}
		"-copyright" {
			set scr 1
		}
	}
	
	incr at
}

if { $root == {} } {
	Err "No Root module defined"
}

load libzRtl.so
tid::tap::att "esx::ShowCopyright=$scr"
tid::init
tid::load $zw
set fo [open $outfile "w"] 
tid::apply $root -start strav::inScope -end strav::outScope -nn "strav::node"
close $fo
