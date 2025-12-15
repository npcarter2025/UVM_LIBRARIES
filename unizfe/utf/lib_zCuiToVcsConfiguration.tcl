rename puts orig_puts

proc puts { args } {
}

proc UCSetZfeIsRemoved { args } {
}
proc UCSetVcsDumpDir { args } {
}
proc UCSetZcuiWorkDir { args } {
}
proc UCSetWlsFlow { args } {
}
proc UCSetRevertWlsChoice { args } {
}
proc UCSetFmCheckDebug { args } {
}
proc UCSetLintFlow { args } {
}
proc UCSetVcsVerdiFlow { args } {
}
proc UCSetSWaveFlow { args } {
}
proc SetSEMFlow { args } {
}
proc SetTlsFlowVcsFlags { args } {
}
proc UCSetNoDveFlow { args } {
}
proc UCSetEcoMode { args } {
}
proc UCSetEcoAutoMode { args } {
}
proc UCSetEcoRecompileOnError { args } {
}
proc UCSetEcoReservePorts { args } {
}
proc UCSetArchitecture {args} {
}
proc UCSetOrionFlow { args } {
}
proc UCSetOrionppFlow { args } {
}
proc UCCompMode { args } {
}
proc UCZcuiDutTop { args } {
}
proc UCSetUTFDumpDir { args } {
}
proc UCSetZpfFile { args } {
}
proc UCSetZebuRtlGroup { args } {
}
proc UCSetSimXLFlow { args } {
}
proc UCSetDwbbFpgaUseLibrary { args } {
}
proc UCSetDwbbFpga { args } {
}

proc UCSetUTFFile { args } {
    set argc [llength $args]
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        orig_puts "$arg" 
        incr i
    }
}
proc UCSetOverrideFpga { args } {
}
proc UCSetVCStaticConfigFile { args } {
}
