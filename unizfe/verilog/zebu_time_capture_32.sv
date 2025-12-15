`define BITSIZE 32
(* ignore_time_scale = 1 *)
(* zebu_model *)
module zebu_time_capture_32(zebu_zcei_composite_clk);
      
`include "zebu_time_capture_guts.sv"
   zebu_bb_gdelay_32 zebu_bb_gdelay(global_delay);

endmodule
`undef BITSIZE
