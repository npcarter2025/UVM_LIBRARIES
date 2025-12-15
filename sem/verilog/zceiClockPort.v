
/****************************************************************************
 *
 * Copyright (C) 2014 Synopsys, Inc. All Rights Reserved.
 *
 * zceiClockPort.v
 *
 * This file contains the definition of the clock port macro
 *
 ****************************************************************************/

module zceiClockPort (
    cclock,
    creset,
    cresetn);
    
    parameter clockNum = 0;
    parameter cclockName = "";
    
    output     cclock;
    output     creset;
    output     cresetn;

   assign creset  = zebutop.clockGenInst.creset;
   assign cresetn = zebutop.clockGenInst.cresetn;
    
endmodule
