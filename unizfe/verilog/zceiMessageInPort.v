(* zebu_model *)
module zceiMessageInPort (
    transmitReady,
    receiveReady,
    message);
 
    parameter Pwidth = 32;
    parameter Synchronous = "yes";

    output                transmitReady;
    input                 receiveReady;
    output [Pwidth - 1:0] message;

endmodule
