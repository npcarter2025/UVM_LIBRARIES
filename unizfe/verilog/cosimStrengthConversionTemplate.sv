
/********************************************************
 * File:        cosimStrengthConversionTemplate.sv
 *              Cosimulation strength conversion module
 * Author:      Vinod Gambhir
 * Date:        2019/02/03
 ********************************************************/


  module cosimStrengthConversionTemplate
(
 input hw_value,
 input [3:0]hw_strength,
 output      hw_output);

   /* Below commented lines can be used to check the strength passing at runtime
     * open below commented code and open code wtitten in HwCosimXtorCreator::createGateConnection file debug log at runtime will help
     */
   /*always @(hw_output || hw_value || hw_strength)
     $display($time,"  out = %b, in = %b, strength = %d ", hw_output,hw_value, hw_strength);*/
   
   bufif1 (weak0, weak1)(hw_output,hw_value, hw_strength == 1);
   bufif1 (pull0, pull1)(hw_output, hw_value, hw_strength == 2);
   bufif1 (strong0, strong1)(hw_output, hw_value, hw_strength == 4);
   bufif1 (supply0, supply1)(hw_output, hw_value, hw_strength == 8);
   
endmodule // cosimStrengthConversionTemplate
