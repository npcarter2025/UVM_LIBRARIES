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

`ifndef _vmm_ral_notifier_rtl_
`define _vmm_ral_notifier_rtl_

module vmm_ral_notifier_rtl(clk, rstn, sel, wen, rd, wr);
   input sel, wen;
   input clk, rstn;
   output rd, wr;

reg rd, wr;

always @(posedge clk or negedge rstn)
  begin
   if (!rstn) begin
      rd <= 0;
      wr <= 0;
   end
   else begin
      rd <= sel & ~wen;
      wr <= sel & wen;
   end
  end

endmodule

`endif
