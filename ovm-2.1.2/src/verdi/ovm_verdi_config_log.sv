`ifndef OVM_VERDI_CONFIG_LOG_SV
`define OVM_VERDI_CONFIG_LOG_SV

`ifndef OVM_VERDI_NO_CONFIG_RECORDING
`include "./ovm_verdi_pli.svh"

class ovm_verdi_config_log;
  static local ovm_verdi_config_log m_inst;
  static ovm_verdi_pli pli_inst;
  integer verdi_config_counter = 0;
  static integer ovmConfigStreamArrByName [string];


static function ovm_verdi_config_log get_inst();
  if(m_inst == null) begin
     process p = process::self();
     string p_rand = p.get_randstate();
     m_inst = new;
     p.set_randstate(p_rand);
  end
  return m_inst;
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
  pli_inst.add_attribute_string(st_handle,val_name,attr_name,"+numbit+0");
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

function void log_config_info_string(string scope_name,string type_name,string action,string field_name,string accessor_name,string val_str);
  string label = "", stream = "";
  int streamId = 0, handle = 0;

  if (verdi_config_counter==0)
      $display("*Verdi* Enable Verdi CONFIGURATION Dumping.");
  verdi_config_counter++;

  pli_inst = ovm_verdi_pli::get_inst();
  stream = {"CFGDB_[",field_name,"]"};
  stream = {"OVM.CONFIG_TRACE.",stream};
  if (!ovmConfigStreamArrByName.exists(stream)) begin
      streamId = pli_inst.create_stream_begin(stream);
      ovmConfigStreamArrByName[stream] = streamId;
      pli_inst.add_dense_attribute_string(streamId,scope_name,"scope_name");
      pli_inst.add_dense_attribute_string(streamId,field_name,"field_name");
      pli_inst.add_dense_attribute_string(streamId,type_name,"type_name");
      pli_inst.add_dense_attribute_string(streamId,action,"action");
      pli_inst.add_dense_attribute_string(streamId,accessor_name,"accessor");
      pli_inst.add_dense_attribute_string(streamId,val_str,"resource");
      pli_inst.create_stream_end(streamId);
   end else begin
      streamId = ovmConfigStreamArrByName[stream];
   end
   handle = pli_inst.begin_tr(streamId,"+type+message");
   if (handle==0) begin
       $display("Failed to create transaction!\n");
   end
   label = action;
   pli_inst.set_label(handle,label);
   set_message_attribute_str(handle,"scope_name",scope_name);
   set_message_attribute_str(handle,"field_name",field_name);
   set_message_attribute_str(handle,"type_name",type_name);
   set_message_attribute_str(handle,"action",action);
   set_message_attribute_str(handle,"accessor",accessor_name); 
   set_message_attribute_str(handle,"resource",val_str);
   pli_inst.end_tr(handle);
endfunction

function void log_config_info_logic(string scope_name,string type_name,string action,string field_name,string accessor_name,ovm_bitstream_t value);
  string label = "", stream = "";
  int streamId = 0, handle = 0;

  if (verdi_config_counter==0)
      $display("*Verdi* Enable Verdi CONFIGURATION Dumping.");
  verdi_config_counter++;

  pli_inst = ovm_verdi_pli::get_inst();
  stream = {"CFGDB_[",field_name,"]"};
  stream = {"OVM.CONFIG_TRACE.",stream};
  if (!ovmConfigStreamArrByName.exists(stream)) begin
      streamId = pli_inst.create_stream_begin(stream);
      ovmConfigStreamArrByName[stream] = streamId;
      pli_inst.add_dense_attribute_string(streamId,scope_name,"scope_name");
      pli_inst.add_dense_attribute_string(streamId,field_name,"field_name");
      pli_inst.add_dense_attribute_string(streamId,type_name,"type_name");
      pli_inst.add_dense_attribute_string(streamId,action,"action");
      pli_inst.add_dense_attribute_string(streamId,accessor_name,"accessor");
      pli_inst.add_dense_attribute_logic(streamId,value,"resource","+radix+bin");
      pli_inst.create_stream_end(streamId);
   end else begin
      streamId = ovmConfigStreamArrByName[stream];
   end
   handle = pli_inst.begin_tr(streamId,"+type+message");
   if (handle==0) begin
       $display("Failed to create transaction!\n");
   end
   label = action;
   pli_inst.set_label(handle,label);
   set_message_attribute_str(handle,"scope_name",scope_name);
   set_message_attribute_str(handle,"field_name",field_name);
   set_message_attribute_str(handle,"type_name",type_name);
   set_message_attribute_str(handle,"action",action);
   set_message_attribute_str(handle,"accessor",accessor_name);
   set_message_attribute_logic(handle,"resource",value);
   pli_inst.end_tr(handle);
endfunction

endclass
`endif
`endif
