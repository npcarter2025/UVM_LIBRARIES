//-------------------------------------------------------------
// SYNOPSYS CONFIDENTIAL - This is an unpublished, proprietary work of 
// Synopsys, Inc., and is fully protected under copyright and trade 
// secret laws. You may not view, use, disclose, copy, or distribute this 
// file or any information contained herein except pursuant to a valid 
// written license from Synopsys. 
//-------------------------------------------------------------

`ifndef OVM_VERDI_DPI_SVH
`define OVM_VERDI_DPI_SVH

`ifdef OVM_NO_DPI
   `define OVM_NO_VERDI_DPI
`endif

`ifdef INCA
   `define OVM_NO_VERDI_DPI
`endif

`ifdef OVM_VERDI_DPI
    `undef OVM_NO_VERDI_DPI
`endif


`ifndef OVM_NO_VERDI_DPI
   import "DPI-C" context function int find_substr_by_C(input string org_str, input string search_str); 
// import "DPI-C" context function string ovm_verdi_dump_resource_value(input string rsrc, output chandle rtn_str_ptr);  //not use in OVM
   import "DPI-C" context function int verdi_dump_component_interface(input string scope_name, input int streamId);
// import "DPI-C" context function string ovm_verdi_upper_scope(input string inst_scope_name, output chandle upper_scope_pointer);  // not use in OVM
   import "DPI-C" context function void ovm_verdi_dhier_interface_by_classdefn(input string var_name,input int is_verdi_vif_debug=0);
   import "DPI-C" context function void ovm_verdi_dhier_interface_by_comp_hier(input string var_name,input int is_verdi_vif_debug=0);
   import "DPI-C" context function void ovm_retrieve_reg_def_class(input string var_name, input int _handle, input int is_objid_only=0);
   import "DPI-C" context function string ovm_retrieve_def_class(input string var_name, output int objid);
// import "DPI-C" context function int ovm_record_reg_decl_name(input int handle, input string parent_var_name, input string var_name, input string obj_name); // not use in OVM
// import "DPI-C" context function int ovm_check_is_sequencer(); // not use in OVM 
   import "DPI-C" context function string ovm_remove_array_index(input string name_w_ary_idx, output chandle name_c_ptr);
`else
   static int is_error_printed =0;
// function string ovm_remove_array_index(input string name_w_ary_idx, output chandle name_c_ptr);  // not use in OVM 

      if(is_error_printed) 
         return "";
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return "";
   endfunction

/* Not use in OVM
   function int ovm_check_is_sequencer();
      if(is_error_printed) 
         return 0;
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return 0;
   endfunction

   function string ovm_verdi_dump_resource_value(input string rsrc, output chandle rtn_str_ptr);
      if(is_error_printed) 
         return "";
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return "";
   endfunction
*/

   function int verdi_dump_component_interface(input string scope_name, input int streamId);
      if(is_error_printed) 
         return 0;
      is_error_printed = 1; 

      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return 0;
   endfunction

/* Not use in OVM
   function string ovm_verdi_upper_scope(input string inst_scope_name, chandle upper_scope_pointer);
      if(is_error_printed) 
         return "";
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return "";
   endfunction
*/

   function void ovm_verdi_dhier_interface_by_classdefn(input string var_name);
      if(is_error_printed) 
         return;
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return;
   endfunction

   function void ovm_verdi_dhier_interface_by_comp_hier(input string var_name);
      if(is_error_printed) 
         return;
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return;
   endfunction

   function void ovm_retrieve_reg_def_class(input string var_name, int stream_handle, input int is_objid_only=0); 
      if(is_error_printed) 
         return;
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return;
   endfunction

   function string ovm_retrieve_def_class(input string var_name, output int objid);
      if(is_error_printed) 
         return "";
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return "";
   endfunction

/* Not use in OVM 
   function int ovm_record_reg_decl_name(input int handle, input string parent_var_name, input string var_name, input string obj_name);
      if(is_error_printed) 
         return 0;
      is_error_printed = 1; 
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return 0;
   endfunction

   function int ovm_parse_rsrc_msg(input string message, output rsrc_msg_struct _msg_fields);
      if(is_error_printed)
         return 0;
      is_error_printed = 1;
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return 0;
   endfunction

   function int ovm_parse_phase_msg(input string message, output string domain, output string schedule, output string phase);
      if(is_error_printed)
         return 0;
      is_error_printed = 1;
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return 0;
   endfunction
*/

   function int ovm_find_substr_by_C(input string org_str, input string search_str);
      if(is_error_printed)
         return 0;
      is_error_printed = 1;
      ovm_report_info("OVM_VERDI_DPI",
         ($sformatf("ovm_verdi DPI routines are compiled off. Recompile without +define+OVM_NO_VERDI_DPI")));
      return 0;
   endfunction

`endif

   export "DPI-C" function pli_dhier_begin_event;
   export "DPI-C" function pli_dhier_set_label;
   export "DPI-C" function pli_dhier_add_attribute;
   export "DPI-C" function pli_dhier_add_attribute_int;
   export "DPI-C" function pli_dhier_end_event;
   export "DPI-C" function pli_trans_add_vif_attr;
   export "DPI-C" function pli_trans_add_class_name_attr;

   static int scope_hash[string];

   function void set_dhier_message_attribute_str(input int handle, input string valName, input string attrName);
     string attr_name;

`ifdef VERDI_REPLACE_DPI_WITH_PLI
     $sformat(attr_name,"+name+%s",attrName);
`else
     $sformat(attr_name,"%s",attrName);
`endif
     pli_inst.add_attribute_string(handle, valName, attr_name,"+numbit+0");
   endfunction

   function void set_dhier_message_attribute_int(input int handle, input int val, input string attrName);
     string attr_name;
     int st_handle;

`ifdef VERDI_REPLACE_DPI_WITH_PLI
     $sformat(attr_name,"+name+%s",attrName);
`else
     $sformat(attr_name,"%s",attrName);
`endif
     pli_inst.add_attribute_int(handle, val, attr_name);
   endfunction

   function int pli_dhier_begin_event(input string streamN);
      string comp_stream;
      automatic int streamId=0, handle=0, endedId=0; //Verdi P10049895-123644

      $sformat(comp_stream, "UVM.HIER_TRACE.%s", streamN);

`ifdef XVM // Verdi P10049895-123644
`ifndef VERDI_REPLACE_DPI_WITH_PLI
      endedId = pli_inst.get_ended_stream_id(comp_stream);
      if (!endedId) begin
          streamId = pli_inst.create_stream_begin(comp_stream);
          pli_inst.create_stream_end(streamId);
      end else begin
          streamId = endedId;
      end
`else
      if (!streamArrByName.exists(comp_stream)) begin
          streamId = pli_inst.create_stream_begin(comp_stream);
          streamArrByName[comp_stream] = streamId;
          pli_inst.create_stream_end(streamId);
      end else begin
          streamId = streamArrByName[comp_stream];
      end
`endif 
`else
      if (!streamArrByName.exists(comp_stream)) begin
          streamId = pli_inst.create_stream_begin(comp_stream);
          streamArrByName[comp_stream] = streamId;
          pli_inst.create_stream_end(streamId);
      end else begin
          streamId = streamArrByName[comp_stream];
      end
`endif

      handle = pli_inst.begin_tr(streamId,"+type+message");

      if (handle==0) begin
          $display("Failed to create transaction!\n");
          return 0;
      end

      return handle;
   endfunction

   function void pli_trans_add_class_name_attr(input string scope_name, input string attribute_value, input int streamId);
      string attribute_name;

      //attribute_name = "+name+class_name";
      attribute_name = "class_name";

`ifdef OVM_VERDI_VIF_RECORD
      if(streamId==0)
         pli_inst.add_scope_attribute(scope_name, attribute_value, attribute_name);
      else
         pli_inst.add_stream_attribute(streamId, attribute_value, attribute_name);
`else
        ovm_report_info("OVM_VERDI_DPI",($sformatf("scope=%s, %s=%s",scope_name, attribute_name, attribute_value)));

`endif
endfunction

   function void pli_trans_add_vif_attr(input string scope_name, input int idx, input string attribute_value, input int streamId);

      string attribute_name;

      if(idx==-1) begin
`ifdef VERDI_REPLACE_DPI_WITH_PLI
         attribute_name = "+name+verdi_link_interface";
`else
         attribute_name = "verdi_link_interface";
`endif
      end else begin
`ifdef VERDI_REPLACE_DPI_WITH_PLI
         $sformat(attribute_name, "+name+verdi_link_interface_%0d", idx);
`else
         $sformat(attribute_name, "verdi_link_interface_%0d", idx);
`endif
      end

`ifdef OVM_VERDI_VIF_RECORD
      if(streamId==0)
         pli_inst.add_scope_attribute(scope_name, attribute_value, attribute_name);
      else
         pli_inst.add_stream_attribute(streamId, attribute_value, attribute_name);
`else
         ovm_report_info("OVM_VERDI_DPI",($sformatf("scope=%s, %s=%s",scope_name, attribute_name, attribute_value)));

`endif

   endfunction

   function void pli_dhier_set_label(input int handle, input string label);

      pli_inst.set_label(handle, label);

   endfunction

   function void pli_dhier_add_attribute(input int handle, input string attr_name, input string attr_value);

      set_dhier_message_attribute_str(handle, attr_value, attr_name);

   endfunction

   function void pli_dhier_add_attribute_int(input int handle, input string attr_name, input int attr_value);

      set_dhier_message_attribute_int(handle, attr_value, attr_name);

   endfunction

   function void pli_dhier_end_event(input int handle);
      pli_inst.end_tr(handle);
   endfunction

`endif // end OVM_VERDI_DPI_SVH
