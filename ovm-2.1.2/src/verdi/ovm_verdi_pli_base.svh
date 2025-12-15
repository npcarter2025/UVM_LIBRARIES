
`ifndef OVM_VERDI_PLI_BASE_SVH
`define OVM_VERDI_PLI_BASE_SVH

`ifndef OVM_COMPILE_VERDI_RECORDER
typedef class ovm_port_component_base;
`endif
static bit is_ovm_hier_trace_checked1 = 0;
static bit is_verdi_trace_hier1 = 0;
static integer streamArrByName [string];
static string  streamArrByHandle [integer];
static string  transactionArrByHandle [integer];

typedef enum
{
  MESSAGE_,
  ACTION_,
  GROUP_,
  TRANSACTION_
} verdi_trans_type1;

function automatic void ovm_split_string2 (string str, byte sep, ref string values[$]);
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

function void option_hier_check_by_sep1 (string option_name,byte sep);
    string split_values[$];

    ovm_split_string2(option_name, sep, split_values);
    foreach (split_values[j]) begin
      case (split_values[j])
      "HIER": is_verdi_trace_hier1 = 1;
      "UVM_AWARE": is_verdi_trace_hier1 = 1;
      endcase
    end

endfunction

function void is_verdi_trace_hier_used1();
    string option_name;

    if ($value$plusargs("OVM_VERDI_TRACE=%s", option_name)) begin
        option_hier_check_by_sep1(option_name,"|");
        option_hier_check_by_sep1(option_name,"+");
    end else if ($value$plusargs("UVM_VERDI_TRACE=%s", option_name)) begin
        option_hier_check_by_sep1(option_name,"|");
        option_hier_check_by_sep1(option_name,"+");
    end
endfunction

function bit is_ovm_hier_trace1();
    if (!is_ovm_hier_trace_checked1) begin
        is_verdi_trace_hier_used1();
        is_ovm_hier_trace_checked1 = 1;
    end
    return is_verdi_trace_hier1;
endfunction

`endif
