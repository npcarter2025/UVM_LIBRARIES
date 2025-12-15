//
// File             : zceiClockPort.v
// Author           : 
// Date of creation : 
// Abstract         : 
// 
// 
// Modification history :
// Date     By    Description
// 
//  

//`timescale 1ps/1ps

(* zebu_model *)
module zceiClockPort (
                      cclock,
                      creset,
                      cresetn);
  
   parameter clockNum = 0;
   parameter cclockName = "";

   parameter CLK_PERIOD = 10;
   parameter DEF_RESET = 12;
   parameter DEF_RESETN = 12;
   
   output     cclock;
   output     creset;
   output     cresetn;
   
   reg        cclock;
   reg        creset;
   reg        cresetn;
   
   initial begin
      cclock = 1'b0;
      creset = 1'b1;
      cresetn = 1'b0;
   end

   initial begin
      #DEF_RESET;
      creset = 1'b0;
   end

   initial begin
      #DEF_RESETN;
      cresetn = 1'b1;
   end
   
   always begin
      #(CLK_PERIOD/2) cclock <= ~cclock;
   end
   
endmodule
