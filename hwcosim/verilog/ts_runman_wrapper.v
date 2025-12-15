(* zebu_zcei_xtor, hwcosim_2proc_model=1 *)
module ts_runman_wrapper(
                         input clock_stopped_at_init
                         );

   wire [15:0]                 rdy_w;
   bit [15:0]                  ce_w;
   bit [15:0]                  cne_w;
   wire [15:0]                 rdy_neg_w;
  
ts_runman #(16, 24) ts_runman(
                              .in_pclk_free(zebutop.clockGenInst.uclock),
                              .in_pclk(zebutop.clockGenInst.uclock),
                              .pclk_ready_out(), 
                              .pclk_ready_in(1'b0),
                              .dclk_posedge_ready(rdy_w), 
                              .dclk_negedge_ready(rdy_neg_w),
                              .dclk_posedge_en(ce_w),
                              .dclk_negedge_en(cne_w),
                              .reset(zebutop.clockGenInst.ureset),
                              .clock_stopped_at_init(clock_stopped_at_init)
                              );
   
endmodule // ts_runman_wrapper
