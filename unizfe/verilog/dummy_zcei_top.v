(* zebu_model *)
module dummy_zcei_top();

   localparam SIZE = 32;
   
   wire dummy_clk;
   wire dummy_rst;
   wire dummy_rstn;
   wire [SIZE -1:0] rcv_message;
   wire [SIZE -1:0] tmit_message;
   wire             tmit_tx_rdy;
   wire             tmit_rx_rdy;
   wire             rcv_rx_rdy;
   wire             rcv_tx_rdy;
   wire [63:0]      ts;
   wire [63:0]      ctrl_ts;
     
   wire [15:0] in;
   wire [23:0] in_24;
   wire [31:0] in_32;
   wire [63:0] in_64;
   wire out;
   wire inDis;
   wire load;

   wire [15:0] gd;
   wire [23:0] gd_24;
   wire [31:0] gd_32;
   wire [63:0] gd_64;

   zceiClockPort dummy_clock_port (
                                   .cclock(dummy_clk),
                                   .creset(dummy_rst),
                                   .cresetn(dummy_rstn)
                                 );


   zceiMessageInPort dummy_port_msg_in (
                                        .transmitReady (rcv_tx_rdy),
                                        .receiveReady  (rcv_rx_rdy),
                                        .message       (rcv_message)
                                    );
   
   zceiMessageOutPort dummy_port_msg_out (
                                          .transmitReady (tmit_tx_rdy),
                                          .receiveReady  (tmit_rx_rdy),
                                          .message       (tmit_message)
                                      );
   TimeStampBox dummy_time_stamp (
                                  .timeStamp(ts)
                                  );
   
   ControledTimeStampBox dummy_ctrl_time_stamp (
                                                .timeStamp(ctrl_ts)
                                                );
   // The following dummy instances are needed so that their definitions are
   // not nuked with "-top <design top>" option since SIMXL needs these definitions
   // if the flow is Orion 
   zebu_bb_ts_rtl_clock_16 dummy_trc16 (.ts_g_min(),.ts_g_en(),.ts_l_min(),.ts_l_rdy());
   zebu_bb_ts_rtl_clock dummy_trc (.ts_g_min(),.ts_g_en(),.ts_l_min(),.ts_l_rdy());
   zebu_bb_ts_rtl_clock_32 dummy_trc_32 (.ts_g_min(),.ts_g_en(),.ts_l_min(),.ts_l_rdy());
   zebu_bb_ts_rtl_clock_64 dummy_trc_64 (.ts_g_min(),.ts_g_en(),.ts_l_min(),.ts_l_rdy());

   zebu_bb_gdelay_16 dummy_gd16 (.out(gd));
   zebu_bb_gdelay dummy_gd (.out(gd_24));
   zebu_bb_gdelay_32 dummy_gd_32 (.out(gd_32));
   zebu_bb_gdelay_64 dummy_gd_64 (.out(gd_64));

   zebu_bb_delay_16 dummy_d16 (.in(in), .clk(dummy_clk), .out(out), .inDis(inDis), .load(load));
   zebu_bb_delay dummy_d (.in(in_24), .clk(dummy_clk), .out(out), .inDis(inDis), .load(load));
   zebu_bb_delay_32 dummy_d_32 (.in(in_32), .clk(dummy_clk), .out(out), .inDis(inDis), .load(load));
   zebu_bb_delay_64 dummy_d_64 (.in(in_64), .clk(dummy_clk), .out(out), .inDis(inDis), .load(load));

endmodule // dummy_zcei_top
