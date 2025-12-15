//-------------------------------------------------------------
//    Copyright 2011 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
// SYNOPSYS CONFIDENTIAL - This is an unpublished, proprietary work of 
// Synopsys, Inc., and is fully protected under copyright and trade 
// secret laws. You may not view, use, disclose, copy, or distribute this 
// file or any information contained herein except pursuant to a valid 
// written license from Synopsys. 
//
//-------------------------------------------------------------

`ifndef OVM_VCS_RECORD_INTERFACE
`define OVM_VCS_RECORD_INTERFACE

//----------------------------------------------------------------------------
// Functions to record transactions
// Should be used in conjunction with +OVM_TR_RECORD run-time switch 
//----------------------------------------------------------------------------

`undef OVM_RECORD_INTERFACE
`define OVM_RECORD_INTERFACE //prohibits OVM from using ovm_misc.sv empty functions

   import msglog_pkg::*;
   
//----------------------------------------------------------------------------
// OVM Recording Interface as defined in ./base/ovm_misc.sv (v2.0.3) 
//
// - Plumbing added for VCS $msglog recording and text recording
//----------------------------------------------------------------------------

// ovm_create_fiber
// ----------------
 function integer ovm_create_fiber (string name,
                                   string t,
                                   string scope);
  string scope_with_name;

  if (!$test$plusargs("OVM_TR_RECORD")) return 0;

//  if (scope != "") scope_with_name = {scope, ".", name};
  if (scope != "") 
    scope_with_name = scope;
  else 
    scope_with_name = name;

  ovm_create_fiber = create_stream(scope_with_name);

  return ovm_create_fiber;
endfunction

// ovm_set_index_attribute_by_name
// -------------------------------
 function void ovm_set_index_attribute_by_name (integer txh,
                                         string nm,
                                         int index,
                                         logic [1023:0] value,
                                         string radix,
                                         integer numbits=32);
  string nm_with_index;
  $sformat(nm_with_index, "%s[%0d]", nm, index);
  ovm_set_attribute_by_name(txh, nm_with_index, value, radix, numbits);
endfunction


// ovm_set_attribute_by_name
// -------------------------
 function void ovm_set_attribute_by_name (integer txh,
                                         string nm,
                                         logic [1023:0] value,
                                         string radix,
                                         integer numbits=0);
  logic [1023:0] mask;
  string msg;
 
  if (!$test$plusargs("OVM_TR_RECORD")) return;

  // baseline code below taken from ovm_vector_to_string (./base/ovm_printer.sv)
  // rather than use vector_to_string, the gist of it was used here such that 
  // there is no compilation dependency
  mask = {1024{1'b1}};
  mask <<= numbits;
  mask = ~mask;

  case(radix)
    "'b": $sformat(msg, "%0s: %0b", nm, value&mask);
    "'o": $sformat(msg, "%0s: %0o", nm, value&mask);
    "'s":     begin
               if(value[numbits] === 1) begin
                 //sign extend for negative value
                 logic [1023:0] sval; 
                 mask = ~mask; 
                 sval = (value|mask);
                 //don't show radix for negative
                 $sformat(msg, "%0d", sval);
               end
               else begin
                 $sformat(msg, "%0s: %0d", nm, (value&mask));
               end
             end
    "'a": $sformat(msg, "%0s: %0s", nm, value);
    "'u": $sformat(msg, "%0s: %0t", nm, value&mask);
    "'x": $sformat(msg, "%0s: %0x", nm, value&mask);
    default: $sformat(msg, "%0s: %0x", nm, value&mask);
  endcase
 
  xtend_transaction_msg(txh, msg);  
endfunction


// ovm_check_handle_kind
// ---------------------
 function integer ovm_check_handle_kind (string htype, integer handle);
  integer handle_check_ok;
  if (!$test$plusargs("OVM_TR_RECORD")) return 0;

  handle_check_ok = 0;

  if ($isunknown(handle)) return 0; // check for X or Z to avoid VCS warnings

  if ((htype == "Fiber") && (stream_aa.exists(handle))) 
     handle_check_ok = 1;
  else if ((htype == "Transaction") && (msgname_aa.exists(handle)))
     handle_check_ok = 1;

  return handle_check_ok;
endfunction


// ovm_begin_transaction
// ---------------
 function integer ovm_begin_transaction(string txtype,
                                 integer stream,
                                 string nm,
                                 string label="",
                                 string desc="",
                                 time begin_time=0
                                 );
  // ignore txtype since we are not creating parent/child relationships with this code yet
  if (!$test$plusargs("OVM_TR_RECORD")) return 0;

  ovm_begin_transaction = create_msgname(nm, stream);  
  if (ovm_begin_transaction == 0) return 0;   //ovm_begin_transaction == 0 indicates unsuccesful due to no associated stream

  begin_transaction(ovm_begin_transaction, nm, desc);

  return ovm_begin_transaction;
endfunction


// ovm_end_transaction
// -------------------
 function void ovm_end_transaction (integer handle, time end_time=0);
    if ($test$plusargs("OVM_TR_RECORD"))
       end_transaction(handle, "");
endfunction


// ovm_link_transaction
// --------------------
 function void ovm_link_transaction(integer h1, integer h2, string relation="");
    if ($test$plusargs("OVM_TR_RECORD"))
       link_transaction(h1, h2, relation);
endfunction


// ovm_free_transaction_handle
// ---------------------------
 function void ovm_free_transaction_handle(integer handle);
    if ($test$plusargs("OVM_TR_RECORD"))
      msgname_aa.delete(handle);
endfunction


`endif // OVM_VCS_RECORD_INTERFACE
