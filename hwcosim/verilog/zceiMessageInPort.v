
/****************************************************************************
 *
 * Copyright (C) 2014 Synopsys, Inc. All Rights Reserved.
 *
 * zceiMessageInPort.v
 *
 * This file contains the definition of the message input port macro
 *
 ****************************************************************************/

`define OUTPUT_DIRECTION 0
`define INPUT_DIRECTION 1

`define USE_CLOCK_CONTROL_FOR_UCLOCK_AND_URESET
//(* origName = "zceiMessageInPort" *)
//module zceiMessageInPortTemplate (
module zceiMessageInPort(
    transmitReady,
    receiveReady,
    message);
   
    parameter                Pwidth = 32;
    parameter                Synchronous = "yes";
    
    output                   transmitReady;
    input                    receiveReady;
    output [Pwidth - 1:0]    message;
    
    reg                      transmitReady;
    reg    [Pwidth - 1:0]    message;
    reg    [Pwidth - 1:0]    message_tmp;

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
        return `INPUT_DIRECTION;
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

    initial
    begin
        transmitReady <= 0;
        message <= 0;
    end

    import "DPI-C" context function int zebuSemInPortGetMessage(output bit [Pwidth - 1:0] msg, input int msgSize, input int portId); 

    always @(posedge uclock or posedge ureset)
    begin
`ifndef SEM_ZPRD
        if(ureset)
        begin
            transmitReady <= 0;
            message <= 0;
        end
        else
`endif
        begin
            if(!transmitReady)
            begin
		`ifdef DISPLAY
		$display($time,,,"zebuSemInPortGetMessage from %m");
	    `endif
                transmitReady <= zebuSemInPortGetMessage(message_tmp, Pwidth,
                                                         portId);
               message <= message_tmp;
            end
            else
            begin
                if(receiveReady)
                begin
		    `ifdef DISPLAY
		    $display($time,,,"zebuSemInPortGetMessage from %m");
		`endif
                    transmitReady <= zebuSemInPortGetMessage(message_tmp, Pwidth,
                                                             portId);
               	    message <= message_tmp;
                end
            end
        end
    end
    
endmodule
