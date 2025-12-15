`define BITSIZE 24
(* ignore_time_scale = 1 *)
(* zebu_model *)
module zebu_time_capture(zebu_zcei_composite_clk);   

`include "zebu_time_capture_guts.sv"
   zebu_bb_gdelay zebu_bb_gdelay(global_delay);   

endmodule
`undef BITSIZE
