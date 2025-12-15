(* sem_model *)
module zebutop();

localparam SIZE = 16;

wire uclock;
wire ureset;
wire [SIZE - 1 : 0] cclock;
wire creset;
wire cresetn;
wire [SIZE - 1 : 0] cclockEnabled;
wire [SIZE - 1 : 0] cclockNegEdgeEnabled;
// This signal is accessed at runtime in RTL Clock flow inside serviceLoopForZebuNewSem
wire [SIZE - 1 : 0] readyForCclock;
wire [SIZE - 1 : 0] readyForCclockNegEdge;

// This flag is accessed at runtime in RTL Clock flow inside serviceLoopForZebuNewSem
bit advanceTime;
assign advanceTime = zebutop.zceiSimuControl.advanceTime;

// This flag is set to 1 at runtime, if ZEBU_RTL_CLOCK is not enabled at compile
// time, inside serviceLoopForZebuNewSem
bit zceiClockFlow = 0;

zceiClockLogic #(.SIZE(SIZE)) zceiClockLogic(
                                                .uclock(uclock),
                                                .ureset(ureset),
                                                .cclock(cclock),
                                                .creset(creset),
                                                .cresetn(cresetn),
                                                .cclockEnabled(cclockEnabled),
                                                .cclockNegEdgeEnabled(cclockNegEdgeEnabled),
                                                .readyForCclock(readyForCclock),
                                                .readyForCclockNegEdge(readyForCclockNegEdge)
                                            );
zceiSimuControl zceiSimuControl();


export "DPI-C" function printActiveXtors;
function void printActiveXtors();
begin
end
endfunction
endmodule
