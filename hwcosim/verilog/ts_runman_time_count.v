(* hwcosim_2proc_model=1 *)
module ts_runman_time_count #(parameter P = 24, TIME_COUNT_RES = 64) (
  input                             sys_pclk,
  input                             sys_pclk_init,
  input                             ts_prt_g_en,
  input      [P-1:0]                ts_prt_g_inc,
  output reg [TIME_COUNT_RES-1:0]   reg_ts_counter
);

  initial reg_ts_counter = 0;

  always @(posedge sys_pclk) begin
    if (sys_pclk_init)    reg_ts_counter <= 0;
    else if (ts_prt_g_en) reg_ts_counter <= reg_ts_counter + ts_prt_g_inc;
  end

endmodule
