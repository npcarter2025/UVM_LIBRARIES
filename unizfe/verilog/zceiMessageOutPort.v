(* zebu_model *)
module zceiMessageOutPort (
    transmitReady,
    receiveReady,
    message);
 
    parameter Pwidth = 32;
    parameter Synchronous = "yes";
    
    input                 transmitReady;
    output                receiveReady;
    input  [Pwidth - 1:0] message;

endmodule
