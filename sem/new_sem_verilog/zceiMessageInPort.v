(* sem_model *)
module zceiMessageInPort (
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
    reg                      initialized;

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
        return 1;
    end
    endfunction

    export "DPI-C" function getId;

    function int getId();
    begin
        return portId;
    end
    endfunction

    bit disableNode;
    wire #0 receiveReadySampled = receiveReady && !disableNode;


    initial
    begin
        transmitReady <= 0;
        message <= 0;
        initialized <= 0;
    end

    import "DPI-C" context function int initializePort(input int portIndex, input int direction);
    import "DPI-C" function int inPortGetMessage(output bit [Pwidth - 1:0] msg, input int portId, input int width); 

    always @(posedge zebutop.zceiClockLogic.uclock or posedge zebutop.zceiClockLogic.ureset)
    begin
        if(zebutop.zceiClockLogic.ureset)
        begin
            transmitReady <= 0;
            message <= 0;
            if (initialized == 0)
            begin
                initializePort(portId, 1);
                initialized <= 1;
            end
        end
        else
        begin
            if(!transmitReady)
            begin
                transmitReady <= inPortGetMessage(message_tmp, portId, Pwidth);
                message <= message_tmp;
            end
            else
            begin
                if(receiveReadySampled)
                begin
                    transmitReady <= inPortGetMessage(message_tmp, portId, Pwidth);
                    message <= message_tmp;
                end
            end
        end
    end
    
endmodule
