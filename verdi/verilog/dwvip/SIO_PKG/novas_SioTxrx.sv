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

package SioTxrx_rvm;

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
typedef class dw_vip_sio_configuration ;
typedef class dw_vip_sio_transaction_send_exception ;
typedef class dw_vip_sio_transaction_send_exception_list ;
typedef class dw_vip_sio_transaction ;
typedef class dw_vip_sio_transaction_channel ;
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
typedef class VmtMemRandomPattern ;
typedef class VmtMem ;
typedef class SioTxrxIdleCommand ;
typedef class SioTxrxXmtCharCommand ;
typedef class SioTxrxXmtStringCommand ;
typedef class SioTxrxGetFifoNumCharsCommand ;
typedef class SioTxrxClearFifoCommand ;
typedef class SioTxrxPopFifoCharCommand ;
typedef class SioTxrxPopFifoCharExpectCommand ;
typedef class SioTxrxPopFifoStringCommand ;
typedef class SioTxrxPopFifoStringExpectCommand ;
typedef class SioTxrxNewBufferCommand ;
typedef class SioTxrxCopyBufferCommand ;
typedef class SioTxrxDeleteBufferCommand ;
typedef class SioTxrxSetBufferCharCommand ;
typedef class SioTxrxGetBufferCharCommand ;
typedef class SioTxrxSetBufferStringCommand ;
typedef class SioTxrxGetBufferStringCommand ;
typedef class SioTxrxInternal ;
typedef class SioTxrxFSM ;
typedef class SioTxrx ;
typedef class dw_vip_sio_txrx_rvm_callbacks ;
typedef class dw_vip_sio_txrx_rvm ;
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
     integer  m_disable_pre_notify_send_msg ;
     integer  m_disabledModel ;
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

class dw_vip_sio_configuration  extends dw_vip_data ;
     typedef enum{
          FIVE=5,
          SIX=6,
          SEVEN=7,
          EIGHT=8
     } char_width_enum;
     typedef enum{
          ONE_BIT=1,
          ONEHALF_BIT=2,
          TWO_BIT=3
     } stop_bit_enum;
     typedef enum{
          NO_PARITY,
          ODD_PARITY,
          EVEN_PARITY,
          MARK_PARITY,
          SPACE_PARITY
     } parity_bit_enum;
     typedef enum{
          NORMAL_MODE,
          IR_MODE
     } data_mode_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand char_width_enum  m_enCharWidth ;
     rand stop_bit_enum  m_enStopBit ;
     rand parity_bit_enum  m_enParityBit ;
     rand data_mode_enum  m_enDataMode ;
     rand integer  m_nBaudDivisor ;
     rand VmtBooleanEnum  m_enDriveBaudClockOut ;
     rand VmtBooleanEnum  m_enHWControlMode ;
     rand VmtBooleanEnum  m_enMonitorReset ;
     rand integer  m_nFifoSize ;
     rand integer  m_nFullTrigger ;
     rand integer  m_nEmptyTrigger ;
     rand VmtBooleanEnum  m_enDrainFifo ;
     task new ();
endtask 
     virtual function integer static_rand_mode ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function bit is_valid ();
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

class dw_vip_sio_transaction_send_exception  extends dw_vip_exception ;
     typedef enum{
          PARITY_ERROR,
          FRAMING_ERROR,
          BREAK_ERROR
     } error_type_enum;
     static vmm_log  m_oSharedLog ;
     dw_vip_sio_transaction  m_oXact ;
     dw_vip_sio_configuration  m_oConfig ;
     integer  m_nParityError_wt ;
     integer  m_nFramingError_wt ;
     integer  m_nBreakError_wt ;
     rand error_type_enum  m_enKind ;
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
     virtual task inject_error_into_xact ();
endtask 
     virtual function integer collision ();
endfunction 
 endclass 

class dw_vip_sio_transaction_send_exception_list  extends dw_vip_exception_list ;
     static vmm_log  m_oSharedLog ;
     task new ();
endtask 
     function getTransactionSendException ();
endfunction 
     function getTransactionSendFactory ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function allocate ();
endfunction 
 endclass 

class dw_vip_sio_transaction  extends dw_vip_data ;
     typedef enum{
          FIVE=5,
          SIX=6,
          SEVEN=7,
          EIGHT=8
     } char_width_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     char_width_enum  m_enCharWidth ;
     dw_vip_sio_transaction_send_exception_list  m_oExceptionList ;
     rand bit [16347:0] m_bvData ;
     rand integer  m_nNumChars ;
     rand integer  m_nNumIdleCycles ;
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
     virtual function bit is_valid ();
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
     task clear_unused_data_bits ();
endtask 
     task post_randomize ();
endtask 
 endclass 

class dw_vip_sio_transaction_channel  extends vmm_channel_class ;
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

class VmtMemRandomPattern  ;
     rand bit [1023:0] randGen ;
 endclass 

class VmtMem  ;
     VmtModel  m_model ;
     integer  m_dataWidth ;
     integer  m_bLittleEndian ;
     integer  m_defaultPattern ;
     bit [1023:0] m_defaultPatternBase ;
     integer  m_bMessages ;
     bit [7:0] m_words8 [*] ;
     bit [15:0] m_words16 [*] ;
     bit [31:0] m_words32 [*] ;
     bit [63:0] m_words64 [*] ;
     bit [127:0] m_words128 [*] ;
     bit [255:0] m_words256 [*] ;
     bit [511:0] m_words512 [*] ;
     bit [1023:0] m_words1024 [*] ;
     bit [7:0] m_masks8 [*] ;
     bit [15:0] m_masks16 [*] ;
     bit [31:0] m_masks32 [*] ;
     bit [63:0] m_masks64 [*] ;
     bit [127:0] m_masks128 [*] ;
     bit [255:0] m_masks256 [*] ;
     bit [511:0] m_masks512 [*] ;
     bit [1023:0] m_masks1024 [*] ;
     integer  m_addrShift ;
     integer  m_addrMask ;
     bit [1:0] m_fifoAtAddress [*] ;
     integer  m_fifoDepthAtAddress [*] ;
     integer  m_allMemFifo ;
     integer  m_allMemFifoDepth ;
     integer  m_allMemtriggerAtEmptyFull ;
     bit [1:0] m_allMemFifoFullEmpty ;
     VmtMemRandomPattern  rand_mem_pattern ;
     task new ();
endtask 
     function copy ();
endfunction 
     task start ();
endtask 
     task clear ();
endtask 
     function integer setDataWidth ();
endfunction 
     function integer setDefaultPatternWithBase ();
endfunction 
     function integer setDefaultPattern ();
endfunction 
     task setLittleEndian ();
endtask 
     task setMessages ();
endtask 
     function getModel ();
endfunction 
     function integer getDataWidth ();
endfunction 
     function integer getDefaultPattern ();
endfunction 
     function integer getLittleEndian ();
endfunction 
     function integer getMessages ();
endfunction 
     task readNoCheck ();
endtask 
     function integer read ();
endfunction 
     task writeNoCheck ();
endtask 
     function integer write ();
endfunction 
     function integer fill ();
endfunction 
     function integer fillWithBase ();
endfunction 
     function integer enableFifo ();
endfunction 
     function integer enableFifoAllMem ();
endfunction 
     function integer disableFifo ();
endfunction 
     function integer disableFifoAllMem ();
endfunction 
     function integer setFifoDepth ();
endfunction 
     function integer setFifoReadTriggerIndex ();
endfunction 
     function integer setFifoWriteTriggerIndex ();
endfunction 
     function integer resetFifoReadTriggerIndex ();
endfunction 
     function integer resetFifoWriteTriggerIndex ();
endfunction 
     function integer readFifo ();
endfunction 
     function integer writeFifo ();
endfunction 
     function integer pushFifo ();
endfunction 
     function integer popFifo ();
endfunction 
     function integer clearFifo ();
endfunction 
     task clearFifoAllMem ();
endtask 
     function integer getFifoNumLocations ();
endfunction 
     function integer checkFifoAllMemEnabled ();
endfunction 
     function integer IsFifoAtAddress ();
endfunction 
     local function integer numBitType ();
endfunction 
     local function integer firstBitType ();
endfunction 
     local function integer checkPatternAttrs ();
endfunction 
     local function integer checkDataWidth ();
endfunction 
     local function integer checkAlignment ();
endfunction 
     local task getAddrShiftMask ();
endtask 
     local task calcPattern ();
endtask 
     local task getSubwordOffset ();
endtask 
     local function bit getDataWidthMask ();
endfunction 
     local function bit getWord ();
endfunction 
     local function bit getMask ();
endfunction 
     local task setWord ();
endtask 
     local task setMask ();
endtask 
     local function integer isWritten ();
endfunction 
     local function integer isMasked ();
endfunction 
     local task deleteMask ();
endtask 
     local task checkReadTriggerIndex ();
endtask 
     local task checkWriteTriggerIndex ();
endtask 
     local task deleteFifoAllMem ();
endtask 
     local task checkLocationIfAllMemEnabled ();
endtask 
 endclass 

class SioTxrxIdleCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_num_cycles ;
     bit  m_IsADefaultInstance ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function bit IsADefaultInstance ();
endfunction 
     task SetIsACustomerCall ();
endtask 
 endclass 

class SioTxrxXmtCharCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitVectorArg8  m_char_data ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class SioTxrxXmtStringCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_num_chars ;
     VmtIntegerArg  m_buffer_idx ;
     VmtIntegerArg  m_buffer_handle ;
     VmtMem  m_input_buffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class SioTxrxGetFifoNumCharsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_num_chars ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class SioTxrxClearFifoCommand  extends VmtCmd ;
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

class SioTxrxPopFifoCharCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitVectorArg8  m_char_data ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class SioTxrxPopFifoCharExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitVectorArg8  m_exp_data ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class SioTxrxPopFifoStringCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_num_chars ;
     VmtBitVectorArg512  m_str_data ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class SioTxrxPopFifoStringExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_num_chars ;
     VmtIntegerArg  m_buffer_idx ;
     VmtIntegerArg  m_buffer_handle ;
     VmtMem  m_input_buffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class SioTxrxNewBufferCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_pattern ;
     VmtBitVectorArg8  m_initial_value ;
     VmtIntegerArg  m_buffer_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class SioTxrxCopyBufferCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_orig_buffer_handle ;
     VmtIntegerArg  m_new_buffer_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class SioTxrxDeleteBufferCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_buffer_handle ;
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

class SioTxrxSetBufferCharCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_buffer_handle ;
     VmtIntegerArg  m_char_num ;
     VmtBitVectorArg8  m_char_data ;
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

class SioTxrxGetBufferCharCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_buffer_handle ;
     VmtIntegerArg  m_char_num ;
     VmtBitVectorArg8  m_char_data ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class SioTxrxSetBufferStringCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_buffer_handle ;
     VmtIntegerArg  m_num_chars ;
     VmtIntegerArg  m_buffer_idx ;
     VmtBitVectorArg512  m_str_data ;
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

class SioTxrxGetBufferStringCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_buffer_handle ;
     VmtIntegerArg  m_num_chars ;
     VmtIntegerArg  m_buffer_idx ;
     VmtBitVectorArg512  m_str_data ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class SioTxrxInternal  extends VmtModel ;
     SioTxrxIdleCommand  idleCommand ;
     VmtMem  m_fifoQueue ;
     bit  m_vmtLog_gpo0 ;
     VmtSPDrive  m_vmtSPDrive_gpo0 ;
     bit  m_vmtLog_gpo1 ;
     VmtSPDrive  m_vmtSPDrive_gpo1 ;
     bit  m_vmtLog_gpo2 ;
     VmtSPDrive  m_vmtSPDrive_gpo2 ;
     bit  m_vmtLog_gpo3 ;
     VmtSPDrive  m_vmtSPDrive_gpo3 ;
     bit  m_vmtLog_gpo4 ;
     VmtSPDrive  m_vmtSPDrive_gpo4 ;
     bit  m_vmtLog_sout ;
     VmtSPDrive  m_vmtSPDrive_sout ;
     bit  m_vmtLog_rts_n ;
     VmtSPDrive  m_vmtSPDrive_rts_n ;
     static integer  SIOTXRX_MSGID_SET_CONFIG_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_UNKNOWN_PARAMID_SET_CONFIG_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_CONFIG_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_UNKNOWN_PARAMID_GET_CONFIG_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_SIZE_PARAM_SET_FULL_TRIGGER_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_CMD_AFTER_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_ERR_PARAM_NOT_ORED_WITH_ENABLE_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_DISABLE_ERR_INJ_RESET_TO_DEFAULT_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_ENABLE_ERR_INJ_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_DISABLE_ERR_INJ_KEEP_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_ENABLE_ERR_INJ_ONEXFR_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_ENABLE_ERR_INJ_ONEXFR_KEEP_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_ERR_INJ_REQUEST_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_RCV_STATE_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_PARITY_ERROR_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FRAMING_ERROR_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_OVERRUN_ERROR_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_FULL_TRIGGER_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_EMPTY_TRIGGER_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_NTH_CHAR_TRIGGER_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_RDATA_MISMATCH_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_HANDLE_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_VALUE_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_VALUE_DEFAULT_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_CMD_BEFORE_RESET_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_IDLE_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_IDLE_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_CHAR_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_CHAR_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_STRING_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_STRING_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_TIMEOUT_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_EXPECT_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_EXPECT_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_TIMEOUT_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_EXPECT_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_EXPECT_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_DEFAULT_CHAR_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_DEFAULT_CHAR_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_SET_CONFIG_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_CONFIG_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_IDLE_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_CHAR_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_STRING_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_FIFO_NUM_CHARS_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_CLEAR_FIFO_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_EXPECT_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_EXPECT_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_NEW_BUFFER_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_COPY_BUFFER_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_DELETE_BUFFER_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_SET_BUFFER_CHAR_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_BUFFER_CHAR_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_SET_BUFFER_STRING_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_BUFFER_STRING_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_BREAK_CONDITION_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_RCV_BEFORE_RESET_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_DEFAULT_CHAR_CONFIG_IN_IRDA_NOTIFY_ID ;
     bit  m_bBaudClk ;
     integer  m_iDivisorP ;
     integer  m_iBaudClkPinEnabledP ;
     integer  m_iCharWidthP ;
     bit [7:0] m_bMask ;
     integer  m_iNumStopBitsP ;
     integer  m_iParityP ;
     integer  m_iSir10P ;
     integer  m_iFifoSizeP ;
     integer  m_iFifoEmptyIdx ;
     integer  m_iFifoFullIdx ;
     integer  m_iFifoNthTriggerP [*] ;
     integer  m_iFifoFullTriggerP ;
     integer  m_iFifoEmptyTriggerP ;
     integer  m_iTimeoutP ;
     integer  m_iHwFlowCntlP ;
     integer  m_iParityErrorP ;
     integer  m_iFramingErrorP ;
     integer  m_iBreakCondP ;
     integer  m_bSetErrorInjection ;
     integer  m_bEraseAllParameters ;
     integer  m_nFlushType ;
     bit  m_bResetInProgress ;
     event  m_evProtocolReset ;
     event  m_evResetDone ;
     event  m_evResetStarted ;
     event  m_evBaudClk ;
     event  m_evDivisor ;
     event  m_evRcvSMAdvance ;
     event  m_evCurrRcvStateAdvance ;
     event  m_evTransmitSMAdvance ;
     event  m_evCurrTransmitStateAdvance ;
     VmtMem  m_aBuffer [*] ;
     integer  m_iNumChars [*] ;
     integer  m_iBufferHandle ;
     bit [7:0] m_bRcvChar ;
     bit [7:0] m_bSentChar ;
     bit [16:0] m_bTfsmFlags ;
     integer  m_queueId ;
     bit [15:0] m_portConnected ;
     task new ();
endtask 
     function string getType ();
endfunction 
     function string getName ();
endfunction 
     function string getSuiteName ();
endfunction 
     local task ResetControl ();
endtask 
     local task GenerateBaudClock ();
endtask 
     virtual local task ReceiveStateMachine ();
endtask 
     virtual local task TransmitStateMachine ();
endtask 
     local task internalClockGen ();
endtask 
     local task CommandDispatch ();
endtask 
     protected function bit TxFramingErrorPrev ();
endfunction 
     protected function bit TxBreakIntPrev ();
endfunction 
     local task TxResetPrevStateInfo ();
endtask 
     local task TxSetDefaultCharAfterFEXferInfo ();
endtask 
     task commandComplete ();
endtask 
     task execIdle ();
endtask 
     task execXmtChar ();
endtask 
     task execXmtString ();
endtask 
     task execGetFifoNumChars ();
endtask 
     task execClearFifo ();
endtask 
     task execPopFifoChar ();
endtask 
     task execPopFifoCharExpect ();
endtask 
     task execPopFifoString ();
endtask 
     task execPopFifoStringExpect ();
endtask 
     task execNewBuffer ();
endtask 
     task execCopyBuffer ();
endtask 
     task execDeleteBuffer ();
endtask 
     task execSetBufferChar ();
endtask 
     task execGetBufferChar ();
endtask 
     task execSetBufferString ();
endtask 
     task execGetBufferString ();
endtask 
     local function string getParamStr ();
endfunction 
     task execSetConfigParam ();
endtask 
     task execGetConfigParam ();
endtask 
     protected function integer pushFifo ();
endfunction 
     protected function integer popFifo ();
endfunction 
     protected function integer addBuffer ();
endfunction 
     function getBufferCopy ();
endfunction 
     local task ResetAllErroInjectionParameters ();
endtask 
     local task XferEndCheckForErrorInjection ();
endtask 
     protected task logPorts ();
endtask 
     protected task logVersions ();
endtask 
     local task portConnectivityCheck ();
endtask 
     function integer supportedResetTypes ();
endfunction 
     protected task resetModelConfiguration ();
endtask 
     protected task resetModelSpecific ();
endtask 
 endclass 

class SioTxrxFSM  extends SioTxrxInternal ;
     bit  m_sampled_parity ;
     integer  m_iIdleCounter ;
     integer  m_bRecoverFromBreak ;
     integer  m_parity_error ;
     integer  m_possibleParityError ;
     event  m_evBreakInProgress ;
     task new ();
endtask 
     local task ReceiveStateMachine ();
endtask 
     local task TransmitStateMachine ();
endtask 
     local task RxIdleState ();
endtask 
     local task RxStartState ();
endtask 
     local task RxDataState ();
endtask 
     local task RxParityState ();
endtask 
     local task RxStop1State ();
endtask 
     local function bit RxStartBit ();
endfunction 
     local function bit RxNewBit ();
endfunction 
     local function bit RxParityEnable ();
endfunction 
     local function bit RxNewChar ();
endfunction 
     local function bit RxSampleTime ();
endfunction 
     local task TxIdleState ();
endtask 
     local task TxStartState ();
endtask 
     local task TxDataState ();
endtask 
     local task TxParityState ();
endtask 
     local task TxStop1State ();
endtask 
     local task TxStop2State ();
endtask 
     local task TxBrIntState ();
endtask 
     local task TxDriveSout ();
endtask 
     local task TxUpdateCurrStateInfo ();
endtask 
     local task TxUpdatePrevStateInfo ();
endtask 
     local function integer TxDetermineEnterState ();
endfunction 
     local function bit TxNewBit ();
endfunction 
     local function bit TxParityEnable ();
endfunction 
     local function bit TxNewChar ();
endfunction 
     local function bit TxTwoStops ();
endfunction 
     local function bit TxTotalBitCount ();
endfunction 
     local function integer TxTotalNumBits ();
endfunction 
     local function bit TxCtsActiveCurr ();
endfunction 
     local function bit TxCtsActivePrev ();
endfunction 
     local function bit TxBreakIntCurr ();
endfunction 
     local function bit TxBreakIntIdleCnt ();
endfunction 
     local function bit TxDefaultCharAfterFEXfer ();
endfunction 
 endclass 

class SioTxrx  extends SioTxrxFSM ;
     task new ();
endtask 
     function string getType ();
endfunction 
     function string getName ();
endfunction 
     function string getSuiteName ();
endfunction 
     task xmt_idle ();
endtask 
     task xmt_char ();
endtask 
     task xmt_string ();
endtask 
     task get_fifo_num_chars ();
endtask 
     task clear_fifo ();
endtask 
     task pop_fifo_char ();
endtask 
     task pop_fifo_char_expect ();
endtask 
     task pop_fifo_string ();
endtask 
     task pop_fifo_string_expect ();
endtask 
     task new_buffer ();
endtask 
     task copy_buffer ();
endtask 
     task delete_buffer ();
endtask 
     task set_buffer_char ();
endtask 
     task get_buffer_char ();
endtask 
     task set_buffer_string ();
endtask 
     task get_buffer_string ();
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
     task new_stream ();
endtask 
     task end_stream ();
endtask 
     task get_version ();
endtask 
     task execGetVersion ();
endtask 
     task reset_model ();
endtask 
 endclass 

class dw_vip_sio_txrx_rvm_callbacks  extends vmm_xactor_callbacks ;
     virtual task post_transaction_input_channel_get ();
endtask 
     virtual task pre_transaction_output_channel_put ();
endtask 
     virtual task transaction_input_channel_cov ();
endtask 
     virtual task transaction_output_channel_cov ();
endtask 
 endclass 

class dw_vip_sio_txrx_rvm  extends dw_vip_gasket_rvm ;
     dw_vip_sio_transaction_channel  m_oTransactionInputChan ;
     dw_vip_sio_transaction_channel  m_oTransactionOutputChan ;
     dw_vip_sio_transaction  m_oTransactionOutputFactory ;
     dw_vip_sio_transaction_send_exception_list  m_oTransactionSendExceptionListFactory ;
     VmtBooleanEnum  m_enDrainFifo ;
     integer  m_nWpXmtStringStart ;
     integer  m_nWpXmtStringEnd ;
     integer  m_nWpXmtIdleStart ;
     integer  m_nWpXmtIdleEnd ;
     static integer  SIOTXRX_MSGID_SET_CONFIG_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_UNKNOWN_PARAMID_SET_CONFIG_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_CONFIG_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_UNKNOWN_PARAMID_GET_CONFIG_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_SIZE_PARAM_SET_FULL_TRIGGER_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_CMD_AFTER_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_ERR_PARAM_NOT_ORED_WITH_ENABLE_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_DISABLE_ERR_INJ_RESET_TO_DEFAULT_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_ENABLE_ERR_INJ_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_DISABLE_ERR_INJ_KEEP_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_ENABLE_ERR_INJ_ONEXFR_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_ENABLE_ERR_INJ_ONEXFR_KEEP_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_ERR_INJ_REQUEST_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_PARAM_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_RCV_STATE_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_PARITY_ERROR_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FRAMING_ERROR_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_OVERRUN_ERROR_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_FULL_TRIGGER_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_EMPTY_TRIGGER_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_FIFO_NTH_CHAR_TRIGGER_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_RDATA_MISMATCH_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_HANDLE_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_VALUE_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_INVALID_VALUE_DEFAULT_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_CMD_BEFORE_RESET_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_IDLE_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_IDLE_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_CHAR_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_CHAR_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_STRING_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_STRING_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_TIMEOUT_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_EXPECT_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_EXPECT_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_TIMEOUT_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_EXPECT_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_EXPECT_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_DEFAULT_CHAR_START_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_DEFAULT_CHAR_END_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_SET_CONFIG_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_CONFIG_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_IDLE_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_CHAR_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_XMT_STRING_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_FIFO_NUM_CHARS_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_CLEAR_FIFO_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_CHAR_EXPECT_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_POP_FIFO_STRING_EXPECT_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_NEW_BUFFER_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_COPY_BUFFER_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_DELETE_BUFFER_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_SET_BUFFER_CHAR_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_BUFFER_CHAR_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_SET_BUFFER_STRING_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_GET_BUFFER_STRING_CMD_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_BREAK_CONDITION_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_RCV_BEFORE_RESET_NOTIFY_ID ;
     static integer  SIOTXRX_MSGID_DEFAULT_CHAR_CONFIG_IN_IRDA_NOTIFY_ID ;
     task new ();
endtask 
     function getSioTxrx ();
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
     virtual protected task watchpointHandler ();
endtask 
     virtual protected task extractDataFromFifo ();
endtask 
     virtual task set_port ();
endtask 
     virtual task get_port ();
endtask 
     protected task post_transaction_input_channel_get ();
endtask 
     protected task pre_transaction_output_channel_put ();
endtask 
     virtual protected task doPostChanGet ();
endtask 
     virtual protected task doPreChanPut ();
endtask 
     virtual protected task doBufferCb ();
endtask 
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected function integer mapSioTransaction ();
endfunction 
     virtual protected task setMaxActiveChanMgr ();
endtask 
 endclass 

endpackage
