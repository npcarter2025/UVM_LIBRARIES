(* sem_model *)
module zceiClockLogic #(
        parameter SIZE = 16
            )(
        output wire uclock,
        output reg ureset = 1,
        output reg [SIZE-1:0] cclock,
        output reg creset,
        output reg cresetn,
        output [SIZE-1:0] cclockEnabled,
        output [SIZE-1:0] cclockNegEdgeEnabled,
        input [SIZE-1:0] readyForCclock,
        input [SIZE-1:0] readyForCclockNegEdge
            );

bit [SIZE-1:0] mySchedBits [SIZE];
bit [SIZE-1:0] globalSchedBits;

wand [SIZE-1:0] readyForCclock;
wand [SIZE-1:0] readyForCclockNegEdge;

assign readyForCclock = {SIZE{1'b1}};
assign readyForCclockNegEdge = {SIZE{1'b1}};

reg UClock;
assign uclock = UClock;
initial
begin
    UClock <= 0;
    // At time 0, this gets unblocked through vcs runtime library
    @(zebutop.zceiClockFlow);
    forever #5 UClock <= !UClock;
end

// For RTL Clock flow
export "DPI-C" task toggleUClock;
task toggleUClock();
        UClock = !UClock;
endtask

import "DPI-C" function void getClockCalculation(output bit [31:0] groupClockEnables [SIZE], output bit [31:0] currEdgeIndex [SIZE][SIZE], output bit [31:0] numEdges [SIZE][SIZE], output bit [31:0] delayMatrix [SIZE] [SIZE] [SIZE], output bit [63:0] upcomingDelays [SIZE] [SIZE * 4] , output bit [31:0] initClock, output bit [31:0] uresetDelay, output bit [31:0] resetInactiveDelay, output bit [31:0] resetActiveDelay, output bit [31:0] resetDelayClockIndex);

bit [31:0] groupClockEnables[SIZE];
bit [31:0] currEdgeIndex [SIZE] [SIZE];
bit [31:0] numEdges [SIZE] [SIZE];
bit [31:0] delayMatrix [SIZE] [SIZE] [SIZE];
bit [63:0] upcomingDelays [SIZE] [SIZE * 4] ;
bit [31:0] uresetDelay;
bit [31:0] resetInactiveDelay;
bit [31:0] resetActiveDelay;
bit [31:0] resetDelayClockIndex;


initial
begin
    creset <= 1;
    cresetn <= 0;
    repeat(1) @(posedge uclock);
    creset <= 0;
    cresetn <= 1;
    repeat(resetInactiveDelay) @(posedge uclock);
    creset <= 1;
    cresetn <= 0;
    repeat(resetActiveDelay) @(posedge cclock[resetDelayClockIndex]);
    creset <= 0;
    cresetn <= 1;
end

initial
begin
ureset <= 1;
repeat(2) @(posedge uclock); 
repeat(uresetDelay) @(posedge uclock);
ureset <= 0;
end

function int getGroupClockEnablesForClock(input int index);
begin
    int g;
    int enables;
    enables = 1 << index;
    for(g = 0; g < SIZE; g++)
    begin
        if(groupClockEnables[g][index])
        begin
            enables =  groupClockEnables[g];
        end
    end
    return enables;
end
endfunction

function bit [SIZE-1:0] getSchedBits(input int g);
begin
    bit [SIZE-1:0] changedBits;
    bit [31:0] decrementVal;
    integer i,j ;
    changedBits = {SIZE{1'b0}};
    decrementVal = upcomingDelays[g][0][63:32];
    for(i= 0 ; i < SIZE; i = i + 1)
    begin
        if(upcomingDelays[g][i][63:32] != 32'hffffffff)
        begin
            upcomingDelays[g][i][63:32] -= decrementVal;
        end
    end
    while(upcomingDelays[g][0][63:32] == 0)
    begin

        bit [31:0] index;
        index = upcomingDelays[g][0][31:0];
        changedBits = changedBits | ( 32'h1 << index);
        upcomingDelays[g][0][63:32] = delayMatrix[g][index][currEdgeIndex[g][index]];
        currEdgeIndex[g][index] += 1;
        currEdgeIndex[g][index] %= numEdges[g][index];

        index = 0;
        while(upcomingDelays[g][index][63:32] != 32'hffffffff)
        begin
            bit [31:0] minIndex;
            minIndex = ((index + 1) << 1) - 1;
            if(upcomingDelays[g][minIndex+1] < upcomingDelays[g][minIndex])
            begin
                minIndex += 1;
            end
            if(upcomingDelays[g][minIndex] < upcomingDelays[g][index])
            begin
                upcomingDelays[g][minIndex] ^= upcomingDelays[g][index];
                upcomingDelays[g][index] ^= upcomingDelays[g][minIndex];
                upcomingDelays[g][minIndex] ^= upcomingDelays[g][index];
                index = minIndex;
            end
            else
            begin
                break;
            end
        end

    end
    getSchedBits = changedBits;
end
endfunction


initial
begin
    int g;
    getClockCalculation(groupClockEnables, currEdgeIndex, numEdges, delayMatrix, upcomingDelays, cclock, uresetDelay, resetInactiveDelay, resetActiveDelay, resetDelayClockIndex);
    @(zebutop.zceiClockFlow);
    globalSchedBits = 0;
    for(g = 0; g < SIZE; g++)
    begin
        if(groupClockEnables[g] != 0)
        begin
            mySchedBits[g] = getSchedBits(g);
        end
        globalSchedBits |= groupClockEnables[g] & mySchedBits[g];
    end
    repeat(2) @(posedge uclock);
    repeat(16) @(posedge uclock);
    forever
    begin
        @(posedge uclock);
        #0;
        for(g = 0; g < SIZE; g++)
        begin
            if((groupClockEnables[g] != 0) && ((( ((~cclock & readyForCclock) | (cclock & readyForCclockNegEdge)) & groupClockEnables[g]) & mySchedBits[g]) == mySchedBits[g]))
            begin
                integer i ;
                for(i = 0; i < SIZE; i = i + 1)
                begin
                    if(mySchedBits[g][i])
                    begin
                        begin
                        cclock[i] = ~cclock[i];
                        end
                    end
                end
                mySchedBits[g] = getSchedBits(g);
            end
        end
        globalSchedBits = 0;
        for(g = 0; g < SIZE; g++)
        begin
            globalSchedBits |= groupClockEnables[g] & mySchedBits[g];
        end
    end
end

reg [SIZE-1:0] cclockEnabled_1;
reg [SIZE-1:0] cclockNegEnabled_1;

always @(*)
begin
    int g;

    if(zebutop.zceiClockFlow)
    begin
        cclockEnabled_1 = 16'b0;
        cclockNegEnabled_1 = 16'b0;
        for(g = 0; g < SIZE; g++)
        begin
            if((((~cclock & readyForCclock) | (cclock & readyForCclockNegEdge)) & groupClockEnables[g] & mySchedBits[g]) == mySchedBits[g])
            begin
                cclockEnabled_1 |= ~cclock & readyForCclock & groupClockEnables[g] & mySchedBits[g];
                cclockNegEnabled_1 |= cclock & readyForCclockNegEdge & groupClockEnables[g] & mySchedBits[g];
            end
        end    
    end
    else
    begin
        cclockEnabled_1 = readyForCclock;
        cclockNegEnabled_1 = readyForCclockNegEdge;
    end
end

assign cclockEnabled = cclockEnabled_1;
assign cclockNegEdgeEnabled = cclockNegEnabled_1;

endmodule
