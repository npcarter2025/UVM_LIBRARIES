/********************************************************
 * File:        zebu_bb_ts_rtl_clock_32.v
 *              Core module to support configurable clock generator
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/05
 ********************************************************/
(* origName="zebu_bb_ts_rtl_clock_32" *)
module zebu_bb_ts_rtl_clock_32Template (ts_g_min, ts_g_en, ts_l_min, ts_l_rdy);
  parameter BITSIZE = 32;
  output [BITSIZE-1:0] ts_g_min;
  output ts_g_en;
  input [BITSIZE-1:0] ts_l_min;
  input ts_l_rdy;

  zebu_bb_ts_rtl_clock #(BITSIZE) u_zebu_bb_ts_rtl_clock(.ts_g_min(ts_g_min), .ts_g_en(ts_g_en), 
                                                               .ts_l_min(ts_l_min), .ts_l_rdy(ts_l_rdy));
endmodule
