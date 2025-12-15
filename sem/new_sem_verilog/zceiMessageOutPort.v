`define IMPL1
(* sem_model *)
module zceiMessageOutPort (
    transmitReady,
    receiveReady,
    message);
    
    parameter             Pwidth = 32;
    parameter             Synchronous = "yes";
    
    input                 transmitReady;
    output                receiveReady;
    input  [Pwidth - 1:0] message;
    reg                   initialized;

    wire [31:0] portId;
    

    export "DPI-C" function getSize;

    function int getSize();
    begin
        return Pwidth;
    end
    endfunction

    export "DPI-C" function getDirection;

    function int getDirection();
    begin
        return 0;
    end
    endfunction

    export "DPI-C" function getId;

    function int getId();
    begin
        return portId;
    end
    endfunction

    import "DPI-C" context function int initializePort(input int portIndex, input int direction);
    import "DPI-C" function int outPortPutMessage(input bit [Pwidth - 1:0] msg, input int portId, input int width);
    
`ifdef IMPL0
    reg                   receiveReady;
    initial
    begin
        receiveReady <= 0;
    end

    always @(posedge zebutop.zceiClockLogic.uclock or posedge zebutop.zceiClockLogic.ureset)
    begin
        if(zebutop.zceiClockLogic.ureset)
        begin
            receiveReady <= 0;
        end
        else
        begin
            if(receiveReady)
            begin
                receiveReady <= 0;
            end
            else
            begin
                if(transmitReady)
                begin
                    receiveReady <= outPortPutMessage(message, portId, Pwidth);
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
        initialized <= 0;
    end

    bit disableNode;
    wire transmitReadySampled = transmitReady && !disableNode;

    always @(posedge zebutop.zceiClockLogic.uclock or posedge zebutop.zceiClockLogic.ureset)
    begin
        if(zebutop.zceiClockLogic.ureset)
        begin
            msgBuf <= 0;
            receiveReady <= 1;
            if (initialized == 0)
            begin
                initializePort(portId, 0);
                initialized <= 1;
            end
        end
        else
        begin
            if(receiveReady == 0)
            begin
                receiveReady <= outPortPutMessage(msgBuf, portId, Pwidth);
            end
            else
            begin
                if(transmitReadySampled)
                begin
                    msgBuf <= message;
                    receiveReady <= outPortPutMessage(message, portId, Pwidth);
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
        initialized <= 0;
    end

    bit disableNode;
    wire transmitReadySampled = transmitReady && !disableNode;

    always @(posedge zebutop.zceiClockLogic.uclock or posedge zebutop.zceiClockLogic.ureset)
    begin
        if(zebutop.zceiClockLogic.ureset)
        begin
            msgBuf <= 0;
            receiveReadyReg <= 1;
            if (initialized == 0)
            begin
                initializePort(portId, 0);
                initialized <= 1;
            end
        end
        else
        begin
            if(receiveReadyReg == 0)
            begin
                receiveReadyReg <= outPortPutMessage(msgBuf, portId, Pwidth);
            end
            else
            begin
                if(transmitReadySampled)
                begin
                    msgBuf <= message;
                    receiveReadyReg <= outPortPutMessage(message, portId, Pwidth);
                end
            end
        end
    end
`endif

endmodule
