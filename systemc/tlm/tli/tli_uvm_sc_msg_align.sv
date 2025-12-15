/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
`ifndef TLI_UVM_SC_MSG_ALIGN_SV
`define TLI_UVM_SC_MSG_ALIGN_SV

package tli_uvm_sc_msg_align_pkg;
  import uvm_pkg::uvm_report_object;

  class tli_uvm_msg_align_data;
    static uvm_report_object   G_tli_mirror_uvm_log = new("SystemC(reporter)");
    static int G_tli_configured_uvm_log = 2;
    static uvm_report_object  G_tli_mirror_uvm_log_instName[string];

     static function automatic uvm_report_object tli_util_uvm_sc_get_log_by_instName(
          input string instName);

      uvm_report_object null_log, log;
      string newname;

      case(G_tli_configured_uvm_log)
          0: // no UVM alignment
              log = null_log;
          1: // single UVM report object
              log = G_tli_mirror_uvm_log;
          2: // multiple UVM report objects
              begin
                newname = {"SystemC(", instName,")"};
                log = G_tli_mirror_uvm_log_instName[instName];
                // if not found in table, create uvm_log and store in table under instName
                if (!log) begin
                  log = new(newname);
                  G_tli_mirror_uvm_log_instName[instName] = log;
                end
              end
      endcase
      tli_util_uvm_sc_get_log_by_instName = log;
    endfunction
  endclass

  function uvm_report_object  tli_util_uvm_sc_get_log_by_instName(input string instName);
     tli_util_uvm_sc_get_log_by_instName = tli_uvm_msg_align_data::tli_util_uvm_sc_get_log_by_instName(instName);
  endfunction

endpackage

import tli_uvm_sc_msg_align_pkg::tli_util_uvm_sc_get_log_by_instName;

module tli_uvm_sc_msg_align;

  import "DPI" context function void tli_util_set_uvm_sc_msg_align_scope(input string scope);
  export "DPI" task tli_util_sc_uvm_msg;
  export "DPI" task tli_util_set_uvm_log_configuration;

  import uvm_pkg::UVM_DISPLAY;
  import uvm_pkg::UVM_LOG;
  import uvm_pkg::UVM_INFO;
  import uvm_pkg::UVM_WARNING;
  import uvm_pkg::UVM_ERROR;
  import uvm_pkg::UVM_FATAL;
  import uvm_pkg::UVM_MEDIUM;
  import uvm_pkg::uvm_top;
  import tli_uvm_sc_msg_align_pkg::tli_uvm_msg_align_data;

  task automatic tli_util_set_uvm_log_configuration(
        input int uvm_log_usage);
    // uvm_log_usage: 0 -> no UVM alignment, 1 -> single uvm report, 2-> multiple uvm reports
    tli_uvm_msg_align_data::G_tli_configured_uvm_log = uvm_log_usage;
  endtask

  task automatic tli_util_sc_uvm_msg(
        input string instName,  // <---   SC instname
        input string pure_msg,  // <---   SC-msg
        input string id,        // <---   msg-id
        input string fname,     // <---   SC-filename
        input string pname,     // <---   SC process 
        input int lineno,       // <---   SC-line number
        input int msgType);     // <---   nessgae type (info, ..., fatal)

     uvm_pkg::uvm_report_object my_msg_class;
     string msg;
     string ID_nr;
     //  variables for file log behavior in case top_uvm has been configured to print msg into file
     int filehdle = 0;
     int do_reset = 0;
     uvm_pkg::uvm_severity uvm_sev = UVM_INFO;
     uvm_pkg::uvm_action   uvm_act = UVM_DISPLAY;
     uvm_pkg::uvm_action   uvm_act_orig;

     case (msgType)
         0: uvm_sev = UVM_INFO;
         1: uvm_sev = UVM_WARNING;
         2: uvm_sev = UVM_ERROR;
         3: uvm_sev = UVM_FATAL;
     endcase

     my_msg_class = tli_util_uvm_sc_get_log_by_instName(instName);
     uvm_act_orig = my_msg_class.get_report_action(uvm_sev, "");

     // In case of FATAL, call only display settings (display and/or log), don't exit
     if (uvm_sev == UVM_FATAL) begin
         if (uvm_act_orig & UVM_LOG) 
              my_msg_class.set_report_severity_action(UVM_FATAL, UVM_DISPLAY | UVM_LOG);
         else
             my_msg_class.set_report_severity_action(UVM_FATAL, UVM_DISPLAY);
     end

     //  SC-UVM msg log has precedence over top_uvm with respect to file log
     if (my_msg_class.get_report_file_handle(uvm_sev, "") == 0 &&
         my_msg_class.get_report_file_handle(uvm_sev, id) == 0) begin
         filehdle = uvm_top.get_report_file_handle(uvm_sev, "");
         if (filehdle != 0) begin
             do_reset     = 1;
             uvm_act      = uvm_top.get_report_action(uvm_sev, "");
             my_msg_class.set_report_severity_file(uvm_sev, filehdle);
             my_msg_class.set_report_severity_action(uvm_sev, uvm_act);
             // In case of FATAL, call only display settings (display and/or log), don't exit
             if (uvm_sev == UVM_FATAL) begin
                 if (uvm_act & UVM_LOG)
                      my_msg_class.set_report_severity_action(UVM_FATAL, UVM_DISPLAY | UVM_LOG);
                 else
                      my_msg_class.set_report_severity_action(UVM_FATAL, UVM_DISPLAY);
             end
         end
     end

     //  create message
     if (tli_uvm_msg_align_data::G_tli_configured_uvm_log == 2)
        msg = pure_msg;
     else
        msg = {pure_msg, "  ", pname};

      //  issue message
     case (msgType)
        0: 
            if (my_msg_class.get_report_verbosity_level() <=  uvm_top.get_report_verbosity_level() 
                && UVM_MEDIUM <= my_msg_class.get_report_verbosity_level()) begin
               my_msg_class.uvm_report_info(id, msg, , fname, lineno);
            end
        1: my_msg_class.uvm_report_warning(id, msg, , fname, lineno);
        2: my_msg_class.uvm_report_error  (id, msg, , fname, lineno);
        3: my_msg_class.uvm_report_fatal  (id, msg, , fname, lineno);
     endcase
 
      // reset display behavior in case top_uvm has been configured to put message in a file.
     if (do_reset == 1) begin
        my_msg_class.set_report_severity_file(uvm_sev, 0);
        my_msg_class.set_report_severity_action(uvm_sev, uvm_act_orig);
     end
  endtask

  string scope;
  initial begin
      scope = $psprintf("%M");
      tli_util_set_uvm_sc_msg_align_scope(scope);
  end     // initial
endmodule
`endif

