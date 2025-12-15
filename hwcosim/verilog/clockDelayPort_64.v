/********************************************************
 * File:        clockDelayPort_64.v
 *              Configurable clock generator
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/17
 ********************************************************/
module clockDelayPort_64(
  clock, 
  reset 
); 

  /* user defined parameters */ 
  parameter initial_dutyLow = 1; 
  parameter initial_dutyHigh = 1; 
  parameter initial_phase = 0; 
  parameter initial_resetValue = 0; 
  parameter initial_resetDuration = 1;
  
  parameter PRECISION = 64;

  /* module interface */ 
  output reset;
  output clock;
  
  clockDelayPort #(.initial_dutyLow(initial_dutyLow),
                   .initial_dutyHigh(initial_dutyHigh),
                   .initial_phase(initial_phase),
                   .initial_resetValue(initial_resetValue),
                   .initial_resetDuration(initial_resetDuration),
                   .PRECISION(PRECISION)) u_clockDelayPort(.clock(clock), .reset(reset));

endmodule

