package require Tcl 8.3
package provide snps_show_pretty 1.0

namespace eval snps_show_pretty {
    variable opts   ;# array containing args from cmd line
    variable element ;# list containing all hierarchical elements of design and tb
}
proc ::snps_show_pretty::show_pretty {args} {
    variable opts
    variable element
    array set opts { -filter {} -scope {} -depth {} -module {} -limit {} -radix {} -others {} }
    array set element { name {} base_type {} type {} children {} value {} match {} }
    array set child { name {} base_type {} type {} children {} value {} match {} c_match {} }
    set done 0
    set match 0
    set printtabs {}
    set opts(-radix) "symbolic" ;#default radix set to symbolic

    while {[llength $args]} {
        set arg [lindex   $args 0]
        set args [lreplace $args 0 0]

        switch -regexp -- $arg {
            "-help" {
                set done 1;
                set r  " show -pretty \[-depth <level>\] \[-radix <radix> \] \n "
                append r " <level> is int and by default <level> is 1.  \n "
                append r "  <radix> is one of ( binary | decimal | octal | hexadecimal | symbolic ) and by default the radix is symbolic. \n"
                append r "  The usage model is: show -pretty -depth 3 -radix binary,  where -depth and -radix options are optional "
                return $r
            }
            "-depth" {
                set opts(-depth) [lindex $args 0]
                set args [lreplace $args 0 0]
            }
            "-radix" {
                set opts(-radix) [lindex $args 0]
                set args [lreplace $args 0 0]
            }
            "[a-zA-Z]+" {
                set opts(-filter) [concat $opts(-filter) $args]
            }
            default {
            }
        }
    }

    if { $done != 1 } {
        if {[string length $opts(-scope)] == 0} {
            set opts(-scope) [scope]
        }
        set element(name) $opts(-scope)
        set type [lindex [synopsys::show -type $opts(-scope)] 1]
        set base_type [lindex $type 0]
        set real_type [lindex $type end]
        set element(type) $real_type
        set element(base_type) $base_type
        set value {}
        set element(value) $value
        if { [regexp $opts(-filter) $element(name)] } {
            set match 1
            set element(match) 1
        }

        set a_list [eval synopsys::show]
        if {[string length $opts(-depth)] == 0} {
            set opts(-depth) 1
        }
        foreach item $a_list {
            array set child { name {} base_type {} type {} children {} value {} match {} c_match {} }
            get_child $item $opts(-depth) child $match
            if { $child(match) == 1 || $child(c_match) == 1 } {
                set element(c_match) 1
                lappend element(children) [array get child]
            }
        }
        print_element element
    }
}

proc ::snps_show_pretty::get_child {item depth child match_p} {
    variable opts
    upvar 1 $child element
    array set child_element { name {} base_type {} type {} children {} value {} match {} c_match {} }
    set type [lindex [synopsys::show -type $item] 1]
    set base_type [lindex $type 0]
    set value {}
    set match 0
    set real_type {}
    if { [regexp $opts(-filter) $item ] } {
        set match 1
        set element(match) 1
    } elseif { $match_p == 1 } {
        set match 1
    } else {
        set match 0
    }

    if { $base_type == "BASE" && $match == 1} {
        set real_type [lindex $type 2]
        if { $real_type == "string" } {
            set value [get $item]
        } else {
            set value [get $item -radix $opts(-radix)]
        }
        set element(name) $item
        set element(base_type) $base_type
        set element(type) $real_type
        set element(value) $value
        set element(c_match) 1
    } elseif { $base_type == "VECTOR"  && $match == 1} {
        set value [get $item -radix $opts(-radix)]
        set real_type [lindex $type 3]
        set size [lindex $type 2]
        set element(name) $item
        set element(base_type) $base_type
        set element(type) [concat $real_type $size]
        set element(value) $value
        set element(c_match) 1
    } elseif { $base_type == "ENUM" && $match == 1 } {
        set value [get $item]
        set enum_name [lindex $type 1]
        set enum_items [lindex $type 2]
        foreach enum_item $enum_items {
            set item_value [lindex $enum_item 1]
            set item_name [lindex $enum_item 0]
            if { $value == $item_value } {
                set value "[lindex $enum_item 0] ($item_value)"
            }
        }
        set element(name) $item
        set element(base_type) $base_type
        set element(type) [concat $enum_name \(size\)]
        set element(value) $value
        set element(c_match) 1
    } elseif {[lsearch {ARRAY_PACKED ClockingIODecl Clocking} $base_type] >=0 && $match == 1 } {
        set value [get $item]
        set element(name) $item
        set element(base_type) $base_type
        set element(type) $base_type
        set element(value) $value
        set element(c_match) 1
    } elseif {[lsearch {INSTANCE } $base_type] >=0 } {
        set real_type [lindex $type end]
        set element(name) $item
        set element(base_type) $base_type
        set element(type) $real_type
        set element(value) $value
        incr depth -1
        if { $depth > 0 } {
            set new_list [synopsys::show $item]
            if { [llength $new_list] > 0 } {
                set change_scope "[scope $item]"
                foreach item $new_list {
                    array set child_element { name {} base_type {} type {} children {} value {} match {} c_match {} }
                    get_child $item $depth child_element $match
                    if { $child_element(match) == 1 || $child_element(c_match) == 1 } {
                        set element(c_match) 1
                        lappend element(children) [array get child_element]
                    }
                }
                set change_scope "[scope -up 1]"
            }
        }
    } elseif {[lsearch {MODPORT } $base_type] >=0 } {
        set real_type [lindex $type 1]
        set element(name) $item
        set element(base_type) $base_type
        set element(type) $real_type
        incr depth -1
        if { $depth > 0 } {
            set new_list [synopsys::show $item]
            if { [llength $new_list] > 0 } {
                set change_scope "[scope $item]"
                foreach item $new_list {
                    get_child $item $depth child_element $match
                    if { $child_element(match) == 1 || $child_element(c_match) == 1 } {
                        array set child_element { name {} base_type {} type {} children {} value {} match {} c_match {} }
                        set element(c_match) 1
                        lappend element(children) [array get child_element]
                    }
                }
                set change_scope "[scope -up 1]"
            }
        }
    } elseif {[lsearch { RefObj } $base_type] >=0  && $match == 1} {
        set value [synopsys::show -value $item]
        set element(name) $item
        set element(base_type) $base_type
        set element(type) $base_type
        set element(value) $value
        set element(c_match) 1
    } elseif {[lsearch {CLASS } $base_type] >=0 } {
        set real_type [lindex $type 1]
        set element(name) $item
        set element(base_type) $base_type
        set element(type) [concat $real_type \(class\)]
        incr depth -1
        if { $depth > 0 } {
            set new_list [synopsys::show $item]
            if { [llength $new_list] > 0 } {
                if {[catch { get "$item\.[lindex $new_list 0]" } result]} {
                    if [regexp "VPI-ONAY" $result] {
                        # eval {puts "$item\.[lindex $new_list 0]- null (not yet allocated)"}
                        set element(value) "null"
                    } else {
                    }
                } else {
                    foreach cls_item $new_list {
                        #                           get_child "$item\.$cls_item" $depth child_element
                        array set child_element { name {} base_type {} type {} children {} value {} match {} c_match {} }
                        get_child $cls_item $depth child_element $match
                        if { $child_element(match) == 1 || $child_element(c_match) == 1 } {
                            set element(c_match) 1
                            lappend element(children) [array get child_element]
                        }
                    }
                }
            } else {
            }
        } else {
        }
    } else {
        if {[lsearch {ARRAY ARRAY_QUEUE ARRAY_ASSOC ARRAY_DYNAMIC } $base_type] >=0  && $match == 1} {
            set value [get $item]
            set element(name) $item
            set element(base_type) $base_type
            set packed_type [lindex $type 3]
            if { $packed_type == "CLASS" } {
                set unpacked_type1 [lindex $type 1]
                set unpacked_type2 [lindex $type 2]
                set unpacked_type [concat $unpacked_type1 $unpacked_type2]
                set packed_type "\(class\)"
            } else {
                set unpacked_type [lindex $type 2]
                set packed_type [lrange $type 4 5]
            }
            set element(type) [concat $unpacked_type [lindex $packed_type 1] [list [lindex $packed_type 0]] ]
            set element(value) {}
            set element(c_match) 1
        } elseif { $match == 1 } {
            puts "$base_type is not handled by this script , update the script"
            puts "skipping $item"
        }
    }
}

proc ::snps_show_pretty::print_element {_element {tabs 0}} {
    variable opts
    upvar 1 $_element element
    array set child_element { name {} base_type {} type {} children {} value {} match {} c_match {} }
    for { set i $tabs } {$i > 0} {incr i -1} {
        puts -nonewline "\t"
    }
    puts -nonewline "$element(name)\t"
    #        puts -nonewline "$element(base_type)\t"
    puts -nonewline "$element(type)\t"
    set base_type $element(base_type)
    if {[lsearch {ARRAY ARRAY_QUEUE ARRAY_ASSOC ARRAY_DYNAMIC } $base_type] >=0 } {
        puts ""
    } else {
        puts "$element(value)"
    }
    incr tabs
    if { [llength $element(children)] > 0 } {
        foreach item $element(children) {
            array set child_element $item
            print_element child_element $tabs
        }
    }
}
