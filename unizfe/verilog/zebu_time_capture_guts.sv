// TERMINOLOGY
// gd -> global delay
// dc ->delta cycle counter
// gc -> global composite cycle counter
// composite_clock_enable --> wait for this signal to turn 1 before allowing timestamp to toggle. This allows clock-system start and timecapture start to sync up
// time_capture_enable  --> enable time capture

`define SIXTYFOURBITS 64

(* transactor_cclock_port="zebu_zcei_composite_clk" *)
input zebu_zcei_composite_clk;

`ifdef ZEBU_TIME_CAPTURE_DEBUG
(* zemi3_bufferedport *)
import "DPI-C" function void zebu_sendtime(input bit [`BITSIZE-1:0] gd, input bit [`SIXTYFOURBITS-1:0] composite_cycle); 
`else // !`ifdef ZEBU_TIME_CAPTURE_DEBUG
(* zemi3_bufferedport *)
import "DPI-C" function void zebu_sendtime(input bit [`BITSIZE-1:0] gd); 
`endif // !`ifdef ZEBU_TIME_CAPTURE_DEBUG
   
reg time_capture_enable;
wire [`BITSIZE-1:0] global_delay;
reg [`SIXTYFOURBITS-1:0] composite_cycle;
(* Zemi3UseCurrentValue = 1 *)
wire [`SIXTYFOURBITS-1:0] composite_cycle_tmp;

assign composite_cycle_tmp = composite_cycle;

initial begin
    composite_cycle = 0;
end

always @(posedge zebu_zcei_composite_clk or
         negedge zebu_zcei_composite_clk) begin
    if (time_capture_enable) begin
`ifdef ZEBU_TIME_CAPTURE_DEBUG
	zebu_sendtime(global_delay, composite_cycle);
`else
	zebu_sendtime(global_delay);
`endif       
    end
    composite_cycle <= composite_cycle + 1;
end

reg composite_clock_enable;
initial begin
   while (composite_clock_enable == 0) begin
      (*zemi3_event*);
   end
end
always @(composite_clock_enable) begin
   while (composite_clock_enable == 0) begin
      (*zemi3_event*);
   end   
end   

export "DPI-C" task zebu_control;
task zebu_control(input bit operation, input bit en, output bit [`SIXTYFOURBITS-1:0] gd, output bit [`SIXTYFOURBITS-1:0] gc);
begin
    if (operation == 1'b0) begin
       composite_clock_enable = en;       
       gd = $time;
       gc = composite_cycle_tmp;
    end
    else begin
       time_capture_enable = en;
       gd = $time;
       gc = composite_cycle_tmp;
    end
end
endtask // zebu_control
