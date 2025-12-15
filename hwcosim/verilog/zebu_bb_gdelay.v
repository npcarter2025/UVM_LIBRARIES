/********************************************************
 * File:        zebu_bb_gdelay.v
 *              Output the time delta of next event.
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/26
 ********************************************************/
(* origName="zebu_bb_gdelay" *)
module zebu_bb_gdelayTemplate (out);
parameter BITSIZE = 24;
output [BITSIZE-1:0] out;

  assign out = XLSim_glbl.ts_g_min;

endmodule
