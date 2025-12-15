/********************************************************
 * File:        zebu_bb_delay_16.v
 *              Schedule time delay.
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/17
 ********************************************************/
(* origName="zebu_bb_delay_16" *)
module zebu_bb_delay_16Template (in, clk, out, inDis, load);
  localparam BITSIZE = 16;
  input [BITSIZE-1:0] in;
  input clk;
  output out;
  input inDis;
  input load;
  
  zebu_bb_delay #(.BITSIZE(BITSIZE)) u_zebu_bb_delay(.in(in), .clk(clk), .out(out), .inDis(inDis), .load(load));

endmodule
