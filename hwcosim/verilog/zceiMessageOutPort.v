/****************************************************************************
 *
 * Copyright (C) 2014 Synopsys, Inc. All Rights Reserved.
 *
 * zceiMessageOutPort.v
 *
 * This file contains the definition of the message output port macro
 *
 ****************************************************************************/

//`define IMPL0 // This implementation take one uclock extra in transferring the message 
`define IMPL1 // This implementation keeps receiveReady asserted 
              // when there in no pending message to transfer
//`define IMPL2 // This implementation keeps receiveReady asserted 
                // only when there in no pending message to transfer and transmitReady is also asserted

`define OUTPUT_DIRECTION 0
`define INPUT_DIRECTION 1

`define USE_CLOCK_CONTROL_FOR_UCLOCK_AND_URESET
//(* origName = "zceiMessageOutPort" *)
//module zceiMessageOutPortTemplate (
module zceiMessageOutPort(
    transmitReady,
    receiveReady,
    message);
   
    parameter             Pwidth = 32;
    parameter             Synchronous = "yes";
    
    input                 transmitReady;
    output                receiveReady;
    input  [Pwidth - 1:0] message;

    wire[31:0] portId;
   
    export "DPI-C" function getSize;

    function int getSize();
    begin
        return Pwidth;
    end
    endfunction

    export "DPI-C" function getDirection;

    function int getDirection();
    begin
        return `OUTPUT_DIRECTION;
    end
    endfunction

    wire uclock;
    wire ureset;
`ifdef SEM_ZPRD
`ifdef USE_CLOCK_CONTROL_FOR_UCLOCK_AND_URESET
    zceiClockControl dummyInst(
                                  .uclock(),
                                  .ureset(ureset),
                                  .readyForCclock(1'b1),
                                  .cclockEnabled(),
                                  .readyForCclockNegEdge(1'b1),
                                  .cclockNegEdgeEnabled()
                              );
`else
    assign ureset = zebutop.clockGenInst.ureset;
`endif
    assign uclock = zebutop.clockGenInst.uclock_free;
`else
`ifdef USE_CLOCK_CONTROL_FOR_UCLOCK_AND_URESET
    zceiClockControl dummyInst(
                                  .uclock(uclock),
                                  .ureset(ureset),
                                  .readyForCclock(1'b1),
                                  .cclockEnabled(),
                                  .readyForCclockNegEdge(1'b1),
                                  .cclockNegEdgeEnabled()
                              );
`else
    assign uclock = zebutop.clockGenInst.uclock;
    assign ureset = zebutop.clockGenInst.ureset;
`endif
`endif

    import "DPI-C" context function int zebuSemOutPortPutMessage(input bit [Pwidth - 1:0] msg, input int msgSize, input int portId);
    
`ifdef IMPL0
    reg                   receiveReady;
    initial
    begin
        receiveReady <= 0;
    end

    always @(posedge uclock or posedge ureset)
    begin
`ifndef SEM_ZPRD
        if(ureset)
        begin
            receiveReady <= 0;
        end
        else
`endif
        begin
            if(receiveReady)
            begin
                receiveReady <= 0;
            end
            else
            begin
                if(transmitReady)
                begin
		`ifdef DISPLAY
		    $display($time,,,"zebuSemOutPortPutMessage from %m");
		`endif
                    receiveReady <= zebuSemOutPortPutMessage(message, Pwidth,
                                                             portId);
                end
            end
        end
    end
`elsif IMPL1
    reg                   receiveReady;
    reg [Pwidth - 1:0] msgBuf;
    initial
    begin
        msgBuf <= 0;
        receiveReady <= 1;
    end

    always @(posedge uclock or posedge ureset)
    begin
`ifndef SEM_ZPRD
        if(ureset)
        begin
            msgBuf <= 0;
            receiveReady <= 1;
        end
        else
`endif
        begin
            if(receiveReady == 0)
            begin
	    `ifdef DISPLAY
		$display($time,,,"zebuSemOutPortPutMessage from %m");
	    `endif
                receiveReady <= zebuSemOutPortPutMessage(msgBuf, Pwidth,
                                                         portId);
            end
            else
            begin
                if(transmitReady)
                begin
                    msgBuf <= message;
		    `ifdef DISPLAY
		    $display($time,,,"zebuSemOutPortPutMessage from %m");
		`endif
                    receiveReady <= zebuSemOutPortPutMessage(message, Pwidth,
                                                             portId);
                end
            end
        end
    end
`else
    wire                   receiveReady;
    reg                   receiveReadyReg;
    assign receiveReady = receiveReadyReg && transmitReady;
    reg [Pwidth - 1:0] msgBuf;
    initial
    begin
        msgBuf <= 0;
        receiveReadyReg <= 1;
    end

    always @(posedge uclock or posedge ureset)
    begin
`ifndef SEM_ZPRD
        if(ureset)
        begin
            msgBuf <= 0;
            receiveReadyReg <= 1;
        end
        else
`endif
        begin
            if(receiveReadyReg == 0)
            begin
		`ifdef DISPLAY
		$display($time,,,"zebuSemOutPortPutMessage from %m");
	    `endif
                receiveReadyReg <= zebuSemOutPortPutMessage(msgBuf, Pwidth,
                                                            portId);
            end
            else
            begin
                if(transmitReady)
                begin
                    msgBuf <= message;
		    `ifdef DISPLAY
		    $display($time,,,"zebuSemOutPortPutMessage from %m");
		`endif
                    receiveReadyReg <= zebuSemOutPortPutMessage(message, Pwidth,
                                                                portId);
                end
            end
        end
    end
`endif

endmodule
