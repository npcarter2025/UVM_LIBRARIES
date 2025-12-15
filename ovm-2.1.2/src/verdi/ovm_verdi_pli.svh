`ifndef OVM_VERDI_PLI_SVH
`define OVM_VERDI_PLI_SVH

`include "./ovm_verdi_pli_base.svh"

`ifdef XVM // Verdi P10049895-123644
`undef VERDI_TRANS_RECORDER_DPI_SVH
`endif
// 9001346000 9001445100
`ifndef VERDI_REPLACE_DPI_WITH_PLI
`ifdef VCS
`ifdef __VERDI_TRANS_HEADER
`define STRINGIFY(x) `"x`"
`include `STRINGIFY(`__VERDI_TRANS_HEADER)
`else
`include "./verdi_trans_recorder_dpi.svh" // 6000025017
`endif
`endif
`endif

class ovm_verdi_pli;
  static local ovm_verdi_pli m_inst;

  static function ovm_verdi_pli get_inst();
    if(m_inst == null) begin
       process p = process::self();
       string p_rand = p.get_randstate();
       m_inst = new;
       p.set_randstate(p_rand);
    end
    return m_inst;
  endfunction

`ifndef VERDI_REPLACE_DPI_WITH_PLI
  function int create_stream_begin(string stream_str,string desc="");
    int streamId = 0;
    int state = 0;

    streamId = fsdbTransDPI_create_stream_begin(state, stream_str, desc, "");
    return streamId;
  endfunction

  function void create_stream_end(int stream_id);
    int state = 0;

    fsdbTransDPI_create_stream_end(state,stream_id,"");
  endfunction

`ifdef XVM
  function int get_ended_stream_id(string stream_str,string option="");
    int streamId = 0;
    int state = 0;

    streamId = fsdbTransDPI_get_ended_stream_id(state, stream_str, option);
    return streamId;
  endfunction
`endif

  function longint begin_tr(int stream,string type_str);
    longint handle = 0;
    int state = 0;
    string options = "";

    handle = fsdbTransDPI_begin(state, stream, type_str, options);
    return handle;
  endfunction

  function void end_tr(longint txh);
    int state = 0;

    fsdbTransDPI_end(state, txh, "");
  endfunction

  function void link_tr(string relation,longint h1,longint h2);
    int state = 0;

    fsdbTransDPI_add_relation(state, relation, h1, h2, "");
  endfunction

  function void add_dense_attribute_enum_severity_type(longint txh,int severity,string attr_name);
    int state = 0;
    int unsigned enum_id = 0;
    ovm_severity_type severity_type;

    case(severity)
         OVM_INFO: severity_type = OVM_INFO;
         OVM_WARNING: severity_type = OVM_WARNING;
         OVM_ERROR: severity_type = OVM_ERROR;
         OVM_FATAL: severity_type = OVM_FATAL;
       endcase
    enum_id = fsdbTransDPI_get_enum_id(state, "severity_type");
    fsdbTransDPI_define_enum_int_attribute(state, txh, attr_name, enum_id, severity_type, "");
  endfunction

  function void add_attribute_severity_type(longint txh,ovm_severity_type severity_type,string attr_name);
    int state = 0;
    int unsigned enum_id = 0;

    enum_id = fsdbTransDPI_get_enum_id(state, "severity_type");
    fsdbTransDPI_add_enum_int_attribute(state, txh, attr_name, enum_id, severity_type, "");
  endfunction

  function void add_dense_attribute_enum_verbosity_type(longint txh,int verbosity,string attr_name);
    int state = 0;
    int unsigned enum_id = 0;
    ovm_verbosity verbosity_type;

    case(verbosity)
         OVM_NONE: verbosity_type = OVM_NONE;
         OVM_LOW: verbosity_type = OVM_LOW;
         OVM_MEDIUM: verbosity_type = OVM_MEDIUM;
         OVM_HIGH: verbosity_type = OVM_HIGH;
         OVM_FULL: verbosity_type = OVM_FULL;
         OVM_DEBUG: verbosity_type = OVM_DEBUG;
    endcase
    enum_id = fsdbTransDPI_get_enum_id(state, "verbosity_type");
    fsdbTransDPI_define_enum_int_attribute(state, txh, attr_name, enum_id, verbosity_type, "");
  endfunction

  function void add_attribute_verbosity_type(longint txh,ovm_verbosity verbosity_type,string attr_name);
    int state = 0;
    int unsigned enum_id = 0;

    enum_id = fsdbTransDPI_get_enum_id(state, "verbosity_type");
    fsdbTransDPI_add_enum_int_attribute(state, txh, attr_name, enum_id, verbosity_type, "");
  endfunction

  function void add_dense_attribute_logic(longint txh,ovm_bitstream_t value,string attr_name,string radix_name,string numbits_name="");
    int state = 0, numbits = 0;

    numbits = numbits_name.atoi();
    fsdbTransDPI_define_logicvec_attribute(state, txh, attr_name, value, numbits, radix_name);
  endfunction

  function void add_attribute_logic(longint txh,ovm_bitstream_t value,string attr_name,string radix_name,string numbits_name);
    int state = 0, numbits = 0;

    numbits = numbits_name.atoi();
    fsdbTransDPI_add_logicvec_attribute(state, txh, attr_name, value, numbits, radix_name);
  endfunction

  function void add_dense_attribute_int(longint txh,int int_value,string attr_name);
    int state = 0;

    fsdbTransDPI_define_int_attribute(state, txh, attr_name, int_value, "+radix+dec");
  endfunction

  function void add_attribute_int(longint txh,int int_value,string attr_name);
    int state = 0;

    fsdbTransDPI_add_int_attribute(state, txh, attr_name, int_value, "+radix+dec");
  endfunction

  function void add_attribute_real(longint txh,real real_value,string attr_name,string numbits_name);
    int state = 0;

    fsdbTransDPI_add_real_attribute(state, txh, attr_name, real_value, "");
  endfunction

  function void add_dense_attribute_string(longint txh,string str_value,string attr_name);
    int state = 0;

    fsdbTransDPI_define_string_attribute(state, txh,  attr_name, str_value, "");
  endfunction

  function void add_attribute_string(longint txh,string str_value,string attr_name,string numbits_name);
    int state = 0;
    fsdbTransDPI_add_string_attribute(state, txh, attr_name, str_value, "");
  endfunction

  function void add_attribute_string_hidden(longint txh,string str_value,string attr_name);
    int state = 0;

    case (attr_name)
      "object_type": fsdbTransDPI_add_string_attribute(state, txh, "object_type", str_value, "");
      "sequencer_type": fsdbTransDPI_add_string_attribute(state, txh, "sequencer_type", str_value, "+hidden");
      "starting_phase": fsdbTransDPI_add_string_attribute(state, txh, "starting_phase", str_value, "+hidden");
      "parent_sequence": fsdbTransDPI_add_string_attribute(state, txh, "parent_sequence", str_value, "+hidden");
    endcase
  endfunction

  function void add_dense_attribute_trans_type_enum(longint txh,verdi_trans_type1 trans_type_enum);
    int state = 0;
    int unsigned enum_id = 0;

    enum_id = fsdbTransDPI_get_enum_id(state, "trans_type_enum");
    fsdbTransDPI_define_enum_int_attribute(state, txh, "$trans_type", enum_id, trans_type_enum, "");
  endfunction

  function void add_attribute_trans_type_enum(longint txh,verdi_trans_type1 trans_type_enum);
    int state = 0;
    int unsigned enum_id = 0;

    enum_id = fsdbTransDPI_get_enum_id(state, "trans_type_enum");
    fsdbTransDPI_add_enum_int_attribute(state, txh, "$trans_type", enum_id, trans_type_enum, "");
  endfunction

  function void set_label(longint txh,string label);
    int state = 0;

    if (label!="")
        fsdbTransDPI_set_label(state, txh, label, "");
  endfunction

//`ifdef OVM_VERDI_VIF_RECORD

  function void add_stream_attribute(int streamId, string attr_val, string attr);
    int state = 0;

    fsdbTransDPI_stream_add_string_attribute(state, streamId, attr, attr_val, "");
  endfunction

  function void add_scope_attribute(string inst_scope_name, string inst_vif_name, string attr_name);
    int state = 0;

    fsdbTransDPI_scope_add_string_attribute(state, inst_scope_name, attr_name, inst_vif_name, "");
  endfunction   

//`endif

`else

  function int create_stream_begin(string stream_str,string desc="");
    int streamId = 0;
    static string stream_name = "", desc_str="";

    stream_name = stream_str;
    desc_str = desc; 
    if (desc_str!="")
        streamId = $fsdbTrans_create_stream_begin(stream_name,desc_str);
    else
        streamId = $fsdbTrans_create_stream_begin(stream_name);
    return streamId;
  endfunction

  function void create_stream_end(int stream_id);
    static int streamId = 0;

    streamId = stream_id;
    $fsdbTrans_create_stream_end(streamId);
  endfunction

  function int begin_tr(int stream,string type_str);
    static int st_stream;
    int handle = 0;

    st_stream = stream;
    if (type_str=="+type+transaction")
        handle = $fsdbTrans_begin(st_stream,"+type+transaction");
    else
        handle = $fsdbTrans_begin(st_stream,type_str);
    return handle;
  endfunction

  function void end_tr(longint stream);
    static longint st_stream;

    st_stream = stream;
    $fsdbTrans_end(st_stream); 
  endfunction

  function void link_tr(string relation,longint h1,longint h2);
    static string st_relation = "";
    static longint st_h1 = 0, st_h2 = 0;

    st_relation = relation;
    st_h1 = h1;
    st_h2 = h2;
    $fsdbTrans_add_relation(st_relation,st_h1,st_h2); 
  endfunction

  function void add_dense_attribute_enum_severity_type(longint txh,int severity,string attr_name);
    static longint st_txh = 0;
    static ovm_severity_type st_severity_type;
    static string st_attr_name = "";

    case(severity)
         OVM_INFO: st_severity_type = OVM_INFO;
         OVM_WARNING: st_severity_type = OVM_WARNING;
         OVM_ERROR: st_severity_type = OVM_ERROR;
         OVM_FATAL: st_severity_type = OVM_FATAL;
       endcase
    st_txh = txh;
    $sformat(st_attr_name,"+name+%s",attr_name);
    $fsdbTrans_define_attribute(st_txh, st_severity_type, st_attr_name);
  endfunction


  function void add_attribute_severity_type(longint txh,ovm_severity_type severity_type,string attr_name);
    static longint st_txh = 0;
    static ovm_severity_type st_severity_type;
    static string st_attr_name = "";

    st_txh = txh;
    st_severity_type = severity_type;
    st_attr_name = attr_name;   
    $fsdbTrans_add_attribute(st_txh, st_severity_type, st_attr_name);
  endfunction

  function void add_dense_attribute_enum_verbosity_type(longint txh,int verbosity,string attr_name);
    static longint st_txh = 0;
    static ovm_verbosity st_verbosity_type;
    static string st_attr_name = "";

    case(verbosity)
         OVM_NONE: st_verbosity_type = OVM_NONE;
         OVM_LOW: st_verbosity_type = OVM_LOW;
         OVM_MEDIUM: st_verbosity_type = OVM_MEDIUM;
         OVM_HIGH: st_verbosity_type = OVM_HIGH;
         OVM_FULL: st_verbosity_type = OVM_FULL;
         OVM_DEBUG: st_verbosity_type = OVM_DEBUG;
    endcase

    st_txh = txh;
    $sformat(st_attr_name,"+name+%s",attr_name);
    $fsdbTrans_define_attribute(st_txh, st_verbosity_type, st_attr_name);
  endfunction
 
  function void add_attribute_verbosity_type(longint txh,ovm_verbosity verbosity_type,string attr_name);
    static longint st_txh = 0;
    static ovm_verbosity st_verbosity_type;
    static string st_attr_name = "";

    st_txh = txh;
    st_verbosity_type = verbosity_type;
    st_attr_name = attr_name;
    $fsdbTrans_add_attribute(st_txh, st_verbosity_type, st_attr_name);
  endfunction

  function void add_dense_attribute_logic(longint txh,ovm_bitstream_t value,string attr_name,string radix_name);
    static longint st_txh = 0;
    static ovm_bitstream_t st_value;
    static string st_attr_name = "";

    st_txh = txh;
    st_value = value;
    $sformat(st_attr_name,"+name+%s",attr_name);
    case(radix_name)
      "+radix+bin": $fsdbTrans_define_attribute(st_txh, st_value, st_attr_name, "+radix+bin");
      "+radix+dec": $fsdbTrans_define_attribute(st_txh, st_value, st_attr_name, "+radix+dec");
      "+radix+oct": $fsdbTrans_define_attribute(st_txh, st_value, st_attr_name, "+radix+oct");
      "+radix+hex": $fsdbTrans_define_attribute(st_txh, st_value, st_attr_name, "+radix+hex");
      default: $fsdbTrans_define_attribute(st_txh, st_value, st_attr_name);
    endcase
  endfunction

  function void add_attribute_logic(longint txh,ovm_bitstream_t value,string attr_name,string radix_name,string numbits_name);
    static longint st_txh = 0; 
    static ovm_bitstream_t st_value;
    static string st_attr_name = "", st_numbits_name = "";
   
    st_txh = txh;
    st_value = value;
    st_attr_name = attr_name;
    st_numbits_name = numbits_name; 
    case(radix_name)
      "+radix+bin": $fsdbTrans_add_attribute(st_txh, st_value, st_attr_name, "+radix+bin", st_numbits_name);
      "+radix+dec": $fsdbTrans_add_attribute(st_txh, st_value, st_attr_name, "+radix+dec", st_numbits_name);
      "+radix+oct": $fsdbTrans_add_attribute(st_txh, st_value, st_attr_name, "+radix+oct", st_numbits_name);
      "+radix+hex": $fsdbTrans_add_attribute(st_txh, st_value, st_attr_name, "+radix+hex", st_numbits_name);
      default: $fsdbTrans_add_attribute(st_txh, st_value, st_attr_name, st_numbits_name);
    endcase  
  endfunction

  function void add_dense_attribute_int(longint txh,int int_value,string attr_name);
    static longint st_txh = 0;
    static int st_int_value;
    static string st_attr_name = "";

    st_txh = txh;
    st_int_value = int_value;
    $sformat(st_attr_name,"+name+%s",attr_name);
    $fsdbTrans_define_attribute(st_txh, st_int_value, st_attr_name, "+radix+dec");
  endfunction

  function void add_attribute_int(longint txh,int int_value,string attr_name);
    static longint st_txh = 0;
    static int st_int_value;
    static string st_attr_name = "";

    st_txh = txh;
    st_int_value = int_value;
    st_attr_name = attr_name;
    $fsdbTrans_add_attribute(st_txh, st_int_value, st_attr_name, "+radix+dec", "+numbit+32");
  endfunction
 
  function void add_attribute_real(longint txh,real real_value,string attr_name,string numbits_name);
    static longint st_txh = 0;
    static real st_real_value;
    static string st_attr_name = "", st_numbits_name = "";

    st_txh = txh;
    st_real_value = real_value;
    st_attr_name = attr_name;
    st_numbits_name = numbits_name;
    $fsdbTrans_add_attribute(st_txh, st_real_value, st_attr_name, st_numbits_name);
  endfunction

  function void add_dense_attribute_string(longint txh,string str_value,string attr_name);
    static longint st_txh = 0;
    static string st_str_value="", st_attr_name="";

    st_txh = txh;
    st_str_value = str_value;
    $sformat(st_attr_name,"+name+%s",attr_name);
    $fsdbTrans_define_attribute(st_txh, st_str_value, st_attr_name);
  endfunction

  function void add_attribute_string(longint txh,string str_value,string attr_name,string numbits_name);
    static longint st_txh = 0;
    static string st_str_value="", st_attr_name="", st_numbits_name="";

    st_txh = txh;
    st_str_value = str_value;
    st_attr_name = attr_name;
    st_numbits_name = numbits_name;
    $fsdbTrans_add_attribute(st_txh, st_str_value, st_attr_name, st_numbits_name);
  endfunction

  function void add_attribute_string_hidden(longint txh,string str_value,string attr_name);
    static longint st_txh = 0;
    static string st_str_value;

    st_txh = txh;
    st_str_value = str_value;
    case (attr_name)
      "+name+object_type": $fsdbTrans_add_attribute(st_txh, st_str_value, "+name+object_type", "+numbit+0", "+hidden");
      "+name+sequencer_type": $fsdbTrans_add_attribute(st_txh, st_str_value, "+name+sequencer_type", "+numbit+0", "+hidden");
      "+name+starting_phase": $fsdbTrans_add_attribute(st_txh, st_str_value, "+name+starting_phase", "+numbit+0", "+hidden");
      "+name+parent_sequence": $fsdbTrans_add_attribute(st_txh, st_str_value, "+name+parent_sequence", "+numbit+0", "+hidden");
    endcase
  endfunction

  function void add_dense_attribute_trans_type_enum(longint txh,verdi_trans_type1 trans_type_enum);
    static longint st_txh = 0;
    static verdi_trans_type1 st_trans_type_enum;

    st_txh = txh;
    st_trans_type_enum = trans_type_enum;
    $fsdbTrans_define_attribute(st_txh, st_trans_type_enum, "+name+$trans_type");
  endfunction

  function void add_attribute_trans_type_enum(longint txh,verdi_trans_type1 trans_type_enum);
    static longint st_txh = 0;
    static verdi_trans_type1 st_trans_type_enum;

    st_txh = txh;
    st_trans_type_enum = trans_type_enum;
    $fsdbTrans_add_attribute(st_txh, st_trans_type_enum, "+name+$trans_type");
  endfunction

  function void set_label(longint txh,string label);
    static longint st_txh = 0;
    static string st_label;

    st_txh = txh;
    st_label = label;
    if (st_label!="")
        $fsdbTrans_set_label(st_txh,st_label); 
  endfunction

//`ifdef OVM_VERDI_VIF_RECORD

  function void add_stream_attribute(int streamId, string attr_val, string attr);
    static int st_streamId = 0;
    static string st_attr_val, st_attr;

    st_streamId = streamId;
    st_attr_val = attr_val;
    st_attr = attr;
    $fsdbTrans_add_stream_attribute(st_streamId, st_attr_val, st_attr);
  endfunction

  function void add_scope_attribute(string inst_scope_name, string inst_vif_name, string attr_name);
    static string st_inst_scope_name, st_inst_vif_name, st_attr_name;

    st_inst_scope_name = inst_scope_name;
    st_inst_vif_name = inst_vif_name;
    st_attr_name = attr_name;
    $fsdbTrans_add_scope_attribute(st_inst_scope_name, st_inst_vif_name, st_attr_name);
  endfunction    

//`endif
`endif
endclass
`endif
