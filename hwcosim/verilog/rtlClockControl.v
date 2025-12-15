/********************************************************
 * File:        rtlClockControl.v
 *              Get uclock, ureset and clock control signals
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/10
 *              2018/12/10 Fix clock en
 ********************************************************/
(* origName="rtlClockControl" *)
module rtlClockControlTemplate (
  uclock,
  ureset,
  readyForCclock,
  cclockEnabled);
                
  // pragma attribute rtlClockControl upf_fakeblock_skip 1
  output    uclock;
  output    ureset;
  input     readyForCclock;
  output    cclockEnabled;

  wire cclockEnabled_p;
  wire cclockEnabled_n;
  wire cclock_l;

  assign cclockEnabled = ((((cclockEnabled_p !== 0) & (~cclock_l)) | 
                           ((cclockEnabled_n !== 0) & cclock_l)) !== 0) & (ureset == 0);
  
`ifdef XLSIM_SEM
  assign uclock = zebutop.uclock;
  assign ureset = zebutop.ureset | zebutop.creset;
  assign cclockEnabled_p = zebutop.cclockEnabled[0];
  assign cclockEnabled_n = zebutop.cclockNegEdgeEnabled[0];
  assign cclock_l = zebutop.cclock[0];
  
  reg readyForCclock_r = 1;
  initial begin
    forever begin
      // Wait for not ready request
`ifdef XLSIM_DEBUG
      $display("RtlCloclControl DBG: Start waiting readyForCclock == 0... %t %m", $time);
`endif
      //wait((!readyForCclock) && cclockEnabled && readyForCclock_r);
      wait((!readyForCclock) && readyForCclock_r);
      // Publish my request to global
`ifdef XLSIM_DEBUG
      $display("RtlCloclControl DBG: Get readyForCclock == 0... %t %m", $time);
`endif
      //force zebutop.readyForCclock[0] = 1'b0;
      XLSim_glbl.rtlClockControlOff();
      readyForCclock_r = 0;
    end
  end
  
  initial begin

    forever begin
      // Wait for ready status from not-ready
`ifdef XLSIM_DEBUG
      $display("RtlCloclControl DBG: Start waiting readyForCclock == 1... %t %m", $time);
`endif
      wait(readyForCclock && (!readyForCclock_r));
      // Remove my request
`ifdef XLSIM_DEBUG
      $display("RtlCloclControl DBG: Get readyForCclock == 1... %t %m", $time);
`endif
      //release zebutop.readyForCclock[0];
      XLSim_glbl.rtlClockControlOn();
      readyForCclock_r = 1;
    end
  end

`else
  
  zceiClockPort u_zceiClockPort(.cclock(cclock_l)); // This can result SEM crash...
    
  zceiClockControl  u_zceiClockControl (
    .uclock(uclock),
    .ureset(ureset),
    .readyForCclock(readyForCclock),
    .cclockEnabled(cclockEnabled_p),
    .readyForCclockNegEdge(readyForCclock),
    .cclockNegEdgeEnabled(cclockEnabled_n));        

`endif

endmodule
                                    
