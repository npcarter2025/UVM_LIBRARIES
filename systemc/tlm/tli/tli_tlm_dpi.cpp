/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#include "tli_tlm_dpi.h"
#include "tli_user.h"
#include "bf_driver.h"
#include <sstream>
#include <map>
// -------------------------------------------------------------------------------
//
// tli_tlm_dpi: TLI mirror making methods of a VMM channel available to SystemC
//
// See file tli_tlm_dpi.h for full details.
//
// -------------------------------------------------------------------------------
int tli_tlm_dpi::m_default = 0;

/***************************************************************************/
// Registration and initialization of a synchronization routine:
// This routine should postpone the simulation until all initialization
// routines are done. Only then actions on the vmm channels can be
// executed. 
//   Area that gives a problem is the setting of the svScope, which 
// is needed for calling a DPI task from SystemC/C++/C code. When 
// SystemVerilog is not initialized, this function cannot set/get the scope. 
/*****************************************************************************/

#ifdef NON_VCS
// When the simulation doesn't work with VCS, then this function pointer
// must be defined and initialized. However, how it has to be done depends
// on the target simulator
   void (*F_wait_until_initial_events_done)(void) = 0;
   void (*F_wait_until_TLI_VMM_initial_events_done)(void) = 0;
   void (*F_sv_init_done)(void) = 0;

   int do_initialize() {
// assign the correct routine here
      F_wait_until_initial_events_done = 0;
      F_wait_until_TLI_VMM_initial_events_done = 0;
      F_sv_init_done = 0;
      return 1;
   }
   static int S_is_initialized = do_initialize();
#else
// When the simulation works with VCS, then this function pointer is 
// already defined and initialized by vcs
   extern void (*F_wait_until_initial_events_done)(void);
   extern void (*F_wait_until_TLI_VMM_initial_events_done)(void);
   extern void (*F_sv_init_done)(void);
#endif

void TLI_VMM_wait_until_initial_events_done()
{
   if (F_wait_until_TLI_VMM_initial_events_done)
      F_wait_until_TLI_VMM_initial_events_done();
}

//--------------------------------------------------------------------

// Registry for SV scope <--> TLI mirror
int tli_tlm_dpi::m_G_id = 0;
static std::map<std::string, svScope> g_unique_id_and_scope;
static std::map<int, tli_tlm_dpi *> sc_instance_registry;
std::map<std::string,int> G_delay;
std::map<std::string,int>::iterator G_delay_itr;

std::map<std::string,int> G_methodology;

//
// Helpers signaling end of SV task back to SC
//
extern "C" {
   unsigned char tli_tlm_dpi_notify(void* ready)
   {
      sc_event *e = (sc_event *)ready;
      e->notify();
      return 0;
   }

#define TLI_XACTOR_END_ROUTINE(mtype) \
   void tli_tlm_dpi_ ## mtype ## _end(void *id_) \
   { \
      int id = *(int*)id_; \
      sc_instance_registry[id]->m_ ## mtype ## _end_event.notify(SC_ZERO_TIME); \
   }

#define TLI_XACTOR_END_ROUTINE_NA(mtype) \
   void tli_tlm_dpi_ ## mtype ## _end(void *id_) \
   { \
      int id = *(int*)id_; \
      sc_instance_registry[id]->m_ ## mtype ## _end_event.notify(SC_ZERO_TIME); \
   }

      TLI_XACTOR_END_ROUTINE(peek);
      TLI_XACTOR_END_ROUTINE(pop);
      TLI_XACTOR_END_ROUTINE(update);
      TLI_XACTOR_END_ROUTINE(put);

  
} // end: extern "C"

tli_tlm_dpi::~tli_tlm_dpi() {}

void tli_tlm_dpi::end_of_elaboration()
{
   sc_instance_registry[m_id] = this;
}


void tli_tlm_dpi::peek(tli_pack_data &tpd , void* id,int& delay)
{
   TLI_VMM_wait_until_initial_events_done();
   svScope tmp = g_unique_id_and_scope[m_uniq_port_id];
   if(tmp == NULL){
      SC_REPORT_ERROR("\n Port id in tli_tlm_dpi::peek() needs to match "
            "with the id name given for SV port ",
            m_uniq_port_id.c_str());  
      return;
   }  
   svSetScope(tmp);
// Call the peek exported task which uploads the packed data into buffer
   bfv_tli_tlm_sv2sc_dpi_peek(m_uniq_port_id.c_str(), id,(void*)&m_peek_end_event,&delay,G_methodology[m_uniq_port_id]);
   wait(m_peek_end_event);

// Download the packed data from the buffer
   tpd.reset();
   tpd.download(id);
   svSetScope(tmp); //need to set the scope again due to the wait statement
   bfv_tli_tlm_sv2sc_dpi_peek_delay(m_uniq_port_id.c_str(), &delay);
   if (m_debug_flag)
      debug_print("tli_tlm_dpi:-transaction download on C side",&tpd);
}
void tli_tlm_dpi::pop()
{
   TLI_VMM_wait_until_initial_events_done();
   svScope tmp = g_unique_id_and_scope[m_uniq_port_id];
   if(tmp == NULL){
      SC_REPORT_ERROR("\n Port id in tli_tlm_dpi::pop() needs to match "
            "with the id name given for SV port ",
            m_uniq_port_id.c_str());  
      return;
   }  
   svSetScope(tmp);

   bfv_tli_tlm_sv2sc_dpi_pop(m_uniq_port_id.c_str(), (void*)&m_pop_end_event, G_methodology[m_uniq_port_id]);
   wait(m_pop_end_event);
   if (m_debug_flag)
      debug_print("pop    ",0);
}

void tli_tlm_dpi::put(tli_pack_data& tpd, void* id, int delay)
{
   TLI_VMM_wait_until_initial_events_done();
   svScope tmp = g_unique_id_and_scope[m_uniq_port_id];
   if(tmp == NULL){
      SC_REPORT_ERROR("\n Port id in tli_tlm_dpi::put() needs to match "
            "with the id name given for SV port ",
            m_uniq_port_id.c_str());  
      return;
   }
   svSetScope(tmp);

   if (m_debug_flag)
      debug_print("tli_tlm_dpi:-transaction upload on C side",&tpd);

// Upload the packed data into buffer
   tpd.upload(id);   

// call the put dpi exported task which downloads from the buffer
   bfv_tli_tlm_sc2sv_dpi_put(m_uniq_port_id.c_str(), id, (void*)&m_put_end_event,delay,G_methodology[m_uniq_port_id]);
   wait(m_put_end_event);

}

void tli_tlm_dpi::update(tli_pack_data& tpd, void* id,int delay)
{
   TLI_VMM_wait_until_initial_events_done();
   svScope tmp = g_unique_id_and_scope[m_uniq_port_id];
   svSetScope(tmp);

   if (m_debug_flag)
      debug_print("tli_tlm_dpi:-Response upload on C side",&tpd);

// Upload the response for that ID into the buffer
   tpd.upload(id);

// call the exported task which downloads the repsonse and transfers to SV   
   bfv_tli_tlm_sv2sc_dpi_update(m_uniq_port_id.c_str(), id, (void*)&m_update_end_event,delay,G_methodology[m_uniq_port_id]);
   wait(m_update_end_event);
}

// Unlike other api functions(peek, pop, update& put), it will not call any dpi exported task.
// it simply downloads the packed data with the id sent by the caller.
// This function should be called to get the packed data of response 
// when TLI SC target adapter gets fifo data written event
// from the dpi imported function tli_tlm_send_rsp_to_fifo
// This function is used when SC is producer
void tli_tlm_dpi::get(tli_pack_data &tpd, void* id, int& delay)
{
   tpd.reset();
   tpd.download(id);
   if (m_debug_flag)
      debug_print("tli_tlm_dpi:-transaction download on C side",&tpd);
   G_delay_itr = G_delay.find(m_uniq_port_id);
   if(G_delay_itr != G_delay.end())
      delay = G_delay_itr->second;
   else
      debug_print("tli_tlm_dpi:- delay not set from SV",0);
}

bool tli_tlm_dpi::debug_enable(bool new_setting)
{
   m_debug_flag = false;
   m_tblog_flag = false;
   if(new_setting & TLI_TLM_TBLOG) m_tblog_flag = true;
   if(new_setting & TLI_TLM_DEBUG) m_debug_flag = true;
   return 0;
}

void tli_tlm_dpi::debug_print(const char* msg, const tli_pack_data* tpd) const
{
   std::ostringstream S;
   S << "TLI dbg tli_tlm_dpi(" << m_uniq_port_id.c_str() << ") at "
     << sc_core::sc_time_stamp() << " " << msg << "\n";
   if (tpd)
      S << "TLI dbg   tpd: " << *tpd << "\n";
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}

svScope nb_scope;
int tli_tlm_dpi::call_nb_bw(void* sysc_obj,tli_pack_data& tpd,int& phase, int& delay)
{
   TLI_VMM_wait_until_initial_events_done();
   svSetScope(nb_scope);
   int sync;
   tpd.upload(sysc_obj);
   if (m_debug_flag)
      debug_print("tli_tlm_dpi:-BW path transaction upload on C side",&tpd);
   bfv_tli_tlm_nb_transport_bw(m_uniq_port_id.c_str(),&sync,sysc_obj,&phase,&delay,&G_methodology[m_uniq_port_id]);
   tpd.reset();
   tpd.download(sysc_obj);
   return sync;
}

int tli_tlm_dpi::call_nb_fw(void* sysc_obj, tli_pack_data& tpd, int& phase, int& delay)
{
   TLI_VMM_wait_until_initial_events_done();
   svSetScope(nb_scope);
   tpd.upload(sysc_obj);
   int sync;   
   if (m_debug_flag)
      debug_print("tli_tlm_dpi:-FW path transaction upload on C side",&tpd);
   bfv_tli_tlm_nb_transport_fw(m_uniq_port_id.c_str(),&sync,sysc_obj,&phase,&delay,&G_methodology[m_uniq_port_id]);
   tpd.reset();
   tpd.download(sysc_obj);
   return sync;
}

void tli_tlm_dpi::call_write(tli_pack_data& tpd, void* sysc_obj)
{
   svScope tmp = g_unique_id_and_scope[m_uniq_port_id];
   if(tmp == NULL){
      SC_REPORT_ERROR("\n Port id in tli_tlm_dpi::put() needs to match "
            "with the id name given for SV port ",
            m_uniq_port_id.c_str());  
      return;
   }
   svSetScope(tmp);
   tpd.upload(sysc_obj);
   bfv_tli_tlm_sc2sv_dpi_write(m_uniq_port_id.c_str(), sysc_obj, G_methodology[m_uniq_port_id]);

}

extern "C" void tli_tlm_register_id_to_dpi(const char *instname, const char *scope, int* methodology)
{
  G_methodology[instname] = *methodology;   
  nb_scope = svGetScope();
  std::map<std::string, svScope>::iterator itr;
  itr = g_unique_id_and_scope.find(instname);   
  if(itr == g_unique_id_and_scope.end()) {
     g_unique_id_and_scope[instname] = svGetScope();
  }else{
        SC_REPORT_ERROR("\n ID already exists. Please provide unique ID ",instname);   
  } 
  if (F_sv_init_done) {
    F_sv_init_done();
  }
}
//=======================================================================
//  @fn: tli_tlm_send_rsp_to_fifo
//  @brief: dpi import function
//  @details:  This function updates the SV transaction response id to 
//    the registered fifo of unique id. So that TLI SC targets
//    gets the response id from this fifo and calls get(pck,id) with that id
//    to download the response
//=======================================================================
typedef sc_fifo<void*>* G_fifo;

std::map<std::string,sc_fifo<void*>* > G_map;
std::map<std::string,G_fifo>::iterator G_itr;
extern "C" void tli_tlm_send_rsp_to_fifo(void *sysc_obj, const char *cid, int delay)
{
   sc_fifo<void *> *temp;
   std::string id = static_cast<std::string>(cid);
   G_delay[id] = delay;
   G_itr = G_map.find(id);
   if(G_itr != G_map.end())
   {
      temp = (G_itr->second);
      temp->write(sysc_obj);
   }
}

std::map<std::string,tli_tlm_sc_at_phase_base*> G_wrapper_map;
std::map<std::string,tli_tlm_sc_at_phase_base*>::iterator G_wrapper_itr;
extern "C" void* tli_get_nb_obj_id(const char* cid)
{
   void* obj = NULL;
   tli_tlm_sc_at_phase_base* ptr;
   std::string id = static_cast<std::string>(cid);
   G_wrapper_itr = G_wrapper_map.find(id);
   if(G_wrapper_itr != G_wrapper_map.end())
   {
      ptr = G_wrapper_itr->second;
      obj = ptr->allocate_gp();
   }
   return obj;
}

std::map<std::string,tli_tlm_sc_analysis_base*> G_analysis_map;
std::map<std::string,tli_tlm_sc_analysis_base*>::iterator G_analysis_itr;
extern "C" void* tli_get_write_obj_id(const char* cid)
{
   void* obj = NULL;
   tli_tlm_sc_analysis_base* ptr;
   std::string id = static_cast<std::string>(cid);
   G_analysis_itr = G_analysis_map.find(id);
   if(G_analysis_itr != G_analysis_map.end())
   {
      ptr = G_analysis_itr->second;
      obj = ptr->allocate_gp();
   }
   return obj;
}

extern "C" void tli_write(const char* cid, void* sysc_obj)
{
   tli_tlm_sc_analysis_base* ptr;
   std::string id = static_cast<std::string>(cid);
   G_analysis_itr = G_analysis_map.find(id);
   if(G_analysis_itr != G_analysis_map.end())
   {
      ptr = G_analysis_itr->second;
      ptr->m_pck->reset();
      ptr->m_pck->download(sysc_obj);
      ptr->write(sysc_obj);
   }
   else
   {
      std::string msg = "Warning !! Global pointer not assigned";    
      IO_PRINTF(const_cast<char*>(msg.c_str()));
   }

}

extern "C" int tli_nb_transport_bw(const char* cid, void* sysc_obj,int* phase, int* delay)
{
   int sync = -1;
   tli_tlm_sc_at_phase_base* ptr;
   std::string id = static_cast<std::string>(cid);
   G_wrapper_itr = G_wrapper_map.find(id);
   if(G_wrapper_itr != G_wrapper_map.end())
   {
      ptr = G_wrapper_itr->second;
      ptr->m_pck->reset();
      ptr->m_pck->download(sysc_obj);
      sync = ptr->driver(sysc_obj,*phase, *delay);
      ptr->m_pck->upload(sysc_obj);
   }  
   else
   {
      std::string msg = "Warning !! Global pointer not assigned";    
      IO_PRINTF(const_cast<char*>(msg.c_str()));
   }
   return sync; 
}

extern "C" int tli_nb_transport_fw(const char* cid, void* sysc_obj, int* phase, int* delay)
{
   //void* gp = const_cast<void*>(sysc_obj);   
   void* gp = sysc_obj; 
   nb_scope = svGetScope();
   int sync = -1;    
   tli_tlm_sc_at_phase_base* ptr;
   std::string id = static_cast<std::string>(cid);
   G_wrapper_itr = G_wrapper_map.find(id);
   if(G_wrapper_itr != G_wrapper_map.end())
   {
      ptr = G_wrapper_itr->second;
      ptr->m_pck->reset();
      ptr->m_pck->download(gp);
      sync = ptr->driver(gp,*phase,*delay);
      ptr->m_pck->upload(gp);
   }
   else
   {
      std::string msg = "Warning !! Global pointer not assigned";    
      IO_PRINTF(const_cast<char*>(msg.c_str()));
   }
   return sync; 
}
