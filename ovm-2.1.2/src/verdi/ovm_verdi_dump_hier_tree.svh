`ifndef _OVM_VERDI_DUMP_HIER_TREE_SVH_
`define _OVM_VERDI_DUMP_HIER_TREE_SVH_

// ./base/ovm_globals.svh
// global setting

`include "./ovm_verdi_config_log.sv"
static bit is_ovm_config_trace_checked = 0;
static bit is_verdi_trace_config = 0;
static int verdi_config_counter = 0;
static ovm_verdi_config_log config_log_inst = ovm_verdi_config_log::get_inst();

function automatic void ovm_split_string1 (string str, byte sep, ref string values[$]);
  static int s = 0, e = 0;
  values.delete();
  s = 0;
  e = 0;
  while(e < str.len()) begin
    for(s=e; e<str.len(); ++e)
      if(str[e] == sep) break;
    if(s != e)
      values.push_back(str.substr(s,e-1));
    e++;
  end
endfunction

function void option_config_check_by_sep (string option_name,byte sep);
    string split_values[$];

    ovm_split_string1(option_name, sep, split_values);
    foreach (split_values[j]) begin
      case (split_values[j])
      "UVM_AWARE": is_verdi_trace_config = 1;
      endcase
    end

endfunction

function void is_verdi_trace_config_used();
    string option_name;

    if ($value$plusargs("OVM_VERDI_TRACE=%s", option_name)) begin
        option_config_check_by_sep(option_name,"|");
        option_config_check_by_sep(option_name,"+");
    end else if ($value$plusargs("UVM_VERDI_TRACE=%s", option_name)) begin
        option_config_check_by_sep(option_name,"|");
        option_config_check_by_sep(option_name,"+");
    end
    if ($test$plusargs("UVM_CONFIG_DB_TRACE")) begin
        is_verdi_trace_config = 1;
    end
endfunction

function bit is_ovm_config_trace();
    if (!is_ovm_config_trace_checked) begin
        is_verdi_trace_config_used();
        is_ovm_config_trace_checked = 1;
    end
    return is_verdi_trace_config;
endfunction

`include "./ovm_verdi_hier_log.sv"
static bit is_ovm_hier_trace_checked = 0;
static bit is_verdi_trace_hier = 0;
static int verdi_hier_counter = 0;
static ovm_verdi_hier_log hier_log_inst = ovm_verdi_hier_log::get_inst();

function void option_hier_check_by_sep (string option_name,byte sep);
    string split_values[$];

    ovm_split_string1(option_name, sep, split_values);
    foreach (split_values[j]) begin
      case (split_values[j])
      "HIER": is_verdi_trace_hier = 1;
      "UVM_AWARE": is_verdi_trace_hier = 1;
      endcase
    end

endfunction

function void is_verdi_trace_hier_used();
    string option_name;

    if ($value$plusargs("OVM_VERDI_TRACE=%s", option_name)) begin
        option_hier_check_by_sep(option_name,"|");
        option_hier_check_by_sep(option_name,"+");
    end else if ($value$plusargs("UVM_VERDI_TRACE=%s", option_name)) begin
        option_hier_check_by_sep(option_name,"|");
        option_hier_check_by_sep(option_name,"+");
    end
endfunction

function bit is_ovm_hier_trace();
    if (!is_ovm_hier_trace_checked) begin
        is_verdi_trace_hier_used();
        is_ovm_hier_trace_checked = 1;
    end
    return is_verdi_trace_hier;
endfunction

// ovm_component::new
function ovm_component_new_func(ovm_component ovm_this, string name, ovm_component parent, ovm_root ovm_top);
    ovm_port_component_base port_component;

    if (is_ovm_hier_trace() && !$cast(port_component, ovm_this)) begin
      string label, message, stream, full_name, full_type_name, type_name;

      label = {"Creating ", name};
      message = "";
      stream = "SNPS_COMP_TRACE";
      full_name = {(parent==ovm_top?"":{parent.get_full_name(),"."}),name};
      type_name = ovm_this.get_type_name();

      if (name!="DHIER_COMP")
          hier_log_inst.log_hier_info_new("SNPS_COMP_TRACE",label,name,full_name,type_name,type_name);
    end
endfunction

// ovm_port_base::new
function ovm_port_base_new_func(string full_name, string type_name, string name);
    string label, message, stream;

    label = {"Creating ", name};
    message = "";
    hier_log_inst.log_hier_info_new("SNPS_PORT_TRACE",label,name,full_name,type_name,type_name);
endfunction

// ovm_port_base::connect
function ovm_port_base_connect_func(string this_get_name, string caller_name, string provider_get_name, string provider_get_full_name);
    string label, message, stream, provider_name;

    label = {"Connecting ", this_get_name, " with ", provider_get_name};
    message = "";
    provider_name = provider_get_full_name;
    hier_log_inst.log_hier_info_connect(label,caller_name,provider_name);
endfunction

`endif
