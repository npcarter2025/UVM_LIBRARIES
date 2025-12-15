/********************************************************
 * File:        zebu_reqsig_clock_driverclock.v
 *              Get fastest clock, uclock, under XLSim simulation env
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/05
 ********************************************************/
(* origName="zebu_reqsig_clock_driverclock" *)
module zebu_reqsig_clock_driverclockTemplate(o);
output o;

  assign o = XLSim_glbl.uclock_glbl;

endmodule

