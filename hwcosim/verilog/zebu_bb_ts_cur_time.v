/********************************************************
 * File:        zebu_bb_ts_cur_time.v
 *              Current time stamp.
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/05
 ********************************************************/
(* origName="zebu_bb_ts_cur_time" *)
module zebu_bb_ts_cur_timeTemplate (ts_time);
output [63:0] ts_time;

  assign ts_time = XLSim_glbl.ts_g;

endmodule
