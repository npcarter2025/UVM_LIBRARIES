
`define SET_MASK 1
`define RESET_MASK 2
`define RESET_CLOCK 3
`define READ_STATUS 4

(* zebu_zcei_xtor = 1, hwcosim_2proc_model=1 *)
module triggerDriver(
  trigger,
  posedgeReady,
  negedgeReady,
  uclock,
  ureset
);

input [31:0] trigger;
output [15:0] posedgeReady;
output [15:0] negedgeReady;
input uclock;
input ureset;

reg [15:0] posedgeReadyReg = 16'hFFFF;
reg [15:0] negedgeReadyReg = 16'hFFFF;

reg rcv_rx_rdy=0;
reg tmit_tx_rdy=0;
wire [63:0] reset_trig_message;
wire [31:0] trig_raised_message;
assign trig_raised_message = trigger;
reg [31:0] triggerMask = 0;

wire rcv_tx_rdy, tmit_rx_rdy;

 // Port to receive messages from PC
zceiMessageInPort #(.Pwidth(64))semResetTrigger (
    .transmitReady (rcv_tx_rdy),
    .receiveReady  (rcv_rx_rdy),
    .message       (reset_trig_message)
  );
//defparam semResetTrigger.Pwidth = 64;

// Port to send messages to PC
zceiMessageOutPort semTriggerRaised (
    .transmitReady (tmit_tx_rdy),
    .receiveReady  (tmit_rx_rdy),
    .message       (trig_raised_message)
  );

reg [31:0] previousTrigger = 0;
always @(posedge uclock)
begin
    if(ureset)
    begin
        previousTrigger = 0;
    end
    else
    begin
        previousTrigger = trigger;
    end
end

wire [31:0] triggered = ~previousTrigger & trigger & triggerMask;
assign posedgeReady = triggered ? 0 : posedgeReadyReg;
assign negedgeReady = triggered ? 0 : negedgeReadyReg;

always @(posedge uclock)
begin
    if(ureset) 
    begin
      posedgeReadyReg = 16'hFFFF;
      negedgeReadyReg = 16'hFFFF;
      tmit_tx_rdy = 0;
      rcv_rx_rdy = 1;
    end
    else if(triggered)
    begin
        posedgeReadyReg = 0;
        negedgeReadyReg = 0;
    end

    if(rcv_tx_rdy && rcv_rx_rdy) 
    begin
        if(reset_trig_message[31:0] == `RESET_CLOCK)
        begin
            posedgeReadyReg = 16'hFFFF;
	    negedgeReadyReg = 16'hFFFF;
        end
        if(reset_trig_message[31:0] == `RESET_MASK)
        begin
            triggerMask = 32'b0;
        end
        if(reset_trig_message[31:0] == `SET_MASK)
        begin
            triggerMask = reset_trig_message[63:32];
        end
        if(reset_trig_message[31:0] == `READ_STATUS)
        begin
    	    tmit_tx_rdy = 1;
    	    while(! (tmit_tx_rdy && tmit_rx_rdy) )
            begin
    	        @(posedge uclock);  
            end
    	    @(posedge uclock);  
    	    tmit_tx_rdy = 0;
        end
    end
end
 
endmodule
