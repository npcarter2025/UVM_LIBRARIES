set UTF_PATH "$::env(VCS_HOME)/etc/unizfe/utf"

if { [file isdirectory $UTF_PATH] != 1 } {
    #make it work in dev builds as well.
    set UTF_PATH "$::env(VCS_HOME)/radify-src/unizfe/utf"
}
if { ! [info exists ::env(UTF_DUMP_DIR)] } {
    set ::env(UTF_DUMP_DIR) [pwd]
}
source "$UTF_PATH/common.tcl"

set ZEMI4_XTOR_PRESENTS "no"
set HDL_COSIM_PRESENT "no"

rename puts orig_puts

proc puts { args } {
}

proc unknown { args } {
    return "\[$args\]"
}

proc xtors { args } {
    global ZEMI4_XTOR_PRESENTS

    set argc [llength $args]
    set i 0
    while { $i < $argc } {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -type {
                set origVal [lindex $args [incr i]]
                set val [string tolower $origVal]
                switch -exact -- $val {
                    zemi4 {
                        set ZEMI4_XTOR_PRESENTS "yes"
                        break
                    }
                    default {}
                }    
            }
            default {}
        }
        incr i
    }
}

proc hdl_cosim { args } {
    global HDL_COSIM_PRESENT
    set HDL_COSIM_PRESENT "yes"
}
