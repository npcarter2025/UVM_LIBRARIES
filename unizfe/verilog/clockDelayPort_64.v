`ifndef CDP_FROM_VCS
`define CDP_PRECISION_64_BIT 64

(* zebu_model *)
module zebu_bb_clockDelayPort_64(
    initial_dutyLow, 
    initial_dutyHigh,
    initial_phase,
    initial_resetValue,
    initial_resetDuration,
    clock,
    reset
    );
input wire[`CDP_PRECISION_64_BIT-1:0] initial_dutyLow;
input wire[`CDP_PRECISION_64_BIT-1:0] initial_dutyHigh;
input wire[`CDP_PRECISION_64_BIT-1:0] initial_phase;
input wire                 initial_resetValue;
input wire[`CDP_PRECISION_64_BIT-1:0] initial_resetDuration;
output reg clock;
output reg reset;
endmodule

(* zebu_model *)
module clockDelayPort_64(
    clock,
    reset
    );

  output wire clock;
  output wire reset;
   
  parameter [`CDP_PRECISION_64_BIT-1:0] initial_dutyLow = 1;
  parameter [`CDP_PRECISION_64_BIT-1:0] initial_dutyHigh = 1;
  parameter [`CDP_PRECISION_64_BIT-1:0] initial_phase = 0;
  parameter initial_resetValue = 0;
  parameter [`CDP_PRECISION_64_BIT-1:0] initial_resetDuration = 1;
   
  // --------- edge counter
  reg  [63:0] clock_pos_edge_counter;   
  reg  [63:0] clock_neg_edge_counter;   
  reg  [63:0] clock_pos_edge_counter_0;   
  reg  [63:0] clock_neg_edge_counter_0;   
  
  reg uclock;
  reg ureset;
  reg ts_g_en;
  reg clock_0;
  
  rtlClockControl dummy_rtl_clock_control(
    .uclock                         (uclock),
    .ureset                         (ureset),
    .readyForCclock                 (1'b1),
    .cclockEnabled                  (ts_g_en)
  );
  
  assign clock_pos_edge_counter = !ureset && (clock & !clock_0) ? clock_pos_edge_counter_0 + 1 : clock_pos_edge_counter_0;
  assign clock_neg_edge_counter = !ureset && (!clock & clock_0) ? clock_neg_edge_counter_0 + 1 : clock_neg_edge_counter_0;

  always @(posedge uclock or posedge ureset) begin
     if (ureset) begin
        clock_0 <= clock;
        clock_pos_edge_counter_0 = 0;
        clock_neg_edge_counter_0 = 0;
     end
     else if (ts_g_en) begin
        clock_0 <= clock;
        clock_pos_edge_counter_0 <= clock_pos_edge_counter;
        clock_neg_edge_counter_0 <= clock_neg_edge_counter;
     end
  end

  zebu_bb_clockDelayPort_64 clockDelayPort64_guts(.initial_dutyLow(initial_dutyLow[`CDP_PRECISION_64_BIT-1:0]), 
    					.initial_dutyHigh(initial_dutyHigh[`CDP_PRECISION_64_BIT-1:0]), 
    					.initial_phase(initial_phase[`CDP_PRECISION_64_BIT-1:0]), 
    					.initial_resetValue(initial_resetValue[0:0]), 
    					.initial_resetDuration(initial_resetDuration[`CDP_PRECISION_64_BIT-1:0]), 
    					.clock(clock),
    					.reset(reset));

endmodule

`else
`define RESET_INITIAL_STATE     0
`define RESET_WAIT_FOR_END      1
`define RESET_WAIT_FOR_RECONFIG 2

`define MSG_SIZE                5*32
`define MSG_WAIT_FOR_MSG        0

`define CLOCK_INIT_STATE              1
`define CLOCK_WAIT_END_OF_DUTY_LOW    2
`define CLOCK_WAIT_END_OF_DUTY_HIGH   4
`define CLOCK_DISABLE_STATE           8
`define CLOCK_WAIT_FOR_SW_RECONFIG             16

(* zebu_model *)
module clockDelayPort_64(
    clock,
    reset
    );

  localparam PRECISION = 64;

  /* user defined parameters */
  parameter initial_dutyLow = 1;
  parameter initial_dutyHigh = 1;
  parameter initial_phase = 0;
  parameter initial_resetValue = 0;
  parameter initial_resetDuration = 1;

  /* module interface */
  output reg reset;
  output reg clock;

  /* variables */
  reg [PRECISION-1:0] resetDuration;
  reg                 resetActiveValue; 
  reg [PRECISION-1:0] dutyHigh;
  reg [PRECISION-1:0] dutyLow;
  reg [PRECISION-1:0] phase;
  reg                 run_clock;
  reg                 run_reset;
  reg                 reconfigure_clock;
  reg stopClocksDelayed_next;
  reg stopClocksDelayed;   
  reg stopClocks_next;
  reg stopClocks;   
  reg restartClocks_next;
  reg restartClocks; 
  reg [5:0] clock_state;
  reg [5:0] clock_state_next;
  reg stepOneDisableState;
  reg stepOneDisableState_next;   
  reg stepTwoDisableState;
  reg stepTwoDisableState_next;   
  reg clock_value_disable_or_reconfig;
  reg clock_value_disable_or_reconfig_next;
   
  /* initial values from parameters */
  initial begin
    clock_state      = `CLOCK_INIT_STATE;
    dutyHigh         = initial_dutyHigh;
    dutyLow          = initial_dutyLow;
    phase            = initial_phase;
    resetActiveValue = initial_resetValue;
    resetDuration    = initial_resetDuration;
    reconfigure_clock = 0;
    stopClocksDelayed = 0;
    stopClocks       = 0;
    restartClocks    = 0;
    stepOneDisableState = 0;
    stepTwoDisableState = 0;
    clock_value_disable_or_reconfig = 0;
  end


  /* message handling */
  reg [`MSG_SIZE-1:0] msg;
  reg [1:0] msg_state;
  reg [1:0] msg_state_next;
  reg msgOut;

  reg hw_rx_rdy;
  reg hw_rx_rdy_next;
  reg hw_tx_rdy;
  reg hw_tx_rdy_sampled;
     
  initial begin
    hw_rx_rdy <= 0;
    msg_state <= `MSG_WAIT_FOR_MSG;
    hw_tx_rdy <= 0;
    msgOut    <= 0;
  end

  wire sw_tx_rdy;
  zceiMessageInPort #(`MSG_SIZE) zmsg_in(
    .receiveReady(hw_rx_rdy),
    .transmitReady(sw_tx_rdy),
    .message(msg)
  );

  wire sw_rx_rdy;
  reg sw_rx_rdy_sampled;
  zceiMessageOutPort #(1) zmsg_out(
    .receiveReady(sw_rx_rdy),
    .transmitReady(hw_tx_rdy),
    .message(msgOut)
  );   
  
  /* reset */
  reg [PRECISION-1:0] reset_delay;
  reg [PRECISION-1:0] reset_delay_r;
  reg uclock;
  reg ureset;
  reg reset_ts_en;
  reg reset_ts_en_r;
  reg reset_dis;
  reg reset_dis_r;
  reg reset_load;
  reg [1:0] reset_state;
  reg [1:0] reset_state_next;
  reg reset_reconfig;
  reg reset_reconfig_r;   
  reg [PRECISION-1:0] resetDuration_next;
  reg                 resetActiveValue_next; 

  /* clocks */
  reg [PRECISION-1:0] clock_delay;
  reg [PRECISION-1:0] clock_delay_r;
  reg clock_dis;
  reg [PRECISION-1:0] dutyLow_next;
  reg [PRECISION-1:0] dutyHigh_next;
  reg [PRECISION-1:0] phase_next;
  reg immediate_next;
  reg immediate;
  reg disableClock_next;
  reg disableClock;
  reg clock_reconfig;
  reg clock_reconfig_r;
  wire clock_ts_en;
  reg clock_ts_en_r;
  reg [PRECISION-1:0] global_inc_plus_tolerance;
  reg [PRECISION-1:0] global_inc_plus_tolerance_r;
  reg global_en;
  reg global_en_r;

   
  // --------- global clock control and min delay
  zebu_bb_gdelay_64 zg(
    .out    (global_inc_plus_tolerance) 
  );
 
  always @(posedge uclock) begin
    global_inc_plus_tolerance_r <= global_inc_plus_tolerance;
  end

  // In both reconfigureClockShape, and disableClock
  // we will raise the stopClocks_next signal to stop the
  // timestamp clock for tolerance setting by s/w
  rtlClockControl rtl_clock_syn_clock_control(
    .uclock                         (uclock),
    .ureset                         (ureset),
    .readyForCclock                 (!stopClocks_next),
    .cclockEnabled                  (global_en)
  );

  // ----------- reset handling   
  initial begin
    reset_reconfig_r <= 0;
    reset_state <= `RESET_INITIAL_STATE;
  end

  zebu_bb_delay_64 reset_delay_control (
            .in     (reset_delay), 
            .out    (/*reset_ts_en*/), 
            .inDis  (reset_dis), 
            .load   (reset_load)
  );

  assign reset_ts_en = ((global_en && (!reset_dis)) && (reset_delay <= global_inc_plus_tolerance));
   
  always @(posedge uclock) begin
    reset_state <= reset_state_next;
    reset_ts_en_r <= reset_ts_en;
    reset_delay_r <= reset_delay;     
  end
   
  always @(*) begin
    reset_state_next <= reset_state;
    reset_delay      <= {PRECISION{1'b1}};
    reset_dis        <= 1;
    reset_load       <= 1;
    reset            <= resetActiveValue;
    case (reset_state)
      `RESET_INITIAL_STATE: begin
        if (resetDuration == 0) begin
          reset_delay     <= {PRECISION{1'b1}};
          reset           <= resetActiveValue;
          reset_dis       <= 1;
          reset_load      <= 1;
        end
        if (resetDuration != 0) begin
          reset_delay     <= resetDuration;
          reset_dis       <= 0;
          reset_load      <= 1;
          reset           <= resetActiveValue;
          reset_state_next <= `RESET_WAIT_FOR_END;
        end
      end
      `RESET_WAIT_FOR_END : begin
        if (!reset_ts_en_r) begin
           if (global_en_r) begin
              reset_delay     <= reset_delay_r - global_inc_plus_tolerance_r;
              reset_dis       <= 0;
              reset_load      <= 1;
              reset           <= resetActiveValue;
              reset_state_next <= `RESET_WAIT_FOR_END;
           end
           else begin
              reset_delay     <= reset_delay_r;
              reset_dis       <= 0;
              reset_load      <= 1;
              reset           <= resetActiveValue;
              reset_state_next <= `RESET_WAIT_FOR_END;
           end
        end
        else begin
          reset_delay     <= {PRECISION{1'b1}};
          reset           <= ~resetActiveValue;
          reset_dis       <= 1;
          reset_load      <= 0;
          reset_state_next <= `RESET_WAIT_FOR_RECONFIG;
        end
      end
      `RESET_WAIT_FOR_RECONFIG: begin
        if (reset_reconfig_r) begin
          reset_delay     <= resetDuration;
          reset_dis       <= 0;
          reset_load      <= 0;
          reset           <= resetActiveValue;
          reset_state_next <= `RESET_WAIT_FOR_END;
        end
        else begin
          reset_delay     <= {PRECISION{1'b1}};
          reset           <= ~resetActiveValue;
          reset_dis       <= 1;
          reset_load      <= 1;
          reset_state_next <= `RESET_WAIT_FOR_RECONFIG;
        end
      end
    endcase
  end


  // ------ state machine for receiving doNewReset, 
  //               reconfigureClockShape and disableClock
  //               related requests
  always @(posedge uclock) begin
    reset_reconfig_r  <= reset_reconfig;
    clock_reconfig_r  <= clock_reconfig;
    hw_rx_rdy         <= hw_rx_rdy_next;
    msg_state         <= msg_state_next;
    resetDuration     <= resetDuration_next;
    resetActiveValue  <= resetActiveValue_next;
  end

  always @(*) begin
    resetDuration_next    <= resetDuration;
    resetActiveValue_next <= resetActiveValue;
    hw_rx_rdy_next        <= 1;
    reset_reconfig        <= 0;
    msg_state_next        <= msg_state;
    dutyLow_next          <= dutyLow;
    dutyHigh_next         <= dutyHigh;
    phase_next            <= phase;
    immediate_next        <= 0;
    disableClock_next     <= disableClock;
    restartClocks_next    <= restartClocks;     
    clock_reconfig        <= 0;
    case (msg_state) 
      `MSG_WAIT_FOR_MSG: begin
         if (sw_tx_rdy) begin

            // a message arrived from s/w
            // reset these, will set them back if needed in the
            // if-cond
            restartClocks_next <= 1'b0;
            disableClock_next  <= 1'b0;
            
            if (msg[0]) begin
               reset_reconfig      <= 1;
               resetActiveValue_next     <= msg[1];
               resetDuration_next  <= msg[63:32];               
            end

            if (msg[2]) begin
               clock_reconfig    <= 1;
               dutyLow_next      <= msg[95:64];
               dutyHigh_next     <= msg[127:96];
               phase_next    <= msg[159:128];
               if (msg[3]) begin // immediate reconfig
                  immediate_next  <= 1;
               end
            end
            
            if (msg[4]) begin // disable the clock
               clock_reconfig    <= 1;
               disableClock_next <= 1;
            end
            
            if (msg[5]) begin // restart the timestamp clock
               restartClocks_next <= 1'b1; 
            end
            
         end
      end
    endcase
  end

  // ----------- clock handling
  zebu_bb_delay_64 clock_delay_control (
            .in     (clock_delay), 
            .out    (/*clock_ts_en*/), 
            .inDis  (clock_dis), 
            .load   (1'b1)             // disable the accumulator in ts circuit
  );

  assign clock_ts_en = ((global_en && (!clock_dis)) && (clock_delay <= global_inc_plus_tolerance));

  always @(posedge uclock) begin
    clock_state       <= clock_state_next;
    clock_ts_en_r     <= clock_ts_en;
    dutyLow           <= dutyLow_next;
    dutyHigh          <= dutyHigh_next;
    phase             <= phase_next;
    immediate         <= immediate_next;
    disableClock      <= disableClock_next;
    restartClocks     <= restartClocks_next;     
    stopClocks        <= stopClocks_next;
    stopClocksDelayed <= stopClocksDelayed_next;     
    global_en_r       <= global_en;
    clock_delay_r     <= clock_delay;
    stepOneDisableState <= stepOneDisableState_next;
    stepTwoDisableState <= stepTwoDisableState_next;
    clock_value_disable_or_reconfig <= clock_value_disable_or_reconfig_next;
    sw_rx_rdy_sampled <= sw_rx_rdy;
    hw_tx_rdy_sampled <= hw_tx_rdy;
  end

  //  ---------- state machine for clock handling
  always @(*) begin
    clock_state_next <= clock_state;
    clock_delay      <= {PRECISION{1'b1}};
    clock_dis        <= 0;
    clock            <= 0;
    msgOut           <= 0;
    hw_tx_rdy        <= hw_tx_rdy_sampled; // remove latch using sampled value

    clock_value_disable_or_reconfig_next <= clock_value_disable_or_reconfig;

    // sw_rx_rdy_sampled is high confirms that hw msg has been read in
    // previous driver clock cycle 
    if (sw_rx_rdy_sampled) begin
       hw_tx_rdy        <= 0;
    end
     
    stopClocks_next  <= stopClocks;
    stopClocksDelayed_next <= stopClocksDelayed;     

    stepOneDisableState_next <= stepOneDisableState;
    stepTwoDisableState_next <= stepTwoDisableState;     
     
    case (clock_state)
      `CLOCK_INIT_STATE: begin
         if (phase<dutyLow) begin
            clock_delay     <= dutyLow - phase;
            clock           <= 0;
            clock_state_next <= `CLOCK_WAIT_END_OF_DUTY_LOW;
         end
         else begin
            // front-end and runtime both guard against
            // accidental setting of very high phase value
            // we support only
            // 0 <= phase <= (dutylow + dutyhigh)
            clock_delay     <= dutyHigh - (phase - dutyLow);
            clock           <= 1;
            clock_state_next <= `CLOCK_WAIT_END_OF_DUTY_HIGH;
         end // else: !if(phase<dutyLow)
      end
      `CLOCK_WAIT_END_OF_DUTY_LOW : begin
         // state where we are during entire "duty low"
         if (!clock_ts_en_r) begin
            if (global_en_r) begin
               clock_delay     <= clock_delay_r - global_inc_plus_tolerance_r;
               clock           <= 0;
            end
            else begin
               clock_delay     <= clock_delay_r;
               clock           <= 0;
            end
         end
         else begin
            // the dutylow is over
            // it is time for a posedge
            if ((clock_reconfig_r & ~immediate) || stopClocksDelayed) begin
               // If edge of clock aligns with call from sw to reconfigure,
               // then (clock_reconfig_r & ~immediate) is true.
               // Otherwise, reconfigureClockShape may have been called earlier,
               // and we remembered it using the stopClocksDelayed variable.
               // Either way, now it is time to apply the reconfig

               // Need to have a posedge now to
               // show that this dutylow has completed
               // and then we move to reconfigure the clock
               clock_delay      <= 0;
               clock            <= 1;
               stopClocksDelayed_next <= 1;
               clock_value_disable_or_reconfig_next <= 1;               
               clock_state_next <= `CLOCK_WAIT_FOR_SW_RECONFIG;             
            end
            else begin
               // no reconfiguration request, normal end of dutylow
               // apply a posedge and go to appropriate state
               clock_delay      <= dutyHigh - (global_inc_plus_tolerance_r - clock_delay_r);
               clock            <= 1;
               clock_state_next <= `CLOCK_WAIT_END_OF_DUTY_HIGH;                   
            end
         end
         if (clock_reconfig_r) begin
            if (disableClock) begin
               clock_value_disable_or_reconfig_next <= 0;
               clock <= 0;               
               clock_state_next <= `CLOCK_DISABLE_STATE;
            end
            else begin
               if (immediate) begin
                  if (!clock_ts_en_r) begin
                     // clock should not have a posedge here, so
                     // keep the clock low as we are in dutylow.
                     // move to reconfigure the clock
                     clock_delay <= 0;
                     clock <= 0;
                     clock_value_disable_or_reconfig_next <= 0;                     
                     clock_state_next <= `CLOCK_WAIT_FOR_SW_RECONFIG;
                  end
                  else begin
                     // the dutylow matured
                     // clock should have a posedge here, so
                     // make the clock "high".
                     // move to reconfigure the clock.
                     clock_delay <= 0;
                     clock <= 1;
                     clock_value_disable_or_reconfig_next <= 1;                     
                     clock_state_next <= `CLOCK_WAIT_FOR_SW_RECONFIG;
                  end
               end
               else begin
                  // wait until the next edge of this clock
                  // remember that we have to reconfigure
                  // this clock at next edge
                  stopClocksDelayed_next <= 1'b1;
               end 
            end
         end
      end
      `CLOCK_WAIT_END_OF_DUTY_HIGH : begin
         // state where we stay during entire "duty high"
         if (!clock_ts_en_r) begin
            if (global_en_r) begin
               clock_delay     <= clock_delay_r - global_inc_plus_tolerance_r;
               clock           <= 1;
            end
            else begin
               clock_delay     <= clock_delay_r;
               clock           <= 1;
            end
         end
         else begin
            // the dutyhigh is over
            // it is time for a negedge
            if ((clock_reconfig_r & ~immediate) || stopClocksDelayed) begin
               // If edge of clock aligns with call from sw to reconfigure,
               // then (clock_reconfig_r & ~immediate) is true.
               // Otherwise, reconfigureClockShape may have been called earlier,
               // and we remembered it using the stopClocksDelayed variable.
               // Either way, now it is time to apply the reconfig

               // Need to have a negedege now to
               // show that this dutyhigh has completed
               // and then we move to reconfigure the clock
               clock_delay      <= 0;
               clock            <= 0;
               stopClocksDelayed_next <= 1;
               clock_value_disable_or_reconfig_next <= 0;               
               clock_state_next <= `CLOCK_WAIT_FOR_SW_RECONFIG;             
            end
            else begin
               // no reconfiguration request, normal end of dutyhigh
               // apply a negedge and go to appropriate state
               clock_delay      <= dutyLow - (global_inc_plus_tolerance_r - clock_delay_r);
               clock            <= 0;
               clock_state_next <= `CLOCK_WAIT_END_OF_DUTY_LOW;
            end           
         end

         if (clock_reconfig_r) begin
            if (disableClock) begin
               clock <= 1;               
               clock_value_disable_or_reconfig_next <= 1;
               clock_state_next <= `CLOCK_DISABLE_STATE;
            end
            else begin
               if (immediate) begin
                  if (!clock_ts_en_r) begin
                     // clock should not have a negedge here, so
                     // keep the clock high as we are in dutyhigh.
                     // move to reconfigure the clock
                     clock_delay <= 0;
                     clock <= 1;         
                     clock_value_disable_or_reconfig_next <= 1;         
                     clock_state_next <= `CLOCK_WAIT_FOR_SW_RECONFIG;
                  end
                  else begin
                     // the dutyhigh matured
                     // clock should have a negedge here, so
                     // make the clock "low".
                     // move to reconfigure the clock.
                     clock_delay <= 0;
                     clock <= 0;
                     clock_value_disable_or_reconfig_next <= 0;                     
                     clock_state_next <= `CLOCK_WAIT_FOR_SW_RECONFIG;
                  end
               end
               else begin
                  // wait until the next edge of this clock
                  // remember that we have to reconfigure
                  // this clock at next edge
                  stopClocksDelayed_next <= 1'b1;
               end           
            end
         end
      end
      `CLOCK_DISABLE_STATE: begin
         clock_delay     <= {PRECISION{1'b1}};
         clock_dis       <= 1;

         //retain prev value of clock
         clock           <= clock_value_disable_or_reconfig;

         if (!stepOneDisableState) begin
            // send msg to sw to set the tolerance
            msgOut <= 1;
            hw_tx_rdy <= 1'b1;
            
            // stop the timestamp clock for tolerance sw update               
            // wait for restart clocks msg from s/w               
            clock_delay     <= 0;
            stopClocks_next <= 1'b1; 
            stopClocksDelayed_next <= 1'b0;
            stepOneDisableState_next <= 1'b1;
            clock_state_next <= `CLOCK_DISABLE_STATE;
         end

         if (stepOneDisableState && restartClocks) begin
            stopClocks_next <= 1'b0;
            stepTwoDisableState_next <= 1'b1;    
            clock_state_next <= `CLOCK_DISABLE_STATE;
         end

         if (stepTwoDisableState) begin
            // s/w needs to send a reconfigureClockShape msg
            // to restart the clock
            
            // check for reconfig msg
            // check that msg was not to disable this clock (again)
            // then go to WAIT_FOR_SW_RECONFIG state to restart the clock
            if (clock_reconfig_r && (!disableClock)) begin
               clock_delay      <= 0;
               stopClocksDelayed_next <= 1;               
               clock_state_next <= `CLOCK_WAIT_FOR_SW_RECONFIG;
               
               stepOneDisableState_next <= 1'b0;     
               stepTwoDisableState_next <= 1'b0;      
            end 
         end
      end
      `CLOCK_WAIT_FOR_SW_RECONFIG: begin
         // state where the state machine will wait when "clock" is "high" and
         // we are in the middle of a reconfig waiting for SW to update
         // tolerance
         if (global_en_r) begin
            // send msg to sw to set the tolerance and go to wait
            msgOut <= 1;
            hw_tx_rdy <= 1'b1;
            
            // stop the timestamp clock for tolerance sw update
            // wait for restart clocks msg from s/w               
            clock_delay     <= 0;
            clock           <= clock_value_disable_or_reconfig;
            stopClocks_next <= 1'b1; 
            stopClocksDelayed_next <= 1'b0;
         end
         else begin
            // controlled clocks are disabled, keep waiting here
            clock_delay     <= 0;
            clock           <= clock_value_disable_or_reconfig;
         end
         
         // checking for "stopClocks" ensures that we ran for
         // at least 1 driverClk cycle while 
         // (a) ts circuit was enabled
         // (b) we were in this state and scheduled a 1'b0
         // (c) we set stopClocks_next in this state and it showed
         //        up as stopClocks high in next driverClk edge
         
         if (stopClocks) begin
            if (restartClocks) begin
               stopClocks_next <= 1'b0;
               clock_state_next <= `CLOCK_INIT_STATE;
            end
         end
      end
    endcase
  end
   
endmodule
`endif
