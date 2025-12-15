(* sem_model *)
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

    wor readyForCclock;
    wor readyForCclockNegEdge;
    

    assign uclock = zebutop.zceiClockLogic.uclock;
    assign ureset = zebutop.zceiClockLogic.ureset;
    
endmodule
