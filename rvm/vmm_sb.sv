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

`ifdef VMM_11
// 
// -------------------------------------------------------------
//    Copyright 2004-2008 Synopsys, Inc.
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

`ifndef VMM_SB__SV
`define VMM_SB__SV

`ifndef VMM_SB_DS_IN_STDLIB
`include "vmm.sv"
`else
// If VMM_SB code is supposed to be in vmm package,
// the content of the code should only be parsed when
// vmm package is being parsed(VMM_BEING_PARSED).
`ifndef VMM_BEING_PARSED
`define VMM_SB_SKIP
`endif
`endif

`ifndef VMM_SB_SKIP

// 
// -------------------------------------------------------------
//    Copyright 2004-2008 Synopsys, Inc.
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


`ifndef VMM_SB_VERSION__SV
`define VMM_SB_VERSION__SV

class vmm_sb_version;
   function int major();
      major = 1;
   endfunction: major

   function int minor();
      minor = 4;
   endfunction: minor

   function int patch();
      patch = 2;
   endfunction: patch


   function string vendor();
      vendor = "Synopsys";
   endfunction: vendor

   function void display(string prefix = "");
      $write("%s\n", this.psdisplay(prefix));
   endfunction: display

   function string psdisplay(string prefix = "");
      $sformat(psdisplay, "%sVMM SB Package %0d.%0d.%0d (%s)",
               prefix, this.major(), this.minor(), this.patch(), this.vendor());
   endfunction: psdisplay
endclass: vmm_sb_version


`endif // VMM_SB_VERSION__SV
// 
// -------------------------------------------------------------
//    Copyright 2004-2008 Synopsys, Inc.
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


`ifndef VMM_SB_DS_SV
`define VMM_SB_DS_SV

typedef class vmm_sb_ds_iter;
typedef class vmm_sb_ds_stream_iter;


//
// The packet queues, one for each inp->exp stream pair
//
// (Undocumented)
//
class vmm_sb_ds_pkt_stream;
   vmm_data pkts[$];

   int n_inserted   = 0;
   int n_matched    = 0;
   int n_mismatched = 0;
   int n_dropped    = 0;
   int n_not_found  = 0;
endclass


//
// Packet queues for one expected stream, one per input stream
//
// (Undocumented)
//
class vmm_sb_ds_exp_streams;
   vmm_sb_ds_pkt_stream  pkt_streams[`VMM_AA_INT];
endclass


//
// Top-Level Data-stream scoreboard class
//
typedef class vmm_sb_ds_callbacks;
class vmm_sb_ds;

   /*local*/ vmm_sb_ds_exp_streams Xexp_streamsX[`VMM_AA_INT];
   /*local*/ string                Xinp_stream_descsX[`VMM_AA_INT];
   /*local*/ string                Xexp_stream_descsX[`VMM_AA_INT];
   /*local*/ bit                   Xdefine_stream_calledX = 0;
   /*local*/ bit                   Xparallel_streamsX     = 0;

   local int n_not_found     = 0;
   local bit insert_recursed = 0;

   local vmm_sb_ds_callbacks callbacks[$];

   vmm_log    log;
   vmm_notify notify;

   typedef enum {EITHER, INPUT, EXPECT} kind_e;

   typedef enum {INSERTED = 999_000, EMPTY, MATCHED, MISMATCHED,
                 DROPPED, NOT_FOUND, ORPHANED} notifications_e;

   extern function new(string name);

   extern virtual function int stream_id(vmm_data          pkt,
                                         vmm_sb_ds::kind_e kind = EITHER);

   extern function void define_stream(int               stream_id,
                                      string            descr = "",
                                      vmm_sb_ds::kind_e kind = EITHER);

   extern virtual function bit insert(vmm_data          pkt,
                                      vmm_sb_ds::kind_e kind          = INPUT,
                                      int               exp_stream_id = -1,
                                      int               inp_stream_id = -1);
   extern virtual function bit remove(vmm_data          pkt,
                                      vmm_sb_ds::kind_e kind          = INPUT,
                                      int               exp_stream_id = -1,
                                      int               inp_stream_id = -1);

   extern virtual function bit transform(input  vmm_data in_pkt,
                                         output vmm_data out_pkts[]);

   extern virtual function bit match(vmm_data actual,
                                     vmm_data expected);
   extern virtual function bit quick_compare(vmm_data actual,
                                             vmm_data expected);
   extern virtual function bit compare(vmm_data actual,
                                       vmm_data expected);


   typedef enum {IN_ORDER, WITH_LOSSES, OUT_ORDER} ordering_e;

   extern virtual function vmm_data expect_in_order(vmm_data pkt,
                                                    int      exp_stream_id = -1,
                                                    int      inp_stream_id = -1,
                                                    bit      silent        = 0);
   extern virtual function bit expect_with_losses(input  vmm_data pkt,
                                                  output vmm_data matched,
                                                  output vmm_data lost[],
                                                  input  int      exp_stream_id = -1,
                                                  input  int      inp_stream_id = -1,
                                                  input  bit      silent        = 0);
   extern virtual function vmm_data expect_out_of_order(vmm_data pkt,
                                                        int      exp_stream_id = -1,
                                                        int      inp_stream_id = -1,
                                                        bit      silent        = 0);

   extern virtual function void flush();

   extern function vmm_sb_ds_iter new_sb_iter(int exp_stream_id = -1,
                                              int inp_stream_id = -1);
   extern function vmm_sb_ds_stream_iter new_stream_iter(int exp_stream_id = -1,
                                                         int inp_stream_id = -1);

   extern function void prepend_callback(vmm_sb_ds_callbacks cb);
   extern function void append_callback(vmm_sb_ds_callbacks cb);
   extern function void unregister_callback(vmm_sb_ds_callbacks cb);

   extern function int get_n_inserted(int exp_stream_id = -1,
                                      int inp_stream_id = -1);
   extern function int get_n_pending(int exp_stream_id = -1,
                                     int inp_stream_id = -1);
   extern function int get_n_matched(int exp_stream_id = -1,
                                     int inp_stream_id = -1);
   extern function int get_n_mismatched(int exp_stream_id = -1,
                                        int inp_stream_id = -1);
   extern function int get_n_dropped(int exp_stream_id = -1,
                                     int inp_stream_id = -1);
   extern function int get_n_not_found(int exp_stream_id = -1,
                                       int inp_stream_id = -1);
   extern function int get_n_orphaned(int exp_stream_id = -1,
                                      int inp_stream_id = -1);

   extern virtual function void report(int exp_stream_id = -1,
                                       int inp_stream_id = -1);
   extern virtual function void describe();
   extern virtual function void display(string prefix = "");

endclass


//
// Callback facade class
//
class vmm_sb_ds_callbacks;

   virtual function void pre_insert(input vmm_sb_ds         sb,
                                    input vmm_data          pkt,
                                    input vmm_sb_ds::kind_e kind,
                                    ref   int               exp_stream_id,
                                    ref   int               inp_stream_id,
                                    ref   bit               drop);
   endfunction: pre_insert

   virtual function void post_insert(vmm_sb_ds sb,
                                     vmm_data  pkt,
                                     int       exp_stream_id,
                                     int       inp_stream_id);
   endfunction: post_insert

   virtual function void matched(input vmm_sb_ds sb,
                                 input vmm_data  pkt,
                                 input int       exp_stream_id,
                                 input int       inp_stream_id,
                                 ref   int       count);
   endfunction: matched

   virtual function void mismatched(input vmm_sb_ds sb,
                                    input vmm_data  pkt,
                                    input int       exp_stream_id,
                                    input int       inp_stream_id,
                                    ref   int       count);
   endfunction: mismatched

   virtual function void dropped(input vmm_sb_ds sb,
                                 input vmm_data  pkts[],
                                 input int       exp_stream_id,
                                 input int       inp_stream_id,
                                 ref   int       count);
   endfunction: dropped

   virtual function void not_found(input vmm_sb_ds sb,
                                   input vmm_data  pkt,
                                   input int       exp_stream_id,
                                   input int       inp_stream_id,
                                   ref   int       count);
   endfunction: not_found

   virtual function void orphaned(input vmm_sb_ds sb,
                                  input vmm_data  pkts[],
                                  input int       exp_stream_id,
                                  input int       inp_stream_id,
                                  ref   int       count);
   endfunction: orphaned

endclass


//
// Status descriptor for notifications
//
class vmm_sb_ds_pkts extends vmm_data;
   vmm_data          pkts[];
   vmm_sb_ds::kind_e kind;
   int               inp_stream_id;
   int               exp_stream_id;

   /*local*/ function new(vmm_data          pkt,
                          vmm_sb_ds::kind_e kind,
                          int               exp_stream_id,
                          int               inp_stream_id);
      super.new(null);

      if (pkt != null) begin
         this.pkts = new [1];
         this.pkts[0] = pkt;
      end
      this.kind = kind;
      this.inp_stream_id = inp_stream_id;
      this.exp_stream_id = exp_stream_id;
   endfunction
endclass


//
// Scoreboard iterator
//
class vmm_sb_ds_iter;

   local vmm_sb_ds sb;
   local int       exp_str_id;
   local int       inp_str_id;

   local int                   exp_str_idx;
   local vmm_sb_ds_exp_streams exp_str;
   local int                   pkt_str_idx;
   local vmm_sb_ds_pkt_stream  pkt_str;

   local bit is_valid;

   vmm_sb_ds_stream_iter stream_iter;

   /*local*/ extern function new(vmm_sb_ds sb,
                                 int       exp_stream_id,
                                 int       inp_stream_id);
   
   extern function bit first();
   extern function bit is_ok();
   extern function bit next();
   extern function bit last();
   extern function bit prev();
   extern function int length();
   extern function int pos();

   extern function int inp_stream_id();
   extern function int exp_stream_id();
   extern function string describe();

   extern function int get_n_inserted();
   extern function int get_n_pending();
   extern function int get_n_matched();
   extern function int get_n_mismatched();
   extern function int get_n_dropped();
   extern function int get_n_not_found();
   extern function int get_n_orphaned();

   extern function int incr_n_inserted(int delta);
   extern function int incr_n_pending(int delta);
   extern function int incr_n_matched(int delta);
   extern function int incr_n_mismatched(int delta);
   extern function int incr_n_dropped(int delta);
   extern function int incr_n_not_found(int delta);
   extern function int incr_n_orphaned(int delta);

   extern function vmm_sb_ds_iter copy();
   extern function vmm_sb_ds_stream_iter new_stream_iter();

   extern function int delete();

   extern function void display(string prefix = "");

   /*local*/ extern function vmm_sb_ds_pkt_stream Xget_pkt_streamX();

   extern local function bit next_exp_str();
   extern local function bit next_pkt_str();
   extern local function bit prev_exp_str();
   extern local function bit prev_pkt_str();
endclass: vmm_sb_ds_iter


function vmm_sb_ds::new(string name);
   this.log    = new("Data Stream Scoreboard", name);
   this.notify = new(this.log);

   void'(this.notify.configure(INSERTED,   vmm_notify::ONE_SHOT));
   void'(this.notify.configure(EMPTY,      vmm_notify::ON_OFF));
   void'(this.notify.configure(MATCHED,    vmm_notify::ONE_SHOT));
   void'(this.notify.configure(MISMATCHED, vmm_notify::ONE_SHOT));
   void'(this.notify.configure(DROPPED,    vmm_notify::ONE_SHOT));
   void'(this.notify.configure(NOT_FOUND,  vmm_notify::ONE_SHOT));
   void'(this.notify.configure(ORPHANED,   vmm_notify::ONE_SHOT));

   this.notify.indicate(EMPTY);

   begin
      vmm_opts opts = new;
      if (opts.get_bit("sb_trace", "VMM Scoreboard trace ON")) begin
         this.log.set_verbosity(vmm_log::TRACE_SEV);
      end
      if (opts.get_bit("sb_debug", "VMM Scoreboard debug ON")) begin
         this.log.set_verbosity(vmm_log::DEBUG_SEV);
      end
   end
endfunction: new


function int vmm_sb_ds::stream_id(vmm_data          pkt,
                                  vmm_sb_ds::kind_e kind = EITHER);
   return 0;
endfunction: stream_id


function void vmm_sb_ds::define_stream(int               stream_id,
                                       string            descr = "",
                                       vmm_sb_ds::kind_e kind = EITHER);
   if (stream_id < 0) begin
      `vmm_error(this.log, "vmm_sb_ds::define_stream() called with negative stream_id");
      return;
   end

   case (kind)
     EITHER: begin
        if (this.Xdefine_stream_calledX && !this.Xparallel_streamsX) begin
           `vmm_error(this.log, "vmm_sb_ds::define_stream(): Attempting to define a mix of EITHER and INPUT/EXPECT streams");
        end
        else begin
           this.Xinp_stream_descsX[stream_id] = descr;
           this.Xexp_stream_descsX[stream_id] = descr;
           this.Xparallel_streamsX = 1;

           if (!this.Xexp_streamsX.exists(stream_id)) begin
              vmm_sb_ds_exp_streams exp_streams = new();
              vmm_sb_ds_pkt_stream pkt_stream = new();
              this.Xexp_streamsX[stream_id] = exp_streams;
              this.Xexp_streamsX[stream_id].pkt_streams[stream_id] = pkt_stream;
           end
        end
     end

     INPUT: begin
        if (this.Xdefine_stream_calledX && this.Xparallel_streamsX) begin
           `vmm_error(this.log, "vmm_sb_ds::define_stream(): Attempting to define a mix of EITHER and INPUT/EXPECT streams");
        end
        else begin
           int idx;
           this.Xinp_stream_descsX[stream_id] = descr;

           if (this.Xexp_streamsX.first(idx)) begin
              do
                 if (!this.Xexp_streamsX[idx].pkt_streams.exists(stream_id)) begin
                    vmm_sb_ds_pkt_stream pkt_stream = new();
                    this.Xexp_streamsX[idx].pkt_streams[stream_id] = pkt_stream;
                 end
              while (this.Xexp_streamsX.next(idx));
           end
        end
     end

     EXPECT: begin
        if (this.Xdefine_stream_calledX && this.Xparallel_streamsX) begin
           `vmm_error(this.log, "vmm_sb_ds::define_stream(): Attempting to define a mix of EITHER and INPUT/EXPECT streams");
        end
        else begin
           this.Xexp_stream_descsX[stream_id] = descr;

           if (!this.Xexp_streamsX.exists(stream_id)) begin
              int ip_idx;
              vmm_sb_ds_exp_streams exp_streams = new();
              this.Xexp_streamsX[stream_id] = exp_streams;

              this.Xinp_stream_descsX.first(ip_idx);
              do
                 begin
                    vmm_sb_ds_pkt_stream pkt_stream = new();
                    this.Xexp_streamsX[stream_id].pkt_streams[ip_idx] = pkt_stream;
                 end
              while (this.Xinp_stream_descsX.next(ip_idx));
           end
        end
     end
   endcase
   
   this.Xdefine_stream_calledX = 1;
   
endfunction: define_stream


function bit vmm_sb_ds::insert(vmm_data          pkt,
                               vmm_sb_ds::kind_e kind = INPUT,
                               int               exp_stream_id = -1,
                               int               inp_stream_id = -1);
   vmm_sb_ds_exp_streams exp_streams;
   vmm_sb_ds_pkt_stream  pkt_stream;
   bit drop;

   if(pkt == null)
   begin
      `vmm_error(this.log, "Trying to insert null packet to vmm_sb_ds::insert()");
      return 0;
   end

   if (kind == EITHER) begin
      `vmm_error(this.log, "vmm_sb_ds::insert() called with EITHER packet kind");
      return 0;
   end

   drop = 0;
   `vmm_callback(vmm_sb_ds_callbacks,
                 pre_insert(this, pkt, kind,
                            exp_stream_id, inp_stream_id, drop));
   if (drop) return 1;

   if (inp_stream_id < 0) begin
      inp_stream_id = this.stream_id(pkt, INPUT);
   end
   if (this.Xdefine_stream_calledX) begin
      if (!Xinp_stream_descsX.exists(inp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::insert() called with undefined input stream #%0d",
                                        inp_stream_id));
         return 0;
      end
   end

   if (kind == INPUT) begin
      vmm_data out_pkts[];
      
      `vmm_debug(this.log, $psprintf("Inserting INPUT packet in stream #%0d",
                                     inp_stream_id));
      `vmm_verbose(this.log, pkt.psdisplay("   "));

      void'(this.transform(pkt, out_pkts));
      this.insert_recursed = 1;
      foreach (out_pkts[i])  begin
         void'(this.insert(out_pkts[i], EXPECT, exp_stream_id, inp_stream_id));
      end
      this.insert_recursed = 0;

      begin
         vmm_sb_ds_pkts status = new(null, EXPECT, exp_stream_id, inp_stream_id);
         status.pkts = new [out_pkts.size()] (out_pkts);
         this.notify.indicate(INSERTED, status);
      end

      return 1;
   end

   // Must be an EXPECT packet
   if (exp_stream_id < 0) begin
      exp_stream_id = this.stream_id(pkt, EXPECT);
   end
   
   if (this.Xdefine_stream_calledX) begin
      if (!Xexp_stream_descsX.exists(exp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::insert() called with undefined expected stream #%0d",
                                        exp_stream_id));
         return 0;
      end
   end
   
   `vmm_debug(this.log, $psprintf("Inserting EXPECT packet in stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, pkt.psdisplay("   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      exp_streams = new();
      this.Xexp_streamsX[exp_stream_id] = exp_streams;
   end
   else 
      exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      pkt_stream = new();
      exp_streams.pkt_streams[inp_stream_id] = pkt_stream;
   end
   else 
      pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   pkt_stream.pkts.push_back(pkt);
   this.notify.reset(EMPTY);

   pkt_stream.n_inserted++;
   if (!this.insert_recursed) begin
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      this.notify.indicate(INSERTED, status);
   end
   `vmm_callback(vmm_sb_ds_callbacks,
                 post_insert(this, pkt, exp_stream_id, inp_stream_id));

   return 1;
endfunction: insert


function bit vmm_sb_ds::remove(vmm_data          pkt,
                               vmm_sb_ds::kind_e kind = INPUT,
                               int               exp_stream_id = -1,
                               int               inp_stream_id = -1);

   vmm_sb_ds_exp_streams exp_streams;
   vmm_sb_ds_pkt_stream  pkt_stream;

   if (kind == EITHER) begin
      `vmm_error(this.log, "vmm_sb_ds::remove() called with EITHER packet kind");
      return 0;
   end

   if (inp_stream_id < 0) begin
      inp_stream_id = this.stream_id(pkt, INPUT);
   end
   if (this.Xdefine_stream_calledX) begin
      if (!Xinp_stream_descsX.exists(inp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::remove() called with undefined input stream #%0d",
                                        inp_stream_id));
         return 0;
      end
   end

   if (kind == INPUT) begin
      vmm_data out_pkts[];
      bit      rc = 1;
      
      `vmm_trace(this.log, $psprintf("Deleting INPUT packet from stream #%0d",
                                     inp_stream_id));
      `vmm_verbose(this.log, pkt.psdisplay("   "));

      void'(this.transform(pkt, out_pkts));
      foreach (out_pkts[i])  begin
         rc |= this.remove(out_pkts[i], EXPECT, exp_stream_id, inp_stream_id);
      end

      return rc;
   end

   // Must be an EXPECT packet
   if (exp_stream_id < 0) begin
      exp_stream_id = this.stream_id(pkt, EXPECT);
   end
   
   if (this.Xdefine_stream_calledX) begin
      if (!Xexp_stream_descsX.exists(exp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::remove() called with undefined expected stream #%0d",
                                        exp_stream_id));
         return 0;
      end
   end
   
   `vmm_trace(this.log, $psprintf("Deleting EXPECT packet from stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, pkt.psdisplay("   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      `vmm_error(this.log, $psprintf("vmm_sb_ds::remove(): Cannot find packet to remove: expected stream #%0d does not exist",
                                     exp_stream_id));
      return 0;
   end
   exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      `vmm_error(this.log, $psprintf("vmm_sb_ds::remove(): Cannot find packet to remove: stream #%0d->#%0d does not exist.",
                                     inp_stream_id, exp_stream_id));
      return 0;
   end
   pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   foreach (pkt_stream.pkts[i]) begin
      if (this.compare(pkt, pkt_stream.pkts[i])) begin
         pkt_stream.pkts.delete(i);
         if (pkt_stream.pkts.size() == 0) begin
            // The entire scoreboard might be empty!
            if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
         end
         return 1;
      end
   end

   `vmm_error(this.log, "vmm_sb_ds::remove(): Cannot find packet to remove");

   return 0;
endfunction: remove


function bit vmm_sb_ds::transform(input  vmm_data in_pkt,
                                  output vmm_data out_pkts[]);
   out_pkts    = new [1];
   out_pkts[0] = in_pkt;
   
   return 1;
endfunction: transform


function bit vmm_sb_ds::match(vmm_data actual,
                              vmm_data expected);
   return this.quick_compare(actual, expected);
endfunction: match


function bit vmm_sb_ds::quick_compare(vmm_data actual,
                                      vmm_data expected);
   return 1;
endfunction: quick_compare


function bit vmm_sb_ds::compare(vmm_data actual,
                                vmm_data expected);

   string diff;
   if (this.quick_compare(actual, expected)) begin
      return actual.compare(expected, diff);
   end

endfunction: compare


function vmm_data vmm_sb_ds::expect_in_order(vmm_data pkt,
                                             int      exp_stream_id = -1,
                                             int      inp_stream_id = -1,
                                             bit      silent = 0);

   vmm_sb_ds_exp_streams exp_streams;
   vmm_sb_ds_pkt_stream  pkt_stream;
   
   if(pkt == null)
   begin
     `vmm_error(this.log,"Null vmm_data pointer provided to vmm_sb_ds::expect_in_order");
     return null;
   end

   if (exp_stream_id < 0) begin
      exp_stream_id = this.stream_id(pkt, EXPECT);
   end
   if (inp_stream_id < 0) begin
      inp_stream_id = this.stream_id(pkt, INPUT);
   end

   `vmm_debug(this.log, $psprintf("Expecting in-order packet on stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, pkt.psdisplay("   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      // Not found because the output stream does not exist!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                    not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, $psprintf("In-order packet was not found: EXPECT stream #%0d does not exist.", exp_stream_id));
      end
      return null;
   end
   exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      // Not found because the input stream does not exist!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, $psprintf("In-order packet was not found: stream #%0d->#%0d does not exist.", inp_stream_id, exp_stream_id));
      end
      return null;
   end
   pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   if (pkt_stream.pkts.size() == 0) begin
      // Not found because the packet stream is empty!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         pkt_stream.n_not_found += n;
         `vmm_error(this.log, $psprintf("In-order packet was not found: stream %0d->%0d is empty.", inp_stream_id, exp_stream_id));
      end
      return null;
   end      

   if (!this.compare(pkt, pkt_stream.pkts[0])) begin
      // Not found because the packet does not match
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         pkt_stream.n_not_found += n;
         `vmm_error(this.log, $psprintf("In-order packet was not expected:\n%s\n%s.", pkt.psdisplay("   Actual: "), pkt_stream.pkts[0].psdisplay("   Expect: ")));
      end

      // Remove the packet
      void'(pkt_stream.pkts.pop_front());
      if (pkt_stream.pkts.size() == 0) begin
         // The entire scoreboard might be empty!
         if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
      end

      return null;
   end      

   // Found!
   begin
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(MATCHED, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       matched(this, pkt, exp_stream_id, inp_stream_id, n));
      if (!silent) pkt_stream.n_matched += n;
   end

   pkt = pkt_stream.pkts.pop_front();
   if (pkt_stream.pkts.size() == 0) begin
      // The entire scoreboard might be empty!
      if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
   end

   return pkt;

endfunction: expect_in_order


function bit vmm_sb_ds::expect_with_losses(input  vmm_data pkt,
                                           output vmm_data matched,
                                           output vmm_data lost[],
                                           input  int      exp_stream_id = -1,
                                           input  int      inp_stream_id = -1,
                                           input  bit      silent = 0);

   vmm_sb_ds_exp_streams exp_streams;
   vmm_sb_ds_pkt_stream  pkt_stream;
   int                   match_idx;

   if(pkt == null)
   begin
     `vmm_error(this.log,"Null vmm_data pointer provided to vmm_sb_ds::expect_with_losses");
     return 0;
   end

   matched = null;
   lost = new [0];

   if (inp_stream_id < 0) begin
      inp_stream_id = this.stream_id(pkt, INPUT);
   end
   if (exp_stream_id < 0) begin
      exp_stream_id = this.stream_id(pkt, EXPECT);
   end

   `vmm_debug(this.log, $psprintf("Looking for packet on stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, pkt.psdisplay("   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      // Not found because the output stream does not exist!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, $psprintf("With-loss packet was not found: EXPECT stream #%0d does not exist.", exp_stream_id));
      end
      return 0;
   end
   exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      // Not found because the input stream does not exist!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, $psprintf("With-loss packet was not found: Stream #%0d->%0d does not exist.", inp_stream_id, exp_stream_id));
      end
      return 0;
   end
   pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   if (pkt_stream.pkts.size() == 0) begin
      // Not found because the packet stream is empty!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         pkt_stream.n_not_found += n;
         `vmm_error(this.log, $psprintf("With-loss packet was not found: Stream #%0d->%0d is empty.", inp_stream_id, exp_stream_id));
      end
      return 0;
   end      

   foreach (pkt_stream.pkts[i]) begin
      if (this.match(pkt, pkt_stream.pkts[i])) begin
         // We have a match!
         matched = pkt_stream.pkts[i];
         match_idx = i;
         break;
      end
   end
   if (matched == null) begin
      // Not found because no packet matched
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, {"With-loss packet was not matched:\n",
                               pkt.psdisplay("   ")});
      end
      return 0;
   end


   // Everything between the matching packet and the head
   // of the packet stream is assumed to have been lost
   if (match_idx > 0) begin
      lost = new [match_idx];
      foreach (lost[i]) begin
         lost[i] = pkt_stream.pkts[i];
      end

      begin
         vmm_sb_ds_pkts status = new(null, EXPECT, exp_stream_id, inp_stream_id);
         int n = lost.size();

         status.pkts = new [lost.size()] (lost);
         this.notify.indicate(DROPPED, status);
         `vmm_callback(vmm_sb_ds_callbacks,
                          dropped(this, status.pkts, exp_stream_id, inp_stream_id, n));
         if (!silent) pkt_stream.n_dropped += n;
      end
   end
   repeat (match_idx + 1) void'(pkt_stream.pkts.pop_front());
   if (pkt_stream.pkts.size() == 0) begin
      // The entire scoreboard might be empty!
      if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
   end

   if (!this.compare(pkt, matched)) begin
      // Mis-match!

       `vmm_trace(this.log, $psprintf("packet mismatched expected packet in stream #%0d->#%0d\n%s\n%s",
                                  inp_stream_id, exp_stream_id,
                                  pkt.psdisplay("   Actual:"),
                                  matched.psdisplay("   Msmtch:")));

      begin
         vmm_sb_ds_pkts status = new(null, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;

         status.pkts = new [2];
         status.pkts[0] = pkt;
         status.pkts[1] = matched;

         this.notify.indicate(MISMATCHED, status);
         `vmm_callback(vmm_sb_ds_callbacks,
                          mismatched(this, pkt, exp_stream_id, inp_stream_id, n));
         if (!silent) pkt_stream.n_mismatched += n;
      end

      if (!silent) begin
         `vmm_error(this.log, $psprintf("With-loss packet was not found"));
      end
      return 0;
   end

   begin
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(MATCHED, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       matched(this, pkt, exp_stream_id, inp_stream_id, n));
      if (!silent) pkt_stream.n_matched += n;
   end

   return 1;
endfunction: expect_with_losses


function vmm_data vmm_sb_ds::expect_out_of_order(vmm_data pkt,
                                                 int      exp_stream_id = -1,
                                                 int      inp_stream_id = -1,
                                                 bit      silent = 0);
   vmm_sb_ds_exp_streams exp_streams;
   vmm_sb_ds_pkt_stream  pkt_stream;
   int                   match_idx;

   if(pkt == null)
   begin
     `vmm_error(this.log,"Null vmm_data pointer provided to vmm_sb_ds::expect_out_of_order");
     return null;
   end

   if (inp_stream_id < 0) begin
      inp_stream_id = this.stream_id(pkt, INPUT);
   end
   if (exp_stream_id < 0) begin
      exp_stream_id = this.stream_id(pkt, EXPECT);
   end

   `vmm_debug(this.log, $psprintf("Looking for out-of-order packet on stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, pkt.psdisplay("   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      // Not found because the output stream does not exist!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, $psprintf("Out-of-order packet was not found: EXPECT stream #%0d does not exist.", exp_stream_id));
      end
      return null;
   end
   exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      // Not found because the input stream does not exist!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, $psprintf("Out-of-order packet was not found: stream %0d->%0d does not exist.", inp_stream_id, exp_stream_id));
      end
      return null;
   end
   pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   if (pkt_stream.pkts.size() == 0) begin
      // Not found because the packet stream is empty!
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         pkt_stream.n_not_found += n;
         `vmm_error(this.log, $psprintf("Out-of-order packet was not found: stream %0d->%0d is empty.", inp_stream_id, exp_stream_id));
      end
      return null;
   end      

   foreach (pkt_stream.pkts[i]) begin
      if (this.compare(pkt, pkt_stream.pkts[i])) begin
         // We have a match!
         begin
            vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
            int n = 1;

            this.notify.indicate(MATCHED, status);
            `vmm_callback(vmm_sb_ds_callbacks,
                             matched(this, pkt, exp_stream_id, inp_stream_id, n));
            if (!silent) pkt_stream.n_matched += n;
         end

         pkt = pkt_stream.pkts[i];
         pkt_stream.pkts.delete(i);
         if (pkt_stream.pkts.size() == 0) begin
            // The entire scoreboard might be empty!
            if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
         end
         return pkt;
      end
   end

   begin
      vmm_sb_ds_pkts status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                       not_found(this, pkt, exp_stream_id, inp_stream_id, n));
      if (!silent) pkt_stream.n_not_found += n;
   end

   if (!silent) begin
      `vmm_error(this.log, "Out-of-order packet was not found");
   end
   return null;
endfunction: expect_out_of_order


function void vmm_sb_ds::flush();
   this.Xinp_stream_descsX.delete();
   this.Xexp_stream_descsX.delete();
   this.Xexp_streamsX.delete();
   this.Xdefine_stream_calledX = 0;

   this.n_not_found = 0;
   this.insert_recursed = 0;

   this.notify.indicate(EMPTY);
endfunction: flush


function vmm_sb_ds_iter vmm_sb_ds::new_sb_iter(int exp_stream_id = -1,
                                               int inp_stream_id = -1);

   vmm_sb_ds_iter iter = new(this, exp_stream_id, inp_stream_id);

   return iter;
endfunction: new_sb_iter

function vmm_sb_ds_stream_iter vmm_sb_ds::new_stream_iter(int exp_stream_id = -1,
                                                          int inp_stream_id = -1);

   vmm_sb_ds_stream_iter iter = new(this, null, exp_stream_id, inp_stream_id);
   return iter;
endfunction: new_stream_iter


function void vmm_sb_ds::prepend_callback(vmm_sb_ds_callbacks cb);
   if (cb == null) begin
      `vmm_error(this.log, "Attempting to prepend a NULL callback extension");
      return;
   end

   foreach(this.callbacks[i]) begin
      if (this.callbacks[i] == cb) begin
         `vmm_warning(this.log, "Callback has already been registered");
         return;
      end
   end
   //Prepend new callback
   this.callbacks.push_front(cb);
endfunction: prepend_callback


function void vmm_sb_ds::append_callback(vmm_sb_ds_callbacks cb);
   if (cb == null) begin
      `vmm_error(this.log, "Attempting to append a NULL callback extension");
      return;
   end

   foreach(this.callbacks[i]) begin
      if (this.callbacks[i] == cb) begin
         `vmm_warning(this.log, "Callback has already been registered");
         return;
      end
   end
   //Append new callback
   this.callbacks.push_back(cb);
endfunction: append_callback


function void vmm_sb_ds::unregister_callback(vmm_sb_ds_callbacks cb);
   foreach(this.callbacks[i]) begin
      if (this.callbacks[i] == cb) begin
         // Unregister it
         this.callbacks.delete(i);
         return;
      end
   end

   `vmm_warning(this.log, "Callback was not registered");
endfunction: unregister_callback


function int vmm_sb_ds::get_n_inserted(int exp_stream_id = -1,
                                       int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter iter;
   iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream pkt_str;
      pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_inserted;
   end

   return n;
endfunction: get_n_inserted


function int vmm_sb_ds::get_n_pending(int exp_stream_id = -1,
                                      int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.pkts.size();
   end

   return n;
endfunction: get_n_pending


function int vmm_sb_ds::get_n_matched(int exp_stream_id = -1,
                                      int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_matched;
   end

   return n;
endfunction: get_n_matched


function int vmm_sb_ds::get_n_mismatched(int exp_stream_id = -1,
                                         int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_mismatched;
   end

   return n;
endfunction: get_n_mismatched


function int vmm_sb_ds::get_n_dropped(int exp_stream_id = -1,
                                      int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_dropped;
   end

   return n;
endfunction: get_n_dropped


function int vmm_sb_ds::get_n_not_found(int exp_stream_id = -1,
                                        int inp_stream_id = -1);
   int n = 0;


   vmm_sb_ds_iter iter = new (this, exp_stream_id, inp_stream_id);

   while (iter.next()) begin
      vmm_sb_ds_pkt_stream pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_not_found;
   end

   if (exp_stream_id < 0 || inp_stream_id < 0) n += this.n_not_found;

   return n;
endfunction: get_n_not_found


function int vmm_sb_ds::get_n_orphaned(int exp_stream_id = -1,
                                       int inp_stream_id = -1);

   vmm_sb_ds_iter iter = new (this, exp_stream_id, inp_stream_id);
   vmm_data pkts[$];
   int n = 0;

   while (iter.next()) begin
      vmm_sb_ds_pkt_stream pkt_stream = iter.Xget_pkt_streamX();

      // Not yet supported in SP1
      // pkts = '{pkts, pkt_stream.pkts};
      foreach (pkt_stream.pkts[i]) pkts.push_back(pkt_stream.pkts[i]);
   end

   if (pkts.size() > 0) begin
      vmm_sb_ds_pkts status = new(null, EXPECT, -1, -1);

      n = pkts.size();

      status.pkts = new [pkts.size()];
      foreach (pkts[i]) status.pkts[i] = pkts[i];
      this.notify.indicate(ORPHANED, status);
      `vmm_callback(vmm_sb_ds_callbacks,
                    orphaned(this, status.pkts,
                             exp_stream_id, inp_stream_id, n));
   end

   return n;
endfunction: get_n_orphaned


function void vmm_sb_ds::report(int exp_stream_id = -1,
                                int inp_stream_id = -1);
   vmm_sb_ds_iter iter = new (this, exp_stream_id, inp_stream_id);

   string s = this.log.get_instance();
   if (s.len() < 30) s = {s, {(30 - s.len()){" "}}};
   else if (s.len() > 30) s = s.substr(0, 29);
          
   $write("+--------------------------------+------+------+------+------+------+------+\n");
   $write("| %s |%s|%s|%s|%s|%s|%s|\n", s,
          "Insert", "Matchd", "MsMtch", "Droppd", "NotFnd", "Orphan");
   $write("+--------------------------------+------+------+------+------+------+------+\n");

   while (iter.next()) begin
      s = iter.describe();
      if (s.len() < 30) s = {s, {(30 - s.len()){" "}}};
      else if (s.len() > 30) s = s.substr(0, 29);
      $write("| %s | %04d | %04d | %04d | %04d | %04d | %04d |\n", s,
             iter.get_n_inserted(), iter.get_n_matched(),
             iter.get_n_mismatched(), iter.get_n_dropped(),
             iter.get_n_not_found(), iter.get_n_orphaned());
   end
   $write("+--------------------------------+------+------+------+------+------+------+\n");
   $write("|                          TOTAL | %04d | %04d | %04d | %04d | %04d | %04d |\n",
          this.get_n_inserted(exp_stream_id, inp_stream_id),
          this.get_n_matched(exp_stream_id, inp_stream_id),
          this.get_n_mismatched(exp_stream_id, inp_stream_id),
          this.get_n_dropped(exp_stream_id, inp_stream_id),
          this.get_n_not_found(exp_stream_id, inp_stream_id),
          this.get_n_orphaned(exp_stream_id, inp_stream_id));
   $write("+--------------------------------+------+------+------+------+------+------+\n\n");
endfunction: report


function void vmm_sb_ds::describe();
   vmm_sb_ds_iter iter = this.new_sb_iter();

   $write("Streams in Data Stream Scoreboard \"%s\":\n",
          this.log.get_instance());

   while (iter.next()) begin
      $write("   %s\n", iter.describe());
   end
endfunction: describe


function void vmm_sb_ds::display(string prefix = "");
   $write("%sContent of Data Stream Scoreboard \"%s\":\n", prefix, 
          this.log.get_instance());

   if (this.Xparallel_streamsX) begin
      foreach (this.Xexp_streamsX[k]) begin
         vmm_sb_ds_exp_streams exp_str = this.Xexp_streamsX[k];
         vmm_sb_ds_pkt_stream  pkt_str = exp_str.pkt_streams[k];

         if (pkt_str == null) continue;

         $write("%s   Stream #%0d", prefix, k);
         if (this.Xexp_stream_descsX.exists(k)) begin
            $write(" (%s)", this.Xexp_stream_descsX[k]);
         end
         $write(":\n");

         foreach (pkt_str.pkts[i]) begin
            pkt_str.pkts[i].display({prefix, "      "});
         end
      end

      return;
   end

   foreach (this.Xexp_streamsX[k]) begin
      vmm_sb_ds_exp_streams exp_str = this.Xexp_streamsX[k];

      $write("%s   To stream #%0d", prefix, k);
      if (this.Xexp_stream_descsX.exists(k)) begin
         $write(" (%s)", this.Xexp_stream_descsX[k]);
      end
      $write(":\n");
      foreach (exp_str.pkt_streams[j]) begin
         vmm_sb_ds_pkt_stream pkt_str = exp_str.pkt_streams[j];

         $write("%s      From stream #%0d", prefix, j);
         if (this.Xinp_stream_descsX.exists(j)) begin
            $write(" (%s)", this.Xinp_stream_descsX[j]);
         end
         $write(":\n");
         foreach (pkt_str.pkts[i]) begin
            pkt_str.pkts[i].display({prefix, "      "});
         end
      end
   end
endfunction: display


`endif // VMM_SB_DS_SV
// 
// -------------------------------------------------------------
//    Copyright 2004-2008 Synopsys, Inc.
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


function vmm_sb_ds_iter::new(vmm_sb_ds sb,
                             int       exp_stream_id,
                             int       inp_stream_id);
   this.sb         = sb;
   this.inp_str_id = inp_stream_id;
   this.exp_str_id = exp_stream_id;
   this.exp_str    = null;
   this.pkt_str    = null;
   this.is_valid   = 0;
endfunction: new
   

function bit vmm_sb_ds_iter::first();
   this.is_valid   = 0;
   return this.next();
endfunction: first


function bit vmm_sb_ds_iter::is_ok();
   return is_valid;
endfunction: is_ok


function bit vmm_sb_ds_iter::next();
   if (!this.is_valid) begin
      if (!this.next_exp_str()) begin
         // There is no applicable expected stream group
         return 0;
      end
      this.pkt_str = null;
   end

   do begin
      void'(this.next_pkt_str());
      if (this.pkt_str == null) begin
         if (!this.next_exp_str()) begin
            // Looks like we ran out of applicable expected stream groups
            this.is_valid = 0;
            return 0;
         end
      end
   end while (this.pkt_str == null || this.exp_str == null);

   this.is_valid = 1;
   return 1;
endfunction: next


function bit vmm_sb_ds_iter::next_exp_str();
   if (this.exp_str_id >= 0) begin
      // Iterator over a specific stream
      if (this.exp_str != null) begin
         // Looks like the end of the line!
         this.exp_str = null;
         return 0;
      end

      // This is the first iteration - go to specific streams
      if (!this.sb.Xexp_streamsX.exists(this.exp_str_id)) begin
         // Can't go to streams coz expected streams do not exist
         return 0;
      end

      this.exp_str_idx = this.exp_str_id;
      this.exp_str = this.sb.Xexp_streamsX[this.exp_str_id];
      return 1;
   end

   // Iterator over all streams
   if (this.exp_str == null) begin
      // This is the first iteration - go to first set of streams
      if (!this.sb.Xexp_streamsX.first(this.exp_str_idx)) begin
         // There are no expected streams to iterate over
         return 0;
      end
      this.exp_str = this.sb.Xexp_streamsX[this.exp_str_idx];
      return 1;
   end

   // Move on to the next set of streams
   if (!this.sb.Xexp_streamsX.next(this.exp_str_idx)) begin
      // Looks like the end of the line!
      this.exp_str = null;
      return 0;
   end
   this.exp_str = this.sb.Xexp_streamsX[this.exp_str_idx];
   return 1;
endfunction: next_exp_str


function bit vmm_sb_ds_iter::next_pkt_str();

   if (this.exp_str == null) begin
      `vmm_fatal(this.sb.log, "Internal Error: next_inp_str() called with no selected expected streams");
      return 0;
   end

   if (this.inp_str_id >= 0) begin
      // Iterator over a specific stream
      if (this.pkt_str != null) begin
         // Looks like the end of the line!
         this.pkt_str = null;
         return 0;
      end

      // This is the first iteration - go to specific streams
      if (!this.exp_str.pkt_streams.exists(this.inp_str_id)) begin
         // Can't go to stream coz input stream do not exist
         return 0;
      end

      this.pkt_str_idx = this.inp_str_id;
      this.pkt_str = this.exp_str.pkt_streams[this.inp_str_id];
      return 1;
   end

   // Iterator over all streams
   if (this.pkt_str == null) begin
      // This is the first iteration - go to first set of streams
      if (!this.exp_str.pkt_streams.first(this.pkt_str_idx)) begin
         // There are no input streams to iterate over
         return 0;
      end
      this.pkt_str = this.exp_str.pkt_streams[this.pkt_str_idx];
      return 1;
   end

   // Move on to the input stream
   if (!this.exp_str.pkt_streams.next(this.pkt_str_idx)) begin
      // Looks like the end of the line!
      this.pkt_str = null;
      return 0;
   end
   this.pkt_str = this.exp_str.pkt_streams[this.pkt_str_idx];
   return 1;
endfunction: next_pkt_str


function bit vmm_sb_ds_iter::last();
   this.is_valid   = 0;
   return this.prev();
endfunction: last


function bit vmm_sb_ds_iter::prev();
   if (!this.is_valid) begin
      if (!this.prev_exp_str()) begin
         // There is no applicable expected stream group
         return 0;
      end
      this.pkt_str = null;
   end

   do begin
      void'(this.prev_pkt_str());
      if (this.pkt_str == null) begin
         if (!this.prev_exp_str()) begin
            // Looks like we ran out of applicable expected stream groups
            this.is_valid = 0;
            return 0;
         end
      end
   end while (this.pkt_str == null || this.exp_str == null);

   this.is_valid = 1;
   return 1;
endfunction: prev


function bit vmm_sb_ds_iter::prev_exp_str();
   if (this.exp_str_id >= 0) begin
      // Iterator over a specific stream

      if (this.exp_str != null) begin
         // Looks like the end of the line!
         this.exp_str = null;
         return 0;
      end

      // This is the first iteration - go to specific streams
      if (!this.sb.Xexp_streamsX.exists(this.exp_str_id)) begin
         // Can't go to streams coz expected streams do not exist
         return 0;
      end

      this.exp_str = this.sb.Xexp_streamsX[this.exp_str_id];
      return 1;
   end

   // Iterator over all streams
   if (this.exp_str == null) begin
      // This is the first iteration - go to first set of streams
      if (!this.sb.Xexp_streamsX.last(this.exp_str_idx)) begin
         // There are no expected streams to iterate over
         return 0;
      end
      this.exp_str = this.sb.Xexp_streamsX[this.exp_str_idx];
      return 1;
   end

   // Move on to the prev set of streams
   if (!this.sb.Xexp_streamsX.prev(this.exp_str_idx)) begin
      // Looks like the end of the line!
      this.exp_str = null;
      return 0;
   end
   this.exp_str = this.sb.Xexp_streamsX[this.exp_str_idx];
   return 1;
endfunction: prev_exp_str


function bit vmm_sb_ds_iter::prev_pkt_str();

   if (this.exp_str == null) begin
      `vmm_fatal(this.sb.log, "Internal Error: prev_inp_str() called with no selected expected streams");
      return 0;
   end

   if (this.inp_str_id >= 0) begin
      // Iterator over a specific stream

      if (this.pkt_str != null) begin
         // Looks like the end of the line!
         this.pkt_str = null;
         return 0;
      end

      // This is the first iteration - go to specific streams
      if (!this.exp_str.pkt_streams.exists(this.inp_str_id)) begin
         // Can't go to stream coz input stream do not exist
         return 0;
      end

      this.pkt_str = this.exp_str.pkt_streams[this.inp_str_id];
      return 1;
   end

   // Iterator over all streams
   if (this.pkt_str == null) begin
      // This is the first iteration - go to first set of streams
      if (!this.exp_str.pkt_streams.last(this.pkt_str_idx)) begin
         // There are no input streams to iterate over
         return 0;
      end
      this.pkt_str = this.exp_str.pkt_streams[this.pkt_str_idx];
      return 1;
   end

   // Move on to the input stream
   if (!this.exp_str.pkt_streams.prev(this.pkt_str_idx)) begin
      // Looks like the end of the line!
      this.pkt_str = null;
      return 0;
   end
   this.pkt_str = this.exp_str.pkt_streams[this.pkt_str_idx];
   return 1;
endfunction: prev_pkt_str


function int vmm_sb_ds_iter::length();
   int n = 0;

   foreach (this.sb.Xexp_streamsX[i]) begin
      n += this.sb.Xexp_streamsX[i].pkt_streams.num();
   end
   
   return n;
endfunction: length


function int vmm_sb_ds_iter::pos();
   int n = 0;

   if (!this.is_valid) return -1;

   foreach (this.sb.Xexp_streamsX[i]) begin
      if (i == this.exp_str_idx) begin
         vmm_sb_ds_exp_streams exp_str = this.sb.Xexp_streamsX[i];
         foreach (exp_str.pkt_streams[j]) begin
            if (j == this.pkt_str_idx) return n;
            n++;
         end
         
         this.is_valid = 0;
         return -1;
      end
      n += this.sb.Xexp_streamsX[i].pkt_streams.num();
   end

   this.is_valid = 0;
   return -1;
endfunction: pos


function int vmm_sb_ds_iter::inp_stream_id();
   return (this.is_valid) ? this.pkt_str_idx : -1;
endfunction: inp_stream_id


function int vmm_sb_ds_iter::exp_stream_id();
   return (this.is_valid) ? this.exp_str_idx : -1;
endfunction: exp_stream_id


function string vmm_sb_ds_iter::describe();
   bit [1:0] s;

   if (!this.is_valid) begin
      return "Iterator on invalid stream";
   end

   if (this.sb.Xparallel_streamsX) begin
      return this.sb.Xinp_stream_descsX[this.pkt_str_idx];
   end

   s[1] = this.sb.Xinp_stream_descsX.exists(this.pkt_str_idx);
   s[0] = this.sb.Xexp_stream_descsX.exists(this.exp_str_idx);

   case (s)
     2'b00: return $psprintf("Stream #%0d->#%0d", this.pkt_str_idx,
                             this.exp_str_idx);
     2'b10: return this.sb.Xinp_stream_descsX[this.pkt_str_idx];
     2'b01: return this.sb.Xexp_stream_descsX[this.exp_str_idx];
     2'b11: if (this.sb.Xinp_stream_descsX[this.pkt_str_idx] ==
                this.sb.Xexp_stream_descsX[this.exp_str_idx]) begin
               return this.sb.Xexp_stream_descsX[this.exp_str_idx];
            end
            else begin
               return {this.sb.Xinp_stream_descsX[this.pkt_str_idx], "->",
                       this.sb.Xexp_stream_descsX[this.exp_str_idx]};
            end
   endcase       
endfunction: describe


function int vmm_sb_ds_iter::get_n_inserted();
   return this.pkt_str.n_inserted;
endfunction: get_n_inserted


function int vmm_sb_ds_iter::get_n_pending();
   return this.pkt_str.pkts.size();
endfunction: get_n_pending


function int vmm_sb_ds_iter::get_n_matched();
   return this.pkt_str.n_matched;
endfunction: get_n_matched


function int vmm_sb_ds_iter::get_n_mismatched();
   return this.pkt_str.n_mismatched;
endfunction: get_n_mismatched


function int vmm_sb_ds_iter::get_n_dropped();
   return this.pkt_str.n_dropped;
endfunction: get_n_dropped


function int vmm_sb_ds_iter::get_n_not_found();
   return this.pkt_str.n_not_found;
endfunction: get_n_not_found


function int vmm_sb_ds_iter::get_n_orphaned();
   return this.pkt_str.pkts.size();
endfunction: get_n_orphaned


function int vmm_sb_ds_iter::incr_n_inserted(int delta);
   this.pkt_str.n_inserted += delta;
   if (this.pkt_str.n_inserted < 0) this.pkt_str.n_inserted = 0;
   return this.pkt_str.n_inserted;
endfunction

function int vmm_sb_ds_iter::incr_n_pending(int delta);
   return 0;
endfunction

function int vmm_sb_ds_iter::incr_n_matched(int delta);
   this.pkt_str.n_matched += delta;
   if (this.pkt_str.n_matched < 0) this.pkt_str.n_matched = 0;
   return this.pkt_str.n_matched;
endfunction


function int vmm_sb_ds_iter::incr_n_mismatched(int delta);
   this.pkt_str.n_mismatched += delta;
   if (this.pkt_str.n_mismatched < 0) this.pkt_str.n_mismatched = 0;
   return this.pkt_str.n_mismatched;
endfunction


function int vmm_sb_ds_iter::incr_n_dropped(int delta);
   this.pkt_str.n_dropped += delta;
   if (this.pkt_str.n_dropped < 0) this.pkt_str.n_dropped = 0;
   return this.pkt_str.n_dropped;
endfunction


function int vmm_sb_ds_iter::incr_n_not_found(int delta);
   this.pkt_str.n_not_found += delta;
   if (this.pkt_str.n_not_found < 0) this.pkt_str.n_not_found = 0;
   return this.pkt_str.n_not_found;
endfunction

function int vmm_sb_ds_iter::incr_n_orphaned(int delta);
   return 0;
endfunction


function vmm_sb_ds_iter vmm_sb_ds_iter::copy();
   vmm_sb_ds_iter iter = new(this.sb, this.exp_str_id, this.inp_str_id);
   
   iter.exp_str_idx = this.exp_str_idx;
   iter.exp_str     = this.exp_str;
   iter.pkt_str_idx = this.pkt_str_idx;
   iter.pkt_str     = this.pkt_str;
   iter.is_valid    = this.is_valid;
   iter.stream_iter = this.stream_iter.copy();

   return iter;
endfunction: copy


function vmm_sb_ds_stream_iter vmm_sb_ds_iter::new_stream_iter();
   if (!this.is_valid) begin
      `vmm_error(this.sb.log, "Cannot create stream iterator from invalid scoreboard iterator");
      return null;
   end

   return this.sb.new_stream_iter(this.exp_str_idx, this.pkt_str_idx);
endfunction: new_stream_iter


function int vmm_sb_ds_iter::delete();
   int n = 0;
   int exp_idx, pkt_idx;
   vmm_sb_ds_exp_streams exp_str;
   vmm_sb_ds_pkt_stream  pkt_str;

   if (!this.is_valid) return -1;

   n = this.pkt_str.pkts.size();
   exp_idx = this.exp_str_idx;
   exp_str = this.exp_str;
   pkt_idx = this.pkt_str_idx;
   pkt_str = this.pkt_str;
   
   this.next();

`ifdef VCS2006_06
   // Work-around for NYI feature in VCS2006.06
   // but IEEE 1800-2009 compliant
   pkt_str.pkts.delete();
`else
   // Works in VCS2008.03 or later
   // IEEE 1800-2005 compliant
   pkt_str.pkts = {};
`endif
   exp_str.pkt_streams.delete(pkt_idx);
   if (this.sb.Xinp_stream_descsX.exists(pkt_idx)) begin
      this.sb.Xinp_stream_descsX.delete(pkt_idx);
   end

   if (exp_str.pkt_streams.num() == 0) begin
      this.sb.Xexp_streamsX.delete(exp_idx);
      if (this.sb.Xexp_stream_descsX.exists(exp_idx)) begin
         this.sb.Xexp_stream_descsX.delete(exp_idx);
      end
   end

   // The entire scoreboard might be empty!
   if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds::EMPTY);

   return n;
endfunction: delete


function void vmm_sb_ds_iter::display(string prefix = "");
   if (!this.is_valid) begin
      $write("%s** Iterator not on valid stream **\n", prefix);
   end

   $write("%sStream: %s\n", prefix, this.describe());
   foreach (this.pkt_str.pkts[i]) begin
      this.pkt_str.pkts[i].display({prefix, "   "});
   end
endfunction: display


function vmm_sb_ds_pkt_stream vmm_sb_ds_iter::Xget_pkt_streamX();
   return this.pkt_str;
endfunction: Xget_pkt_streamX
// 
// -------------------------------------------------------------
//    Copyright 2004-2008 Synopsys, Inc.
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


class vmm_sb_ds_stream_iter;

   local vmm_sb_ds sb;
   local int       exp_id;
   local int       inp_id;

   local vmm_sb_ds_pkt_stream str;
   local int                  idx;

   local bit is_valid;

   extern /*local*/ function new(vmm_sb_ds            sb,
                                 vmm_sb_ds_pkt_stream str,
                                 int                  exp_id,
                                 int                  inp_id);
                                 

   extern function bit first();
   extern function bit is_ok();
   extern function bit next();
   extern function bit last();
   extern function bit prev();

   extern function int inp_stream_id();
   extern function int exp_stream_id();
   extern function string describe();
   extern function int length();

   extern function vmm_data data();
   extern function int pos();
   extern function bit find(vmm_data pkt);
   extern function void prepend(vmm_data pkt);
   extern function void append(vmm_data pkt);

   extern function vmm_data delete();
   extern function int flush();
   extern function int preflush();
   extern function int postflush();

   extern function vmm_sb_ds_stream_iter copy();

endclass: vmm_sb_ds_stream_iter


function vmm_sb_ds_stream_iter::new(vmm_sb_ds            sb,
                                    vmm_sb_ds_pkt_stream str,
                                    int                  exp_id,
                                    int                  inp_id);
   if (str == null) begin
      vmm_sb_ds_exp_streams exp_strs = null;

      if (exp_id < 0) begin
         if (sb.Xexp_streamsX.num() != 0) begin
            `vmm_error(sb.log, "Cannot create stream iterator on unspecified expected stream: More than one stream exists");
            str = null;
         end
         else begin
            void'(sb.Xexp_streamsX.first(exp_id));
            exp_strs = sb.Xexp_streamsX[exp_id];
         end
      end
      else begin
         if (!sb.Xexp_streamsX.exists(exp_id)) begin
            `vmm_error(sb.log, $psprintf("Cannot create stream iterator on expected stream #%0d: Stream does not exist", exp_id));
            str = null;
         end
         else begin
            exp_strs = sb.Xexp_streamsX[exp_id];
         end
      end

      if (inp_id < 0 && exp_strs != null) begin
         if (exp_strs.pkt_streams.num() != 0) begin
            `vmm_error(sb.log, "Cannot create stream iterator on unspecified input stream: More than one stream exists");
            str = null;
         end
         else begin
            void'(exp_strs.pkt_streams.first(inp_id));
            str = exp_strs.pkt_streams[inp_id];
         end
      end
      else begin
         if (!exp_strs.pkt_streams.exists(inp_id)) begin
            `vmm_error(sb.log, $psprintf("Cannot create stream iterator on input stream #%0d: Stream does not exist", inp_id));
            str = null;
         end
         else begin
            str = exp_strs.pkt_streams[inp_id];
         end
      end
   end

   this.sb       = sb;
   this.str      = str;
   this.exp_id   = exp_id;
   this.inp_id   = inp_id;
   this.idx      = -1;
   this.is_valid = 0;
endfunction: new


function bit vmm_sb_ds_stream_iter::first();
   this.is_valid = 0;
   return this.next();
endfunction: first

function bit vmm_sb_ds_stream_iter::is_ok();
   return is_valid ;
endfunction: is_ok


function bit vmm_sb_ds_stream_iter::next();
   if (str.pkts.size() == 0) begin
      this.idx = -1;
      this.is_valid = 0;
      return 0;
   end

   if (!this.is_valid) begin
      this.idx = 0;
      this.is_valid = 1;
      return 1;
   end

   idx++;

   if (idx < this.str.pkts.size()) begin
      return 1;
   end

   this.idx = -1;
   this.is_valid = 0;

   return 0;
endfunction: next


function bit vmm_sb_ds_stream_iter::last();
   this.is_valid = 0;
   return this.prev();   
endfunction: last


function bit vmm_sb_ds_stream_iter::prev();
   if (str.pkts.size() == 0) begin
      this.idx = -1;
      this.is_valid = 0;
      return 0;
   end

   if (!this.is_valid) begin
      this.idx = this.str.pkts.size() - 1;
      this.is_valid = 1;
      return 1;
   end

   idx--;

   if (idx >= 0) begin
      return 1;
   end

   this.idx = -1;
   this.is_valid = 0;

   return 0;
endfunction: prev


function int vmm_sb_ds_stream_iter::inp_stream_id();
   return this.inp_id;
endfunction: inp_stream_id


function int vmm_sb_ds_stream_iter::exp_stream_id();
   return this.exp_id;   
endfunction: exp_stream_id


function string vmm_sb_ds_stream_iter::describe();
   return "No description";
endfunction: describe


function int vmm_sb_ds_stream_iter::length();
   return this.str.pkts.size();
endfunction: length


function vmm_data vmm_sb_ds_stream_iter::data();
   if (idx >= this.str.pkts.size()) this.is_valid = 0;
   return (this.is_valid) ? this.str.pkts[idx] : null;
endfunction: data


function int vmm_sb_ds_stream_iter::pos();
   return idx;   
endfunction: pos


function bit vmm_sb_ds_stream_iter::find(vmm_data pkt);

  if(pkt == null)
  begin
    `vmm_error(sb.log,"Provided null pointer to vmm_sb_ds_stream_iter::find()"); 
    return 0;
  end

   foreach (this.str.pkts[i]) begin
      if (this.sb.compare(pkt, this.str.pkts[i])) begin
         idx = i;
         return 1;
      end
   end
   
   return 0;
endfunction: find


function void vmm_sb_ds_stream_iter::prepend(vmm_data pkt);

  if(pkt == null)
  begin
    `vmm_error(sb.log,"Provided null pointer to vmm_sb_ds_stream_iter::prepend()"); 
    return;
  end

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.str.pkts.push_front(pkt);
      this.idx = -1;
      return;
   end

   this.str.pkts.insert(this.idx, pkt);
   this.idx++;

   this.sb.notify.reset(vmm_sb_ds::EMPTY);
endfunction: prepend


function void vmm_sb_ds_stream_iter::append(vmm_data pkt);
  if(pkt == null)
  begin
    `vmm_error(sb.log,"Provided null pointer to vmm_sb_ds_stream_iter::append()"); 
    return;
  end

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.str.pkts.push_back(pkt);
      this.idx = -1;
      return;
   end

   if (this.idx == this.str.pkts.size()-1) begin
      this.str.pkts.push_back(pkt);
      return;
   end
   this.str.pkts.insert(this.idx+1, pkt);

   this.sb.notify.reset(vmm_sb_ds::EMPTY);
endfunction: append


function vmm_data vmm_sb_ds_stream_iter::delete();
   vmm_data pkt;

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.idx = -1;
      return null;
   end

   pkt = this.str.pkts[this.idx];
   this.str.pkts.delete(this.idx);

   if (this.str.pkts.size() == 0) begin
      // The entire scoreboard might be empty!
      if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds::EMPTY);
   end

   return pkt;
endfunction: delete


function int vmm_sb_ds_stream_iter::flush();
   int n = this.str.pkts.size();

`ifdef VCS2006_06
   // Work-around for NYI feature in VCS2006.06
   // but IEEE 1800-2009 compliant
   this.str.pkts.delete();
`else
   // Works in VCS2008.03 or later
   // IEEE 1800-2005 compliant
   this.str.pkts = {};
`endif

   // The entire scoreboard might be empty!
   if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds::EMPTY);

   return n;
endfunction: flush


function int vmm_sb_ds_stream_iter::preflush();
   int n = 0;

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.idx = -1;
      return -1;
   end

   n = this.idx;
   if (n > 0) begin
      this.str.pkts = this.str.pkts[this.idx:$];
      this.idx = 0;
   end
   
   if (this.str.pkts.size() == 0) begin
      // The entire scoreboard might be empty!
      if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds::EMPTY);
   end

   return n;
endfunction: preflush


function int vmm_sb_ds_stream_iter::postflush();
   int n = 0;

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.idx = -1;
      return -1;
   end

   n = (this.str.pkts.size()-1) - this.idx;
   if (n > 0) begin
      this.str.pkts = this.str.pkts[0:this.idx];
   end
   
   if (this.str.pkts.size() == 0) begin
      // The entire scoreboard might be empty!
      if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds::EMPTY);
   end

   return n;
endfunction: postflush


function vmm_sb_ds_stream_iter vmm_sb_ds_stream_iter::copy();

   vmm_sb_ds_stream_iter iter = new(this.sb, this.str,
                                    this.exp_id, this.inp_id);

   iter.idx = this.idx;
   iter.is_valid = this.is_valid;

   return iter;
endfunction: copy

`endif // VMM_SB_SKIP
`endif // VMM_SB__SV
`else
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

`ifndef VMM_SB__SV
`define VMM_SB__SV

`ifndef VMM_SB_DS_IN_STDLIB
`include "vmm.sv"
`else
// If VMM_SB code is supposed to be in vmm package,
// the content of the code should only be parsed when
// vmm package is being parsed(VMM_BEING_PARSED).
`ifndef VMM_BEING_PARSED
`define VMM_SB_SKIP
`endif
`endif

`ifndef VMM_SB_SKIP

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


`ifndef VMM_SB_VERSION__SV
`define VMM_SB_VERSION__SV

class vmm_sb_version;
   function int major();
      major = 1;
   endfunction: major

   function int minor();
      minor = 5;
   endfunction: minor

   function int patch();
      patch = 0;
   endfunction: patch


   function string vendor();
      vendor = "Synopsys";
   endfunction: vendor

   function void display(string prefix = "");
      $write("%s\n", this.psdisplay(prefix));
   endfunction: display

   function string psdisplay(string prefix = "");
      $sformat(psdisplay, "%sVMM SB Package %0d.%0d.%0d (%s)",
               prefix, this.major(), this.minor(), this.patch(), this.vendor());
   endfunction: psdisplay
endclass: vmm_sb_version


`endif // VMM_SB_VERSION__SV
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


`ifndef VMM_SB_DS_SV
`define VMM_SB_DS_SV

typedef class vmm_sb_ds_iter;
typedef class vmm_sb_ds_stream_iter;
typedef class vmm_sb_ds_pkts;


//
// The packet queues, one for each inp->exp stream pair
//
// (Undocumented)
//
class vmm_sb_ds_pkt_stream #(type DATA = vmm_data);
   DATA pkts[$];

   int n_inserted   = 0;
   int n_matched    = 0;
   int n_mismatched = 0;
   int n_dropped    = 0;
   int n_not_found  = 0;
endclass


//
// Packet queues for one expected stream, one per input stream
//
// (Undocumented)
//
class vmm_sb_ds_exp_streams #(type DATA = vmm_data);
   vmm_sb_ds_pkt_stream#(DATA)  pkt_streams[`VMM_AA_INT];
endclass


//
// Top-Level Data-stream scoreboard class
//
typedef class vmm_sb_ds_callbacks;

class vmm_sb_ds_base extends vmm_unit;
   typedef enum {EITHER, INPUT, EXPECT} kind_e;
   typedef enum {IN_ORDER, WITH_LOSSES, OUT_ORDER} ordering_e;
   typedef enum {INSERTED = 999_000, EMPTY, MATCHED, MISMATCHED,
                 DROPPED, NOT_FOUND, ORPHANED} notifications_e;

   function new(string name ="", string inst="", vmm_object parent=null);
      super.new(name, inst, parent);
   endfunction: new

endclass


`ifndef VCS //Simplifying the code to ensure non-VCS simulators can compile it

class vmm_tlm_analysis_export_inp #(type TARGET = vmm_xactor, type DATA = vmm_data ) extends vmm_tlm_analysis_export_base#(DATA); 
   static local vmm_object _obj; 
   local TARGET m_parent; 

   function  new(TARGET parent, string name , int max_binds = 1 , int min_binds = 0); 
      super.new( ($cast(_obj, parent)) ? _obj : null, name, max_binds, min_binds,((parent != null) && $cast(_obj,parent)) ? _obj.get_log() : null); 
      this.m_parent = parent; 
   endfunction : new  

   virtual function void write(int id =-1, DATA trans); 
      if(this.child_export == null) 
         this.m_parent.write_inp(id, trans); 
      else 
         this.child_export.write(id,trans); 
   endfunction : write 
endclass : vmm_tlm_analysis_export_inp 

class vmm_tlm_analysis_export_exp #(type TARGET = vmm_xactor, type DATA = vmm_data ) extends vmm_tlm_analysis_export_base#(DATA); 
   static local vmm_object _obj; 
   local TARGET m_parent; 

   function  new(TARGET parent, string name , int max_binds = 1 , int min_binds = 0); 
      super.new( ($cast(_obj, parent)) ? _obj : null, name, max_binds, min_binds,((parent != null) && $cast(_obj,parent)) ? _obj.get_log() : null); 
      this.m_parent = parent; 
   endfunction : new  

   virtual function void write(int id =-1, DATA trans); 
      if(this.child_export == null) 
         this.m_parent.write_exp(id, trans); 
      else 
         this.child_export.write(id,trans); 
   endfunction : write 
endclass : vmm_tlm_analysis_export_exp 

`endif
class vmm_sb_ds_typed #(type INP = vmm_data , type EXP = INP, object_policy = vmm_data_object_policy) extends vmm_sb_ds_base;

   /*local*/ vmm_sb_ds_exp_streams#(EXP) Xexp_streamsX[`VMM_AA_INT];
   /*local*/ string                Xinp_stream_descsX[`VMM_AA_INT];
   /*local*/ string                Xexp_stream_descsX[`VMM_AA_INT];
   /*local*/ bit                   Xdefine_stream_calledX = 0;
   /*local*/ bit                   Xparallel_streamsX     = 0;

   local int n_not_found     = 0;
   local bit insert_recursed = 0;

   local vmm_sb_ds_callbacks#(INP,EXP,object_policy) callbacks[$];

   vmm_log    log;
   vmm_notify notify;
`ifndef NO_VMM12_TLM

   `ifdef VCS  // Simplifying the code to ensure non-VCS simulators can compile it
   `vmm_tlm_analysis_export(_inp)
   `vmm_tlm_analysis_export(_exp)
   `endif
   
   vmm_tlm_analysis_export_inp#(vmm_sb_ds_typed#(INP,EXP, object_policy),INP) inp_ap = new(this,"vmm_sb_ds_typed input analysis export",99,0); 
   vmm_tlm_analysis_export_exp#(vmm_sb_ds_typed#(INP,EXP, object_policy),EXP) exp_ap = new(this,"vmm_sb_ds_typed expect analysis export",99,0);

`endif

   extern function new(string name, string inst="", vmm_object parent=null);

   extern virtual function int stream_id(vmm_data          pkt,
                                         vmm_sb_ds_typed::kind_e kind = EITHER);

   extern virtual function int inp_stream_id(INP pkt);

   extern virtual function int exp_stream_id(EXP pkt);

   extern function void define_stream(int               stream_id,
                                      string            descr = "",
                                      vmm_sb_ds_typed::kind_e kind = EITHER);

   extern virtual function bit insert(vmm_data          pkt,
                                      vmm_sb_ds_typed::kind_e kind          = INPUT,
                                      int               exp_stream_id = -1,
                                      int               inp_stream_id = -1);

   extern virtual function bit inp_insert(INP           pkt,
                                      int               exp_stream_id = -1,
                                      int               inp_stream_id = -1);

   extern virtual function bit exp_insert(EXP           pkt,
                                      int               exp_stream_id = -1,
                                      int               inp_stream_id = -1);

   extern virtual function bit remove(vmm_data          pkt,
                                      vmm_sb_ds_typed::kind_e kind          = INPUT,
                                      int               exp_stream_id = -1,
                                      int               inp_stream_id = -1);

   extern virtual function bit inp_remove(INP           pkt,
                                      int               exp_stream_id = -1,
                                      int               inp_stream_id = -1);

   extern virtual function bit exp_remove(EXP           pkt,
                                      int               exp_stream_id = -1,
                                      int               inp_stream_id = -1);

   extern virtual function bit transform(input  INP in_pkt,
                                         output EXP out_pkts[]);

   extern virtual function bit match(EXP actual,
                                     EXP expected);

   extern virtual function bit quick_compare(EXP actual,
                                             EXP expected);

   extern virtual function bit compare(EXP actual,
                                       EXP expected
`ifdef DS_SB_PRINT_MISMATCH
                                       , ref string diff 
`endif
                                );

   extern virtual function void write_inp(int id=-1, INP trans);

   extern virtual function void write_exp(int id=-1, EXP trans);



   virtual function EXP expect_in_order(EXP pkt,
                                int      exp_stream_id = -1,
                                int      inp_stream_id = -1,
                                bit      silent = 0);

      vmm_sb_ds_exp_streams#(EXP) exp_streams;
      vmm_sb_ds_pkt_stream#(EXP)  pkt_stream;
      string                      diff;
   
      if(pkt == null)
      begin
        `vmm_error(this.log,"Null vmm_data pointer provided to vmm_sb_ds::expect_in_order");
        return null;
      end

      if (exp_stream_id < 0) begin
         vmm_data tmp_data;
         if($cast(tmp_data,pkt))
            exp_stream_id = this.stream_id(tmp_data, EXPECT);
         else
            exp_stream_id = this.exp_stream_id(pkt);
      end
      if (inp_stream_id < 0) begin
         vmm_data tmp_data;
         if($cast(tmp_data,pkt))
            inp_stream_id = this.stream_id(tmp_data,INPUT);
         else
            inp_stream_id = this.exp_stream_id(pkt); //Check exp_stream_id
      end

      `vmm_debug(this.log, $psprintf("Expecting in-order packet on stream #%0d->#%0d",
                                     inp_stream_id, exp_stream_id));
      `vmm_verbose(this.log, object_policy::psdisplay(pkt,"   "));

      if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
         // Not found because the output stream does not exist!
         vmm_sb_ds_pkts#(EXP) status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;

         this.notify.indicate(NOT_FOUND, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                       not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));

         if (!silent) begin
            this.n_not_found += n;
            `vmm_error(this.log, $psprintf("In-order packet was not found: EXPECT stream #%0d does not exist.", exp_stream_id));
         end
         return null;
      end
      exp_streams = this.Xexp_streamsX[exp_stream_id];

      if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
         // Not found because the input stream does not exist!
         vmm_sb_ds_pkts#(EXP) status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;

         this.notify.indicate(NOT_FOUND, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));

         if (!silent) begin
            this.n_not_found += n;
            `vmm_error(this.log, $psprintf("In-order packet was not found: stream #%0d->#%0d does not exist.", inp_stream_id, exp_stream_id));
         end
         return null;
      end
      pkt_stream = exp_streams.pkt_streams[inp_stream_id];

      if (pkt_stream.pkts.size() == 0) begin
         // Not found because the packet stream is empty!
         vmm_sb_ds_pkts#(EXP) status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;

         this.notify.indicate(NOT_FOUND, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));

         if (!silent) begin
            pkt_stream.n_not_found += n;
            `vmm_error(this.log, $psprintf("In-order packet was not found: stream %0d->%0d is empty.", inp_stream_id, exp_stream_id));
         end
         return null;
      end      

`ifndef DS_SB_PRINT_MISMATCH
      if (!this.compare(pkt, pkt_stream.pkts[0])) begin
`else
      if (!this.compare(pkt, pkt_stream.pkts[0],diff)) begin
`endif
         // Not found because the packet does not match
         vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;

         this.notify.indicate(NOT_FOUND, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                       not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));

         if (!silent) begin
            pkt_stream.n_not_found += n;
`ifndef DS_SB_PRINT_MISMATCH
            `vmm_error(this.log, $psprintf("In-order packet was not expected:\n%s\n%s.", object_policy::psdisplay(pkt,"   Actual: "), object_policy::psdisplay(pkt_stream.pkts[0],"   Expect: ")));
`else
            `vmm_error(this.log, $psprintf("In-order packet was not expected:\n mismatched properties\n%s \n%s\n%s.", diff, object_policy::psdisplay(pkt,"   Actual: "), object_policy::psdisplay(pkt_stream.pkts[0],"   Expect: ")));
`endif
             
             
         end

         // Remove the packet
         void'(pkt_stream.pkts.pop_front());
         if (pkt_stream.pkts.size() == 0) begin
            // The entire scoreboard might be empty!
            if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
         end

         return null;
      end      

      // Found!
      begin
         vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;

         this.notify.indicate(MATCHED, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          matched_internal(this, pkt, exp_stream_id, inp_stream_id, n));
         if (!silent) pkt_stream.n_matched += n;
      end

      pkt = pkt_stream.pkts.pop_front();
      if (pkt_stream.pkts.size() == 0) begin
         // The entire scoreboard might be empty!
         if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
      end

      return pkt;

   endfunction: expect_in_order

   extern virtual function bit expect_with_losses(input  EXP pkt,
                                                output EXP matched,
                                                output EXP lost[],
                                                input  int      exp_stream_id = -1,
                                                input  int      inp_stream_id = -1,
                                                input  bit      silent        = 0);

   virtual function EXP expect_out_of_order(EXP pkt,
                                                    int      exp_stream_id = -1,
                                                    int      inp_stream_id = -1,
                                                    bit      silent = 0);
      vmm_sb_ds_exp_streams#(EXP) exp_streams;
      vmm_sb_ds_pkt_stream#(EXP)  pkt_stream;
      int                   match_idx;
      string                diff;
   
      if(pkt == null)
      begin
        `vmm_error(this.log,"Null vmm_data pointer provided to vmm_sb_ds::expect_out_of_order");
        return null;
      end
   
      if (inp_stream_id < 0) begin
         vmm_data tmp_data;
         if($cast(tmp_data,pkt))
            inp_stream_id = this.stream_id(tmp_data,INPUT);
         else
            inp_stream_id = this.exp_stream_id(pkt); //TODO check exp_stream_id
      end
      if (exp_stream_id < 0) begin
         vmm_data tmp_data;
         if($cast(tmp_data,pkt))
            exp_stream_id = this.stream_id(tmp_data,EXPECT);
         else
            exp_stream_id = this.exp_stream_id(pkt);
      end
   
      `vmm_debug(this.log, $psprintf("Looking for out-of-order packet on stream #%0d->#%0d",
                                     inp_stream_id, exp_stream_id));
      `vmm_verbose(this.log, object_policy::psdisplay(pkt,"   "));
   
      if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
         // Not found because the output stream does not exist!
         vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;
   
         this.notify.indicate(NOT_FOUND, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));
   
         if (!silent) begin
            this.n_not_found += n;
            `vmm_error(this.log, $psprintf("Out-of-order packet was not found: EXPECT stream #%0d does not exist.", exp_stream_id));
         end
         return null;
      end
      exp_streams = this.Xexp_streamsX[exp_stream_id];
   
      if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
         // Not found because the input stream does not exist!
         vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;
   
         this.notify.indicate(NOT_FOUND, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));
   
         if (!silent) begin
            this.n_not_found += n;
            `vmm_error(this.log, $psprintf("Out-of-order packet was not found: stream %0d->%0d does not exist.", inp_stream_id, exp_stream_id));
         end
         return null;
      end
      pkt_stream = exp_streams.pkt_streams[inp_stream_id];
   
      if (pkt_stream.pkts.size() == 0) begin
         // Not found because the packet stream is empty!
         vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;
   
         this.notify.indicate(NOT_FOUND, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));
   
         if (!silent) begin
            pkt_stream.n_not_found += n;
            `vmm_error(this.log, $psprintf("Out-of-order packet was not found: stream %0d->%0d is empty.", inp_stream_id, exp_stream_id));
         end
         return null;
      end      
   
      foreach (pkt_stream.pkts[i]) begin
`ifndef DS_SB_PRINT_MISMATCH
         if (this.compare(pkt, pkt_stream.pkts[i])) begin
`else
         if (this.compare(pkt, pkt_stream.pkts[i],diff)) begin
`endif
            // We have a match!
            begin
               vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
               int n = 1;
   
               this.notify.indicate(MATCHED, status);
               `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                                matched_internal(this, pkt, exp_stream_id, inp_stream_id, n));
               if (!silent) pkt_stream.n_matched += n;
            end
   
            pkt = pkt_stream.pkts[i];
            pkt_stream.pkts.delete(i);
            if (pkt_stream.pkts.size() == 0) begin
               // The entire scoreboard might be empty!
               if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
            end
            return pkt;
         end
      end
   
      begin
         vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;
   
         this.notify.indicate(NOT_FOUND, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));
         if (!silent) pkt_stream.n_not_found += n;
      end
   
      if (!silent) begin
         `vmm_error(this.log, "Out-of-order packet was not found");
      end
      return null;
   endfunction: expect_out_of_order

   extern virtual function void flush();

   function vmm_sb_ds_iter#(INP,EXP,object_policy) new_sb_iter(int exp_stream_id = -1,
                                               int inp_stream_id = -1);

      vmm_sb_ds_iter#(INP,EXP,object_policy) iter = new(this, exp_stream_id, inp_stream_id);

      return iter;
   endfunction: new_sb_iter

   function vmm_sb_ds_stream_iter#(INP,EXP,object_policy) new_stream_iter(int exp_stream_id = -1,
                                                             int inp_stream_id = -1);
   
      vmm_sb_ds_stream_iter#(INP,EXP,object_policy) iter = new(this, null, exp_stream_id, inp_stream_id);
      return iter;
   endfunction: new_stream_iter

   extern function void prepend_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy) cb);
   extern function void append_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy) cb);
   extern function void unregister_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy) cb);

   extern function int get_n_inserted(int exp_stream_id = -1,
                                      int inp_stream_id = -1);
   extern function int get_n_pending(int exp_stream_id = -1,
                                     int inp_stream_id = -1);
   extern function int get_n_matched(int exp_stream_id = -1,
                                     int inp_stream_id = -1);
   extern function int get_n_mismatched(int exp_stream_id = -1,
                                        int inp_stream_id = -1);
   extern function int get_n_dropped(int exp_stream_id = -1,
                                     int inp_stream_id = -1);
   extern function int get_n_not_found(int exp_stream_id = -1,
                                       int inp_stream_id = -1);
   extern function int get_n_orphaned(int exp_stream_id = -1,
                                      int inp_stream_id = -1);

   extern virtual function void report(int exp_stream_id = -1,
                                       int inp_stream_id = -1);
   extern virtual function void describe();
   extern virtual function void display(string prefix = "");

endclass

class vmm_sb_ds  extends vmm_sb_ds_typed #(vmm_data);
   function new(string name, string inst="", vmm_object parent=null);
      super.new(name, inst, parent);
   endfunction

   //`vmm_class_factory(vmm_sb_ds);
endclass


//
// Callback facade class
//
class vmm_sb_ds_callbacks#(type INP=vmm_data, EXP=INP,object_policy = vmm_data_object_policy);

   local vmm_sb_ds_typed#(INP,EXP,object_policy) _temp_typed_sb;
   local vmm_sb_ds                 _temp_sb;
   local vmm_data _temp_data_q[];
   local vmm_data _temp_data;

   virtual function void pre_insert(input vmm_sb_ds sb,
                                    input vmm_data          pkt,
                                    input vmm_sb_ds:: kind_e kind,
                                    ref   int               exp_stream_id,
                                    ref   int               inp_stream_id,
                                    ref   bit               drop);
   endfunction: pre_insert

   virtual function void post_insert(vmm_sb_ds sb,
                                     vmm_data  pkt,
                                     int       exp_stream_id,
                                     int       inp_stream_id);
   endfunction: post_insert

   virtual function void matched(input vmm_sb_ds sb,
                                 input vmm_data  pkt,
                                 input int       exp_stream_id,
                                 input int       inp_stream_id,
                                 ref   int       count);
   endfunction: matched

   virtual function void mismatched(input vmm_sb_ds sb,
                                    input vmm_data  pkt,
                                    input int       exp_stream_id,
                                    input int       inp_stream_id,
                                    ref   int       count);
   endfunction: mismatched

   virtual function void dropped(input vmm_sb_ds sb,
                                 input vmm_data  pkts[],
                                 input int       exp_stream_id,
                                 input int       inp_stream_id,
                                 ref   int       count);
   endfunction: dropped

   virtual function void not_found(input vmm_sb_ds sb,
                                   input vmm_data  pkt,
                                   input int       exp_stream_id,
                                   input int       inp_stream_id,
                                   ref   int       count);
   endfunction: not_found

   virtual function void orphaned(input vmm_sb_ds sb,
                                  input vmm_data  pkts[],
                                  input int       exp_stream_id,
                                  input int       inp_stream_id,
                                  ref   int       count);
   endfunction: orphaned

   virtual function void pre_insert_typed(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                    input EXP          pkt,
                                    input vmm_sb_ds:: kind_e kind,
                                    ref   int               exp_stream_id,
                                    ref   int               inp_stream_id,
                                    ref   bit               drop);
   endfunction: pre_insert_typed

   virtual function void post_insert_typed(vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                     EXP  pkt,
                                     int       exp_stream_id,
                                     int       inp_stream_id);
   endfunction: post_insert_typed

   virtual function void matched_typed(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                 input EXP  pkt,
                                 input int       exp_stream_id,
                                 input int       inp_stream_id,
                                 ref   int       count);
   endfunction: matched_typed

   virtual function void mismatched_typed(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                    input EXP  pkt,
                                    input int       exp_stream_id,
                                    input int       inp_stream_id,
                                    ref   int       count);
   endfunction: mismatched_typed

   virtual function void dropped_typed(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                 input EXP  pkts[],
                                 input int       exp_stream_id,
                                 input int       inp_stream_id,
                                 ref   int       count);
   endfunction: dropped_typed

   virtual function void not_found_typed(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                   input EXP  pkt,
                                   input int       exp_stream_id,
                                   input int       inp_stream_id,
                                   ref   int       count);
   endfunction: not_found_typed

   virtual function void orphaned_typed(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                  input EXP  pkts[],
                                  input int       exp_stream_id,
                                  input int       inp_stream_id,
                                  ref   int       count);
   endfunction: orphaned_typed

   /*local*/ function void pre_insert_internal(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                    input EXP          pkt,
                                    input vmm_sb_ds:: kind_e kind,
                                    ref   int               exp_stream_id,
                                    ref   int               inp_stream_id,
                                    ref   bit               drop);
      if($cast(_temp_sb,sb)) begin
		  $cast(_temp_data,pkt);
		  pre_insert(_temp_sb,_temp_data,kind,exp_stream_id,inp_stream_id,drop);
      end
      else if($cast(_temp_typed_sb,sb))
		  pre_insert_typed(_temp_typed_sb,pkt,kind,exp_stream_id,inp_stream_id,drop);
   endfunction: pre_insert_internal

   /*local*/ function void post_insert_internal(vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                     EXP  pkt,
                                     int       exp_stream_id,
                                     int       inp_stream_id);
      if($cast(_temp_sb,sb)) begin
		  $cast(_temp_data , pkt);
		  post_insert(_temp_sb,_temp_data,exp_stream_id,inp_stream_id);
      end
      else if($cast(_temp_typed_sb,sb))
		  post_insert_typed(_temp_typed_sb,pkt,exp_stream_id,inp_stream_id);
   endfunction: post_insert_internal

   /*local*/ function void matched_internal(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                 input EXP  pkt,
                                 input int       exp_stream_id,
                                 input int       inp_stream_id,
                                 ref   int       count);
      if($cast(_temp_sb,sb)) begin
		  $cast(_temp_data, pkt);
		  matched(_temp_sb,_temp_data,exp_stream_id,inp_stream_id,count);
      end
      else if($cast(_temp_typed_sb,sb))
		  matched_typed(_temp_typed_sb,pkt,exp_stream_id,inp_stream_id,count);
   endfunction: matched_internal

   /*local*/ function void mismatched_internal(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                    input EXP  pkt,
                                    input int       exp_stream_id,
                                    input int       inp_stream_id,
                                    ref   int       count);
      if($cast(_temp_sb,sb)) begin
		  $cast(_temp_data, pkt);
		  mismatched(_temp_sb,_temp_data,exp_stream_id,inp_stream_id,count);
      end
      else if($cast(_temp_typed_sb,sb))
		  mismatched_typed(_temp_typed_sb,pkt,exp_stream_id,inp_stream_id,count);
   endfunction: mismatched_internal

   /*local*/ function void dropped_internal(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                 input EXP  pkts[],
                                 input int       exp_stream_id,
                                 input int       inp_stream_id,
                                 ref   int       count);
      if($cast(_temp_sb,sb)) begin
         _temp_data_q = new[pkts.size()];
         for(int i = 0 ; i < pkts.size(); i++)
            $cast(_temp_data_q[i], pkts[i]);
         dropped(_temp_sb,_temp_data_q,exp_stream_id,inp_stream_id,count);
      end
      else if($cast(_temp_typed_sb,sb))
         dropped_typed(_temp_typed_sb,pkts,exp_stream_id,inp_stream_id,count);
   endfunction: dropped_internal

   /*local*/ function void not_found_internal(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                   input EXP  pkt,
                                   input int       exp_stream_id,
                                   input int       inp_stream_id,
                                   ref   int       count);
      if($cast(_temp_sb,sb)) begin
		  $cast(_temp_data, pkt);
		  not_found(_temp_sb,_temp_data,exp_stream_id,inp_stream_id,count);
      end
      else if($cast(_temp_typed_sb,sb))
		  not_found_typed(_temp_typed_sb,pkt,exp_stream_id,inp_stream_id,count);
   endfunction: not_found_internal

   /*local*/ function void orphaned_internal(input vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                  input EXP  pkts[],
                                  input int       exp_stream_id,
                                  input int       inp_stream_id,
                                  ref   int       count);
      if($cast(_temp_sb,sb)) begin
         _temp_data_q = new[pkts.size()];
         for(int i = 0 ; i < pkts.size(); i++)
            $cast(_temp_data_q[i], pkts[i]);
         orphaned(_temp_sb,_temp_data_q,exp_stream_id,inp_stream_id,count);
      end
      else if($cast(_temp_typed_sb,sb))
         orphaned_typed(_temp_typed_sb,pkts,exp_stream_id,inp_stream_id,count);
   endfunction: orphaned_internal
endclass


//
// Status descriptor for notifications
//
class vmm_sb_ds_pkts#(type DATA= vmm_data) extends vmm_data; //TODO CHECK EXTENDS
   DATA          pkts[];
   vmm_sb_ds::kind_e kind;
   int               inp_stream_id;
   int               exp_stream_id;

   /*local*/ function new(DATA          pkt,
                          vmm_sb_ds::kind_e kind,
                          int               exp_stream_id,
                          int               inp_stream_id);
      //super.new(null);

      if (pkt != null) begin
         this.pkts = new [1];
         this.pkts[0] = pkt;
      end
      this.kind = kind;
      this.inp_stream_id = inp_stream_id;
      this.exp_stream_id = exp_stream_id;
   endfunction
endclass


//
// Scoreboard iterator
//
class vmm_sb_ds_iter #(type INP=vmm_data , type EXP=INP, object_policy = vmm_data_object_policy);

   local vmm_sb_ds_typed#(INP,EXP, object_policy) sb;
   local int       exp_str_id;
   local int       inp_str_id;

   local int                   exp_str_idx;
   local vmm_sb_ds_exp_streams#(EXP) exp_str;
   local int                   pkt_str_idx;
   local vmm_sb_ds_pkt_stream#(EXP)  pkt_str;

   local bit is_valid;

   vmm_sb_ds_stream_iter#(INP,EXP,object_policy) stream_iter;

   /*local*/ extern function new(vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                                 int       exp_stream_id,
                                 int       inp_stream_id);
   
   extern function bit first();
   extern function bit is_ok();
   extern function bit next();
   extern function bit last();
   extern function bit prev();
   extern function int length();
   extern function int pos();

   extern function int inp_stream_id();
   extern function int exp_stream_id();
   extern function string describe();

   extern function int get_n_inserted();
   extern function int get_n_pending();
   extern function int get_n_matched();
   extern function int get_n_mismatched();
   extern function int get_n_dropped();
   extern function int get_n_not_found();
   extern function int get_n_orphaned();

   extern function int incr_n_inserted(int delta);
   extern function int incr_n_pending(int delta);
   extern function int incr_n_matched(int delta);
   extern function int incr_n_mismatched(int delta);
   extern function int incr_n_dropped(int delta);
   extern function int incr_n_not_found(int delta);
   extern function int incr_n_orphaned(int delta);

   function vmm_sb_ds_iter#(INP,EXP, object_policy) copy();
   vmm_sb_ds_iter#(INP,EXP,object_policy) iter = new(this.sb, this.exp_str_id, this.inp_str_id);
 
   iter.exp_str_idx = this.exp_str_idx;
   iter.exp_str     = this.exp_str;
   iter.pkt_str_idx = this.pkt_str_idx;
   iter.pkt_str     = this.pkt_str;
   iter.is_valid    = this.is_valid;
   iter.stream_iter = this.stream_iter.copy();

   return iter;
endfunction: copy

   function vmm_sb_ds_stream_iter#(INP,EXP,object_policy) new_stream_iter();
      if (!this.is_valid) begin
         `vmm_error(this.sb.log, "Cannot create stream iterator from invalid scoreboard iterator");
         return null;
      end
   
      return this.sb.new_stream_iter(this.exp_str_idx, this.pkt_str_idx);
   endfunction: new_stream_iter


   extern function int delete();

   extern function void display(string prefix = "");

   function vmm_sb_ds_pkt_stream#(EXP)Xget_pkt_streamX();
      return this.pkt_str;
   endfunction: Xget_pkt_streamX

   extern local function bit next_exp_str();
   extern local function bit next_pkt_str();
   extern local function bit prev_exp_str();
   extern local function bit prev_pkt_str();
endclass: vmm_sb_ds_iter


function vmm_sb_ds_typed::new(string name, string inst="", vmm_object parent=null);
   super.new(name, inst, parent);
   this.log    = new("Data Stream Scoreboard", name);
   this.notify = new(this.log);

   void'(this.notify.configure(INSERTED,   vmm_notify::ONE_SHOT));
   void'(this.notify.configure(EMPTY,      vmm_notify::ON_OFF));
   void'(this.notify.configure(MATCHED,    vmm_notify::ONE_SHOT));
   void'(this.notify.configure(MISMATCHED, vmm_notify::ONE_SHOT));
   void'(this.notify.configure(DROPPED,    vmm_notify::ONE_SHOT));
   void'(this.notify.configure(NOT_FOUND,  vmm_notify::ONE_SHOT));
   void'(this.notify.configure(ORPHANED,   vmm_notify::ONE_SHOT));

   this.notify.indicate(EMPTY);

   begin
      vmm_opts opts = new;
      if (opts.get_bit("sb_trace", "VMM Scoreboard trace ON")) begin
         this.log.set_verbosity(vmm_log::TRACE_SEV);
      end
      if (opts.get_bit("sb_debug", "VMM Scoreboard debug ON")) begin
         this.log.set_verbosity(vmm_log::DEBUG_SEV);
      end
   end
endfunction: new


function int vmm_sb_ds_typed::stream_id(vmm_data          pkt,
                                  vmm_sb_ds_typed::kind_e kind = EITHER);
   return 0;
endfunction: stream_id

function int vmm_sb_ds_typed::inp_stream_id(INP          pkt);
   EXP exp_pkt[] ;
   inp_stream_id = 0;
   void'(this.transform(pkt,exp_pkt)); 
   if(exp_pkt.size > 0 ) 
        inp_stream_id = this.exp_stream_id(exp_pkt[0]);
   else
        return 0;
   return inp_stream_id;
endfunction: inp_stream_id

function int vmm_sb_ds_typed::exp_stream_id(EXP          pkt);
   vmm_data temp;
   if($cast(temp,pkt))
      exp_stream_id = this.stream_id(temp,EXPECT);
   else
      return 0;
endfunction: exp_stream_id

function void vmm_sb_ds_typed::define_stream(int               stream_id,
                                       string            descr = "",
                                       vmm_sb_ds_typed::kind_e kind = EITHER);
   if (stream_id < 0) begin
      `vmm_error(this.log, "vmm_sb_ds::define_stream() called with negative stream_id");
      return;
   end

   case (kind)
     EITHER: begin
        if (this.Xdefine_stream_calledX && !this.Xparallel_streamsX) begin
           `vmm_error(this.log, "vmm_sb_ds::define_stream(): Attempting to define a mix of EITHER and INPUT/EXPECT streams");
        end
        else begin
           this.Xinp_stream_descsX[stream_id] = descr;
           this.Xexp_stream_descsX[stream_id] = descr;
           this.Xparallel_streamsX = 1;

           if (!this.Xexp_streamsX.exists(stream_id)) begin
              vmm_sb_ds_exp_streams#(EXP) exp_streams = new();
              vmm_sb_ds_pkt_stream#(EXP) pkt_stream = new();
              this.Xexp_streamsX[stream_id] = exp_streams;
              this.Xexp_streamsX[stream_id].pkt_streams[stream_id] = pkt_stream;
           end
        end
     end

     INPUT: begin
        if (this.Xdefine_stream_calledX && this.Xparallel_streamsX) begin
           `vmm_error(this.log, "vmm_sb_ds::define_stream(): Attempting to define a mix of EITHER and INPUT/EXPECT streams");
        end
        else begin
           int idx;
           this.Xinp_stream_descsX[stream_id] = descr;

           if (this.Xexp_streamsX.first(idx)) begin
              do
                 if (!this.Xexp_streamsX[idx].pkt_streams.exists(stream_id)) begin
                    vmm_sb_ds_pkt_stream#(EXP) pkt_stream = new();
                    this.Xexp_streamsX[idx].pkt_streams[stream_id] = pkt_stream;
                 end
              while (this.Xexp_streamsX.next(idx));
           end
        end
     end

     EXPECT: begin
        if (this.Xdefine_stream_calledX && this.Xparallel_streamsX) begin
           `vmm_error(this.log, "vmm_sb_ds::define_stream(): Attempting to define a mix of EITHER and INPUT/EXPECT streams");
        end
        else begin
           this.Xexp_stream_descsX[stream_id] = descr;

           if (!this.Xexp_streamsX.exists(stream_id)) begin
              int ip_idx;
              vmm_sb_ds_exp_streams#(EXP) exp_streams = new();
              this.Xexp_streamsX[stream_id] = exp_streams;

              void'(this.Xinp_stream_descsX.first(ip_idx));
              do
                 begin
                    vmm_sb_ds_pkt_stream#(EXP) pkt_stream = new();
                    this.Xexp_streamsX[stream_id].pkt_streams[ip_idx] = pkt_stream;
                 end
              while (this.Xinp_stream_descsX.next(ip_idx));
           end
        end
     end
   endcase
   
   this.Xdefine_stream_calledX = 1;
   
endfunction: define_stream

function bit vmm_sb_ds_typed::inp_insert(INP          pkt,
                               int               exp_stream_id = -1,
                               int               inp_stream_id = -1);
   EXP exp_pkt[] ;
   inp_insert = 0;
   void'(this.transform(pkt,exp_pkt)) ;
   if(inp_stream_id < 0 ) begin
      inp_stream_id = this.inp_stream_id(pkt); 
   end
   if(exp_pkt.size > 0) begin
      for(int i= 0 ; i < exp_pkt.size; i++)
         inp_insert |= this.exp_insert(exp_pkt[i], exp_stream_id, inp_stream_id);
   end
   else
     `vmm_warning(this.log,"No EXPECTED pkt created for INPUT pkt by transform function");
   return inp_insert;
endfunction: inp_insert

function bit vmm_sb_ds_typed::exp_insert(EXP          pkt,
                               int               exp_stream_id = -1,
                               int               inp_stream_id = -1);
   vmm_sb_ds_exp_streams#(EXP) exp_streams;
   vmm_sb_ds_pkt_stream#(EXP)  pkt_stream;
   bit drop;

   if(pkt == null)
   begin
      `vmm_error(this.log, "Trying to insert null packet to vmm_sb_ds::insert()");
      return 0;
   end

   drop = 0;
   `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                 pre_insert_internal(this, pkt, EXPECT,
                            exp_stream_id, inp_stream_id, drop));
   if (drop) return 1;

   if (inp_stream_id < 0) begin
      inp_stream_id = this.exp_stream_id(pkt); //TODO check exp_stream_id??
   end
   if (this.Xdefine_stream_calledX) begin
      if (!Xinp_stream_descsX.exists(inp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::insert() called with undefined input stream #%0d",
                                        inp_stream_id));
         return 0;
      end
   end

   // Must be an EXPECT packet
   if (exp_stream_id < 0) begin
      exp_stream_id = this.exp_stream_id(pkt);
   end
   
   if (this.Xdefine_stream_calledX) begin
      if (!Xexp_stream_descsX.exists(exp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::insert() called with undefined expected stream #%0d",
                                        exp_stream_id));
         return 0;
      end
   end
   
   `vmm_debug(this.log, $psprintf("Inserting EXPECT packet in stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, object_policy::psdisplay(pkt,"   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      exp_streams = new();
      this.Xexp_streamsX[exp_stream_id] = exp_streams;
   end
   else 
      exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      pkt_stream = new();
      exp_streams.pkt_streams[inp_stream_id] =  pkt_stream;
   end
   else 
      pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   pkt_stream.pkts.push_back(pkt);
   this.notify.reset(EMPTY);

   pkt_stream.n_inserted++;
   if (!this.insert_recursed) begin
      vmm_sb_ds_pkts#(EXP) status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      this.notify.indicate(INSERTED, status);
   end
   `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                 post_insert_internal(this, pkt, exp_stream_id, inp_stream_id));

   return 1;
endfunction: exp_insert

function bit vmm_sb_ds_typed::insert(vmm_data          pkt,
                               vmm_sb_ds_typed::kind_e kind = INPUT,
                               int               exp_stream_id = -1,
                               int               inp_stream_id = -1);
   vmm_sb_ds_exp_streams#(EXP) exp_streams;
   vmm_sb_ds_pkt_stream#(EXP)  pkt_stream;
   bit drop;
   EXP tmp_pkt;
   int fill_thresh;
   bit do_object_thresh_check;
   do_object_thresh_check = vmm_opts::get_bit("object_thresh_check", "Gloabal setting for checking object threshhold in object hierarchy, channel and scoreboard");


   if(pkt == null)
   begin
      `vmm_error(this.log, "Trying to insert null packet to vmm_sb_ds::insert()");
      return 0;
   end

   if (kind == EITHER) begin
      `vmm_error(this.log, "vmm_sb_ds::insert() called with EITHER packet kind");
      return 0;
   end

   if(!$cast(tmp_pkt,pkt)) begin
      `vmm_error(this.log,"Incompatible type passed to vmm_sb_ds::insert method. For non vmm_data extensions use inp_insert or exp_insert");
       return 0;
   end
   drop = 0;
   `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                 pre_insert_internal(this, tmp_pkt, kind,
                            exp_stream_id, inp_stream_id, drop));
   if (drop) return 1;

   if (inp_stream_id < 0) begin
      inp_stream_id = this.stream_id(pkt, INPUT);
   end
   if (this.Xdefine_stream_calledX) begin
      if (!Xinp_stream_descsX.exists(inp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::insert() called with undefined input stream #%0d",
                                        inp_stream_id));
         return 0;
      end
   end

   if (kind == INPUT) begin
      EXP out_pkts[];
      INP inp_pkt;
      vmm_data tmp_data;
      if(!$cast(inp_pkt,pkt)) begin
         `vmm_error(this.log,"Incompatible INPUT type passed to vmm_sb_ds::insert.Use inp_insert insert");
          return 0;
      end
      `vmm_debug(this.log, $psprintf("Inserting INPUT packet in stream #%0d",
                                     inp_stream_id));
      `vmm_verbose(this.log, pkt.psdisplay("   "));

      void'(this.transform(inp_pkt, out_pkts));
      this.insert_recursed = 1;
      foreach (out_pkts[i])  begin
         if(!$cast(tmp_data,out_pkts[i])) begin
            `vmm_error(this.log,"Non vmm_data derivative used in vmm_sb_ds::insert. Use exp_insert or inp_insert");
            return 0;
         end
         void'(this.insert(tmp_data, EXPECT, exp_stream_id, inp_stream_id));
      end
      this.insert_recursed = 0;

      begin
         vmm_sb_ds_pkts#(EXP) status = new(null, EXPECT, exp_stream_id, inp_stream_id);
         status.pkts = new [out_pkts.size()] (out_pkts);
         this.notify.indicate(INSERTED, status);
      end

      return 1;
   end

   // Must be an EXPECT packet
   if (exp_stream_id < 0) begin
      exp_stream_id = this.stream_id(pkt, EXPECT);
   end
   
   if (this.Xdefine_stream_calledX) begin
      if (!Xexp_stream_descsX.exists(exp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::insert() called with undefined expected stream #%0d",
                                        exp_stream_id));
         return 0;
      end
   end
   
   `vmm_debug(this.log, $psprintf("Inserting EXPECT packet in stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, pkt.psdisplay("   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      exp_streams = new();
      this.Xexp_streamsX[exp_stream_id] = exp_streams;
   end
   else 
      exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      pkt_stream = new();
      exp_streams.pkt_streams[inp_stream_id] =  pkt_stream;
   end
   else 
      pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   if(!$cast(tmp_pkt,pkt))
      return 0;
   pkt_stream.pkts.push_back(tmp_pkt);
   this.notify.reset(EMPTY);
   
   //check fill threshhold
   fill_thresh = vmm_opts::get_int("sb_ds_fill_thresh", 1000, "GLOBAL option that sets the number of objects threshold in a datastream scoreboard");
   if (do_object_thresh_check && pkt_stream.pkts.size() >= fill_thresh) 
      `vmm_warning(this.log, `vmm_sformatf("The number of objects in the scoreboard[%s] passes the specified threshold ( = %0d ) indicating a potential garbage collection/memory leak problem. Please be aware that there might be problem with response observer(s) or increase the threshold.", this.log.get_instance(), fill_thresh));


   pkt_stream.n_inserted++;
   if (!this.insert_recursed) begin
      vmm_sb_ds_pkts#(EXP) status = new(tmp_pkt, EXPECT, exp_stream_id, inp_stream_id);
      this.notify.indicate(INSERTED, status);
   end
   `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                 post_insert_internal(this, tmp_pkt, exp_stream_id, inp_stream_id));

   return 1;
endfunction: insert

function bit vmm_sb_ds_typed::remove(vmm_data          pkt,
                               vmm_sb_ds::kind_e kind = INPUT,
                               int               exp_stream_id = -1,
                               int               inp_stream_id = -1);

   vmm_sb_ds_exp_streams#(EXP) exp_streams;
   vmm_sb_ds_pkt_stream#(EXP)  pkt_stream;
   EXP tmp_pkt;
   string diff;
   if (kind == EITHER) begin
      `vmm_error(this.log, "vmm_sb_ds::remove() called with EITHER packet kind");
      return 0;
   end
   if(!$cast(tmp_pkt,pkt)) begin
      `vmm_error(this.log,"vmm_sb_ds::remove. Incompatiable data type used. Used exp_remove or inp_remove");
   end

   if (inp_stream_id < 0) begin
      inp_stream_id = this.stream_id(pkt, INPUT);
   end
   if (this.Xdefine_stream_calledX) begin
      if (!Xinp_stream_descsX.exists(inp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::remove() called with undefined input stream #%0d",
                                        inp_stream_id));
         return 0;
      end
   end

   if (kind == INPUT) begin
      EXP out_pkts[];
      INP inp_temp;
      bit      rc = 1;
      
      `vmm_trace(this.log, $psprintf("Deleting INPUT packet from stream #%0d",
                                     inp_stream_id));
      `vmm_verbose(this.log, pkt.psdisplay("   "));

      if(!$cast(inp_temp,pkt)) begin
         `vmm_error(this.log,"vmm_sb_ds::remove. Incompatiable data type used. Use inp_remove or exp_remove");
         return 0;
      end
      void'(this.transform(inp_temp, out_pkts));
      foreach (out_pkts[i])  begin
        vmm_data data_temp;
        if(!$cast(data_temp,out_pkts[i])) begin
           `vmm_error(this.log,"vmm_sb_ds::remove.Incompatiable data type used. Use exp_remove or inp_remove");
           return 0;
        end
         rc |= this.remove(data_temp, EXPECT, exp_stream_id, inp_stream_id);
      end

      return rc;
   end

   // Must be an EXPECT packet
   if (exp_stream_id < 0) begin
      exp_stream_id = this.stream_id(pkt, EXPECT);
   end
   
   if (this.Xdefine_stream_calledX) begin
      if (!Xexp_stream_descsX.exists(exp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::remove() called with undefined expected stream #%0d",
                                        exp_stream_id));
         return 0;
      end
   end
   
   `vmm_trace(this.log, $psprintf("Deleting EXPECT packet from stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, pkt.psdisplay("   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      `vmm_error(this.log, $psprintf("vmm_sb_ds::remove(): Cannot find packet to remove: expected stream #%0d does not exist",
                                     exp_stream_id));
      return 0;
   end
   exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      `vmm_error(this.log, $psprintf("vmm_sb_ds::remove(): Cannot find packet to remove: stream #%0d->#%0d does not exist.",
                                     inp_stream_id, exp_stream_id));
      return 0;
   end
   pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   foreach (pkt_stream.pkts[i]) begin
`ifndef DS_SB_PRINT_MISMATCH
      if (this.compare(tmp_pkt, pkt_stream.pkts[i])) begin
`else
      if (this.compare(tmp_pkt, pkt_stream.pkts[i],diff)) begin
`endif
         pkt_stream.pkts.delete(i);
         if (pkt_stream.pkts.size() == 0) begin
            // The entire scoreboard might be empty!
            if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
         end
         return 1;
      end
   end

   `vmm_error(this.log, "vmm_sb_ds::remove(): Cannot find packet to remove");

   return 0;
endfunction: remove

function bit vmm_sb_ds_typed::inp_remove(INP           pkt,
                               int               exp_stream_id = -1,
                               int               inp_stream_id = -1);
   EXP exp_pkt[] ;
   inp_remove = 0;
   if(inp_stream_id < 0 ) 
      inp_stream_id = this.inp_stream_id(pkt);
   void'(this.transform(pkt,exp_pkt));
   if(exp_pkt.size > 0 ) begin
      foreach(exp_pkt[i])
         inp_remove = this.exp_remove(exp_pkt[i],  exp_stream_id, inp_stream_id);
   end
   else
     `vmm_error(this.log,"vmm_sb_ds::inp_remove:Cannot transform INPUT pkt to EXPECTED pkt");
   return inp_remove;

endfunction: inp_remove

function bit vmm_sb_ds_typed::exp_remove(EXP          pkt,
                               int               exp_stream_id = -1,
                               int               inp_stream_id = -1);

   vmm_sb_ds_exp_streams#(EXP) exp_streams;
   vmm_sb_ds_pkt_stream#(EXP)  pkt_stream;
   string diff;

   if (inp_stream_id < 0) begin
      inp_stream_id = this.exp_stream_id(pkt); 
   end
   if (this.Xdefine_stream_calledX) begin
      if (!Xinp_stream_descsX.exists(inp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::remove() called with undefined input stream #%0d",
                                        inp_stream_id));
         return 0;
      end
   end

   // Must be an EXPECT packet
   if (exp_stream_id < 0) begin
      exp_stream_id = this.exp_stream_id(pkt);
   end
   
   if (this.Xdefine_stream_calledX) begin
      if (!Xexp_stream_descsX.exists(exp_stream_id)) begin
         `vmm_error(this.log, $psprintf("vmm_sb_ds::remove() called with undefined expected stream #%0d",
                                        exp_stream_id));
         return 0;
      end
   end
   
   `vmm_trace(this.log, $psprintf("Deleting EXPECT packet from stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, object_policy::psdisplay(pkt,"   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      `vmm_error(this.log, $psprintf("vmm_sb_ds::remove(): Cannot find packet to remove: expected stream #%0d does not exist",
                                     exp_stream_id));
      return 0;
   end
   exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      `vmm_error(this.log, $psprintf("vmm_sb_ds::remove(): Cannot find packet to remove: stream #%0d->#%0d does not exist.",
                                     inp_stream_id, exp_stream_id));
      return 0;
   end
   pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   foreach (pkt_stream.pkts[i]) begin
`ifndef DS_SB_PRINT_MISMATCH
      if (this.compare(pkt, pkt_stream.pkts[i])) begin
`else
      if (this.compare(pkt, pkt_stream.pkts[i], diff)) begin
`endif
         pkt_stream.pkts.delete(i);
         if (pkt_stream.pkts.size() == 0) begin
            // The entire scoreboard might be empty!
            if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
         end
         return 1;
      end
   end

   `vmm_error(this.log, "vmm_sb_ds::remove(): Cannot find packet to remove");

   return 0;
endfunction: exp_remove

function bit vmm_sb_ds_typed::transform(input  INP in_pkt,
                                  output EXP out_pkts[]);
   EXP temp;
   if($cast(temp,in_pkt)) begin
      out_pkts = new[1];
      out_pkts[0] = temp;
   end
   else begin
      `vmm_error(this.log,"Cannot perfrom transform operation. Please provide an implementation of transform method in vmm_sb_ds extension");
      return 0;
   end
endfunction: transform


function bit vmm_sb_ds_typed::match(EXP actual,
                              EXP expected);
   return this.quick_compare(actual, expected);
endfunction: match

function bit vmm_sb_ds_typed::quick_compare(EXP actual,
                                      EXP expected);
   return 1;
endfunction: quick_compare

function bit vmm_sb_ds_typed::compare(EXP actual,
                                EXP expected
`ifdef DS_SB_PRINT_MISMATCH
                               , ref string diff 
`endif
                                );
   string _diff;
   if (this.quick_compare(actual, expected)) begin
         return object_policy::compare(actual,expected, _diff);

   end
`ifdef DS_SB_PRINT_MISMATCH
   diff = _diff;
`endif

endfunction: compare

function bit vmm_sb_ds_typed::expect_with_losses(input  EXP pkt,
                                           output EXP matched,
                                           output EXP lost[],
                                           input  int      exp_stream_id = -1,
                                           input  int      inp_stream_id = -1,
                                           input  bit      silent = 0);

   vmm_sb_ds_exp_streams#(EXP) exp_streams;
   vmm_sb_ds_pkt_stream#(EXP)  pkt_stream;
   int                   match_idx;
   string                diff;

   if(pkt == null)
   begin
     `vmm_error(this.log,"Null vmm_data pointer provided to vmm_sb_ds::expect_with_losses");
     return 0;
   end

   matched = null;
   lost = new [0];

   if (inp_stream_id < 0) begin
      vmm_data tmp_data;
      if($cast(tmp_data,pkt))
         inp_stream_id = this.stream_id(tmp_data,INPUT);
      else
         inp_stream_id = this.exp_stream_id(pkt); 
   end
   if (exp_stream_id < 0) begin
      vmm_data tmp_data;
      if($cast(tmp_data,pkt))
         exp_stream_id = this.stream_id(tmp_data,EXPECT);
      else
         exp_stream_id = this.exp_stream_id(pkt);
   end

   `vmm_debug(this.log, $psprintf("Looking for packet on stream #%0d->#%0d",
                                  inp_stream_id, exp_stream_id));
   `vmm_verbose(this.log, object_policy::psdisplay(pkt,"   "));

   if (!this.Xexp_streamsX.exists(exp_stream_id)) begin
      // Not found because the output stream does not exist!
      vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                       not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, $psprintf("With-loss packet was not found: EXPECT stream #%0d does not exist.", exp_stream_id));
      end
      return 0;
   end
   exp_streams = this.Xexp_streamsX[exp_stream_id];

   if (!exp_streams.pkt_streams.exists(inp_stream_id)) begin
      // Not found because the input stream does not exist!
      vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                       not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, $psprintf("With-loss packet was not found: Stream #%0d->%0d does not exist.", inp_stream_id, exp_stream_id));
      end
      return 0;
   end
   pkt_stream = exp_streams.pkt_streams[inp_stream_id];

   if (pkt_stream.pkts.size() == 0) begin
      // Not found because the packet stream is empty!
      vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                       not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         pkt_stream.n_not_found += n;
         `vmm_error(this.log, $psprintf("With-loss packet was not found: Stream #%0d->%0d is empty.", inp_stream_id, exp_stream_id));
      end
      return 0;
   end      

   `ifdef VCS
   foreach (pkt_stream.pkts[i]) begin
   `else
   for(int i=0; i<pkt_stream.pkts.size(); i++) begin
   `endif   
      if (this.match(pkt, pkt_stream.pkts[i])) begin
         // We have a match!
         matched = pkt_stream.pkts[i];
         match_idx = i;
         break;
      end
   end
   if (matched == null) begin
      // Not found because no packet matched
      vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(NOT_FOUND, status);
      `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                       not_found_internal(this, pkt, exp_stream_id, inp_stream_id, n));

      if (!silent) begin
         this.n_not_found += n;
         `vmm_error(this.log, {"With-loss packet was not matched:\n",
                               object_policy::psdisplay(pkt,"   ")});
      end
      return 0;
   end


   // Everything between the matching packet and the head
   // of the packet stream is assumed to have been lost
   if (match_idx > 0) begin
      lost = new [match_idx];
      foreach (lost[i]) begin
         lost[i] = pkt_stream.pkts[i];
      end

      begin
         vmm_sb_ds_pkts#(EXP)status = new(null, EXPECT, exp_stream_id, inp_stream_id);
         int n = lost.size();

         status.pkts = new [lost.size()] (lost);
         this.notify.indicate(DROPPED, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          dropped_internal(this, status.pkts, exp_stream_id, inp_stream_id, n));
         if (!silent) pkt_stream.n_dropped += n;
      end
   end
   repeat (match_idx + 1) void'(pkt_stream.pkts.pop_front());
   if (pkt_stream.pkts.size() == 0) begin
      // The entire scoreboard might be empty!
      if (this.get_n_pending() == 0) this.notify.indicate(EMPTY);
   end


`ifndef DS_SB_PRINT_MISMATCH
   if (!this.compare(pkt, matched)) begin
      // Mis-match!
       `vmm_trace(this.log, $psprintf("packet mismatched expected packet in stream #%0d->#%0d\n%s\n%s",
                                  inp_stream_id, exp_stream_id,
                                  object_policy::psdisplay(pkt,"   Actual:"),
                                  object_policy::psdisplay(matched,"   Msmtch:")));
`else
   if (!this.compare(pkt, matched,diff)) begin
      // Mis-match!
       `vmm_trace(this.log, $psprintf("packet mismatched expected packet in stream #%0d->#%0d\n with mismatched properties \n%s \n%s\n%s",
                                  inp_stream_id, exp_stream_id,diff,
                                  object_policy::psdisplay(pkt,"   Actual:"),
                                  object_policy::psdisplay(matched,"   Msmtch:")));
`endif


      begin
         vmm_sb_ds_pkts#(EXP)status = new(null, EXPECT, exp_stream_id, inp_stream_id);
         int n = 1;

         status.pkts = new [2];
         status.pkts[0] = pkt;
         status.pkts[1] = matched;

         this.notify.indicate(MISMATCHED, status);
         `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                          mismatched_internal(this, pkt, exp_stream_id, inp_stream_id, n));
         if (!silent) pkt_stream.n_mismatched += n;
      end

      if (!silent) begin
         `vmm_error(this.log, $psprintf("With-loss packet was not found"));
      end
      return 0;
   end

   begin
      vmm_sb_ds_pkts#(EXP)status = new(pkt, EXPECT, exp_stream_id, inp_stream_id);
      int n = 1;

      this.notify.indicate(MATCHED, status);
      `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                       matched_internal(this, pkt, exp_stream_id, inp_stream_id, n));
      if (!silent) pkt_stream.n_matched += n;
   end

   return 1;
endfunction: expect_with_losses

function void vmm_sb_ds_typed::write_inp(int id=-1, INP trans);
   `vmm_error(this.log,"vmm_sb_ds class function write_inp is not extended.");
endfunction
   
function void vmm_sb_ds_typed::write_exp(int id=-1, EXP trans);
   `vmm_error(this.log,"vmm_sb_ds class function write_exp is not extended.");
endfunction

function void vmm_sb_ds_typed::flush();
   this.Xinp_stream_descsX.delete();
   this.Xexp_stream_descsX.delete();
   this.Xexp_streamsX.delete();
   this.Xdefine_stream_calledX = 0;

   this.n_not_found = 0;
   this.insert_recursed = 0;

   this.notify.indicate(EMPTY);
endfunction: flush

function void vmm_sb_ds_typed::prepend_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy) cb);
   if (cb == null) begin
      `vmm_error(this.log, "Attempting to prepend a NULL callback extension");
      return;
   end

   foreach(this.callbacks[i]) begin
      if (this.callbacks[i] == cb) begin
         `vmm_warning(this.log, "Callback has already been registered");
         return;
      end
   end
   //Prepend new callback
   this.callbacks.push_front(cb);
endfunction: prepend_callback


function void vmm_sb_ds_typed::append_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy) cb);
   if (cb == null) begin
      `vmm_error(this.log, "Attempting to append a NULL callback extension");
      return;
   end

   foreach(this.callbacks[i]) begin
      if (this.callbacks[i] == cb) begin
         `vmm_warning(this.log, "Callback has already been registered");
         return;
      end
   end
   //Append new callback
   this.callbacks.push_back(cb);
endfunction: append_callback


function void vmm_sb_ds_typed::unregister_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy) cb);
   foreach(this.callbacks[i]) begin
      if (this.callbacks[i] == cb) begin
         // Unregister it
         this.callbacks.delete(i);
         return;
      end
   end

   `vmm_warning(this.log, "Callback was not registered");
endfunction: unregister_callback


function int vmm_sb_ds_typed::get_n_inserted(int exp_stream_id = -1,
                                       int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter #(INP,EXP,object_policy)iter;
   iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream#(EXP) pkt_str;
      pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_inserted;
   end

   return n;
endfunction: get_n_inserted


function int vmm_sb_ds_typed::get_n_pending(int exp_stream_id = -1,
                                      int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter #(INP,EXP,object_policy)iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream#(EXP) pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.pkts.size();
   end

   return n;
endfunction: get_n_pending


function int vmm_sb_ds_typed::get_n_matched(int exp_stream_id = -1,
                                      int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter#(INP,EXP,object_policy) iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream #(EXP)pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_matched;
   end

   return n;
endfunction: get_n_matched


function int vmm_sb_ds_typed::get_n_mismatched(int exp_stream_id = -1,
                                         int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter #(INP,EXP,object_policy)iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream#(EXP) pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_mismatched;
   end

   return n;
endfunction: get_n_mismatched


function int vmm_sb_ds_typed::get_n_dropped(int exp_stream_id = -1,
                                      int inp_stream_id = -1);
   int n = 0;

   vmm_sb_ds_iter#(INP,EXP,object_policy) iter = new (this, exp_stream_id, inp_stream_id);
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream #(EXP)pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_dropped;
   end

   return n;
endfunction: get_n_dropped


function int vmm_sb_ds_typed::get_n_not_found(int exp_stream_id = -1,
                                        int inp_stream_id = -1);
   int n = 0;


   vmm_sb_ds_iter #(INP,EXP,object_policy)iter = new (this, exp_stream_id, inp_stream_id);

   while (iter.next()) begin
      vmm_sb_ds_pkt_stream#(EXP) pkt_str = iter.Xget_pkt_streamX();
      n += pkt_str.n_not_found;
   end

   if (exp_stream_id < 0 || inp_stream_id < 0) n += this.n_not_found;

   return n;
endfunction: get_n_not_found


function int vmm_sb_ds_typed::get_n_orphaned(int exp_stream_id = -1,
                                       int inp_stream_id = -1);

   vmm_sb_ds_iter#(INP,EXP,object_policy) iter = new (this, exp_stream_id, inp_stream_id);
   EXP pkts[$];
   int n = 0 ;
   while (iter.next()) begin
      vmm_sb_ds_pkt_stream#(EXP) pkt_stream = iter.Xget_pkt_streamX();

      // Not yet supported in SP1
      // pkts = '{pkts, pkt_stream.pkts};
      foreach (pkt_stream.pkts[i]) pkts.push_back(pkt_stream.pkts[i]);
   end

   if (pkts.size() > 0) begin
      vmm_sb_ds_pkts#(EXP)status = new(null, EXPECT, -1, -1);
      n = pkts.size();

      status.pkts = new [pkts.size()];
      foreach (pkts[i]) status.pkts[i] = pkts[i];
      this.notify.indicate(ORPHANED, status);
      `vmm_callback(vmm_sb_ds_callbacks#(INP,EXP,object_policy),
                       orphaned_internal(this, status.pkts,
                                exp_stream_id, inp_stream_id, n));
   end

   return n; 
endfunction: get_n_orphaned


function void vmm_sb_ds_typed::report(int exp_stream_id = -1,
                                int inp_stream_id = -1);
   vmm_sb_ds_iter#(INP,EXP,object_policy) iter = new (this, exp_stream_id, inp_stream_id);

   string s = this.log.get_instance();
   if (s.len() < 30) s = {s, {(30 - s.len()){" "}}};
   else if (s.len() > 30) s = s.substr(0, 29);
          
   $write("+--------------------------------+------+------+------+------+------+------+\n");
   $write("| %s |%s|%s|%s|%s|%s|%s|\n", s,
          "Insert", "Matchd", "MsMtch", "Droppd", "NotFnd", "Orphan");
   $write("+--------------------------------+------+------+------+------+------+------+\n");

   while (iter.next()) begin
      s = iter.describe();
      if (s.len() < 30) s = {s, {(30 - s.len()){" "}}};
      else if (s.len() > 30) s = s.substr(0, 29);
      $write("| %s | %04d | %04d | %04d | %04d | %04d | %04d |\n", s,
             iter.get_n_inserted(), iter.get_n_matched(),
             iter.get_n_mismatched(), iter.get_n_dropped(),
             iter.get_n_not_found(), iter.get_n_orphaned());
   end
   $write("+--------------------------------+------+------+------+------+------+------+\n");
   $write("|                          TOTAL | %04d | %04d | %04d | %04d | %04d | %04d |\n",
          this.get_n_inserted(exp_stream_id, inp_stream_id),
          this.get_n_matched(exp_stream_id, inp_stream_id),
          this.get_n_mismatched(exp_stream_id, inp_stream_id),
          this.get_n_dropped(exp_stream_id, inp_stream_id),
          this.get_n_not_found(exp_stream_id, inp_stream_id),
          this.get_n_orphaned(exp_stream_id, inp_stream_id));
   $write("+--------------------------------+------+------+------+------+------+------+\n\n");
endfunction: report


function void vmm_sb_ds_typed::describe();
   vmm_sb_ds_iter#(INP,EXP,object_policy) iter = this.new_sb_iter();

   $write("Streams in Data Stream Scoreboard \"%s\":\n",
          this.log.get_instance());

   while (iter.next()) begin
      $write("   %s\n", iter.describe());
   end
endfunction: describe


function void vmm_sb_ds_typed::display(string prefix = "");
   $write("%sContent of Data Stream Scoreboard \"%s\":\n", prefix, 
          this.log.get_instance());

   if (this.Xparallel_streamsX) begin
      foreach (this.Xexp_streamsX[k]) begin
         vmm_sb_ds_exp_streams#(EXP) exp_str = this.Xexp_streamsX[k];
         vmm_sb_ds_pkt_stream#(EXP)  pkt_str = exp_str.pkt_streams[k];

         if (pkt_str == null) continue;

         $write("%s   Stream #%0d", prefix, k);
         if (this.Xexp_stream_descsX.exists(k)) begin
            $write(" (%s)", this.Xexp_stream_descsX[k]);
         end
         $write(":\n");

         foreach (pkt_str.pkts[i]) begin
            object_policy::display(pkt_str.pkts[i],{prefix, "      "});
         end
      end

      return;
   end

   foreach (this.Xexp_streamsX[k]) begin
      vmm_sb_ds_exp_streams#(EXP) exp_str = this.Xexp_streamsX[k];

      $write("%s   To stream #%0d", prefix, k);
      if (this.Xexp_stream_descsX.exists(k)) begin
         $write(" (%s)", this.Xexp_stream_descsX[k]);
      end
      $write(":\n");
      foreach (exp_str.pkt_streams[j]) begin
         vmm_sb_ds_pkt_stream#(EXP) pkt_str = exp_str.pkt_streams[j];

         $write("%s      From stream #%0d", prefix, j);
         if (this.Xinp_stream_descsX.exists(j)) begin
            $write(" (%s)", this.Xinp_stream_descsX[j]);
         end
         $write(":\n");
         foreach (pkt_str.pkts[i]) begin
            object_policy::display(pkt_str.pkts[i],{prefix, "      "});
         end
      end
   end
endfunction: display


`endif // VMM_SB_DS_SV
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


function vmm_sb_ds_iter::new(vmm_sb_ds_typed#(INP,EXP, object_policy) sb,
                             int       exp_stream_id,
                             int       inp_stream_id);
   this.sb         = sb;
   this.inp_str_id = inp_stream_id;
   this.exp_str_id = exp_stream_id;
   this.exp_str    = null;
   this.pkt_str    = null;
   this.is_valid   = 0;
endfunction: new
   

function bit vmm_sb_ds_iter::first();
   this.is_valid   = 0;
   return this.next();
endfunction: first


function bit vmm_sb_ds_iter::is_ok();
   return is_valid;
endfunction: is_ok


function bit vmm_sb_ds_iter::next();
   if (!this.is_valid) begin
      if (!this.next_exp_str()) begin
         // There is no applicable expected stream group
         return 0;
      end
      this.pkt_str = null;
   end

   do begin
      void'(this.next_pkt_str());
      if (this.pkt_str == null) begin
         if (!this.next_exp_str()) begin
            // Looks like we ran out of applicable expected stream groups
            this.is_valid = 0;
            return 0;
         end
      end
   end while (this.pkt_str == null || this.exp_str == null);

   this.is_valid = 1;
   return 1;
endfunction: next


function bit vmm_sb_ds_iter::next_exp_str();
   if (this.exp_str_id >= 0) begin
      // Iterator over a specific stream
      if (this.exp_str != null) begin
         // Looks like the end of the line!
         this.exp_str = null;
         return 0;
      end

      // This is the first iteration - go to specific streams
      if (!this.sb.Xexp_streamsX.exists(this.exp_str_id)) begin
         // Can't go to streams coz expected streams do not exist
         return 0;
      end

      this.exp_str_idx = this.exp_str_id;
      this.exp_str = this.sb.Xexp_streamsX[this.exp_str_id];
      return 1;
   end

   // Iterator over all streams
   if (this.exp_str == null) begin
      // This is the first iteration - go to first set of streams
      if (!this.sb.Xexp_streamsX.first(this.exp_str_idx)) begin
         // There are no expected streams to iterate over
         return 0;
      end
      this.exp_str = this.sb.Xexp_streamsX[this.exp_str_idx];
      return 1;
   end

   // Move on to the next set of streams
   if (!this.sb.Xexp_streamsX.next(this.exp_str_idx)) begin
      // Looks like the end of the line!
      this.exp_str = null;
      return 0;
   end
   this.exp_str = this.sb.Xexp_streamsX[this.exp_str_idx];
   return 1;
endfunction: next_exp_str


function bit vmm_sb_ds_iter::next_pkt_str();

   if (this.exp_str == null) begin
      `vmm_fatal(this.sb.log, "Internal Error: next_inp_str() called with no selected expected streams");
      return 0;
   end

   if (this.inp_str_id >= 0) begin
      // Iterator over a specific stream
      if (this.pkt_str != null) begin
         // Looks like the end of the line!
         this.pkt_str = null;
         return 0;
      end

      // This is the first iteration - go to specific streams
      if (!this.exp_str.pkt_streams.exists(this.inp_str_id)) begin
         // Can't go to stream coz input stream do not exist
         return 0;
      end

      this.pkt_str_idx = this.inp_str_id;
      this.pkt_str = this.exp_str.pkt_streams[this.inp_str_id];
      return 1;
   end

   // Iterator over all streams
   if (this.pkt_str == null) begin
      // This is the first iteration - go to first set of streams
      if (!this.exp_str.pkt_streams.first(this.pkt_str_idx)) begin
         // There are no input streams to iterate over
         return 0;
      end
      this.pkt_str = this.exp_str.pkt_streams[this.pkt_str_idx];
      return 1;
   end

   // Move on to the input stream
   if (!this.exp_str.pkt_streams.next(this.pkt_str_idx)) begin
      // Looks like the end of the line!
      this.pkt_str = null;
      return 0;
   end
   this.pkt_str = this.exp_str.pkt_streams[this.pkt_str_idx];
   return 1;
endfunction: next_pkt_str


function bit vmm_sb_ds_iter::last();
   this.is_valid   = 0;
   return this.prev();
endfunction: last


function bit vmm_sb_ds_iter::prev();
   if (!this.is_valid) begin
      if (!this.prev_exp_str()) begin
         // There is no applicable expected stream group
         return 0;
      end
      this.pkt_str = null;
   end

   do begin
      void'(this.prev_pkt_str());
      if (this.pkt_str == null) begin
         if (!this.prev_exp_str()) begin
            // Looks like we ran out of applicable expected stream groups
            this.is_valid = 0;
            return 0;
         end
      end
   end while (this.pkt_str == null || this.exp_str == null);

   this.is_valid = 1;
   return 1;
endfunction: prev


function bit vmm_sb_ds_iter::prev_exp_str();
   if (this.exp_str_id >= 0) begin
      // Iterator over a specific stream

      if (this.exp_str != null) begin
         // Looks like the end of the line!
         this.exp_str = null;
         return 0;
      end

      // This is the first iteration - go to specific streams
      if (!this.sb.Xexp_streamsX.exists(this.exp_str_id)) begin
         // Can't go to streams coz expected streams do not exist
         return 0;
      end

      this.exp_str = this.sb.Xexp_streamsX[this.exp_str_id];
      return 1;
   end

   // Iterator over all streams
   if (this.exp_str == null) begin
      // This is the first iteration - go to first set of streams
      if (!this.sb.Xexp_streamsX.last(this.exp_str_idx)) begin
         // There are no expected streams to iterate over
         return 0;
      end
      this.exp_str = this.sb.Xexp_streamsX[this.exp_str_idx];
      return 1;
   end

   // Move on to the prev set of streams
   if (!this.sb.Xexp_streamsX.prev(this.exp_str_idx)) begin
      // Looks like the end of the line!
      this.exp_str = null;
      return 0;
   end
   this.exp_str = this.sb.Xexp_streamsX[this.exp_str_idx];
   return 1;
endfunction: prev_exp_str


function bit vmm_sb_ds_iter::prev_pkt_str();

   if (this.exp_str == null) begin
      `vmm_fatal(this.sb.log, "Internal Error: prev_inp_str() called with no selected expected streams");
      return 0;
   end

   if (this.inp_str_id >= 0) begin
      // Iterator over a specific stream

      if (this.pkt_str != null) begin
         // Looks like the end of the line!
         this.pkt_str = null;
         return 0;
      end

      // This is the first iteration - go to specific streams
      if (!this.exp_str.pkt_streams.exists(this.inp_str_id)) begin
         // Can't go to stream coz input stream do not exist
         return 0;
      end

      this.pkt_str = this.exp_str.pkt_streams[this.inp_str_id];
      return 1;
   end

   // Iterator over all streams
   if (this.pkt_str == null) begin
      // This is the first iteration - go to first set of streams
      if (!this.exp_str.pkt_streams.last(this.pkt_str_idx)) begin
         // There are no input streams to iterate over
         return 0;
      end
      this.pkt_str = this.exp_str.pkt_streams[this.pkt_str_idx];
      return 1;
   end

   // Move on to the input stream
   if (!this.exp_str.pkt_streams.prev(this.pkt_str_idx)) begin
      // Looks like the end of the line!
      this.pkt_str = null;
      return 0;
   end
   this.pkt_str = this.exp_str.pkt_streams[this.pkt_str_idx];
   return 1;
endfunction: prev_pkt_str


function int vmm_sb_ds_iter::length();
   int n = 0;

   foreach (this.sb.Xexp_streamsX[i]) begin
      n += this.sb.Xexp_streamsX[i].pkt_streams.num();
   end
   
   return n;
endfunction: length


function int vmm_sb_ds_iter::pos();
   int n = 0;

   if (!this.is_valid) return -1;

   foreach (this.sb.Xexp_streamsX[i]) begin
      if (i == this.exp_str_idx) begin
         vmm_sb_ds_exp_streams#(EXP) exp_str = this.sb.Xexp_streamsX[i];
         foreach (exp_str.pkt_streams[j]) begin
            if (j == this.pkt_str_idx) return n;
            n++;
         end
         
         this.is_valid = 0;
         return -1;
      end
      n += this.sb.Xexp_streamsX[i].pkt_streams.num();
   end

   this.is_valid = 0;
   return -1;
endfunction: pos


function int vmm_sb_ds_iter::inp_stream_id();
   return (this.is_valid) ? this.pkt_str_idx : -1;
endfunction: inp_stream_id


function int vmm_sb_ds_iter::exp_stream_id();
   return (this.is_valid) ? this.exp_str_idx : -1;
endfunction: exp_stream_id


function string vmm_sb_ds_iter::describe();
   bit [1:0] s;

   if (!this.is_valid) begin
      return "Iterator on invalid stream";
   end

   if (this.sb.Xparallel_streamsX) begin
      return this.sb.Xinp_stream_descsX[this.pkt_str_idx];
   end

   s[1] = this.sb.Xinp_stream_descsX.exists(this.pkt_str_idx);
   s[0] = this.sb.Xexp_stream_descsX.exists(this.exp_str_idx);

   case (s)
     2'b00: return $psprintf("Stream #%0d->#%0d", this.pkt_str_idx,
                             this.exp_str_idx);
     2'b10: return this.sb.Xinp_stream_descsX[this.pkt_str_idx];
     2'b01: return this.sb.Xexp_stream_descsX[this.exp_str_idx];
     2'b11: if (this.sb.Xinp_stream_descsX[this.pkt_str_idx] ==
                this.sb.Xexp_stream_descsX[this.exp_str_idx]) begin
               return this.sb.Xexp_stream_descsX[this.exp_str_idx];
            end
            else begin
               return {this.sb.Xinp_stream_descsX[this.pkt_str_idx], "->",
                       this.sb.Xexp_stream_descsX[this.exp_str_idx]};
            end
   endcase       
endfunction: describe


function int vmm_sb_ds_iter::get_n_inserted();
   return this.pkt_str.n_inserted;
endfunction: get_n_inserted


function int vmm_sb_ds_iter::get_n_pending();
   return this.pkt_str.pkts.size();
endfunction: get_n_pending


function int vmm_sb_ds_iter::get_n_matched();
   return this.pkt_str.n_matched;
endfunction: get_n_matched


function int vmm_sb_ds_iter::get_n_mismatched();
   return this.pkt_str.n_mismatched;
endfunction: get_n_mismatched


function int vmm_sb_ds_iter::get_n_dropped();
   return this.pkt_str.n_dropped;
endfunction: get_n_dropped


function int vmm_sb_ds_iter::get_n_not_found();
   return this.pkt_str.n_not_found;
endfunction: get_n_not_found


function int vmm_sb_ds_iter::get_n_orphaned();
   return this.pkt_str.pkts.size();
endfunction: get_n_orphaned


function int vmm_sb_ds_iter::incr_n_inserted(int delta);
   this.pkt_str.n_inserted += delta;
   if (this.pkt_str.n_inserted < 0) this.pkt_str.n_inserted = 0;
   return this.pkt_str.n_inserted;
endfunction

function int vmm_sb_ds_iter::incr_n_pending(int delta);
   return 0;
endfunction

function int vmm_sb_ds_iter::incr_n_matched(int delta);
   this.pkt_str.n_matched += delta;
   if (this.pkt_str.n_matched < 0) this.pkt_str.n_matched = 0;
   return this.pkt_str.n_matched;
endfunction


function int vmm_sb_ds_iter::incr_n_mismatched(int delta);
   this.pkt_str.n_mismatched += delta;
   if (this.pkt_str.n_mismatched < 0) this.pkt_str.n_mismatched = 0;
   return this.pkt_str.n_mismatched;
endfunction


function int vmm_sb_ds_iter::incr_n_dropped(int delta);
   this.pkt_str.n_dropped += delta;
   if (this.pkt_str.n_dropped < 0) this.pkt_str.n_dropped = 0;
   return this.pkt_str.n_dropped;
endfunction


function int vmm_sb_ds_iter::incr_n_not_found(int delta);
   this.pkt_str.n_not_found += delta;
   if (this.pkt_str.n_not_found < 0) this.pkt_str.n_not_found = 0;
   return this.pkt_str.n_not_found;
endfunction

function int vmm_sb_ds_iter::incr_n_orphaned(int delta);
   return 0;
endfunction

function int vmm_sb_ds_iter::delete();
   int n = 0;
   int exp_idx, pkt_idx;
   vmm_sb_ds_exp_streams#(EXP) exp_str;
   vmm_sb_ds_pkt_stream#(EXP)  pkt_str;

   if (!this.is_valid) return -1;

   n = this.pkt_str.pkts.size();
   exp_idx = this.exp_str_idx;
   exp_str = this.exp_str;
   pkt_idx = this.pkt_str_idx;
   pkt_str = this.pkt_str;
   
   void'(this.next());

`ifdef VCS2006_06
   // Work-around for NYI feature in VCS2006.06
   // but IEEE 1800-2009 compliant
   pkt_str.pkts.delete();
`else
   // Works in VCS2008.03 or later
   // IEEE 1800-2005 compliant
   pkt_str.pkts = {};
`endif
   exp_str.pkt_streams.delete(pkt_idx);
   if (this.sb.Xinp_stream_descsX.exists(pkt_idx)) begin
      this.sb.Xinp_stream_descsX.delete(pkt_idx);
   end

   if (exp_str.pkt_streams.num() == 0) begin
      this.sb.Xexp_streamsX.delete(exp_idx);
      if (this.sb.Xexp_stream_descsX.exists(exp_idx)) begin
         this.sb.Xexp_stream_descsX.delete(exp_idx);
      end
   end

   // The entire scoreboard might be empty!
   if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds_typed#(INP,EXP, object_policy)::EMPTY);

   return n;
endfunction: delete


function void vmm_sb_ds_iter::display(string prefix = "");
   if (!this.is_valid) begin
      $write("%s** Iterator not on valid stream **\n", prefix);
   end

   $write("%sStream: %s\n", prefix, this.describe());
   foreach (this.pkt_str.pkts[i]) begin
      object_policy::display(this.pkt_str.pkts[i],{prefix, "   "});
   end
endfunction: display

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


class vmm_sb_ds_stream_iter#(type INP=vmm_data, type EXP=INP, object_policy = vmm_data_object_policy);

   local vmm_sb_ds_typed#(INP,EXP, object_policy) sb;
   local int       exp_id;
   local int       inp_id;

   local vmm_sb_ds_pkt_stream#(EXP) str;
   local int                  idx;

   local bit is_valid;

   extern /*local*/ function new(vmm_sb_ds_typed#(INP,EXP, object_policy)            sb,
                                 vmm_sb_ds_pkt_stream#(EXP) str,
                                 int                  exp_id,
                                 int                  inp_id);
                                 

   extern function bit first();
   extern function bit is_ok();
   extern function bit next();
   extern function bit last();
   extern function bit prev();

   extern function int inp_stream_id();
   extern function int exp_stream_id();
   extern function string describe();
   extern function int length();

   function EXP data();
   	  if (idx >= this.str.pkts.size()) this.is_valid = 0;
      `ifndef VCS
         if(this.is_valid)
            return  this.str.pkts[idx];
         else return null;
      `else
         return (this.is_valid) ? this.str.pkts[idx] : null;
      `endif
   endfunction: data
   extern function int pos();
   extern function bit find(EXP pkt);
   extern function void prepend(EXP pkt);
   extern function void append(EXP pkt);

   function EXP delete();
      EXP pkt;

      if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
      if (!this.is_valid) begin
         this.idx = -1;
         return null;
      end

      pkt = this.str.pkts[this.idx];
      this.str.pkts.delete(this.idx);

      if (this.str.pkts.size() == 0) begin
         // The entire scoreboard might be empty!
         if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds_typed#(INP,EXP, object_policy)::EMPTY);
      end

      return pkt;
   endfunction: delete

   extern function int flush();
   extern function int preflush();
   extern function int postflush();

   function vmm_sb_ds_stream_iter#(INP,EXP, object_policy) copy();
   
      vmm_sb_ds_stream_iter#(INP,EXP, object_policy) iter = new(this.sb, this.str,
                                       this.exp_id, this.inp_id);
   
      iter.idx = this.idx;
      iter.is_valid = this.is_valid;
   
      return iter;
   endfunction: copy

endclass: vmm_sb_ds_stream_iter


function vmm_sb_ds_stream_iter::new(vmm_sb_ds_typed#(INP,EXP, object_policy)            sb,
                                    vmm_sb_ds_pkt_stream#(EXP) str,
                                    int                  exp_id,
                                    int                  inp_id);
   if (str == null) begin
      vmm_sb_ds_exp_streams#(EXP) exp_strs = null;

      if (exp_id < 0) begin
         if (sb.Xexp_streamsX.num() != 0) begin
            `vmm_error(sb.log, "Cannot create stream iterator on unspecified expected stream: More than one stream exists");
            str = null;
         end
         else begin
            void'(sb.Xexp_streamsX.first(exp_id));
            exp_strs = sb.Xexp_streamsX[exp_id];
         end
      end
      else begin
         if (!sb.Xexp_streamsX.exists(exp_id)) begin
            `vmm_error(sb.log, $psprintf("Cannot create stream iterator on expected stream #%0d: Stream does not exist", exp_id));
            str = null;
         end
         else begin
            exp_strs = sb.Xexp_streamsX[exp_id];
         end
      end

      if (inp_id < 0 && exp_strs != null) begin
         if (exp_strs.pkt_streams.num() != 0) begin
            `vmm_error(sb.log, "Cannot create stream iterator on unspecified input stream: More than one stream exists");
            str = null;
         end
         else begin
            void'(exp_strs.pkt_streams.first(inp_id));
            str = exp_strs.pkt_streams[inp_id];
         end
      end
      else begin
         if (!exp_strs.pkt_streams.exists(inp_id)) begin
            `vmm_error(sb.log, $psprintf("Cannot create stream iterator on input stream #%0d: Stream does not exist", inp_id));
            str = null;
         end
         else begin
            str = exp_strs.pkt_streams[inp_id];
         end
      end
   end

   this.sb       = sb;
   this.str      = str;
   this.exp_id   = exp_id;
   this.inp_id   = inp_id;
   this.idx      = -1;
   this.is_valid = 0;
endfunction: new


function bit vmm_sb_ds_stream_iter::first();
   this.is_valid = 0;
   return this.next();
endfunction: first

function bit vmm_sb_ds_stream_iter::is_ok();
   return is_valid ;
endfunction: is_ok


function bit vmm_sb_ds_stream_iter::next();
   if (str.pkts.size() == 0) begin
      this.idx = -1;
      this.is_valid = 0;
      return 0;
   end

   if (!this.is_valid) begin
      this.idx = 0;
      this.is_valid = 1;
      return 1;
   end

   idx++;

   if (idx < this.str.pkts.size()) begin
      return 1;
   end

   this.idx = -1;
   this.is_valid = 0;

   return 0;
endfunction: next


function bit vmm_sb_ds_stream_iter::last();
   this.is_valid = 0;
   return this.prev();   
endfunction: last


function bit vmm_sb_ds_stream_iter::prev();
   if (str.pkts.size() == 0) begin
      this.idx = -1;
      this.is_valid = 0;
      return 0;
   end

   if (!this.is_valid) begin
      this.idx = this.str.pkts.size() - 1;
      this.is_valid = 1;
      return 1;
   end

   idx--;

   if (idx >= 0) begin
      return 1;
   end

   this.idx = -1;
   this.is_valid = 0;

   return 0;
endfunction: prev


function int vmm_sb_ds_stream_iter::inp_stream_id();
   return this.inp_id;
endfunction: inp_stream_id


function int vmm_sb_ds_stream_iter::exp_stream_id();
   return this.exp_id;   
endfunction: exp_stream_id


function string vmm_sb_ds_stream_iter::describe();
   return "No description";
endfunction: describe


function int vmm_sb_ds_stream_iter::length();
   return this.str.pkts.size();
endfunction: length

function int vmm_sb_ds_stream_iter::pos();
   return idx;   
endfunction: pos


function bit vmm_sb_ds_stream_iter::find(EXP pkt);
  string diff;
  if(pkt == null)
  begin
    `vmm_error(sb.log,"Provided null pointer to vmm_sb_ds_stream_iter::find()"); 
    return 0;
  end

   foreach (this.str.pkts[i]) begin
`ifndef DS_SB_PRINT_MISMATCH
      if (this.sb.compare(pkt, this.str.pkts[i])) begin
`else
      if (this.sb.compare(pkt, this.str.pkts[i], diff)) begin
`endif
         idx = i;
         return 1;
      end
   end
   
   return 0;
endfunction: find


function void vmm_sb_ds_stream_iter::prepend(EXP pkt);

  if(pkt == null)
  begin
    `vmm_error(sb.log,"Provided null pointer to vmm_sb_ds_stream_iter::prepend()"); 
    return;
  end

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.str.pkts.push_front(pkt);
      this.idx = -1;
      return;
   end

   this.str.pkts.insert(this.idx, pkt);
   this.idx++;

   this.sb.notify.reset(vmm_sb_ds_typed#(INP,EXP, object_policy)::EMPTY);
endfunction: prepend


function void vmm_sb_ds_stream_iter::append(EXP pkt);
  if(pkt == null)
  begin
    `vmm_error(sb.log,"Provided null pointer to vmm_sb_ds_stream_iter::append()"); 
    return;
  end

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.str.pkts.push_back(pkt);
      this.idx = -1;
      return;
   end

   if (this.idx == this.str.pkts.size()-1) begin
      this.str.pkts.push_back(pkt);
      return;
   end
   this.str.pkts.insert(this.idx+1, pkt);

   this.sb.notify.reset(vmm_sb_ds_typed#(INP,EXP, object_policy)::EMPTY);
endfunction: append

function int vmm_sb_ds_stream_iter::flush();
   int n = this.str.pkts.size();

`ifdef VCS2006_06
   // Work-around for NYI feature in VCS2006.06
   // but IEEE 1800-2009 compliant
   this.str.pkts.delete();
`else
   // Works in VCS2008.03 or later
   // IEEE 1800-2005 compliant
   this.str.pkts = {};
`endif

   // The entire scoreboard might be empty!
   if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds_typed#(INP,EXP, object_policy)::EMPTY);

   return n;
endfunction: flush


function int vmm_sb_ds_stream_iter::preflush();
   int n = 0;

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.idx = -1;
      return -1;
   end

   n = this.idx;
   if (n > 0) begin
      this.str.pkts = this.str.pkts[this.idx:$];
      this.idx = 0;
   end
   
   if (this.str.pkts.size() == 0) begin
      // The entire scoreboard might be empty!
      if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds_typed#(INP,EXP, object_policy)::EMPTY);
   end

   return n;
endfunction: preflush


function int vmm_sb_ds_stream_iter::postflush();
   int n = 0;

   if (this.idx >= this.str.pkts.size()) this.is_valid = 0;
   if (!this.is_valid) begin
      this.idx = -1;
      return -1;
   end

   n = (this.str.pkts.size()-1) - this.idx;
   if (n > 0) begin
      this.str.pkts = this.str.pkts[0:this.idx];
   end
   
   if (this.str.pkts.size() == 0) begin
      // The entire scoreboard might be empty!
      if (this.sb.get_n_pending() == 0) this.sb.notify.indicate(vmm_sb_ds_typed#(INP,EXP, object_policy)::EMPTY);
   end

   return n;
endfunction: postflush


`endif // VMM_SB_SKIP
`endif // VMM_SB__SV
`endif
