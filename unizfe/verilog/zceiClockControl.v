(* zebu_model *)
module zceiClockControl (
    uclock,
    ureset,
    readyForCclock,
    cclockEnabled,
    readyForCclockNegEdge,
    cclockNegEdgeEnabled);

  
    parameter clockNum = 0;
    parameter clockPort = "CCLOCK";

    output    uclock;
    output    ureset;
    input     readyForCclock;
    output    cclockEnabled;
    input     readyForCclockNegEdge;
    output    cclockNegEdgeEnabled;

endmodule
