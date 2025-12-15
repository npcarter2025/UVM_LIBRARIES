//NOTE: Ports widths parameters should be named as "<PORT_NAME>_WIDTH" 
// in upper case in order to be correctly handled by Vcs
(* zebu_model *)
module  MCKC_COSIM #(parameter INPUT_BIN_WIDTH=2,
                     parameter INPUT_TRI_WIDTH=2,
                     parameter OUTPUT_BIN_WIDTH=2,
                     parameter OUTPUT_TRI_WIDTH=2,
                     parameter INOUT_TRI_WIDTH=2,
                     parameter clock_0 = "",
                     parameter clock_1 = "",
                     parameter clock_2 = "",
                     parameter clock_3 = "",
                     parameter clock_4 = "",
                     parameter clock_5 = "",
                     parameter clock_6 = "",
                     parameter clock_7 = "",
                     parameter debug = "",
                     parameter use_edge_enables = "" ) (
                                              input_bin,
                                              input_tri,
                                              output_bin,
                                              output_tri,
                                              inout_tri);
   
   output wire [INPUT_BIN_WIDTH-1:0]  input_bin;
   output tri [INPUT_TRI_WIDTH-1:0]   input_tri;
   input wire [OUTPUT_BIN_WIDTH-1:0]  output_bin;
   input tri [OUTPUT_TRI_WIDTH-1:0]   output_tri;
   inout tri [INOUT_TRI_WIDTH-1:0]    inout_tri;
   
   
endmodule //


                               
         
