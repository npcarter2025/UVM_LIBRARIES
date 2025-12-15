//------------------------------------------------------------------------------
// SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
// Synopsys, Inc., and is fully protected under copyright and trade secret
// laws. You may not view, use, disclose, copy, or distribute this file or
// any information contained herein except pursuant to a valid written
// license from Synopsys.
//------------------------------------------------------------------------------
//
// File          : prd_box_control.v
// Description   : Interface with the software
//                 pclk_edge detection
//
//------------------------------------------------------------------------------

// Module
module prd_box_control #(

  parameter CONTROL_MESS_IN_WIDTH = 128,
  parameter CONTROL_MESS_OUT_WIDTH = 96

) (

  input                                   pclk,
  input                                   pclk_free,

  output reg                              reg_capture_en,
  output reg                              reg_replay_en,
  output reg                              reg_capture_flush,

  output                                  pclk_edge_detected,

  input                                   control_mess_in_tx_rdy,
  output reg                              control_mess_in_rx_rdy,
  input      [CONTROL_MESS_IN_WIDTH-1:0]  control_mess_in,

  output reg                              control_mess_out_tx_rdy,
  input                                   control_mess_out_rx_rdy,
  output reg [CONTROL_MESS_OUT_WIDTH-1:0] control_mess_out

);

  //----------------------------------------------------------------------------------------------------------------//
  // INTERNAL WIRES/REGISTERS/PARAMETERS DECLARATION                                                                //
  //----------------------------------------------------------------------------------------------------------------//

  //
  // Parameter definition
  //------------------------------

  localparam S_IDLE       = 2'h0, // Idle state
             S_SEND_0     = 2'h1,
             S_SEND_1     = 2'h2;

  localparam MESS_DATA_WIDTH    =  64;

  localparam CONTROL_MESS_IN_TYPE_WIDTH =   2,
             CONTROL_MESS_IN_TAG_WIDTH  =   8,
             CONTROL_MESS_IN_ADDR_WIDTH =   4;

  localparam CONTROL_MESS_IN_TYPE_READ      = 2'h0,
             CONTROL_MESS_IN_TYPE_WRITE     = 2'h1,
             CONTROL_MESS_IN_TYPE_WRITEACK  = 2'h3;

  localparam REG_VERSION_ADDR       = 4'h0,
             REG_MODE_ADDR          = 4'h1,
             REG_CAPTURE_FLUSH_ADDR = 4'h2,
             REG_DBG_ADDR           = 4'hF;

  localparam CST_VERSION        = 64'h2,

             CST_DBG_INIT_VALUE = 64'hDEAD_BEEF_CAFE_F00D;

  // Wire & Register definition
  //------------------------------
  reg  [1:0]                            state, state_nxt;
  wire [CONTROL_MESS_IN_TYPE_WIDTH-1:0] control_mess_in_type;
  wire [CONTROL_MESS_IN_ADDR_WIDTH-1:0] control_mess_in_addr;
  wire [MESS_DATA_WIDTH-1:0]            control_mess_in_data;

  reg  [CONTROL_MESS_IN_TAG_WIDTH-1:0]  control_mess_out_tag, control_mess_out_tag_nxt;
  reg                                   control_mess_out_error, control_mess_out_error_nxt;
  reg  [MESS_DATA_WIDTH-1:0]            control_mess_out_data, control_mess_out_data_nxt;

  reg  [CONTROL_MESS_IN_ADDR_WIDTH-1:0] reg_addr, reg_addr_nxt;

  // local register for debug purpose
  reg  [MESS_DATA_WIDTH-1:0]     reg_dbg, reg_dbg_nxt;

  reg                            pclk_div_2;
  reg                            pclk_div_2_r;

  reg                            reg_capture_en_nxt;
  reg                            reg_capture_flush_nxt;
  reg                            reg_replay_en_nxt;

  //----------------------------------------------------------------------------------------------------------------//
  // INITIAL                                                                                                        //
  //----------------------------------------------------------------------------------------------------------------//

  initial begin
    state                  = S_IDLE;
    control_mess_out_tag   = 0;
    control_mess_out_error = 0;
    control_mess_out_data  = 0;
    reg_addr               = 0;
    reg_dbg                = CST_DBG_INIT_VALUE;
    reg_capture_flush      = 0;
    reg_capture_en         = 0;
    reg_replay_en          = 0;

    pclk_div_2             = 0;
    pclk_div_2_r           = 0;
  end

  // Message Input Decoding ---------------------------------------------------------------------------------------//
  // Type - Address - Data Decoding
  assign control_mess_in_type = control_mess_in[96+:CONTROL_MESS_IN_TYPE_WIDTH];
  assign control_mess_in_addr = control_mess_in[64+:CONTROL_MESS_IN_ADDR_WIDTH];
  assign control_mess_in_data = control_mess_in[0+:MESS_DATA_WIDTH];

  // Message Output Encoding ---------------------------------------------------------------------------------------//
  always @(*) begin
    control_mess_out                                <= 0;
    control_mess_out[72+:CONTROL_MESS_IN_TAG_WIDTH] <= control_mess_out_tag;
    control_mess_out[64]                            <= control_mess_out_error;
    control_mess_out[0+:MESS_DATA_WIDTH]            <= control_mess_out_data;
  end

  //----------------------------------------------------------------------------------------------------------------//
  // FSM                                                                                                            //
  //----------------------------------------------------------------------------------------------------------------//

  //
  // FSM Sequential
  //------------------------------

  always @(posedge pclk_free) begin
    state                  <= state_nxt;
    control_mess_out_tag   <= control_mess_out_tag_nxt;
    control_mess_out_error <= control_mess_out_error_nxt;
    control_mess_out_data  <= control_mess_out_data_nxt;
    reg_addr               <= reg_addr_nxt;

    reg_capture_en    <= reg_capture_en_nxt;
    reg_capture_flush <= reg_capture_flush_nxt;

    reg_replay_en     <= reg_replay_en_nxt;

    reg_dbg        <= reg_dbg_nxt;
  end

  //
  // FSM Combinational
  //------------------------------

  always @(*) begin

    // Default
    state_nxt    <= state;

    reg_addr_nxt <= reg_addr;

    control_mess_in_rx_rdy     <= 1'b0;

    control_mess_out_tx_rdy    <= 1'b0;
    control_mess_out_tag_nxt   <= control_mess_out_tag;
    control_mess_out_error_nxt <= 1'b0;
    control_mess_out_data_nxt  <= { MESS_DATA_WIDTH { 1'b0 } };

    reg_capture_en_nxt <= reg_capture_en;
    reg_capture_flush_nxt <= 1'b0;
    reg_replay_en_nxt  <= reg_replay_en;


    reg_dbg_nxt <= reg_dbg;

    case ( state )

      //------------------------------------------------
      S_IDLE : begin
        // Ready to receive a message
        control_mess_in_rx_rdy <= 1'b1;
        // Receive message
        if ( control_mess_in_tx_rdy ) begin
          // ADDR
          reg_addr_nxt <= control_mess_in_addr;

          // WRITE
          if ( control_mess_in_type[0] ) begin
            case ( control_mess_in_addr )
              REG_MODE_ADDR : begin
                reg_capture_en_nxt <= control_mess_in_data[0];
                reg_replay_en_nxt  <= control_mess_in_data[1];
              end
              REG_CAPTURE_FLUSH_ADDR : begin
                reg_capture_flush_nxt <= 1'b1;
              end
              REG_DBG_ADDR : begin
                reg_dbg_nxt <= control_mess_in_data;
              end
            endcase
          end

          // READ or ACK
          if ( control_mess_in_type[1] || ~control_mess_in_type[0] ) begin
            state_nxt <= S_SEND_0;
          end
        end
      end // S_IDLE

      //------------------------------------------------
      S_SEND_0 : begin
        control_mess_out_tag_nxt   <= control_mess_out_tag + 1;
        case ( reg_addr )
          REG_VERSION_ADDR : begin
            control_mess_out_error_nxt <= 1'b0;
            control_mess_out_data_nxt  <= CST_VERSION;
          end
          REG_MODE_ADDR : begin
            control_mess_out_error_nxt   <= 1'b0;
            control_mess_out_data_nxt[0] <= reg_capture_en;
            control_mess_out_data_nxt[1] <= reg_replay_en;
          end
          REG_CAPTURE_FLUSH_ADDR : begin
            control_mess_out_error_nxt   <= reg_capture_en ? 0 : 1;
          end
          REG_DBG_ADDR : begin
            control_mess_out_data_nxt    <= reg_dbg;
          end
          default : control_mess_out_data_nxt <= CST_VERSION;
        endcase
        state_nxt <= S_SEND_1;
      end // S_SEND_0

      //------------------------------------------------
      S_SEND_1 : begin
        // Ready to send a message
        control_mess_out_tx_rdy <= 1'b1;
        // Send message
        if ( control_mess_out_rx_rdy ) begin
          state_nxt <= S_IDLE;
        end
      end // S_SEND_1

      //-----------------------------------------------
      default : begin
        state_nxt <= S_IDLE;
      end

    endcase
  end // always

  //----------------------------------------------------------------------------------------------------------------//
  // PCLK EDGE DETECTION                                                                                            //
  //----------------------------------------------------------------------------------------------------------------//

  always @(posedge pclk) begin
    pclk_div_2 <= ~pclk_div_2;
  end

  always @(posedge pclk_free) begin
    pclk_div_2_r <= pclk_div_2;
  end

  assign pclk_edge_detected = pclk_div_2^pclk_div_2_r;

endmodule
