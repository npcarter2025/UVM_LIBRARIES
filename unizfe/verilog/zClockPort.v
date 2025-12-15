//
// File             : zClockPort.v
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
module zClockPort (
                      clock);
  
   parameter synthesis = "";
   parameter frequency = "";
   output     clock;

   reg        clock;
   
endmodule
