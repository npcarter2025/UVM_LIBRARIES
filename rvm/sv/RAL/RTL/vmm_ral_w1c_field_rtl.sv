//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//

`ifndef _vmm_ral_w1c_field_rtl_
`define _vmm_ral_w1c_field_rtl_

module vmm_ral_w1c_field_rtl(
        clk, rstn, fld_out,
        hst_wdat, hst_sel, hst_wen,
        fld_in, fld_wen);

parameter width = 1;
parameter reset = 0;

input              clk, rstn;
output [width-1:0] fld_out;
input  [width-1:0] hst_wdat;
input              hst_sel;
input              hst_wen;
input  [width-1:0] fld_in;
input              fld_wen;

reg [width-1:0] fld_out;

always @(posedge clk or negedge rstn)
  begin
   if (!rstn) begin
      fld_out <= reset;
   end
   else begin
      case ({hst_sel, hst_wen, fld_wen})
      3'b111: fld_out <= (fld_out & ~hst_wdat) | fld_in;
      3'b110: fld_out <= fld_out & ~hst_wdat;
`ifdef _vmm_ral_allow_hw_write_in_parallel
      3'b101: fld_out <= fld_out | fld_in;
      3'b011: fld_out <= fld_out | fld_in; 
`endif
      3'b001: fld_out <= fld_out | fld_in;
      endcase
   end
  end

endmodule

`endif
