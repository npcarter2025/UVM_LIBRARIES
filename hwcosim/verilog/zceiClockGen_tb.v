module zceiClockGen_tb ();

localparam SIZE = 16;
localparam RES = 24;
localparam NB_CONSTR = 16;

wire [SIZE-1:0] cclock;
wire uclock, ureset, dut_dreset, dut_dresetn;
`ifdef SEM_SWT
wire zxlsys_clock, zxlsys_reset, filter_clock, filter_reset, skew_clock, skew_reset, composite_clock, composite_reset;
`endif  
reg[SIZE-1:0] clk_posedge_ready;
reg[SIZE-1:0] clk_negedge_ready;
wire[SIZE-1:0] clk_posedge_en, clk_negedge_en;

zceiClockGen #(
    .SIZE(16), .RES(24), .NB_CONSTR(16))
dut (
    .cclock(cclock),
    `ifdef SEM_SWT
        .zxlsys_clock(zxlsys_clock),
        .zxlsys_reset(zxlsys_reset),
        .filter_clock(filter_clock),
        .filter_reset(filter_reset),
        .skew_clock(skew_clock),
        .skew_reset(skew_reset),
        .composite_clock(composite_clock),
        .composite_reset(composite_reset),
    `endif
    .uclock(uclock),
    .ureset(ureset),
    .dut_dreset(dut_dreset),
    .dut_dresetn(dut_dresetn),
    .clk_posedge_ready(clk_posedge_ready),
    .clk_negedge_ready(clk_negedge_ready),
    .clk_posedge_en(clk_posedge_en),
    .clk_negedge_en(clk_negedge_en)
);


initial begin
    clk_posedge_ready = {SIZE{1'b0}};
    clk_negedge_ready = {SIZE{1'b0}};
    #1000;
    clk_posedge_ready = {SIZE{1'b1}};
    clk_negedge_ready = {SIZE{1'b1}};
    #1450;
    clk_posedge_ready = {SIZE{1'b0}};
    clk_negedge_ready = {SIZE{1'b0}};
    #1000
    clk_posedge_ready = {SIZE{1'b1}};
    clk_negedge_ready = {SIZE{1'b1}};
    #1569
    clk_posedge_ready = {SIZE{1'b0}};
    clk_negedge_ready = {SIZE{1'b0}};
    #1590
    clk_posedge_ready = {SIZE{1'b1}};
    clk_negedge_ready = {SIZE{1'b1}};
    #1351
    clk_posedge_ready = {SIZE{1'b1}};
    clk_negedge_ready = {SIZE{1'b1}};

    $finish;
end

initial begin
    $vcdplusfile("dump.vpd");
    $vcdpluson();
    $vcdplusmemon();
end

endmodule
