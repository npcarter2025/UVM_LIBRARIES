/****************************************************************************
*
* Copyright (C) 2014 Synopsys, Inc. All Rights Reserved.
*
* zceiClockGen.v
*
* This file contains the implementation of the clock generation logic
*
****************************************************************************/

//`define ZEBU_DEBUG_SEM_MODE_VERBOSE

module zceiClockGen #(parameter SIZE = 16, RES = 24, NB_CONSTR = 16) (
    output reg[SIZE-1:0] cclock, // controlled clock vector to be connected to user zceiClockControl macros
    output reg uclock,
    output reg ureset,
`ifdef SEM_SWT
    output reg zxlsys_clock,
    output reg zxlsys_reset,
    output reg filter_clock,
    output reg skew_clock,
    output reg composite_clock,
`endif
    output            dut_dreset,  // controlled reset
    output            dut_dresetn,  // controlled reset
    input[SIZE-1:0] clk_posedge_ready,
    input[SIZE-1:0] clk_negedge_ready,
    output[SIZE-1:0] clk_posedge_en,
    output[SIZE-1:0] clk_negedge_en
);

localparam CLOCK_PARAMS_FILE = "sem_clock_params.csv";

`ifdef SEM_SWT
localparam RESET_LENGTH = 10;
localparam ZXLSYS_CLOCK_PERIOD = 10;
localparam ZXLSYS_RESET_LENGTH = 101;
localparam ZXLSYS_TO_UCLOCK_RATIO = 200; 
localparam CLOCK_PERIOD = ZXLSYS_CLOCK_PERIOD * ZXLSYS_TO_UCLOCK_RATIO;

localparam UCLOCK_TO_FILTER_CLOCK_RATIO = 5;
localparam FILTER_CLOCK_NEGEDGE = CLOCK_PERIOD/UCLOCK_TO_FILTER_CLOCK_RATIO;
localparam FILTER_CLOCK_POSEDGE = CLOCK_PERIOD - FILTER_CLOCK_NEGEDGE;

localparam SKEW_CLOCK_POSEDGE = CLOCK_PERIOD * 7 / 10;    
localparam SKEW_CLOCK_NEGEDGE = CLOCK_PERIOD - SKEW_CLOCK_POSEDGE;
`else
localparam CLOCK_PERIOD = 10;
`endif

///@{ Parsing of clock params file
typedef struct {
    int clockId;
    int dutyHigh;
    int dutyLow;
    int phase;
    int reset;
    int group;
} ClockParam;

function int findFirstChar(input string str, input int from,
        input byte to_find);
    int pos;
    pos = from;

    if (from > str.len()) return -1;
    while (pos < str.len()) begin
        if (str[pos] == to_find) begin
            return pos;
        end
        pos = pos + 1;
    end
    return -1;
endfunction

// Return position of next field or -1 in error.
function int getIntField(input string line, input byte sep, input int from,
        output int field);
    int j;
    string tmp;

    j = findFirstChar(line, from, sep);
    if (j == -1) return -1;
    tmp = line.substr(from, j);
    if (tmp == "") return -1;
    field = tmp.atoi();

    return j + 1;
endfunction

// Parse clock configuration file and build a ClockParam structure from its
// data.
//
// File structure:
//TimeUnit
//s|ms|us|ns|ps
//ureset
//10
//ClockId,DutHigh,DutLow,Phase,Reset,Group
//1,2,3,4,7,0
//2,3,4,5,0,0
//3,5,2,1,0,1
//.,.,.,.
//.,.,.,.
//.,.,.,.
function int parseConfigFile(input string filename,
        output ClockParam clks[SIZE-1:0], output [31:0] uResetDuration);
    int file;
    string line;
    int i, num_line, ret;

    file = $fopen(filename, "r");
    if (!file) return -1;

    i = 0; num_line = 0;
    // Discard first two lines
    if (!$fgets(line, file)) return -1;
    if (!$fgets(line, file)) return -1;
    if (!$fgets(line, file)) return -1;
    if (!$fgets(line, file)) return -1;
    getIntField(line, "\n", 0, uResetDuration);

    if (!$fgets(line, file)) return -1;
    while(!$feof(file)) begin
        if($fgets(line, file)) begin
            i = getIntField(line, ",", 0, clks[num_line].clockId);
            i = getIntField(line, ",", i, clks[num_line].dutyHigh);
            i = getIntField(line, ",", i, clks[num_line].dutyLow);
            i = getIntField(line, ",", i, clks[num_line].phase);
            i = getIntField(line, ",", i, clks[num_line].reset);
            i = getIntField(line, "\n", i, clks[num_line].group);
            num_line = num_line + 1;
            if (num_line > SIZE) begin
`ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
                $display("File '%s' has more lines than expected.", filename);
`endif
                return -1;
            end
        end
    end
    // XXX clockgen breaks if not all clocks are specified.
    if (num_line < SIZE) begin
        for (int i = num_line; i < SIZE; i++) begin
            clks[i].clockId = i;
            clks[i].dutyHigh = clks[0].dutyHigh ;
            clks[i].dutyLow = clks[0].dutyLow;
            clks[i].phase = clks[0].phase;
            clks[i].reset = 0;
            clks[i].group = clks[0].group;
        end
    end
endfunction
///@}

reg [63:0] uclkCycleCnt;
reg [63:0] cclkCycleCnt [0:SIZE-1];
reg [31:0] uResetDuration;
int        nbClockGroup;

reg[SIZE-1:0] cclockEnabled;
reg[SIZE-1:0] cclockNegEdgeEnabled;

reg[SIZE-1:0] cclockEnabled_r;
reg[SIZE-1:0] cclockNegEdgeEnabled_r;

wire[SIZE-1:0] readyForCclock;
assign #1 readyForCclock = clk_posedge_ready;

wire[SIZE-1:0] readyForCclockNegEdge;
assign #1 readyForCclockNegEdge = clk_negedge_ready;

// XXX For now, we keep a global ready, a combination of all readyForCclock's.
reg [15:0] global_ready; // 1 bit per group

assign clk_posedge_en = cclockEnabled;
assign clk_negedge_en = cclockNegEdgeEnabled;

reg creset;
reg cresetn;

assign dut_dreset = creset;
assign dut_dresetn = cresetn;

`ifdef SEM_ZPRD
reg uclock_free;
wire uclock_rdy;

   reg freemode;
   reg uclock_mix;
   reg ureset_free;

initial begin
    uclock <= 0;
    forever begin
      #(CLOCK_PERIOD/2) if (uclock_rdy) uclock <= 1;
      #(CLOCK_PERIOD/2) if (uclock_rdy) uclock <= 0;
    end
end

initial begin
    uclock_free <= 0;
    forever #(CLOCK_PERIOD/2) uclock_free <= !uclock_free;
end

initial begin
   uclock_mix <= 0;
   forever begin
      if (freemode) begin
         #(CLOCK_PERIOD/2)  uclock_mix <= !uclock_mix;
      end
      else  begin
         #(CLOCK_PERIOD/2) if (uclock_rdy) uclock_mix <= 1;
         #(CLOCK_PERIOD/2) if (uclock_rdy) uclock_mix <= 0;
      end
   end
end

   
`else
initial begin
    uclock <= 0;
    forever #(CLOCK_PERIOD/2) uclock <= !uclock; 
end
`endif

initial begin
  #0;
  uResetDuration = uResetDuration + 2; // to match FW behavior
  `ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
  $display("[%t]: ureset lenght will be %d uclock cycles", $time(), uResetDuration);
  `endif
    ureset <= 1;
    repeat (uResetDuration) @(posedge uclock);
    ureset <= 0;
  `ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
  $display("[%t]: ureset done.", $time());
  `endif
end // initial begin

   

`ifdef SEM_ZPRD
initial begin
   #0;
   ureset_free <= 1;
   repeat (2) @(posedge uclock_free);
   ureset_free <= 0;
end
`endif
   
wire  [31:0] clocksNumber;
   
`ifdef SEM_SWT

initial begin
    zxlsys_clock <= 0;
    forever #(ZXLSYS_CLOCK_PERIOD/2) zxlsys_clock <= !zxlsys_clock;
end

initial begin
    zxlsys_reset <= 1;
    #(ZXLSYS_RESET_LENGTH) zxlsys_reset <= 0;
end

wire [SIZE-1:0] mask;

// set the last clocksNumber bits of the mask to 1
assign mask = (1<<clocksNumber)-1;

reg [15:0] clk_posedge_en_r, clk_negedge_en_r;
initial begin
    clk_posedge_en_r = 0;
    clk_negedge_en_r = 0;
end

always @(posedge uclock) begin
    clk_posedge_en_r = clk_posedge_en;
    clk_negedge_en_r = clk_negedge_en;
end
    
assign composite_clock = ((|( mask & clk_posedge_en_r)) || (|( mask & clk_negedge_en_r))) & uclock;
   
initial begin
    filter_clock <= 1;
    #(CLOCK_PERIOD/2); // we need to start the cycle in the same time as driver clock
    forever begin
       filter_clock <= 0;
       #(FILTER_CLOCK_NEGEDGE);
       filter_clock <= 1;
       #(FILTER_CLOCK_POSEDGE);      
    end
end

initial begin
    skew_clock <= 1;
    #(CLOCK_PERIOD/2); // we need to start the cycle in the same time as driver clock
    forever begin
       skew_clock <= 0;
       #(SKEW_CLOCK_NEGEDGE);
       skew_clock <= 1;
       #(SKEW_CLOCK_POSEDGE);   
    end
end  

`endif

always @(*) begin
    if (ureset == 1) global_ready = 0;
    else if (creset == 1) global_ready = 16'hFFFF;
    else begin
      for (int j = 0; j < nbClockGroup; j = j + 1) begin
          global_ready[j] = 1;
          for(int i = 0; i < clocksNumber; i = i + 1) begin
              if (clks[i].group == j) begin
                  if (((readyForCclock[i] === 0) && cclock[i] == 0) ||
                      ((readyForCclockNegEdge[i] === 0) && cclock[i] == 1)) begin
                      global_ready[j] = 0;
                  end
              end
          end
      end
    end
end

ClockParam clks[SIZE-1:0];

    import "DPI-C" context function int zebuSemDoBoardInit();

initial begin
    int ret;
    zebuSemDoBoardInit();
    ret = parseConfigFile(CLOCK_PARAMS_FILE, clks, uResetDuration);
    if (ret == -1) begin
`ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
        $display("File '%s' not found or with errors.", CLOCK_PARAMS_FILE);
`endif
        // Default clock param.
        for(int i = 0; i < clocksNumber; i = i + 1) begin
            clks[i].clockId = i;
            clks[i].dutyHigh = 1;
            clks[i].dutyLow = 1;
            clks[i].phase = 0;
            clks[i].reset = 0;
            clks[i].group = 0;
        end
    end

`ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
    $display("=== Dumping ClockParam structure. ===");
    for(int i = 0; i < clocksNumber; i = i + 1) begin
        $display("ClockId = %d; DutyHigh = %d; DutyLow = %d; Phase = %d, Reset = %d, Group = %d",
            clks[i].clockId, clks[i].dutyHigh,
            clks[i].dutyLow, clks[i].phase,
            clks[i].reset, clks[i].group);
    end
`endif
    nbClockGroup = 0;
    for(int i = 0; i < clocksNumber; i = i + 1) 
      if (nbClockGroup < clks[i].group) 
        nbClockGroup = clks[i].group;
    nbClockGroup++;        
`ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
    $display("nb clock groups = %d", nbClockGroup);
`endif

end

initial begin
    cclock <= 0;
    cclockEnabled <= 0;
    cclockNegEdgeEnabled <= 0;
    uclkCycleCnt = 0;
    for(int i = 0; i < clocksNumber; i = i + 1) begin
	cclkCycleCnt[i] = 0;
    end
end

typedef struct {
    int scheduled_delay;
    int requested_delay;
} ClockSched;
ClockSched clockSched[SIZE-1:0];
event delay_granted[SIZE-1:0];

bit [SIZE-1:0] first_turn;
initial begin
  for (int j=0;j<SIZE;j++) begin
    first_turn[j]= 1;
  end
end

genvar i;
task clockgen_debug_display(int i);
`ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
    $display("[%t] CLOCK =%d / requested_delay=%d cclock=%d", $time(), i,
             clockSched[i].requested_delay, cclock[i]);
`endif
endtask

for(i = 0; i < SIZE; i = i + 1) begin : clock_gen
    always begin
        if (first_turn[i]) begin
          if (clks[i].dutyLow<clks[i].phase) begin
            clockSched[i].requested_delay =clks[i].dutyLow-clks[i].phase;
            cclock[i] = 0;
            clockgen_debug_display(i);
            @(delay_granted[i]);
          end
        end
        else begin
          clockSched[i].requested_delay =clks[i].dutyLow;
          cclock[i] = 0;
          clockgen_debug_display(i);
          @(delay_granted[i]);
        end
        clockSched[i].requested_delay = first_turn[i]?clks[i].dutyHigh-(clks[i].phase-clks[i].dutyLow) : clks[i].dutyHigh;
        cclock[i] = 1;
        clockgen_debug_display(i);
        @(delay_granted[i]);
        first_turn[i] = 0;
    end
end

always @(posedge uclock or posedge ureset) begin : clock_scheduler
    if (ureset) begin
    end
    else begin
        for (int j=0;j<nbClockGroup;j++) begin
            `ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
            $display("[%t] CLOCK GROUP=%d / global_ready=%d", $time(), j, global_ready[j]);
            `endif
            if (global_ready[j]) begin
                int i;
                int min;
                for(i = 0; i < clocksNumber; i++) begin
                    if (clks[i].group == j) begin
                        if (clockSched[i].scheduled_delay == 0) begin
                            clockSched[i].scheduled_delay = clockSched[i].requested_delay;
                        end
                        `ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
                        $display("[%t] CLOCK GROUP=%d / CLOCK %d requested delay %d", $time(), j, i, clockSched[i].requested_delay);
                        `endif
                    end
                end
                min = 65535;
                for(i = 0; i < clocksNumber; i++) begin
                    if (clks[i].group == j) begin
                        if (min > clockSched[i].scheduled_delay) begin
                            min = clockSched[i].scheduled_delay;
                        end
                     end
                end
                `ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
                $display("[%t] CLOCK GROUP=%d / min=%d", $time(), j, min);
                `endif
                for(i = 0;i < clocksNumber; i++) begin
                    if (clks[i].group == j) begin
                        clockSched[i].scheduled_delay = clockSched[i].scheduled_delay - min;
                        if (clockSched[i].scheduled_delay == 0) begin
                            -> delay_granted[i];
                        end
                    end
                end
            end
        end
    end
end

always @(posedge uclock) begin
    int i, j;
    int next_min [15:0];
    int next_delay [15:0];

    #1;
    for(i = 0;i < clocksNumber; i++) begin
        cclockEnabled_r[i] = 0;
        cclockNegEdgeEnabled_r[i] = 0;
        next_min[i] = 65535;
    end


    for(j = 0;j<nbClockGroup;j++) begin
        for(i = 0; i < clocksNumber; i++) begin

            if (clks[i].group == j) begin
                if (clockSched[i].scheduled_delay == 0) begin
                    next_delay[j] = clockSched[i].requested_delay;
                end else begin
                    next_delay[j] = clockSched[i].scheduled_delay;
                end

            end
            if (next_min[j] > next_delay[j]) begin
                next_min[j] = next_delay[j];
            end
        end
    end


    for(j = 0;j<nbClockGroup;j++) begin
        for(i = 0; i < clocksNumber; i++) begin
            if (clks[i].group == j) begin
                if (clockSched[i].scheduled_delay == 0) begin
                    next_delay[j] = clockSched[i].requested_delay;
                end else begin
                    next_delay[j] = clockSched[i].scheduled_delay;
                end
                if (next_delay[j] == next_min[j]) begin
                    if (cclock[i] == 0) begin
                        cclockEnabled_r[i] = 1;
                    end
                    else begin
                        cclockNegEdgeEnabled_r[i] = 1;
                    end
                end
            end
        end
    end
end

always @(*) begin
    for(int j = 0;j<nbClockGroup;j++) begin
        for(int i = 0; i < clocksNumber; i++) begin
            if (clks[i].group == j) begin

                cclockEnabled[i] = cclockEnabled_r[i] & global_ready[j];
                cclockNegEdgeEnabled[i] = cclockNegEdgeEnabled_r[i] & global_ready[j];
            end
        end
    end
end

// handling of creset
initial begin

  int i;
  int reset_lenght = 0;
  int clockid = 0;
  #0;
  creset = 1;
  cresetn = 0;
  @(posedge uclock);
  for(i=0;i< clocksNumber;i++) begin
    if (clks[i].reset != 0) begin 
      reset_lenght = clks[i].reset;
      clockid = i;
    end
  end
  if (reset_lenght == 0) begin
    reset_lenght = 1;
    clockid = 0;
  end
  `ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
  $display("[%t]: creset lenght will be %d clock cycles of clock %d", $time(), reset_lenght, clockid);
  `endif
  repeat (reset_lenght) @(posedge cclock[clockid]);
  creset = 0;
  cresetn = 1;
  `ifdef ZEBU_DEBUG_SEM_MODE_VERBOSE
  $display("[%t]: creset done", $time());
  `endif
end

// uclkCycleCnt is a cycle counter driven by driver clock
// It is used to be displayed in log file for SEM
// cclkCycleCnt[i] is a cycle counter driven by each cclock
// It is used to be displayed in log file for SEM
always @(posedge uclock)
    uclkCycleCnt <= uclkCycleCnt + 1;

generate
    for(i = 0; i < SIZE; i = i + 1) begin: cclk_cycle
	always @(posedge cclock[i])
		cclkCycleCnt[i] <= cclkCycleCnt[i] + 1;
    end
endgenerate

endmodule
