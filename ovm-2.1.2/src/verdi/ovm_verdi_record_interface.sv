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


//----------------------------------------------------------------------------
// Functions to record transactions
// Should be used in conjunction with +OVM_TR_RECORD run-time switch 
//----------------------------------------------------------------------------
`ifndef OVM_VERDI_RECORD_INTERFACE_SV
`define OVM_VERDI_RECORD_INTERFACE_SV

`include "base/ovm_misc.svh"
`include "base/ovm_object.svh"
`include "./ovm_verdi_pli_base.svh"

// SPS0314023
static longint ovmPliHandleMap[integer];
static integer ovmHandle = 0;
// End
static bit     hooks_version_flag = 0;
static bit is_sps_debug_called = 0;
static bit is_sps_debug_on = 0;
static bit is_sps_enable_port_recording_called = 0;
static bit is_sps_enable_port_recording_on = 0;
static bit is_sps_file_checked = 0;
static int file_h = 0;
static string file_name = "verdi_recorder_debug.log";

`define SPS_DEBUG_IMP \
  if (is_sps_debug_called==0) begin \
      if ($test$plusargs("verdi_recorder_debug")) begin \
          is_sps_debug_on = 1; \
      end \
      is_sps_debug_called = 1; \
  end

function bit open_debug_file();
  if (file_h == 0)
      file_h = $fopen(file_name);
  return (file_h > 0);
endfunction
   
//----------------------------------------------------------------------------
// OVM Recording Interface as defined in ./base/ovm_misc.sv (v2.0.3) 
//
// - Plumbing added for VCS $msglog recording and text recording
//----------------------------------------------------------------------------

// P10049895-130603
// ovm_mark_user_top_scope
// ----------------
 function bit ovm_mark_user_top_scope(string tr_str);
    int pos = 0; 
    string top_scope;
    static string st_top_scope, st_attr="1", st_attr_name="+name+SNPS_user_top";
    
    for(pos=1; pos<tr_str.len(); ++pos) begin
        if(tr_str[pos] == ".") begin
            top_scope = tr_str.substr(0, pos-1);
            st_top_scope = top_scope;
            $fsdbTrans_add_scope_attribute(st_top_scope, st_attr, st_attr_name);
            return 1;
        end
    end

    return 0;
 endfunction


// ovm_create_fiber
// ----------------
 function integer ovm_create_fiber_BODY (string name,
                                   string t,
                                   string scope);
  integer stream_handle;
  string stream_name, sd_stream_name, tr_file_name;
  static bit already_marked_user_top_scope = 0;

  if (!$test$plusargs("OVM_TR_RECORD")) return 0;

    // SPS0257020
  if (is_sps_file_checked==0) begin
      if (!$value$plusargs("SPS_TR_FILENAME=%s", tr_file_name)) begin
          tr_file_name = "novas.fsdb";
      end
      $fsdbDumpfile(tr_file_name,"+message_default");
      is_sps_file_checked = 1;
  end
  // End

  stream_handle = 0;
  sd_stream_name = "";
  if (hooks_version_flag==0) begin
      $display("Info: Verdi OVM 2.1.2 Hooks File ");
  end
  `SPS_DEBUG_IMP
  if (is_sps_debug_on && open_debug_file()) begin
      $fdisplay(file_h,"ovm_create_fiber: name=%s t=%s scope=%s real_time=%0d",name,t,scope,$time);
  end
  if (scope != "") begin
      if (!streamArrByName.exists(scope)) begin
          stream_name = scope;
          stream_handle = $fsdbTrans_create_stream_begin(stream_name);
          // SPS0295652
          if (stream_handle==0) begin
              $display("Failed to create stream!\n");
              return stream_handle;
          end
          // End
          streamArrByName[scope] = stream_handle;
          streamArrByHandle[stream_handle] = scope;
          $fsdbTrans_create_stream_end(stream_handle);

          if(!already_marked_user_top_scope)
              already_marked_user_top_scope = ovm_mark_user_top_scope(stream_name);
          
      end
      else begin
          stream_handle = streamArrByName[scope]; 
      end
  end
  else begin

      if (!streamArrByName.exists(name)) begin
          stream_name = name;
          for (int i=0;i<stream_name.len();i++) begin
               if (stream_name[i]==".")
                   stream_name[i] = "#";
          end
          stream_handle = $fsdbTrans_create_stream_begin(stream_name);
          // SPS0295652
          if (stream_handle==0) begin
              $display("Failed to create stream!\n");
              return stream_handle;
          end
          // End

          streamArrByName[name] = stream_handle;
          streamArrByHandle[stream_handle] = scope;
          $fsdbTrans_create_stream_end(stream_handle);

      end                                
      else begin
          stream_handle = streamArrByName[name];
      end
  end
  hooks_version_flag = 1;
  if (is_sps_debug_on && open_debug_file()) begin
      $fdisplay(file_h,"ovm_create_fiber: stream_name=%s stream=%0d",stream_name,stream_handle);
  end
  return stream_handle;
endfunction

// ovm_set_index_attribute_by_name
// -------------------------------
 function void ovm_set_index_attribute_by_name_BODY (integer txh,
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
 function void ovm_set_attribute_by_name_BODY (integer txh,
                                         string nm,
                                         logic [1023:0] value,
                                         string radix,
                                         integer numbits=0);
  string stream_name, val_str,val_str1;
  string partial_nm,record_nm;
  string attr_name,numbits_name;
  integer stream_handle;
  // SPS0314023
  static longint pliHandle = 0;
  static string val_name;
 
  if (!$test$plusargs("OVM_TR_RECORD")) return;

  pliHandle = ovmPliHandleMap[txh];
  stream_name = "";
  val_str = "";
  val_str1 = "";
  partial_nm = "";
  record_nm = "";
  stream_handle = 0;
  $sformat(val_str1,"%0s",value);
  `SPS_DEBUG_IMP
  if (is_sps_debug_on && open_debug_file()) begin
      val_str = "";
      $sformat(val_str,"%0s",value);
      $fdisplay(file_h,"ovm_set_attribute_by_name: txh=%0d nm=%s value=%0d radix=%s numbits=%0d",pliHandle,nm,value,radix,numbits);
      if (value!=13)
          $fdisplay(file_h,"ovm_set_attribute_by_name: value string=%s",val_str);
  end
  if (pliHandle==0) //SPS0243930
      return;
  $sformat(attr_name,"+name+%s",nm);
  $sformat(numbits_name,"+numbit+%0d",numbits);
  case(radix)
    "'b": begin
              $fsdbTrans_add_attribute(pliHandle, value, attr_name, "+radix+bin", numbits_name);
          end
    "'o": begin
              $fsdbTrans_add_attribute(pliHandle, value, attr_name, "+radix+oct", numbits_name);
          end
    "'u": begin
              $fsdbTrans_add_attribute(pliHandle, value, attr_name, numbits_name);
          end
    "'s": begin
              $fsdbTrans_add_attribute(pliHandle, value, attr_name, "+radix+dec", numbits_name);
          end
    "'h": begin
              $fsdbTrans_add_attribute(pliHandle, value, attr_name, "+radix+hex", numbits_name);
          end
    "'x": begin
              $fsdbTrans_add_attribute(pliHandle, value, attr_name, "+radix+hex", numbits_name);
          end
    "'a": begin
            partial_nm = nm.substr(0,10);
            if (partial_nm=="sps_to_name") begin
                val_str = "";
                $sformat(val_str,"%0s",value);
                if (val_str!="") begin
                    stream_name = "";
                    stream_name = {stream_name,"(seq)"};
                    stream_name = {stream_name,val_str};
                    for (int i=0;i<stream_name.len();i++) begin
                         if (stream_name[i]==".")
                             stream_name[i] = "#";
                    end
                    if (!streamArrByName.exists(stream_name)) begin
                        stream_handle =$fsdbTrans_create_stream_begin(stream_name);
                        // SPS0295652
                        if (stream_handle==0) begin
                            $display("Failed to create stream!\n");
                            return;
                        end
                        // End
                        if (is_sps_debug_on && open_debug_file()) begin
                            $fdisplay(file_h,"ovm_set_attribute_by_name: stream_name=%s stream=%0d real_time=%0d",stream_name,stream_handle,$time);
                        end
                        streamArrByName[stream_name] = stream_handle;
                        streamArrByHandle[stream_handle] = stream_name;
                        $fsdbTrans_create_stream_end(stream_handle);
                    end
                end
            end
            $sformat(val_name,"%0s",value);
            $fsdbTrans_add_attribute(pliHandle, val_name, attr_name, numbits_name);
          end
    default: begin
               $fsdbTrans_add_attribute(pliHandle, value, attr_name, numbits_name);
         end
  endcase
endfunction


// ovm_check_handle_kind
// ---------------------
 function integer ovm_check_handle_kind_BODY (string htype, integer handle);
  int handle_val;
  // SPS0314023
  static longint pliHandle = 0;
  
  if (!$test$plusargs("OVM_TR_RECORD")) return 0;

  if (handle >= 0)
      pliHandle = ovmPliHandleMap[handle];
  handle_val = handle;
  `SPS_DEBUG_IMP
  if (is_sps_debug_on && open_debug_file()) begin
      if (htype=="Transaction")
          $fdisplay(file_h,"ovm_check_handle_kind: htype=%s handle=%0d",htype,pliHandle);
      if (htype=="Fiber")
          $fdisplay(file_h,"ovm_check_handle_kind: htype=%s handle=%0d",htype,handle);
  end
  // End
  case (htype)
    "TRANSACTION":
      return transactionArrByHandle.exists(handle_val); 
    "Transaction":
      return transactionArrByHandle.exists(handle_val);
    "transaction":                        
      return transactionArrByHandle.exists(handle_val);
    "STREAM":                             
      return streamArrByHandle.exists(handle_val);
    "Stream":
      return streamArrByHandle.exists(handle_val);
    "stream":                             
      return streamArrByHandle.exists(handle_val);
    "FIBER":                          
      return streamArrByHandle.exists(handle_val);
    "Fiber":
      return streamArrByHandle.exists(handle_val);
    "fiber":                          
      return streamArrByHandle.exists(handle_val);
    default:
      return 0;
  endcase
endfunction

// SPS0311279
function string process_object_type(string right_string);
  string ret_str;

  ret_str = "";
  for (int j=0;j<right_string.len();j++) begin
       if (right_string[j]!="\\") begin
           ret_str = {ret_str,right_string[j]};
       end
  end
  return ret_str;
endfunction

function void process_desc(string desc,int txh);
  static int first_sep_idx=0, second_sep_idx=0, sep_num=0;
  static int first_n_idx=0, second_n_idx=0, third_n_idx=0, n_num=0, at_idx=0;
  string left_string_one, right_string_one;
  string left_string_two, right_string_two;
  string left_string_three, right_string_three;
  string object_id_str, sequencer_id_str, object_type_str, sequencer_type_str;
  string attr_name,numbits_name;

  if (desc=="")
      return;
  $sformat(numbits_name,"+numbit+%0d",0);
  n_num = 0;
  for (int i=0;i<desc.len();i++) begin
       if (desc[i]=="\n") begin
           if (n_num==0)
               first_n_idx = i;
           else if (n_num==1)
               second_n_idx = i;
           else if (n_num==2)
               third_n_idx = i;
           n_num++;
       end
  end
  left_string_one = desc.substr(0,8);
  right_string_one = desc.substr(11,first_n_idx-1);
  if (left_string_one=="Object ID") begin
      object_type_str = process_object_type(right_string_one);
      $sformat(attr_name,"+name+%s","object_type");
      $fsdbTrans_add_attribute(txh, object_type_str, attr_name, numbits_name, "+hidden");
      if (is_sps_debug_on && open_debug_file()) begin
        $fdisplay(file_h,"set_attribute: txh=%0d nm=%s value=%0s radix=%s numbits=%0s",txh,attr_name,object_type_str,"UVM_STRING",numbits_name);
      end
  end
  left_string_two = desc.substr(first_n_idx+1,first_n_idx+12);
  right_string_two = desc.substr(first_n_idx+15,second_n_idx-1);
  if (left_string_two=="Sequencer ID") begin
      sequencer_type_str = process_object_type(right_string_two);
      $sformat(attr_name,"+name+%s","sequencer_type");
      $fsdbTrans_add_attribute(txh, sequencer_type_str, attr_name, numbits_name, "+hidden");
      if (is_sps_debug_on && open_debug_file()) begin
        $fdisplay(file_h,"set_attribute: txh=%0d nm=%s value=%0s radix=%s numbits=%0s",txh,attr_name,sequencer_type_str,"UVM_STRING",numbits_name);
      end
  end
  left_string_three = desc.substr(second_n_idx+1,second_n_idx+18);
  right_string_three = desc.substr(second_n_idx+21,third_n_idx-1);
  if (left_string_three=="Parent Sequence ID") begin
      $sformat(attr_name,"+name+%s","parent_sequence");
      $fsdbTrans_add_attribute(txh, right_string_three, attr_name, numbits_name, "+hidden");
      if (is_sps_debug_on && open_debug_file()) begin
        $fdisplay(file_h,"set_attribute: txh=%0d nm=%s value=%0s radix=%s numbits=%0s",txh,attr_name,right_string_three,"UVM_STRING",numbits_name);
      end
  end

endfunction
// End of SPS0311279

// ovm_begin_transaction
// ---------------
 function integer ovm_begin_transaction_BODY(string txtype,
                                 integer stream,
                                 string nm,
                                 string label="",
                                 string desc="",
                                 time begin_time=0
                                 );
  int handle;
  string streamName, event_label;
  string trName, trans_type, attr_name;
  static verdi_trans_type1 trans_type_enum = TRANSACTION_;
                                   
  // ignore txtype since we are not creating parent/child relationships with this code yet
  if (!$test$plusargs("OVM_TR_RECORD")) return 0;

  handle = 0;
  streamName = "";
  trName = "";
  if (streamArrByHandle.exists(stream))
      streamName = streamArrByHandle[stream];
  trName = {streamName, ".", nm};
  `SPS_DEBUG_IMP
  if (is_sps_debug_on && open_debug_file()) begin
      $fdisplay(file_h,"ovm_begin_transaction: txtype=%s stream=%0d nm=%s label=%s desc=%s begin_time=%0d real_time=%0d",txtype,stream,nm,label,desc,begin_time,$time);
  end
  trans_type = "+type+transaction";
  handle = $fsdbTrans_begin(stream, trans_type);
  // SPS0295652
    if (handle==0) begin
        $display("Failed to create transaction!");
        return handle;
    end
  // End
  $sformat(event_label,nm);
  $fsdbTrans_set_label(handle,event_label);
  attr_name = "+name+trans_type";
  $fsdbTrans_add_attribute(handle,trans_type_enum,attr_name);
  if (is_sps_debug_on && open_debug_file()) begin
      $fdisplay(file_h,"ovm_begin_transaction: trName=%s txh=%0d",trName,handle);
  end
  process_desc(desc,handle);//SPS0311279
  // SPS0314023
  ovmHandle = ovmHandle + 1;
  ovmPliHandleMap[ovmHandle] = handle;
  transactionArrByHandle[ovmHandle] = trName;
  return ovmHandle;
  // End
endfunction


// ovm_end_transaction
// -------------------
 function void ovm_end_transaction_BODY (integer handle, time end_time=0);
    // SPS0314023
    static longint pliHandle = 0;
    
    if ($test$plusargs("OVM_TR_RECORD")) begin      
        pliHandle = ovmPliHandleMap[handle];
        `SPS_DEBUG_IMP
        if (is_sps_debug_on && open_debug_file()) begin
            $fdisplay(file_h,"ovm_end_transaction: handle=%0d end_time=%0d real_time=%0d",pliHandle,end_time,$time);
        end
        if (pliHandle==0) //SPS0243930
            return;
        $fsdbTrans_end(pliHandle);
    end
    // End
endfunction


// ovm_link_transaction
// --------------------
 function void ovm_link_transaction_BODY(integer h1, integer h2, string relation="");
    // SPS0314023
    static longint pliHandle1 = 0, pliHandle2 = 0;
    if ($test$plusargs("OVM_TR_RECORD")) begin
        pliHandle1 = ovmPliHandleMap[h1];
        pliHandle2 = ovmPliHandleMap[h2];
        `SPS_DEBUG_IMP
        if (relation=="child")
            relation = "parent_child";
        if (is_sps_debug_on && open_debug_file()) begin
            $fdisplay(file_h,"ovm_link_transaction: h1=%0d h2=%0d relation=%s real_time=%0d",pliHandle1,pliHandle2,relation,$time);
        end
        if (pliHandle1==0 || pliHandle2==0) //SPS0243930
            return;
        $fsdbTrans_add_relation(relation,pliHandle1,pliHandle2);
    end
    // End
endfunction


// ovm_free_transaction_handle
// ---------------------------
 function void ovm_free_transaction_handle_BODY(integer handle);
    string trName;
    // SPS0314023
    static longint pliHandle = 0;
    if ($test$plusargs("OVM_TR_RECORD")) begin
        `SPS_DEBUG_IMP
        if (is_sps_debug_on && open_debug_file()) begin
            $fdisplay(file_h,"ovm_free_transaction_handle: handle=%0d real_time=%0d",pliHandle,$time);
        end
        if (pliHandle==0) //SPS0243930
            return;
        if (transactionArrByHandle.exists(handle)) begin
            trName = transactionArrByHandle[handle];
            transactionArrByHandle.delete(handle);
        end
        ovmPliHandleMap.delete(handle);
    end
    // End
endfunction

//
// =================================================================
// 
//   Port Level Recording Implementation
//
// =================================================================


// ovm_port_begin_tr
// -----------------

function integer ovm_port_begin_tr (ovm_port_component_base port_comp,
                                    string label,
                                    time begin_time);
    integer stream_h;
    integer tr_h;
    string stream_name;

    stream_name = port_comp.get_full_name();
    stream_h = streamArrByName[stream_name];
    if (ovm_check_handle_kind("Fiber", stream_h) != 1) begin
        stream_h = ovm_create_fiber("","TVM",stream_name);
        streamArrByName[stream_name] = stream_h;
    end
    tr_h = ovm_begin_transaction("PORT, Link",stream_h,label,"","",begin_time);
    return tr_h;
endfunction

// ovm_port_end_tr
// ---------------

function void ovm_port_end_tr(integer tr_h, ovm_object obj, time end_time);
    if (end_time == 0) end_time = $time; 
    if (ovm_check_handle_kind("Transaction", tr_h) == 1) begin
        if (obj != null) begin
            ovm_default_recorder.tr_handle = tr_h;
            obj.record(ovm_default_recorder);
        end

        ovm_end_transaction(tr_h,end_time);
        ovm_free_transaction_handle(tr_h);
    end
endfunction


// ovm_test_port_plusargs
// ----------------------

static bit ovm_plusargs_tested = 0;
static bit ovm_enable_port_recording = 0;
static bit ovm_enable_imp_port_recording = 0;
static bit is_verdi_trace_tlm = 0;
static bit is_verdi_trace_imp = 0;

function void option_tlm_check_by_sep (string option_name,byte sep);
    string split_values[$];

    ovm_split_string2(option_name, sep, split_values);
    foreach (split_values[j]) begin
      case (split_values[j])
      "TLM": is_verdi_trace_tlm = 1;
      endcase
    end

endfunction

function void is_verdi_trace_tlm_used();
    string option_name;

    if ($value$plusargs("OVM_VERDI_TRACE=%s", option_name)) begin
        option_tlm_check_by_sep(option_name,"|");
        option_tlm_check_by_sep(option_name,"+");
    end else if ($value$plusargs("UVM_VERDI_TRACE=%s", option_name)) begin
        option_tlm_check_by_sep(option_name,"|");
        option_tlm_check_by_sep(option_name,"+");
    end
endfunction

function void option_imp_check_by_sep (string option_name,byte sep);
    string split_values[$];

    ovm_split_string2(option_name, sep, split_values);
    foreach (split_values[j]) begin
      case (split_values[j])
      "IMP": is_verdi_trace_imp = 1;
      endcase
    end

endfunction

function void is_verdi_trace_imp_used();
    string option_name;

    if ($value$plusargs("OVM_VERDI_TRACE=%s", option_name)) begin
        option_imp_check_by_sep(option_name,"|");
        option_imp_check_by_sep(option_name,"+");
    end else if ($value$plusargs("UVM_VERDI_TRACE=%s", option_name)) begin
        option_imp_check_by_sep(option_name,"|");
        option_imp_check_by_sep(option_name,"+");
    end
endfunction

function bit ovm_test_port_plusargs ();
    if (!ovm_plusargs_tested) begin
        is_verdi_trace_tlm_used();
        is_verdi_trace_imp_used();
        if (is_verdi_trace_tlm) ovm_enable_port_recording = 1;
        if (is_verdi_trace_imp) ovm_enable_imp_port_recording = 1;
        ovm_plusargs_tested = 1;
    end
    return ovm_plusargs_tested;
endfunction

function automatic void port_begin_recording_cb (ovm_port_component_base port_comp,
                                         string func_name,
                                         ovm_object req,
                                         time begin_time = 0,
                                         time end_time = 0,
                                         bit has_response = 0,
                                         ovm_object rsp = null,
                                         bit has_return_value = 0,
                                         bit return_value = 0,
                                         ref int r_tr_h1,
                                         ref int r_tr_h2);
    string label,ret_str, name_str;

    if (!ovm_test_port_plusargs()) begin
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_begin_recording_cb ovm_test_port_plusargs is false");
        end
        return;
    end
    if (!ovm_enable_port_recording) begin
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_begin_recording_cb ovm_enable_port_recording is false");
        end     
        return;
    end
    if (!ovm_enable_imp_port_recording && port_comp.is_imp()) begin
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_begin_recording_cb ovm_enable_imp_port_recording is false and port is imp");
        end
        return;
    end
    if (ovm_verbosity'(port_comp.recording_detail) == OVM_NONE) begin
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_begin_recording_cb port_comp.recording_detail is OVM_NONE");
        end
        return;
    end

    ret_str = has_return_value?{"=",return_value?"1":"0"}:"";
    name_str = req==null?"":(req.get_name()==""?req.get_type_name():req.get_name());
    label = {func_name,"(",has_response?"REQ:":"",name_str,")",ret_str};

    r_tr_h1 = ovm_port_begin_tr(port_comp, label, begin_time);
    if (is_sps_debug_on && open_debug_file()) begin
      $fdisplay(file_h,"port_begin_recording_cb: comp_name=%s func_name=%s label=%s begin_time=%0d end_time=%0d r_tr_h1=%0d",port_comp.get_full_name(),func_name,label,begin_time,end_time,r_tr_h1);
    end

    if (has_response) begin  
        integer tr_h_2;  

        name_str = rsp==null?"":(rsp.get_name()==""?rsp.get_type_name():rsp.get_name());
        label = {func_name,"(RSP:",name_str,")",ret_str};
        r_tr_h2 = ovm_port_begin_tr(port_comp, label, begin_time);
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_begin_recording_cb: comp_name=%s func_name=%s label=%s begin_time=%0d end_time=%0d r_tr_h2=%0d",port_comp.get_full_name(),func_name,label,begin_time,end_time,r_tr_h2);
        end 
    end
endfunction

function automatic void port_end_recording_cb (ovm_port_component_base port_comp,
                                         string func_name,
                                         ovm_object req,
                                         int tr_h1,
                                         int tr_h2,
                                         time begin_time = 0,
                                         time end_time = 0,
                                         bit has_response = 0,
                                         ovm_object rsp = null,
                                         bit has_return_value = 0,
                                         bit return_value = 0);
    string label, ret_str, name_str;
    // SPS0314023
    static longint pliHandle1 = 0, pliHandle2 = 0;

    if (!ovm_test_port_plusargs()) begin
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_end_recording_cb ovm_test_port_plusargs is false");
        end
        return;
    end
    if (!ovm_enable_port_recording) begin
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_end_recording_cb ovm_enable_port_recording is false");
        end
        return;
    end
    if (!ovm_enable_imp_port_recording && port_comp.is_imp()) begin
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_end_recording_cb ovm_enable_imp_port_recording is false and port is imp");
        end
        return;
    end
    if (ovm_verbosity'(port_comp.recording_detail) == OVM_NONE) begin
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_end_recording_cb port_comp.recording_detail is OVM_NONE");
        end
        return;
    end

    ret_str = has_return_value?{"=",return_value?"1":"0"}:"";
    name_str = req==null?"":(req.get_name()==""?req.get_type_name():req.get_name());
    label = {func_name,"(",has_response?"REQ:":"",name_str,")",ret_str};
    pliHandle1 = ovmPliHandleMap[tr_h1];
    $fsdbTrans_set_label(pliHandle1,label);
    if (is_sps_debug_on && open_debug_file()) begin
      $fdisplay(file_h,"port_end_recording_cb: comp_name=%s func_name=%s label=%s begin_time=%0d end_time=%0d pliHandle1=%0d",port_comp.get_full_name(),func_name,label,begin_time,end_time,pliHandle1);
    end

    if (has_response) begin  

        ovm_link_transaction(tr_h1, tr_h2, "response");
        ovm_link_transaction(tr_h2, tr_h1, "request");

        name_str = rsp==null?"":(rsp.get_name()==""?rsp.get_type_name():rsp.get_name());
        label = {func_name,"(RSP:",name_str,")",ret_str};
        pliHandle2 = ovmPliHandleMap[tr_h2];
        $fsdbTrans_set_label(pliHandle2,label);
        if (is_sps_debug_on && open_debug_file()) begin
          $fdisplay(file_h,"port_end_recording_cb: comp_name=%s func_name=%s label=%s begin_time=%0d end_time=%0d pliHandle2=%0d",port_comp.get_full_name(),func_name,label,begin_time,end_time,pliHandle2);
        end  
        ovm_port_end_tr(tr_h2, rsp, end_time);
    end
    ovm_port_end_tr(tr_h1, req, end_time);
endfunction
`endif
