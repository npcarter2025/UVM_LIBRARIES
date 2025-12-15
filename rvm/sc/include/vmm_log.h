/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef VGCOMMON_RVM_ROOT_SC_STD_LIB_SRC_VMM_LOG_H
#define VGCOMMON_RVM_ROOT_SC_STD_LIB_SRC_VMM_LOG_H

#include <iostream>
#include <sstream>
#include <systemc>
using namespace sc_core;
using namespace std;

#define VERBOSE_MSG_TYPE "vmm_verbose"
#define DEBUG_MSG_TYPE "vmm_debug"
#define TRACE_MSG_TYPE "vmm_trace"
#define NOTE_MSG_TYPE "vmm_note"
#define WARNING_MSG_TYPE "vmm_warning"
#define ERROR_MSG_TYPE "vmm_error"
#define FATAL_MSG_TYPE "vmm_fatal"

extern unsigned int MaxErrorCount;
void vmmScReport(string,string,string,string,int);
void vmmScSetSeverity(string);
void vmmScStopErrorCount(unsigned int);

class vmm_debug
{
public:
//Enum for severity
enum verbosity_e { ERROR_SEV=0, WARNING_SEV=1, NORMAL_SEV=2, TRACE_SEV=3, DEBUG_SEV=4, VERBOSE_SEV=5, UNDEF_SEV=6};
//Variable which is set when user sets severity
static verbosity_e global_verbosity;
};

class default_settings
{
public:
   default_settings()
   {
      // setting default error count to 10
      MaxErrorCount = 10;
      // setting severity NOTE_MSG_TYPE as default
      vmmScSetSeverity(NOTE_MSG_TYPE);
      //setting fatal action not to crash/abort by default
      sc_report_handler::set_actions(FATAL_MSG_TYPE,SC_LOG|SC_CACHE_REPORT|SC_THROW ); 
   }
};


static std::ostringstream vmm_log_os;
static std::ostringstream vmm_log_sev;

#define VMM_FATAL(nm,txt)                                          \
   vmmScReport(FATAL_MSG_TYPE,nm,txt,__FILE__, __LINE__)

#define VMM_ERROR(nm,txt)                                          \
   vmmScReport(ERROR_MSG_TYPE,nm,txt,__FILE__, __LINE__)

#define VMM_WARNING(nm,txt)                                        \
   vmmScReport(WARNING_MSG_TYPE,nm,txt,__FILE__, __LINE__)

#define VMM_NOTE(nm,txt)                                           \
   vmmScReport(NOTE_MSG_TYPE,nm,txt,__FILE__, __LINE__)

#define VMM_TRACE(nm,txt)                                          \
   vmmScReport(TRACE_MSG_TYPE,nm,txt,__FILE__, __LINE__)

#define VMM_DEBUG(nm,txt)                                          \
   vmmScReport(DEBUG_MSG_TYPE,nm,txt,__FILE__, __LINE__)

#define VMM_VERBOSE(nm,txt)                                        \
   vmmScReport(VERBOSE_MSG_TYPE,nm,txt,__FILE__, __LINE__)

#define SET_SEVERITY(sev)           \
   vmmScSetSeverity(sev)

#define STOP_AFTER_N_ERRORS(limit)  \
   vmmScStopErrorCount(limit)

#endif   
