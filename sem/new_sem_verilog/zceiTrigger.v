//NOTE: Ports widths parameters should be named as "<PORT_NAME>_WIDTH" 
// in upper case in order to be correctly handled by Vcs
(* sem_model, zebu_model *)
module zceiTrigger #(parameter TRIGGER_INPUT_WIDTH = 2) (
                                           trigger_input,
                                           trigger_output
                                           );

    input wire [TRIGGER_INPUT_WIDTH-1:0] trigger_input;
    output wire trigger_output;
   
endmodule // zceiTrigger
