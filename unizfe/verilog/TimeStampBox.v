(* zebu_model *)
module TimeStampBox (
  output reg [63:0] timeStamp
);

  wire uClock;
  wire uReset;

  zceiClockControl zceiClockControl_0 (
    .uclock                (uClock),
    .ureset                (uReset),
    .readyForCclock        (),
    .cclockEnabled         (),
    .readyForCclockNegEdge (),
    .cclockNegEdgeEnabled  ()
  );

  always @(posedge uClock) begin  // timestamp resete de maniere synchrone
    if (uReset == 1) timeStamp <= 0;
    else             timeStamp <= timeStamp + 1;
  end

endmodule
