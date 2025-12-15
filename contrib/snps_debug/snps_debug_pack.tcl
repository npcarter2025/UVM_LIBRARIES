package require Tcl 8.3

package require snps_show_compopt
package require snps_show_module
package require snps_show_pretty
package require snps_show_timescale
package require snps_show_time
package require snps_show_hier
package require snps_run_trace
package require snps_verilog_search


package provide snps_debug_pack 1.0

namespace eval snps_debug_pack {
    variable  run_trace_on 0
    variable  num_is_step 0
    variable Step2File 0
    variable FileName ""
}

###### Begin of the new Show command-----------------------------------------------
# note: this namespace is inside synopsys_debug_pack to avoid clashing with
# the synopsys show namespace.
synopsys::alias show snps_debug_pack::show
proc ::snps_debug_pack::show {args} {
    set argCount [ llength $args ]
    set arg_list ""
    set ShowModule ""
    set ShowModule_limit 1
    set ShowModule_FileSearch 0
    set ShowTimescale ""
    array set ShowTime { enable {} unit {} }
    array set ShowHier { enable {} scope {} }
    set ShowDbg 0
    set ShowCompOpt 0
    set arg4dbg ""
    set EnableNewShow 0
    set ShowNoPrefix 0
    if {$argCount != 0} {
        for { set idx 0 } {$idx < $argCount} { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -module {
                    incr idx
                    incr EnableNewShow
                    set ShowModule  [lindex $args $idx]
                    if {$ShowModule == ""} {
                        error "  the module/Entity name is missing"
                    }
                }
                -module_limit {
                    incr idx
                    set ShowModule_limit  [lindex $args $idx]
                    if { ![regexp {[0-9]} $ShowModule_limit] } {
                        error " the wrong value. 0: search all libraries, 1: stop after the first match (defsult) "
                    }
                }
                -file_search {
                    set ShowModule_FileSearch  1
                }
                -timescale {
                    incr idx
                    incr EnableNewShow
                    set ShowTimescale  [lindex $args $idx]
                    if {$ShowTimescale == ""} {
                        error "  the instance name is missing"
                    }
                }
                -time {
                    incr idx
                    incr EnableNewShow
                    set ShowTime(enable) 1
                    set ShowTime(unit)  [lindex $args $idx]
                }
                -hier {
                    #incr idx
                    incr EnableNewShow
                    set ShowHier(enable) 1
                    #set ShowHier(scope)  [lindex $args $idx]
                    set ShowHier(scope)  [lreplace  $args $idx $idx]
                }
                -comp_args {
                    incr idx
                    incr EnableNewShow
                    set ShowCompOpt 1
                }
                -pretty {
                    incr EnableNewShow
                    set ShowDbg 1
                }
                -noprefix {
                    set ShowNoPrefix 1
                }
                default {
                    eval [list lappend arg_list] [lindex $args $idx]
                }
            }
        }
    } else {
        set arg_list ""
        set ShowModule ""
        set ShowTImescale ""
        set ShowDbg 0
        set ShowCompOpt 0
    }

    if { $EnableNewShow > 1 } {
        error "Error: you can not mix these switches \n"
    } elseif { $ShowModule != ""} {
        if {  [llength $arg_list] > 0 } {
            error "Error: You can not use -module and other show switches together $arg_list\n"
        } else {  set r [eval snps_show_module::show_module $ShowModule $ShowModule_limit $ShowModule_FileSearch]}
    } elseif { $ShowDbg == 1 } {
        set r [eval snps_show_pretty::show_pretty  $arg_list]
    } elseif { $ShowCompOpt == 1 } {
        set r [snps_show_compopt::show_compopt]
    } elseif { $ShowTimescale != ""} {
        if {  [llength $arg_list] > 0 } {
            error "Error: You can not use -timescale and other show switches together $arg_list\n"
        } else {  set r [eval snps_show_timescale::show_timescale $ShowTimescale]}
    } elseif { $ShowTime(enable) == 1} {
        if {  [llength $arg_list] > 0 } {
            error "Error: You can use time unit with this switch\n"
        } else {  set r [eval snps_show_time::show_time $ShowTime(unit)]}
    } elseif { $ShowHier(enable) == 1} {
        set r [eval snps_show_hier::show_hier $ShowHier(scope)]
    } elseif { $ShowNoPrefix == 1} {
        set v1 [show $arg_list]
        set v2 [string map {'b ""} $v1]
        set v2 [string map {'h ""} $v2]
        set v2 [string map {'o ""} $v2]
        set r "$v2"
    } else {
        set r [eval synopsys::show $arg_list]
        if { $arg_list == "-help"} {
            set r [help show]
        }
    }
    return $r
}


#-----------------------------------------------------------------
#  help for 'show'
#-----------------------------------------------------------------
helpdoc set { snps_debug_pack::show } {
    brief { Extended version of synopsys::show }
    usage {
        [string trim [subst [helpdoc get synopsys::show usage]]]
        show -module <Module or Entity name> \[-module_limit \]  \[-file_search \]
             Returns PATH to the hdl file and the line number for module/entity declaration
             -module_limit: (0) search all libraries, (1) stop after the first match (defsult)
             -file_search:  use msearch command form this package ( default is UCLI search).
        show -pretty
             Prints show command out put in nicer format.
        show -timescale <instance name>
             Returns timescale for this instance.
        show -time <time unit>
             <unit>: supported units are: <fs> <ps> <ns> <us> <ms> <s>  or <-nounit>
        show -hier <root| scope> \[-depth <0, >100\] \[-file <filename.\]
             executes full hierarchy browsing from <root> or scope.
             -file  : writes the output to a file.
             -depth : sets the number of insatnces to print. ( default value is 100).
                      depth == 0 menas print all instances in the design ( don't use it for a big flat gate level netlist).
        show -comp_args
             Returns VCS compile options
    }
    options { subst }
}

#***************************** Run comamnd
synopsys::alias run snps_debug_pack::run

proc ::snps_debug_pack::run {args} {
    variable run_trace_on
    variable NumIsStep
    variable Step2File
    variable FileName
    set Force_no_trace  0
    set argCount [ llength $args ]
    if {$argCount != 0} {
        # we can not use any run switches with trace except time.
        for { set idx 0 } {$idx < $argCount} { incr idx } {
            set flag [lindex $args $idx]
            switch -regexp -glob -- $flag {
                "-trace" {
                    incr idx
                    set trace_options [lindex $args $idx]
                    if { $trace_options == "enable" } {
                        set run_trace_on 1
                        set r " tracing is enabled. it will have impact on performance. \n"
                        set NumIsStep 0
                        append r  " Usage:  <run> ||  <run 10> || <run 10ns> \n"
                        append r  "         <run -step 10> "
                        return $r
                    } elseif { $trace_options == "disable" } {
                        set run_trace_on 0
                        set NumIsStep 0
                        set r  " tracing is disabled \n"
                        if {$FileName != "" } {
                            close $Step2File
                            set Step2File 0
                            append r " closing $FileName"
                        }
                        return $r
                    } else {
                        set Step2File [open $trace_options w]
                        set FileName $trace_options ; # save the name that we can close it with disable
                        if {$run_trace_on == 0} {
                            set r  " output file name is $trace_options but trace is not enabled. "
                            append r " you need to enable tracing type  <run -help> for more help"
                        } else {
                            set r " tracing is enabled and the ouput will be writen in to the file:  $trace_options"
                        }
                        return $r
                    }
                }
                "-step" {
                    if {$run_trace_on == 0} {
                        error " you didn't enable the tracing: run -trace enable"
                    }
                    incr idx
                    set t1 [lindex $args $idx]
                    if { $t1 <= 0 } {
                        error "you didn't speciy the number of steps or it is zero"
                    } else {
                        set NumIsStep 1
                        set args $t1
                    }
                }
                "-*[a-zA-Z]" {
                    set Force_no_trace 1
                }
            }
        }
    }

    if { $Force_no_trace == 0 && $run_trace_on == 1 } {
        snps_run_trace::run_trace $args $NumIsStep $Step2File
    } else {
        if { $args == "-help"} {
            puts [help run]
        } else {
            eval synopsys::run $args
        }
    }
}
#-----------------------------------------------------------------
#  help for 'run'
#-----------------------------------------------------------------

helpdoc set { snps_debug_pack::run } {
    brief { Extended version of synopsys::run }
    usage {
        [string trim [subst [helpdoc get synopsys::run usage]]]
        run -trace enable|disable  ;# enable trace mode
            you can can only use:
            run || run 10 || run 10 ns|| run -step 10
        run -step < number of steps>: it will call the step command for the given numbers.
            run -step 10: 10 is the number of steps. you need to enable tracing before using it.
        run -trace <file_name> : opens a file and the output of run command will be written into this file.
    }
    options { subst }
}


#***************************** msearch
synopsys::alias msearch  snps_debug_pack::msearch
proc ::snps_debug_pack::msearch {args} {
    if { $args == "-help"} {
        puts [msearch_help info]
    } else {
        eval snps_verilog_search::verilog_search $args
    }
}

helpdoc set { snps_debug_pack::msearch } {
    brief { Extended version of search command }
    usage {
        msearch <string> like : msearch  uvm_port_base
                                msearch "virtual class uvm_port_base"
                                msearch "task get_base_response"
                                msearch "module top"

        Note: It works only for Verilog part of design and not for Vhdl
    }
}
