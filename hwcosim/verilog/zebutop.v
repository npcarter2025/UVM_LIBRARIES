(* hwcosim_2proc_model=1 *)
module zebutop();

localparam SIZE = 16;

 wire   uclock;
 wire   ureset;
 wire   [SIZE - 1: 0] readyForCclock;
 wire   [SIZE - 1: 0] cclockEnabled;
 wire   [SIZE - 1: 0] readyForCclockNegEdge;
 wire   [SIZE - 1: 0] cclockNegEdgeEnabled;
 wire   [SIZE - 1: 0] cclock;
 wire   creset;
 wire   cresetn;
 wire   [SIZE - 1: 0] allReadyForCclock;
 wire   [SIZE - 1: 0] allReadyForCclockNegEdge;
 reg   [SIZE - 1 : 0] swReadyForCclock = 16'hffff;
 wire   [SIZE - 1: 0] allReadyForCclockEdges;
`ifdef SEM_SWT
 wire zxlsys_clock;
 wire zxlsys_reset;
 wire filter_clock;
 wire filter_reset;
 wire skew_clock;
 wire skew_reset;
 wire composite_clock;
 wire composite_reset;
`endif

zceiClockGen clockGenInst (
                        .cclock(cclock),
		    `ifdef SEM_SWT
                        .zxlsys_clock(zxlsys_clock),
                        .zxlsys_reset(zxlsys_reset),
                        .filter_clock(filter_clock),
                        .skew_clock(skew_clock),
                        .composite_clock(composite_clock),
		    `endif
                        .uclock(uclock),
                        .ureset(ureset),
                        .dut_dreset(creset),
                        .dut_dresetn(cresetn),
                        .clk_posedge_ready(allReadyForCclock),
                        .clk_negedge_ready(allReadyForCclockNegEdge),
                        .clk_posedge_en(cclockEnabled),
                        .clk_negedge_en(cclockNegEdgeEnabled)
                    );

  // connection of the posedge/negedge ready , enable , control clock and control reset

wire [31:0] SemLaTrigger;
wire [15:0] SemLaPosedgeReady;
wire [15:0] SemLaNegedgeReady;


triggerDriver triggerDriverInst (
                                        .trigger (SemLaTrigger),
                                        .posedgeReady(SemLaPosedgeReady),
                                        .negedgeReady(SemLaNegedgeReady),
                                        .uclock(uclock),
                                        .ureset(ureset)
                                        
                                );
                                
assign allReadyForCclock = readyForCclock & SemLaPosedgeReady & swReadyForCclock;
assign allReadyForCclockNegEdge = readyForCclockNegEdge & SemLaNegedgeReady & swReadyForCclock;

assign allReadyForCclockEdges = allReadyForCclock | allReadyForCclockNegEdge;

// dummy instance of RunManager  
ts_runman_wrapper dummyRMInst();

// dummy instance of prdBox
prdBox dummyPrdBox();
   
endmodule

//////////////////////////////////////////////////////////////////////////////////////////
// The code below is temporal.
// The code will be removed once BOM files will be updated. (STAR 9001194420 )
//////////////////////////////////////////////////////////////////////////////////////////

(* zebu_zcei_xtor, hwcosim_2proc_model=1 *)
module prdBox(pclk_free,
              pclk,
              pclk_rdy,
              stimIn,
              stimOut,
              injectionMode);

  parameter CS = 32;
  parameter DS = 32;
  parameter SS = DS + 64;

  input            pclk_free;
  input            pclk;
  output           pclk_rdy;
  output [DS-1:0]  stimOut;
  input  [DS-1:0]  stimIn;
  output           injectionMode;

  bit [SS-1:0]     stimuliBus;
  bit [CS-1:0]     controlBus;
  bit              stimuliTxRdy;
  bit              stimuliRxRdy;
  bit              pclk_rdy_crv;
  bit              pclk_rdy_cb;
  bit              pclk_rdy_ib;

  assign pclk_rdy = pclk_rdy_crv & pclk_rdy_cb & pclk_rdy_ib;

  controlRcvBox #(DS, CS) controlRcvBox (
    .controlBus(controlBus),
    .stimuliBus(stimuliBus),
    .stimuliTx(stimuliTxRdy),
    .stimuliRx(stimuliRxRdy),
    .pclk_free(pclk_free), 
    .pclk(pclk), 
    .pclk_rdy(pclk_rdy_crv),
    .injectionMode(injectionMode)
  );

  captureBox #(DS, CS) captureBox(
    .designStatusBus(stimIn), 
    .controlBus(controlBus),
    .pclk_free(pclk_free), 
    .pclk_rdy(pclk_rdy_cb),
    .pclk(pclk)
  );

  injectionBox #(CS, DS) injectionBox( 
    .controlBus(controlBus),
    .stimuliBus(stimuliBus),
    .stimuliTxRdy(stimuliTxRdy),
    .stimuliRxRdy(stimuliRxRdy),
    .designStatusBus(stimIn),
    .stimOut(stimOut),
    .pclk_free(pclk_free), 
    .pclk(pclk), 
    .pclk_rdy(pclk_rdy_ib)
  );

endmodule



`define CTRL_IDLE    0
`define CTRL_CAPTURE 1
`define CTRL_INJECT  2


`define RB_MG_WAIT_FOR_INSTRUCTION   0
`define RB_MG_RCV_INSTRUCTION        2
`define RB_MG_SEND_ACK               3



`define RB_PU_IDLE                  0
`define RB_PU_CAPTURE               1
`define RB_PU_INJECT                2
(* hwcosim_2proc_model=1 *)
module controlRcvBox(controlBus,
                     stimuliBus,
                     stimuliTx,
                     stimuliRx,
                     pclk_free, 
                     pclk, 
                     pclk_rdy,
                     injectionMode
  );

  parameter CS = 32;
  parameter DS = 32;

  parameter SS = 64+DS;

  output bit [SS-1:0] stimuliBus;
  output bit [CS-1:0] controlBus;
  output bit          stimuliTx;
  input               stimuliRx;
  input               pclk;
  input               pclk_free;
  output bit          pclk_rdy;
  output bit          injectionMode;

  bit                 hw_tx_rdy;
  bit                 hw_tx_rdy_next;
  bit                 sw_rx_rdy;
  bit                 hw_rx_rdy_next;
  bit                 hw_rx_rdy;
  bit                 sw_tx_rdy;
  bit          [31:0] msg_out;
  bit       [SS+31:0] msg_in;
  bit                 process_unit_ready; // if message processing unit is ready to get a new message
  bit                 process_unit_ready_r; 
  bit                 injectionMode_r;

  // --------------------------------
  // Message ports
  zceiMessageOutPort #(32) m_out(
                             .transmitReady(hw_tx_rdy),
                             .receiveReady(sw_rx_rdy),
                             .message(msg_out));

  zceiMessageInPort #(SS+32) m_in(
                             .transmitReady(sw_tx_rdy),
                             .receiveReady(hw_rx_rdy),
                             .message(msg_in));

  // --------------------------------
  // message reception
  bit [3:0]   state_msg;
  bit [3:0]   state_msg_next;
  bit         cmd_idle;
  bit         cmd_capture;
  bit         cmd_inject;
  bit         cmd_ack_request;

  initial state_msg <= `RB_MG_WAIT_FOR_INSTRUCTION;
  always @(posedge pclk_free) begin
    state_msg <= state_msg_next;
    hw_rx_rdy <= hw_rx_rdy_next;
    hw_tx_rdy <= hw_tx_rdy_next;
  end

  always @(*) begin
    state_msg_next <= state_msg;
    hw_tx_rdy_next <= 0;
    hw_rx_rdy_next <= 0;
    case (state_msg)
      `RB_MG_WAIT_FOR_INSTRUCTION: begin
        if (sw_tx_rdy & process_unit_ready_r) begin
          hw_rx_rdy_next <= 1;
          state_msg_next <= `RB_MG_RCV_INSTRUCTION;
        end
      end
      `RB_MG_RCV_INSTRUCTION: begin
        if (cmd_ack_request) begin
          state_msg_next <= `RB_MG_SEND_ACK;
        end
        else begin
          state_msg_next <= `RB_MG_WAIT_FOR_INSTRUCTION;
        end
      end
      `RB_MG_SEND_ACK: begin
        if (sw_rx_rdy) begin
          hw_tx_rdy_next <= 1;
          state_msg_next <= `RB_MG_WAIT_FOR_INSTRUCTION;
        end
      end
    endcase
  end
      
  // --------------------------------
  // processing unit

  bit [3:0]                 state_pu;
  bit [3:0]                 state_pu_next;


  // command in
  // |31       0|63             0|CS-1              0|
  // | CMD      |  PCLK CYCLE    |Stimuli for design |
  bit [SS+31:0]             command_in_r;
  bit                       new_msg_in_r;
  bit [CS-1:0]              controlBus_next;
  bit                       stimuliTx_next;

  assign cmd_idle         = command_in_r[SS+0];
  assign cmd_capture      = command_in_r[SS+1];
  assign cmd_inject       = command_in_r[SS+2];
  assign cmd_ack_request  = command_in_r[SS+3];
  assign stimuliBus       = command_in_r[SS-1:0];


  always @(posedge pclk_free) begin
    new_msg_in_r <= 0;
    injectionMode_r <= injectionMode;
    if (hw_rx_rdy & sw_tx_rdy) begin
        new_msg_in_r <= 1;
        command_in_r <= msg_in;
    end
    
    process_unit_ready_r <= process_unit_ready;
    controlBus <= controlBus_next;
    stimuliTx  <= stimuliTx_next;
    state_pu   <= state_pu_next;
  end

  initial begin
    state_pu   <= `RB_PU_IDLE;
    pclk_rdy   <= 0; // clocks are stopped by default at init
    controlBus <= `CTRL_IDLE;
  end

  always @(*) begin
    state_pu_next      <= state_pu;
    process_unit_ready <= 0;
    state_pu_next      <= `RB_PU_IDLE;
    controlBus_next    <= controlBus;
    stimuliTx_next     <= 0;
    injectionMode      <= injectionMode_r;
    case (state_pu)
      `RB_PU_IDLE: begin
        if (injectionMode != 1) begin
            process_unit_ready <= 1;
        end
      
        if (new_msg_in_r | stimuliRx) begin
          if (cmd_idle) begin
            pclk_rdy <= 1;
            controlBus_next     <= `CTRL_IDLE;
          end
          if (cmd_capture) begin
            controlBus_next     <= `CTRL_CAPTURE;
            state_pu_next       <= `RB_PU_CAPTURE;
            pclk_rdy <= 1;
            process_unit_ready  <= 0;
            injectionMode       <= 0;
          end
          if (cmd_inject) begin
            controlBus_next     <= `CTRL_INJECT;
            state_pu_next       <= `RB_PU_INJECT;
            process_unit_ready  <= 0;
            pclk_rdy <= 1;
            stimuliTx_next      <= 1;
            injectionMode      <= 1;
          end
        end
      end
      `RB_PU_CAPTURE: begin
        process_unit_ready  <= 1;
        if (new_msg_in_r) begin
          if (cmd_idle) begin
            controlBus_next    <= `CTRL_IDLE;
            process_unit_ready  <= 0;
            state_pu_next       <= `RB_PU_IDLE;
            injectionMode       <= 0;
          end
        end
      end
      `RB_PU_INJECT: begin
        if (stimuliTx & stimuliRx) begin
          process_unit_ready  <= 1;
          state_pu_next       <= `RB_PU_IDLE;
          stimuliTx_next      <= 0;
          injectionMode       <= 1;
        end
        else begin
          process_unit_ready <= 0;
        end
      end
    endcase
  end

endmodule // controlRcvBox


`define CB_IDLE                  0
`define CB_CAPTURE               1
`define CB_CAPTURE_WAIT_SW_RDY   2
`define CB_CAPTURE_WAIT_DATA_RDY 3
(* hwcosim_2proc_model=1 *)
module captureBox(designStatusBus, 
                  controlBus,
                  pclk_free, 
                  pclk_rdy,
                  pclk);
  parameter DS = 32;
  parameter CS = 32;

  input [DS-1:0]  designStatusBus;
  input [CS-1:0]  controlBus;
  input           pclk_free;
  input           pclk;
  output          pclk_rdy;



  reg             hw_tx_rdy;
  wire            sw_rx_rdy;
  reg             hw_tx_rdy_next;
  wire  [DS+64-1:0]  msg;
  reg   [DS-1:0]  designStatusBus_old;
  reg   [1:0]     state;
  bit   [1:0]     state_next;
  reg             first;
  wire            data_to_capture;
  bit             data_to_capture_r;

  zceiMessageOutPort #(DS+64) msg_out(.transmitReady(hw_tx_rdy_next),
                             .receiveReady(sw_rx_rdy),
                             .message(msg));

  bit [63:0] pclk_counter;
  bit [63:0] pclk_last_sent;

  // pclk edge detector
  bit pclk_en;
  bit toggle_on_pclk;
  bit toggle_on_pclk_free;
  always @(posedge pclk) toggle_on_pclk = ~toggle_on_pclk;
  
  always @(posedge pclk_free) toggle_on_pclk_free = toggle_on_pclk;
  
  assign pclk_en = toggle_on_pclk_free ^ toggle_on_pclk;

  initial begin
    first                 <= 1;
    designStatusBus_old   <= 0;
    hw_tx_rdy             <= 0;
    state                 <= `CB_IDLE;
    hw_tx_rdy_next        <= 0;
  end

  always @(posedge pclk) begin
    designStatusBus_old <= #0 designStatusBus;
    pclk_counter        <= #0 pclk_counter + 1;
    data_to_capture_r   <= #0 data_to_capture;
    if (controlBus == `CTRL_CAPTURE)      
      first               <= 0;
  end

  always @(posedge pclk_free) begin
    state   <= state_next;
    hw_tx_rdy           <= hw_tx_rdy_next;
    if (hw_tx_rdy_next & sw_rx_rdy)
      pclk_last_sent      <= pclk_counter;
  end  

  wire msg_ready = designStatusBus[0] == 1 & designStatusBus[1] == 1;

  assign data_to_capture = ((pclk_last_sent != pclk_counter) & msg_ready) | first ;

  assign msg[DS+64-1:DS] = pclk_counter;
  assign msg[DS-1:0]     = designStatusBus; 
  assign pclk_rdy = !(state_next == `CB_CAPTURE_WAIT_SW_RDY) & !(hw_tx_rdy_next==1 & hw_tx_rdy==0 & state == `CB_CAPTURE_WAIT_SW_RDY && state_next == `CB_CAPTURE);

  always @(*) begin
    state_next <= state;
    hw_tx_rdy_next <= 0;
    case (state)
      `CB_IDLE: begin
          if (controlBus == `CTRL_CAPTURE) begin
            state_next <= `CB_CAPTURE;
            if (sw_rx_rdy & data_to_capture) begin
              hw_tx_rdy_next <= 1;
            end
            if (!sw_rx_rdy & data_to_capture) begin
              state_next <= `CB_CAPTURE_WAIT_SW_RDY;
              hw_tx_rdy_next <= 1;
            end
          end
      end 
      `CB_CAPTURE: begin
          hw_tx_rdy_next <= 0;
          if (controlBus == `CTRL_CAPTURE) begin
            state_next <= `CB_CAPTURE;
            if (sw_rx_rdy & data_to_capture) begin
              hw_tx_rdy_next <= 1;
            end else
            if (!sw_rx_rdy & data_to_capture) begin
              state_next <= `CB_CAPTURE_WAIT_SW_RDY;
            end
            else 
            if (data_to_capture) begin
              hw_tx_rdy_next <= 1;
            end
          end
          else begin
            state_next <= `CB_IDLE;
          end
      end
      `CB_CAPTURE_WAIT_SW_RDY: begin
        hw_tx_rdy_next <= 1;
        if (controlBus == `CTRL_CAPTURE) begin
           state_next <= `CB_CAPTURE_WAIT_SW_RDY;
           if (sw_rx_rdy & data_to_capture) begin
             hw_tx_rdy_next <= 1;
             state_next <= `CB_CAPTURE;
           end else 
           if (!sw_rx_rdy && data_to_capture) begin
             hw_tx_rdy_next <= 1;
             state_next <= `CB_CAPTURE_WAIT_SW_RDY;
           end else 
           if (!sw_rx_rdy && !data_to_capture) begin
             hw_tx_rdy_next <= 1;
             state_next <= `CB_CAPTURE_WAIT_SW_RDY;
           end else
           if (sw_rx_rdy && !data_to_capture) begin
             hw_tx_rdy_next <= 1;
             state_next <= `CB_CAPTURE_WAIT_DATA_RDY;
           end
         end
         else begin
           state_next <= `CB_IDLE;
         end
      end
      `CB_CAPTURE_WAIT_DATA_RDY: begin
        hw_tx_rdy_next <= 0;
        if (controlBus == `CTRL_CAPTURE) begin
           state_next <= `CB_CAPTURE_WAIT_DATA_RDY;
           if (sw_rx_rdy & data_to_capture) begin
             hw_tx_rdy_next <= 1;
             state_next <= `CB_CAPTURE;
           end
         end
         else begin
           state_next <= `CB_IDLE;
         end
      end
    endcase
  end

endmodule


`define IB_WAIT_FOR_INSTRUCTION   0
`define IB_ADVANCE_TO_NEXT_STIM_TIME   1
`define IB_APPLY_STIM        2

(* hwcosim_2proc_model=1 *)
module injectionBox( controlBus,
                     stimuliBus,
                     stimuliTxRdy,
                     stimuliRxRdy,
                     designStatusBus,
                     stim,
                     pclk_free, 
                     pclk, 
                     pclk_rdy,
                     stimOut
  );
  parameter CS = 32;
  parameter DS = 32;

  input      [DS+64-1:0] stimuliBus;
  output bit [DS-1:0]      stim;
  input      [DS-1:0]    designStatusBus;
  input      [CS-1:0]    controlBus;
  input                  stimuliTxRdy;
  output bit             stimuliRxRdy;
  input                  pclk;
  input                  pclk_free;
  output bit             pclk_rdy;
  output bit [DS-1:0]  stimOut;
  // --------------------------------
  // stimuli Bus decoding
  bit [63:0]      pclk_req;
  bit [63:0]      pclk_req_r;
  bit [DS-1:0]      stim_req;
  bit [DS-1:0]      stim_next;
  bit [DS-1:0]      stim_req_r;
  assign stim_req = stimuliBus[DS-1:0];
  assign pclk_req = stimuliBus[DS+63:DS];

  // --------------------------------
  // message reception
  bit [3:0]   state;
  bit [3:0]   state_next;
  bit         stimuliRxRdy_next;
  bit [63:0]  load_counter_value;
  bit [63:0]  load_counter_value_next;
  bit [63:0]  pclk_local_counter;

  initial stimOut = 32'b0;

  initial state <= `IB_WAIT_FOR_INSTRUCTION;

  always @(posedge pclk_free) begin
    if (stimuliRxRdy && stimuliTxRdy) begin
      stim_req_r <= stim_req;
    end
      state <= state_next;
      stimuliRxRdy <= stimuliRxRdy_next;
      load_counter_value <= load_counter_value_next;
      stim <= stim_next;
  end

  initial pclk_local_counter <= 0;
  always @(posedge pclk) begin
    pclk_local_counter = pclk_local_counter + 1;      
  end

  always @(*) begin
    state_next <= state; 
    stimuliRxRdy_next <= 0;
    pclk_rdy <= 0;
    load_counter_value_next <= load_counter_value;
    stim_next <= stim;
    case (state)
      `IB_WAIT_FOR_INSTRUCTION: begin
        if (controlBus == `CTRL_INJECT) begin
          stimuliRxRdy_next <= 1;
          
          if (stimuliRxRdy && stimuliTxRdy) begin
            assign stimOut = 32'b11;
            if (pclk_local_counter == pclk_req) begin
              pclk_rdy <= 0;
              state_next <= `IB_APPLY_STIM;
              stim_next <= stim_req;
            end
            else begin
              state_next <= `IB_ADVANCE_TO_NEXT_STIM_TIME;
              stimuliRxRdy_next <= 0;
              load_counter_value_next <= pclk_req;
              stim_next <= stim_req;
              if (pclk_req != 0) begin
                pclk_rdy <= 1;
              end
            end
          end
        end
        else begin
          stim_next <= {(DS){1'b1}};
          pclk_rdy <= 1;
        end
      end
      `IB_ADVANCE_TO_NEXT_STIM_TIME: begin
        if (load_counter_value != pclk_local_counter) begin
          state_next <= `IB_ADVANCE_TO_NEXT_STIM_TIME;
          pclk_rdy <= 1;
          assign stimOut = 32'b01;
        end
        else begin
          pclk_rdy <= 0;
          stim_next <= stim_req;
          state_next <= `IB_APPLY_STIM;
          assign stimOut = 32'b00;
        end
      end
      `IB_APPLY_STIM: begin
        pclk_rdy <= 0;
        if (stim[0] == designStatusBus[0]) begin
          assign stimOut = 32'b01;
          state_next <= `IB_WAIT_FOR_INSTRUCTION;
        end 
        else begin
          state_next <= `IB_APPLY_STIM;
        end
      end
    endcase
  end
endmodule
