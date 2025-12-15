(* zebu_zcei_xtor *)
module ts_runman_wrapper(
                         input clock_stopped_at_init
                         );

   wire [15:0]                 rdy_w;
   bit [15:0]                  ce_w;
   bit [15:0]                  cne_w;
   wire [15:0]                 rdy_neg_w;
   wire                        pclk_rdy_out;
  
ts_runman #(16, 24) ts_runman(
`ifdef  SEM_ZPRD
                              .in_pclk_free(zebutop.clockGenInst.uclock_free),
`else
                              .in_pclk_free(zebutop.clockGenInst.uclock),
`endif                         
                              .in_pclk(zebutop.clockGenInst.uclock),
                              .pclk_ready_out(pclk_rdy_out),
`ifdef  SEM_ZPRD
                              .pclk_ready_in(zebutop.clockGenInst.uclock_rdy),
`else
                              .pclk_ready_in(1'b0),
`endif  
                              .dclk_posedge_ready(rdy_w), 
                              .dclk_negedge_ready(rdy_neg_w),
                              .dclk_posedge_en(ce_w),
                              .dclk_negedge_en(cne_w),
`ifdef  SEM_ZPRD
                              .reset(zebutop.clockGenInst.ureset_free),
`else
                              .reset(zebutop.clockGenInst.ureset),
`endif                     
                              .clock_stopped_at_init(clock_stopped_at_init)
                              );
   
endmodule // ts_runman_wrapper
