/********************************************************
 * File:        zebu_bb_ts_rtl_clock.v
 *              Core module to support configurable clock generator
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/11
 *              2018/12/10 Remove incorrect checking ts_l_min increase and error out
 ********************************************************/
(* origName="zebu_bb_ts_rtl_clock" *)
module zebu_bb_ts_rtl_clockTemplate (ts_g_min, ts_g_en, ts_l_min, ts_l_rdy);
  parameter BITSIZE = 24;
  output [BITSIZE-1:0] ts_g_min;
  output ts_g_en;
  input [BITSIZE-1:0] ts_l_min;
  input ts_l_rdy;

  // Send my local event and Synchronization request from XLSim_glbl
  reg [BITSIZE-1:0] ts_l_min_r = {BITSIZE{1'b1}};
  
  initial begin
    forever begin
      // Check if my delta timestamp is smaller
      wait(ts_g_min > ts_l_min);
      
      // Publish my timestamp to global
`ifdef XLSIM_DEBUG
      if (~(&ts_l_min)) begin
        $display("XLSIM DBG: calling set_l_min(%5d), ts_g_min = %5d by %m.", 
              ts_l_min, ts_g_min);
      end
`endif
      ts_l_min_r = ts_l_min;
      XLSim_glbl.set_l_min(ts_l_min);
    end    
    
    forever begin
      // Check if my delta time is the smallest and increased
      wait((ts_l_min > ts_l_min_r) && (ts_g_min == ts_l_min));
       $display("XLSIM Error: ts_l_min of instance %m increased from %5d to %5d. Not supported by v2p mode now.", ts_l_min_r, ts_l_min);
       $finish;
    end
  end
  
  wire ureset;
  wire uclock;
  
  rtlClockControl u_rtlClockControl(
      .uclock(uclock), 
      .ureset(ureset), 
      .readyForCclock(ts_l_rdy), 
      .cclockEnabled(ts_g_en));

  assign ts_g_min = XLSim_glbl.ts_g_min;

endmodule
