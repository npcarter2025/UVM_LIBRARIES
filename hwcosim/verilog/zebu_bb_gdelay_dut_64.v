/********************************************************
 * File:        zebu_bb_gdelay_dut_64.v
 *              Output the time delta of next event and clock enable status.
 * Author:      Meng-Chyi Lin
 * Date:        2018/04/18
 ********************************************************/
(* origName="zebu_bb_gdelay_dut_64" *)
module zebu_bb_gdelay_dut_64Template (out, out_en);
parameter BITSIZE = 64;
output [BITSIZE-1:0] out;
output out_en;

  assign out = XLSim_glbl.ts_g_min;
  assign out_en = XLSim_glbl.clock_rdy_glbl;

endmodule
