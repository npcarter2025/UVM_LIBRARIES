//------------------------------------------------------------------------------
// SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
// Synopsys, Inc., and is fully protected under copyright and trade secret
// laws. You may not view, use, disclose, copy, or distribute this file or
// any information contained herein except pursuant to a valid written
// license from Synopsys.
//------------------------------------------------------------------------------
//
// File          : prd_box.v
// Description   : Top of prd_box.
//
//------------------------------------------------------------------------------

// Module
(* zebu_zcei_xtor *)
module prd_box #(

  parameter        PORT_NUMBER = 32

) (

  //----------------------------------------------------------------------------------------------------------------//
  // TS Clockgen Interface                                                                                          //
  //----------------------------------------------------------------------------------------------------------------//

  input                      zpl_in_pclk,                  // Driver Clock
  input                      zpl_in_pclk_free,             // Driver Clock Free Running
  output                     zplts_out_pclk_ready_out,     // Input of a wand tree (Driver Clock Domain)
  output                     zpl_out_pclk_mix_freemode,    // To switch between Standard/Free Mode
  input  [63:0]              zpl_in_pclk_counter,          // Driver Clock Counter

  //----------------------------------------------------------------------------------------------------------------//
  // Xtor Interface                                                                                                 //
  //----------------------------------------------------------------------------------------------------------------//

  input  [PORT_NUMBER-1:0]   zpl1ton_prd_in0_capture_rdyfromport,  // Capture Interface

  output [PORT_NUMBER-1:0]   zpl1ton_prd_replay_rdytoxtor,         // Replay Interface
  output                     zpl_out_prd_replay_pclk_ready,        //
  output                     zpl_out_prd_replay_en,                //
  output                     zpl_out_prd_pclk_edge_detected        //

);

  //----------------------------------------------------------------------------------------------------------------//
  // Zplug renaming                                                                                                 //
  //----------------------------------------------------------------------------------------------------------------//

  wire                   pclk;                    assign pclk = zpl_in_pclk;
  wire                   pclk_free;               assign pclk_free = zpl_in_pclk_free;
  wand                   pclk_ready_out;          assign zplts_out_pclk_ready_out = pclk_ready_out;
  wire                   pclk_mix_freemode;       assign zpl_out_pclk_mix_freemode = pclk_mix_freemode;
  wire [63:0]            pclk_counter;            assign pclk_counter = zpl_in_pclk_counter;
  wire [PORT_NUMBER-1:0] capture_rdyfromport;     assign capture_rdyfromport = zpl1ton_prd_in0_capture_rdyfromport;

  wire [PORT_NUMBER-1:0] replay_rdytoxtor;        assign zpl1ton_prd_replay_rdytoxtor = replay_rdytoxtor;

  wire                   replay_pclk_ready;       assign zpl_out_prd_replay_pclk_ready = replay_pclk_ready;
  wire                   reg_replay_en;           assign zpl_out_prd_replay_en = reg_replay_en;

  wire                   pclk_edge_detected;      assign zpl_out_prd_pclk_edge_detected = pclk_edge_detected;

  //----------------------------------------------------------------------------------------------------------------//
  // INTERNAL WIRES/REGISTERS/PARAMETERS DECLARATION                                                                //
  //----------------------------------------------------------------------------------------------------------------//

  localparam CONTROL_MESS_IN_WIDTH  =  128;
  localparam CONTROL_MESS_OUT_WIDTH =  96;

  localparam CAPTURE_MESS_OUT_WIDTH =  64+PORT_NUMBER;

  localparam REPLAY_MESS_IN_WIDTH   =  64+PORT_NUMBER;

  // Wire & Register definition
  //------------------------------

  wire                               reg_capture_en;
  wire                               reg_capture_flush;

  wire                               control_mess_in_tx_rdy;
  wire                               control_mess_in_rx_rdy;
  wire  [CONTROL_MESS_IN_WIDTH-1:0]  control_mess_in;
  wire                               control_mess_out_tx_rdy;
  wire                               control_mess_out_rx_rdy;
  wire  [CONTROL_MESS_OUT_WIDTH-1:0] control_mess_out;

  wire                               capture_mess_out_tx_rdy;
  wire                               capture_mess_out_rx_rdy;
  wire  [CAPTURE_MESS_OUT_WIDTH-1:0] capture_mess_out;

  wire                               replay_mess_in_tx_rdy;
  wire                               replay_mess_in_rx_rdy;
  wire  [REPLAY_MESS_IN_WIDTH-1:0]   replay_mess_in;


  //----------------------------------------------------------------------------------------------------------------//
  // CONTROL                                                                                                        //
  //----------------------------------------------------------------------------------------------------------------//

 // (* ZPL_RENAME_zpl_pclk = "pclk_free" *)
  zceiMessageInPort #(

    .Pwidth        ( CONTROL_MESS_IN_WIDTH )

  ) control_mess_in_port (

    .transmitReady ( control_mess_in_tx_rdy ),
    .receiveReady  ( control_mess_in_rx_rdy ),
    .message       ( control_mess_in )

  );

  //(* ZPL_RENAME_zpl_pclk = "pclk_free" *)
  zceiMessageOutPort #(

    .Pwidth        ( CONTROL_MESS_OUT_WIDTH )

  ) control_mess_out_port (

    .transmitReady ( control_mess_out_tx_rdy ),
    .receiveReady  ( control_mess_out_rx_rdy ),
    .message       ( control_mess_out )

  );

  prd_box_control #(

    .CONTROL_MESS_IN_WIDTH  ( CONTROL_MESS_IN_WIDTH ),
    .CONTROL_MESS_OUT_WIDTH ( CONTROL_MESS_OUT_WIDTH )

  ) prd_box_control (

    .pclk                     ( pclk ),
    .pclk_free                ( pclk_free ),
    .reg_capture_en           ( reg_capture_en ),
    .reg_capture_flush        ( reg_capture_flush ),
    .reg_replay_en            ( reg_replay_en ),
    .pclk_edge_detected       ( pclk_edge_detected ),
    .control_mess_in_tx_rdy   ( control_mess_in_tx_rdy ),
    .control_mess_in_rx_rdy   ( control_mess_in_rx_rdy ),
    .control_mess_in          ( control_mess_in ),
    .control_mess_out_tx_rdy  ( control_mess_out_tx_rdy ),
    .control_mess_out_rx_rdy  ( control_mess_out_rx_rdy ),
    .control_mess_out         ( control_mess_out )

  );

  //----------------------------------------------------------------------------------------------------------------//
  // CAPTURE                                                                                                        //
  //----------------------------------------------------------------------------------------------------------------//

  //(* ZPL_RENAME_zpl_pclk = "pclk_free" *)
  zceiMessageOutPort #(

    .Pwidth        ( CAPTURE_MESS_OUT_WIDTH )

  ) capture_mess_out_port (
    .transmitReady ( capture_mess_out_tx_rdy ),
    .receiveReady  ( capture_mess_out_rx_rdy ),
    .message       ( capture_mess_out )

  );

  prd_box_capture #(

    .PORT_NUMBER              ( PORT_NUMBER ),
    .CAPTURE_MESS_OUT_WIDTH   ( CAPTURE_MESS_OUT_WIDTH )

  ) prd_box_capture (

    .pclk_free                ( pclk_free ),
    .pclk_edge_detected       ( pclk_edge_detected ),
    .pclk_ready_out           ( pclk_ready_out ),
    .pclk_counter             ( pclk_counter ),

    .capture_rdyfromport      ( capture_rdyfromport ),

    .reg_capture_en           ( reg_capture_en ),
    .reg_capture_flush        ( reg_capture_flush ),

    .capture_mess_out_tx_rdy  ( capture_mess_out_tx_rdy ),
    .capture_mess_out_rx_rdy  ( capture_mess_out_rx_rdy ),
    .capture_mess_out         ( capture_mess_out )

  );

  //----------------------------------------------------------------------------------------------------------------//
  // REPLAY                                                                                                         //
  //----------------------------------------------------------------------------------------------------------------//

  //(* ZPL_RENAME_zpl_pclk = "pclk_free" *)
  zceiMessageInPort #(

    .Pwidth        ( REPLAY_MESS_IN_WIDTH )

  ) replay_mess_in_port (
    .transmitReady ( replay_mess_in_tx_rdy ),
    .receiveReady  ( replay_mess_in_rx_rdy ),
    .message       ( replay_mess_in )

  );

  prd_box_replay #(

    .PORT_NUMBER            ( PORT_NUMBER ),
    .REPLAY_MESS_IN_WIDTH   ( REPLAY_MESS_IN_WIDTH )

  ) prd_box_replay (

    .pclk_free              ( pclk_free ),
    .pclk_ready_out         ( pclk_ready_out ),
    .pclk_counter           ( pclk_counter ),
    .pclk_mix_freemode      ( pclk_mix_freemode ),

    .capture_rdyfromport    ( capture_rdyfromport ),
    .replay_rdytoxtor       ( replay_rdytoxtor ),
    .replay_pclk_ready      ( replay_pclk_ready ),

    .reg_replay_en          ( reg_replay_en ),

    .replay_mess_in_tx_rdy  ( replay_mess_in_tx_rdy ),
    .replay_mess_in_rx_rdy  ( replay_mess_in_rx_rdy ),
    .replay_mess_in         ( replay_mess_in )

  );

endmodule


//============================================================================================================================
// Temporal place, will moved to separate files after BOM files will be updated
//============================================================================================================================
//------------------------------------------------------------------------------
//
// File          : prd_msg_ctrl_in.v
// Description   : Top of prd_msg_ctrl_in.
//
//------------------------------------------------------------------------------

// Module
module prd_msg_ctrl_in #(

  parameter PWIDTH = 32

) (
  
  input                zpl_in_pclk,
  input                zpl_in_pclk_mix,

  // msg port interface
  input                transmitReady_in,
  output               receiveReady_out,
  input   [PWIDTH-1:0] message_in,

  // user logic interface
  output               transmitReady_out,
  input                receiveReady_in,
  output  [PWIDTH-1:0] message_out,

  // prd_box interface
  output               zpl1ton_prd_capture_rdyfromport,  // Capture Interface

  input                zpl1ton_prd_replay_rdytoxtor,     // Replay Interface
  input                zpl_in_prd_replay_en,             //
  input                zpl_in_prd_pclk_edge_detected     //

);

  //----------------------------------------------------------------------------------------------------------------//
  // Zplug renaming                                                                                                 //
  //----------------------------------------------------------------------------------------------------------------//

  wire capture_rdyfromport; assign  zpl1ton_prd_capture_rdyfromport = capture_rdyfromport;

  wire replay_rdytoxtor;    assign  replay_rdytoxtor   = zpl1ton_prd_replay_rdytoxtor;
  wire replay_en;           assign  replay_en          = zpl_in_prd_replay_en;
  wire pclk_edge_detected;  assign  pclk_edge_detected = zpl_in_prd_pclk_edge_detected;
  wire pclk_mix;            assign  pclk_mix           = zpl_in_pclk_mix;
  wire pclk;                assign  pclk               = zpl_in_pclk;

  //----------------------------------------------------------------------------------------------------------------//
  // INTERNAL WIRES/REGISTERS/PARAMETERS DECLARATION                                                                //
  //----------------------------------------------------------------------------------------------------------------//
 
  reg [2:0]        state, state_nxt;

  reg [PWIDTH-1:0] prd_message_nxt, prd_message;
  reg [PWIDTH-1:0] prd_message_pipe_nxt, prd_message_pipe;

  wire [PWIDTH-1:0] snd_message;

  reg prd_rx_rdy;
  reg prd_tx_rdy;

  wire message2push;
  wire messageaccepted;

  wire snd_tx_rdy;
  wire rcv_rx_rdy;
  
  //
  // Parameter definition
  //------------------------------
  localparam S_BUFX_OUTX                   = 3'h0,
             S_BUFA_OUTA_IF_EDGE_ELSE_OUTX = 3'h1,
             S_BUFX_OUTX_IF_EDGE_ELSE_OUTA = 3'h2,
             S_BUFB_OUTA_IF_EDGE_ELSE_OUTA = 3'h3,
             S_BUFA_OUTX_IF_EDGE_ELSE_OUTX = 3'h4,
             S_BUFX_OUTA_IF_EDGE_ELSE_OUTA = 3'h5,
             S_BUFB_OUTB_IF_EDGE_ELSE_OUTA = 3'h6;

  //----------------------------------------------------------------------------------------------------------------//
  // INITIAL                                                                                                        //
  //----------------------------------------------------------------------------------------------------------------//

  initial begin
    state            = S_BUFX_OUTX;
    prd_message      = 0;
    prd_message_pipe = 0;
    prd_tx_rdy       = 0;
  end

  //----------------------------------------------------------------------------------------------------------------//
  // CONNEXION LOGIC                                                                                                //
  //----------------------------------------------------------------------------------------------------------------//
 
  assign message_out         = replay_en ? prd_message : message_in;
  assign transmitReady_out   = replay_en ? prd_tx_rdy  : transmitReady_in;
  assign receiveReady_out    = replay_en ? prd_rx_rdy  : receiveReady_in;

  assign capture_rdyfromport = transmitReady_in;

  assign snd_message = message_in;
  assign snd_tx_rdy  = transmitReady_in;
  assign rcv_rx_rdy  = receiveReady_in;

  //----------------------------------------------------------------------------------------------------------------//
  // INTERMEDIATE SIGNALS                                                                                           //
  //----------------------------------------------------------------------------------------------------------------//
  assign message2push    = replay_rdytoxtor & snd_tx_rdy;
  assign messageaccepted = rcv_rx_rdy & prd_tx_rdy;

  //----------------------------------------------------------------------------------------------------------------//
  // FSM                                                                                                            //
  //----------------------------------------------------------------------------------------------------------------//
  //                                         
  //                                          +-----+     |\
  //                                    ------|     |---->| \
  //                                    |     | BUF |     |  |
  //                                    |     |     |     |  |    +-----+
  //                                    |     +-----+     |  |--->|     |--->
  //                                ----+                 |  |    | OUT |
  //                                    |                 |  |    |     |
  //                                    +---------------->| /     +-----+
  //                                                      |/

  //
  // FSM Sequential
  //------------------------------
  always @(posedge pclk_mix) begin
    if ( !replay_en ) begin
      state            <= S_BUFX_OUTX;
      prd_message_pipe <= 0;
    end
    else begin
      state            <= state_nxt;
      prd_message_pipe <= prd_message_pipe_nxt;
    end
  end

  always @(posedge pclk) begin
    prd_message <= prd_message_nxt;
    prd_tx_rdy  <= replay_rdytoxtor & replay_en;
  end


  //
  // FSM Combinational
  //------------------------------
  always @(*) begin

    prd_rx_rdy  <= 1'b0;

    prd_message_nxt      <= snd_message;
    prd_message_pipe_nxt <= prd_message_pipe;

    state_nxt            <= state;

    case ( state )

      //------------------------------------------------
      // 00000000000000000000000000000000000000000000000
      //------------------------------------------------
      S_BUFX_OUTX : begin
        // NoData in BUF, NoData in OUT, NoData in OUT if edge

        // it is possible to accept a new message
        prd_rx_rdy <= replay_rdytoxtor;

        prd_message_pipe_nxt <= snd_message;
        prd_message_nxt      <= prd_message;

        if ( message2push ) begin
          prd_message_pipe_nxt <= snd_message;
          prd_message_nxt      <= snd_message;
          state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
        end

      end // S_BUFX_OUTX

      //------------------------------------------------
      // 11111111111111111111111111111111111111111111111
      //------------------------------------------------
      S_BUFA_OUTA_IF_EDGE_ELSE_OUTX : begin
        // Data in BUF, NoData in OUT, Data in OUT if edge

        // it is possible to accept a new message only if pclk moved
        prd_rx_rdy  <= replay_rdytoxtor & pclk_edge_detected;

        if ( pclk_edge_detected ) begin
          // Pclk has moved data is now on output
          if      ( !message2push && !messageaccepted ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTA_IF_EDGE_ELSE_OUTA;
          end
          else if ( !message2push &&  messageaccepted ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTX_IF_EDGE_ELSE_OUTA;
          end
          else if (  message2push && !messageaccepted ) begin
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFB_OUTA_IF_EDGE_ELSE_OUTA;
          end
          else if (  message2push && messageaccepted ) begin
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= snd_message;
            state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
          end
        end
        else begin
          prd_message_pipe_nxt <= prd_message_pipe;
          prd_message_nxt      <= prd_message_pipe;
          state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
        end
      end // S_BUFA_OUTA_IF_EDGE_ELSE_OUTX

      //------------------------------------------------
      // 22222222222222222222222222222222222222222222222
      //------------------------------------------------
      S_BUFX_OUTX_IF_EDGE_ELSE_OUTA : begin 
        // NoData in BUF, Data in OUT, NoData in OUT if edge

        // it is possible to accept a new message in BUF 
        prd_rx_rdy  <= replay_rdytoxtor;

        if ( pclk_edge_detected ) begin
          if ( !message2push ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTX;
          end
          else begin
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= snd_message;
            state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
          end
        end
        else begin
          if ( !message2push ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTX_IF_EDGE_ELSE_OUTA;
          end
          else begin
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= snd_message;
            state_nxt            <= S_BUFB_OUTB_IF_EDGE_ELSE_OUTA;
          end
        end

      end // S_BUFX_OUTX_IF_EDGE_ELSE_OUTA

      //-----------------------------------------------
      // 3333333333333333333333333333333333333333333333
      //-----------------------------------------------
      S_BUFB_OUTA_IF_EDGE_ELSE_OUTA : begin 
        // NxtData in BUF, CurrentData in OUT, CurrentData in OUT if edge
        // We are waiting for messageaccepted
        // else      -> same

        // It is not possible to accept a data
        prd_rx_rdy  <= 1'b0;

        if ( pclk_edge_detected ) begin
          if ( !messageaccepted ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFB_OUTA_IF_EDGE_ELSE_OUTA;
          end
          else begin
            if ( replay_rdytoxtor ) begin
              prd_message_pipe_nxt <= prd_message_pipe;
              prd_message_nxt      <= prd_message_pipe;
              state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
            end
            else begin
              prd_message_pipe_nxt <= prd_message_pipe;
              prd_message_nxt      <= prd_message;
              state_nxt            <= S_BUFA_OUTX_IF_EDGE_ELSE_OUTX;
            end
          end
        end
        else begin
          prd_message_pipe_nxt <= prd_message_pipe;
          prd_message_nxt      <= prd_message;
          state_nxt            <= S_BUFB_OUTA_IF_EDGE_ELSE_OUTA;
        end

      end // S_BUFB_OUTA_IF_EDGE_ELSE_OUTA

      //-----------------------------------------------
      // 4444444444444444444444444444444444444444444444
      //-----------------------------------------------
      S_BUFA_OUTX_IF_EDGE_ELSE_OUTX : begin 
        // NxtData in BUF, NoData in OUT, NoData in OUT if edge
        // if replay_rdytoxtor, present NxtData to OUT

        // It is not possible to accept a data
        prd_rx_rdy  <= 1'b0;

        if ( pclk_edge_detected ) begin
          if ( replay_rdytoxtor ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message_pipe;
            state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
          end
          else begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFA_OUTX_IF_EDGE_ELSE_OUTX;
          end
        end
        else begin
          if ( replay_rdytoxtor ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message_pipe;
            state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
          end
          else begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFA_OUTX_IF_EDGE_ELSE_OUTX;
          end
        end

      end // S_BUFA_OUTX_IF_EDGE_ELSE_OUTX

      //-----------------------------------------------
      // 5555555555555555555555555555555555555555555555
      //-----------------------------------------------
      S_BUFX_OUTA_IF_EDGE_ELSE_OUTA : begin
        // NoData in BUF, Data in OUT, Data in OUT if edge

        // BUF free to accept NxtData
        prd_rx_rdy  <= replay_rdytoxtor;

        if ( pclk_edge_detected ) begin
          if      ( !message2push && !messageaccepted ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTA_IF_EDGE_ELSE_OUTA; // stay here
          end
          else if ( !message2push &&  messageaccepted ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTX_IF_EDGE_ELSE_OUTA; // sera empty si edge
          end
          else if (  message2push && !messageaccepted ) begin
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFB_OUTA_IF_EDGE_ELSE_OUTA; // buf et out auront une data quelquesoit edge
          end
          else if (  message2push && messageaccepted ) begin // il faut encore laisser la data sur OUT
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= snd_message;
            state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
          end
        end
        else begin
          if      ( message2push ) begin
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFB_OUTA_IF_EDGE_ELSE_OUTA;
          end
          else begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTA_IF_EDGE_ELSE_OUTA; // stay here
          end
        end

      end // S_BUFX_OUTA_IF_EDGE_ELSE_OUTA

      //-----------------------------------------------
      // 6666666666666666666666666666666666666666666666
      //-----------------------------------------------
      S_BUFB_OUTB_IF_EDGE_ELSE_OUTA : begin
        // NxtData in BUF, Data in OUT, Nxt Data in OUT if edge

        // it is  possible to accept only if edge
        prd_rx_rdy  <= replay_rdytoxtor & pclk_edge_detected;

        if ( pclk_edge_detected ) begin
          if      ( !message2push && !messageaccepted ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTA_IF_EDGE_ELSE_OUTA;
          end
          else if ( !message2push &&  messageaccepted ) begin
            prd_message_pipe_nxt <= prd_message_pipe;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFX_OUTX_IF_EDGE_ELSE_OUTA;
          end
          else if (  message2push && !messageaccepted ) begin
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= prd_message;
            state_nxt            <= S_BUFB_OUTA_IF_EDGE_ELSE_OUTA;
          end
          else if (  message2push && messageaccepted ) begin
            prd_message_pipe_nxt <= snd_message;
            prd_message_nxt      <= snd_message;
            state_nxt            <= S_BUFA_OUTA_IF_EDGE_ELSE_OUTX;
          end
        end
        else begin
          prd_message_pipe_nxt <= prd_message_pipe;
          prd_message_nxt      <= prd_message_pipe;
          state_nxt            <= S_BUFB_OUTB_IF_EDGE_ELSE_OUTA;
        end

      end // S_BUFB_OUTB_IF_EDGE_ELSE_OUTA
      //-----------------------------------------------

      default : begin
        state_nxt  <= S_BUFX_OUTX;
      end // default

    endcase

  end   

endmodule

//------------------------------------------------------------------------------
//
// File          : prd_msg_ctrl_out.v
// Description   : Top of prd_msg_ctrl_out.
//
//------------------------------------------------------------------------------

// Module
module prd_msg_ctrl_out (
  // msg port interface
  output    transmitReady_out,
  input     receiveReady_in,

  // user logic interface
  input     transmitReady_in,
  output    receiveReady_out,



  // prd_box interface
  output    zpl1ton_prd_capture_rdyfromport,  // Capture Interface
 // output    zpl1ton_prd_capture_rdytoport,    //

  //input     zpl1ton_prd_replay_rdyfromport,  // Replay Interface
  input     zpl_in_prd_replay_pclk_ready     //


 
);

   
  //----------------------------------------------------------------------------------------------------------------//
  // Zplug renaming                                                                                                 //
  //----------------------------------------------------------------------------------------------------------------//

  wire prd_capture_rdyfromport; assign  zpl1ton_prd_capture_rdyfromport = prd_capture_rdyfromport;
 // wire prd_capture_rdytoport;   assign  zpl1ton_prd_capture_rdytoport = prd_capture_rdytoport;

 // wire prd_replay_rdyfromport;  assign  prd_replay_rdyfromport = zpl1ton_prd_replay_rdyfromport;
  wire prd_replay_pclk_ready;   assign  prd_replay_pclk_ready = zpl_in_prd_replay_pclk_ready;

  //----------------------------------------------------------------------------------------------------------------//
  // LOGIC                                                                                                          //
  //----------------------------------------------------------------------------------------------------------------//
 
  //assign transmitReady_out = transmitReady_in & prd_replay_rdyfromport & prd_replay_pclk_ready;
assign transmitReady_out = transmitReady_in & prd_replay_pclk_ready;
   assign receiveReady_out  = receiveReady_in;
   
  
//  assign receiveReady_out  = receiveReady_in & prd_replay_rdyfromport;

  assign prd_capture_rdyfromport = receiveReady_in;

 // assign prd_capture_rdytoport = transmitReady_out;

  // DISABLE NOT YET IMPLEMENTED


endmodule

