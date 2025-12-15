
`define MY_COSIM_PORT_SIZE 3200
(*  zebu_zcei_xtor *)
module C_COSIM (
				output [`MY_COSIM_PORT_SIZE - 1:0] input_bin, 
				input [`MY_COSIM_PORT_SIZE - 1:0] output_bin, 
				output [`MY_COSIM_PORT_SIZE - 1:0] input_tri, 
				input [`MY_COSIM_PORT_SIZE - 1:0] output_tri, 
				inout [`MY_COSIM_PORT_SIZE - 1:0] inout_tri);

localparam INPORT_SIZE = 32 + `MY_COSIM_PORT_SIZE;
localparam OUTPORT_SIZE = `MY_COSIM_PORT_SIZE;

wire uclock;
wire ureset;
reg readyForCclock = 0;
reg readyForCclockNegEdge = 0;
wire cclockEnabled;
wire cclockNegEdgeEnabled;

wire inPortTransmitReady;
reg inPortReceiveReady = 1;
wire [INPORT_SIZE - 1 : 0] inPortMessage;

reg outPortTransmitReady = 0;
wire outPortReceiveReady;
reg [OUTPORT_SIZE - 1 : 0] outPortMessage = 0;

reg [`MY_COSIM_PORT_SIZE - 1:0] input_bin_padded = 0;
wire [`MY_COSIM_PORT_SIZE - 1:0] output_bin_padded;

zceiClockControl clockControl0 (
                                   .uclock(uclock),
                                   .ureset(ureset),
                                   .readyForCclock(readyForCclock),
                                   .readyForCclockNegEdge(readyForCclockNegEdge),
                                   .cclockEnabled(cclockEnabled),
                                   .cclockNegEdgeEnabled(cclockNegEdgeEnabled)
                               );

zceiMessageInPort # (.Pwidth(INPORT_SIZE) ) txp (
                                                       .transmitReady(inPortTransmitReady),
                                                       .receiveReady(inPortReceiveReady),
                                                       .message(inPortMessage)
                                                   );

zceiMessageOutPort #(.Pwidth(OUTPORT_SIZE) ) rxp (
                                                         .transmitReady(outPortTransmitReady),
                                                         .receiveReady(outPortReceiveReady),
                                                         .message(outPortMessage)
                                                     );

always @(posedge uclock)
begin
    if(ureset)
    begin
        readyForCclock = 0;
        readyForCclockNegEdge = 1;
        inPortReceiveReady = 1;
        outPortTransmitReady = 0;
        outPortMessage = 0;
    end
    else 
    begin
        integer runCount = 0;
        while(!(inPortTransmitReady && inPortReceiveReady))
             @(posedge uclock);
        inPortReceiveReady = 0;
        runCount = inPortMessage[31:0];
        input_bin_padded = inPortMessage[INPORT_SIZE - 1:32];
        if(runCount)
        begin
            readyForCclock = 1;
            while(runCount)
            begin
                @(posedge uclock);
                if(cclockEnabled)
                begin
                    runCount = runCount - 1;
                end
            end
            readyForCclock = 0;
        end
        @(posedge uclock);
        outPortMessage = output_bin_padded;
        outPortTransmitReady = 1;
        @(posedge uclock);
        while(!(outPortTransmitReady && outPortReceiveReady))
            @(posedge uclock);
        outPortTransmitReady = 0;
        inPortReceiveReady = 1;
    end
end

endmodule
