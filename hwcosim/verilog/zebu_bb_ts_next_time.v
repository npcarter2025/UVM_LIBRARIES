/********************************************************
 * File:        zebu_bb_ts_next_time.v
 *              Next time stamp.
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/05
 ********************************************************/
(* origName="zebu_bb_ts_next_time" *)
module zebu_bb_ts_next_timeTemplate (ts_time);
  output [63:0] ts_time;
  
  // Valid before uclock rising edge
  assign ts_time = XLSim_glbl.ts_g + XLSim_glbl.ts_g_min;
 
endmodule
 
