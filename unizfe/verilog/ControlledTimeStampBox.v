(* zebu_model *)
module ControledTimeStampBox (
  output reg [63:0] timeStamp
);

  wire uClock;
  wire uReset;
  wire cclockEnabled;

  zceiClockControl zceiClockControl_0 (
    .uclock                (uClock),
    .ureset                (uReset),
    .readyForCclock        (1'b1),
    .cclockEnabled         (cclockEnabled),
    .readyForCclockNegEdge (1'b1),
    .cclockNegEdgeEnabled  ()
  );

  always @(posedge uClock) begin
    if (uReset == 1)             timeStamp <= 0;
    else if (cclockEnabled == 1) timeStamp <= timeStamp + 1;
  end

endmodule // ControledTimeStampBox

