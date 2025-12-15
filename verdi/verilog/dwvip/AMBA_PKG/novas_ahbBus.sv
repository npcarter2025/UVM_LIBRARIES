typedef class vmm_notify_event ;
typedef class vmm_notify_callbacks ;
typedef class vmm_notify_event_config ;
typedef class vmm_notify ;
typedef class vmm_data ;
typedef class vmm_log_modifier ;
typedef class vmm_log_watchpoint ;
typedef class vmm_log_msg ;
typedef class vmm_log_msg_info ;
typedef class vmm_log_callbacks ;
typedef class vmm_log_format ;
typedef class vmm_log_pattern_format ;
typedef class vmm_log ;
typedef class vmm_scenario ;
typedef class vmm_channel_class ;
typedef class vmm_xactor_callbacks ;
typedef class vmm_xactor ;
typedef class vmm_ms_scenario ;
typedef class vmm_ms_scenario_election ;
typedef class vmm_ms_scenario_gen_callbacks ;
typedef class vmm_ms_scenario_gen ;
typedef class vmm_broadcast ;
typedef class vmm_scheduler_election ;
typedef class vmm_scheduler ;
typedef class vmm_watchdog_sig ;
typedef class vmm_watchdog_channel ;
typedef class vmm_watchdog_xactor ;
typedef class vmm_watchdog ;
typedef class vmm_consensus ;
typedef class vmm_voter ;
typedef class vmm_env ;
typedef class vmm_atomic_gen_callbacks ;
typedef class vmm_scenario_gen_callbacks ;

package AhbBus_rvm;

`ifdef __NOVASZZNV__
`ifdef __NOVASZZNVCUNIT__
import $unit::*;
`else
import $root::*;
`endif
`endif

typedef enum{
     VMT_BOOLEAN_FALSE=0,
     VMT_BOOLEAN_TRUE=1
} VmtBooleanEnum;

typedef class _Synopsys_Vera_List_ ;
typedef class VeraListNodervm_data ;
typedef class VeraListIterator_rvm_data ;
typedef class VeraList_rvm_data ;
typedef class VeraListNodervm_log ;
typedef class VeraListIterator_rvm_log ;
typedef class VeraList_rvm_log ;
typedef class VeraListNodeVeraListIterator_rvm_log ;
typedef class VeraListIterator_VeraListIterator_rvm_log ;
typedef class VeraList_VeraListIterator_rvm_log ;
typedef class xvc_action_wait_all ;
typedef class xvc_action_wait_for ;
typedef class xvc_action_indicate ;
typedef class xvc_action ;
typedef class xvc_action_channel ;
typedef class xvc_xactor ;
typedef class xvc_manager ;
typedef class VeraErrorHandler ;
typedef class VeraVcaErrorHandler ;
typedef class VeraExpectErrorHandler ;
typedef class VeraExitHandler ;
task internal_error_handler ();
endtask 
typedef class VmtIntNode ;
typedef class VmtWatchpoint ;
typedef class VeraListNodeVmtWatchpoint ;
typedef class VeraListIterator_VmtWatchpoint ;
typedef class VeraList_VmtWatchpoint ;
typedef class VmtXactor ;
typedef class VmtData ;
typedef class VmtLog ;
typedef class VmtNotify ;
typedef class VmtXact ;
typedef class VmtNotifyMsgData ;
typedef class VmtMessageData ;
typedef class VmtMessageRouting ;
typedef class VmtMessageService ;
function reg vmt_get_plus_arg_reg ();
endfunction 
function reg vmt_get_plus_arg_str ();
endfunction 
typedef class VmtModelBase ;
typedef class VmtObj ;
typedef class VmtHandleObj ;
typedef class VmtArg ;
typedef class VmtIntegerArg ;
typedef class VmtStringArg ;
typedef class VmtBitArg ;
typedef class VmtBitVectorArg2 ;
typedef class VmtBitVectorArg3 ;
typedef class VmtBitVectorArg4 ;
typedef class VmtBitVectorArg8 ;
typedef class VmtBitVectorArg16 ;
typedef class VmtBitVectorArg32 ;
typedef class VmtBitVectorArg64 ;
typedef class VmtBitVectorArg128 ;
typedef class VmtBitVectorArg256 ;
typedef class VmtBitVectorArg512 ;
typedef class VmtBitVectorArg1024 ;
typedef class VmtBitVectorArgVMT_MAX_PORT_SIZE ;
typedef class VmtCmd ;
typedef class VmtBitVectorArgVMT_MESSAGE_MASK_WIDTH ;
typedef class VmtBitVectorArgVMT_MESSAGE_FEATURE_WIDTH ;
typedef class VmtEnableMsgTypeCmd ;
typedef class VmtDisableMsgTypeCmd ;
typedef class VmtEnableMsgIdCmd ;
typedef class VmtDisableMsgIdCmd ;
typedef class VmtEnableTypeCtrlMsgIdCmd ;
typedef class VmtEnableMsgLogCmd ;
typedef class VmtDisableMsgLogCmd ;
typedef class VmtOpenMsgLogCmd ;
typedef class VmtCloseMsgLogCmd ;
typedef class VmtEnableMsgFeatureCmd ;
typedef class VmtDisableMsgFeatureCmd ;
typedef class VmtStartCommand ;
typedef class VmtStopCommand ;
typedef class VmtWatchForCommand ;
typedef class VmtCreateWatchpointCommand ;
typedef class VmtCombineWatchpointsCommand ;
typedef class VmtCreateWatchpointRangeCommand ;
typedef class VmtDestroyWatchpointCommand ;
typedef class VmtEnableWatchpointCommand ;
typedef class VmtDisableWatchpointCommand ;
typedef class VmtSetWatchpointTriggerCommand ;
typedef class VmtGetWatchpointTriggerCommand ;
typedef class VmtGetWatchpointDataCountCommand ;
typedef class VmtGetWatchpointDataSizeCommand ;
typedef class VmtGetWatchpointDataTypeCommand ;
typedef class VmtGetWatchpointDataNameCommand ;
typedef class VmtGetWatchpointDataIntCommand ;
typedef class VmtGetWatchpointDataBitCommand ;
typedef class VmtGetWatchpointDataStringCommand ;
typedef class VmtGetWatchpointDataVec2Command ;
typedef class VmtGetWatchpointDataVec4Command ;
typedef class VmtGetWatchpointDataVec8Command ;
typedef class VmtGetWatchpointDataVec16Command ;
typedef class VmtGetWatchpointDataVec32Command ;
typedef class VmtGetWatchpointDataVec64Command ;
typedef class VmtGetWatchpointDataVec128Command ;
typedef class VmtGetWatchpointDataVec256Command ;
typedef class VmtGetWatchpointDataVec512Command ;
typedef class VmtGetWatchpointDataVec1024Command ;
typedef class VmtPrintMsgCmd ;
typedef class VmtRunCTestbenchCmd ;
typedef class VmtWaitCmd ;
typedef class VmtcConnectPortCmd ;
typedef class VmtcSetPortCmd ;
typedef class VmtcGetPortCmd ;
typedef class VmtcWaitEventCmd ;
typedef class VmtcWaitPosedgeCmd ;
typedef class VmtcWaitNegedgeCmd ;
typedef class VmtcWaitValueCmd ;
typedef class VmtSPDrive ;
typedef class VmtMarkerList ;
typedef class VeraListNodeVmtCmd ;
typedef class VeraListIterator_VmtCmd ;
typedef class VeraList_VmtCmd ;
typedef class VmtIntegerList ;
typedef class VmtCommandManager ;
typedef class VmtCoverageBase ;
typedef class VmtModel ;
typedef class VmtModule ;
typedef class VmtPort ;
typedef class VmtInPort ;
typedef class VmtOutPort ;
typedef class VmtInOutPort ;
typedef class VmtExitHandler ;
typedef class VmtEventData ;
typedef class VmtEvent ;
typedef class VeraListNodeVmtEvent ;
typedef class VeraListIterator_VmtEvent ;
typedef class VeraList_VmtEvent ;
typedef class VmtCombinedEvent ;
typedef class VmtWatchpointManager ;
typedef class VmtcPortAccess ;
typedef class VmtModelCallbacks ;
typedef class dw_vip_data ;
typedef class dw_vip_transaction ;
typedef class dw_vip_exception ;
typedef class dw_vip_exception_list ;
typedef class dw_vip_transactor_rvm ;
typedef class dw_vip_transactor_rvm_callbacks ;
typedef class dw_vip_gasket_rvm ;
typedef class dw_vip_amba_address_range ;
typedef class dw_vip_amba_configuration ;
typedef class dw_vip_ahb_master_configuration ;
typedef class dw_vip_ahb_slave_configuration ;
typedef class dw_vip_ahb_system_configuration ;
typedef class VmtCommandDispatch ;
task vmtRegisterCommonCommandsMessages ();
endtask 
typedef class VmtBlockStreamCommand ;
typedef class VmtSyncStreamCommand ;
typedef class VmtDeleteHandleCommand ;
typedef class VmtSetConfigParamCommand ;
typedef class VmtGetConfigParamCommand ;
typedef class VmtSetPortCommand ;
typedef class VmtGetPortCommand ;
typedef class VmtStartStreamCommand ;
typedef class VmtNewStreamCommand ;
typedef class VmtEndStreamCommand ;
typedef class VmtNopCommand ;
typedef class VmtGetVersionCommand ;
typedef class VmtSetRegisterCommand ;
typedef class VmtGetRegisterCommand ;
typedef class VmtResetModelCommand ;
typedef class VmtOpenLogCommand ;
typedef class VmtCloseLogCommand ;
typedef class VmtEnableLogCommand ;
typedef class VmtDisableLogCommand ;
typedef class AhbBusConfig ;
typedef class AhbBusOutput ;
typedef class AhbBusInput ;
typedef class AhbBusMasterPortConnected ;
typedef class AhbBusSlavePortConnected ;
typedef class AhbBusPortConnected ;
typedef class AhbBusDelayGrant ;
typedef class AhbBusArbiter ;
typedef class AhbBus ;
typedef class dw_vip_ahb_bus_rvm ;
class _Synopsys_Vera_List_  ;
     static integer  _Synopsys_Vera_List_Id_ ;
     integer  _VERA_List_Id_ ;
 endclass 

class VeraListNodervm_data  ;
     vmm_data  _VERA_List_Node_Data_ ;
     VeraListNodervm_data  _VERA_List_Node_m_next_ ;
     VeraListNodervm_data  _VERA_List_Node_m_prev_ ;
     task new ();
endtask 
     function data ();
endfunction 
 endclass 

class VeraListIterator_rvm_data  ;
     VeraListNodervm_data  _VERA_List_Iterator_M_node_ ;
     integer  _VERA_List_Id_ ;
     task new ();
endtask 
     task next ();
endtask 
     task prev ();
endtask 
     function data ();
endfunction 
     function integer neq ();
endfunction 
     function integer eq ();
endfunction 
 endclass 

class VeraList_rvm_data  extends _Synopsys_Vera_List_ ;
     task new ();
endtask 
     function start ();
endfunction 
     function finish ();
endfunction 
     task insert ();
endtask 
     function erase ();
endfunction 
     function integer calculate_size ();
endfunction 
     function integer size ();
endfunction 
     function integer empty ();
endfunction 
     function front ();
endfunction 
     function back ();
endfunction 
     task swap ();
endtask 
     task push_front ();
endtask 
     task push_back ();
endtask 
     task pop_front ();
endtask 
     task pop_back ();
endtask 
     task clear ();
endtask 
     task purge ();
endtask 
     function erase_range ();
endfunction 
     task insert_range ();
endtask 
 endclass 

class VeraListNodervm_log  ;
     vmm_log  _VERA_List_Node_Data_ ;
     VeraListNodervm_log  _VERA_List_Node_m_next_ ;
     VeraListNodervm_log  _VERA_List_Node_m_prev_ ;
     task new ();
endtask 
     function data ();
endfunction 
 endclass 

class VeraListIterator_rvm_log  ;
     VeraListNodervm_log  _VERA_List_Iterator_M_node_ ;
     integer  _VERA_List_Id_ ;
     task new ();
endtask 
     task next ();
endtask 
     task prev ();
endtask 
     function data ();
endfunction 
     function integer neq ();
endfunction 
     function integer eq ();
endfunction 
 endclass 

class VeraList_rvm_log  extends _Synopsys_Vera_List_ ;
     task new ();
endtask 
     function start ();
endfunction 
     function finish ();
endfunction 
     task insert ();
endtask 
     function erase ();
endfunction 
     function integer calculate_size ();
endfunction 
     function integer size ();
endfunction 
     function integer empty ();
endfunction 
     function front ();
endfunction 
     function back ();
endfunction 
     task swap ();
endtask 
     task push_front ();
endtask 
     task push_back ();
endtask 
     task pop_front ();
endtask 
     task pop_back ();
endtask 
     task clear ();
endtask 
     task purge ();
endtask 
     function erase_range ();
endfunction 
     task insert_range ();
endtask 
 endclass 

class VeraListNodeVeraListIterator_rvm_log  ;
     VeraListIterator_rvm_log  _VERA_List_Node_Data_ ;
     VeraListNodeVeraListIterator_rvm_log  _VERA_List_Node_m_next_ ;
     VeraListNodeVeraListIterator_rvm_log  _VERA_List_Node_m_prev_ ;
     task new ();
endtask 
     function data ();
endfunction 
 endclass 

class VeraListIterator_VeraListIterator_rvm_log  ;
     VeraListNodeVeraListIterator_rvm_log  _VERA_List_Iterator_M_node_ ;
     integer  _VERA_List_Id_ ;
     task new ();
endtask 
     task next ();
endtask 
     task prev ();
endtask 
     function data ();
endfunction 
     function integer neq ();
endfunction 
     function integer eq ();
endfunction 
 endclass 

class VeraList_VeraListIterator_rvm_log  extends _Synopsys_Vera_List_ ;
     task new ();
endtask 
     function start ();
endfunction 
     function finish ();
endfunction 
     task insert ();
endtask 
     function erase ();
endfunction 
     function integer calculate_size ();
endfunction 
     function integer size ();
endfunction 
     function integer empty ();
endfunction 
     function front ();
endfunction 
     function back ();
endfunction 
     task swap ();
endtask 
     task push_front ();
endtask 
     task push_back ();
endtask 
     task pop_front ();
endtask 
     task pop_back ();
endtask 
     task clear ();
endtask 
     task purge ();
endtask 
     function erase_range ();
endfunction 
     task insert_range ();
endtask 
 endclass 

class xvc_action_wait_all  ;
     integer  ids ;
 endclass 

class xvc_action_wait_for  ;
     xvc_action_wait_all  any_of ;
 endclass 

class xvc_action_indicate  ;
     integer  ids ;
 endclass 

class xvc_action  extends vmm_data ;
     integer  is_interrupt ;
     xvc_action_wait_for  wait_for ;
     xvc_action_indicate  indicate ;
     vmm_xactor_callbacks  callbacks ;
     task new ();
endtask 
     function string get_name ();
endfunction 
     virtual function parse ();
endfunction 
     virtual task execute ();
endtask 
     virtual function string psdisplay ();
endfunction 
     virtual function bit is_valid ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit load ();
endfunction 
     virtual task save ();
endtask 
 endclass 

class xvc_action_channel  extends vmm_channel_class ;
     task new ();
endtask 
     function unput ();
endfunction 
     function get_t ();
endfunction 
     task get ();
endtask 
     function peek_t ();
endfunction 
     task peek ();
endtask 
     function activate_t ();
endfunction 
     task activate ();
endtask 
     function active_slot ();
endfunction 
     function start ();
endfunction 
     function complete ();
endfunction 
     function remove ();
endfunction 
     function tee_t ();
endfunction 
     task tee ();
endtask 
     function for_each ();
endfunction 
 endclass 

class xvc_xactor  extends vmm_xactor ;
     xvc_action_channel  action_chan ;
     xvc_action_channel  interrupt_chan ;
     vmm_channel_class  exec_chan ;
     vmm_xactor  xactors ;
     task new ();
endtask 
     task add_action ();
endtask 
     function parse ();
endfunction 
     task wait_if_interrupted_t ();
endtask 
     virtual task start_xactor ();
endtask 
     virtual task stop_xactor ();
endtask 
     virtual task reset_xactor ();
endtask 
     virtual task save_rng_state ();
endtask 
     virtual task restore_rng_state ();
endtask 
     virtual task xactor_status ();
endtask 
     virtual protected task main_t ();
endtask 
 endclass 

class xvc_manager  ;
     vmm_log  log ;
     vmm_log  trace ;
     vmm_notify  notify ;
     xvc_xactor  xvcQ ;
     task new ();
endtask 
     function bit add_xvc ();
endfunction 
     function bit remove_xvc ();
endfunction 
     function bit split ();
endfunction 
 endclass 

class VeraErrorHandler  ;
     bit  is_enabled ;
     task InstallLocal ();
endtask 
     task InstallThread ();
endtask 
     task InstallGlobal ();
endtask 
     task UninstallLocal ();
endtask 
     task UninstallThread ();
endtask 
     task UninstallGlobal ();
endtask 
     virtual task Handler ();
endtask 
     task Enable ();
endtask 
     task Disable ();
endtask 
     task new ();
endtask 
     virtual function integer ErrorNo ();
endfunction 
 endclass 

class VeraVcaErrorHandler  extends VeraErrorHandler ;
     virtual function integer ErrorNo ();
endfunction 
 endclass 

class VeraExpectErrorHandler  extends VeraErrorHandler ;
     virtual function integer ErrorNo ();
endfunction 
 endclass 

class VeraExitHandler  extends VeraErrorHandler ;
     virtual function integer ErrorNo ();
endfunction 
 endclass 

class VmtIntNode  ;
     integer  m_value ;
     VmtIntNode  m_next ;
     task new ();
endtask 
     function integer getValue ();
endfunction 
     task setValue ();
endtask 
     function getNext ();
endfunction 
     task setNext ();
endtask 
 endclass 

class VmtWatchpoint  ;
     integer  m_handle ;
     integer  m_type ;
     integer  m_id ;
     event  m_event ;
     VmtIntNode  m_firstDataHandle ;
     VmtIntNode  m_lastDataHandle ;
     integer  m_watches ;
     integer  m_triggerProtocol ;
     integer  m_delayCycleCounter ;
     integer  m_disableCycleCounter ;
     integer  m_delayEventCounter ;
     integer  m_disableEventCounter ;
     integer  m_exactCount ;
     integer  m_enabled ;
     VmtModel  m_modelRef ;
     integer  m_triggerCountCycle ;
     integer  m_triggerCountTotal ;
     integer  m_lo_time ;
     protected task setDataHandle ();
endtask 
     protected function integer getDataHandle ();
endfunction 
     task new ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getType ();
endfunction 
     function integer getId ();
endfunction 
     function event getEvent ();
endfunction 
     function integer triggerEvent ();
endfunction 
     task waitFor ();
endtask 
     task setConfig ();
endtask 
     function integer getConfig ();
endfunction 
     task setTriggerProtocol ();
endtask 
     function integer getTriggerProtocol ();
endfunction 
     task setStartTrigger ();
endtask 
     function integer getStartTrigger ();
endfunction 
     task setStopTrigger ();
endtask 
     function integer getStopTrigger ();
endfunction 
     task setIgnoreTrigger ();
endtask 
     function integer getIgnoreTrigger ();
endfunction 
     task setLimitTrigger ();
endtask 
     function integer getLimitTrigger ();
endfunction 
     task setExactTrigger ();
endtask 
     function integer getExactTrigger ();
endfunction 
     function integer isEnabled ();
endfunction 
     task enable ();
endtask 
 endclass 

class VeraListNodeVmtWatchpoint  ;
     VmtWatchpoint  _VERA_List_Node_Data_ ;
     VeraListNodeVmtWatchpoint  _VERA_List_Node_m_next_ ;
     VeraListNodeVmtWatchpoint  _VERA_List_Node_m_prev_ ;
     function data ();
endfunction 
 endclass 

class VeraListIterator_VmtWatchpoint  ;
     VeraListNodeVmtWatchpoint  _VERA_List_Iterator_M_node_ ;
     task new ();
endtask 
     task next ();
endtask 
     task prev ();
endtask 
     function data ();
endfunction 
     function integer neq ();
endfunction 
     function integer eq ();
endfunction 
 endclass 

class VeraList_VmtWatchpoint  extends _Synopsys_Vera_List_ ;
     function start ();
endfunction 
     function finish ();
endfunction 
     task insert ();
endtask 
     function erase ();
endfunction 
     function integer calculate_size ();
endfunction 
     function integer size ();
endfunction 
     function integer empty ();
endfunction 
     function front ();
endfunction 
     function back ();
endfunction 
     task swap ();
endtask 
     task push_front ();
endtask 
     task push_back ();
endtask 
     task pop_front ();
endtask 
     task pop_back ();
endtask 
     task clear ();
endtask 
     task purge ();
endtask 
     function erase_range ();
endfunction 
     task insert_range ();
endtask 
 endclass 

class VmtXactor  extends vmm_xactor ;
     VmtModel  m_modelRef ;
     VmtNotify  notify ;
     VmtLog  log ;
     task new ();
endtask 
     virtual task start_xactor ();
endtask 
     virtual task stop_xactor ();
endtask 
     virtual task reset_xactor ();
endtask 
     virtual protected task main_t ();
endtask 
     protected task setModel ();
endtask 
     protected function getModel ();
endfunction 
 endclass 

class VmtData  extends vmm_data ;
     task new ();
endtask 
     virtual function string getClassName ();
endfunction 
 endclass 

class VmtLog  extends vmm_log ;
     task new ();
endtask 
 endclass 

class VmtNotify  extends vmm_notify ;
     VmtModel  m_modelRef ;
     task new ();
endtask 
     task setModel ();
endtask 
     virtual function integer configureInternal ();
endfunction 
     virtual function integer configure ();
endfunction 
     virtual function wait_for_t ();
endfunction 
 endclass 

class VmtXact  extends VmtData ;
     rand integer  m_payloadSize ;
     rand bit [7:0] m_payload [*] ;
     bit  m_shortPayload ;
     task new ();
endtask 
     virtual task display ();
endtask 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit load ();
endfunction 
     virtual task save ();
endtask 
     virtual protected task copy_data ();
endtask 
     virtual function integer vmt_hook ();
endfunction 
     virtual function integer getPayloadSize ();
endfunction 
     virtual function integer insertPayload ();
endfunction 
     virtual function string getClassName ();
endfunction 
 endclass 

class VmtNotifyMsgData  extends VmtData ;
     static VmtLog  m_log ;
     integer  id ;
     string  msg ;
     VmtData  dataObj ;
     task new ();
endtask 
     virtual function copy ();
endfunction 
     virtual protected task copy_data ();
endtask 
     virtual function bit compare ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function string getClassName ();
endfunction 
     function integer getId ();
endfunction 
     function integer getType ();
endfunction 
     function string getMsg ();
endfunction 
     function getDataObj ();
endfunction 
 endclass 

class VmtMessageData  ;
     integer  m_id ;
     integer  m_type ;
     string  m_label ;
     integer  m_suppress_event_flag ;
     task new ();
endtask 
     function integer getId ();
endfunction 
     function integer getType ();
endfunction 
     function string getLabel ();
endfunction 
     function integer getSuppressEventFlag ();
endfunction 
 endclass 

class VmtMessageRouting  ;
     integer  m_fileHandle ;
     bit [(32-1):0] m_typeMask ;
     bit [8:0] m_featureMask ;
     integer  m_lastMsgId ;
     string  m_filename ;
     integer  m_enabled ;
     integer  m_typeControl [*] ;
     task new ();
endtask 
     task setMessageMask ();
endtask 
     function bit getMessageMask ();
endfunction 
     task setMessageIdControl ();
endtask 
     function integer getMessageIdControl ();
endfunction 
     task setMessageFeatures ();
endtask 
     function bit getMessageFeatures ();
endfunction 
     task setLastMessageId ();
endtask 
     function integer getLastMessageId ();
endfunction 
     function integer getFileHandle ();
endfunction 
     function string getFileName ();
endfunction 
     function integer isEnabled ();
endfunction 
     task enable ();
endtask 
 endclass 

class VmtMessageService  ;
     VmtMessageData  m_msgResource [*] ;
     VmtMessageRouting  m_msgRoutes [*] ;
     integer  m_nextLogId ;
     VeraList_VmtWatchpoint  m_wpTypeLists [32] ;
     VeraList_VmtWatchpoint  m_wpIdArray [*] ;
     VmtEvent  m_idEvents [*] ;
     VeraList_VmtEvent  m_typeEventLists [*] ;
     VmtEvent  m_textEvents ;
     string  m_instanceName ;
     integer  m_messageCount [32] ;
     string  m_typeLabels [32] ;
     VmtModel  m_modelRef ;
     VmtStringArg  m_instanceNameArg ;
     VmtEventData  m_lastEvent ;
     task new ();
endtask 
     task reset ();
endtask 
     task enableLogFile ();
endtask 
     task disableLogFile ();
endtask 
     task openLogFile ();
endtask 
     task closeLogFile ();
endtask 
     task enableMessageMask ();
endtask 
     task disableMessageMask ();
endtask 
     task setMessageIdControl ();
endtask 
     function bit getMessageMask ();
endfunction 
     task enableMessageFeatures ();
endtask 
     task disableMessageFeatures ();
endtask 
     function bit getMessageFeatures ();
endfunction 
     task displayMessage ();
endtask 
     task registerType ();
endtask 
     task registerMessage ();
endtask 
     task clearMessageRegistration ();
endtask 
     function integer isFiltered ();
endfunction 
     function integer isEnabled ();
endfunction 
     function integer isValidMessageId ();
endfunction 
     function integer isMessageEventSuppressed ();
endfunction 
     function integer getMsgLogId ();
endfunction 
     function string getName ();
endfunction 
     task setName ();
endtask 
     protected function string getTypeLabel ();
endfunction 
     function string getMsgLabel ();
endfunction 
     local task initializeTypeLabels ();
endtask 
     local function integer isLogIdValid ();
endfunction 
     local function getModel ();
endfunction 
     protected task registerEvent ();
endtask 
     function integer isValidEvent ();
endfunction 
     function createEvent ();
endfunction 
     function integer hasEvents ();
endfunction 
     function getMessageEventData ();
endfunction 
     task triggerEvent ();
endtask 
     local function integer notifyConfigure ();
endfunction 
     function integer isValidTextEvent ();
endfunction 
     function createTextEvent ();
endfunction 
     task triggerMessageEventTextData ();
endtask 
 endclass 

class VmtModelBase  ;
     VmtModel  m_modelRef ;
     task new ();
endtask 
     protected task setModel ();
endtask 
     function getModel ();
endfunction 
 endclass 

class VmtObj  ;
     static integer  m_nextObjIndex ;
     integer  m_objIndex ;
     task new ();
endtask 
     function integer getObjIndex ();
endfunction 
 endclass 

class VmtHandleObj  extends VmtObj ;
     integer  m_handle ;
     task new ();
endtask 
     function integer getHandle ();
endfunction 
     task setHandle ();
endtask 
 endclass 

class VmtArg  ;
     integer  m_direction ;
     string  m_name ;
     VmtArg  m_next ;
     task new ();
endtask 
     virtual task log ();
endtask 
     function string getName ();
endfunction 
     function integer getDirection ();
endfunction 
     task setNext ();
endtask 
     function getNext ();
endfunction 
     virtual task describe ();
endtask 
     virtual function integer getSize ();
endfunction 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtIntegerArg  extends VmtArg ;
     integer  m_value ;
     integer  m_isHandle ;
     task new ();
endtask 
     task log ();
endtask 
     function integer getValue ();
endfunction 
     task setValue ();
endtask 
     function integer isHandle ();
endfunction 
     task setHandleAttribute ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getSize ();
endfunction 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtStringArg  extends VmtArg ;
     string  m_value ;
     task new ();
endtask 
     task log ();
endtask 
     function string getValue ();
endfunction 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getSize ();
endfunction 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitArg  extends VmtArg ;
     bit  m_value ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getSize ();
endfunction 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg2  extends VmtArg ;
     bit [(2-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg3  extends VmtArg ;
     bit [(3-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg4  extends VmtArg ;
     bit [(4-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg8  extends VmtArg ;
     bit [(8-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg16  extends VmtArg ;
     bit [(16-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg32  extends VmtArg ;
     bit [(32-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg64  extends VmtArg ;
     bit [(64-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg128  extends VmtArg ;
     bit [(128-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg256  extends VmtArg ;
     bit [(256-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg512  extends VmtArg ;
     bit [(512-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArg1024  extends VmtArg ;
     bit [(1024-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArgVMT_MAX_PORT_SIZE  extends VmtArg ;
     bit [(1024-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtCmd  extends VmtModelBase ;
     integer  m_isDefaultCmd ;
     integer  m_completedFlag ;
     integer  m_waitedForCounter ;
     integer  m_tag ;
     VmtArg  m_argumentList ;
     integer  m_validCommand ;
     event  m_completed ;
     integer  m_notFlushed ;
     VmtCmd  m_beginMarkerCommand ;
     VmtCmd  m_endMarkerCommand ;
     integer  m_logCmd ;
     task new ();
endtask 
     virtual task destructor ();
endtask 
     virtual function string getName ();
endfunction 
     virtual function integer storeResult ();
endfunction 
     virtual function integer isZeroCycle ();
endfunction 
     virtual task execute ();
endtask 
     function getModel ();
endfunction 
     function integer getTag ();
endfunction 
     task addArgument ();
endtask 
     task log ();
endtask 
     function integer isValid ();
endfunction 
     task invalidate ();
endtask 
     function integer hasCompleted ();
endfunction 
     function integer badCompletion ();
endfunction 
     task completed ();
endtask 
     task invalidCompletion ();
endtask 
     task increaseWaitedFor ();
endtask 
     function integer isDefault ();
endfunction 
     task markAsDefault ();
endtask 
     virtual function integer isConfigureCommand ();
endfunction 
     task waitForCommandCompleted ();
endtask 
     task markFlushed ();
endtask 
     function integer notFlushed ();
endfunction 
     virtual function integer getCmdType ();
endfunction 
     function integer isInstCmdDescribed ();
endfunction 
     virtual function integer getDescribed ();
endfunction 
     task attachMarkerCommand ();
endtask 
     task setBeginMarker ();
endtask 
     function getBeginMarker ();
endfunction 
     task executeBeginMarker ();
endtask 
     virtual function integer supportMarkerExecution ();
endfunction 
     task describe ();
endtask 
     task printCommandMessage ();
endtask 
     virtual function string printCommandArgValue ();
endfunction 
 endclass 

class VmtBitVectorArgVMT_MESSAGE_MASK_WIDTH  extends VmtArg ;
     bit [(32-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtBitVectorArgVMT_MESSAGE_FEATURE_WIDTH  extends VmtArg ;
     bit [(9-1):0] m_value ;
     integer  m_size ;
     task new ();
endtask 
     task log ();
endtask 
     function bit getValue ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     task setValue ();
endtask 
     virtual task describe ();
endtask 
     virtual function integer getType ();
endfunction 
     virtual function string getText ();
endfunction 
 endclass 

class VmtEnableMsgTypeCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     VmtBitVectorArgVMT_MESSAGE_MASK_WIDTH  m_types ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtDisableMsgTypeCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     VmtBitVectorArgVMT_MESSAGE_MASK_WIDTH  m_types ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtEnableMsgIdCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     VmtIntegerArg  m_id ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtDisableMsgIdCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     VmtIntegerArg  m_id ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtEnableTypeCtrlMsgIdCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     VmtIntegerArg  m_id ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtEnableMsgLogCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtDisableMsgLogCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtOpenMsgLogCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtStringArg  m_filename ;
     VmtIntegerArg  m_mode ;
     VmtIntegerArg  m_logId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getLogId ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtCloseMsgLogCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtEnableMsgFeatureCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     VmtBitVectorArgVMT_MESSAGE_MASK_WIDTH  m_scope ;
     VmtBitVectorArgVMT_MESSAGE_FEATURE_WIDTH  m_feature ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtDisableMsgFeatureCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_logId ;
     VmtBitVectorArgVMT_MESSAGE_MASK_WIDTH  m_scope ;
     VmtBitVectorArgVMT_MESSAGE_FEATURE_WIDTH  m_feature ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer isZeroCycle ();
endfunction 
 endclass 

class VmtStartCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtStopCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtWatchForCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_wpHandle ;
     VmtIntegerArg  m_objHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getObjectHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtCreateWatchpointCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_type ;
     VmtIntegerArg  m_id ;
     VmtIntegerArg  m_watchpointHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getWatchpointHandle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtCombineWatchpointsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_base1 ;
     VmtIntegerArg  m_base2 ;
     VmtIntegerArg  m_logic ;
     VmtIntegerArg  m_watchpointHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getWatchpointHandle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtCreateWatchpointRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_type ;
     VmtIntegerArg  m_id_low ;
     VmtIntegerArg  m_id_high ;
     VmtIntegerArg  m_watchpointHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getWatchpointHandle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtDestroyWatchpointCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_wpHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtEnableWatchpointCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_wpHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtDisableWatchpointCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_wpHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtSetWatchpointTriggerCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_wpHandle ;
     VmtIntegerArg  m_parameter ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtGetWatchpointTriggerCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_wpHandle ;
     VmtIntegerArg  m_parameter ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getValue ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtGetWatchpointDataCountCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_dataCount ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDataCount ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataSizeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_dataSize ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDataSize ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataTypeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_dataType ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDataType ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataNameCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtStringArg  m_dataName ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function string getDataName ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataIntCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataBitCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtBitArg  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataStringCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_line ;
     VmtStringArg  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function string getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec2Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg2  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec4Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg4  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec8Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg8  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec16Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg16  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec32Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg32  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec64Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg64  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec128Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg128  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec256Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg256  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec512Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg512  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetWatchpointDataVec1024Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_dataHandle ;
     VmtIntegerArg  m_position ;
     VmtIntegerArg  m_word ;
     VmtBitVectorArg1024  m_dataValue ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getDataValue ();
endfunction 
     function integer getStatus ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtPrintMsgCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtStringArg  m_textValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtRunCTestbenchCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_startMode ;
     VmtStringArg  m_progName ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtWaitCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_waitTimeLo ;
     VmtIntegerArg  m_waitTimeHi ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtcConnectPortCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtStringArg  m_hdlPath ;
     VmtIntegerArg  m_width ;
     VmtIntegerArg  m_direction ;
     VmtIntegerArg  m_portIdx ;
     task new ();
endtask 
     function string getName ();
endfunction 
     function integer getPortIdx ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtcSetPortCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_hdlOrModelPort ;
     VmtIntegerArg  m_idx ;
     VmtBitVectorArgVMT_MAX_PORT_SIZE  m_driveValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtcGetPortCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_hdlOrModelPort ;
     VmtIntegerArg  m_idx ;
     VmtBitVectorArgVMT_MAX_PORT_SIZE  m_portValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getPortValue ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtcWaitEventCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_hdlOrModelPort ;
     VmtIntegerArg  m_idx ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtcWaitPosedgeCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_hdlOrModelPort ;
     VmtIntegerArg  m_idx ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtcWaitNegedgeCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_hdlOrModelPort ;
     VmtIntegerArg  m_idx ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtcWaitValueCmd  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_hdlOrModelPort ;
     VmtIntegerArg  m_idx ;
     VmtBitVectorArgVMT_MAX_PORT_SIZE  m_waitValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSPDrive  ;
     integer  m_bool ;
     integer  m_strongDrive ;
 endclass 

class VmtMarkerList  ;
     VmtCmd  m_marker ;
     VmtMarkerList  m_next ;
 endclass 

class VeraListNodeVmtCmd  ;
     VmtCmd  _VERA_List_Node_Data_ ;
     VeraListNodeVmtCmd  _VERA_List_Node_m_next_ ;
     VeraListNodeVmtCmd  _VERA_List_Node_m_prev_ ;
     function data ();
endfunction 
 endclass 

class VeraListIterator_VmtCmd  ;
     VeraListNodeVmtCmd  _VERA_List_Iterator_M_node_ ;
     task new ();
endtask 
     task next ();
endtask 
     task prev ();
endtask 
     function data ();
endfunction 
     function integer neq ();
endfunction 
     function integer eq ();
endfunction 
 endclass 

class VeraList_VmtCmd  extends _Synopsys_Vera_List_ ;
     function start ();
endfunction 
     function finish ();
endfunction 
     task insert ();
endtask 
     function erase ();
endfunction 
     function integer calculate_size ();
endfunction 
     function integer size ();
endfunction 
     function integer empty ();
endfunction 
     function front ();
endfunction 
     function back ();
endfunction 
     task swap ();
endtask 
     task push_front ();
endtask 
     task push_back ();
endtask 
     task pop_front ();
endtask 
     task pop_back ();
endtask 
     task clear ();
endtask 
     task purge ();
endtask 
     function erase_range ();
endfunction 
     task insert_range ();
endtask 
 endclass 

class VmtIntegerList  ;
     integer  m_value ;
     VmtIntegerList  m_next ;
 endclass 

class VmtCommandManager  extends VmtModelBase ;
     VeraList_VmtCmd  m_notProcessedCmdQueue [*] ;
     VeraList_VmtCmd  m_inProgressCmdQueue ;
     VeraList_VmtCmd  m_doneCmdQueue ;
     VmtIntegerList  m_inProgressCmdStream ;
     VmtCmd  m_defaultCommand ;
     event  m_internalClock ;
     integer  m_defaultStreamId ;
     integer  m_currentQueue ;
     integer  m_nextAvailableQueue ;
     integer  m_previousCmdQueue [*] ;
     integer  m_queueInfo [*] ;
     integer  m_enableCommandQueue ;
     integer  m_hasStarted ;
     event  m_queueEmpty [*] ;
     integer  m_tUnblockLOTime ;
     integer  m_tUnblockHITime ;
     integer  m_tHandShakeLOTime ;
     integer  m_tHandShakeHITime ;
     event  m_unblock ;
     integer  m_asyncTrigger ;
     integer  m_strongDrive ;
     integer  m_initialQueue ;
     integer  m_waitingForResultCounter ;
     integer  m_poped ;
     integer  m_currentDispatchLimit ;
     integer  m_concurrentSemaphore ;
     integer  m_blockDispatchRegion ;
     integer  m_activeTransactionCount [*] ;
     event  m_lowThrottleLimitReached ;
     integer  m_stopTransaction [*] ;
     integer  m_blockDispacth ;
     event  m_unblockDispacth ;
     task new ();
endtask 
     task reset ();
endtask 
     local function integer inProgressStreamCheck ();
endfunction 
     function integer currentQueueEmpty ();
endfunction 
     function integer queueEmpty ();
endfunction 
     task flushQueuedCommands ();
endtask 
     task flushDoneQueue ();
endtask 
     task flush ();
endtask 
     task queue ();
endtask 
     function integer isValidStreamId ();
endfunction 
     function getNextCommand ();
endfunction 
     task commandCompleted ();
endtask 
     function getCommandByTag ();
endfunction 
     function getLastQueuedCommand ();
endfunction 
     function getLastStartedCommand ();
endfunction 
     function queryNextCommand ();
endfunction 
     function queryNextCycleCommand ();
endfunction 
     task setDefaultCommand ();
endtask 
     function integer getCurrentQueue ();
endfunction 
     function integer pushQueue ();
endfunction 
     function integer popQueue ();
endfunction 
     task markQueueEnd ();
endtask 
     task waitForEmptyCommandQueue ();
endtask 
     task markQueueBlocked ();
endtask 
     task enableQueuing ();
endtask 
     task disableQueuing ();
endtask 
     function integer getQueuingStatus ();
endfunction 
     task startQueuing ();
endtask 
     function integer hasStarted ();
endfunction 
     task setUnblockTime ();
endtask 
     task enableAsyncTrigger ();
endtask 
     task disableAsyncTrigger ();
endtask 
     function integer checkAsyncTrigger ();
endfunction 
     task enableStrongDrive ();
endtask 
     task disableStrongDrive ();
endtask 
     function integer checkStrongDrive ();
endfunction 
     task waitForUnblock ();
endtask 
     task waitForInternalClock ();
endtask 
     task accessActiveCount ();
endtask 
     function integer accessStopXact ();
endfunction 
     task waitForThrotteling ();
endtask 
     task allocateResources ();
endtask 
     function integer getCurrentDispatchLimit ();
endfunction 
     task enableDispatchBlocking ();
endtask 
     function integer getDispatchBlocking ();
endfunction 
     task waitforDispatchUnblocking ();
endtask 
     task triggerDispatchUnblocking ();
endtask 
 endclass 

class VmtCoverageBase  extends VmtModelBase ;
     VmtCoverageBase  m_ovRegCovInsts [*] ;
     integer  m_nNextRegCovInst ;
     task new ();
endtask 
     virtual task setModel ();
endtask 
     virtual function integer getHitCount ();
endfunction 
     virtual function integer setCollect ();
endfunction 
     virtual function integer getCollect ();
endfunction 
     virtual task registerInstance ();
endtask 
     virtual task unregisterInstance ();
endtask 
 endclass 

class VmtModel  extends VmtXactor ;
     string  m_inNameBuf ;
     string  m_inValueBuf ;
     string  m_outNameBuf ;
     string  m_outValueBuf ;
     bit [63:0] m_lastTime64 ;
     integer  m_lastLogLOTime ;
     integer  m_lastLogHITime ;
     integer  m_nextTag ;
     integer  m_lastTag ;
     integer  m_handleCounter ;
     integer  m_simTimeUnit ;
     integer  m_whichProgram ;
     integer  m_testLanguage ;
     string  m_runtimeVeraVersion ;
     string  m_runtimeVmcVersion ;
     string  m_runtimeVeraPlatform ;
     string  m_runtimeDesignwareHome ;
     integer  m_logFileSaved ;
     integer  m_logFile ;
     string  m_instName ;
     event  m_startHasExecuted ;
     integer  m_startCmdExecuted ;
     static VmtExitHandler  m_exitHandler ;
     VmtMessageService  m_messenger ;
     integer  m_numCommandManagers ;
     VmtCommandManager  m_commandManagers [*] ;
     VmtCommandManager  m_commandManager ;
     integer  m_commandChannelTable [*] ;
     event  m_internalClock ;
     event  m_outputSPChange [*] ;
     event  m_inputGPRequest [*] ;
     VmtSPDrive  m_outputSPDrive [*] ;
     integer  m_inputGPRead [*] ;
     bit [(1024-1):0] m_vmtPortValue [*] ;
     integer  m_vmtPortTime [*] ;
     VeraList_VmtWatchpoint  m_watchpointList ;
     VmtWatchpointManager  m_wpManager ;
     integer  m_registeredEventTypes [*] ;
     integer  m_alwaysLIC ;
     integer  m_logInternalCmds ;
     integer  m_internallyGenerated ;
     integer  m_internalCommandTag ;
     VmtEvent  m_modelEvents [*] ;
     VmtEvent  m_xactNotifyEvents [*] ;
     VmtCmd  m_beginMarker ;
     string  m_progName ;
     integer  m_cCtrl_Handle ;
     string  m_cCtrl_InstanceIdAttr ;
     string  m_cCtrl_TestbenchAttr ;
     event  m_cCtrl_DoneEvent ;
     VmtcPortAccess  m_cCtrl_PortList [*] ;
     integer  m_cCtrl_PortIdx ;
     integer  m_cCtrl_waitEventRead [*] ;
     integer  m_cCtrl_waitPosedgeRead [*] ;
     integer  m_cCtrl_waitNegedgeRead [*] ;
     integer  m_cCtrl_waitValueRead [*] ;
     event  m_cCtrl_waitEventRequest [*] ;
     event  m_cCtrl_waitPosedgeRequest [*] ;
     event  m_cCtrl_waitNegedgeRequest [*] ;
     event  m_cCtrl_waitValueRequest [*] ;
     bit [(1024-1):0] m_cCtrl_waitValue_Value [*] ;
     event  m_internalBaseReset ;
     event  m_resetWatchFor ;
     integer  m_resetTriggeredWatchFor ;
     bit  m_logInUse [*] ;
     integer  m_vmtTypeToNotifyMap [*] ;
     static integer  VMT_MSG_FATAL_NOTIFY_ID ;
     static integer  VMT_MSG_ERROR_NOTIFY_ID ;
     static integer  VMT_MSG_WARNING_NOTIFY_ID ;
     static integer  VMT_MSG_TIMING_NOTIFY_ID ;
     static integer  VMT_MSG_XHANDLING_NOTIFY_ID ;
     static integer  VMT_MSG_NOTE_NOTIFY_ID ;
     static integer  VMT_MSG_PROTO_CYCLE_NOTIFY_ID ;
     static integer  VMT_MSG_PROTO_TRANS_NOTIFY_ID ;
     static integer  VMT_MSG_CMD_NOTIFY_ID ;
     static integer  VMT_MSG_REPORT_NOTIFY_ID ;
     static integer  VMT_MSG_PROTO_ERROR_NOTIFY_ID ;
     static integer  VMT_MSG_NOTIFY_NOTIFY_ID ;
     static integer  VMT_MSG_USER_NOTIFY_ID ;
     static integer  VMT_MSGID_OPEN_LOG_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_ALREADY_STARTED_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_PORT_NOTIFY_ID ;
     static integer  VMT_MSGID_PORT_CONFLICT_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_INVALID_PARAM_NOTIFY_ID ;
     static integer  VMT_MSGID_LIC_SLI_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_LIC_CHECKOUT_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_LIC_ACTCHECKOUT_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_LIC_CHECKOUT_FAIL_MODEL_DISABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_REPLAY_LOGGING_ON_NOTIFY_ID ;
     static integer  VMT_MSGID_BLOCKING_CALLBACK_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_RVM_XACT_NOTIFY_ID ;
     static integer  VMT_MSGID_RVM_CH_TERMINATED_NOTIFY_ID ;
     static integer  VMT_MSGID_EMPTY_INSTANCE_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_WATCHPOINT_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_WATCHPOINT_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_DATA_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_DATA_POSITION_NOTIFY_ID ;
     static integer  VMT_MSGID_BAD_WATCHPOINT_DATA_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_DATA_STRING_LINE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_DATA_VEC_WORD_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_LOGIC_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_PROFILE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_PROFILE_VALUE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_SUPPRESSED_EVENT_NOTIFY_ID ;
     static integer  VMT_MSGID_PRINT_MSG_TEXT_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_MSGID_NOTIFY_ID ;
     static integer  VMT_MSGID_ENABLE_RVM_MODE_NOTIFY_ID ;
     static integer  VMT_MSGID_ILLEGAL_OPERATION_IN_NON_RVM_MODE_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_RUN_C_TESTBENCH_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_CMDHANDLE_FETCH_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_INVALID_CBK_FLAG_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_REGISTER_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_UNABLE_TO_RUN_C_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_VERA_CALLBACK_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_CINSTANCEID_NOT_SET_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_PENDING_REG_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_MTIVHDL_LINUX_IS_UNSUP_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_AIX_IS_UNSUP_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_PORT_ACC_ILLEGAL_DIR_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_PORT_ACC_SIG_CONN_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_PORT_ACC_ILLEGAL_IDX_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_C_TESTBENCH_START_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_C_TESTBENCH_END_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_UNSUPP_MODEL_VERSION_NOTIFY_ID ;
     static integer  VMT_MSGID_LOG_NOT_OPEN_NOTIFY_ID ;
     static integer  VMT_MSGID_LOG_ALREADY_OPEN_NOTIFY_ID ;
     static integer  VMT_MSGID_LOG_OPEN_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_PORT_NOT_CONNECTED_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_PORT_WIDTH_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_DATAWIDTH_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_ADDR_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_PATTERN_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_PATTERN_BASE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_SID_NOTIFY_ID ;
     static integer  VMT_MSGID_INTEGER_PARAMETER_CONTAINS_X_NOTIFY_ID ;
     static integer  VMT_MSGID_CONFIG_PARAM_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_CFG_POST_START_NOTIFY_ID ;
     static integer  VMT_MSGID_CFG_ILLEGAL_PARAM_NOTIFY_ID ;
     static integer  VMT_MSGID_CFG_ILLEGAL_PARAM_COMBO_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ATTR_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_WEIGHT_VALUE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ENUM_VALUE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INT_RANGE_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BITVEC_RANGE_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CONSTRAINTS_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ALL_ZERO_WEIGHTS_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ATTRID_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PAYLOAD_EXHAUSTED_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ATTR_VALUE_SET_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_WRONG_GET_METHOD_ON_ATTR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_WRONG_SET_METHOD_ON_ATTR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NEGATIVE_WEIGHT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ATTR_TYPE_COMB_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INFO_NO_GENERATOR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INFO_NO_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_WRONG_MODEL_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_INFO_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_QUEUED_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_EXECUTE_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_DONE_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_FLUSH_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_BEFORE_START_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_CMD_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_CROSS_STREAM_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_BLOCKED_SID_NOTIFY_ID ;
     static integer  VMT_MSGID_RESCOURE_ALLOCATION_NOTIFY_ID ;
     static integer  VMT_MSGID_TR_REPORT_NOTIFY_ID ;
     static integer  VMT_MSGID_FILE_READ_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_FILE_WRITE_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_COV_DATA_READ_FORMAT_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_MATCHING_COV_DATA_ELEM_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_INCR_COV_ON_NOTIFY_ID ;
     static integer  VMT_MSGID_CP_EXISTS_NOTIFY_ID ;
     static integer  VMT_MSGID_EXCEEDED_INST_REG_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_UNABLE_TO_FIND_REG_INST_NOTIFY_ID ;
     static integer  VMT_MSGID_PROGRAMMABLE_COV_UNSUPPORTED_NOTIFY_ID ;
     static integer  VMT_MSGID_UNALIGNED_ACCESS_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_NUM_WORDS_NOTIFY_ID ;
     static integer  VMT_MSGID_ILLEGAL_ENABLE_FIFOALLMEM_ENABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_ADDR_EXIST_AS_FIFO_NOTIFY_ID ;
     static integer  VMT_MSGID_FIFOALLMEM_ALREADY_ENABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_ILLEGAL_DISABLE_FIFOALLMEM_ENABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_FIFO_NOT_ENABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_TRIGGER_ALREADY_ADDED_NOTIFY_ID ;
     static integer  VMT_MSGID_LIST_INDEX_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_ALL_MEM_FULLEMPTY_ON_NOTIFY_ID ;
     static integer  VMT_MSGID_FIFO_EMPTY_AT_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_FIFO_INDEX_NOTIFY_ID ;
     static integer  VMT_MSGID_FIFO_FULL_AT_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_READ_TRIGGER_AT_FIFO_INDEX_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_TRIGGER_NOT_PRESENT_NOTIFY_ID ;
     static integer  VMT_MSGID_FAILED_AT_DISABLEFIFO_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_WRITE_TRIGGER_AT_FIFO_INDEX_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_RANDOM_PATTERN_FAILED_NOTIFY_ID ;
     static integer  VMT_MSGID_SUMMARY_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_MSG_LOG_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_DISABLE_FATAL_MSG_NOTIFY_ID ;
     static integer  VMT_MSGID_ENABLE_MSG_LOG_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_ENABLE_MSG_LOG_SUCCESS_NOTIFY_ID ;
     static integer  VMT_MSGID_OPEN_MSG_LOG_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_OPEN_MSG_LOG_SUCCESS_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_TIMEOUT_ARG_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_PARAM_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_FORCE_BLOCK_PARAM_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_PORTID_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_DLYCLKS_ARG_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_DRVCLKS_ARG_NOTIFY_ID ;
     static integer  VMT_MSGID_SS_BEFORE_START_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_CHANNEL_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_REGISTER_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_RESET_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_LOG_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_OPEN_MODE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_REPEAT_RANGE_WEIGHT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_DIFF_ASSIGN_TYPES_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CONSTRAINT_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPEAT_RANGE_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPEAT_RANGE_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPEAT_RANGE_INDEX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ENUM_REUSE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ENUM_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_EXPR_ATTR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_ATTR_USAGE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_TYPE_MISMATCH_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_XACT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NOT_A_PTG_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_MULTIPLE_STARS_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PERCENT_TOO_LARGE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PERCENT_TOO_SMALL_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NO_ATTR_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NO_PAYLOAD_FILE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPEAT_RANGE_ITEM_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_RELATION_INDEX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_CONSTRAINT_ATTR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CHOICE_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CHOICE_NEG_WEIGHT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_CHOICE_IDX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EMPTY_CHOICE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EMPTY_SEQUENCE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_THROTTLE_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NO_XACT_ON_STREAM_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_STREAM_HAS_XACT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PAYLOAD_READ_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_C_PARSE_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_C_ATTR_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_C_EXPR_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_C_EVAL_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_SEQUENCE_IDX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REFERENCE_INDEX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_LONG_CONSTRAINT_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PAYLOAD_WIDTH_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_PAYLOAD_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_FATAL_FUNCTION_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_RESERVED_ATTR_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_RESERVED_ENUM_VALUE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_ATTR_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_OPEN_PLAYBACK_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_RANDOM_PLAYBACK_ON_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PLAYBACK_SEQ_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_PLAYBACK_DATA_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_THROTTLE_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ILLEGAL_NOTIFY_ID_VAL_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ILLEGAL_HIT_LIMIT_VAL_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_SC_TYPE_MISMATCH_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_SC_MISSING_CONSTRAINTS_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_COVERAGE_POINT_MATCHED_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NO_CP_BY_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CI_CLEARED_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ALL_ITEMS_ILLEGAL_IN_DISALLOW_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CANNOT_MODIFY_READONLY_CP_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CANNOT_GET_HIDDEN_CP_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPORT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_DUMP_NOTIFY_ID ;
     integer  m_notifyIds [*] ;
     VmtData  m_notifyMsgData ;
     integer  m_rvmMode ;
     integer  m_rvmGasketMode ;
     integer  m_vmmGasketMode ;
     integer  m_disable_pre_notify_send_msg ;
     integer  m_disabledModel ;
     integer  m_rvmLogFile ;
     task new ();
endtask 
     virtual task start_xactor ();
endtask 
     virtual task stop_xactor ();
endtask 
     virtual task reset_xactor ();
endtask 
     virtual protected task main_t ();
endtask 
     virtual function bit mapRvmToVmtResetTypes ();
endfunction 
     function integer notifyConfigure ();
endfunction 
     protected task notifyIndicate ();
endtask 
     function integer notifyConfigureMsgId ();
endfunction 
     task notifyIndicateMsgId ();
endtask 
     task notifySetMsgData ();
endtask 
     local function notifyGetMsgData ();
endfunction 
     virtual local task pre_notify_send_msg ();
endtask 
     task change_xactor_config ();
endtask 
     task get_xactor_config ();
endtask 
     virtual local task changeXactorConfig ();
endtask 
     virtual local task getXactorConfig ();
endtask 
     function integer rvmMode ();
endfunction 
     function integer getRvmGasketMode ();
endfunction 
     task setRvmGasketMode ();
endtask 
     virtual function string getType ();
endfunction 
     virtual function string getName ();
endfunction 
     virtual function string getSuiteName ();
endfunction 
     virtual function string getSuiteLicTier ();
endfunction 
     virtual function string getSuiteLicVer ();
endfunction 
     function string getInstanceName ();
endfunction 
     function integer getUniqueHandle ();
endfunction 
     local task disableVmtModel ();
endtask 
     virtual protected function integer disableLogging ();
endfunction 
     task openLog ();
endtask 
     task stopLogging ();
endtask 
     task restartLogging ();
endtask 
     function string cleanString ();
endfunction 
     task setSimTimeUnit ();
endtask 
     function integer getSimTimeUnit ();
endfunction 
     task startLogging ();
endtask 
     function integer getLogFile ();
endfunction 
     task logTime ();
endtask 
     local task createExitHandler ();
endtask 
     task vmtExitHandler ();
endtask 
     virtual task modelExitHandler ();
endtask 
     function integer getNextTag ();
endfunction 
     function integer getLastTag ();
endfunction 
     task displayMessage ();
endtask 
     function integer isFiltered ();
endfunction 
     function integer isEnabled ();
endfunction 
     function integer getMsgLogId ();
endfunction 
     function bit getMessageFeatures ();
endfunction 
     task registerMessage ();
endtask 
     function integer isMessageWatched ();
endfunction 
     function getMessageEventData ();
endfunction 
     task triggerMessageEventTextData ();
endtask 
     task execEnableMsgType ();
endtask 
     task execDisableMsgType ();
endtask 
     task execEnableMsgId ();
endtask 
     task execDisableMsgId ();
endtask 
     task execEnableTypeCtrlMsgId ();
endtask 
     task execEnableMsgLog ();
endtask 
     task execDisableMsgLog ();
endtask 
     task execOpenMsgLog ();
endtask 
     task execCloseMsgLog ();
endtask 
     task execEnableMsgFeature ();
endtask 
     task execDisableMsgFeature ();
endtask 
     task execStart ();
endtask 
     virtual task execStop ();
endtask 
     virtual task execSetConfigParam ();
endtask 
     virtual task execGetConfigParam ();
endtask 
     virtual function string printConfigParamArgValue ();
endfunction 
     function integer execSetPort ();
endfunction 
     function integer execUnSetPort ();
endfunction 
     function integer execGetPort ();
endfunction 
     virtual task execSetRegister ();
endtask 
     virtual task execGetRegister ();
endtask 
     task execWatchFor ();
endtask 
     task execCreateWatchpoint ();
endtask 
     task execCombineWatchpoints ();
endtask 
     task execCreateWatchpointRange ();
endtask 
     task execSetWatchpointTrigger ();
endtask 
     task execGetWatchpointTrigger ();
endtask 
     task execDestroyWatchpoint ();
endtask 
     virtual task execGetVersion ();
endtask 
     virtual task execGetHitCount ();
endtask 
     virtual task execEnableCollect ();
endtask 
     virtual task execDisableCollect ();
endtask 
     virtual task execGetCollect ();
endtask 
     virtual task execSetCoverageInstance ();
endtask 
     virtual task execGetCoverageInstance ();
endtask 
     task enable_msg_type ();
endtask 
     task disable_msg_type ();
endtask 
     task enable_msg_id ();
endtask 
     task disable_msg_id ();
endtask 
     task enable_type_ctrl_msg_id ();
endtask 
     task enable_msg_log ();
endtask 
     task disable_msg_log ();
endtask 
     task open_msg_log ();
endtask 
     task close_msg_log ();
endtask 
     task enable_msg_feature ();
endtask 
     task disable_msg_feature ();
endtask 
     task start ();
endtask 
     task stop ();
endtask 
     task watch_for ();
endtask 
     task create_watchpoint ();
endtask 
     task combine_watchpoints ();
endtask 
     task create_watchpoint_range ();
endtask 
     task destroy_watchpoint ();
endtask 
     task disable_watchpoint ();
endtask 
     task enable_watchpoint ();
endtask 
     task set_watchpoint_trigger ();
endtask 
     task get_watchpoint_trigger ();
endtask 
     task get_watchpoint_data_count ();
endtask 
     task get_watchpoint_data_size ();
endtask 
     task get_watchpoint_data_type ();
endtask 
     task get_watchpoint_data_name ();
endtask 
     task get_watchpoint_data_bit ();
endtask 
     task get_watchpoint_data_int ();
endtask 
     task get_watchpoint_data_string ();
endtask 
     task get_watchpoint_data_vec_2 ();
endtask 
     task get_watchpoint_data_vec_4 ();
endtask 
     task get_watchpoint_data_vec_8 ();
endtask 
     task get_watchpoint_data_vec_16 ();
endtask 
     task get_watchpoint_data_vec_32 ();
endtask 
     task get_watchpoint_data_vec_64 ();
endtask 
     task get_watchpoint_data_vec_128 ();
endtask 
     task get_watchpoint_data_vec_256 ();
endtask 
     task get_watchpoint_data_vec_512 ();
endtask 
     task get_watchpoint_data_vec_1024 ();
endtask 
     task print_msg ();
endtask 
     function integer startHasExecuted ();
endfunction 
     function getCommandManager ();
endfunction 
     function integer getNumCommandManagers ();
endfunction 
     function selectCommandManagerFromStreamId ();
endfunction 
     function selectCommandManager ();
endfunction 
     function getMessenger ();
endfunction 
     function integer genNewStreamId ();
endfunction 
     task removeStream ();
endtask 
     function integer isValidChannel ();
endfunction 
     function integer isValidStream ();
endfunction 
     function integer getChannelId ();
endfunction 
     virtual local task internalClockGen ();
endtask 
     virtual protected task logPorts ();
endtask 
     virtual task checkPortConnect ();
endtask 
     virtual protected task logVersions ();
endtask 
     protected task flushBuffers ();
endtask 
     protected task bufferInChange ();
endtask 
     protected task bufferOutChange ();
endtask 
     local function integer checkOutLicense ();
endfunction 
     local task getAuth ();
endtask 
     task getAuthACT ();
endtask 
     local task saveConfigInfo ();
endtask 
     virtual function integer allowBlockingControl ();
endfunction 
     task triggerEvent ();
endtask 
     protected task registerEventType ();
endtask 
     function integer isValidEventType ();
endfunction 
     function integer isValidEvent ();
endfunction 
     virtual function integer isValidModelEvent ();
endfunction 
     function createEvent ();
endfunction 
     virtual function createModelEvent ();
endfunction 
     function getWatchpoint ();
endfunction 
     function getWatchpointData ();
endfunction 
     task waitForInternalClock ();
endtask 
     task markAsInternalCommands ();
endtask 
     function integer getInternalCommandMark ();
endfunction 
     function integer logInternalCommands ();
endfunction 
     task setInternalLogFlag ();
endtask 
     task setInternalCommandTag ();
endtask 
     function integer getInternalCommandTag ();
endfunction 
     task createNotificationEvent ();
endtask 
     virtual function integer validModelEvent ();
endfunction 
     virtual task registerModelEvent ();
endtask 
     virtual protected function integer hasCSupport ();
endfunction 
     function integer cCtrl_getHandle ();
endfunction 
     function event cCtrl_getDoneEvent ();
endfunction 
     function string cCtrl_getInstanceIdAttr ();
endfunction 
     function string cCtrl_getTestbenchAttr ();
endfunction 
     function integer cCtrl_savePort ();
endfunction 
     function integer cCtrl_retrievePort ();
endfunction 
     task cCtrl_execWaitEvent ();
endtask 
     task cCtrl_execWaitPosedge ();
endtask 
     task cCtrl_execWaitNegedge ();
endtask 
     task cCtrl_execWaitValue ();
endtask 
     task cCtrl_setProgName ();
endtask 
     local task cCtrl_registerInst ();
endtask 
     local task cCtrl_runProgram ();
endtask 
     task cCtrl_connect_port ();
endtask 
     task cCtrl_set_port ();
endtask 
     task cCtrl_get_port ();
endtask 
     task cCtrl_wait_event ();
endtask 
     task cCtrl_wait_posedge ();
endtask 
     task cCtrl_wait_negedge ();
endtask 
     task cCtrl_wait_value ();
endtask 
     task run_c_testbench_internal ();
endtask 
     task vmm_callback_internal ();
endtask 
     task vmm_wait_internal ();
endtask 
     function getBeginMarker ();
endfunction 
     protected task setBeginMarker ();
endtask 
     task resetBase ();
endtask 
     virtual function integer supportedResetTypes ();
endfunction 
     virtual protected task resetModelConfiguration ();
endtask 
     virtual protected task resetModelSpecific ();
endtask 
     virtual protected task setLogState ();
endtask 
     virtual function integer checkLogType ();
endfunction 
     virtual function string supportedLogTypes ();
endfunction 
     task execOpenLog ();
endtask 
     task execCloseLog ();
endtask 
     task execEnableLog ();
endtask 
     task execDisableLog ();
endtask 
     function integer openRvmLogFile ();
endfunction 
     task initRvmLogFile ();
endtask 
     function integer getRvmLogFile ();
endfunction 
 endclass 

class VmtModule  extends VmtModelBase ;
     integer  m_logFile ;
     integer  m_disabledModel ;
     task new ();
endtask 
     function selectCommandManager ();
endfunction 
     task notifySetMsgData ();
endtask 
 endclass 

class VmtPort  extends VmtModelBase ;
     string  m_name ;
     integer  m_width ;
     string  m_ifName ;
     string  m_clkName ;
     task new ();
endtask 
     function string getName ();
endfunction 
     function integer getWidth ();
endfunction 
     virtual function integer getDirection ();
endfunction 
     virtual task describe ();
endtask 
 endclass 

class VmtInPort  extends VmtPort ;
     integer  m_inSkew ;
     integer  m_depth ;
     integer  m_inSigType ;
     integer  m_number ;
     task new ();
endtask 
     function integer getDirection ();
endfunction 
     function integer getInSkew ();
endfunction 
     function integer getInSigType ();
endfunction 
     function integer getNumber ();
endfunction 
     task describe ();
endtask 
 endclass 

class VmtOutPort  extends VmtPort ;
     integer  m_outSkew ;
     integer  m_xTime ;
     integer  m_outSigType ;
     integer  m_number ;
     task new ();
endtask 
     function integer getDirection ();
endfunction 
     function integer getOutSkew ();
endfunction 
     function integer getXTime ();
endfunction 
     function integer getOutSigType ();
endfunction 
     function integer getNumber ();
endfunction 
     task describe ();
endtask 
 endclass 

class VmtInOutPort  extends VmtPort ;
     integer  m_inSkew ;
     integer  m_depth ;
     integer  m_outSkew ;
     integer  m_xTime ;
     integer  m_inSigType ;
     integer  m_outSigType ;
     integer  m_number ;
     task new ();
endtask 
     function integer getDirection ();
endfunction 
     function integer getInSkew ();
endfunction 
     function integer getOutSkew ();
endfunction 
     function integer getXTime ();
endfunction 
     function integer getInSigType ();
endfunction 
     function integer getOutSigType ();
endfunction 
     function integer getNumber ();
endfunction 
     task describe ();
endtask 
 endclass 

class VmtExitHandler  extends VeraExitHandler ;
     VmtModel  m_modelRefList [*] ;
     integer  m_modelRefCount ;
     task Handler ();
endtask 
     task setModelRef ();
endtask 
 endclass 

class VmtEventData  ;
     integer  m_handle ;
     VmtArg  m_eventData [*] ;
     VmtIntegerArg  m_nextEventDataArg ;
     task new ();
endtask 
     function new_copy ();
endfunction 
     function integer getHandle ();
endfunction 
     function integer getCount ();
endfunction 
     task setItem ();
endtask 
     function getItem ();
endfunction 
     function integer getIndexFromId ();
endfunction 
     function integer getIdFromIndex ();
endfunction 
     function integer getItemType ();
endfunction 
     function integer getItemSize ();
endfunction 
 endclass 

class VmtEvent  extends VmtModelBase ;
     integer  m_handle ;
     integer  m_type ;
     integer  m_id ;
     VmtEventData  m_data ;
     VmtIntegerArg  m_typeArg ;
     VmtIntegerArg  m_idArg ;
     task new ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getType ();
endfunction 
     function integer getId ();
endfunction 
     task setData ();
endtask 
     function getData ();
endfunction 
     virtual task triggerEvent ();
endtask 
     virtual task trigger ();
endtask 
 endclass 

class VeraListNodeVmtEvent  ;
     VmtEvent  _VERA_List_Node_Data_ ;
     VeraListNodeVmtEvent  _VERA_List_Node_m_next_ ;
     VeraListNodeVmtEvent  _VERA_List_Node_m_prev_ ;
     function data ();
endfunction 
 endclass 

class VeraListIterator_VmtEvent  ;
     VeraListNodeVmtEvent  _VERA_List_Iterator_M_node_ ;
     task new ();
endtask 
     task next ();
endtask 
     task prev ();
endtask 
     function data ();
endfunction 
     function integer neq ();
endfunction 
     function integer eq ();
endfunction 
 endclass 

class VeraList_VmtEvent  extends _Synopsys_Vera_List_ ;
     function start ();
endfunction 
     function finish ();
endfunction 
     task insert ();
endtask 
     function erase ();
endfunction 
     function integer calculate_size ();
endfunction 
     function integer size ();
endfunction 
     function integer empty ();
endfunction 
     function front ();
endfunction 
     function back ();
endfunction 
     task swap ();
endtask 
     task push_front ();
endtask 
     task push_back ();
endtask 
     task pop_front ();
endtask 
     task pop_back ();
endtask 
     task clear ();
endtask 
     task purge ();
endtask 
     function erase_range ();
endfunction 
     task insert_range ();
endtask 
 endclass 

class VmtCombinedEvent  extends VmtEvent ;
     integer  m_baseEvent1 ;
     integer  m_baseEvent2 ;
     integer  m_logic ;
     integer  m_lo_time ;
     integer  m_activeEvent1 ;
     integer  m_activeEvent2 ;
     task new ();
endtask 
     function integer getBase1 ();
endfunction 
     function integer getBase2 ();
endfunction 
     function integer getLogic ();
endfunction 
     function integer isEqual ();
endfunction 
     task triggerEvent ();
endtask 
     task trigger ();
endtask 
 endclass 

class VmtWatchpointManager  extends VmtModelBase ;
     VmtWatchpoint  m_watchpoints [*] ;
     VmtEvent  m_events [*] ;
     VeraList_VmtWatchpoint  m_eventToWatchpointMap [*] ;
     VeraList_VmtEvent  m_watchpointToEventMap [*] ;
     VmtEventData  m_watchpointDataSlot0 [*] ;
     VmtEventData  m_watchpointDataSlot1 [*] ;
     VmtEventData  m_watchpointDataSlot2 [*] ;
     integer  m_activeDataSlot ;
     integer  m_clockCount ;
     local function findEvent ();
endfunction 
     task new ();
endtask 
     task setWatchpointData ();
endtask 
     function integer createWatchpoint ();
endfunction 
     function integer createWatchpointRange ();
endfunction 
     function integer combineWatchpoints ();
endfunction 
     function getWatchpoint ();
endfunction 
     task triggerEvent ();
endtask 
     function getWatchpointData ();
endfunction 
     task destroyWatchpoint ();
endtask 
 endclass 

class VmtcPortAccess  extends VmtModelBase ;
     integer  m_width ;
     integer  m_direction ;
     string  m_hdlPath ;
     task new ();
endtask 
     function integer getWidth ();
endfunction 
     function integer getDirection ();
endfunction 
     function integer getHdlPath ();
endfunction 
     function void getPort ();
endfunction 
 endclass 

class VmtModelCallbacks  extends vmm_xactor_callbacks ;
     virtual task pre_notify_send_msg ();
endtask 
     task new ();
endtask 
 endclass 

class dw_vip_data  extends vmm_data ;
     task new ();
endtask 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function bit load_from_string ();
endfunction 
     virtual task save ();
endtask 
     task mcd_log_object ();
endtask 
 endclass 

class dw_vip_transaction  extends vmm_data ;
     rand integer  m_payloadSize ;
     rand bit [7:0] m_payload [*] ;
     bit  m_shortPayload ;
     task new ();
endtask 
     virtual task display ();
endtask 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit load ();
endfunction 
     virtual task save ();
endtask 
     virtual protected task copy_data ();
endtask 
     virtual function integer getPayloadSize ();
endfunction 
     virtual function string getClassName ();
endfunction 
 endclass 

class dw_vip_exception  extends dw_vip_data ;
     vmm_log  log ;
     task new ();
endtask 
     virtual task inject_error_into_xact ();
endtask 
     virtual function integer collision ();
endfunction 
 endclass 

class dw_vip_exception_list  extends dw_vip_data ;
     vmm_log  log ;
     dw_vip_data  m_oXact ;
     dw_vip_exception  m_oExceptionFactory ;
     integer  m_nMaxNumExceptions ;
     rand integer  m_nNumExceptions ;
     dw_vip_exception  m_oExceptionList [*] ;
     task new ();
endtask 
     virtual function string getClassName ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual protected task copy_data ();
endtask 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     task post_randomize ();
endtask 
 endclass 

class dw_vip_transactor_rvm  extends vmm_xactor ;
     integer  m_msgToNotifyIdMap [*] ;
     integer  m_msgToNotifyTypeMap [*] ;
     VmtModel  m_model ;
     integer  m_rvmLogFile ;
     bit  m_mcd_logging_input_objects_only ;
     integer  m_mcd_port_number ;
     integer  m_mcd_cb_number ;
     integer  m_mcd_task_number ;
     integer  m_mcd_member_number ;
     integer  m_mcd_id_constructor ;
     integer  m_mcd_id_start_xactor ;
     integer  m_mcd_id_stop_xactor ;
     integer  m_mcd_id_reset_xactor ;
     integer  m_mcd_id_change_xactor_config ;
     integer  m_mcd_id_get_xactor_config_t ;
     static integer  VMT_MSG_FATAL_NOTIFY_ID ;
     static integer  VMT_MSG_ERROR_NOTIFY_ID ;
     static integer  VMT_MSG_WARNING_NOTIFY_ID ;
     static integer  VMT_MSG_TIMING_NOTIFY_ID ;
     static integer  VMT_MSG_XHANDLING_NOTIFY_ID ;
     static integer  VMT_MSG_NOTE_NOTIFY_ID ;
     static integer  VMT_MSG_PROTO_CYCLE_NOTIFY_ID ;
     static integer  VMT_MSG_PROTO_TRANS_NOTIFY_ID ;
     static integer  VMT_MSG_CMD_NOTIFY_ID ;
     static integer  VMT_MSG_REPORT_NOTIFY_ID ;
     static integer  VMT_MSG_PROTO_ERROR_NOTIFY_ID ;
     static integer  VMT_MSG_NOTIFY_NOTIFY_ID ;
     static integer  VMT_MSG_USER_NOTIFY_ID ;
     static integer  VMT_MSGID_OPEN_LOG_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_ALREADY_STARTED_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_PORT_NOTIFY_ID ;
     static integer  VMT_MSGID_PORT_CONFLICT_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_INVALID_PARAM_NOTIFY_ID ;
     static integer  VMT_MSGID_LIC_SLI_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_LIC_CHECKOUT_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_LIC_ACTCHECKOUT_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_LIC_CHECKOUT_FAIL_MODEL_DISABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_REPLAY_LOGGING_ON_NOTIFY_ID ;
     static integer  VMT_MSGID_BLOCKING_CALLBACK_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_RVM_XACT_NOTIFY_ID ;
     static integer  VMT_MSGID_RVM_CH_TERMINATED_NOTIFY_ID ;
     static integer  VMT_MSGID_EMPTY_INSTANCE_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_WATCHPOINT_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_WATCHPOINT_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_DATA_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_DATA_POSITION_NOTIFY_ID ;
     static integer  VMT_MSGID_BAD_WATCHPOINT_DATA_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_DATA_STRING_LINE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_DATA_VEC_WORD_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_LOGIC_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_PROFILE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_PROFILE_VALUE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_WATCHPOINT_SUPPRESSED_EVENT_NOTIFY_ID ;
     static integer  VMT_MSGID_PRINT_MSG_TEXT_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_MSGID_NOTIFY_ID ;
     static integer  VMT_MSGID_ENABLE_RVM_MODE_NOTIFY_ID ;
     static integer  VMT_MSGID_ILLEGAL_OPERATION_IN_NON_RVM_MODE_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_RUN_C_TESTBENCH_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_CMDHANDLE_FETCH_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_INVALID_CBK_FLAG_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_REGISTER_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_UNABLE_TO_RUN_C_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_VERA_CALLBACK_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_CINSTANCEID_NOT_SET_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_PENDING_REG_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_MTIVHDL_LINUX_IS_UNSUP_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_AIX_IS_UNSUP_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_PORT_ACC_ILLEGAL_DIR_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_PORT_ACC_SIG_CONN_FAIL_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_PORT_ACC_ILLEGAL_IDX_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_C_TESTBENCH_START_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_C_TESTBENCH_END_NOTIFY_ID ;
     static integer  VMT_MSGID_CCONTROL_UNSUPP_MODEL_VERSION_NOTIFY_ID ;
     static integer  VMT_MSGID_LOG_NOT_OPEN_NOTIFY_ID ;
     static integer  VMT_MSGID_LOG_ALREADY_OPEN_NOTIFY_ID ;
     static integer  VMT_MSGID_LOG_OPEN_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_PORT_NOT_CONNECTED_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_PORT_WIDTH_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_DATAWIDTH_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_ADDR_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_PATTERN_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_PATTERN_BASE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_SID_NOTIFY_ID ;
     static integer  VMT_MSGID_INTEGER_PARAMETER_CONTAINS_X_NOTIFY_ID ;
     static integer  VMT_MSGID_CONFIG_PARAM_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_CFG_POST_START_NOTIFY_ID ;
     static integer  VMT_MSGID_CFG_ILLEGAL_PARAM_NOTIFY_ID ;
     static integer  VMT_MSGID_CFG_ILLEGAL_PARAM_COMBO_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ATTR_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_WEIGHT_VALUE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ENUM_VALUE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INT_RANGE_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BITVEC_RANGE_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CONSTRAINTS_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ALL_ZERO_WEIGHTS_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ATTRID_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PAYLOAD_EXHAUSTED_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ATTR_VALUE_SET_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_WRONG_GET_METHOD_ON_ATTR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_WRONG_SET_METHOD_ON_ATTR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NEGATIVE_WEIGHT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ATTR_TYPE_COMB_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INFO_NO_GENERATOR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INFO_NO_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_WRONG_MODEL_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_INFO_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_QUEUED_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_EXECUTE_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_DONE_NOTIFY_ID ;
     static integer  VMT_MSGID_UNKNOWN_FLUSH_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_CMD_BEFORE_START_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_CMD_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_CROSS_STREAM_HANDLE_NOTIFY_ID ;
     static integer  VMT_MSGID_BLOCKED_SID_NOTIFY_ID ;
     static integer  VMT_MSGID_RESCOURE_ALLOCATION_NOTIFY_ID ;
     static integer  VMT_MSGID_TR_REPORT_NOTIFY_ID ;
     static integer  VMT_MSGID_FILE_READ_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_FILE_WRITE_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_COV_DATA_READ_FORMAT_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_MATCHING_COV_DATA_ELEM_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_INCR_COV_ON_NOTIFY_ID ;
     static integer  VMT_MSGID_CP_EXISTS_NOTIFY_ID ;
     static integer  VMT_MSGID_EXCEEDED_INST_REG_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_UNABLE_TO_FIND_REG_INST_NOTIFY_ID ;
     static integer  VMT_MSGID_PROGRAMMABLE_COV_UNSUPPORTED_NOTIFY_ID ;
     static integer  VMT_MSGID_UNALIGNED_ACCESS_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_NUM_WORDS_NOTIFY_ID ;
     static integer  VMT_MSGID_ILLEGAL_ENABLE_FIFOALLMEM_ENABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_ADDR_EXIST_AS_FIFO_NOTIFY_ID ;
     static integer  VMT_MSGID_FIFOALLMEM_ALREADY_ENABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_ILLEGAL_DISABLE_FIFOALLMEM_ENABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_FIFO_NOT_ENABLED_NOTIFY_ID ;
     static integer  VMT_MSGID_TRIGGER_ALREADY_ADDED_NOTIFY_ID ;
     static integer  VMT_MSGID_LIST_INDEX_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_ALL_MEM_FULLEMPTY_ON_NOTIFY_ID ;
     static integer  VMT_MSGID_FIFO_EMPTY_AT_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_FIFO_INDEX_NOTIFY_ID ;
     static integer  VMT_MSGID_FIFO_FULL_AT_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_READ_TRIGGER_AT_FIFO_INDEX_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_TRIGGER_NOT_PRESENT_NOTIFY_ID ;
     static integer  VMT_MSGID_FAILED_AT_DISABLEFIFO_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_WRITE_TRIGGER_AT_FIFO_INDEX_ADDRESS_NOTIFY_ID ;
     static integer  VMT_MSGID_RANDOM_PATTERN_FAILED_NOTIFY_ID ;
     static integer  VMT_MSGID_SUMMARY_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_MSG_LOG_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_DISABLE_FATAL_MSG_NOTIFY_ID ;
     static integer  VMT_MSGID_ENABLE_MSG_LOG_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_ENABLE_MSG_LOG_SUCCESS_NOTIFY_ID ;
     static integer  VMT_MSGID_OPEN_MSG_LOG_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_OPEN_MSG_LOG_SUCCESS_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_TIMEOUT_ARG_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_PARAM_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_FORCE_BLOCK_PARAM_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_PORTID_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_DLYCLKS_ARG_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_DRVCLKS_ARG_NOTIFY_ID ;
     static integer  VMT_MSGID_SS_BEFORE_START_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_CHANNEL_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_REGISTER_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_RESET_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_LOG_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_INVALID_OPEN_MODE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_REPEAT_RANGE_WEIGHT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_DIFF_ASSIGN_TYPES_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CONSTRAINT_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPEAT_RANGE_ERROR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPEAT_RANGE_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPEAT_RANGE_INDEX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ENUM_REUSE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_ENUM_ID_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_EXPR_ATTR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_ATTR_USAGE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_TYPE_MISMATCH_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_XACT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NOT_A_PTG_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_MULTIPLE_STARS_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PERCENT_TOO_LARGE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PERCENT_TOO_SMALL_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NO_ATTR_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NO_PAYLOAD_FILE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPEAT_RANGE_ITEM_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_RELATION_INDEX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_CONSTRAINT_ATTR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CHOICE_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CHOICE_NEG_WEIGHT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_CHOICE_IDX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EMPTY_CHOICE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EMPTY_SEQUENCE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_THROTTLE_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NO_XACT_ON_STREAM_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_STREAM_HAS_XACT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PAYLOAD_READ_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_C_PARSE_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_C_ATTR_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_C_EXPR_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_EXPR_C_EVAL_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_SEQUENCE_IDX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REFERENCE_INDEX_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_LONG_CONSTRAINT_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PAYLOAD_WIDTH_ERR_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_PAYLOAD_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_FATAL_FUNCTION_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_RESERVED_ATTR_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_RESERVED_ENUM_VALUE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_ATTR_TYPE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_OPEN_PLAYBACK_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_RANDOM_PLAYBACK_ON_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_PLAYBACK_SEQ_FAILURE_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_BAD_PLAYBACK_DATA_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_INVALID_THROTTLE_LIMIT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ILLEGAL_NOTIFY_ID_VAL_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ILLEGAL_HIT_LIMIT_VAL_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_SC_TYPE_MISMATCH_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_SC_MISSING_CONSTRAINTS_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_COVERAGE_POINT_MATCHED_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_NO_CP_BY_NAME_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CI_CLEARED_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_ALL_ITEMS_ILLEGAL_IN_DISALLOW_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CANNOT_MODIFY_READONLY_CP_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_CANNOT_GET_HIDDEN_CP_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_REPORT_NOTIFY_ID ;
     static integer  VMT_MSGID_XACT_DUMP_NOTIFY_ID ;
     task new ();
endtask 
     virtual task start_xactor ();
endtask 
     virtual task stop_xactor ();
endtask 
     virtual task reset_xactor ();
endtask 
     protected function bit mapRvmToVmtResetTypes ();
endfunction 
     virtual protected function integer mapMsgTypeToRvmType ();
endfunction 
     virtual protected function integer mapMsgTypeToRvmSeverity ();
endfunction 
     task process_messages ();
endtask 
     protected task pre_notify_send_msg ();
endtask 
     virtual protected task logModelCfgData ();
endtask 
 endclass 

class dw_vip_transactor_rvm_callbacks  extends vmm_xactor_callbacks ;
     virtual task pre_notify_send_msg ();
endtask 
 endclass 

class dw_vip_gasket_rvm  extends dw_vip_transactor_rvm ;
     vmm_data  m_ovXacts [*] ;
     integer  m_nvCmdHandles [*] ;
     integer  m_nXactCnt ;
     integer  m_nvOutInXactMap [*] ;
     vmm_data  m_oRvmCfg ;
     integer  m_nvMaxActiveChanMgr [*] ;
     integer  m_blStarted ;
     integer  m_nBusyChanMgrSemaphore ;
     integer  m_nBusyChanMgrCnt ;
     task new ();
endtask 
     virtual protected function newTypedCfg ();
endfunction 
     virtual protected function string cfgType ();
endfunction 
     virtual protected function integer newTypedXactHandle ();
endfunction 
     virtual protected function integer newXactSpecificHandle ();
endfunction 
     virtual protected function newTypedOutXact ();
endfunction 
     virtual task start_xactor ();
endtask 
     virtual task stop_xactor ();
endtask 
     virtual task reset_xactor ();
endtask 
     virtual task idleToBusyCheck ();
endtask 
     virtual task busyToIdleCheck ();
endtask 
     virtual protected task no_notify_wait_if_stopped_or_empty_t ();
endtask 
     virtual task change_xactor_config ();
endtask 
     virtual task get_xactor_config_t ();
endtask 
     virtual protected task mapXactorConfiguration ();
endtask 
     virtual protected task manageChan ();
endtask 
     virtual protected task manageIdleBusyChan ();
endtask 
     virtual protected task catchBufferEvent ();
endtask 
     virtual protected task catchOutputTransaction ();
endtask 
     virtual protected task catchOutInTransaction ();
endtask 
     virtual protected task catchInitiation ();
endtask 
     virtual protected task catchCompletion ();
endtask 
     virtual protected task catchMsgTrigger ();
endtask 
     virtual protected task mapStaticConfiguration ();
endtask 
     virtual protected task mapDynamicConfiguration ();
endtask 
     virtual protected task loadStaticConfiguration ();
endtask 
     virtual protected task loadDynamicConfiguration ();
endtask 
     virtual protected function integer isValidCfgType ();
endfunction 
     virtual protected function integer isValidXactType ();
endfunction 
     virtual protected function integer isValidChan ();
endfunction 
     virtual function getXact_t ();
endfunction 
     virtual task finishXact_t ();
endtask 
     virtual task garbageCollectWpXact ();
endtask 
     virtual task sneakXact ();
endtask 
     virtual task syncCmdStream ();
endtask 
     virtual task syncChanCmdStream ();
endtask 
     virtual protected task doPostChanGet ();
endtask 
     virtual protected task doPreChanPut ();
endtask 
     virtual protected task doBufferCb ();
endtask 
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected task mapToTransaction ();
endtask 
     protected task startCommand ();
endtask 
     protected task endCommand ();
endtask 
     protected task clearXacts ();
endtask 
     protected task setXact ();
endtask 
     protected function getXact ();
endfunction 
     protected function integer getCmdHandle ();
endfunction 
     virtual protected task setMaxActiveChanMgr ();
endtask 
 endclass 

class dw_vip_amba_address_range  ;
     integer  m_nSlvIdx ;
     bit [64-1:0] m_bvStartAddr ;
     bit [64-1:0] m_bvEndAddr ;
     task new ();
endtask 
     function integer inRange ();
endfunction 
     function integer isOverlap ();
endfunction 
     function integer isMatch ();
endfunction 
     function integer getAddrWidth ();
endfunction 
     function string getSlvName ();
endfunction 
     function string getStrDesc ();
endfunction 
 endclass 

class dw_vip_amba_configuration  extends dw_vip_data ;
     typedef enum{
          HADDR_WIDTH_32=32,
          HADDR_WIDTH_64=64
     } haddr_width_enum;
     typedef enum{
          HDATA_WIDTH_8=8,
          HDATA_WIDTH_16=16,
          HDATA_WIDTH_32=32,
          HDATA_WIDTH_64=64,
          HDATA_WIDTH_128=128,
          HDATA_WIDTH_256=256,
          HDATA_WIDTH_512=512,
          HDATA_WIDTH_1024=1024
     } hdata_width_enum;
     typedef enum{
          PADDR_WIDTH_8=8,
          PADDR_WIDTH_16=16,
          PADDR_WIDTH_32=32
     } paddr_width_enum;
     typedef enum{
          PDATA_WIDTH_8=8,
          PDATA_WIDTH_16=16,
          PDATA_WIDTH_32=32
     } pdata_width_enum;
     typedef enum{
          PENABLE_EDGE=0,
          PCLK_EDGE=1
     } pwdata_enable_edge_enum;
     typedef enum{
          REBUILD_BURST_TYPE_SINGLE=0,
          REBUILD_BURST_TYPE_INCR=1
     } rebuild_burst_type_enum;
     typedef enum{
          PATTERN_ZERO=0,
          PATTERN_ONE=1,
          PATTERN_A5=2,
          PATTERN_5A=3,
          PATTERN_WALK0=4,
          PATTERN_WALK1=5,
          PATTERN_INCR=6,
          PATTERN_DECR=7,
          PATTERN_RANDOM=9,
          PATTERN_X=8
     } memory_default_pattern_enum;
     typedef enum{
          DATA_PATTERN_X=8,
          DATA_PATTERN_NONE=10
     } inactive_data_pattern_enum;
     typedef enum{
          ADDR_PATTERN_ZERO=0,
          ADDR_PATTERN_NONE=10
     } inactive_addr_pattern_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     task new ();
endtask 
     virtual function string getClassName ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual protected task copy_data ();
endtask 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
 endclass 

class dw_vip_ahb_master_configuration  extends dw_vip_amba_configuration ;
     static vmm_log  m_oSharedLog ;
     dw_vip_ahb_system_configuration  m_oSystemCfg ;
     rand integer  m_nMaxRetries ;
     rand VmtBooleanEnum  m_enDriveZBeforeGrant ;
     rand VmtBooleanEnum  m_enRetryAfterError ;
     rand VmtBooleanEnum  m_enBusyIgnoreWaits ;
     rand integer  m_nSetEbtCycleCount ;
     rand integer  m_nSetEbtNumTimes ;
     rand integer  m_nSetEbtTimeOutCycle ;
     rand VmtBooleanEnum  m_nClearEbt ;
     rand integer  m_nGrantAfterEbtCycleCount ;
     rand rebuild_burst_type_enum  m_enRebuildBurstType ;
     rand VmtBooleanEnum  m_enLoadBusDataForErrorResp ;
     inactive_data_pattern_enum  m_enInactiveDataPattern ;
     inactive_addr_pattern_enum  m_enInactiveAddrPattern ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual protected task copy_data ();
endtask 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit is_valid ();
endfunction 
 endclass 

class dw_vip_ahb_slave_configuration  extends dw_vip_amba_configuration ;
     static vmm_log  m_oSharedLog ;
     dw_vip_ahb_system_configuration  m_oSystemCfg ;
     VmtBooleanEnum  m_enReactiveResponse ;
     rand VmtBooleanEnum  m_enManualSplit ;
     rand integer  m_nHsplitDelays ;
     integer  m_nMaxDelay ;
     rand memory_default_pattern_enum  m_enDefaultMemPattern ;
     rand VmtBooleanEnum  m_enZpatternOutput ;
     rand VmtBooleanEnum  m_enMultiSplitCounter ;
     rand VmtBooleanEnum  m_enPopAtRead ;
     rand VmtBooleanEnum  m_enPushAtWrite ;
     rand VmtBooleanEnum  m_enNotSelectedHreadyResp ;
     VmtBooleanEnum  m_enRandomResponse ;
     inactive_data_pattern_enum  m_enInactiveDataPattern ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual protected task copy_data ();
endtask 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit is_valid ();
endfunction 
 endclass 

class dw_vip_ahb_system_configuration  extends dw_vip_amba_configuration ;
     integer  m_nNumMasters ;
     integer  m_nNumSlaves ;
     VmtBooleanEnum  m_enUseDefaultMemmap ;
     static vmm_log  m_oSharedLog ;
     string  inst ;
     rand VmtBooleanEnum  m_enAhbLite ;
     rand haddr_width_enum  m_enHaddrWidth ;
     rand hdata_width_enum  m_enHdataWidth ;
     rand VmtBooleanEnum  m_enLittleEndian ;
     rand integer  m_nDefaultMaster ;
     rand dw_vip_ahb_master_configuration  m_ovMasterCfgs [*] ;
     rand dw_vip_ahb_slave_configuration  m_ovSlaveCfgs [*] ;
     rand integer  m_nWatchDogTimeout ;
     rand VmtBooleanEnum  m_enVerbose ;
     rand integer  m_nDummyMaster ;
     rand VmtBooleanEnum  m_enCheckProtocol ;
     rand VmtBooleanEnum  m_envSplitCapable [*] ;
     rand integer  m_nDefaultSlave ;
     rand VmtBooleanEnum  m_enWaitForReset ;
     rand VmtBooleanEnum  m_enOrHsplit ;
     rand VmtBooleanEnum  m_enEnforceCompliant ;
     VmtBooleanEnum  m_enAhbArm11 ;
     rand integer  m_nIncrEarlyTerm ;
     dw_vip_amba_address_range  m_ovRanges ;
     bit [15:0] m_bvMasterPresent ;
     bit [15:0] m_bvSlavePresent ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     virtual function integer getNumMasters ();
endfunction 
     virtual function integer getNumSlaves ();
endfunction 
     virtual function void getUseDefaultMemmap ();
endfunction 
     virtual task clear ();
endtask 
     virtual task clearMasterCfgs ();
endtask 
     virtual task clearSlaveCfgs ();
endtask 
     virtual function getMasterCfg ();
endfunction 
     virtual function getSlaveCfg ();
endfunction 
     virtual task addRange ();
endtask 
     virtual function void getRange ();
endfunction 
     virtual task clearRanges ();
endtask 
     virtual function integer getRangeCnt ();
endfunction 
     virtual function string getRangeDesc ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual protected task copy_data ();
endtask 
     function string psdisplaysysonly ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit is_valid ();
endfunction 
     virtual task setMasterPresent ();
endtask 
     virtual task setSlavePresent ();
endtask 
     virtual task setNumMasters ();
endtask 
     virtual task setNumSlaves ();
endtask 
     virtual task setUseDefaultMemmap ();
endtask 
     virtual function bit getMasterPresent ();
endfunction 
     virtual function bit getSlavePresent ();
endfunction 
 endclass 

class VmtCommandDispatch  ;
     static integer  m_id ;
     integer  m_dispatchLimit ;
     integer  m_concurrent ;
     integer  m_blockDispatch ;
     event  m_restartDispatch ;
     integer  m_disableStrongDriveScheduled ;
     VmtCommandManager  m_commandManager ;
     task new ();
endtask 
     local task dispatch ();
endtask 
 endclass 

class VmtBlockStreamCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_timeOut ;
     VmtIntegerArg  m_status ;
     VmtCommandManager  m_commandManager ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getStatus ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtSyncStreamCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_timeOut ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getStatus ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtDeleteHandleCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtSetConfigParamCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_parameter ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function string printCommandArgValue ();
endfunction 
 endclass 

class VmtGetConfigParamCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_parameter ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getValue ();
endfunction 
     function integer getDescribed ();
endfunction 
     function string printCommandArgValue ();
endfunction 
 endclass 

class VmtSetPortCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_portId ;
     VmtBitVectorArgVMT_MAX_PORT_SIZE  m_value ;
     VmtIntegerArg  m_numDelayClocks ;
     VmtIntegerArg  m_numDriveClocks ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtGetPortCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_portId ;
     VmtBitVectorArgVMT_MAX_PORT_SIZE  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function bit getValue ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtStartStreamCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_newStreamId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getNewStreamId ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtNewStreamCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_newStreamId ;
     VmtIntegerArg  m_channel ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getNewStreamId ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtEndStreamCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtNopCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtCommandManager  m_commandManager ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     task setCommandManager ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtGetVersionCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtStringArg  m_version ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function string getVersion ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetRegisterCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_registerId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtGetRegisterCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_registerId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function bit getValue ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtResetModelCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtBitVectorArg16  m_resetType ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class VmtOpenLogCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_logType ;
     VmtStringArg  m_filename ;
     VmtStringArg  m_mode ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtCloseLogCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_logType ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtEnableLogCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_logType ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtDisableLogCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_logType ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class AhbBusConfig  ;
     integer  dataBusWidth ;
     integer  addrBusWidth ;
     integer  defaultMaster ;
     bit [15:0] masterPresent ;
     bit [15:0] slavePresent ;
     integer  incrEBT ;
 endclass 

class AhbBusOutput  ;
     bit [15:0] hgrant ;
     bit  hready ;
     bit [2-1:0] hresp ;
     bit [1024-1:0] hrdata ;
     bit [15:0] hsel ;
     bit [64-1:0] haddr ;
     bit [3-1:0] hburst ;
     bit [3-1:0] hsize ;
     bit [2-1:0] htrans ;
     bit [4-1:0] hprot ;
     bit  hwrite ;
     bit [1024-1:0] hwdata ;
     bit [4-1:0] hmaster ;
     bit [4-1:0] hmaster_data ;
     bit  hmastlock ;
 endclass 

class AhbBusInput  ;
     bit [(64-1):0] haddr [16] ;
     bit [(3-1):0] hburst [16] ;
     bit [(3-1):0] hsize [16] ;
     bit [(2-1):0] htrans [16] ;
     bit [(16-1):0] hwrite ;
     bit [(4-1):0] hprot [16] ;
     bit [(16-1):0] hbusreq ;
     bit [(16-1):0] hlock ;
     bit [(1024-1):0] hwdata [16] ;
     bit [(16-1):0] hsplit [16] ;
     bit [(1024-1):0] hrdata [16] ;
     bit [(2-1):0] hresp [16] ;
     bit [(16-1):0] hready_resp ;
     bit  hready_resp_s0 ;
     AhbBusOutput  m_sysbus ;
     task new ();
endtask 
 endclass 

class AhbBusMasterPortConnected  ;
     integer  haddr_mConnected ;
     integer  hburst_mConnected ;
     integer  hbusreq_mConnected ;
     integer  hlock_mConnected ;
     integer  hsize_mConnected ;
     integer  htrans_mConnected ;
     integer  hwdata_mConnected ;
     integer  hwrite_mConnected ;
     integer  hprot_mConnected ;
     integer  hgrant_mConnected ;
 endclass 

class AhbBusSlavePortConnected  ;
     integer  hsplit_sConnected ;
     integer  hrdata_sConnected ;
     integer  hresp_sConnected ;
     integer  hready_resp_sConnected ;
     integer  hsel_sConnected ;
 endclass 

class AhbBusPortConnected  ;
     integer  hclkConnected ;
     integer  hresetnConnected ;
     AhbBusMasterPortConnected  masterConnected [16] ;
     integer  hgrant_m0Connected ;
     integer  hreadyConnected ;
     integer  hrespConnected ;
     integer  hrdataConnected ;
     integer  hsel_s0Connected ;
     AhbBusSlavePortConnected  slaveConnected [16] ;
     integer  haddrConnected ;
     integer  hburstConnected ;
     integer  hsizeConnected ;
     integer  htransConnected ;
     integer  hprotConnected ;
     integer  hwriteConnected ;
     integer  hwdataConnected ;
     integer  hmasterConnected ;
     integer  hmaster_dataConnected ;
     integer  hmastlockConnected ;
     integer  m_missing_connection ;
     integer  m_incorrect_width ;
     task new ();
endtask 
 endclass 

class AhbBusDelayGrant  ;
     integer  delayGrantNumClocks ;
     bit  startDelayCount ;
     integer  delayGrantNumClocksCounter ;
 endclass 

class AhbBusArbiter  extends VmtModel ;
     bit  m_vmtLog_hgrant_m0 ;
     VmtSPDrive  m_vmtSPDrive_hgrant_m0 ;
     bit  m_vmtLog_hready ;
     VmtSPDrive  m_vmtSPDrive_hready ;
     bit [(2-1):0] m_vmtLog_hresp ;
     VmtSPDrive  m_vmtSPDrive_hresp ;
     bit [(1024-1):0] m_vmtLog_hrdata ;
     VmtSPDrive  m_vmtSPDrive_hrdata ;
     bit  m_vmtLog_hsel_s0 ;
     VmtSPDrive  m_vmtSPDrive_hsel_s0 ;
     bit [(64-1):0] m_vmtLog_haddr ;
     VmtSPDrive  m_vmtSPDrive_haddr ;
     bit [(3-1):0] m_vmtLog_hburst ;
     VmtSPDrive  m_vmtSPDrive_hburst ;
     bit [(3-1):0] m_vmtLog_hsize ;
     VmtSPDrive  m_vmtSPDrive_hsize ;
     bit [(2-1):0] m_vmtLog_htrans ;
     VmtSPDrive  m_vmtSPDrive_htrans ;
     bit [(4-1):0] m_vmtLog_hprot ;
     VmtSPDrive  m_vmtSPDrive_hprot ;
     bit  m_vmtLog_hwrite ;
     VmtSPDrive  m_vmtSPDrive_hwrite ;
     bit [(1024-1):0] m_vmtLog_hwdata ;
     VmtSPDrive  m_vmtSPDrive_hwdata ;
     bit [(4-1):0] m_vmtLog_hmaster ;
     VmtSPDrive  m_vmtSPDrive_hmaster ;
     bit [(4-1):0] m_vmtLog_hmaster_data ;
     VmtSPDrive  m_vmtSPDrive_hmaster_data ;
     bit  m_vmtLog_hmastlock ;
     VmtSPDrive  m_vmtSPDrive_hmastlock ;
     AhbBusConfig  m_cBusConfig ;
     AhbBusInput  m_inputVars ;
     AhbBusOutput  m_outputVars ;
     bit [15:0] m_dataPhaseSlaveToMasterControl ;
     event  m_eReset ;
     event  m_eSyncSample ;
     event  m_burstEBT ;
     event  m_incrEBT ;
     AhbBusPortConnected  m_cntedPort ;
     AhbBusDelayGrant  m_delayGrant [16] ;
     integer  m_bResetPosedge ;
     bit [15:0] m_ebtGrant ;
     event  m_ePortCheckedOkay ;
     task new ();
endtask 
     protected function bit OneHot16ToBit4 ();
endfunction 
     protected task logPorts ();
endtask 
     protected task logVersions ();
endtask 
     protected function integer hasCSupport ();
endfunction 
     protected task drive_reset ();
endtask 
     protected task driveSelect ();
endtask 
     protected task execArbiter ();
endtask 
     virtual protected function integer earlyBurstTermCheck ();
endfunction 
     virtual protected function integer wasMasterEBTLastCycle ();
endfunction 
     protected function integer getNumOfGrants ();
endfunction 
     protected task internalInitializeArbiter ();
endtask 
     function string getName ();
endfunction 
     function string getSuiteName ();
endfunction 
     function string getType ();
endfunction 
     function getModel ();
endfunction 
     virtual task checkPortConnect ();
endtask 
 endclass 

class AhbBus  extends AhbBusArbiter ;
     static integer  AHBBUS_MSGID_GRANT_CHANGE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_HMASTER_CHANGE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MASTER_SPLIT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MASTER_SPLIT_RESUME_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_CANT_SET_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_DEFAULT_SLAVE_ACCESS_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INACTIVE_MASTER_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_SLAVE_ID_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_DEFAULT_MASTER_NOT_ACTIVE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_MASTER_PRESENT_VALUE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_SLAVE_PRESENT_VALUE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_INCR_TERM_VALUE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_SYSTEM_MEM_OVERLAP_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_EBT_COUNT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_EBT_NUM_TIMES_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_EBT_TIMEOUT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MEMCONFIG_AFTER_START_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MISSING_CONNECTION_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INCORRECT_WIDTH_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_CONFIG_VALUE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_UNKNOWN_CONFIG_TYPE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_START_ADDR_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_NUM_WORDS_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_EBT_TIMEOUT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_EBT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_EBT_ON_INCR_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_END_ADDR_OUT_BOUND_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_DEFAULT_SLAVE_ACCESSED_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_PORT_NOT_STABLE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_START_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_END_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MISSING_PORT_CONNECTION_NOTIFY_ID ;
     task new ();
endtask 
     task execSetConfigParam ();
endtask 
     task execGetConfigParam ();
endtask 
     task set_ebt ();
endtask 
     task clear_ebt ();
endtask 
     task configure_memmap ();
endtask 
     task set_delay_grant_after_ebt ();
endtask 
     task execSetEbt ();
endtask 
     task execClearEbt ();
endtask 
     task execConfigureMemmap ();
endtask 
     task execSetDelayGrantAftEbt ();
endtask 
     function string getSuiteLicVer ();
endfunction 
     task start_stream ();
endtask 
     task new_stream ();
endtask 
     task end_stream ();
endtask 
     task block_stream ();
endtask 
     task sync_stream ();
endtask 
     task set_config_param ();
endtask 
     task get_config_param ();
endtask 
     task set_port ();
endtask 
     task get_port ();
endtask 
     task get_version ();
endtask 
     task execGetVersion ();
endtask 
     task commandComplete ();
endtask 
     local task resetControl ();
endtask 
     local task internalClockGen ();
endtask 
     local task selectAddrPhaseMasterToSlave ();
endtask 
     local task selectDataPhaseSlaveToMaster ();
endtask 
     local task selectDataPhaseMasterToSlave ();
endtask 
     local task execMuxDecoder ();
endtask 
     local task decodingAddress ();
endtask 
     local task ebtMsgGen ();
endtask 
     local task defaultSlaveResponse ();
endtask 
     local task checkPortValue ();
endtask 
     protected function integer earlyBurstTermCheck ();
endfunction 
     protected function integer wasMasterEBTLastCycle ();
endfunction 
 endclass 

class dw_vip_ahb_bus_rvm  extends dw_vip_gasket_rvm ;
     static integer  AHBBUS_MSGID_GRANT_CHANGE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_HMASTER_CHANGE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MASTER_SPLIT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MASTER_SPLIT_RESUME_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_CANT_SET_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_DEFAULT_SLAVE_ACCESS_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INACTIVE_MASTER_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_SLAVE_ID_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_DEFAULT_MASTER_NOT_ACTIVE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_MASTER_PRESENT_VALUE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_SLAVE_PRESENT_VALUE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_INCR_TERM_VALUE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_SYSTEM_MEM_OVERLAP_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_EBT_COUNT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_EBT_NUM_TIMES_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_EBT_TIMEOUT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MEMCONFIG_AFTER_START_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MISSING_CONNECTION_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INCORRECT_WIDTH_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_CONFIG_VALUE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_UNKNOWN_CONFIG_TYPE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_START_ADDR_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_INVALID_NUM_WORDS_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_EBT_TIMEOUT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_EBT_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_EBT_ON_INCR_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_END_ADDR_OUT_BOUND_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_DEFAULT_SLAVE_ACCESSED_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_PORT_NOT_STABLE_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_START_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_END_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AHBBUS_MSGID_MISSING_PORT_CONNECTION_NOTIFY_ID ;
     task new ();
endtask 
     function getAhbBus ();
endfunction 
     virtual protected function newTypedCfg ();
endfunction 
     virtual protected function integer newXactSpecificHandle ();
endfunction 
     virtual protected function newTypedOutXact ();
endfunction 
     virtual protected task main_t ();
endtask 
     virtual task reset_xactor ();
endtask 
     virtual protected task mapStaticConfiguration ();
endtask 
     virtual protected task mapDynamicConfiguration ();
endtask 
     virtual protected task loadStaticConfiguration ();
endtask 
     virtual protected task loadDynamicConfiguration ();
endtask 
     virtual protected function integer isValidCfgType ();
endfunction 
     virtual protected function integer isValidXactType ();
endfunction 
     virtual protected function integer isValidChan ();
endfunction 
     virtual function getXact_t ();
endfunction 
     virtual task garbageCollectWpXact ();
endtask 
     virtual task sneakXact ();
endtask 
     virtual task syncCmdStream ();
endtask 
     virtual protected task doPostChanGet ();
endtask 
     virtual protected task doPreChanPut ();
endtask 
     virtual protected task doBufferCb ();
endtask 
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected task mapToTransaction ();
endtask 
     virtual protected task setMaxActiveChanMgr ();
endtask 
     protected task catchBvMsgTrigger ();
endtask 
     protected task catchBvMsg ();
endtask 
 endclass 


endpackage
