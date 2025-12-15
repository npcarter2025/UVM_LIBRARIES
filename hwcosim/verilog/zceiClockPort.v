/********************************************************
 * File:        zceiClockPort.v
 *              Generate and output cclock, creset and cresetn
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/10
 ********************************************************/
//(* origName="zceiClockPort" *)
//module zceiClockPortTemplate (
module zceiClockPort(
  cclock,
  creset,
  cresetn);
 
  // pragma attribute zceiClockPort  upf_fakeblock_skip 1
  parameter clockNum = 0;
  parameter cclockName = "";

  parameter CLK_PERIOD = 10;
  parameter DEF_RESET = 12;
  parameter DEF_RESETN = 12;

  output reg cclock;
  output reg creset = 1'b1;
  output reg cresetn = 1'b0;

  initial begin
    if(clockNum != 0) begin
      $fatal("XLSIM Error: module zceiClockControl supports only clockNum = 0 or default value. Current clockNum = %1d.", clockNum);
      $finish;
    end
  end

  assign cclock = XLSim_glbl.cclock_l;
  
  initial begin
    repeat (DEF_RESET/CLK_PERIOD) @(posedge cclock);
    @(negedge cclock);
    creset = 1'b0;
  end

  initial begin
    repeat (DEF_RESETN/CLK_PERIOD) @(posedge cclock);
    @(negedge cclock);
    cresetn = 1'b1;
  end

endmodule

