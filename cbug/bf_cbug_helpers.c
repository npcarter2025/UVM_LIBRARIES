/*********************************************************************
 * Copyright (c) 2012 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#include "bf_cbug_helpers.h"
#include <string.h>
#include <stdio.h>

void (*cbug_stop_here_user)( const char* reason, const char* details ) = 0;

// Helper to make CBug stop at interesting places, usually when the
// simulation is about to terminate.

void cbug_stop_here( const char* reason, const char* details )
{
    static unsigned int no=0;

    switch( reason ? reason[0] : 'U' ) {
    case 'P':
	// P: sc_stop() called
	// The sc_stop() function is called, either from user SC src code, 
	// SC kernel or Verilog $finish.
	// The simulation will end now. Depending on the SystemC version and
	// settings, it may stop rightway or finish other SystemC and HDL 
	// processes also scheduled in the current delta cycle. 
	no++;
	break;

    case 'S': 
	// Stop: SC_STOP in sc_report
	// An sc_report is being processed and now about to call the SC_STOP action.
	no++;
	break;

    case 'I': 
	// Interrupt : SC_INTERRUPT in sc_report
	// An sc_report is being processed and now calls the SC_INTERRUPT action.
	// The simulation may continue or end now, depending on other actions
	// from this sc_report.
	no++;
	break;

    case 'i': 
	// init order : BF and SystemC construction order issue
	// One of these:
        // - an attempt to access BF was made before SystemC module creation
        // - an attempt to access BF was made after SystemC module deletion
        // - a SystemC module was created after BF has been initialized
        // See the reason argument for distinction.
	no++;
	break;

    case 'A': 
	// Abort     : SC_ABORT in sc_report
	// An sc_report is being processed and now calls the SC_ABORT action.
	// The simulation will end rightaway.
	no++;
	break;

    case 'T': 
	// Throw     : sc_report is about to be thrown
	// An sc_report is being processed and now throws an sc_report object.
	// The simulation will end soon in most cases, however, it may also 
	// continue:
	// - If there is a 'catch' statement in the surrounding 
	//   user source code, then it may take care of the sc_report and the
	//   simulation will continue. 
	// - But if the exception is not caught in user code, then the 
	//   SC or VCS kernel will catch it and terminate the simulation. 
	//   If so, then cbug_stop_here() will be called again with
	//   reason 'Error from SC kernel'
	no++;
	break;

    case 'E': 
	// Error from SC kernel: sc_report was not caught and terminates simulation
	// An sc_report was thrown and not caught. The simulation will end now.
	// This is typically the case when SC_REPORT_ERROR was callled.
	// Look in argument 'details' for the error message.
	no++;
	break;

    case 'C': // C++ exception was not caught and terminates simulation
	// Some kind of C++ exception was thrown and not caught in user code.
	// The simulation will end now.
	no++;
	break;
	
    case 'U': // unknown 
    default:  // unknown
	no++;
	break;
    }

    if (cbug_stop_here_user) {
	cbug_stop_here_user( reason, details );
	return;
    }

    // Caution: The exact wording of the string inside 'reason' is 
    // subject to change between releases. The signature (the set of 
    // arguments) may also change.
}

//
// Wrappers needed to give gdb knowledge of return type.
// Calling functions returning pointers may not work correct
// on 64-bit platforms without that debug info.
//

const char *cbug_get_sysc_active_scope(void* this_ptr, int this_size);
const char *cbug_wrap_get_sysc_active_scope(void* this_ptr, int this_size)
{
    return cbug_get_sysc_active_scope(this_ptr, this_size);
}

void* cbug_get_sysc_object(const char *instance);
void* cbug_wrap_get_sysc_object(const char *instance)
{
    return cbug_get_sysc_object(instance);
}

void* cbug_get_sysc_object_by_name(const char *instance);
void* cbug_wrap_get_sysc_object_by_name(const char *instance)
{
    return cbug_get_sysc_object_by_name(instance);
}

const char* cbug_get_sysc_object_type_by_name(const char *instance);
const char* cbug_wrap_get_sysc_object_type_by_name(const char *instance)
{
    return cbug_get_sysc_object_type_by_name(instance);
}

const char* cbug_get_sysc_whatis(const char *instance, const char* scope);
const char* cbug_wrap_get_sysc_whatis(const char *instance, const char* scope)
{
    return cbug_get_sysc_whatis(instance, scope);
}

const char* cbug_vcbp_add(unsigned int bp_id, const char* path, const char* scope, char condition);
const char* cbug_wrap_vcbp_add(unsigned int bp_id, const char* path, const char* scope, char condition)
{
    return cbug_vcbp_add(bp_id, path, scope, condition );
}

const char* cbug_vcbp_delete(unsigned int bp_id);
const char* cbug_wrap_vcbp_delete(unsigned int bp_id)
{
    return cbug_vcbp_delete(bp_id);
}

void cbug_vcbp_stop_here(unsigned int bp)
{
    (void)bp;  // this is the recommended way to tell the compiler that this variable is intentionally unused.
    // value-change breakpoint of a SystemC object has been hit
}

static int cbug_msglog_stop_here_count = 0;
void cbug_msglog_stop_here()
{
    // incrementing this variable here ensures that this function can
    // not be optimized away.
    ++cbug_msglog_stop_here_count;
}
