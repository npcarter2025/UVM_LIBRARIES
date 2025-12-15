// --------------------------------------------------------------
//                   Copyright Message(c) EVE
// --------------------------------------------------------------
// LEGAL NOTICE: This file is the sole property of
// EMULATION AND VERIFICATION ENGINEERING (EVE).
// --------------------------------------------------------------

(* keep_hierarchy = "yes" *) module ts_runman #( parameter N = 8, P = 24 ) (

  // CLOCKS & ENABLES
  input            in_pclk_free,    // wired to in_pclk in backend for ZS3
  input            in_pclk,
  output           pclk_ready_out,
  input            pclk_ready_in,
  output [N-1:0]   dclk_posedge_ready,
  output [N-1:0]   dclk_negedge_ready,
  input  [N-1:0]   dclk_posedge_en,
  input  [N-1:0]   dclk_negedge_en,
  input            clock_stopped_at_init,
  input            reset,

  // TRIGGERS
  input  [31:0]    ts_trigger, // dynamic and static triggers, 32 on Orion, 16 on ZS3

  // RTL CLOCK DELAYS
  output [P-1:0]   ts_l_min,   // OUTPUT local minimum to inject (all bits held high when disabled)
  input            ts_l_en,    // INPUT strobe that scheduled local minimum has matured (is global minimum) -- missing on Orion
  output           ts_l_dis,   // OUTPUT held high when no delay to schedule (overrides ts_l_rdy)
  output           ts_l_rdy,   // OUTPUT hold high on ZS3, inverse of ts_l_dis on Orion
  input  [P-1:0]   ts_g_min,   // INPUT global minimum
  input            ts_g_en,    // INPUT time is progressing
  output           ts_g_rdy    // OUTPUT set low to stop time progression (high on async event, ie. time=0, even though g_time constant)
);

  `define   WORD(X)            (X * 32)

  localparam COMMAND_IN_SIZE  = `WORD(5);
  localparam COMMAND_OUT_SIZE = `WORD(4)+16;
  localparam STATUS_IN_SIZE   = `WORD(1);
  localparam STATUS_OUT_SIZE  = `WORD(10)+4;
  localparam TIME_COUNT_RES   = 64;
   
  wire [TIME_COUNT_RES-1:0]   ts_g_time;

  // Reset
  reg                         init_done;
  reg                         reset_r;
  wire                        reset_sync;
  assign                      reset_sync = reset_r | ~init_done; 

  // Capture async reset
  always @(posedge in_pclk_free or posedge reset) begin
    if (reset) begin
      reset_r <= 1;
    end 
    else begin
      reset_r <= reset;
    end
  end

  ts_runman_time_count #(
    .P              (P),
    .TIME_COUNT_RES (TIME_COUNT_RES)
  ) global_time_count (
    .sys_pclk       (in_pclk),
    .sys_pclk_init  (~init_done), // do not reset time counters on restore
    .ts_prt_g_en    (ts_g_en),
    .ts_prt_g_inc   (ts_g_min),
    .reg_ts_counter (ts_g_time)
  );

  // ----------------- COMMAND MODULE ------------------------

  // state definitions
  localparam STATE_INIT    = 3'b000;
  localparam STATE_IDLE    = 3'b001;
  localparam STATE_ACK     = 3'b010;
  localparam STATE_NACK    = 3'b011;
  localparam STATE_WAIT    = 3'b100;
  localparam STATE_RESET   = 3'b111;

  localparam EVENT_PENDING = 2'b00; 
  localparam EVENT_DONE    = 2'b01;

  wire [COMMAND_IN_SIZE-1:0]  command_in_message;
  wire                        command_in_tx_rdy;
  reg                         command_in_rx_rdy;
  reg                         command_in_rx_rdy_nxt;

  reg [2:0]            state, state_nxt;
  reg [1:0]            event_state, event_state_nxt;
  reg                  event_pending;
  reg                  event_done, event_done_r;
  reg                  busy_waiting;
  reg                  command;
  reg                  busy_nack;
  reg                  load_input;
  reg                  load_edge_count;
  reg                  load_time;

  // command_in header
  wire                 blocking;
  wire                 run_edges;
  wire                 trigger_en;
  wire                 stop_clock;
  wire                 stop_time;
  wire                 free_clock;
  wire                 free_time;
  wire                 interrupt; 
  wire                 stop_pclk;
  wire                 free_pclk;
  wire                 run_tic;
  wire                 run_pclk;
  wire [N-1:0]         clock_run_mask; // single clock or group mask
  wire [N-1:0]         clock_req_mask; // single clock or group mask
  wire [31:0]          trigger_mask;
  wire [63:0]          run_units; // edges (requested or timeout), time (requested or timeout) 

  wire [N-1:0]         dclk_posedge_mask;
  wire [N-1:0]         dclk_negedge_mask;

  reg                  blocking_r;
  reg                  trigger_en_r;
  reg  [N-1:0]         cmd_clock_run_mask_r, event_clock_run_mask_r; // single clock or group mask
  reg  [N-1:0]         event_clock_req_mask_r; // single clock or group mask
  reg                  event_tic_req_r;
  reg                  event_pclk_req_r;
  reg                  event_edge_req_r;
  reg  [31:0]          trigger_mask_r;
  reg  [63:0]          run_units_r; // edges (requested or timeout), time (requested or timeout) 
  reg                  run_edges_r;
  reg                  run_tic_r;
  reg                  run_pclk_r;

  assign blocking          = command_in_message[`WORD(0)];
  assign run_edges         = command_in_message[`WORD(0)+1]; 
  assign trigger_en        = command_in_message[`WORD(0)+2]; 
  assign stop_clock        = command_in_message[`WORD(0)+3]; 
  assign stop_time         = command_in_message[`WORD(0)+4]; 
  assign free_clock        = command_in_message[`WORD(0)+5]; 
  assign free_time         = command_in_message[`WORD(0)+6]; 
  assign interrupt         = command_in_message[`WORD(0)+7]; 
  assign stop_pclk         = command_in_message[`WORD(0)+8]; 
  assign free_pclk         = command_in_message[`WORD(0)+9]; 
  assign run_tic           = command_in_message[`WORD(0)+10]; 
  assign run_pclk          = command_in_message[`WORD(0)+11]; 
  assign dclk_posedge_mask = { N {command_in_message[`WORD(0)+12]} }; 
  assign dclk_negedge_mask = { N {command_in_message[`WORD(0)+13]} }; 
                             // word 0, bits 14-15 unused
  assign clock_run_mask    = command_in_message[`WORD(1)-1  : `WORD(0)+16]; 
  assign clock_req_mask    = command_in_message[`WORD(1)+15 : `WORD(1)]; 
                             // word 1, bits 16-31 unused
  assign trigger_mask      = command_in_message[`WORD(3)-1  : `WORD(2)]; 
  assign run_units         = command_in_message[`WORD(5)-1  : `WORD(3)]; 


  // command out header
  //wire [COMMAND_OUT_SIZE-1:0] command_out_message;
  wire [STATUS_OUT_SIZE-1:0]  command_out_message; // hack
  wire                        command_out_rx_rdy;
  reg                         command_out_tx_rdy;
  reg                         command_out_tx_rdy_nxt;

  reg [31:0]          ts_trigger_r;
  reg                 hit_trigger;
  reg                 hit_trigger_last;
  reg [N-1:0]         hit_trigger_mask;
  reg                 hit_edge_timeout;
  reg [15:0]          hit_edge_timeout_mask;
  reg                 hit_time_timeout;
  reg                 hit_timeout_last;
  reg                 hit_tic_timeout;
  reg [(2*N)-1:0]     clock_status;
  reg                 busy_nack_r;

  assign command_out_message[`WORD(0)]   = ~blocking_r; //non-blocking ack; 
  assign command_out_message[`WORD(0)+1] = blocking_r;
  assign command_out_message[`WORD(0)+2] = hit_trigger_last;
  assign command_out_message[`WORD(0)+3] = hit_timeout_last; // edge-based or time-based
  assign command_out_message[`WORD(0)+4] = busy_nack_r;
  assign command_out_message[`WORD(1)-1  : `WORD(0)+5] = 0; // word 0, bits 5-31 unused
  assign command_out_message[`WORD(3)-1  : `WORD(1)]   = run_units_r; 
  assign command_out_message[`WORD(4)-1  : `WORD(3)]   = ts_trigger_r; 

  // commands
  reg                  cmd_stop_clock,   cmd_stop_clock_r;
  reg                  event_stop_clock, event_stop_clock_r;
  reg                  cmd_stop_time,    cmd_stop_time_r;
  reg                  event_stop_time,  event_stop_time_r;
  reg                  cmd_free_clock,   cmd_free_clock_r;
  reg                  event_free_clock, event_free_clock_r;
  reg                  cmd_free_time,    cmd_free_time_r;
  reg                  event_free_time,  event_free_time_r;
  reg                  cmd_free_pclk,    cmd_free_pclk_r;
  reg                  event_free_pclk,  event_free_pclk_r;
  reg                  cmd_stop_pclk,    cmd_stop_pclk_r;
  reg                  event_stop_pclk,  event_stop_pclk_r;
  reg                  cmd_interrupt;

  reg                  cmd_stop_all_clocks, cmd_stop_all_clocks_r;

  reg [N-1:0]          dclk_posedge_ready_r;
  reg [N-1:0]          dclk_negedge_ready_r;
  reg [N-1:0]          dclk_posedge_mask_r;
  reg [N-1:0]          dclk_negedge_mask_r;
  reg                  pclk_ready_out_r;
  reg                  ts_g_rdy_r;

  reg  [63:0]          edge_count; // edges (requested or timeout)
  reg  [P-1:0]         time_count; // time  (requested or timeout)
  wire                 edge_req;
  
  wire                 time_req;
  reg                  time_req_r;

  reg                  first_edge, first_delay;

  wire                 cycles_req_pclk;
  wire                 cycles_req_tic;
  (* keep = "true" *) reg  [63:0]          g_tic_count;
  (* keep = "true" *) reg  [63:0]          g_pclk_count;
  reg  [63:0]          g_count_stop;
  reg  [63:0]          g_edge_count[0:N-1];

  // time counter
  reg  [P-1:0]         ts_l_min_r;
  reg                  ts_l_dis_r;


  // General
  integer j;

  initial begin
    init_done             = 0;

    state                 = STATE_INIT; 
    event_state           = EVENT_DONE; 
    pclk_ready_out_r      = 0;
    dclk_posedge_ready_r  = 0; 
    dclk_negedge_ready_r  = 0;

    hit_trigger           = 0;
    hit_edge_timeout_mask = 0;
    hit_time_timeout      = 0;
    hit_tic_timeout       = 0;
    hit_trigger_last      = 0;

    command               = 0;

    edge_count            = 0;
    time_count            = 0;
    first_edge            = 0;

    ts_l_min_r            = { P{1'b1} };
    ts_l_dis_r            = 1;
    ts_g_rdy_r            = 1;
    first_delay           = 0;
  end
  
  `ifdef ORION
  zceiMessageInPort_cmd #(COMMAND_IN_SIZE) zceiMessageInPort_cmd_in (
  `else
  zceiMessageInPort     #(COMMAND_IN_SIZE) zceiMessageInPort_cmd_in (
  `endif
    .transmitReady (command_in_tx_rdy),
    .receiveReady  (command_in_rx_rdy),
    .message       (command_in_message)
  );

  //zceiMessageOutPort #(COMMAND_OUT_SIZE) zceiMessageOutPort_cmd_out (
  `ifdef ORION
  zceiMessageOutPort_cmd #(STATUS_OUT_SIZE) zceiMessageOutPort_cmd_out ( // fake size due to zNetgen bug
  `else
  zceiMessageOutPort     #(STATUS_OUT_SIZE) zceiMessageOutPort_cmd_out ( // fake size due to zNetgen bug
  `endif
    .transmitReady (command_out_tx_rdy),
    .receiveReady  (command_out_rx_rdy),
    .message       (command_out_message)
  );

  // Main state machine
  always @(*) begin
    state_nxt              <= state;

    command_in_rx_rdy_nxt  <= 0;
    command_out_tx_rdy_nxt <= 0;

    load_input             <= 0;
 
    cmd_stop_pclk          <= 0;
    cmd_stop_clock         <= 0;
    cmd_stop_time          <= 0;
    cmd_free_pclk          <= 0;
    cmd_free_clock         <= 0;
    cmd_free_time          <= 0;
    cmd_interrupt          <= 0;

    cmd_stop_all_clocks    <= 0;

    command                <= 0;
    event_pending          <= 0;
    busy_nack              <= 0;

    init_done              <= 1;

    case(state)

      STATE_INIT:     begin
                        init_done <= 1;
                        state_nxt <= STATE_RESET;
                      end
      STATE_RESET:    begin
                        init_done <= 0;
                        state_nxt <= STATE_IDLE;
                      end
      STATE_IDLE:     begin
                        // Handle ack on conclusion of blocking event
                        if (event_done_r & blocking_r) begin // no message on message port
                          state_nxt <= STATE_ACK;
                        end

                        // Receive message on port
                        else if (command_in_tx_rdy) begin
                          load_input            <= 1;
                          command_in_rx_rdy_nxt <= 1;

                          // Immediate "commands" -- acks are "non-blocking" type
                          // Interrupt -- treat the same inside and outside of a run
                          if (interrupt) begin
                            load_input     <= 0;
                            cmd_interrupt  <= 1;
                            command        <= 1;
                            cmd_stop_all_clocks <= stop_clock; // optional design clock stopping (not driver clock)
                            cmd_stop_time  <= stop_time;       // optional time-stopping
                            state_nxt      <= STATE_ACK; 
                          end

                          // STOP CLOCKS / TIME
                          else if (stop_pclk) begin     // differs from spec
                            cmd_stop_pclk  <= 1;
                            command        <= 1;
                            state_nxt      <= STATE_ACK; 
                          end   
                          else if (stop_clock) begin
                            cmd_stop_clock <= 1;
                            command        <= 1;
                            state_nxt      <= STATE_ACK; 
                          end   
                          else if (stop_time) begin
                            cmd_stop_time  <= 1;
                            command        <= 1;
                            state_nxt      <= STATE_ACK; 
                          end

                          // FREE CLOCKS / TIME
                          else if (free_pclk) begin
                            cmd_free_pclk  <= 1;
                            command        <= 1;
                            state_nxt      <= STATE_ACK; 
                          end   
                          else if (free_clock) begin
                            cmd_free_clock <= 1;
                            command        <= 1;
                            state_nxt      <= STATE_ACK; 
                          end   
                          else if (free_time) begin
                            cmd_free_time  <= 1;
                            command        <= 1;
                            state_nxt      <= STATE_ACK; 
                          end   
                          
                          // Blocking and non-blocking "events"
                          else begin
                            if (busy_waiting) begin // Reject overlapping event runs
                              load_input   <= 0;
                              state_nxt    <= STATE_NACK; 
                            end
                            else begin
                              state_nxt    <= |run_units ? STATE_WAIT : STATE_ACK;
                              // Only dispatch if edges/time > 0, immediate ack otherwise
                            end
                          end

                        end // command_in_tx_rdy 
                      end   // STATE_IDLE

      STATE_ACK:      begin 
                        command_out_tx_rdy_nxt <= 1; 
                        if (command_out_rx_rdy) begin 
                          state_nxt <= STATE_IDLE;
                        end
                      end

      STATE_NACK:     begin 
                        busy_nack <= 1;
                        command_out_tx_rdy_nxt <= 1; 
                        if (command_out_rx_rdy) begin
                          state_nxt <= STATE_IDLE;
                        end
                      end

      STATE_WAIT:     begin
                        state_nxt <= blocking_r ? STATE_IDLE : STATE_ACK; 
                        event_pending <= 1;
                      end

      default:        begin
                        state_nxt <= STATE_IDLE;
                      end

    endcase
  end // always  



  // Blocking or non-blocking runs based upon edges or time 
  always @(*) begin

    event_state_nxt  <= event_state;
    event_done       <= 0;
    busy_waiting     <= 0;

    event_stop_clock <= 0;
    event_stop_time  <= 0;
    event_stop_pclk  <= 0;
    event_free_clock <= 0;
    event_free_time  <= 0;
    event_free_pclk  <= 0;

    load_edge_count  <= 0;
    load_time        <= 0;
    hit_trigger      <= 0;
    hit_edge_timeout <= 0;
    hit_time_timeout <= 0;
    hit_tic_timeout  <= 0;

    case(event_state)

      EVENT_PENDING: begin
                       busy_waiting <= 1;

                       if (cmd_interrupt) begin
                           event_state_nxt <= EVENT_DONE;
                       end

                       // Run until trigger hit or timeout
                       else if (trigger_en_r) begin 
                         // Trigger hit
                         if (|(trigger_mask_r & ts_trigger) & ~(first_edge | first_delay)) begin   // ignore first run_unit
                           event_stop_clock <= 1;                                  // stops only the clocks in the run mask
                           hit_trigger <= 1;
                           event_state_nxt <= EVENT_DONE;
                           event_done <= 1;
                         end
                         // Edge timeout
                         else if (edge_req) begin
                           event_stop_clock <= 1;                                  // stops only the clocks in the run mask
                           hit_edge_timeout <= 1;
                           event_state_nxt <= EVENT_DONE;
                           event_done <= 1;
                         end
                         // Time timeout
                         else if (time_req_r) begin
                           event_stop_time  <= 1;                                  // stops only the clocks in the run mask
                           hit_time_timeout <= 1;
                           event_state_nxt <= EVENT_DONE;
                           event_done <= 1;
                         end
                         // Tic timeout 
                         else if (cycles_req_tic) begin   
                           event_stop_time  <= 1;
                           hit_tic_timeout  <= 1;
                           event_state_nxt <= EVENT_DONE;
                           event_done <= 1;
                         end
                       end

                       // Driver clock cycle run 
                       else if (cycles_req_pclk) begin   
                         event_stop_pclk  <= 1; 
                         event_state_nxt <= EVENT_DONE;
                         event_done <= 1;
                       end

                       // Tic clock cycle run 
                       else if (cycles_req_tic) begin   
                         event_stop_time  <= 1;
                         event_state_nxt <= EVENT_DONE;
                         event_done <= 1;
                       end

                       // Run until time or edge (ignore triggers)
                       else if (edge_req) begin   
                           event_stop_clock <= 1;                                  // stops only the clocks in the run mask
                           event_state_nxt <= EVENT_DONE;
                           event_done <= 1;
                       end
                       else if (time_req_r) begin 
                           event_stop_time  <= 1;
                           event_state_nxt <= EVENT_DONE;
                           event_done <= 1;
                       end

                     end

      EVENT_DONE:    begin
                        if (event_pending) begin
                          if (run_edges_r) begin
                            load_edge_count  <= 1; 
                            event_free_clock <= 1;
                            event_free_time  <= 1;
                          end  
                          else if (run_tic_r) begin
                            load_edge_count  <= 1; 
                            event_free_pclk  <= 1;
                            event_free_clock <= 1;
                            event_free_time  <= 1;
                          end  
                          else if (run_pclk_r) begin
                            load_edge_count  <= 1; 
                            event_free_pclk  <= 1;
                          end  
                          // Run with time
                          else begin 
                            load_time        <= 1;
                            event_free_clock <= 1;
                            event_free_time  <= 1;
                          end
                          event_state_nxt <= EVENT_PENDING;
                        end
                     end

      default:       begin
                       event_state_nxt <= EVENT_DONE;
                     end
    endcase 
  end // always

  // General 
  always @(posedge in_pclk_free) begin

    if (reset_sync) begin
      state                   <= STATE_IDLE;  // start in reset state?
      event_state             <= EVENT_DONE;
      event_done_r            <= 0;
      command_in_rx_rdy       <= 0; 
      command_out_tx_rdy      <= 0;
      pclk_ready_out_r        <= ~clock_stopped_at_init;
      dclk_posedge_ready_r    <= { N{~clock_stopped_at_init} };
      dclk_negedge_ready_r    <= { N{~clock_stopped_at_init} };
      cmd_stop_pclk_r         <= 0;
      event_stop_pclk_r       <= 0;
      cmd_free_pclk_r         <= 0; 
      event_free_pclk_r       <= 0; 
      cmd_stop_clock_r        <= 0; 
      event_stop_clock_r      <= 0; 
      cmd_stop_time_r         <= 0; 
      event_stop_time_r       <= 0; 
      cmd_free_clock_r        <= 0; 
      event_free_clock_r      <= 0; 
      cmd_free_time_r         <= 0; 
      event_free_time_r       <= 0; 
      cmd_stop_all_clocks_r   <= 0; 
      busy_nack_r             <= 0; 
      ts_trigger_r            <= 0; 
      hit_trigger_last        <= 0; 
      hit_timeout_last        <= 0; 
      hit_trigger_mask        <= 0; 
      hit_edge_timeout_mask   <= 0;
      blocking_r              <= 0;    
      trigger_en_r            <= 0;  
      cmd_clock_run_mask_r    <= 0; 
      event_clock_run_mask_r  <= 0;
      event_clock_req_mask_r  <= 0; 
      event_tic_req_r         <= 0;
      event_pclk_req_r        <= 0;
      event_edge_req_r        <= 0;
      trigger_mask_r          <= 0;
      run_units_r             <= 0;     
      run_edges_r             <= 0;
      run_tic_r               <= 0;
      run_pclk_r              <= 0;
      dclk_posedge_mask_r     <= { N{1'b1} };
      dclk_negedge_mask_r     <= { N{1'b1} };
    end

    else begin
      state                 <= state_nxt;
      event_state           <= event_state_nxt;

      event_done_r          <= event_done;

      command_in_rx_rdy     <= command_in_rx_rdy_nxt; 
      command_out_tx_rdy    <= command_out_tx_rdy_nxt;
  
      pclk_ready_out_r      <= pclk_ready_out;
      
      dclk_posedge_ready_r  <= dclk_posedge_ready;
      dclk_negedge_ready_r  <= dclk_negedge_ready;

      cmd_stop_pclk_r       <= cmd_stop_pclk;
      event_stop_pclk_r     <= event_stop_pclk;

      cmd_free_pclk_r       <= cmd_free_pclk;
      event_free_pclk_r     <= event_free_pclk;
  
      cmd_stop_clock_r      <= cmd_stop_clock;
      event_stop_clock_r    <= event_stop_clock;

      cmd_stop_time_r       <= cmd_stop_time;   
      event_stop_time_r     <= event_stop_time;   

      cmd_free_clock_r      <= cmd_free_clock;
      event_free_clock_r    <= event_free_clock;

      cmd_free_time_r       <= cmd_free_time;   
      event_free_time_r     <= event_free_time;   

      cmd_stop_all_clocks_r <= cmd_stop_all_clocks;

      busy_nack_r           <= busy_nack;

      ts_trigger_r          <= ts_trigger;

      hit_trigger_last      <= load_input ? 0 : hit_trigger_last | hit_trigger; // clear on cmd/event, set on trigger hit

      hit_timeout_last      <= load_input ? 0 : hit_timeout_last | hit_edge_timeout | hit_time_timeout | hit_tic_timeout; // clear on cmd/event, set on timeout


      // clocks stopped due to trigger hit
      hit_trigger_mask      <=  cmd_stop_clock                  ? hit_trigger_mask & ~cmd_clock_run_mask_r   : // clear on cmd_stop_clk
                               (event_stop_clock & ~hit_trigger ? hit_trigger_mask & ~event_clock_run_mask_r : // clear on other event_stop_clk
                               (event_stop_clock &  hit_trigger ? hit_trigger_mask |  event_clock_run_mask_r : // set on event_stop_clk trig hit 
                                hit_trigger_mask)); 

      // clocks stopped due to edge timeout
      hit_edge_timeout_mask <=  cmd_stop_clock                       ? hit_edge_timeout_mask & ~cmd_clock_run_mask_r   : // clear on cmd_stop_clk
                               (event_stop_clock & ~hit_edge_timeout ? hit_edge_timeout_mask & ~event_clock_run_mask_r : // clear on other event_stop_clk
                               (event_stop_clock &  hit_edge_timeout ? hit_edge_timeout_mask |  event_clock_run_mask_r : // set on event_stop_clk edge TO 
                                hit_edge_timeout_mask)); 

      if (load_input) begin
        blocking_r              <= blocking;    
        trigger_en_r            <= trigger_en;  
        cmd_clock_run_mask_r    <= command  ? clock_run_mask : cmd_clock_run_mask_r; 
        event_clock_run_mask_r  <= ~command ? clock_run_mask : event_clock_run_mask_r; 
        event_clock_req_mask_r  <= ~command ? clock_req_mask : event_clock_req_mask_r; 
        event_tic_req_r         <= ~command ? run_tic   : event_tic_req_r; 
        event_pclk_req_r        <= ~command ? run_pclk  : event_pclk_req_r; 
        event_edge_req_r        <= ~command ? run_edges : event_edge_req_r; 
        trigger_mask_r          <= trigger_mask;
        run_units_r             <= run_units;     
        run_edges_r             <= run_edges;
        run_tic_r               <= run_tic;
        run_pclk_r              <= run_pclk;

        dclk_posedge_mask_r     <= ~command ? dclk_posedge_mask : dclk_posedge_mask_r;
        dclk_negedge_mask_r     <= ~command ? dclk_negedge_mask : dclk_negedge_mask_r;
      end    

    end // else 

  end // always


  // Command processing (immediate) -- STOP / FREE

  assign ts_g_rdy                   = cmd_stop_time_r | event_stop_time   ? 0 :
                                     (cmd_free_time_r | event_free_time_r ? 1 :
                                      ts_g_rdy_r); 

  assign dclk_posedge_ready         = cmd_stop_all_clocks_r ? 0 :
                                     (cmd_stop_clock_r   ? ~cmd_clock_run_mask_r   & dclk_posedge_ready_r :
                                     (event_stop_clock   ? ~event_clock_run_mask_r & dclk_posedge_ready_r : // Imm. stop
                                     (cmd_free_clock_r   ?  cmd_clock_run_mask_r   | dclk_posedge_ready_r : 
                                     (event_free_clock_r ?  event_clock_run_mask_r | dclk_posedge_ready_r : 
                                      dclk_posedge_ready_r)))); 

  assign dclk_negedge_ready         = cmd_stop_all_clocks_r ? 0 :
                                     (cmd_stop_clock_r   ? ~cmd_clock_run_mask_r   & dclk_negedge_ready_r :
                                     (event_stop_clock   ? ~event_clock_run_mask_r & dclk_negedge_ready_r : // Imm. stop
                                     (cmd_free_clock_r   ?  cmd_clock_run_mask_r   | dclk_negedge_ready_r : 
                                     (event_free_clock_r ?  event_clock_run_mask_r | dclk_negedge_ready_r : 
                                      dclk_negedge_ready_r))));

  assign pclk_ready_out             = cmd_stop_pclk_r | event_stop_pclk   ? 0 :                             // Imm. stop
                                     (cmd_free_pclk_r | event_free_pclk_r ? 1 :
                                      pclk_ready_out_r); 

  

  // Driver clock runs
  wire   pclk_count_reached;
  assign pclk_count_reached = ~( |(g_pclk_count ^ g_count_stop) ); 
  assign cycles_req_pclk    = event_pclk_req_r & pclk_count_reached;  // high for 1 cycle
 
  // Tic clock runs
  wire   tic_count_reached;
  assign tic_count_reached  = ~( |(g_tic_count  ^ g_count_stop) ); 
  assign cycles_req_tic     = event_tic_req_r  & tic_count_reached;   // high for 1 cycle

  // Design clock runs
  wire   edge_count_reached;
  assign edge_count_reached  = ~( |(edge_count  ^ g_count_stop) ); 
  assign edge_req            = event_edge_req_r & edge_count_reached; // high for 1 cycle

  // Stop condition for driver clock and tic clock runs
  always @(posedge in_pclk_free) begin

    if (reset_sync | cmd_interrupt) begin
      g_count_stop <= {64{1'b1}};                                     // reset counter to max value
    end
    else if (load_edge_count) begin
      if (run_pclk) begin
        g_count_stop <= g_pclk_count + run_units; 
      end
      else if (run_tic) begin
        g_count_stop <= g_tic_count  + run_units; 
      end
      else if (run_edges) begin
        g_count_stop <= edge_count   + run_units; 
      end
    end

  end


  // Driver clock running
  wire pclk_edge_en;

 // `ifdef ORION
`ifdef SEM_ZPRD                                                                
  reg a, b;
  assign pclk_edge_en = a ^ b;

  always @(posedge in_pclk) begin
    a <= ~a;
  end

  always @(posedge in_pclk_free) begin
    b <= a;
  end
  `else
  assign pclk_edge_en = 1;
  `endif  

  // Time counter
  assign ts_l_min     = ts_l_min_r;
  assign ts_l_dis     = ts_l_dis_r;
  assign ts_l_rdy     = 1; 

  assign time_req     = ts_g_en & (ts_g_min >= ts_l_min); // for missing ts_l_en on Orion, tolerance support

  always @(posedge in_pclk) begin
    time_req_r <= time_req;
  end

  always @(posedge in_pclk_free) begin
    ts_g_rdy_r <= reset_sync ? ~clock_stopped_at_init : ts_g_rdy;
  end
    
  always @(posedge in_pclk_free) begin
    
    if ( reset_sync | (time_req & pclk_edge_en) | cmd_interrupt ) begin // delay has matured or interrupt issued
      ts_l_dis_r    <= 1;
      ts_l_min_r    <= { P{1'b1} };
      time_count    <= 0;
      first_delay   <= 0;
    end
    else if (load_time) begin // schedule delay immediately
      ts_l_dis_r    <= 0;
      ts_l_min_r    <= run_units_r[P-1:0];
      time_count    <= run_units_r[P-1:0];
      first_delay   <= 1;
    end
    else if (ts_g_en & pclk_edge_en) begin
      //ts_l_dis_r    <= 0;
      ts_l_min_r    <= |time_count ? time_count - ts_g_min : ts_l_min_r;
      time_count    <= |time_count ? time_count - ts_g_min : time_count;       
      first_delay   <= 0;
    end

  end // always

  // Driver clock counter
  always @(posedge in_pclk) begin     
    g_pclk_count <= g_pclk_count + 1;
  end
    
  // Tic clock counter
  always @(posedge in_pclk) begin     
    g_tic_count <= ts_g_en ? g_tic_count + 1 : g_tic_count;
  end

  // Design clock edge counter (masked)
  wire    dclk_edge_en;
  assign  dclk_edge_en   = |( (dclk_posedge_en & dclk_posedge_mask_r & event_clock_req_mask_r) |
                              (dclk_negedge_en & dclk_negedge_mask_r & event_clock_req_mask_r) ); 

  always @(posedge in_pclk) begin     
    edge_count <= (~load_edge_count) & dclk_edge_en ? edge_count + 1 : edge_count;
    first_edge <=   load_edge_count ? 1 : 
                   (dclk_edge_en    ? 0 :
                    first_edge);
  end

  // Global design clock edge counters
  genvar i;
  generate
  for (i = 0; i < N; i = i + 1) begin : global_edge_count
      always @(posedge in_pclk) begin     
          g_edge_count[i] <= dclk_posedge_en[i] | dclk_negedge_en[i] ? g_edge_count[i] + 1 : g_edge_count[i];    
      end
  end
  endgenerate



  // ----------------- STATUS MODULE ------------------------

  localparam STATE_STATUS_IDLE  = 0;
  localparam STATE_STATUS_ACK   = 1;
  localparam STATE_STATUS_ERR   = 2;

  //wire [STATUS_IN_SIZE-1:0]   status_in_message;
  wire [COMMAND_IN_SIZE-1:0]  status_in_message; // hack
  wire                        status_in_tx_rdy;
  reg                         status_in_rx_rdy;
  reg                         status_in_rx_rdy_nxt;
  wire                        pclk_count;
  wire                        tic_count;
  wire [3:0]                  g_edge_count_idx;
  (* keep = "true" *) reg  [63:0]                 g_edge_count_out;
  (* keep = "true" *) reg  [63:0]                 edges_remaining;
  wire [STATUS_OUT_SIZE-1:0]  status_out_message;
  wire                        status_out_rx_rdy;
  reg                         status_out_tx_rdy;
  reg                         status_out_tx_rdy_nxt;

  reg  [3:0]                  state_status, state_status_nxt;
  reg                         load_status_input;
  reg                         ts_g_en_r;
  reg                         pclk_ready_in_r;


  // Clock status data structure
  genvar m;
  generate
    for (m = 0; m < N; m = m + 1) begin : gen_clock_status
      always @(posedge in_pclk_free) begin
        if (reset_sync) begin
            clock_status[(2*m)+1:(2*m)] <= {~clock_stopped_at_init, ~clock_stopped_at_init};
        end
        else begin
            clock_status[(2*m)+1:(2*m)] <= { {dclk_posedge_ready[m] | dclk_negedge_ready[m] | hit_edge_timeout_mask[m]}, 
                                             {dclk_posedge_ready[m] | dclk_negedge_ready[m] | hit_trigger_mask[m]} };
        // 2-bit status: {RUNNING, STOPPED, STOPPED ON TRIGGER, STOPPED ON EDGE TIMEOUT}: {11, 00, 01, 10}
        end
      end
    end
  endgenerate

  // status in header
  assign g_edge_count_idx                              = status_in_message[3:0];  
  assign pclk_count                                    = status_in_message[4];  
  assign tic_count                                     = status_in_message[5];  

  // status out header
  assign status_out_message[`WORD(2)-1 : 0]            = ts_g_time; // current global time
  assign status_out_message[`WORD(4)-1 : `WORD(2)]     = g_edge_count_out;

  assign status_out_message[`WORD(4)+15 : `WORD(4)]    = { {16-N{1'b0}}, {dclk_posedge_ready_r | dclk_negedge_ready_r} };
  assign status_out_message[`WORD(5)-1  : `WORD(4)+16] = { {16-N{1'b0}}, {dclk_posedge_en      | dclk_negedge_en   } };
  assign status_out_message[`WORD(6)-1  : `WORD(5)]    = { {16-N{2'b00}}, clock_status };
  assign status_out_message[`WORD(8)-1  : `WORD(6)]    = edges_remaining;
  assign status_out_message[`WORD(10)-1 : `WORD(8)]    = { {64-P{1'b0}}, time_count };
  assign status_out_message[`WORD(10)]                 = hit_trigger_last;
  assign status_out_message[`WORD(10)+1]               = hit_timeout_last;
  assign status_out_message[`WORD(10)+2]               = ts_g_en_r;
  assign status_out_message[`WORD(10)+3]               = pclk_ready_in_r;

  //zceiMessageInPort #(STATUS_IN_SIZE) zceiMessageInPort_stat_in (
  `ifdef ORION
  zceiMessageInPort_stat #(COMMAND_IN_SIZE) zceiMessageInPort_stat_in ( // fake size due to zNetgen bug
  `else
  zceiMessageInPort      #(COMMAND_IN_SIZE) zceiMessageInPort_stat_in ( // fake size due to zNetgen bug
  `endif
    .transmitReady (status_in_tx_rdy),
    .receiveReady  (status_in_rx_rdy),
    .message       (status_in_message)
  );

  `ifdef ORION
  zceiMessageOutPort_stat #(STATUS_OUT_SIZE) zceiMessageOutPort_stat_out (
  `else
  zceiMessageOutPort      #(STATUS_OUT_SIZE) zceiMessageOutPort_stat_out (
  `endif
    .transmitReady (status_out_tx_rdy),
    .receiveReady  (status_out_rx_rdy),
    .message       (status_out_message)
  );

  initial begin
    state_status          = STATE_STATUS_IDLE;

    status_in_rx_rdy      = 0;    
    status_out_tx_rdy     = 0;    
    status_in_rx_rdy_nxt  = 0;    
    status_out_tx_rdy_nxt = 0;    

    clock_status          = 0;

    g_pclk_count          = 0;
    g_tic_count           = 0;
    for (j = 0; j < N; j = j + 1) begin
      g_edge_count[j] = 0;
    end

  end

  always @(*) begin
    // Defaults
    state_status_nxt            <= state_status;
    status_in_rx_rdy_nxt        <= 0;
    status_out_tx_rdy_nxt       <= 0;
    load_status_input           <= 0;

    case(state_status) 

        STATE_STATUS_IDLE:   begin
                               if (status_in_tx_rdy) begin
                                 status_in_rx_rdy_nxt <= 1;
                                 state_status_nxt     <= STATE_STATUS_ACK; 
                                 load_status_input    <= 1;
                               end
                             end

        STATE_STATUS_ACK:    begin
                               status_out_tx_rdy_nxt <= 1; 
                               if (status_out_rx_rdy) begin 
                                 state_status_nxt     <= STATE_STATUS_IDLE;
                               end
                             end

        default:             begin
                               state_status_nxt       <= STATE_STATUS_IDLE;
                             end
    endcase

  end // always

  (* keep = "true" *) reg [31:0] status_in_message_r; // prevent optimizing away of port
  always @(posedge in_pclk_free) 
    status_in_message_r <= status_in_message;

  always @(posedge in_pclk_free) begin 

    if (reset_sync) begin
      state_status            <= STATE_STATUS_IDLE;        
      status_in_rx_rdy        <= 0; 
      status_out_tx_rdy       <= 0; 
      ts_g_en_r               <= 0; 
      pclk_ready_in_r         <= 0; 
      g_edge_count_out        <= 0; 
      edges_remaining         <= 0; 
    end
    else begin
      state_status            <= state_status_nxt;

      status_in_rx_rdy        <= status_in_rx_rdy_nxt;
      status_out_tx_rdy       <= status_out_tx_rdy_nxt;

      ts_g_en_r               <= ts_g_en;
      pclk_ready_in_r         <= pclk_ready_in;

      if (load_status_input) begin
          g_edge_count_out    <=  pclk_count ? g_pclk_count : 
                                 (tic_count  ? g_tic_count  : g_edge_count[g_edge_count_idx]); 

          edges_remaining     <=  event_pclk_req_r ? g_count_stop - g_pclk_count :
                                 (event_tic_req_r  ? g_count_stop - g_tic_count  :
                                 (event_edge_req_r ? g_count_stop - edge_count   : 0 ));
      end
    end

  end 

endmodule
