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

`ifndef OVM_VCS_LOG_INTERFACE
`define OVM_VCS_LOG_INTERFACE

//----------------------------------------------------------------------------
// vcs_ovm_log_report - used to record log messages
// Called from base/ovm_extern_report_server
// Should be used in conjunction with +OVM_LOG_RECORD run-time switch 
//----------------------------------------------------------------------------

static function void vcs_ovm_log_report(string id, string name, ovm_severity severity, int verbosity, string filename, int line, string message);
    string stream, msg, finfo, title;
    stream = msglog_pkg::map_name($psprintf("LOG.%0s", id));
    title  = name;
    if (filename != "") 
	finfo = $psprintf("%s(%0d):", filename, line);
    else
        finfo = "";
    msg = {"<html>", finfo, "<pre>", message, "</pre></html>"};
    `msglog_decode(stream, verbosity, "report_server", severity, title, msg)   
endfunction

// Append process_report to send info to VPD when OVM_LOG_RECORD
`endif // `ifndef OVM_VCS_LOG_INTERFACE
 
