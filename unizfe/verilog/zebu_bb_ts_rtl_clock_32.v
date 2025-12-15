(* zebu_model *)
module zebu_bb_ts_rtl_clock_32 (ts_g_min, ts_g_en, ts_l_min, ts_l_rdy);
output [31:0] ts_g_min;
output ts_g_en;
input [31:0] ts_l_min;
input ts_l_rdy;
endmodule
