/********************************************************
 * File:        clockDelayPort.v
 *              Configurable clock generator
 * Author:      Meng-Chyi Lin
 * Date:        2017/07/05
 ********************************************************/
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
  
  parameter PRECISION = 24;

  reg [PRECISION-1:0] dutyLow = initial_dutyLow;
  reg [PRECISION-1:0] dutyHigh = initial_dutyHigh;
  reg [PRECISION-1:0] phase = initial_phase;
  reg resetValue = initial_resetValue;
  reg [PRECISION-1:0] resetDuration = initial_resetDuration;

  /* module interface */ 
  output reg reset = (initial_resetDuration) ? initial_resetValue : (~initial_resetValue); 
  output reg clock = (initial_phase < initial_dutyLow)?(1'b0):(1'b1);
  
  wire cclock;  // Dummy for UTF command "zemi3 -default_cclk <clockDelayPort>.cclock
  zceiClockPort u_zceiClockPort (.cclock(cclock));

  wire uclock;
  zebu_reqsig_clock_driverclock u_uclock(.o(uclock));

  // Generate reset
  reg reset_init = 0;

  reg [PRECISION-1:0] reset_l_min = (resetDuration) ? resetDuration : {PRECISION{1'b1}};
  wire [PRECISION-1:0] reset_g_min;
  wire reset_ts_g_en;
  
  generate
    if ( PRECISION <= 16 )
      zebu_bb_ts_rtl_clock_16 u_reset_ts(.ts_g_min(reset_g_min), .ts_g_en(reset_ts_g_en), .ts_l_min(reset_l_min), .ts_l_rdy(1'b1));
    else if ( PRECISION <= 24 )
      zebu_bb_ts_rtl_clock u_reset_ts(.ts_g_min(reset_g_min), .ts_g_en(reset_ts_g_en), .ts_l_min(reset_l_min), .ts_l_rdy(1'b1));
    else if ( PRECISION <= 32 )
      zebu_bb_ts_rtl_clock_32 u_reset_ts(.ts_g_min(reset_g_min), .ts_g_en(reset_ts_g_en), .ts_l_min(reset_l_min), .ts_l_rdy(1'b1));
    else
      zebu_bb_ts_rtl_clock_64 u_reset_ts(.ts_g_min(reset_g_min), .ts_g_en(reset_ts_g_en), .ts_l_min(reset_l_min), .ts_l_rdy(1'b1));
  endgenerate

  always @(posedge uclock) begin
    if (reset != resetValue && reset_init && resetDuration > 0) begin  // Check reconfigure

      reset <= resetValue;
      reset_l_min <= resetDuration;
      reset_init <= 0;

    end else if(reset_ts_g_en) begin
      if(reset == resetValue) begin
        if(reset_g_min > reset_l_min) begin

          $fatal("XLSIM Error: clockDelayPort:reset .ts_g_min(%d) > .ts_l_min(%d)", reset_g_min, reset_l_min);
          $finish;

        end else if ( reset_g_min == reset_l_min ) begin // My event

          reset <= ~resetValue;
          reset_l_min <= {PRECISION{1'b1}};

        end else begin

          reset_l_min <= (reset_l_min - reset_g_min);

        end
      end
    end  
  end

  // Generate clock
  reg [PRECISION-1:0] clock_l_min = (initial_phase < initial_dutyLow) ? 
                                    (initial_dutyLow - initial_phase):
                                    ((initial_dutyLow+initial_dutyHigh)-initial_phase);
  wire [PRECISION-1:0] clock_g_min;
  wire clock_ts_g_en;

  generate
    if ( PRECISION <= 16 )
      zebu_bb_ts_rtl_clock_16 u_clock_ts(.ts_g_min(clock_g_min), .ts_g_en(clock_ts_g_en), .ts_l_min(clock_l_min), .ts_l_rdy(1'b1));
    else if ( PRECISION <= 24 )
      zebu_bb_ts_rtl_clock u_clock_ts(.ts_g_min(clock_g_min), .ts_g_en(clock_ts_g_en), .ts_l_min(clock_l_min), .ts_l_rdy(1'b1));
    else if ( PRECISION <= 32 )
      zebu_bb_ts_rtl_clock_32 u_clock_ts(.ts_g_min(clock_g_min), .ts_g_en(clock_ts_g_en), .ts_l_min(clock_l_min), .ts_l_rdy(1'b1));
    else
      zebu_bb_ts_rtl_clock_64 u_clock_ts(.ts_g_min(clock_g_min), .ts_g_en(clock_ts_g_en), .ts_l_min(clock_l_min), .ts_l_rdy(1'b1));
  endgenerate

  always @(posedge uclock) begin
    if (clock_ts_g_en) begin
      if (clock_g_min > clock_l_min) begin
    
        $fatal("XLSIM Error: clockDelayPort:clock .ts_g_min(%d) > .ts_l_min(%d)", clock_g_min, clock_l_min);
        $finish;
      
      end else if (clock_g_min == clock_l_min) begin
    
        clock <= ~clock;
        clock_l_min <= (clock) ? dutyLow : dutyHigh;

      end else begin

        clock_l_min <= (clock_l_min - clock_g_min);

      end
    end  
  end
  
  // Function example to configure clock and reset during runtime
  // TDB

endmodule 
