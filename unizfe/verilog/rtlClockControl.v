(* zebu_model *)
(* zebu_model *)
module rtlClockControl (
    uclock,
    ureset,
    readyForCclock,
    cclockEnabled);

    output    uclock;
    output    ureset;
    input     readyForCclock;
    output    cclockEnabled;

endmodule
