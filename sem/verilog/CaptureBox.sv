//------------------------------------------------------------------------------
// SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
// Synopsys, Inc., and is fully protected under copyright and trade secret
// laws. You may not view, use, disclose, copy, or distribute this file or
// any information contained herein except pursuant to a valid written
// license from Synopsys.
//------------------------------------------------------------------------------
//
// File          : prd_box_capture.v
// Description   : Capture RxTx rdy and send them to the soft
//
//------------------------------------------------------------------------------

// Module
module prd_box_capture #(

  parameter PORT_NUMBER = 64,
  parameter CAPTURE_MESS_OUT_WIDTH = 32

) (

  input                                   pclk_free,
  input                                   pclk_edge_detected,
  output reg                              pclk_ready_out,
  input      [63:0]                       pclk_counter,

  input      [PORT_NUMBER-1:0]            capture_rdyfromport,

  input                                   reg_capture_en,
  input                                   reg_capture_flush, 

  output reg                              capture_mess_out_tx_rdy,
  input                                   capture_mess_out_rx_rdy,
  output     [CAPTURE_MESS_OUT_WIDTH-1:0] capture_mess_out

);

  //----------------------------------------------------------------------------------------------------------------//
  // INTERNAL WIRES/REGISTERS/PARAMETERS DECLARATION                                                                //
  //----------------------------------------------------------------------------------------------------------------//

  //
  // Parameter definition
  //------------------------------

  localparam S_IDLE         = 2'h0,          // Idle state
             S_CAPTURE      = 2'h1,          // Capture
             S_CAPTURE_WAIT = 2'h2;          // Stop clk while port out is full

  // Wire & Register definition
  //------------------------------
  reg  [1:0]                state, state_nxt;
  reg  [PORT_NUMBER-1:0]    saved_capture_rdyfromport;

  wire                      capture_event_on_drivers;
  wire                      capture_event_on_readers;
  wire                      capture_event;
  reg                       capture_event_r;

  reg                       first_event, first_event_nxt;
  wire                      flush_event;

  reg  [63:0]               pclk_counter_r, pclk_counter_r_nxt;

  //----------------------------------------------------------------------------------------------------------------//
  // INITIAL                                                                                                        //
  //----------------------------------------------------------------------------------------------------------------//

  initial begin
    state                      = S_IDLE;
    saved_capture_rdyfromport = 0;
    first_event                = 0;
    capture_event_r            = 0;
    pclk_counter_r             = 0;
  end

  // Event Detection
  always @(posedge pclk_free) begin
    pclk_counter_r <= pclk_counter_r_nxt;
    if ( pclk_edge_detected ) begin
      saved_capture_rdyfromport <= capture_rdyfromport;
    end
  end
  // pclk moved and at least one transaction has been done in this cycle
  assign capture_mess_out   = { pclk_counter_r, capture_rdyfromport };

  assign capture_event_on_drivers = |(saved_capture_rdyfromport ^ capture_rdyfromport);

//   assign capture_event = pclk_edge_detected & (capture_event_on_drivers | capture_event_on_readers);
  assign capture_event = pclk_edge_detected & (capture_event_on_drivers);

  //----------------------------------------------------------------------------------------------------------------//
  // SAVE of the capture_event + gen flush_event                                                                                     //
  //----------------------------------------------------------------------------------------------------------------//
  always @(posedge pclk_free) begin
    if ( pclk_edge_detected ) begin
      capture_event_r <= capture_event;
    end
  end

  assign flush_event = (~capture_event_r & reg_capture_flush);

  //----------------------------------------------------------------------------------------------------------------//
  // FSM                                                                                                            //
  //----------------------------------------------------------------------------------------------------------------//

  //
  // FSM Sequential
  //------------------------------

  always @(posedge pclk_free) begin
    state       <= state_nxt;
    first_event <= first_event_nxt;
  end

  //
  // FSM Combinational
  //------------------------------

  always @(*) begin

    // Default
    state_nxt       <= state;
    pclk_ready_out  <= 1'b1;
    capture_mess_out_tx_rdy <= 1'b0;

    first_event_nxt <= first_event;

    pclk_counter_r_nxt <= pclk_counter_r;

    case ( state )

      //------------------------------------------------
      S_IDLE : begin
        pclk_ready_out <= 1'b1;

        pclk_counter_r_nxt <= pclk_counter;

        if ( reg_capture_en ) begin
          first_event_nxt <= 1'b0;
          state_nxt       <= S_CAPTURE;
        end

      end // S_IDLE

      //------------------------------------------------
      S_CAPTURE : begin
        capture_mess_out_tx_rdy <= capture_event | first_event | flush_event;
        pclk_ready_out  <= 1'b1;

        pclk_counter_r_nxt <= pclk_counter;

        if ( capture_event || first_event || flush_event ) begin
          first_event_nxt <= 1'b0;

          if ( !capture_mess_out_rx_rdy ) begin
            pclk_ready_out     <= 1'b0;
            pclk_counter_r_nxt <= pclk_counter_r;
            state_nxt          <= S_CAPTURE_WAIT;
          end
          
          if ( capture_mess_out_rx_rdy && (!reg_capture_en)) begin
            state_nxt      <= S_IDLE;
          end
        end

      end // S_CAPTURE

      //------------------------------------------------
      S_CAPTURE_WAIT : begin
        capture_mess_out_tx_rdy <= 1'b1;
        pclk_ready_out  <= 1'b0;

        if ( capture_mess_out_rx_rdy ) begin
          pclk_ready_out     <= 1'b1;
          pclk_counter_r_nxt <= pclk_counter;
          state_nxt          <= S_CAPTURE;
        end

        if ( capture_mess_out_rx_rdy && (!reg_capture_en)) begin
          state_nxt       <= S_IDLE;
         end
      end // S_CAPTURE_WAIT

      //-----------------------------------------------
      default : begin
        capture_mess_out_tx_rdy <= 1'b0;
        state_nxt               <= S_IDLE;
      end

    endcase
  end // always

endmodule
