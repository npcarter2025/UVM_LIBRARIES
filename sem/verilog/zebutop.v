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
prd_box dummyPrdBox();

// dummy instance of prd_msg_ctrl_in
prd_msg_ctrl_in dummyPrdMsgCtrlIn();
      
endmodule
