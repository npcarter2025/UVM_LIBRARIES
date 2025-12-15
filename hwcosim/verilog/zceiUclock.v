/********************************************************
 * File:        zceiUclock.v
 *              Generate and output uclock and ureset
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/07
 ********************************************************/
(* origName= "zceiUclock" *)
module zceiUclockTemplate (
  uclock,
  ureset);
        
  output uclock;
  output ureset;
  
  assign uclock = XLSim_glbl.uclock_glbl;
  assign ureset = XLSim_glbl.ureset_glbl;

endmodule
                
