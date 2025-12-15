/*********************************************************************
 * Copyright (c) 2011 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

/*****************************************************************************

  tli_spawn.h -- Process spawning support for TLI

 *****************************************************************************/

#if !defined(TLI_SPAWN_H)
#define TLI_SPAWN_H

#ifndef TLI_SPAWN_DECLARED
#define TLI_SPAWN_DECLARED

#include "sysc/kernel/sc_spawn.h"
#include "sysc/kernel/sc_join.h"
#include "sysc/kernel/sc_boost.h"

namespace sc_snps {
    
    typedef void (*cb_fnt)(void*); 
    
    template<typename T>
	class tli_spawn_object : public sc_core::sc_spawn_object<T> {
    public:
	tli_spawn_object( T object, 
			  cb_fnt cb_done_fn, void* cb_done_arg) :
	    sc_core::sc_spawn_object<T>( object ),
	    m_cb_done_arg(cb_done_arg)
		{
		    m_cb_done_fn = cb_done_fn;
		}
	    
	    virtual void semantics()
	    {
		sc_core::sc_spawn_object<T>::semantics();
		if (m_cb_done_fn)
		    (*m_cb_done_fn)(m_cb_done_arg);
	    }
	    
    protected:
	    cb_fnt m_cb_done_fn;
	    void*  m_cb_done_arg;
    };
    
    template <typename T>
    inline sc_core::sc_process_handle tli_spawn
	(T object, 
	 cb_fnt cb_done_fn,
	 void* cb_done_arg,
	 const char* name_p = 0,
	 const sc_core::sc_spawn_options* opt_p = 0)
	{
	    sc_core::sc_simcontext* context_p;
	    tli_spawn_object<T>*  spawn_p;
	    
	    context_p = sc_core::sc_get_curr_simcontext();
	    
	    spawn_p = new tli_spawn_object<T>(object, cb_done_fn, cb_done_arg);
	    if ( !opt_p || !opt_p->is_method() )
		{
		    sc_core::sc_process_handle thread_handle = context_p->create_thread_process
			( name_p, true,
			  SC_MAKE_FUNC_PTR(sc_core::sc_spawn_object<T>,semantics), 
			  spawn_p, opt_p 
			  );
		    return thread_handle;
		}
	    else
		{
		    sc_core::sc_process_handle method_handle = context_p->create_method_process
			( name_p, true,
			  SC_MAKE_FUNC_PTR(sc_core::sc_spawn_object<T>,semantics), 
			  spawn_p, opt_p 
			  );
		    return method_handle;
		}
	}

    template<typename T>
	class tli_spawn_object_v : public sc_core::sc_spawn_object_v<T> {
    public:
	tli_spawn_object_v( typename T::result_type* r_p, T object,
			    cb_fnt cb_done_fn, void* cb_done_arg) :
	    sc_core::sc_spawn_object_v<T>( r_p,object ),
	    m_cb_done_arg(cb_done_arg)
		{
		    m_cb_done_fn = cb_done_fn;
		}
	    
	    virtual void semantics()
	    {
		sc_core::sc_spawn_object_v<T>::semantics();
		if (m_cb_done_fn)
		    (*m_cb_done_fn)(m_cb_done_arg);
	    }
	    
    protected:
	    cb_fnt m_cb_done_fn;
	    void*  m_cb_done_arg;
    };
    
    template <typename T>
	inline sc_core::sc_process_handle tli_spawn
	(typename T::result_type* r_p, 
	 T object, 
	 cb_fnt cb_done_fn,
	 void* cb_done_arg,
	 const char* name_p = 0,
	 const sc_core::sc_spawn_options* opt_p = 0)
	{
	    sc_core::sc_simcontext* context_p;
	    tli_spawn_object_v<T>*  spawn_p;
	    
	    context_p = sc_core::sc_get_curr_simcontext();
	    
	    spawn_p = new tli_spawn_object_v<T>(r_p, object, cb_done_fn, cb_done_arg);
	    if ( !opt_p || !opt_p->is_method() )
		{
		    sc_core::sc_process_handle thread_handle = context_p->create_thread_process
			( name_p, true,
			  SC_MAKE_FUNC_PTR(sc_core::sc_spawn_object_v<T>,semantics), 
			  spawn_p, opt_p 
			  );
		    return thread_handle;
		}
	    else
		{
		    sc_core::sc_process_handle method_handle = context_p->create_method_process
			( name_p, true,
			  SC_MAKE_FUNC_PTR(sc_core::sc_spawn_object_v<T>,semantics), 
			  spawn_p, opt_p 
			  );
		    return method_handle;
		}
	}
} // namespace sc_snps


#endif // !defined(TLI_SPAWN_DEFINED)
#endif // !defined(TLI_SPAWN_H)
