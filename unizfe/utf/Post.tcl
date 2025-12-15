# Post file for all tools
#

# ATE-
if { [ namespace exists ATE ] && [info exists UTF_SYMBOLS_DB(ATE::ATE_flag)] } { 
    namespace import ::ATE::*
    # Dump and sort ATE map 
    if { $UTF_SYMBOLS_DB(ATE::ATE_flag) == "COLLECT" } { 
        set ATE_Map $UTF_SYMBOLS_DB(ATE::ATE_path)/.ATE_map.tcl
        set ATE_Map_tmp $ATE_Map.old
        ::ATE::ATE_dumpMap
        file rename -force $ATE_Map $ATE_Map_tmp
        # This will sort the mapping but will keep the first 4 lines on top.
        # This is needed since they set variables used later.
        utf__ATE__exec head -4 $ATE_Map_tmp > $ATE_Map
        utf__ATE__exec tail -n +5 $ATE_Map_tmp | sort -u >> $ATE_Map
    }
}
# End ATE
