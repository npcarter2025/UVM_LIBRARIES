set UTF_PATH "$env(VCS_HOME)/etc/unizfe/utf"

if { [file isdirectory $UTF_PATH] != 1 } {
    #make it work in dev builds as well.
    set UTF_PATH "$env(VCS_HOME)/radify-src/unizfe/utf"
}

## \ingroup blackbox
proc blackbox {args} {}
## \ingroup converged_flow
proc converged_flow {args} {}
## \ingroup set_sram_trace
proc set_sram_trace {args} {}
## \ingroup clocks
proc clocks {args} {}
## \ingroup keep_rtl_read
proc keep_rtl_read {args} {}
## \ingroup keep_rtl_write
proc keep_rtl_write {args} {}
## \ingroup optimization
proc optimization {args} {}
## \ingroup power_profile
proc power_profile {args} {}
## \ingroup set_global_false_path
proc set_global_false_path {args} {}
## \ingroup set_power_estimation
proc set_power_estimation {args} {}
## \ingroup synplifypro_synthesis
proc synplifypro_synthesis {args} {}
## \ingroup synthesis
proc synthesis {args} {}
## \ingroup system_tasks
proc system_tasks {args} {}
## \ingroup csa
proc csa {args} {}
## \ingroup zcei
proc zcei {args} {}
## \ingroup scemi
proc scemi {args} {}
## \ingroup zgate
proc zgate {args} {}
## \ingroup zinject
proc zinject {args} {}
## \ingroup profile
proc profile {args} {}
## \ingroup memory_preferences
proc memory_preferences {args} {}
## \ingroup assertion_synthesis
proc assertion_synthesis {args} {}
## \ingroup ztopbuild
proc ztopbuild {args} {}
## \ingroup dpi_synthesis
proc dpi_synthesis {args} {}
## \ingroup defmapping
proc defmapping {args} {}
## \ingroup create_new_target
proc create_new_target {args} {}
## \ingroup pbuild
proc pbuild {args} {}

set empty_utf_commands {
    __tl_wrapped_force_dyn
    advanced_files
    architecture_file
    assertion_synthesis
    blackbox
    clock_config
    clock_delay
    clocks
    cluster_constraint
    clustering
    code_coverage
    compile
    coverage
    create_clock
    create_generated_clock
    create_new_target
    csa
    debug
    defmapping
    design
    design_size
    disk_space_checker
    dpi_synthesis
    dummy_check_cci
    eco
    enabledpisynthesis
    enabledpisynthesispermodule
    encrypted_mod
    environment
    force
    forceflops
    force_split_inout
    fpga
    fusa
    global_db
    grid_cmd
    grid_engine
    grid_task_association
    GridTaskAssociation
    hdl_cosim
    keep_rtl_read
    keep_rtl_write
    load_edif
    memories
    memory_preferences
    modular_compile
    read_sdc
    transparent_latch
    nfs_settings
    optimization
    parff
    pbuild
    performance
    post_compile_command
    power_profile
    pre_compile_command
    probe_config
    probe_signals
    profile
    reg_init
    run_manager
    scemi
    set_app_var
    set_clock_groups
    set_cto_clock_groups
    set_dualedge
    set_false_path_from
    set_false_path_to
    set_global_false_path
    set_hwtop
    set_max_hard_xdr_limit
    set_perf_flow
    set_power_estimation
    set_power_profile
    set_sw_control_signal
    set_trigger
    set_zcei_partition
    signature
    simxl
    simxl_allow_concurrent
    simxl_enable_zdpi
    simxl_move_tf_to_tb
    simxl_move_to_tb
    simxl_set_hwtop
    simxl_xlbram
    move_initial_to_sw
    smart_zice_config
    sweepsystasks
    sweepsystasksinsva
    synplifypro_synthesis
    synthesis
    synthesis_preferences
    system_tasks
    timing_analysis
    timing_constraint
    tristate
    use_vcs_verdi_flow
    vcs_exec_command
    verilog_force_release
    wire_resolution
    xtors
    zcei
    zemi3
    zemi4
    zforce
    zgate
    zinject
    zpar
    ztime
    ztopbuild
    zview
}

foreach cmd $empty_utf_commands {
    proc ${cmd} { args } {}
}

source "$UTF_PATH/empty_pre_utf.tcl"
source "$UTF_PATH/empty_zCui.tcl"
source "$UTF_PATH/empty_vcs.tcl"
source "$UTF_PATH/empty_zfast.tcl"
source "$UTF_PATH/empty_zTopBuild.tcl"
source "$UTF_PATH/empty_zTopBuild_netlist.tcl"
source "$UTF_PATH/empty_zTopClustering.tcl"
source "$UTF_PATH/empty_zTime.tcl"
source "$UTF_PATH/empty_zTime_report.tcl"
source "$UTF_PATH/empty_zPar.tcl"
source "$UTF_PATH/empty_zMem.tcl"
source "$UTF_PATH/empty_vcs_ucp.tcl"
source "$UTF_PATH/empty_xcui.tcl"
source "$UTF_PATH/empty_pBuild.tcl"

## \ingroup create_new_target
proc create_new_target {args} {
    #This is a unique empty declaration for this unique command
    #which need to effect ALL lib_*.tcl file
}

proc utf__evaluate_default_generated_commands {args} {
    #This is needed for cpp utftranslator since
    # it is used inside default_commands.tcl which is evaluated without
    # evaluating common.tcl first (as in the current framework).
}

set __utf_DisableWarnings 0

proc performance_objective_internal_zebu { objective } {
    # empty implementation, overriden in zebu default command file
}

proc compile_macro_wrapper {wrapperproc args} {
    proc witharg {argname argvar code} {
        upvar 1 args args
        upvar 1 wrapperproc wrapperproc
        set idx [lsearch $args $argname]
        if {$idx >= 0} {
            set next [expr $idx + 1]
            if {$next < [llength $args]} {
                set v [lindex $args $next]
                global __utf_DisableWarnings
                set __utf_DisableWarnings 1
                eval $code
                set __utf_DisableWarnings 0
            }
        }
    }
    witharg -objective v {
        performance_objective_internal_zebu $v
        switch -exact -- [string tolower $v] {
            fast_turn_around {
                synthesis -advanced_command {Compile:MinLut6ToRemap=10000}
                synthesis -advanced_command {Compile:TargetLUT6Ratio=0.2} 
                synthesis -advanced_command {Compile:PLY:EncMuxThreshold=16}
                synthesis -advanced_command {Compile:ChunkLogicThreshold=24}
                memory_preferences -ramlut_to_bram_threshold 1
                memories -zmem_size_threshold 1000
                memory_preferences -zmem_clock_frequency 50
                clock_config -clock_name driverfrequency -frequency "5Mhz"
                clock_config -clock_name masterfrequency -frequency "50Mhz"
                clock_config -clock_name xclkfrequency -frequency "450MHz"
            }
        }
    }
    $wrapperproc {*}$args
}

proc debug_macro_wrapper {wrapperproc args} {
    proc witharg {argname argvar code} {
        upvar 1 args args
        upvar 1 wrapperproc wrapperproc
        set idx [lsearch $args $argname]
        if {$idx >= 0} {
            set next [expr $idx + 1]
            if {$next < [llength $args]} {
                set v [lindex $args $next]
                global __utf_DisableWarnings
                set __utf_DisableWarnings 1
                eval $code
                set __utf_DisableWarnings 0
            }
        }
    }
    witharg -offline_debug_params v {
        set l [split [regsub -all { } [string tolower $v] {}] { =,}]
        if { [llength $l] % 2 == 0 } {
            set d [dict create {*}$l]
            if { [dict exists $d incl_xtors] } {
                set enable [dict get $d incl_xtors]
                debug_macro_wrapper $wrapperproc -enable_offline_debug_new_zprd $enable
            }
        }
    }
    witharg -csa v {
        if {$v} {
            debug_macro_wrapper $wrapperproc -waveform_reconstruction_params CSA=$v
        }
    }
    witharg -all v {
        if {$v} {
            debug_macro_wrapper $wrapperproc -waveform_reconstruction t -offline_debug t -verdi_db true
        }
    }
    witharg -offline_debug v {
        set hwtopports [expr {$v ? "all" : "none"}]
	debug_macro_wrapper $wrapperproc -set_dyn_probes_on_memory_ios $v -set_dyn_probes_on_dut_ios $v -enable_hwtop_ports_access $hwtopports
	if ($v) {
	    debug_macro_wrapper $wrapperproc -waveform_reconstruction true
	}
    }
    witharg -use_offline_debug v {
        set hwtopports [expr {$v ? "all" : "none"}]
        debug_macro_wrapper $wrapperproc -set_dyn_probes_on_memory_ios $v -set_dyn_probes_on_dut_ios $v -enable_hwtop_ports_access $hwtopports
    }
    $wrapperproc {*}$args
}
