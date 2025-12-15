(* zebu_model *)
module SceMiMessageOutPort (
  TransmitReady,
  ReceiveReady,
  Message
);

  parameter PortWidth = 1;
  parameter PortPriority = 10;

  input                    TransmitReady;
  output                   ReceiveReady;
  input  [PortWidth - 1:0] Message;

endmodule // SceMiMessageOutPort
