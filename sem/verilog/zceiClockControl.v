
/****************************************************************************
 *
 * Copyright (C) 2014 Synopsys, Inc. All Rights Reserved.
 *
 * zceiClockControl.v
 *
 * This file contains the definition of the clock control macro
 *
 ****************************************************************************/

module zceiClockControl (
    uclock,
    ureset,
    readyForCclock,
    cclockEnabled,
    readyForCclockNegEdge,
    cclockNegEdgeEnabled);
    
    parameter clockNum = 0;
    
    output    uclock;
    output    ureset;
    input     readyForCclock;
    output    cclockEnabled;
    input     readyForCclockNegEdge;
    output    cclockNegEdgeEnabled;
    
    assign uclock = zebutop.clockGenInst.uclock;
    assign ureset = zebutop.clockGenInst.ureset;
    
endmodule
