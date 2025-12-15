(* zebu_model *)
module SceMiClockControl (
  Uclock,
  Ureset,
  ReadyForCclock,
  CclockEnabled,
  ReadyForCclockNegEdge,
  CclockNegEdgeEnabled
);

  parameter ClockNum = 1;

  output Uclock;
  output Ureset;
  input  ReadyForCclock;
  output CclockEnabled;
  input  ReadyForCclockNegEdge;
  output CclockNegEdgeEnabled;
      
endmodule
