/********************************************************
 * File:        zceiClockControl.v
 *              Generate and output uclock, ureset and clock control signals
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/10
 *              2018/12/10 New clock en
 ********************************************************/
(* origName="zceiClockControl" *)
module zceiClockControlTemplate (
  uclock,
  ureset,
  readyForCclock,
  cclockEnabled,
  readyForCclockNegEdge,
  cclockNegEdgeEnabled);
  // pragma attribute zceiClockControl upf_fakeblock_skip 1

  parameter clockNum = 0;

  output    uclock;
  output    ureset;
  input     readyForCclock;        // Use this to stop "time" of RTl clock.
  output    cclockEnabled;
  input     readyForCclockNegEdge; // Not fully implemented since RTL clock use only readyForCclock.
  output    cclockNegEdgeEnabled;  // Not fully implemented since RTL clock use only cclockEnabled.
  
  initial begin
    if(clockNum != 0) begin
      $fatal("XLSIM Error: module zceiClockControl supports only clockNum = 0 or default value. Current clockNum = %1d.", clockNum);
      $finish;
    end
  end

  assign uclock = XLSim_glbl.uclock_glbl;
  assign ureset = XLSim_glbl.ureset_glbl;
  assign cclockEnabled = (!XLSim_glbl.clock_disabled);
  assign cclockNegEdgeEnabled = (!XLSim_glbl.clock_disabled);

  reg clk_rdy_r = 1;
  wire clk_rdy;
  assign clk_rdy = (readyForCclock & readyForCclockNegEdge);
  
  initial begin
    forever begin
      // Wait for ready status from not-ready
`ifdef XLSIM_DEBUG
      $display("ZCEICLKCNTRL DBG: Start waiting readyForCclock == 1... %t %m", $time);
`endif
      wait(clk_rdy && (!clk_rdy_r));
      
      // Remove my request
`ifdef XLSIM_DEBUG
      $display("ZCEICLKCNTRL DBG: Get readyForCclock == 1... %t %m", $time);
`endif
      XLSim_glbl.rtlClockControlOn();

      clk_rdy_r = 1;
    end
  end
  
  initial begin
    forever begin
      // Wait for not ready request
`ifdef XLSIM_DEBUG
      $display("ZCEICLKCNTRL DBG: Start waiting readyForCclock == 0... %t %m", $time);
`endif
      wait((!clk_rdy) && cclockEnabled);
      
      // Publish my request to global
`ifdef XLSIM_DEBUG
      $display("ZCEICLKCNTRL DBG: Get readyForCclock == 0... %t %m", $time);
`endif
      XLSim_glbl.rtlClockControlOff();

      clk_rdy_r = 0;
    end
    

  end
  

endmodule

                                                          
