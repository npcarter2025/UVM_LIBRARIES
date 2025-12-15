`ifndef OVM_VERDI_HIER_LOG_SV
`define OVM_VERDI_HIER_LOG_SV

`ifndef OVM_VERDI_NO_HIER_RECORDING
`include "./ovm_verdi_pli.svh"

// Verdi P10049895-123644
`ifdef XVM
import uvm_pkg::*;
`endif
// End of P10049895-123644 

class ovm_verdi_hier_log;
  static local ovm_verdi_hier_log m_inst;
  static ovm_verdi_pli pli_inst;
  integer verdi_hier_counter = 0;
  longint verdi_msg_cnt = 0;
  string message_count; 
  static integer ovmHierStreamArrByName [string];


static function ovm_verdi_hier_log get_inst();
  if(m_inst == null) begin
     process p = process::self();
     string p_rand = p.get_randstate();
     m_inst = new;
     p.set_randstate(p_rand);
  end
  return m_inst;
endfunction

function int find_substr (string full_name, string sub_name);
  int full_length = full_name.len();
  int sub_length = sub_name.len();

  for (int pos = 0; pos <= (full_length - sub_length); pos++)
       if (full_name.substr(pos, pos + sub_length - 1) == sub_name)
           return pos;

  return -1;
endfunction

function void set_message_attribute_str(int handle,string attrName,string valName);
  static string attr_name = "", val_name = "";
  static int st_handle=0;

`ifdef VERDI_REPLACE_DPI_WITH_PLI
  $sformat(attr_name,"+name+%s",attrName);
`else
  $sformat(attr_name,"%s",attrName);
`endif
  $sformat(val_name,"%s",valName);
  st_handle = handle;
`ifdef VERDI_REPLACE_DPI_WITH_PLI
  pli_inst.add_attribute_string(st_handle,val_name,attr_name,"+numbit+0");
`else
  pli_inst.add_attribute_string(st_handle,val_name,attr_name,"");
`endif
endfunction

function void set_message_attribute_logic(int handle,string attrName,ovm_bitstream_t value);
  static string attr_name = "", val_name = "";
  static int st_handle=0;

`ifdef VERDI_REPLACE_DPI_WITH_PLI
  $sformat(attr_name,"+name+%s",attrName);
`else
  $sformat(attr_name,"%s",attrName);
`endif
  st_handle = handle;
  pli_inst.add_attribute_logic(st_handle,value,attr_name,"+radix+bin","+numbit+0");
endfunction

// Verdi P10049895-123644
`ifdef XVM
function string ovm_remove_xvm_parent_str (string ori_string);
    int position=0, position1=0;
    static string temp_string, revised_string;

    temp_string = ori_string;
    position = find_substr(temp_string,"xvm_ovm_parent");
    // Don't record xvm_ovm_parent
    if (position>=0&&temp_string.len()==14)
        return "";
    while (position>=0 && temp_string.len()>14) begin
        revised_string = temp_string.substr(position+15,temp_string.len()-1);
        temp_string = revised_string;
        position1 = find_substr(temp_string,"xvm_uvm_parent");
       if (position1>=0 && temp_string.len()>14) begin
           revised_string = temp_string.substr(position+15,temp_string.len()-1);
           temp_string = revised_string;
       end
       position = find_substr(temp_string,"xvm_ovm_parent");
    end
    return temp_string;
   // End
endfunction
`endif
//

function void log_hier_info_new(string id,string label,string name,string full_name,string type_name,string full_type_name);
  string stream="", comp_full_name="", revised_comp_full_name="", real_hierarchy_name="", hierarchy_type=""; // Verdi P10049895-123644
  int streamId = 0, handle = 0, endedId = 0; // Verdi P10049895-123644
  int position = 0, position1 = 0;

  if (verdi_hier_counter==0)
      $display("*Verdi* Enable Verdi Hierarchy Dumping.");
  verdi_hier_counter++;

  pli_inst = ovm_verdi_pli::get_inst();
  stream = {"UVM.HIER_TRACE.",id};
// Verdi P10049895-123644
`ifdef XVM
   hierarchy_type = "xvm";
`ifndef VERDI_REPLACE_DPI_WITH_PLI
   endedId = pli_inst.get_ended_stream_id(stream);
   if (!endedId) begin
      streamId = pli_inst.create_stream_begin(stream);
      pli_inst.add_dense_attribute_string(streamId,name,"name");
      pli_inst.add_dense_attribute_string(streamId,comp_full_name,"full_name");
      pli_inst.add_dense_attribute_string(streamId,type_name,"type_name");
      pli_inst.add_dense_attribute_string(streamId,full_type_name,"full_type_name");
      pli_inst.add_dense_attribute_string(streamId,hierarchy_type,"hierarchy_type");
      pli_inst.create_stream_end(streamId);
   end else begin
      streamId = endedId;
   end
`else
   if (!ovmHierStreamArrByName.exists(stream)) begin
      streamId = pli_inst.create_stream_begin(stream);
      ovmHierStreamArrByName[stream] = streamId;
      pli_inst.add_dense_attribute_string(streamId,name,"name");
      pli_inst.add_dense_attribute_string(streamId,full_name,"full_name");
      pli_inst.add_dense_attribute_string(streamId,type_name,"type_name");
      pli_inst.add_dense_attribute_string(streamId,full_type_name,"full_type_name");
      pli_inst.add_dense_attribute_string(streamId,hierarchy_type,"hierarchy_type");
      pli_inst.create_stream_end(streamId);
   end else begin
      streamId = ovmHierStreamArrByName[stream];
   end 
`endif 
`else
  hierarchy_type = "ovm";
  if (!ovmHierStreamArrByName.exists(stream)) begin
      streamId = pli_inst.create_stream_begin(stream);
      ovmHierStreamArrByName[stream] = streamId;
      pli_inst.add_dense_attribute_string(streamId,name,"name");
      pli_inst.add_dense_attribute_string(streamId,full_name,"full_name");
      pli_inst.add_dense_attribute_string(streamId,type_name,"type_name");
      pli_inst.add_dense_attribute_string(streamId,full_type_name,"full_type_name");
      pli_inst.add_dense_attribute_string(streamId,hierarchy_type,"hierarchy_type");
      pli_inst.create_stream_end(streamId);
   end else begin
      streamId = ovmHierStreamArrByName[stream];
   end
`endif
// End P10049895-123644
// Verdi P10049895-123644
   real_hierarchy_name = full_name;
   comp_full_name = full_name;
`ifdef XVM
   comp_full_name = ovm_remove_xvm_parent_str(comp_full_name);
   if (comp_full_name=="")
       return;
`endif
// End P10049895-123644
   handle = pli_inst.begin_tr(streamId,"+type+message");
   if (handle==0) begin
       $display("Failed to create transaction!\n");
   end
   verdi_msg_cnt++;
   $sformat(message_count,"%0d",verdi_msg_cnt);
   pli_inst.set_label(handle,label);
   set_message_attribute_str(handle,"name",name);
   set_message_attribute_str(handle,"message_count",message_count); 
   set_message_attribute_str(handle,"full_name",comp_full_name);
   set_message_attribute_str(handle,"type_name",type_name);
   set_message_attribute_str(handle,"full_type_name",full_type_name);
   set_message_attribute_str(handle,"hierarchy_type",hierarchy_type);
   set_message_attribute_str(handle,"real_hierarchy_name",real_hierarchy_name);
   pli_inst.end_tr(handle);
endfunction

function void log_hier_info_connect(string label,string caller_name,string provider_name);
  string stream = "";
  static longint unsigned streamId=0, handle=0, endedId=0;

  if (verdi_hier_counter==0)
      $display("*Verdi* Enable Verdi Hierarchy Dumping.");
  verdi_hier_counter++;

  pli_inst = ovm_verdi_pli::get_inst();
  stream = {"UVM.HIER_TRACE.","SNPS_PORT_CONN_TRACE"};
// Verdi P10049895-123644
`ifdef XVM
  caller_name = ovm_remove_xvm_parent_str(caller_name);
  if (caller_name=="")
      return;
  provider_name = ovm_remove_xvm_parent_str(provider_name);
  if (provider_name=="")
      return;
`ifndef VERDI_REPLACE_DPI_WITH_PLI
  endedId = pli_inst.get_ended_stream_id(stream);

  if(!endedId) begin
     streamId = pli_inst.create_stream_begin(stream);
     pli_inst.add_dense_attribute_string(streamId,caller_name,"caller_name");
     pli_inst.add_dense_attribute_string(streamId,provider_name,"provider_name");
     pli_inst.create_stream_end(streamId);
  end else begin
     streamId = endedId;
  end
`else
  if (!ovmHierStreamArrByName.exists(stream)) begin
      streamId = pli_inst.create_stream_begin(stream);
      ovmHierStreamArrByName[stream] = streamId;
      pli_inst.add_dense_attribute_string(streamId,caller_name,"caller_name");
      pli_inst.add_dense_attribute_string(streamId,provider_name,"provider_name");
      pli_inst.create_stream_end(streamId);
  end else begin
      streamId = ovmHierStreamArrByName[stream];
  end  
`endif
`else
  if (!ovmHierStreamArrByName.exists(stream)) begin
      streamId = pli_inst.create_stream_begin(stream);
      ovmHierStreamArrByName[stream] = streamId;
      pli_inst.add_dense_attribute_string(streamId,caller_name,"caller_name");
      pli_inst.add_dense_attribute_string(streamId,provider_name,"provider_name");
      pli_inst.create_stream_end(streamId);
   end else begin
      streamId = ovmHierStreamArrByName[stream];
   end
`endif
// End P10049895-123644
   handle = pli_inst.begin_tr(streamId,"+type+message");
   if (handle==0) begin
       $display("Failed to create transaction!\n");
   end
   pli_inst.set_label(handle,label);
   set_message_attribute_str(handle,"caller_name",caller_name);
   set_message_attribute_str(handle,"provider_name",provider_name);
   pli_inst.end_tr(handle);
endfunction

endclass
`endif
`endif
