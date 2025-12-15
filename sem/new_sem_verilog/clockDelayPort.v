module clockDelayPort(
  clock, 
  reset 
); 

  /* user defined parameters */ 
  parameter initial_dutyLow = 1; 
  parameter initial_dutyHigh = 1; 
  parameter initial_phase = 0; 
  parameter initial_resetValue = 0; 
  parameter initial_resetDuration = 1;

  /* Dummy signals to force module splitting if design instantiates
     multiple CDPs with different parameter values */
  reg [initial_dutyLow-1:0] dummy_r1;
  reg [initial_dutyHigh-1:0] dummy_r2;
  reg [initial_phase-1:0] dummy_r3;
  reg [initial_resetValue-1:0] dummy_r4;
  reg [initial_resetDuration-1:0] dummy_r5;

  
  parameter PRECISION = 64; /*TODO - support 16, 32, 64 */

  reg [PRECISION-1:0] dutyLow = initial_dutyLow;
  reg [PRECISION-1:0] dutyHigh = initial_dutyHigh;
  reg [PRECISION-1:0] phase = initial_phase;
  reg resetActiveValue = initial_resetValue;
  reg [PRECISION-1:0] resetDuration = initial_resetDuration;

  /* module interface */ 
  output reg reset = (initial_resetDuration) ? initial_resetValue : (~initial_resetValue); 
  output reg clock = (initial_phase < initial_dutyLow) 
                       ? (1'b0) 
                       : (1'b1);
  
  wire cclock;  // Dummy for UTF command "zemi3 -default_cclk <clockDelayPort>.cclock
  //zceiClockPort u_zceiClockPort (.cclock(cclock));

  /*
  // --------- edge counter ---------//
  reg  [63:0] clock_pos_edge_counter = 64'b0;
  reg  [63:0] clock_neg_edge_counter = 64'b0;
   
  always @(posedge clock) begin
        clock_pos_edge_counter <= clock_pos_edge_counter + 1;
  end

  always @(negedge clock) begin
        clock_neg_edge_counter <= clock_neg_edge_counter + 1;
  end
  */
  
  /* Reset generation */
  always @(*)
  begin: rst_gen
    if(resetDuration > 0)
    begin
      reset = resetActiveValue;
      #resetDuration reset = ~resetActiveValue;
    end  
  end

  /* Clock generation */
  bit stopClock = 1'b0;
  reg firstCycle = 1'b1;
  reg [PRECISION-1:0] firstLow ;
  reg [PRECISION-1:0] firstHigh ;
  int maxdelay = {PRECISION{1'b1}};

  always
  begin: clk_gen
    if(firstCycle)
    begin
      if(phase > (dutyLow + dutyHigh)) 
      begin
        // error. TODO - clean exit in sem? 
        $fatal("\nPhase should be greater that the clock period (sum of dutyLow and dutyHigh)");
      end

      firstLow = (phase < dutyLow) ? (dutyLow - phase) : 0;
      firstHigh = (phase < dutyLow)
                    ? dutyHigh
                    : ((dutyLow + dutyHigh) - phase);

      if(firstLow > 0)
        #firstLow clock = 1'b1;
      if(firstHigh > 0)
        #firstHigh clock = 1'b0;
      firstCycle = 1'b0;
    end
    else if(!stopClock)
    begin
      #dutyLow clock = 1'b1;
      #dutyHigh clock = 1'b0;
    end
    else
    begin
      # maxdelay;
    end
  end

  export "DPI-C" function doNewReset;
  export "DPI-C" function disableClock;
  export "DPI-C" task reconfigureClockShape;

  function void doNewReset(input bit newVal, input bit [63:0] newDuration);
  begin
    disable rst_gen;
    resetDuration = newDuration;
    resetActiveValue = newVal;
  end
  endfunction

  function void disableClock();
  begin
    disable clk_gen;
    stopClock = 1'b1;
    dutyLow = maxdelay;
    dutyHigh = maxdelay;
  end
  endfunction

  task reconfigureClockShape(input bit [63:0] newLow, newHigh, newPhase, input bit immediate );
  begin
    if(immediate)
    begin
      disable clk_gen;
      clock = 1'b0;
    end

    dutyLow = newLow;
    dutyHigh = newHigh;
    phase = newPhase;
    stopClock = 1'b0;
    firstCycle = 1'b1;
  end
  endtask

endmodule
