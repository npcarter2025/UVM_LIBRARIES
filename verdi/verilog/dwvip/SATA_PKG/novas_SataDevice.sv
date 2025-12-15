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

package SataDevice_rvm;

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
typedef class dw_vip_sata_configuration ;
typedef class dw_vip_sata_phy_transaction ;
typedef class dw_vip_sata_phy_transaction_channel ;
typedef class dw_vip_sata_link_transaction ;
typedef class dw_vip_sata_link_transaction_channel ;
typedef class dw_vip_sata_device_link_response_transaction ;
typedef class dw_vip_sata_device_link_response_transaction_channel ;
typedef class dw_vip_sata_transport_transaction ;
typedef class dw_vip_sata_transport_transaction_channel ;
typedef class dw_vip_sata_device_transport_transaction ;
typedef class dw_vip_sata_device_transport_transaction_channel ;
typedef class dw_vip_sata_device_transport_response_transaction ;
typedef class dw_vip_sata_device_transport_response_transaction_channel ;
typedef class dw_vip_sata_device_link_rx_exception ;
typedef class dw_vip_sata_device_link_tx_exception ;
typedef class dw_vip_sata_device_link_rx_exception_list ;
typedef class dw_vip_sata_device_link_tx_exception_list ;
task vmtRegisterCommonTransactionMessages ();
endtask 
typedef class VmtTransaction ;
typedef class VmtTransactionExpressionIdentifiers ;
typedef class VmtTransactionExpression ;
typedef class VeraListNodeVmtTransactionExpression ;
typedef class VeraListIterator_VmtTransactionExpression ;
typedef class VeraList_VmtTransactionExpression ;
typedef class VmtTransactionContainerItem ;
typedef class VmtTransactionContainer ;
typedef class VmtTransactionAttrInfo ;
typedef class VmtTransactionGenerator ;
typedef class VmtMemRandomPattern ;
typedef class VmtMem ;
typedef class VmtPayload ;
typedef class VmtRandomPayload ;
typedef class VmtFilePayload ;
typedef class VmtFifoPayload ;
typedef class VmtMemoryPayload ;
typedef class previousValues ;
typedef class VmtProtocolTransactionGenerator ;
typedef class VmtTransactionInfo ;
typedef class VmtTransactionMonitor ;
typedef class VmtMonitorTransactionPipe ;
typedef class VmtTransactionIntegerRange ;
typedef class VmtTransactionEnumeration ;
typedef class VeraListNodeVmtTransactionMonitor ;
typedef class VeraListIterator_VmtTransactionMonitor ;
typedef class VeraList_VmtTransactionMonitor ;
typedef class VmtTransactionSequenceMonitor ;
typedef class VmtCoveragePoint ;
typedef class VmtCPKeyword ;
typedef class VmtCoverageGroup ;
typedef class VeraListNodeVmtCoveragePoint ;
typedef class VeraListIterator_VmtCoveragePoint ;
typedef class VeraList_VmtCoveragePoint ;
function integer vmtDESEncryptStr ();
endfunction 
function integer vmtDESDecryptStr ();
endfunction 
function integer vmtSysTimeStr ();
endfunction 
typedef class VmtTransactionChoiceMonitor ;
typedef class VmtCoverageManager ;
typedef class VmtCoverageDataElement ;
typedef class VmtCoverageData ;
typedef class VeraListNodeVmtCoverageGroup ;
typedef class VeraListIterator_VmtCoverageGroup ;
typedef class VeraList_VmtCoverageGroup ;
typedef class VmtInsertBeginTransactionMarkerCommand ;
typedef class VmtInsertEndTransactionMarkerCommand ;
typedef class VmtInsertEndProtocolTransactionMarkerCommand ;
typedef class VmtInsertCreateNotificationMarkerCommand ;
typedef class VmtXactModel ;
typedef class VmtXactModelCallbacks ;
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
typedef class SataModel ;
typedef class SataDeviceModel ;
typedef class SataDeviceInternal ;
typedef class SataDevice ;
typedef class dw_vip_sata_device_rvm_callbacks ;
typedef class dw_vip_sata_device_rvm ;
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

class dw_vip_sata_configuration  extends dw_vip_data ;
     typedef enum{
          GEN1,
          GEN2,
          GEN3,
          SPEED_1_5GIGABIT,
          SPEED_3GIGABIT,
          SPEED_6GIGABIT
     } speed_enum;
     typedef enum{
          OOB_GEN1=1,
          OOB_GEN2=2,
          OOB_GEN3=4,
          OOB_FASTEST=0
     } oob_speed_enum;
     typedef enum{
          SECTORS_PER_BLOCK_1=1,
          SECTORS_PER_BLOCK_2=2,
          SECTORS_PER_BLOCK_4=4,
          SECTORS_PER_BLOCK_8=8,
          SECTORS_PER_BLOCK_16=16,
          SECTORS_PER_BLOCK_32=32,
          SECTORS_PER_BLOCK_64=64,
          SECTORS_PER_BLOCK_128=128
     } sectors_per_block_enum;
     typedef enum{
          SECTOR_SIZE_2=2,
          SECTOR_SIZE_4=4,
          SECTOR_SIZE_8=8,
          SECTOR_SIZE_16=16,
          SECTOR_SIZE_32=32,
          SECTOR_SIZE_64=64,
          SECTOR_SIZE_128=128,
          SECTOR_SIZE_256=256,
          SECTOR_SIZE_512=512
     } sector_size_enum;
     typedef enum{
          DEFAULT=0,
          CUSTOM=1
     } fislength_type_enum;
     typedef enum{
          CDB_12_BYTES=12,
          CDB_16_BYTES=16
     } cdb_byte_size_enum;
     typedef enum{
          ATA_MODE=100,
          ATAPI_MODE=101
     } operation_mode_enum;
     typedef enum{
          THREE_GHZ=1,
          SIX_GHZ=2
     } clock_speed_enum;
     typedef enum{
          SHORT_LENGTH=0,
          LONG_LENGTH=1
     } bist_fet_responder_pattern_length_enum;
     typedef enum{
          FORCE_NEGATIVE=1,
          FORCE_POSITIVE=0,
          SAME_AS_RCVD=2,
          OPP_OF_RCVD=3
     } bist_fet_responder_mode_parity_enum;
     typedef enum{
          LONG_LENGTH_CHECK_DISABLED=0,
          LONG_LENGTH_CHECK_ENABLED=1
     } bist_fet_initiator_mode_long_length_pattern_check_enum;
     typedef enum{
          SHORT_LENGTH_CHECK_DISABLED=0,
          SHORT_LENGTH_CHECK_ENABLED=1
     } bist_fet_initiator_mode_short_length_pattern_check_enum;
     typedef enum{
          ICC_TIME_UNIT_SEC=0,
          ICC_TIME_UNIT_MILLI_SEC=1,
          ICC_TIME_UNIT_MICRO_SEC=2,
          ICC_TIME_UNIT_NANO_SEC=3
     } icc_time_unit_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand VmtBooleanEnum  m_enDevicePmMode ;
     rand VmtBooleanEnum  m_enReverseSerBits ;
     rand speed_enum  m_enDeviceSlowestSpeed ;
     rand speed_enum  m_enDeviceFastestSpeed ;
     rand sectors_per_block_enum  m_enSectorsPerBlock ;
     rand sector_size_enum  m_enSectorSize ;
     rand VmtBooleanEnum  m_enContRetransmitAfterAlign ;
     rand integer  m_nContRetransmitInterval ;
     rand VmtBooleanEnum  m_enExpectAlign ;
     rand VmtBooleanEnum  m_enFalsePmWakes ;
     rand VmtBooleanEnum  m_enNonzeroBufferSupported ;
     rand VmtBooleanEnum  m_enAutoActivate ;
     rand VmtBooleanEnum  m_enParallelInterface ;
     rand VmtBooleanEnum  m_enClkToleranceMode ;
     rand integer  m_nIdleStatePortValue ;
     rand VmtBooleanEnum  m_enAutoStartVSFmode ;
     rand VmtBooleanEnum  m_enVSFMode ;
     rand VmtBooleanEnum  m_enModifyTxDword ;
     rand integer  m_nAtapiByteCnt ;
     rand integer  m_nAlignInsertCount ;
     rand integer  m_nAlignInsertInterval ;
     rand integer  m_nRxDwordsBeforeHold ;
     rand integer  m_nRxHoldLength ;
     rand integer  m_nTxDwordsBeforeHold ;
     rand integer  m_nTxHoldLength ;
     rand integer  m_nRIpDelay ;
     rand integer  m_nROkDelay ;
     rand integer  m_nRErrDelay ;
     rand integer  m_nPmRespDelay ;
     rand integer  m_nSyncDelay ;
     rand integer  m_nRRdyDelay ;
     rand integer  m_nHoldaDelay ;
     rand integer  m_nSofDelay ;
     rand integer  m_nDeviceFerLoopbackDelay ;
     rand VmtBooleanEnum  m_enDataScrambling ;
     rand VmtBooleanEnum  m_enTransmitCont ;
     rand integer  m_nDisconnectModeDelay ;
     rand integer  m_nEncodeErrBistFerLoopbackDataFrameCount ;
     rand integer  m_nEncodeErrNumDwordsPerFrame ;
     rand integer  m_nCrcErrBistFerLoopbackDataFrameCount ;
     rand integer  m_nBufferOffset ;
     rand integer  m_nDmaDataProcessingDelay ;
     rand integer  m_nDmaActivateProcessingDelay ;
     rand integer  m_nPacketProcessingDelay ;
     rand integer  m_nDiagnosticsProcessingDelay ;
     rand VmtBooleanEnum  m_enSendGoodStatusAfterPowerUp ;
     rand integer  m_nPioProcessingDelay ;
     rand integer  m_nNonDataProcessingDelay ;
     rand integer  m_nQueueDepth ;
     rand integer  m_nAlignCountNeededForSynchronization ;
     rand VmtBooleanEnum  m_enNCQinOrderDataDelivery ;
     rand integer  m_nNCQMultipleCommandCompletion ;
     rand VmtBooleanEnum  m_enNCQStreamingSupported ;
     rand VmtBooleanEnum  m_enNCQManagementSupported ;
     rand VmtBooleanEnum  m_enNCQManagementAbortSupported ;
     rand VmtBooleanEnum  m_enNCQManagementDeadlineHandlingSupported ;
     rand VmtBooleanEnum  m_enSoftwareSettingsPreservationEnable ;
     rand icc_time_unit_enum  m_enIccFineGrainedTimeUnit ;
     rand icc_time_unit_enum  m_enIccCoarseGrainedTimeUnit ;
     rand integer  m_nNumberOfCont ;
     rand integer  m_nNumberOfPrimitivesBeforeCont ;
     rand VmtBooleanEnum  m_enHostPmMode ;
     rand speed_enum  m_enHostSlowestSpeed ;
     rand speed_enum  m_enHostFastestSpeed ;
     rand VmtBooleanEnum  m_enInternalMemory ;
     rand VmtBooleanEnum  m_enEnableDeviceInsertFis ;
     rand VmtBooleanEnum  m_enAllowUnexpectedFisReception ;
     rand clock_speed_enum  m_enClockSpeed ;
     rand bist_fet_responder_pattern_length_enum  m_enBistFETRespPatternLen ;
     rand bist_fet_responder_mode_parity_enum  m_enBistFETRespModeParity ;
     rand bist_fet_initiator_mode_long_length_pattern_check_enum  m_enBistFETInitModeLongLenPatternChk ;
     rand bist_fet_initiator_mode_short_length_pattern_check_enum  m_enBistFETInitModeShortLenPatternChk ;
     operation_mode_enum  m_enOperationMode ;
     fislength_type_enum  m_enFISLengthSetup ;
     cdb_byte_size_enum  m_enCDBLength ;
     integer  m_nOobAwaitAlignTimeout ;
     integer  m_nOobResetInitTimeout ;
     integer  m_nOobWakeTimeout ;
     integer  m_nOobIntervalUserReset ;
     integer  m_nOobIntervalUserWake ;
     oob_speed_enum  m_enOobTransmitSpeed ;
     integer  m_nOobComInitDelay ;
     integer  m_nOobComWakeDelay ;
     task new ();
endtask 
     virtual function integer getOobAwaitAlignTimeout ();
endfunction 
     virtual task setOobAwaitAlignTimeout ();
endtask 
     virtual function integer getOobResetInitTimeout ();
endfunction 
     virtual task setOobResetInitTimeout ();
endtask 
     virtual function integer getOobWakeTimeout ();
endfunction 
     virtual task setOobWakeTimeout ();
endtask 
     virtual function integer getOobIntervalUserReset ();
endfunction 
     virtual task setOobIntervalUserReset ();
endtask 
     virtual function integer getOobIntervalUserWake ();
endfunction 
     virtual task setOobIntervalUserWake ();
endtask 
     virtual function void getOobTransmitSpeed ();
endfunction 
     virtual task setOobTransmitSpeed ();
endtask 
     virtual function integer getOobComWakeDelay ();
endfunction 
     virtual task setOobComWakeDelay ();
endtask 
     virtual function integer getOobComInitDelay ();
endfunction 
     virtual task setOobComInitDelay ();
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
     virtual function bit is_valid ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function integer static_rand_mode ();
endfunction 
 endclass 

class dw_vip_sata_phy_transaction  extends dw_vip_data ;
     typedef enum{
          COMINIT,
          COMWAKE,
          DISCONNECT
     } phy_cmd_enum;
     typedef enum{
          ALIGN,
          CONT,
          DMAT,
          EOF,
          HOLD,
          HOLDA,
          PMACK,
          PMNAK,
          PMREQ_P,
          PMREQ_S,
          R_ERR,
          R_IP,
          R_OK,
          R_RDY,
          SOF,
          SYNC,
          WTRM,
          X_RDY,
          NON_PRIMITIVE
     } phy_primitive_enum;
     typedef enum{
          POSITIVE_PARITY,
          NEGATIVE_PARITY,
          UNKNOWN_PARITY
     } phy_parity_enum;
     typedef enum{
          SWITCH,
          NO_CHANGE
     } phy_parity_mode_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand phy_cmd_enum  m_enPhyCmd ;
     rand phy_primitive_enum  m_enPrimitive ;
     rand phy_parity_enum  m_enParity ;
     rand phy_parity_mode_enum  m_enParityMode ;
     phy_parity_enum  m_enCurrentParity ;
     bit [39:0] m_bvCurrentDword ;
     rand bit [39:0] m_bvDword ;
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
     virtual function bit is_valid ();
endfunction 
 endclass 

class dw_vip_sata_phy_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_sata_link_transaction  extends dw_vip_data ;
     typedef enum{
          UNDEFINED_FIS=8'h00,
          REGISTER_H2D=8'h27,
          REGISTER_D2H=8'h34,
          SET_DEVICE_BITS=8'hA1,
          DMA_ACTIVATE=8'h39,
          DMA_SETUP=8'h41,
          BIST_ACTIVATE=8'h58,
          PIO_SETUP=8'h5F,
          DATA=8'h46,
          VSF=8'h99
     } fis_type_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_exception_list  m_oExceptionList ;
     rand fis_type_enum  m_enFisType ;
     rand bit  m_bCBit ;
     rand bit [7:0] m_bvCommand ;
     rand bit [7:0] m_bvControl ;
     rand bit [7:0] m_bvCylLow ;
     rand bit [7:0] m_bvCylLowExp ;
     rand bit [7:0] m_bvCylHigh ;
     rand bit [7:0] m_bvCylHighExp ;
     rand bit [7:0] m_bvDeviceHead ;
     rand bit [7:0] m_bvFeatures ;
     rand bit [7:0] m_bvFeaturesExp ;
     rand bit [7:0] m_bvSectorCount ;
     rand bit [7:0] m_bvSectorCountExp ;
     rand bit [7:0] m_bvIcc ;
     rand bit [7:0] m_bvSectorNumber ;
     rand bit [7:0] m_bvSectorNumberExp ;
     rand bit  m_bIBit ;
     rand bit [7:0] m_bvError ;
     rand bit [7:0] m_bvStatus ;
     rand bit  m_bNBit ;
     rand bit [2:0] m_bvStatusHigh ;
     rand bit [2:0] m_bvStatusLow ;
     bit [31:0] m_bvSActive ;
     rand bit  m_bDBit ;
     rand bit  m_bDmaSetupABit ;
     rand bit [31:0] m_bvDmaBufferIdLow ;
     rand bit [31:0] m_bvDmaBufferIdHigh ;
     rand bit [31:0] m_bvDmaBufferOffset ;
     rand bit [31:0] m_bvDmaTransferCount ;
     rand bit  m_bFBit ;
     rand bit  m_bLBit ;
     rand bit  m_bTBit ;
     rand bit  m_bABit ;
     rand bit  m_bSBit ;
     rand bit  m_bPBit ;
     rand bit  m_bVBit ;
     rand bit [7:0] m_bvEndStatus ;
     rand bit [15:0] m_bvTransferCount ;
     rand integer  m_nNumDwords ;
     rand bit [31:0] m_bvvDwords  ;
     rand bit [31:0] m_bvAtapiCDBword0 ;
     rand bit [31:0] m_bvAtapiCDBword1 ;
     rand bit [31:0] m_bvAtapiCDBword2 ;
     rand bit [31:0] m_bvAtapiCDBword3 ;
     bit [7:0] m_bvOpcode ;
     bit [31:0] m_bvSectorToXfer ;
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
     virtual function integer change_rand_mode ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function bit is_valid ();
endfunction 
 endclass 

class dw_vip_sata_link_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_sata_device_link_response_transaction  extends dw_vip_sata_link_transaction ;
     typedef enum{
          R_ERR=100,
          R_OK=101
     } vsf_resp_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand vsf_resp_enum  m_enVsfHandshake ;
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

class dw_vip_sata_device_link_response_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_sata_transport_transaction  extends dw_vip_data ;
     typedef enum{
          ASYNC_NOTIFICATION,
          BIST,
          INTERFACE_POWER,
          EXECUTE_DEVICE_DIAGNOSTIC_PROTOCOL=4000,
          DEVICE_RESET_PROTOCOL=4001,
          NON_DATA=4002,
          PIO_DATA_IN=4003,
          PIO_DATA_OUT=4004,
          DMA_DATA_IN=4005,
          DMA_DATA_OUT=4006,
          PACKET_PROTOCOL=4007,
          READ_QUEUED_DMA=4008,
          WRITE_QUEUED_DMA=4009,
          READ_FIRST_PARTY_DMA=4014,
          WRITE_FIRST_PARTY_DMA=4015
     } protocol_type_enum;
     typedef enum{
          EXECUTE_SEND_FIS=12'h400,
          EXECUTE_BIST=12'h100,
          EXECUTE_SLUMBER=12'h200,
          EXECUTE_PARTIAL=12'h300,
          EXECUTE_DEVICE_DIAGNOSTIC=8'h90,
          READ_LOG_DMA_EXT=8'h47,
          READ_DMA_EXT=8'h25,
          READ_DMA=8'hC8,
          WRITE_DMA_EXT=8'h35,
          WRITE_DMA=8'hCA,
          READ_DMA_QUEUED_EXT=8'h26,
          READ_DMA_QUEUED=8'hC7,
          WRITE_DMA_QUEUED_EXT=8'h36,
          WRITE_DMA_QUEUED=8'hCC,
          DEVICE_RESET=8'h08,
          CFA_ERASE_SECTORS=8'hC0,
          CFA_REQUEST_EXTENDED_ERROR=8'h03,
          CHECK_MEDIA_CARD_TYPE=8'hD1,
          CHECK_POWER_MODE=8'hE5,
          DEVICE_CONFIGURATION_FREEZE_LOCK,
          DEVICE_CONFIGURATION_RESTORE,
          FLUSH_CACHE_EXT=8'hEA,
          FLUSH_CACHE=8'hE7,
          GET_MEDIA_STATUS=8'hDA,
          IDLE_IMMEDIATE=8'hE1,
          IDLE=8'hE3,
          MEDIA_EJECT=8'hED,
          MEDIA_LOCK=8'hDE,
          MEDIA_UNLOCK=8'hDF,
          NOP=8'h00,
          READ_NATIVE_MAX_ADDRESS_EXT=8'h27,
          READ_NATIVE_MAX_ADDRESS=8'hF8,
          READ_VERIFY_SECTOR_S_EXT=8'h42,
          READ_VERIFY_SECTOR_S=8'h40,
          SECURITY_ERASE_PREPARE=8'hF3,
          SECURITY_FREEZE_LOCK=8'hF5,
          SEEK=8'h70,
          SET_FEATURES=8'hEF,
          SET_MAX_ADDRESS_EXT=8'h37,
          SET_MAX_ADDRESS=8'hF9,
          SET_MULTIPLE_MODE=8'hC6,
          SLEEP=8'hE6,
          SMART_DISABLE_OPERATIONS,
          SMART_ENABLE_OPERATIONS,
          SMART_ENABLE_DISABLE_AUTOSAVE,
          SMART_EXECUTE_OFF_LINE,
          SMART_RETURN_STATUS,
          STANDBY_IMMEDIATE=8'hE0,
          STANDBY=8'hE2,
          PACKET=8'hA0,
          SERVICE=8'hA2,
          CFA_TRANSLATE_SECTOR=8'h87,
          DEVICE_CONFIGURATION_IDENTIFY,
          IDENTIFY_DEVICE=8'hEC,
          IDENTIFY_PACKET_DEVICE=8'hA1,
          READ_BUFFER=8'hE4,
          READ_LOG_EXT=8'h2F,
          READ_MULTIPLE_EXT=8'h29,
          READ_MULTIPLE=8'hC4,
          READ_SECTOR_S_EXT=8'h24,
          READ_SECTOR_S=8'h20,
          SMART_READ_DATA,
          SMART_READ_LOG_SECTOR,
          CFA_WRITE_MULTIPLE_W_OUT_ERASE=8'hCD,
          CFA_WRITE_SECTORS_W_OUT_ERASE=8'h38,
          DEVICE_CONFIGURATION_SET,
          DOWNLOAD_MICROCODE=8'h92,
          SECURITY_DISABLE_PASSWORD=8'hF6,
          SECURITY_ERASE_UNIT=8'hF4,
          SECURITY_SET_PASSWORD=8'hF1,
          SECURITY_UNLOCK=8'hF2,
          SMART_WRITE_LOG_SECTOR,
          WRITE_BUFFER=8'hE8,
          WRITE_LOG_EXT=8'h3F,
          WRITE_MULTIPLE_EXT=8'h39,
          WRITE_MULTIPLE=8'hC5,
          WRITE_SECTOR_S_EXT=8'h34,
          WRITE_SECTOR_S=8'h30,
          READ_FPDMA_QUEUED=8'h60,
          WRITE_FPDMA_QUEUED=8'h61,
          NCQ_QUEUE_MANAGEMENT=8'h63
     } cmd_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand integer  m_nNumFrames ;
     rand dw_vip_sata_link_transaction  m_ovFrames  ;
     rand protocol_type_enum  m_enProtocolType ;
     rand cmd_enum  m_enCmd ;
     rand integer  m_nDuration ;
     rand integer  m_nNumDwords ;
     rand bit [31:0] m_bvvDwords  ;
     integer  m_nCurrentFrameIdx ;
     dw_vip_sata_link_transaction  m_oCurrentLinkFrame ;
     task new ();
endtask 
     task pre_randomize ();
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
     virtual task extract_command_info ();
endtask 
     virtual task extract_protocol_info ();
endtask 
 endclass 

class dw_vip_sata_transport_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_sata_device_transport_transaction  extends dw_vip_sata_transport_transaction ;
     typedef enum{
          LOW_TRANSITION_DENSITY_PATTERN=11000,
          HIGH_TRANSITION_DENSITY_PATTERN=11001,
          LOW_FREQUENCY_SPECTRAL_CONTENT_PATTERN=11002,
          SIMULTANEOUS_SWITCHING_OUTPUTS_PATTERN=11003,
          COMPOSITE_PATTERN=11004,
          MID_FREQUENCY_TEST_PATTERN=11006,
          HIGH_FREQUENCY_TEST_PATTERN=11007,
          LOW_FREQUENCY_TEST_PATTERN=11008,
          LONE_BIT_PATTERN=11009,
          USER_DEFINED_PATTERN=11005
     } bist_pattern_enum;
     typedef enum{
          PATTERN_SHORT=0,
          PATTERN_LONG=1
     } bist_pattern_length_enum;
     typedef enum{
          NEGATIVE_RD=0,
          POSITIVE_RD=1
     } bist_pattern_running_disp_enum;
     typedef enum{
          HEADER_ENABLED=1,
          HEADER_DISABLED=0
     } bist_header_enable_enum;
     typedef enum{
          SCRAMBLING_ENABLED=1,
          SCRAMBLING_DISABLED=0
     } bist_pattern_scrambling_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand bist_pattern_enum  m_enBISTPattern ;
     rand integer  m_nBISTDataTransmissionDelay ;
     rand bist_pattern_length_enum  m_enBISTPatternLength ;
     rand bist_pattern_running_disp_enum  m_enBISTPatternRunDisp ;
     rand bist_header_enable_enum  m_enBISTPatternHeader ;
     rand bist_pattern_scrambling_enum  m_enBISTPatternScrambling ;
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
     virtual function bit is_valid ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_sata_device_transport_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_sata_device_transport_response_transaction  extends dw_vip_sata_transport_transaction ;
     typedef enum{
          DWORD=0,
          WORD=1
     } fis_unit_enum;
     typedef enum{
          PATTERN_ZERO=0,
          PATTERN_ONE=1,
          PATTERN_A5=2,
          PATTERN_5A=3,
          PATTERN_WALK0=4,
          PATTERN_WALK1=5,
          PATTERN_INCR=6,
          PATTERN_DECR=7
     } response_pattern_enum;
     typedef enum{
          DMA_DEFER=0,
          DMA_RESPOND_IMMEDIATELY=1,
          NO_QDMA_RESPONSE=2
     } qdma_response_enum;
     typedef enum{
          NO_NCQ_RESPONSE=0,
          NCQ_RESPONSE=1
     } ncq_response_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand integer  m_nDataFisSize ;
     rand integer  m_nvDataFisLengthHelper [20] ;
     rand fis_unit_enum  m_enFisUnit ;
     rand integer  m_nCmdProcessingDelay ;
     rand bit  m_bvTerminateTransaction ;
     rand bit  m_bErrAbrtBit ;
     rand response_pattern_enum  m_enResponsePattern ;
     rand integer  m_nInitialResponseValue ;
     rand qdma_response_enum  m_enQdmaResponse ;
     rand integer  m_nQdmaResponseDelay ;
     rand ncq_response_enum  m_enNcqResponse ;
     rand integer  m_nvNcqResponseDelay [*] ;
     rand bit [31:0] m_bvNcqBufferOffSet ;
     integer  m_nvDataFisLength [20] ;
     integer  m_nTransferLength ;
     bit [3:0] m_bvSenseKey ;
     bit  m_bErrEomBit ;
     bit  m_bErrIliBit ;
     bit  m_bStatusDFBit ;
     bit  m_bStatusErrbit ;
     integer  m_nTransferSize ;
     integer  m_nMaxDWPerBlock ;
     bit  m_bIsATAPIXact ;
     bit  m_bReceivedATAPICmd ;
     integer  m_nBytesToTransfer ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     task post_randomize ();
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
     virtual function bit is_valid ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_sata_device_transport_response_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_sata_device_link_rx_exception  extends dw_vip_exception ;
     typedef enum{
          ERROR_TYPE_IGNORE_HOLD=8,
          ERROR_TYPE_SYNC_IN_RX=15,
          ERROR_TYPE_DMAT=16,
          ERROR_TYPE_CRC_IN_LOOP_BACK_DATA_DEVICE_IN_BIST_FER_RECEIVE_MODE=18,
          ERROR_TYPE_8B10B_IN_LOOP_BACK_DATA_DEVICE_IN_BIST_FER_RECEIVE_MODE=19,
          ERROR_TYPE_HANDSHAKE=17
     } error_type_enum;
     static vmm_log  m_oSharedLog ;
     dw_vip_sata_link_transaction  m_oXact ;
     dw_vip_sata_configuration  m_oConfig ;
     integer  m_nIgnoreHold_wt ;
     integer  m_nSyncInRx_wt ;
     integer  m_nDmat_wt ;
     integer  m_nCrcInLoopBackDataDeviceInBistFerReceiveMode_wt ;
     integer  m_n8b10bInLoopBackDataDeviceInBistFerReceiveMode_wt ;
     integer  m_nHandshake_wt ;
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

class dw_vip_sata_device_link_tx_exception  extends dw_vip_exception ;
     typedef enum{
          ERROR_TYPE_CRC=0,
          ERROR_TYPE_8B10B_X_RDY=1,
          ERROR_TYPE_8B10B_DATA=2,
          ERROR_TYPE_8B10B_WTRM=3,
          ERROR_TYPE_DISPARITY_X_RDY=4,
          ERROR_TYPE_DISPARITY_DATA=5,
          ERROR_TYPE_DISPARITY_WTRM=6,
          ERROR_TYPE_SYNC_IN_TX=7,
          ERROR_TYPE_UNRECOGNIZED_FIS=9,
          ERROR_TYPE_TRANSFER_COUNT_SET_BIT_0=10,
          ERROR_TYPE_TRANSFER_COUNT_ZERO=11,
          ERROR_TYPE_FIS_SEQUENCE_SEND_REG_D2H_FIS=12,
          ERROR_TYPE_FIS_LENGTH_MINUS_ONE_DWORD=13,
          ERROR_TYPE_FIS_LENGTH_PLUS_ONE_DWORD=14,
          ERROR_TYPE_HANDSHAKE=17
     } error_type_enum;
     static vmm_log  m_oSharedLog ;
     dw_vip_sata_link_transaction  m_oXact ;
     dw_vip_sata_configuration  m_oConfig ;
     integer  m_nCrc_wt ;
     integer  m_n8b10bXRdy_wt ;
     integer  m_n8b10bData_wt ;
     integer  m_n8b10bWtrm_wt ;
     integer  m_nDisparityXRdy_wt ;
     integer  m_nDisparityData_wt ;
     integer  m_nDisparityWtrm_wt ;
     integer  m_nSyncInTx_wt ;
     integer  m_nUnrecognizedFis_wt ;
     integer  m_nTransferCountSetBit0_wt ;
     integer  m_nTransferCountZero_wt ;
     integer  m_nFisSequenceSendRegD2hFis_wt ;
     integer  m_nFisLengthMinusOneDword_wt ;
     integer  m_nFisLengthPlusOneDword_wt ;
     integer  m_nHandshake_wt ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_sata_device_link_rx_exception_list  extends dw_vip_exception_list ;
     static vmm_log  m_oSharedLog ;
     task new ();
endtask 
     function getLinkRxException ();
endfunction 
     function getLinkRxFactory ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_sata_device_link_tx_exception_list  extends dw_vip_exception_list ;
     static vmm_log  m_oSharedLog ;
     task new ();
endtask 
     function getLinkTxException ();
endfunction 
     function getLinkTxFactory ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class VmtTransaction  extends VmtModelBase ;
     static integer  m_uniqueId ;
     integer  m_transactionId ;
     VmtTransactionExpression  m_expression ;
     integer  m_modelHandle ;
     VmtTransactionAttrInfo  m_attributes [*] ;
     integer  m_hasIndexedAttribute ;
     integer  m_usePreviousAttr ;
     task new ();
endtask 
     function integer getXactId ();
endfunction 
     virtual function string getType ();
endfunction 
     virtual function integer getTransactionType ();
endfunction 
     virtual function integer hasContainer ();
endfunction 
     virtual function getContainer ();
endfunction 
     virtual function integer addExpression ();
endfunction 
     task setExpressionString ();
endtask 
     task setModelHandle ();
endtask 
     function integer getModelHandle ();
endfunction 
     virtual task setConstraints ();
endtask 
     virtual task clearConstraints ();
endtask 
     virtual protected task clearConstraintsInternal ();
endtask 
     protected function integer parseAttributes ();
endfunction 
     virtual local function integer parseIntegerAttribute ();
endfunction 
     virtual local function integer parseBitvecAttribute ();
endfunction 
     virtual local function integer parseEnumAttribute ();
endfunction 
     task registerAttribute ();
endtask 
     task registerEnumValue ();
endtask 
     task clearAttributeInfo ();
endtask 
     function getAttributeInfo ();
endfunction 
     function getAttributeInfoById ();
endfunction 
     function integer getAttributeId ();
endfunction 
     function integer hasIndexedAttribute ();
endfunction 
     task setUsePrevious ();
endtask 
     function integer usePrevious ();
endfunction 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
 endclass 

class VmtTransactionExpressionIdentifiers  ;
     string  m_identifiers [*] ;
     integer  m_values [*] ;
     integer  m_index ;
     integer  m_iter ;
     task new ();
endtask 
     task addAttr ();
endtask 
     task setValue ();
endtask 
     function integer getValue ();
endfunction 
     function string getFirst ();
endfunction 
     function string getNext ();
endfunction 
 endclass 

class VmtTransactionExpression  extends VmtModelBase ;
     integer  m_references [*] ;
     integer  m_referenceCount ;
     string  m_stringExpression ;
     integer  m_expressionHandle ;
     integer  m_index ;
     string  m_badAttr ;
     integer  m_badIndex ;
     integer  m_badEid ;
     VmtTransactionExpressionIdentifiers  m_identifiers [*] ;
     string  m_eidAttr [*] ;
     VmtTransactionContainer  m_parent ;
     task new ();
endtask 
     local function integer checkLocalAttribute ();
endfunction 
     local function integer checkAttribute ();
endfunction 
     function integer getReferenceIndexes ();
endfunction 
     function integer evaluate ();
endfunction 
     function integer evaluateMonitor ();
endfunction 
     function string getStringExpression ();
endfunction 
     task removeExpression ();
endtask 
     function integer getMyIndex ();
endfunction 
     local task reportCAttributeError ();
endtask 
     local task setEnumTypeInfo ();
endtask 
 endclass 

class VeraListNodeVmtTransactionExpression  ;
     VmtTransactionExpression  _VERA_List_Node_Data_ ;
     VeraListNodeVmtTransactionExpression  _VERA_List_Node_m_next_ ;
     VeraListNodeVmtTransactionExpression  _VERA_List_Node_m_prev_ ;
     function data ();
endfunction 
 endclass 

class VeraListIterator_VmtTransactionExpression  ;
     VeraListNodeVmtTransactionExpression  _VERA_List_Iterator_M_node_ ;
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

class VeraList_VmtTransactionExpression  extends _Synopsys_Vera_List_ ;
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

class VmtTransactionContainerItem  extends VmtModelBase ;
     VmtTransaction  m_transaction ;
     VmtTransactionExpression  m_expression ;
     VmtTransactionContainer  m_parent ;
     VeraList_VmtTransactionExpression  m_dependentExpressions ;
     rand integer  m_repeatCount ;
     integer  m_index ;
     integer  m_low [10] ;
     integer  m_high [10] ;
     integer  m_weight [10] ;
     task new ();
endtask 
     function integer addRepeatRange ();
endfunction 
     task clearRepeatRanges ();
endtask 
     function integer addExpression ();
endfunction 
     task addDependentExpression ();
endtask 
     task removeDependentExpression ();
endtask 
     task propagateValuesToDependentExpressions ();
endtask 
     function integer getRepeatCount ();
endfunction 
     local task setRepeatCount ();
endtask 
     task getRepeatRanges ();
endtask 
     function integer isRepeatable ();
endfunction 
     function integer isInRange ();
endfunction 
     function integer isRangeMax ();
endfunction 
     function integer isPastMin ();
endfunction 
     function getTransaction ();
endfunction 
     function getExpression ();
endfunction 
     function copy ();
endfunction 
     task post_randomize ();
endtask 
 endclass 

class VmtTransactionContainer  extends VmtModelBase ;
     VmtTransactionContainerItem  m_items [*] ;
     integer  m_lastIndex ;
     VmtTransaction  m_parentTransaction ;
     integer  m_currentIndex ;
     task new ();
endtask 
     function integer addItem ();
endfunction 
     function integer getLastIndex ();
endfunction 
     function getItem ();
endfunction 
     function getTransaction ();
endfunction 
     task addRepeatRange ();
endtask 
     task clearRepeatRanges ();
endtask 
     task setAttrRelations ();
endtask 
     task addReference ();
endtask 
     task removeReference ();
endtask 
     task copyItems ();
endtask 
     function copy ();
endfunction 
     task clearItems ();
endtask 
     function getFirstRandomizedItem ();
endfunction 
     function getNextRandomizedItem ();
endfunction 
     function integer isLastItem ();
endfunction 
     function integer getCurrentIndex ();
endfunction 
 endclass 

class VmtTransactionAttrInfo  ;
     string  m_name ;
     integer  m_id ;
     integer  m_type ;
     integer  m_size ;
     integer  m_expressionEnabled ;
     integer  m_indexed ;
     integer  m_indexBase ;
     integer  m_weightBased ;
     integer  m_maxConstraints ;
     string  m_enumValues [*] ;
     integer  m_usePrevious ;
     task new ();
endtask 
     function integer getId ();
endfunction 
     function string getName ();
endfunction 
     function integer isName ();
endfunction 
     function integer getType ();
endfunction 
     function integer getSize ();
endfunction 
     task setSize ();
endtask 
     function integer isIndexed ();
endfunction 
     function integer getIndexBase ();
endfunction 
     function integer getExprEnable ();
endfunction 
     task setWeightBased ();
endtask 
     function integer isWeightBased ();
endfunction 
     function integer getMaxConstraints ();
endfunction 
     task addEnumValue ();
endtask 
     function integer getEnumValue ();
endfunction 
     function string getEnumName ();
endfunction 
     function integer isValidEnum ();
endfunction 
     task setUsePrevious ();
endtask 
     function integer usePrevious ();
endfunction 
 endclass 

class VmtTransactionGenerator  extends VmtTransaction ;
     static integer  m_logId ;
     static VmtPayload  m_payloadStack [*] ;
     static VmtTransactionGenerator  m_payloadXactStack [*] ;
     static integer  m_stackIndex ;
     VmtPayload  m_payload ;
     integer  m_isMemoryPayload ;
     bit [63:0] m_memoryPayloadAddress ;
     integer  m_memoryPayloadBytes ;
     integer  m_memoryPayloadEmpty ;
     integer  m_beginNotifyId ;
     integer  m_enableBeginNotify ;
     integer  m_endNotifyId ;
     integer  m_enableEndNotify ;
     task new ();
endtask 
     virtual function string getType ();
endfunction 
     virtual function integer getTransactionType ();
endfunction 
     task setPayload ();
endtask 
     function getPayload ();
endfunction 
     task setBeginNotifyId ();
endtask 
     function integer getBeginNotifyId ();
endfunction 
     task setEndNotifyId ();
endtask 
     function integer getEndNotifyId ();
endfunction 
     task enableBeginNotifyId ();
endtask 
     task disableBeginNotifyId ();
endtask 
     task enableEndNotifyId ();
endtask 
     task disableEndNotifyId ();
endtask 
     function integer isBeginNotifyEnabled ();
endfunction 
     function integer isEndNotifyEnabled ();
endfunction 
     task setMemoryPayload ();
endtask 
     task getMemoryPayloadInfo ();
endtask 
     task updateMemoryPayloadInfo ();
endtask 
     virtual function integer execute ();
endfunction 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     protected function string dumpNotifyAndPayload ();
endfunction 
     virtual function string dump ();
endfunction 
     virtual function integer log ();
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

class VmtPayload  extends VmtModelBase ;
     task new ();
endtask 
     protected function integer payloadLog ();
endfunction 
     virtual function integer getData ();
endfunction 
     virtual function integer isEmpty ();
endfunction 
 endclass 

class VmtRandomPayload  extends VmtPayload ;
     integer  m_indefinitely ;
     integer  m_numBytes ;
     rand bit [7:0] m_data [128] ;
     task new ();
endtask 
     local task copyRandomData ();
endtask 
     virtual function integer getData ();
endfunction 
     virtual function integer isEmpty ();
endfunction 
     function integer getNumBytes ();
endfunction 
 endclass 

class VmtFilePayload  extends VmtPayload ;
     integer  m_recycleFile ;
     integer  m_fdi ;
     integer  m_isEmpty ;
     string  m_fileName ;
     task new ();
endtask 
     virtual function integer getData ();
endfunction 
     virtual function integer isEmpty ();
endfunction 
     task setEmpty ();
endtask 
     function integer isRecycling ();
endfunction 
     function string getFileName ();
endfunction 
 endclass 

class VmtFifoPayload  extends VmtPayload ;
     integer  m_fifoWidth ;
     integer  m_fifoByteWidth ;
     integer  m_fifoDepth ;
     integer  m_littleEndian ;
     integer  m_isEmpty ;
     VmtMem  m_fifo ;
     bit [(1024-1):0] m_leftOver ;
     integer  m_leftOverBytes ;
     task new ();
endtask 
     virtual function integer getData ();
endfunction 
     virtual function integer isEmpty ();
endfunction 
     function integer push ();
endfunction 
     task pop ();
endtask 
     function integer peek ();
endfunction 
     function integer isLittleEndian ();
endfunction 
     function integer getWidth ();
endfunction 
     function integer getDepth ();
endfunction 
 endclass 

class VmtMemoryPayload  extends VmtPayload ;
     integer  m_memoryWidth ;
     integer  m_memorySize ;
     integer  m_memoryByteWidth ;
     integer  m_littleEndian ;
     integer  m_isEmpty ;
     VmtMem  m_memory ;
     bit [63:0] m_memoryAddress ;
     integer  m_memoryBytes ;
     integer  m_bytesGotten ;
     task new ();
endtask 
     local function integer checkAddress ();
endfunction 
     local function integer checkBytesAssigned ();
endfunction 
     virtual function integer getData ();
endfunction 
     virtual function integer isEmpty ();
endfunction 
     task setDefaultPattern ();
endtask 
     task fill ();
endtask 
     task write ();
endtask 
     task read ();
endtask 
     function integer isLittleEndian ();
endfunction 
     function integer getWidth ();
endfunction 
     task updateStartingAddress ();
endtask 
     function integer getBytesGotten ();
endfunction 
     function bit getAddress ();
endfunction 
 endclass 

class previousValues  ;
     integer  m_integerValue ;
     bit [(1024-1):0] m_bitValue ;
 endclass 

class VmtProtocolTransactionGenerator  extends VmtTransactionGenerator ;
     integer  m_hasBeenRandomized ;
     previousValues  m_previousValues [*] ;
     task new ();
endtask 
     virtual function string getType ();
endfunction 
     function integer getTransactionType ();
endfunction 
     protected task initializeXact ();
endtask 
     local function integer parseIntegerAttribute ();
endfunction 
     local function integer parseBitvecAttribute ();
endfunction 
     local function integer parseEnumAttribute ();
endfunction 
     task addIntRange ();
endtask 
     virtual local task addIntRangeInternal ();
endtask 
     virtual task addBitvecRangeInternal ();
endtask 
     task setEnumWeight ();
endtask 
     virtual local task setEnumWeightInternal ();
endtask 
     virtual task getIntRanges ();
endtask 
     virtual task getBitvecRangesInternal ();
endtask 
     virtual task getEnumWeights ();
endtask 
     virtual function integer getIntAttr ();
endfunction 
     virtual function integer getIndexedIntAttr ();
endfunction 
     virtual function bit getBitvecAttrInternal ();
endfunction 
     virtual function integer getEnumAttr ();
endfunction 
     virtual function integer getIndexedEnumAttr ();
endfunction 
     virtual task setIntAttr ();
endtask 
     virtual task setBitvecAttr ();
endtask 
     virtual task setEnumAttr ();
endtask 
     virtual task setIndexedIntAttr ();
endtask 
     virtual task setIndexedEnumAttr ();
endtask 
     task setAttrRelations ();
endtask 
     virtual task validateAttributes ();
endtask 
     function integer execute ();
endfunction 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     virtual function notificationCopy ();
endfunction 
     virtual function string newName ();
endfunction 
     local function string dumpConstraints ();
endfunction 
     function string dump ();
endfunction 
     function integer log ();
endfunction 
     task randomLogAttr ();
endtask 
     task overloadAttribute ();
endtask 
     task randomLog ();
endtask 
     task copyToPreviousValues ();
endtask 
     task copyFromPreviousValues ();
endtask 
 endclass 

class VmtTransactionInfo  extends VmtModelBase ;
     VmtTransactionGenerator  m_generator ;
     VmtObj  m_data ;
     integer  m_modelHandle ;
     task new ();
endtask 
     function getGenerator ();
endfunction 
     function getData ();
endfunction 
     function integer getHandle ();
endfunction 
     task setModelHandle ();
endtask 
     function integer getModelHandle ();
endfunction 
 endclass 

class VmtTransactionMonitor  extends VmtTransaction ;
     static integer  m_uniqueId ;
     integer  m_transactionId ;
     VmtModel  m_modelRef ;
     static integer  m_logId ;
     integer  m_creationType ;
     task new ();
endtask 
     function integer getId ();
endfunction 
     virtual function string getType ();
endfunction 
     virtual function integer evaluateFirst ();
endfunction 
     virtual function integer evaluate ();
endfunction 
     virtual task dump ();
endtask 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     virtual function integer log ();
endfunction 
     task setCreationType ();
endtask 
     function integer getCreationType ();
endfunction 
 endclass 

class VmtMonitorTransactionPipe  ;
     VmtModel  m_modelRef ;
     VmtTransactionMonitor  m_greedyList [*] ;
     integer  m_greedyListIter ;
     task new ();
endtask 
     function string getType ();
endfunction 
     task addItem ();
endtask 
     function integer getItemCount ();
endfunction 
     function integer isPopulated ();
endfunction 
     function getItem ();
endfunction 
     task reset ();
endtask 
     function firstItem ();
endfunction 
     function nextItem ();
endfunction 
     function lastItem ();
endfunction 
     task clearItems ();
endtask 
     task dump ();
endtask 
     function copy ();
endfunction 
     task purge ();
endtask 
 endclass 

class VmtTransactionIntegerRange  ;
     integer  m_hi [*] ;
     integer  m_lo [*] ;
     function integer addRange ();
endfunction 
     task getRanges ();
endtask 
     task setRanges ();
endtask 
     function integer isInRange ();
endfunction 
     task clearConstraints ();
endtask 
     function integer isRangeSet ();
endfunction 
     function integer isPastMin ();
endfunction 
     function copy ();
endfunction 
 endclass 

class VmtTransactionEnumeration  ;
     integer  m_items [*] ;
     integer  m_allowed [*] ;
     task new ();
endtask 
     function integer allow ();
endfunction 
     task allowAll ();
endtask 
     task disallow ();
endtask 
     task disallowAll ();
endtask 
     task getAllowed ();
endtask 
     function integer isAllowed ();
endfunction 
     task clearConstraints ();
endtask 
     function copy ();
endfunction 
     local function integer isItem ();
endfunction 
 endclass 

class VeraListNodeVmtTransactionMonitor  ;
     VmtTransactionMonitor  _VERA_List_Node_Data_ ;
     VeraListNodeVmtTransactionMonitor  _VERA_List_Node_m_next_ ;
     VeraListNodeVmtTransactionMonitor  _VERA_List_Node_m_prev_ ;
     function data ();
endfunction 
 endclass 

class VeraListIterator_VmtTransactionMonitor  ;
     VeraListNodeVmtTransactionMonitor  _VERA_List_Iterator_M_node_ ;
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

class VeraList_VmtTransactionMonitor  extends _Synopsys_Vera_List_ ;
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

class VmtTransactionSequenceMonitor  extends VmtTransactionMonitor ;
     VmtTransactionContainer  m_container ;
     task new ();
endtask 
     virtual function string getType ();
endfunction 
     virtual function integer getTransactionType ();
endfunction 
     virtual function integer hasContainer ();
endfunction 
     virtual function getContainer ();
endfunction 
     function integer getLastIndex ();
endfunction 
     virtual task clearItems ();
endtask 
     virtual function integer evaluateFirst ();
endfunction 
     virtual function integer evaluate ();
endfunction 
     virtual task addItem ();
endtask 
     function getItem ();
endfunction 
     virtual task addRepeatRange ();
endtask 
     virtual task clearConstraints ();
endtask 
     protected task clearConstraintsInternal ();
endtask 
     virtual task clearRepeatRanges ();
endtask 
     virtual task setAttrRelations ();
endtask 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     task dump ();
endtask 
     virtual function integer log ();
endfunction 
 endclass 

class VmtCoveragePoint  extends VmtTransactionSequenceMonitor ;
     string  m_identifier ;
     VmtCPKeyword  m_keywords ;
     integer  m_enabled ;
     integer  m_notifyEnabled ;
     integer  m_hitCount ;
     integer  m_notifyId ;
     integer  m_notifyHandle ;
     integer  m_hitCountLimit ;
     VmtModel  m_modelRef ;
     integer  m_readOnly ;
     integer  m_handle ;
     task new ();
endtask 
     virtual function string getType ();
endfunction 
     function string getId ();
endfunction 
     task setId ();
endtask 
     function integer getHandle ();
endfunction 
     task setNotifyId ();
endtask 
     function integer getNotifyHandle ();
endfunction 
     task setHitCountLimit ();
endtask 
     task addKeyword ();
endtask 
     task getKeywords ();
endtask 
     task enable ();
endtask 
     task enableNotification ();
endtask 
     task disableNotification ();
endtask 
     function integer isEnabled ();
endfunction 
     function integer isNotificationEnabled ();
endfunction 
     task clearHitCount ();
endtask 
     task clearHitCountInternal ();
endtask 
     task incrHitCount ();
endtask 
     task incrHitCountInternal ();
endtask 
     task decrHitCount ();
endtask 
     task decrHitCountInternal ();
endtask 
     function integer getHitCount ();
endfunction 
     task setHitCount ();
endtask 
     task setHitCountInternal ();
endtask 
     virtual task addItem ();
endtask 
     virtual function integer evaluate ();
endfunction 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     task dump ();
endtask 
     function integer isReadOnly ();
endfunction 
     local task notify ();
endtask 
     virtual task clearItems ();
endtask 
     virtual task clearConstraints ();
endtask 
     virtual task addRepeatRange ();
endtask 
     virtual task clearRepeatRanges ();
endtask 
     virtual task setAttrRelations ();
endtask 
 endclass 

class VmtCPKeyword  ;
     string  m_kwList [*] ;
     task addKeyword ();
endtask 
     task getKeywords ();
endtask 
     function integer isInList ();
endfunction 
     function copy ();
endfunction 
 endclass 

class VmtCoverageGroup  extends VmtModelBase ;
     string  m_identifier ;
     VeraList_VmtCoveragePoint  m_cpList ;
     VeraListIterator_VmtCoveragePoint  m_cpIter ;
     VmtModel  m_modelRef ;
     integer  m_modelHandle ;
     integer  m_creationType ;
     task new ();
endtask 
     function string getType ();
endfunction 
     function string getId ();
endfunction 
     task setId ();
endtask 
     task setModelHandle ();
endtask 
     function integer getModelHandle ();
endfunction 
     function newCoveragePoint ();
endfunction 
     task enable ();
endtask 
     task clearCpHitCount ();
endtask 
     task setCpHitCountLimit ();
endtask 
     task clearCpHitCountLimit ();
endtask 
     task enableNotification ();
endtask 
     task disableNotification ();
endtask 
     virtual function integer evaluate ();
endfunction 
     task report ();
endtask 
     task writeReport ();
endtask 
     local task write ();
endtask 
     task dump ();
endtask 
     function integer exists ();
endfunction 
     function getCPByName ();
endfunction 
     function integer getHitCount ();
endfunction 
     function integer setHitCount ();
endfunction 
     function firstCP ();
endfunction 
     function nextCP ();
endfunction 
     task setCreationType ();
endtask 
     function integer getCreationType ();
endfunction 
 endclass 

class VeraListNodeVmtCoveragePoint  ;
     VmtCoveragePoint  _VERA_List_Node_Data_ ;
     VeraListNodeVmtCoveragePoint  _VERA_List_Node_m_next_ ;
     VeraListNodeVmtCoveragePoint  _VERA_List_Node_m_prev_ ;
     function data ();
endfunction 
 endclass 

class VeraListIterator_VmtCoveragePoint  ;
     VeraListNodeVmtCoveragePoint  _VERA_List_Iterator_M_node_ ;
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

class VeraList_VmtCoveragePoint  extends _Synopsys_Vera_List_ ;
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

class VmtTransactionChoiceMonitor  extends VmtTransactionMonitor ;
     VmtTransactionContainer  m_container ;
     task new ();
endtask 
     virtual function string getType ();
endfunction 
     virtual function integer getTransactionType ();
endfunction 
     virtual function integer hasContainer ();
endfunction 
     virtual function getContainer ();
endfunction 
     function integer getLastIndex ();
endfunction 
     task clearItems ();
endtask 
     virtual function integer evaluateFirst ();
endfunction 
     virtual function integer evaluate ();
endfunction 
     task addItem ();
endtask 
     function getItem ();
endfunction 
     task addRepeatRange ();
endtask 
     task clearConstraints ();
endtask 
     protected task clearConstraintsInternal ();
endtask 
     task clearRepeatRanges ();
endtask 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     task dump ();
endtask 
     virtual function integer log ();
endfunction 
 endclass 

class VmtCoverageManager  extends VmtModelBase ;
     VeraList_VmtCoverageGroup  m_cgList ;
     VeraListIterator_VmtCoverageGroup  m_cgIter ;
     VmtModel  m_modelRef ;
     integer  m_reportLogId ;
     string  m_monitorInstName ;
     VmtCoverageData  m_coverageData ;
     integer  m_incrCoverageEnabled ;
     integer  m_incrCoverageDataLoaded ;
     integer  m_hideReadOnly ;
     task new ();
endtask 
     function string getType ();
endfunction 
     function newCoverageGroup ();
endfunction 
     task enable ();
endtask 
     task clearCpHitCount ();
endtask 
     task setCpHitCountLimit ();
endtask 
     task clearCpHitCountLimit ();
endtask 
     task enableNotification ();
endtask 
     task disableNotification ();
endtask 
     virtual function integer evaluate ();
endfunction 
     task report ();
endtask 
     task writeReport ();
endtask 
     local task write ();
endtask 
     task dump ();
endtask 
     function integer exists ();
endfunction 
     function integer existsIncrCoverageData ();
endfunction 
     task setIncrCoverageEnabled ();
endtask 
     function integer isIncrCoverageEnabled ();
endfunction 
     function integer isIncrCoverageLoaded ();
endfunction 
     function getCPByName ();
endfunction 
     function integer getHitCount ();
endfunction 
     function integer getLoadedHitCount ();
endfunction 
     function integer setHitCount ();
endfunction 
     task loadCoverage ();
endtask 
     task updateCoverageData ();
endtask 
     task saveCoverage ();
endtask 
     task addCoverageDataElement ();
endtask 
     task newCoverageDataElement ();
endtask 
     function firstCG ();
endfunction 
     function nextCG ();
endfunction 
     task hideReadOnly ();
endtask 
     function integer isHideReadOnly ();
endfunction 
 endclass 

class VmtCoverageDataElement  extends VmtModelBase ;
     string  managerName ;
     string  groupName ;
     string  cpName ;
     integer  hitCount ;
     integer  enabled ;
     integer  never_enabled ;
     integer  status ;
     integer  formatError ;
     task new ();
endtask 
     task parseElementLine ();
endtask 
     function string getGroupName ();
endfunction 
     function string getCPName ();
endfunction 
     function integer getHitCount ();
endfunction 
     task setHitCount ();
endtask 
     task dump ();
endtask 
     function integer same ();
endfunction 
     function integer isError ();
endfunction 
 endclass 

class VmtCoverageData  extends VmtModelBase ;
     VmtCoverageDataElement  dataElement [*] ;
     task new ();
endtask 
     task newItem ();
endtask 
     task addItem ();
endtask 
     task addElement ();
endtask 
     function firstElement ();
endfunction 
     function nextElement ();
endfunction 
     task dump ();
endtask 
     function integer exists ();
endfunction 
     function integer getHitCount ();
endfunction 
     task setHitCount ();
endtask 
 endclass 

class VeraListNodeVmtCoverageGroup  ;
     VmtCoverageGroup  _VERA_List_Node_Data_ ;
     VeraListNodeVmtCoverageGroup  _VERA_List_Node_m_next_ ;
     VeraListNodeVmtCoverageGroup  _VERA_List_Node_m_prev_ ;
     function data ();
endfunction 
 endclass 

class VeraListIterator_VmtCoverageGroup  ;
     VeraListNodeVmtCoverageGroup  _VERA_List_Iterator_M_node_ ;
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

class VeraList_VmtCoverageGroup  extends _Synopsys_Vera_List_ ;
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

class VmtInsertBeginTransactionMarkerCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_transaction_handle ;
     VmtIntegerArg  m_notifyId ;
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

class VmtInsertEndTransactionMarkerCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_transaction_handle ;
     VmtIntegerArg  m_notifyId ;
     VmtCmd  m_command ;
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

class VmtInsertEndProtocolTransactionMarkerCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_transaction_handle ;
     VmtIntegerArg  m_notifyEnabled ;
     VmtIntegerArg  m_notifyId ;
     VmtCmd  m_command ;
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

class VmtInsertCreateNotificationMarkerCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_notifyId ;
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

class VmtXactModel  extends VmtModel ;
     VmtTransaction  m_transactions [*] ;
     VmtPayload  m_payloads [*] ;
     VmtTransactionInfo  m_xactInfos [*] ;
     integer  m_throttleActive ;
     integer  m_lowThrottleLimit ;
     integer  m_highThrottleLimit ;
     integer  m_playback ;
     integer  m_playbackChecked ;
     integer  m_playbackDataFile ;
     integer  m_preRandomized ;
     VmtCoverageManager  m_coverageManager ;
     VmtCoverageGroup  m_coverageGroups [*] ;
     integer  m_firstAvailableCGIndex ;
     string  m_incrcovFileName ;
     vmm_channel_class  m_xactChannel [*] ;
     integer  m_cmInUse [*] ;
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
     virtual function integer executeTransaction ();
endfunction 
     local task logXact ();
endtask 
     virtual task channelManager ();
endtask 
     virtual local function integer mapXact ();
endfunction 
     task insertBeginTransactionMarker ();
endtask 
     task insertEndTransactionMarker ();
endtask 
     task insertEndProtocolTransactionMarker ();
endtask 
     task insertStartTransactionMarker ();
endtask 
     task insertCreateNotificationMarker ();
endtask 
     task execTransactionMarker ();
endtask 
     virtual task execEndProtocolTransactionMarker ();
endtask 
     task startTransactions ();
endtask 
     virtual function integer addTransaction ();
endfunction 
     virtual task removeTransaction ();
endtask 
     virtual function getTransaction ();
endfunction 
     virtual function integer addPayload ();
endfunction 
     virtual function getPayload ();
endfunction 
     virtual function integer addTransactionInfo ();
endfunction 
     virtual task removeTransactionInfo ();
endtask 
     virtual function getTransactionInfo ();
endfunction 
     function integer isTransactionStopped ();
endfunction 
     protected task enableThrotteling ();
endtask 
     protected task disableThrotteling ();
endtask 
     protected task setThrottleLimit ();
endtask 
     function integer getLowThrottleLimit ();
endfunction 
     function integer getHighThrottleLimit ();
endfunction 
     virtual local function integer validThrottleLimits ();
endfunction 
     task execSetThrottleLimit ();
endtask 
     task incActiveTransactionCount ();
endtask 
     task waitForThrotteling ();
endtask 
     function integer isInPlaybackMode ();
endfunction 
     function string getNextPlaybackData ();
endfunction 
     task setPreRandomized ();
endtask 
     function integer isPreRandomized ();
endfunction 
     function getCoverageManager ();
endfunction 
     virtual function integer addCoverageGroup ();
endfunction 
     virtual task removeCoverageGroup ();
endtask 
     virtual function getCoverageGroup ();
endfunction 
     function getNotifyEvent ();
endfunction 
     function integer getCpHandleByName ();
endfunction 
     virtual function integer getMaxBitvecSize ();
endfunction 
     task register_callback ();
endtask 
 endclass 

class VmtXactModelCallbacks  extends VmtModelCallbacks ;
     virtual task post_channel_VmtXact_get ();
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

class SataModel  extends VmtModel ;
 endclass 

class SataDeviceModel  extends SataModel ;
 endclass 

class SataDeviceInternal  extends SataDeviceModel ;
 endclass 

class SataDevice  extends SataDeviceInternal ;
     static integer  SATA_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_BUFF_DATA_PATTERN_NOTIFY_ID ;
     static integer  SATA_MSGID_FATAL_INTERNAL_NOTIFY_ID ;
     static integer  SATA_MSGID_CODEC_ERROR_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_CONFIG_PARAM_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_CONFIG_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_CONFIG_NC_AFTER_START_NOTIFY_ID ;
     static integer  SATA_MSGID_CONFIG_NC_ERROR_INJ_NOTIFY_ID ;
     static integer  SATA_MSGID_CONFIG_ERROR_INJ_MODE_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_INT_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_BUF_ATTR_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_FRAME_BUFFER_INDEX_NOTIFY_ID ;
     static integer  SATA_MSGID_ISSUE_RESET_BEFORE_START_NOTIFY_ID ;
     static integer  SATA_MSGID_ILLEGAL_BUFFER_USAGE_NOTIFY_ID ;
     static integer  SATA_MSGID_ILLEGAL_CONFIG_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_STATE_CHANGE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_RCVD_WORD_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_RCVD_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_RCVD_ODD_NUM_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_RCVD_NUM_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ALIGN_OVERDUE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_NOT_READY_RX_INACTIVE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_TXD_WORD_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_TXD_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_NOT_READY_TX_INACTIVE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_STATE_CHANGE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_AWAIT_ALIGN_TIMEOUT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_LINK_REQUESTED_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_DEV_TIMEOUT_IN_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_ASYNC_RESET_DETECTED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_ASYNC_NONEX_DETECTED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ENTERING_PM_MODE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_EXITING_PM_MODE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ENTERING_BIST_MODE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_PM_WAKE_RETRY_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_SPD_REDUCE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_SPD_CANNOT_REDUCE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_MON_HOST_START_FIRST_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_MON_DEV_START_FIRST_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_MON_HOST_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_MON_DEV_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_LINK_REQUESTED_DISCONNECT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ILLEGAL_VALUE_ON_SPEED_PORT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_STARTED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_STATE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_NON_DIALTONE_IN_AWAIT_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_NON_DIALTONE_TIMEOUT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_DIALTONE_SENT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_THREE_NON_ALIGNS_DETECTED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_EXTENDED_INACTIVITY_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_MON_DEV_TIMEOUT_IN_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ILLEGAL_OOB_SEQ_STATE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_DIALTONE_TERMINATED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_REALIGNING_DWORD_BOUNDARY_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEND_ALIGN_COUNT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_IGNORING_NONEX_DURING_SPEED_NEGOTIATION_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_FIS_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PRIMITIVE_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_STATE_TRANSITION_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_INVALID_DWORD_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_INCORRECT_DISPARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BAD_RECEIVED_FRAME_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BAD_RECEIVED_CRC_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_SYNC_ESCAPE_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PHYNRDY_ESCAPE_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_REPEATS_BEFORE_CONT_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_ILLEGAL_CONT_USAGE_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_TRANSMIT_FAILED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_HOST_BACKS_OFF_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_RESET_ASSERTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PHY_RECEIVE_INFO_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PHY_TRANSMIT_INFO_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_WAKE_UP_ASSERTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_FIS_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PRIM_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PRIM_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMREQ_P_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMREQ_S_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMACK_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMNAK_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMREQ_P_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMREQ_S_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMACK_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMNAK_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_LOOPBACK_DATA_MISMATCH_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_ACTIVATE_DWORD_1_PARITY_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_RCVD_DWORD_WITH_INVALID_PARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_PATTERN_RUNNING_DISPARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_ACTIVATE_DWORD_1_RCVD_WITH_INCORRECT_PARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_ACTIVATE_DWORD_1_RCVD_WITH_CORRECT_PARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_FET_RESP_MODE_CONT_DISABLED_NOTIFY_ID ;
     static integer  SATA_MSGID_END_OF_FRAME_NOTIFY_ID ;
     static integer  SATA_MSGID_END_OF_TRANSACTION_NOTIFY_ID ;
     static integer  SATA_MSGID_ILLEGAL_CDB_FIELD_NOTIFY_ID ;
     static integer  SATA_MSGID_UNSUPPORTED_ATAPI_CMD_NOTIFY_ID ;
     static integer  SATA_MSGID_ATAPI_TERM_CMD_RCVD_DURING_IMMED_PROCESSING_NOTIFY_ID ;
     static integer  SATA_MSGID_ATAPI_CMD_RCVD_DURING_IMMED_PROCESSING_NOTIFY_ID ;
     static integer  SATA_MSGID_INJECTING_PRIMITIVE_ERROR_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_NOT_ENABLED_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_WITHOUT_PRIOR_NOTIFY_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_TRANSFER_ABORTED_NOTIFY_ID ;
     static integer  SATA_MSGID_ILLEGAL_CURR_TRANSFER_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_TIMEOUT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_POWER_UP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_READY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_IN_EXEC_DIAGNOSTIC_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_TRANSMITING_EXEC_DIAGNOSTIC_STATUS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_IDLE_STATE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_START_RECEIVE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SDB_REQ_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NATIVE_QUEUED_CMD_READY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_IGNORE_COMWAKE_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_COMWAKE_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_DATA_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_WAITING_FOR_DATA_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_DATA_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_REG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_COM_INIT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_RESET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_FIS_DURING_POWER_UP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NONDATA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_EXECUTING_NON_DATA_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NON_DATA_COMMAND_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_PIOIN_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_PIOOUT_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_EXECUTING_PIO_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PIO_COMMAND_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NUM_DWORDS_CNT_WRONG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_PIO_SETUP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_DMA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DMA_COMMAND_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_QUEUEING_LEGACY_DMA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PROCESSING_LEGACY_DMA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITING_DMA_ACTIVATE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_WAITING_FOR_DATA_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_BUS_REL_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_REG_FIS_INVALID_COMMAND_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_FIS_TRANSMISSION_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RETRANSMITING_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_INPUT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_RESP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DMA_TAG_IN_PROCESS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_R_ERR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_BUFFER_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NULL_BUFFER_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SYNC_ESCAPE_NOTIFY_ID ;
     static integer  SATADEVICE_RCVD_RERR_RETRANSMITING_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_RCVD_ILLEGAL_FIS_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_RCVD_ILLEGAL_FIS_EXP_NONE_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_HANDSHAKE_RESP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_VSF_MODE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SYNC_ESCAPE_DURING_TX_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_UNKNOWN_BUF_TYPE_IN_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_BUF_HANDLE_IN_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_BUF_FIX_ATTR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_FUNCTIONALITY_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_UNKNOWN_BUF_ATTR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_SERVICE_DMA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_DWDELAY_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_TAG_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CMD_NOT_IMPLEMENTED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NONQ_CMD_DURING_Q_CMD_PROCESSING_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_NCQ_TAG_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NCQ_SDB_FOR_MULTIPLE_CMDS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NONDATA_CMD_EXECUTE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PIO_CMD_EXECUTE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DATA_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TX_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_REG_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PACKET_CMD_EXECUTE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RX_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TAG_IN_PROCESS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_QUEUE_FULL_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_DMA_CMD_TAG_ALREADY_IN_PROCESS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_SERVICE_CMD_Q_EMPTY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_SERVICE_NO_CMD_READY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NO_QUEUE_RESPONSE_SET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NON_QUEUED_CMD_DURING_LEGACY_DMA_QUEUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_PACKET_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_SERVICE_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PACKET_CMD_NUM_DWORDS_CNT_WRONG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NON_FPDMA_CMD_DURING_FPDMA_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_READ_LOG_EXT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_FPDMA_QUEUE_FULL_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NON_READ_LOG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_READ_LOG_DMA_EXT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_HOST_DENIED_PM_REQ_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_COMWAKE_SEQ_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RESET_SEQ_DURING_PM_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_REQ_PM_MODE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_REQ_PM_MODE_RCVD_XRDY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTED_PM_REQ_WAITING_HOST_DECISION_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_IN_PM_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_BIST_ACTIVATE_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_UNSUPPORTED_BIST_MODE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_BIST_ACTIVATE_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_BIST_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_BIST_PATTERN_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_BIST_TRANSMIT_BUFFER_EMPTY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_BIST_TRANSMIT_BUFFER_ILLEGAL_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_ERROR_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_ERR_INJ_FIS_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_ERR_INJ_PRIMITIVE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INJECT_ERROR_NOT_ISSUED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_SOFT_RESET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SOFT_RESET_CLEARED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SOFT_RESET_NOT_CLEARED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_SRST_AND_C_BIT_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DISCONNECT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_CMD_RESET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INJECTING_HANDSHAKE_ERROR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RECEIVED_NON_QUEUED_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NON_QUEUED_CMD_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RECEIVED_QUEUED_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_QUEUED_CMD_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_STREAMING_FPDMA_QUEUED_CMD_TIMEOUT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_STREAMING_FPDMA_QUEUED_CMD_TIMEOUT_ERROR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NCQ_QUEUE_MANAGEMENT_ABORT_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NCQ_QUEUE_MANAGEMENT_DEADLINE_HANDLING_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_NCQ_QUEUE_MANAGEMENT_ABORT_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_NCQ_QUEUE_MANAGEMENT_ABORT_TAG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_UNSUPPORTED_NCQ_QUEUE_MANAGEMENT_SUBCOMMAND_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NCQ_QUEUE_MANAGEMENT_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_ILLEGAL_SEND_HANDSHAKE_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_HANDSHAKE_RECEIVED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_VSF_MODE_ENABLED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_VSF_MODE_DISABLED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_VSF_COMMAND_IGNORED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_USE_OF_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_ILLEGAL_FIS_NUM_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_FIS_NUM_OMITTED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_INCORRECT_FIS_LENGTH_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_INCORRECT_FIS_LENGTH_PIO_XFER_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_FIS_LENGTH_GREATER_THAN_DATA_BLOCK_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_NOT_COVERING_TRANSFER_LENGTH_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_CDB_RCVD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_USING_CMD_COMPLETE_BUFFER_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_INCORRECT_TRANSFER_COUNT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_TRANSFER_COUNT_IGNORED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_IMMED_PROCESSING_DONE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_INVALID_CMD_IN_PACKET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DRQ_BLOCK_LENGTH_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_DRQ_BLOCK_LENGTH_NOTIFY_ID ;
     task new ();
endtask 
     task send_com_init ();
endtask 
     task set_response_data ();
endtask 
     task set_qdma_response ();
endtask 
     task send_partial ();
endtask 
     task send_slumber ();
endtask 
     task send_com_wake ();
endtask 
     task send_bist_activate ();
endtask 
     task inject_error ();
endtask 
     task send_fis ();
endtask 
     task device_disconnect ();
endtask 
     task send_handshake ();
endtask 
     task vendor_specific_fis_mode ();
endtask 
     task set_phy_tx_dword ();
endtask 
     task inject_primitive_error ();
endtask 
     task insert_fis ();
endtask 
     function string getSuiteLicVer ();
endfunction 
     task set_buffer_data ();
endtask 
     task get_buffer_data ();
endtask 
     task set_buffer_default_pattern ();
endtask 
     task get_buffer_default_pattern ();
endtask 
     task fill_buffer_data ();
endtask 
     task new_buffer ();
endtask 
     task copy_buffer ();
endtask 
     task set_buffer_attr_bitvec ();
endtask 
     task get_buffer_attr_bitvec ();
endtask 
     task set_buffer_attr_int ();
endtask 
     task get_buffer_attr_int ();
endtask 
     task delete_buffer ();
endtask 
     task set_ncq_response ();
endtask 
     task set_ncq_processing_delays ();
endtask 
     task get_ncq_processing_delays ();
endtask 
     task set_data_fis_config ();
endtask 
     task set_data_fis_length ();
endtask 
     task get_data_fis_length ();
endtask 
     task set_atapi_response ();
endtask 
     task set_mem_dword ();
endtask 
     task fill_mem ();
endtask 
     task get_mem_dword ();
endtask 
     task block_stream ();
endtask 
     task sync_stream ();
endtask 
     task get_config_param ();
endtask 
     task set_config_param ();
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
     task open_log ();
endtask 
     task close_log ();
endtask 
     task enable_log ();
endtask 
     task disable_log ();
endtask 
 endclass 

class dw_vip_sata_device_rvm_callbacks  extends vmm_xactor_callbacks ;
     virtual task post_transport_input_channel_get ();
endtask 
     virtual task pre_transport_output_channel_put ();
endtask 
     virtual task post_transport_response_channel_get ();
endtask 
     virtual task post_link_input_channel_get ();
endtask 
     virtual task pre_link_output_channel_put ();
endtask 
     virtual task post_link_response_channel_get ();
endtask 
     virtual task post_phy_input_channel_get ();
endtask 
     virtual task link_rx_traffic ();
endtask 
     virtual task link_tx_traffic ();
endtask 
     virtual task phy_tx_traffic ();
endtask 
     virtual task transport_started ();
endtask 
     virtual task transport_input_channel_cov ();
endtask 
     virtual task transport_output_channel_cov ();
endtask 
     virtual task transport_response_channel_cov ();
endtask 
     virtual task link_input_channel_cov ();
endtask 
     virtual task link_output_channel_cov ();
endtask 
     virtual task link_response_channel_cov ();
endtask 
     virtual task phy_input_channel_cov ();
endtask 
 endclass 

class dw_vip_sata_device_rvm  extends dw_vip_gasket_rvm ;
     dw_vip_sata_device_transport_transaction_channel  m_oTransportInputChan ;
     dw_vip_sata_device_transport_response_transaction_channel  m_oTransportOutputChan ;
     dw_vip_sata_device_transport_response_transaction_channel  m_oTransportResponseChan ;
     dw_vip_sata_device_transport_response_transaction  m_oTransportOutputFactory ;
     dw_vip_sata_link_transaction_channel  m_oLinkInputChan ;
     dw_vip_sata_link_transaction_channel  m_oLinkOutputChan ;
     dw_vip_sata_device_link_response_transaction_channel  m_oLinkResponseChan ;
     dw_vip_sata_link_transaction  m_oLinkOutputFactory ;
     dw_vip_sata_device_link_tx_exception_list  m_oLinkTxExceptionListFactory ;
     dw_vip_sata_device_link_rx_exception_list  m_oLinkRxExceptionListFactory ;
     dw_vip_sata_phy_transaction_channel  m_oPhyInputChan ;
     dw_vip_sata_configuration  m_oVipCfg ;
     integer  m_nCurrTransportXactHandle ;
     integer  m_nCurrTransportXactHandleCycle ;
     integer  m_nCurrLinkXactHandle ;
     integer  m_nCurrLinkXactHandleCycle ;
     dw_vip_sata_device_transport_response_transaction  m_oCurrentTransportXact ;
     dw_vip_sata_device_transport_response_transaction  m_oQueuedTransportXactHandles [*] ;
     integer  m_nTxFis ;
     integer  m_nRxFis ;
     integer  m_nTxPhy ;
     event  m_evTransportTransactionUpdated ;
     static integer  SATA_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_BUFF_DATA_PATTERN_NOTIFY_ID ;
     static integer  SATA_MSGID_FATAL_INTERNAL_NOTIFY_ID ;
     static integer  SATA_MSGID_CODEC_ERROR_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_CONFIG_PARAM_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_CONFIG_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_CONFIG_NC_AFTER_START_NOTIFY_ID ;
     static integer  SATA_MSGID_CONFIG_NC_ERROR_INJ_NOTIFY_ID ;
     static integer  SATA_MSGID_CONFIG_ERROR_INJ_MODE_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_INT_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_BUF_ATTR_NOTIFY_ID ;
     static integer  SATA_MSGID_INVALID_FRAME_BUFFER_INDEX_NOTIFY_ID ;
     static integer  SATA_MSGID_ISSUE_RESET_BEFORE_START_NOTIFY_ID ;
     static integer  SATA_MSGID_ILLEGAL_BUFFER_USAGE_NOTIFY_ID ;
     static integer  SATA_MSGID_ILLEGAL_CONFIG_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_STATE_CHANGE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_RCVD_WORD_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_RCVD_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_RCVD_ODD_NUM_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_RCVD_NUM_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ALIGN_OVERDUE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_NOT_READY_RX_INACTIVE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_TXD_WORD_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_TXD_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_NOT_READY_TX_INACTIVE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_STATE_CHANGE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_AWAIT_ALIGN_TIMEOUT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_LINK_REQUESTED_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_DEV_TIMEOUT_IN_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_ASYNC_RESET_DETECTED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_ASYNC_NONEX_DETECTED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ENTERING_PM_MODE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_EXITING_PM_MODE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ENTERING_BIST_MODE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_PM_WAKE_RETRY_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_SPD_REDUCE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_SPD_CANNOT_REDUCE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_MON_HOST_START_FIRST_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_MON_DEV_START_FIRST_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_MON_HOST_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_MON_DEV_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_LINK_REQUESTED_DISCONNECT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ILLEGAL_VALUE_ON_SPEED_PORT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_STARTED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEQ_STATE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_NON_DIALTONE_IN_AWAIT_ALIGN_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_NON_DIALTONE_TIMEOUT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_DIALTONE_SENT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_THREE_NON_ALIGNS_DETECTED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_EXTENDED_INACTIVITY_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_MON_DEV_TIMEOUT_IN_RESET_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_ILLEGAL_OOB_SEQ_STATE_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_DIALTONE_TERMINATED_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_REALIGNING_DWORD_BOUNDARY_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_OOB_SEND_ALIGN_COUNT_NOTIFY_ID ;
     static integer  SATA_MSGID_PHY_IGNORING_NONEX_DURING_SPEED_NEGOTIATION_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_FIS_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PRIMITIVE_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_STATE_TRANSITION_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_INVALID_DWORD_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_INCORRECT_DISPARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BAD_RECEIVED_FRAME_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BAD_RECEIVED_CRC_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_SYNC_ESCAPE_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PHYNRDY_ESCAPE_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_REPEATS_BEFORE_CONT_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_ILLEGAL_CONT_USAGE_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_TRANSMIT_FAILED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_HOST_BACKS_OFF_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_RESET_ASSERTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PHY_RECEIVE_INFO_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PHY_TRANSMIT_INFO_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_WAKE_UP_ASSERTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_FIS_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PRIM_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PRIM_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMREQ_P_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMREQ_S_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMACK_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMNAK_RECEIVED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMREQ_P_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMREQ_S_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMACK_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_PM_PMNAK_TRANSMITTED_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_LOOPBACK_DATA_MISMATCH_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_ACTIVATE_DWORD_1_PARITY_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_RCVD_DWORD_WITH_INVALID_PARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_PATTERN_RUNNING_DISPARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_ACTIVATE_DWORD_1_RCVD_WITH_INCORRECT_PARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_ACTIVATE_DWORD_1_RCVD_WITH_CORRECT_PARITY_NOTIFY_ID ;
     static integer  SATA_MSGID_LINK_BIST_FET_RESP_MODE_CONT_DISABLED_NOTIFY_ID ;
     static integer  SATA_MSGID_END_OF_FRAME_NOTIFY_ID ;
     static integer  SATA_MSGID_END_OF_TRANSACTION_NOTIFY_ID ;
     static integer  SATA_MSGID_ILLEGAL_CDB_FIELD_NOTIFY_ID ;
     static integer  SATA_MSGID_UNSUPPORTED_ATAPI_CMD_NOTIFY_ID ;
     static integer  SATA_MSGID_ATAPI_TERM_CMD_RCVD_DURING_IMMED_PROCESSING_NOTIFY_ID ;
     static integer  SATA_MSGID_ATAPI_CMD_RCVD_DURING_IMMED_PROCESSING_NOTIFY_ID ;
     static integer  SATA_MSGID_INJECTING_PRIMITIVE_ERROR_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_NOT_ENABLED_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_WITHOUT_PRIOR_NOTIFY_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_TRANSFER_ABORTED_NOTIFY_ID ;
     static integer  SATA_MSGID_ILLEGAL_CURR_TRANSFER_VALUE_NOTIFY_ID ;
     static integer  SATA_MSGID_INSERT_FIS_TIMEOUT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_POWER_UP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_READY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_IN_EXEC_DIAGNOSTIC_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_TRANSMITING_EXEC_DIAGNOSTIC_STATUS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_IDLE_STATE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_START_RECEIVE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SDB_REQ_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NATIVE_QUEUED_CMD_READY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_IGNORE_COMWAKE_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_COMWAKE_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_DATA_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_WAITING_FOR_DATA_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_DATA_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_REG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_COM_INIT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_RESET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_FIS_DURING_POWER_UP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NONDATA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_EXECUTING_NON_DATA_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NON_DATA_COMMAND_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_PIOIN_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_PIOOUT_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_EXECUTING_PIO_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PIO_COMMAND_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NUM_DWORDS_CNT_WRONG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_PIO_SETUP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_DMA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DMA_COMMAND_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_QUEUEING_LEGACY_DMA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PROCESSING_LEGACY_DMA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITING_DMA_ACTIVATE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_WAITING_FOR_DATA_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTING_BUS_REL_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_REG_FIS_INVALID_COMMAND_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_FIS_TRANSMISSION_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RETRANSMITING_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_INPUT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_RESP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DMA_TAG_IN_PROCESS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_R_ERR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_BUFFER_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NULL_BUFFER_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SYNC_ESCAPE_NOTIFY_ID ;
     static integer  SATADEVICE_RCVD_RERR_RETRANSMITING_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_RCVD_ILLEGAL_FIS_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_RCVD_ILLEGAL_FIS_EXP_NONE_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_HANDSHAKE_RESP_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_VSF_MODE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SYNC_ESCAPE_DURING_TX_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_UNKNOWN_BUF_TYPE_IN_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_BUF_HANDLE_IN_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_BUF_FIX_ATTR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_FUNCTIONALITY_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_UNKNOWN_BUF_ATTR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_SERVICE_DMA_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_DWDELAY_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_TAG_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CMD_NOT_IMPLEMENTED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NONQ_CMD_DURING_Q_CMD_PROCESSING_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_NCQ_TAG_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NCQ_SDB_FOR_MULTIPLE_CMDS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NONDATA_CMD_EXECUTE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PIO_CMD_EXECUTE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DATA_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TX_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_REG_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PACKET_CMD_EXECUTE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RX_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TAG_IN_PROCESS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_QUEUE_FULL_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_DMA_CMD_TAG_ALREADY_IN_PROCESS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_SERVICE_CMD_Q_EMPTY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_SERVICE_NO_CMD_READY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NO_QUEUE_RESPONSE_SET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NON_QUEUED_CMD_DURING_LEGACY_DMA_QUEUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_PACKET_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_SERVICE_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_PACKET_CMD_NUM_DWORDS_CNT_WRONG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NON_FPDMA_CMD_DURING_FPDMA_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_READ_LOG_EXT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_FPDMA_QUEUE_FULL_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NON_READ_LOG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_READ_LOG_DMA_EXT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_HOST_DENIED_PM_REQ_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_COMWAKE_SEQ_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RESET_SEQ_DURING_PM_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_REQ_PM_MODE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_REQ_PM_MODE_RCVD_XRDY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_TRANSMITTED_PM_REQ_WAITING_HOST_DECISION_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DEVICE_IN_PM_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_BIST_ACTIVATE_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_UNSUPPORTED_BIST_MODE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_BIST_ACTIVATE_FIS_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_BIST_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_BIST_PATTERN_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_BIST_TRANSMIT_BUFFER_EMPTY_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_BIST_TRANSMIT_BUFFER_ILLEGAL_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_ERROR_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_ERR_INJ_FIS_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_ERR_INJ_PRIMITIVE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INJECT_ERROR_NOT_ISSUED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_SOFT_RESET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SOFT_RESET_CLEARED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_SOFT_RESET_NOT_CLEARED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_SRST_AND_C_BIT_VALUE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DISCONNECT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_CMD_RESET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INJECTING_HANDSHAKE_ERROR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RECEIVED_NON_QUEUED_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NON_QUEUED_CMD_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RECEIVED_QUEUED_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_QUEUED_CMD_COMPLETE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_STREAMING_FPDMA_QUEUED_CMD_TIMEOUT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_STREAMING_FPDMA_QUEUED_CMD_TIMEOUT_ERROR_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NCQ_QUEUE_MANAGEMENT_ABORT_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_NCQ_QUEUE_MANAGEMENT_DEADLINE_HANDLING_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_NCQ_QUEUE_MANAGEMENT_ABORT_TYPE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_INVALID_NCQ_QUEUE_MANAGEMENT_ABORT_TAG_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_UNSUPPORTED_NCQ_QUEUE_MANAGEMENT_SUBCOMMAND_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_NCQ_QUEUE_MANAGEMENT_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_ILLEGAL_SEND_HANDSHAKE_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_HANDSHAKE_RECEIVED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_VSF_MODE_ENABLED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_VSF_MODE_DISABLED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_VSF_COMMAND_IGNORED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_USE_OF_CMD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_ILLEGAL_FIS_NUM_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_FIS_NUM_OMITTED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_INCORRECT_FIS_LENGTH_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_INCORRECT_FIS_LENGTH_PIO_XFER_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_FIS_LENGTH_GREATER_THAN_DATA_BLOCK_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_CONFIG_DATA_BUFFER_NOT_COVERING_TRANSFER_LENGTH_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_CDB_RCVD_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_USING_CMD_COMPLETE_BUFFER_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_INCORRECT_TRANSFER_COUNT_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_TRANSFER_COUNT_IGNORED_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ATAPI_IMMED_PROCESSING_DONE_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_RCVD_INVALID_CMD_IN_PACKET_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_DRQ_BLOCK_LENGTH_NOTIFY_ID ;
     static integer  SATADEVICE_MSGID_ILLEGAL_DRQ_BLOCK_LENGTH_NOTIFY_ID ;
     task new ();
endtask 
     function getSataDevice ();
endfunction 
     virtual task setMemoryDword ();
endtask 
     virtual task getMemoryDword ();
endtask 
     virtual task fillMemory ();
endtask 
     task open_log ();
endtask 
     task close_log ();
endtask 
     task enable_log ();
endtask 
     task disable_log ();
endtask 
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
     protected task post_transport_input_channel_get ();
endtask 
     protected task pre_transport_output_channel_put ();
endtask 
     protected task post_transport_response_channel_get ();
endtask 
     protected task post_link_input_channel_get ();
endtask 
     protected task pre_link_output_channel_put ();
endtask 
     protected task post_link_response_channel_get ();
endtask 
     protected task post_phy_input_channel_get ();
endtask 
     protected task link_rx_traffic ();
endtask 
     protected task link_tx_traffic ();
endtask 
     protected task phy_tx_traffic ();
endtask 
     protected task transport_started ();
endtask 
     virtual protected task doPostChanGet ();
endtask 
     virtual protected task doPreChanPut ();
endtask 
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected function integer mapTransportTransaction ();
endfunction 
     virtual protected function integer mapTransportResponseTransaction ();
endfunction 
     virtual protected function integer mapLinkTransaction ();
endfunction 
     virtual protected function integer mapLinkResponseTransaction ();
endfunction 
     virtual protected function integer mapPhyTransaction ();
endfunction 
     virtual protected task mapRegH2dFis ();
endtask 
     virtual protected task mapRegD2hFis ();
endtask 
     virtual protected task mapSetDeviceBitsFis ();
endtask 
     virtual protected task mapDmaSetupFis ();
endtask 
     virtual protected task mapBistActivateFis ();
endtask 
     virtual protected task mapPioSetupFis ();
endtask 
     virtual protected task mapDataFis ();
endtask 
     virtual protected task mapVsfFis ();
endtask 
     virtual protected task mapToTransaction ();
endtask 
     virtual protected task mapToLinkTransaction ();
endtask 
     virtual protected task mapToRegH2dFis ();
endtask 
     virtual protected task mapToRegD2hFis ();
endtask 
     virtual protected task mapToSetDeviceBitsFis ();
endtask 
     virtual protected task mapToDmaSetupFis ();
endtask 
     virtual protected task mapToBistActivateFis ();
endtask 
     virtual protected task mapToPioSetupFis ();
endtask 
     virtual protected task mapToDataFis ();
endtask 
     virtual protected task mapToVsfFis ();
endtask 
     virtual protected task setMaxActiveChanMgr ();
endtask 
     local function integer getValidXactHandle ();
endfunction 
     virtual protected task manageChan ();
endtask 
     virtual task finishXact_t ();
endtask 
     virtual protected function integer mapMsgTypeToRvmType ();
endfunction 
     virtual protected function integer mapMsgTypeToRvmSeverity ();
endfunction 
     local task trackFisTransmission ();
endtask 
     local task trackPhyTransmission ();
endtask 
     local task mapTxExceptions ();
endtask 
     local task mapRxExceptions ();
endtask 
     local task UpdateTransportTransaction ();
endtask 
 endclass 


endpackage
