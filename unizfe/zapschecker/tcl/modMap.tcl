#!/depot/tcl8.5/bin/tclsh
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
        global foname
        set dot "."
        set scopename "[string trimleft $s $dot]" 
        tid::cd ".$scopename"
        foreach i [tid::lss_zfm] {
            set instance_name [lindex $i 0]
            set new_type [lindex $i 1]
            set new_module [lindex $i 2]
            if { $new_type == "Module" || $new_type == "Interface" || $new_type == "Arch" || $new_type == "UDP"  } { 
                dict set fo($foname) $scopename.$instance_name "$new_module" 
            }
        }
		return "ALL"
	}
};
set at 0
set zwscl {}
set zwgen {}
set root {}
set outfile {}
set fimpath [file dirname [file normalize [info script]]]
set fimname "/../text/internalMods.txt"
set im_fp [open $fimpath$fimname]
set im_data [read $im_fp]
set im_text [split $im_data "\n"]
while { $at < [llength $argv] } {
	set flag [lindex $argv $at]
	switch -exact -- $flag {
		"-root" - "-r" {
			set root [lindex $argv [incr at]]
		}
		"-o" {
			set outfile [lindex $argv [incr at]]
		}
        "-zcuiworkscalene" - "-zwscl" {
			set zwscl [lindex $argv [incr at]]
        }
         "-zcuiworkgeneral" - "-zwgen" {
			set zwgen [lindex $argv [incr at]]
        }
        "-loggingdirectory" - "-logdir" {
			set logdir [lindex $argv [incr at]]
        }
	}
	incr at
}
if { $root == {} } {
	Err "No Root module defined"
}
load libzRtl.so
set log [open "$logdir/modulemap/moduleMapdiff.log" "w"] 
tid::init
tid::load $zwgen
set foname gen
set fo($foname) [dict create]
tid::apply $root -start strav::inScope
tid::init
tid::load $zwscl
set foname scl
set fo($foname) [dict create]
tid::apply $root -start strav::inScope
set finalout [dict create]
foreach item [dict keys $fo(scl)] {
    set key [dict get $fo(scl) $item]
    if {[dict exists $fo(gen) $item]} {
        set value [dict get $fo(gen) $item]
        if {[dict exists $finalout $key]} {
            puts $log "multival,$item,$key,$value"
        }   else {
           dict set finalout $key "$value" 
        }
        dict unset fo(gen) $item
    }  else {
        puts $log "$item is not present in general flow"
    }
}
if {[dict size $fo(gen)] != 0} {
    foreach item [dict keys $fo(gen)] {
        puts $log "$item is not present in scalene flow"
    }
}
close $log
set outmap [open $outfile "w"]
puts $outmap "$root $root"
foreach item [dict keys $finalout] {
    set val [dict get $finalout $item]
    if { $val in $im_text } {} else { puts $outmap "$item $val" }
}
close $outmap
