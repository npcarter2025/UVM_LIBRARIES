(* sem_model *)
module zceiSimuControl ();
    parameter LAST_COUNT = 1000000000;
    parameter SIZE = 16 ;

    integer count;
    wire uclock;
    wire ureset;
    assign uclock = zebutop.zceiClockLogic.uclock;
    assign ureset = zebutop.zceiClockLogic.ureset;
    initial count <= 0;
    always @(posedge uclock or posedge ureset)
    begin
        if(ureset)
        begin
            count <= 0;
        end
        else
        begin
            count <= count + 1;
            if(count >= LAST_COUNT)
            begin
                $display("Finishing by timeout");
                $finish;
            end
        end
    end



    import "DPI-C" context function int initialisationDpi();
    import "DPI-C" context function int pollCheckDpi();
    import "DPI-C" context task pollCheckRunDpi();

    export "DPI-C" function doFinishDpi;

    bit last = 0 ;
    function void doFinishDpi();
    begin
        last = 1;
    end
    endfunction

    export "DPI-C" function doInitDpi;

    bit initDone = 0 ;
    function void doInitDpi();
    begin
        initDone = 1;
    end
    endfunction


    final begin
	$display("SEM: driverClk cycle counter: ", uclockCount);
    end

    always @(posedge uclock or posedge ureset)
    begin
        if(ureset)
        begin
            last = 0;
        end
        else
        begin
            pollCheckDpi();
            if(last)
            begin
                $display("Finishing by export");
                $finish;
            end
        end
    end

    initial
    begin
        initialisationDpi();
        while ( initDone == 0 )
        begin
            #0;
            pollCheckDpi();
            pollCheckRunDpi();
        end
        $display("Sem Init done .........");
    end

    bit [SIZE - 1 : 0] readyDriver = {SIZE{1'b1}};
    bit [SIZE - 1 : 0] readyNegEdgeDriver = {SIZE{1'b1}};
    wire [SIZE - 1 : 0] userClocks;

    assign zebutop.zceiClockLogic.readyForCclock = readyDriver;
    assign zebutop.zceiClockLogic.readyForCclockNegEdge = readyNegEdgeDriver;
    assign userClocks = zebutop.zceiClockLogic.cclock;

    always @(posedge uclock)
    begin
        if(initDone)
        begin
            pollCheckRunDpi();
        end
    end


    export "DPI-C" function stopClock;
    export "DPI-C" function startClock;
    export "DPI-C" task runClock;

    function void stopClock(input int index);
    begin
	if (zebutop.zceiClockFlow)
	    readyDriver = readyDriver & (~(1 << index));
    end
    endfunction

    function void startClock(input int index);
    begin
	if (zebutop.zceiClockFlow)
	    readyDriver = readyDriver | zebutop.zceiClockLogic.getGroupClockEnablesForClock(index);
    end
    endfunction

    task runClock(input int index, input bit [63:0] cycles);
    begin
        @(negedge uclock);
        startClock(index);
        repeat(cycles) @(posedge userClocks[index]);
        @(negedge userClocks[index]);
        stopClock(index);
    end
    endtask

    bit [63:0] clockCounts [SIZE];
    bit [63:0] uclockCount;

    genvar i;
    generate 
        for ( i = 0 ; i < SIZE; i = i + 1)
        begin 
            initial clockCounts[i] = 64'h0;
            always @(posedge userClocks[i])
            begin
                clockCounts[i] = clockCounts[i] + 1;
            end
        end
    endgenerate

    initial
    begin
        uclockCount = 0;
        #0;
        forever
        begin
            @(posedge uclock);
            uclockCount = uclockCount + 1;
        end
    end

    export "DPI-C" function getClockCount;

    function void getClockCount(input int index, output bit [63:0] clockCount);
    begin
        if ( index < 0 )
        begin
            clockCount = 0;
        end
        else if ( index < SIZE )
        begin
            clockCount = clockCounts[index];
        end
        else
        begin
            clockCount = uclockCount;
        end
    end
    endfunction

    export "DPI-C" function getClockStatus;

    function void getClockStatus(input int index, output bit [31:0] clockStatus);
    begin
        if ( index < 0 )
        begin
            clockStatus = 0;
        end
        else if ( index < SIZE )
        begin
            clockStatus = readyDriver[index] ? 32'h1 : 32'h0;
        end
        else
        begin
            clockStatus = 32'h1;
        end
    end
    endfunction

    import "DPI-C" context function void finalDpi();

    final
    begin
        finalDpi();
    end

    // RTL Clock Support
    bit advanceTime;
    bit tickClk;
    
    initial begin
        advanceTime = 1;
    end
    
    export "DPI-C" task toggleTickClock;
    task toggleTickClock();
	tickClk = !tickClk;
    endtask
    
    export "DPI-C" task runTickClockCycles;
    task runTickClockCycles(input bit [63:0] cycles);
    begin
	advanceTime = 1;
	repeat(cycles) @(tickClk);
	advanceTime = 0;
    end
    endtask
    
    export "DPI-C" task runTickClock;
    task runTickClock(input bit [63:0] delay);
    begin
	advanceTime = 1;
	#(delay);
	advanceTime = 0;
    end
    endtask

    export "DPI-C" task runTickClockForEver;
    task runTickClockForEver();
	advanceTime = 1;
    endtask
    
    export "DPI-C" task stopTickClock;
    task stopTickClock();
	advanceTime = 0;
    endtask
    
    export "DPI-C" task startTickClock;
    task startTickClock();
	advanceTime = 1;
    endtask

    bit [63:0] tickClkCount;
    export "DPI-C" function getTickClockCount;
    function void getTickClockCount(output bit [63:0] tickClockCount);
	tickClockCount = tickClkCount;
    endfunction

    initial tickClkCount = 64'h0;

    always @(posedge tickClk)
    begin
	tickClkCount = tickClkCount + 1;
    end

    export "DPI-C" function getTickClockStatus;
    function void getTickClockStatus(output bit [31:0] clockStatus);
    begin
	if (advanceTime) begin
	    clockStatus = 32'h1;
	end
	else begin
	    clockStatus = 32'h0;
	end
    end
    endfunction

endmodule
