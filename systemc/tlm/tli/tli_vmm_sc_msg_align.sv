/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

`ifndef TLI_VMM_SC_MSG_ALIGN_SV
`define TLI_VMM_SC_MSG_ALIGN_SV

`include "vmm.sv"

module tli_vmm_sc_msg_align;
import "DPI" context function void tli_util_set_vmm_sc_msg_align_scope(input string scope);

export "DPI" task tli_util_sc_msg;
export "DPI" task tli_util_set_vmm_log_configuration;
// vmm_log  for one vmm_log for multiple SC_threads
vmm_log  G_tli_mirror_vmm_log = new("SystemC", "reporter");
// simple hash table for vmm_logs based on SC_thread name 
vmm_log  G_tli_mirror_vmm_log_instName[string];

// VMM alignment disabled, = 0, single vmm_log =1, multiple vmm_logs = 2
// default is multiple vmm_log
int G_tli_configured_vmm_log = 2;

task automatic tli_util_get_sysc_vmm_log_by_instName(
	input string instName,
	output vmm_log log);

  vmm_log null_log;

  case(G_tli_configured_vmm_log)
	0: // no VMM alignment
            log = null_log;
        1: // single vmm_log
            log = G_tli_mirror_vmm_log;
        2: // multiple vmm_logs
            begin
              log = G_tli_mirror_vmm_log_instName[instName];
              // if not found in table, create vmm_log and store in table under instName
              if (!log) begin
                log = new("SystemC", instName);
                G_tli_mirror_vmm_log_instName[instName] = log;
              end
            end
  endcase

endtask


task automatic tli_util_set_vmm_log_configuration(
	input int vmm_log_usage);
    // vmm_log_usage: 0 -> no VMM alignment, 1 -> single vmm_log, 2-> multiple vmm_logs
  G_tli_configured_vmm_log = vmm_log_usage;  
endtask

task automatic tli_util_sc_msg(
        input string instName,
        input string pure_msg,    // <---   new name
        input string fileInfo,    // <---   new argument
        input string fname,       // <---   new argument
        input string pname,       // <---   new argument
        input int lineno,         // <---   new arguemnt
        input int msgType);

  vmm_log log;
  string msg;

`ifdef  VMM_LOG_FORMAT_FILE_LINE
        msg = {pure_msg, pname};
`else
        msg = {pure_msg, fileInfo, pname};
`endif

  tli_util_get_sysc_vmm_log_by_instName(instName, log);
  case (msgType)
        0:   // INFO -> note
            if (log.start_msg(vmm_log::NOTE_TYP, vmm_log::NORMAL_SEV
`ifdef VMM_LOG_FORMAT_FILE_LINE
                        , fname, lineno
`endif
            )) begin
                 void'(log.text(msg));
                 log.end_msg();
            end
        1:  // Warning -> warning
if (log.start_msg(vmm_log::FAILURE_TYP, vmm_log::WARNING_SEV
`ifdef VMM_LOG_FORMAT_FILE_LINE
                        , fname, lineno
`endif
            )) begin
                 void'(log.text(msg));
                 log.end_msg();
            end
        2:   // Error -> error
            if (log.start_msg(vmm_log::FAILURE_TYP, vmm_log::ERROR_SEV
`ifdef VMM_LOG_FORMAT_FILE_LINE
                        , fname, lineno
`endif
            )) begin
                 void'(log.text(msg));
                 log.end_msg();
            end
        3:   // Fatal -> fatal
           begin
                   // let SystemC produce the C++ call stack
             log.modify( , , , , , , , , vmm_log::CONTINUE);
                if (log.start_msg(vmm_log::FAILURE_TYP, vmm_log::FATAL_SEV
`ifdef VMM_LOG_FORMAT_FILE_LINE
                            , fname, lineno
`endif
                )) begin
                     void'(log.text(msg));
                     log.end_msg();
                end
             log.unmodify();
           end
  endcase
endtask

string scope;
initial  begin
scope = $psprintf("%M");
// $display("set scope my module: ", scope);
tli_util_set_vmm_sc_msg_align_scope(scope);
end
endmodule
`endif 
