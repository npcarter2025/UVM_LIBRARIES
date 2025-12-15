`ifndef OVM_VERDI_FACTORY_LOG_SV
`define OVM_VERDI_FACTORY_LOG_SV

`ifndef OVM_VERDI_NO_FACTORY_RECORDING
`include "./ovm_verdi_pli.svh"

class ovm_verdi_factory_log;
  static local ovm_verdi_factory_log m_inst;
  static ovm_verdi_pli pli_inst;
  integer verdi_factory_counter = 0;
  static integer ovmStreamArrByName [string];


static function ovm_verdi_factory_log get_inst();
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

function void log_factory_info_into_fsdb(string id,string original_type_name,string override_type_name,string full_inst_path);
  string label = "", stream = "";
  int streamId = 0, handle = 0;

  pli_inst = ovm_verdi_pli::get_inst();
  if (id=="FAC/CREATE")
      label = {"CREATE ",override_type_name};
  else if (id=="FAC/SET")
      label = {"SET ",override_type_name};
  stream = {"Factory_[",original_type_name,"]"};
  $sformat(stream,"OVM.FAC_TRACE.%s",stream);
  if (!ovmStreamArrByName.exists(stream)) begin
      streamId = pli_inst.create_stream_begin(stream);
      ovmStreamArrByName[stream] = streamId;
      pli_inst.add_dense_attribute_string(streamId,full_inst_path,"instance");
      pli_inst.add_dense_attribute_string(streamId,original_type_name,"original_type");
      pli_inst.add_dense_attribute_string(streamId,override_type_name,"override_type");
      pli_inst.create_stream_end(streamId);
   end else begin
      streamId = ovmStreamArrByName[stream];
   end
   handle = pli_inst.begin_tr(streamId,"+type+message");
   if (handle==0) begin
       $display("Failed to create transaction!\n");
   end
   pli_inst.set_label(handle,label);
   set_message_attribute_str(handle,"instance",full_inst_path);
   set_message_attribute_str(handle,"original_type",original_type_name);
   set_message_attribute_str(handle,"override_type",override_type_name);
   pli_inst.end_tr(handle);
endfunction

function void log_factory_info(string label,string original_type_name,string override_type_name,string full_inst_path);
  string message;

  if (verdi_factory_counter==0)
      $display("*Verdi* Enable Verdi Factory Dumping.");
  verdi_factory_counter++;
  $sformat(message,"original_type_name=%s override_type_name=%s full_inst_path=%s",original_type_name,override_type_name,full_inst_path);
  log_factory_info_into_fsdb(label,original_type_name,override_type_name,full_inst_path);
  `ovm_info(label,message,OVM_LOW);
endfunction

endclass
`endif
`endif
