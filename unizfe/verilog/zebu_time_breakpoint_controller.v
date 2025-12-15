(* zebu_model *)
module zebu_time_breakpoint_controller();

  wire en;
  wire uclock, ureset;
  wire global_en;
  reg stopClocks;
  reg stopClocks_sampled;

  zebu_bb_breakpoint_is_reached is_bb_reached (
            .en (en)
  );

  rtlClockControl rtl_clock_syn_clock_control(
    .uclock                         (uclock),
    .ureset                         (ureset),
    .readyForCclock                 (!stopClocks),
    .cclockEnabled                  (global_en)
  );

  reg msgOut;
  reg hw_tx_rdy;
  reg hw_rx_rdy;
  reg hw_rx_rdy_sampled;
  reg en_sampled;
  initial begin
      msgOut <= 1'b0;
      hw_tx_rdy <= 1'b0;
      hw_rx_rdy_sampled <= 1'b0;
      en_sampled <= 1'b0;
      stopClocks_sampled <= 1'b0;
  end

  wire sw_rx_rdy;
  zceiMessageOutPort #(1) zmsg_out(
    .receiveReady(sw_rx_rdy),
    .transmitReady(hw_tx_rdy),
    .message(msgOut)
  );   

  reg msgIn;
  wire sw_tx_rdy;
  zceiMessageInPort #(1) zmsg_in(
    .receiveReady(hw_rx_rdy_sampled),
    .transmitReady(sw_tx_rdy),
    .message(msgIn)
  );

  reg reportingDoneReset;
  reg reportingDoneReset_sampled;
  always @(*) begin
    hw_rx_rdy <= 1'b1;
    reportingDoneReset <= 1'b0;
    if (sw_tx_rdy) begin
      // new message came in
      reportingDoneReset <= 1'b1;
    end
  end

  always @(posedge uclock) begin
    en_sampled <= en;
    if (reportingDoneReset && reportingDoneReset_sampled) begin
      // if this signal has been high for 1 uclock, then we can reset it
      reportingDoneReset_sampled <= 1'b0;
    end
    else begin
      reportingDoneReset_sampled <= reportingDoneReset;
    end
    hw_rx_rdy_sampled <= hw_rx_rdy;
    stopClocks_sampled <= stopClocks;
  end


  always @(*) begin
    hw_tx_rdy <= 1'b0;

    stopClocks <= stopClocks_sampled;

    // sw_rx_rdy is high confirms that hw msg has been read
    if (sw_rx_rdy) begin
       hw_tx_rdy <= 1'b0;
    end

      if (en_sampled) begin
        // send message to sw that breakpoint is reached
        // also stop the clocks
        hw_tx_rdy <= 1'b1;
        msgOut <= ~msgOut;
        stopClocks <= 1'b1;
      end
      if (reportingDoneReset_sampled) begin
        // restart the clocks
        // be prepared with a new breakpoint here or have disabled the
        // rtl_breakpoint_en signal to allow the free run
        stopClocks <= 1'b0;
      end

    
  end
endmodule
