//------------------------------------------------------------------------------
// SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
// Synopsys, Inc., and is fully protected under copyright and trade secret
// laws. You may not view, use, disclose, copy, or distribute this file or
// any information contained herein except pursuant to a valid written
// license from Synopsys.
//------------------------------------------------------------------------------
//
// File          : prd_box_replay.v
// Description   : Applying values
//
//------------------------------------------------------------------------------

// Module
module prd_box_replay #(

  parameter PORT_NUMBER = 32,
  parameter REPLAY_MESS_IN_WIDTH = 32

) (

  input                                   pclk_free,
  output reg                              pclk_ready_out,
  input      [63:0]                       pclk_counter,
  output reg                              pclk_mix_freemode,

  input      [PORT_NUMBER-1:0]            capture_rdyfromport, // indicate that a message is present
  output reg [PORT_NUMBER-1:0]            replay_rdytoxtor,
  output                                  replay_pclk_ready,

  input                                   reg_replay_en,

  input                                   replay_mess_in_tx_rdy,
  output reg                              replay_mess_in_rx_rdy,
  input      [REPLAY_MESS_IN_WIDTH-1:0]   replay_mess_in

);

  //----------------------------------------------------------------------------------------------------------------//
  // INTERNAL WIRES/REGISTERS/PARAMETERS DECLARATION                                                                //
  //----------------------------------------------------------------------------------------------------------------//

  //
  // Parameter definition
  //------------------------------

  localparam S_IDLE             = 2'h0, // Idle state
             S_REPLAY_PREFETCH  = 2'h1, // wait for first message
             S_REPLAY           = 2'h2, // wait for nxt message / replay
             S_REPLAY_PIPE_FULL = 2'h3; // wait for xtors with nxt replay command in the pocket

  // Wire & Register definition
  //------------------------------

  reg  [1:0]                      state, state_nxt;

  reg                             pclk_mix_freemode_nxt;

  wire [63:0]                     replay_mess_in_pclk_counter;
  wire [PORT_NUMBER-1:0]          replay_mess_in_rdytoxtor;

  reg  [63:0]                     targeted_pclk_counter, targeted_pclk_counter_nxt;
  reg  [PORT_NUMBER-1:0]          targeted_replay_rdytoxtor, targeted_replay_rdytoxtor_nxt;
  reg  [PORT_NUMBER-1:0]          replay_rdytoxtor_last, replay_rdytoxtor_last_nxt;

  reg  [63:0]                     saved_pclk_counter, saved_pclk_counter_nxt;
  reg  [PORT_NUMBER-1:0]          saved_replay_rdytoxtor, saved_replay_rdytoxtor_nxt;

  wire                            pclk_counter_ok;
  wire                            all_messages_present;
  wire                            tetris_line_ok;
  wire                            intermediate_messages_present;

  //----------------------------------------------------------------------------------------------------------------//
  // INITIAL                                                                                                        //
  //----------------------------------------------------------------------------------------------------------------//

  initial begin
    state                        = S_IDLE;
    targeted_pclk_counter        = { 64 { 1'b1 } };

    targeted_replay_rdytoxtor    = { PORT_NUMBER { 1'b1 }};
    saved_pclk_counter           = { 64 { 1'b1 } };
    saved_replay_rdytoxtor       = { PORT_NUMBER { 1'b1 }};
    pclk_mix_freemode            = 1'b0;

    replay_rdytoxtor_last        = { PORT_NUMBER { 1'b1 }};
  end

  //----------------------------------------------------------------------------------------------------------------//
  // pclk_ready reassignment                                                                                        //
  //----------------------------------------------------------------------------------------------------------------//
  assign replay_pclk_ready = pclk_ready_out;

  // Message Input Decoding ---------------------------------------------------------------------------------------//
  // Type - Address - Data Decoding
  assign replay_mess_in_pclk_counter = replay_mess_in[PORT_NUMBER+:64];
  assign replay_mess_in_rdytoxtor    = replay_mess_in[0+:PORT_NUMBER];

  // tetris_line_ok
  assign pclk_counter_ok      = targeted_pclk_counter==pclk_counter;
  assign all_messages_present = (targeted_replay_rdytoxtor & capture_rdyfromport) == targeted_replay_rdytoxtor;

  assign intermediate_messages_present = (replay_rdytoxtor&capture_rdyfromport)==replay_rdytoxtor;

  assign tetris_line_ok       = pclk_counter_ok & all_messages_present;

  //----------------------------------------------------------------------------------------------------------------//
  // FSM                                                                                                            //
  //----------------------------------------------------------------------------------------------------------------//

  //
  // FSM Sequential
  //------------------------------

  always @(posedge pclk_free) begin
    state                     <= state_nxt;
    targeted_pclk_counter     <= targeted_pclk_counter_nxt;
    targeted_replay_rdytoxtor <= targeted_replay_rdytoxtor_nxt;
    saved_pclk_counter        <= saved_pclk_counter_nxt;
    saved_replay_rdytoxtor    <= saved_replay_rdytoxtor_nxt;
    pclk_mix_freemode         <= pclk_mix_freemode_nxt;

    replay_rdytoxtor_last     <= replay_rdytoxtor_last_nxt;
  end

  //
  // FSM Combinational
  //------------------------------

  always @(*) begin
    //+++++++++++++++++++++
    // Default assignments
    //+++++++++++++++++++++

    state_nxt <= state;

    targeted_pclk_counter_nxt        <= targeted_pclk_counter;
    targeted_replay_rdytoxtor_nxt    <= targeted_replay_rdytoxtor;

    saved_pclk_counter_nxt           <= saved_pclk_counter;
    saved_replay_rdytoxtor_nxt       <= saved_replay_rdytoxtor;

    pclk_mix_freemode_nxt            <= pclk_mix_freemode;

    pclk_ready_out                    <= 1'b1;

    replay_rdytoxtor                 <= pclk_counter_ok ? targeted_replay_rdytoxtor : replay_rdytoxtor_last;
    replay_rdytoxtor_last_nxt        <= replay_rdytoxtor;

    replay_mess_in_rx_rdy            <= 1'b0;

    case ( state )

      //------------------------------------------------
      S_IDLE : begin
        // pclk free to advance / mess_rdy from mess_port
        pclk_ready_out                   <= 1'b1;

        // rdytoxtor
        replay_rdytoxtor                 <= { PORT_NUMBER { 1'b1 }};

        if ( reg_replay_en ) begin
          // switch to replay mode
          pclk_ready_out                   <= 1'b0;
          pclk_mix_freemode_nxt            <= 1'b1;

          // rdytoxtor
          replay_rdytoxtor                 <= { PORT_NUMBER { 1'b0 }};
          targeted_replay_rdytoxtor_nxt    <= { PORT_NUMBER { 1'b0 }};

          // -- init a impossible pclk_value
          targeted_pclk_counter_nxt        <= { 64 { 1'b1 } };

          // ---
          state_nxt                        <= S_REPLAY_PREFETCH;
        end
      end // S_IDLE

      //------------------------------------------------
      S_REPLAY_PREFETCH : begin
        // pclk_ready_out
        pclk_ready_out   <= 1'b0;

        replay_rdytoxtor_last_nxt <= replay_rdytoxtor_last;
        replay_rdytoxtor          <= { PORT_NUMBER { 1'b0 }};

        // Receive message
        replay_mess_in_rx_rdy <= 1'b1;
        if ( replay_mess_in_tx_rdy ) begin
          targeted_pclk_counter_nxt        <= replay_mess_in_pclk_counter;
          targeted_replay_rdytoxtor_nxt    <= replay_mess_in_rdytoxtor;
          state_nxt                        <= S_REPLAY;
        end

        // The only way to go to IDLE is here
        if ( !reg_replay_en ) begin
          pclk_ready_out                   <= 1'b1;
          targeted_replay_rdytoxtor_nxt    <= { PORT_NUMBER { 1'b1 }};
          replay_rdytoxtor                 <= { PORT_NUMBER { 1'b1 }};

          pclk_mix_freemode_nxt            <= 1'b0;
          state_nxt                        <= S_IDLE;
        end
      end // S_REPLAY_PREFETCH

      //------------------------------------------------
      S_REPLAY : begin
        // Advance pclk until good pclk_counter_value
        pclk_ready_out  <= (~pclk_counter_ok & intermediate_messages_present) | (pclk_counter_ok & all_messages_present);

        // replay_rdytoxtor 
        replay_rdytoxtor <= pclk_counter_ok ? targeted_replay_rdytoxtor : replay_rdytoxtor_last;

        // Ready to receive nxt message if possible
        replay_mess_in_rx_rdy <= 1'b1;
        // Nxt state decision
        if ( tetris_line_ok && replay_mess_in_tx_rdy ) begin
          // back 2 back case
          // current message is consumed
          // next one knocks at the door
          targeted_pclk_counter_nxt        <= replay_mess_in_pclk_counter;
          targeted_replay_rdytoxtor_nxt    <= replay_mess_in_rdytoxtor;
          state_nxt                        <= S_REPLAY;
        end
        else if ( !tetris_line_ok && replay_mess_in_tx_rdy ) begin
          // oups a new message is arriving but the current one is not consumed
          // puts the next message in the pocket ( see schematic above )
          // go to a wait state S_REPLAY_PIPE_FULL
          saved_pclk_counter_nxt          <= replay_mess_in_pclk_counter;
          saved_replay_rdytoxtor_nxt      <= replay_mess_in_rdytoxtor;
          state_nxt                       <= S_REPLAY_PIPE_FULL;
        end
        else if ( tetris_line_ok && !replay_mess_in_tx_rdy ) begin
          // current message is consumed
          // but no new message at the door
          // Let's wait for it in S_REPLAY_PREFETCH
          state_nxt                  <= S_REPLAY_PREFETCH;
        end
        else if ( !tetris_line_ok && ! replay_mess_in_tx_rdy ) begin
          // Nothing move, continue in this state
          state_nxt <= S_REPLAY;
        end

      end // S_REPLAY

      //------------------------------------------------
      S_REPLAY_PIPE_FULL : begin
        // Advance pclk until good pclk_counter_value
        pclk_ready_out  <= (~pclk_counter_ok & intermediate_messages_present) | (pclk_counter_ok & all_messages_present);

        // replay_rdytoxtor 
        replay_rdytoxtor <= pclk_counter_ok ? targeted_replay_rdytoxtor : replay_rdytoxtor_last;

        // Not Ready to receive any new message
        replay_mess_in_rx_rdy <= 1'b0;

        // Nxt state decision
        if ( tetris_line_ok ) begin
          targeted_pclk_counter_nxt        <= saved_pclk_counter;
          targeted_replay_rdytoxtor_nxt    <= saved_replay_rdytoxtor;
          state_nxt                        <= S_REPLAY;
        end

      end // S_REPLAY_PIPE_FULL

      //-----------------------------------------------
      default : begin
        pclk_ready_out                   <= 1'b1;
        targeted_replay_rdytoxtor_nxt    <= { PORT_NUMBER { 1'b1 }};
        replay_rdytoxtor                 <= { PORT_NUMBER { 1'b1 }};

        pclk_mix_freemode_nxt            <= 1'b0;
        state_nxt                        <= S_IDLE;
      end // default

    endcase
  end // always

endmodule
