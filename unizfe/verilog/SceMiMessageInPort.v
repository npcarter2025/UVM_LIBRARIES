(* zebu_model *)
module SceMiMessageInPort (
  ReceiveReady,
  TransmitReady,
  Message
);

  parameter PortWidth = 1;

  input                     ReceiveReady;
  output                    TransmitReady;
  output [PortWidth - 1: 0] Message;

endmodule // SceMiMessageInPort
