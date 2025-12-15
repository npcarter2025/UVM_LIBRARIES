/********************************************************
 * File:        zebu_bb_delay.v
 *              Schedule time delay.
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/06
 *              2018/12/10 Saurabh/Yu-Cheng/Meng-Chyi Fix one uclock cycle delay to generate out
 ********************************************************/
(* origName="zebu_bb_delay" *)
module zebu_bb_delayTemplate (in, clk, out, inDis, load);
  parameter BITSIZE = 24;
  input [BITSIZE-1:0] in;
  input clk;
  output out;
  input inDis;
  input load;
  pullup(load);//palai 11/23
  wire uclock;
  zebu_reqsig_clock_driverclock u_uclock(.o(uclock));
  
  // Check if clk != uclock
  initial begin
    wait(((clk != 1'bx) && (clk != uclock)));
    $fatal("XLSIM Error: zebu_bb_delay port \"clk\" != uclock");
  end
  
  wire [BITSIZE-1:0] ts_g_min;
  wire ts_ts_g_en;
  wire [BITSIZE-1:0] ts_l_min;
  reg  [BITSIZE-1:0] in_r = 0;
  wire out;

  zebu_bb_ts_rtl_clock u_reset_ts(.ts_g_min(ts_g_min), .ts_g_en(ts_ts_g_en), .ts_l_min(ts_l_min), .ts_l_rdy(1'b1));
  
  assign ts_l_min = (inDis)?({BITSIZE{1'b1}}):((load)?(in):(in_r));
  assign out = (ts_ts_g_en & (ts_g_min >= ts_l_min));
  
  always @(posedge uclock) begin
    
    if (!inDis) begin
      if (load ) begin // reload ts_l_min
     // if (load || ts_l_min == {BITSIZE{1'b1}}) begin // reload ts_l_min
        in_r <= in;
        end 
      if(ts_ts_g_en) begin
        if (ts_g_min > ts_l_min) begin
        
          $fatal("XLSIM Error: zebu_bb_delay .ts_g_min(%d) > .ts_l_min(%d)", ts_g_min, ts_l_min);
          $finish; //tolerance may occur here. Not support yet.
          
        end else if (ts_g_min == ts_l_min) begin

          in_r <= {BITSIZE{1'b1}};

        end else begin
        
          in_r <= ts_l_min - ts_g_min;
          
        end
      end        
    end
  end

endmodule
