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

`ifndef _vmm_ral_host_itf_
`define _vmm_ral_host_itf_

`ifndef VMM_RAL_ADDR_WIDTH
`define VMM_RAL_ADDR_WIDTH 64
`endif
`ifndef VMM_RAL_ADDR_BYTES
`define VMM_RAL_ADDR_BYTES 8
`endif
`ifndef VMM_RAL_DATA_WIDTH
`define VMM_RAL_DATA_WIDTH 64
`endif

interface vmm_ral_host_itf(input bit clk,
                           input bit rstn);
logic [`VMM_RAL_ADDR_WIDTH-1:0] adr;
logic [`VMM_RAL_ADDR_BYTES-1:0] sel;
logic [`VMM_RAL_DATA_WIDTH-1:0] rdat;
logic [`VMM_RAL_DATA_WIDTH-1:0] wdat;
logic                           wen;
logic                           ack;

modport master(input  clk, rstn,
               output adr, sel, wdat, wen,
               input  rdat, ack);
modport slave(input  clk, rstn,
              input  adr, sel, wdat, wen,
              output rdat, ack);

endinterface

`endif
