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

package AxiMaster_rvm;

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
typedef enum{
     DW_VIP_AXI_PORT_TYPE_MSTR_ENUM_VALUE=0,
     DW_VIP_AXI_PORT_TYPE_SLV_ENUM_VALUE=1,
     DW_VIP_AXI_PORT_TYPE_ICM_ENUM_VALUE=2,
     DW_VIP_AXI_PORT_TYPE_SYS_MSTR_ENUM_VALUE=3
} DW_VIP_AXI_PORT_TYPE_ENUM;
typedef enum{
     DW_VIP_AXI_ADDR_CH_XFER_TYPE_ENUM_VALUE=0,
     DW_VIP_AXI_READ_CH_XFER_TYPE_ENUM_VALUE=1,
     DW_VIP_AXI_WRITE_CH_XFER_TYPE_ENUM_VALUE=2,
     DW_VIP_AXI_RESP_CH_XFER_TYPE_ENUM_VALUE=3
} DW_VIP_AXI_CH_XFER_TYPE_ENUM;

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
typedef class AxiAddressRange ;
typedef class AxiSlaveRange ;
typedef class AxiArbThreeTierCfg ;
typedef class AxiArbSchemeCfg ;
typedef class dw_vip_axi_configuration ;
typedef class dw_vip_axi_port_configuration ;
typedef class dw_vip_axi_system_model_configuration ;
typedef class dw_vip_axi_port_model_configuration ;
typedef class dw_vip_axi_bus_configuration ;
typedef class dw_vip_axi_bus_architecture_configuration ;
typedef class AxiXferTimingInfo ;
typedef class dw_vip_axi_transaction ;
typedef class dw_vip_axi_transaction_channel ;
typedef class AxiMatchMgr ;
typedef class AxiMatchObj ;
typedef class AxiTransactionInternal ;
typedef class AxiSigMatch ;
typedef class AxiXact ;
typedef class AxiLib ;
typedef class AxiBufferMgr ;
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
typedef class AxiBitVectorArg10 ;
typedef class AxiModel ;
typedef class AxiSystemModel ;
typedef class AxiSystemActivityModel ;
typedef class AxiRequestModel ;
typedef class AxiResponseModel ;
typedef class dw_vip_axi_model_rvm ;
typedef class VmtCommandDispatch ;
typedef class AxiMasterTransactionInternal ;
typedef class AxiMasterBuffer ;
typedef class VeraListNodeAxiMasterBuffer ;
typedef class VeraListIterator_AxiMasterBuffer ;
typedef class VeraList_AxiMasterBuffer ;
typedef class AxiMasterBuffer_channel ;
typedef class AxiChXfer ;
typedef class AxiAddrChXfer ;
typedef class AxiReadChXfer ;
typedef class AxiWriteChXfer ;
typedef class AxiRespChXfer ;
typedef class AxiRcvMgr ;
typedef class AxiReceiver ;
typedef class AxiReadChReceiver ;
typedef class AxiRespChReceiver ;
typedef class AxiDriver ;
typedef class AxiAddrChDriver ;
typedef class AxiWriteChDriver ;
typedef class AxiCfgInternalBase ;
typedef class AxiPortConfiguration ;
typedef class AxiSystemModelConfiguration ;
typedef class AxiPortModelConfiguration ;
typedef class AxiIntSlvRange ;
typedef class AxiIntPortCfg ;
typedef class AxiIntSysCfg ;
typedef class AxiIntPortMdlCfg ;
typedef class AxiMstrCfg ;
typedef class AxiMstrPortConnectVars ;
typedef class AxiMstrOutStndngMgr ;
typedef class AxiMstrXmitMgr ;
typedef class AxiMstrRcvMgr ;
typedef class AxiMasterInternalSendXactCmd ;
typedef class AxiMasterBitVectorArg13 ;
typedef class AxiMasterInternal ;
typedef class AxiMaster ;
typedef class dw_vip_axi_master_status ;
typedef class dw_vip_axi_master_transaction ;
typedef class dw_vip_axi_master_transaction_channel ;
typedef class dw_vip_axi_master_extended_transaction ;
typedef class dw_vip_axi_master_rvm ;
typedef class dw_vip_axi_master_rvm_callbacks ;
class _Synopsys_Vera_List_  ;
     static integer  _Synopsys_Vera_List_Id_ ;
     integer  _VERA_List_Id_ ;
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

class AxiAddressRange  ;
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
 endclass 

class AxiSlaveRange  extends AxiAddressRange ;
     integer  m_nSlvIdx ;
     task new ();
endtask 
     virtual function integer getAddrWidth ();
endfunction 
     virtual function string getSlvName ();
endfunction 
     virtual function string getStrDesc ();
endfunction 
 endclass 

class AxiArbThreeTierCfg  ;
     integer  m_nDevCnt ;
     integer  m_nvLowPriTier [*] ;
     integer  m_nvMedPriTier [*] ;
     integer  m_nvHighPriTier [*] ;
     task new ();
endtask 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     function integer isIdIntiers ();
endfunction 
 endclass 

class AxiArbSchemeCfg  ;
     AxiArbThreeTierCfg  m_ovWriteAddrBusArbCfg [*] ;
     AxiArbThreeTierCfg  m_ovReadAddrBusArbCfg [*] ;
     AxiArbThreeTierCfg  m_ovWriteDataBusArbCfg [*] ;
     AxiArbThreeTierCfg  m_ovReadDataBusArbCfg [*] ;
     AxiArbThreeTierCfg  m_ovWriteRespBusArbCfg [*] ;
     task new ();
endtask 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     local function bit compareOneBus ();
endfunction 
 endclass 

class dw_vip_axi_configuration  extends dw_vip_data ;
     typedef enum{
          ADDR_BUS_WIDTH_32=32,
          ADDR_BUS_WIDTH_64=64
     } addr_bus_width_enum;
     typedef enum{
          DATA_BUS_WIDTH_8=8,
          DATA_BUS_WIDTH_16=16,
          DATA_BUS_WIDTH_32=32,
          DATA_BUS_WIDTH_64=64,
          DATA_BUS_WIDTH_128=128,
          DATA_BUS_WIDTH_256=256,
          DATA_BUS_WIDTH_512=512,
          DATA_BUS_WIDTH_1024=1024
     } data_bus_width_enum;
     typedef enum{
          INACTIVE_LOW=0,
          INACTIVE_PREV=1,
          INACTIVE_HIGH=2
     } wstrb_value_enum;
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
          INTERCONNECT_BUS_ARCH_SASD
     } interconnect_bus_architecture_enum;
     typedef enum{
          READ_ADDR_CH=0,
          WRITE_ADDR_CH=1,
          WRITE_DATA_CH=2,
          READ_DATA_CH=3,
          WRITE_RESP_CH=4
     } channel_enum;
     typedef enum{
          MAX_BURST_LENGTH_16=16,
          MAX_BURST_LENGTH_32=32,
          MAX_BURST_LENGTH_64=64,
          MAX_BURST_LENGTH_128=128,
          MAX_BURST_LENGTH_256=256,
          MAX_BURST_LENGTH_512=512,
          MAX_BURST_LENGTH_1024=1024
     } max_burst_length_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     task new ();
endtask 
     virtual task clear ();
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
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
 endclass 

class dw_vip_axi_port_configuration  extends dw_vip_axi_configuration ;
     static vmm_log  m_oSharedLog ;
     integer  m_nPortId ;
     rand integer  m_nIdWidth ;
     rand integer  m_nNumOutstandingXact ;
     rand integer  m_nMaxExclAcc ;
     rand integer  m_nWrIntrlvDepth ;
     rand integer  m_nRdIntrlvDepth ;
     rand VmtBooleanEnum  m_enExclAccSupp ;
     rand integer  m_nAlias ;
     rand VmtBooleanEnum  m_enDefaultAwready ;
     rand VmtBooleanEnum  m_enDefaultArready ;
     rand VmtBooleanEnum  m_enDefaultWready ;
     rand VmtBooleanEnum  m_enDefaultRready ;
     rand VmtBooleanEnum  m_enDefaultBready ;
     rand wstrb_value_enum  m_enWrStrbIdle ;
     rand memory_default_pattern_enum  m_enMemoryDefaultPattern ;
     string  m_sName ;
     rand integer  m_nValidToAwreadyDelay ;
     rand integer  m_nValidToArreadyDelay ;
     rand integer  m_nValidToWreadyDelay ;
     rand integer  m_nValidToRreadyDelay ;
     rand integer  m_nValidToBreadyDelay ;
     rand integer  m_nHighThreshold ;
     rand integer  m_nLowThreshold ;
     rand integer  m_nDelayCycles ;
     rand bit [31:0] m_bvVisibleSlavesOnWriteCh ;
     rand bit [31:0] m_bvVisibleSlavesOnReadCh ;
     integer  m_blSlaveAutoResponse ;
     bit [63:0] m_bvAllowMstIcm ;
     integer  m_nSysMstrNum ;
     integer  m_nMaxDelay ;
     integer  m_nMaxOutOfOrder ;
     integer  m_blLogXact ;
     integer  m_blNotifyXact ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual task setPortId ();
endtask 
     virtual function integer getPortId ();
endfunction 
     virtual task setLogXact ();
endtask 
     virtual function integer getLogXact ();
endfunction 
     virtual task setNotifyXact ();
endtask 
     virtual function integer getNotifyXact ();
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
     virtual function bit is_valid ();
endfunction 
 endclass 

class dw_vip_axi_system_model_configuration  extends dw_vip_axi_configuration ;
     integer  m_nMstrCnt ;
     integer  m_nSlvCnt ;
     integer  m_blUseDefaultMemmap ;
     static vmm_log  m_oSharedLog ;
     rand dw_vip_axi_port_configuration  m_ovMstrCfgs [32] ;
     rand dw_vip_axi_port_configuration  m_ovSlvCfgs [32] ;
     rand integer  m_nMstrIdWidth ;
     dw_vip_axi_port_configuration  m_ovPortCfgs [32] ;
     rand integer  m_nSlvIdWidth ;
     rand addr_bus_width_enum  m_enAddrWidth ;
     rand data_bus_width_enum  m_enDataWidth ;
     rand interconnect_bus_architecture_enum  m_enIcBusArch ;
     dw_vip_axi_bus_architecture_configuration  m_oBusArchCfg ;
     rand VmtBooleanEnum  m_enRcmndDev ;
     rand max_burst_length_enum  m_enMaxBurstLength ;
     VmtBooleanEnum  m_enSidebandEnable ;
     rand VmtBooleanEnum  m_enEnforceCompliant ;
     AxiArbSchemeCfg  m_oArbSchemeCfg ;
     VmtBooleanEnum  m_enHasBicmd ;
     integer  m_nNumIcm ;
     integer  m_nNumSysMstrs ;
     AxiSlaveRange  m_ovRanges ;
     bit [63:0] m_bvvSlaveBaseAddress [32] ;
     integer  m_nRdyWatchdogTimeout ;
     integer  m_nVldWatchdogTimeout ;
     integer  m_nAccWatchdogTimeout ;
     integer  m_nDefaultSlvPortIdx ;
     integer  m_blChkProt ;
     integer  m_blSysLogXact ;
     integer  m_blCovStrictStart ;
     integer  m_blCovStrictInterleave ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual task setMstrCnt ();
endtask 
     virtual function integer getMstrCnt ();
endfunction 
     virtual task setSlvCnt ();
endtask 
     virtual function integer getSlvCnt ();
endfunction 
     virtual task setUseDefaultMemmap ();
endtask 
     virtual function integer getUseDefaultMemmap ();
endfunction 
     virtual task clear ();
endtask 
     virtual task clearMstrPortCfgs ();
endtask 
     virtual task clearSlvPortCfgs ();
endtask 
     function createPortMdlCfg ();
endfunction 
     virtual task addRange ();
endtask 
     virtual function getRange ();
endfunction 
     virtual task clearRanges ();
endtask 
     virtual function integer getRangeCnt ();
endfunction 
     virtual task setSlaveBaseAddress ();
endtask 
     virtual function bit getSlaveBaseAddress ();
endfunction 
     virtual task setRdyWatchdogTimeout ();
endtask 
     virtual function integer getRdyWatchdogTimeout ();
endfunction 
     virtual task setVldWatchdogTimeout ();
endtask 
     virtual function integer getVldWatchdogTimeout ();
endfunction 
     virtual task setAccWatchdogTimeout ();
endtask 
     virtual function integer getAccWatchdogTimeout ();
endfunction 
     virtual task setDefaultSlvPortIdx ();
endtask 
     virtual function integer getDefaultSlvPortIdx ();
endfunction 
     virtual task setChkProt ();
endtask 
     virtual function integer getChkProt ();
endfunction 
     virtual task setSysLogXact ();
endtask 
     virtual function integer getSysLogXact ();
endfunction 
     virtual task setCovStrictInterleave ();
endtask 
     virtual function integer getCovStrictInterleave ();
endfunction 
     virtual task setCovStrictStart ();
endtask 
     virtual function integer getCovStrictStart ();
endfunction 
     virtual function sysOnlyCopy ();
endfunction 
     virtual function allocateRange ();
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
     virtual function bit is_valid ();
endfunction 
     virtual task updateVisibilityFromBusArch ();
endtask 
     virtual task updateArbCfgFromBusArchCfg ();
endtask 
     local function bit validate_between_arbcfg_buscfg ();
endfunction 
 endclass 

class dw_vip_axi_port_model_configuration  extends dw_vip_axi_configuration ;
     dw_vip_axi_system_model_configuration  m_oSysCfg ;
     dw_vip_axi_port_configuration  m_oPortCfg ;
     task new ();
endtask 
     virtual task clear ();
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
 endclass 

class dw_vip_axi_bus_configuration  extends dw_vip_data ;
     integer  m_nBusId ;
     integer  m_nvSrcId [*] ;
     integer  m_nvDestId [*] ;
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
     virtual task clear ();
endtask 
     virtual function integer attach ();
endfunction 
     virtual function integer detach ();
endfunction 
     virtual function integer isIdInArray ();
endfunction 
     virtual function integer isSrcId ();
endfunction 
     function string getSrcIdName ();
endfunction 
     function string getBusName ();
endfunction 
 endclass 

class dw_vip_axi_bus_architecture_configuration  extends dw_vip_data ;
     integer  m_nNumMasters ;
     integer  m_nNumSlaves ;
     dw_vip_axi_bus_configuration  m_ovWriteAddrBusesCfgs [*] ;
     dw_vip_axi_bus_configuration  m_ovReadAddrBusesCfgs [*] ;
     dw_vip_axi_bus_configuration  m_ovWriteDataBusesCfgs [*] ;
     dw_vip_axi_bus_configuration  m_ovReadDataBusesCfgs [*] ;
     dw_vip_axi_bus_configuration  m_ovWriteRespBusesCfgs [*] ;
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
     virtual function integer allocate_buses ();
endfunction 
     virtual function integer attach_to_bus ();
endfunction 
     virtual function integer detach_from_bus ();
endfunction 
     virtual function integer validate_bus_configuration ();
endfunction 
     virtual task clear ();
endtask 
     virtual task getChannelBusesCfg ();
endtask 
     virtual function integer getBusesCnt ();
endfunction 
     virtual task getMasterVisibility ();
endtask 
     virtual function integer findBus ();
endfunction 
     virtual protected task sendMessage ();
endtask 
     virtual protected task sendArchMsg ();
endtask 
     virtual protected task allocate_one_channel_bus ();
endtask 
     local function integer validate_attach_detach_param ();
endfunction 
     virtual function integer isValidSpecificBusId ();
endfunction 
     virtual function integer getChannelFromBusId ();
endfunction 
     local function bit compareOneBus ();
endfunction 
 endclass 

class AxiXferTimingInfo  ;
     integer  m_nValidAssertionCycle ;
     integer  m_nReadyAssertionCycle ;
 endclass 

class dw_vip_axi_transaction  extends dw_vip_data ;
     typedef enum{
          DIR_READ=0,
          DIR_WRITE=1
     } dir_enum;
     typedef enum{
          LENGTH_1=0,
          LENGTH_2=1,
          LENGTH_3=2,
          LENGTH_4=3,
          LENGTH_5=4,
          LENGTH_6=5,
          LENGTH_7=6,
          LENGTH_8=7,
          LENGTH_9=8,
          LENGTH_10=9,
          LENGTH_11=10,
          LENGTH_12=11,
          LENGTH_13=12,
          LENGTH_14=13,
          LENGTH_15=14,
          LENGTH_16=15
     } length_enum;
     typedef enum{
          SIZE_8BIT=0,
          SIZE_16BIT=1,
          SIZE_32BIT=2,
          SIZE_64BIT=3,
          SIZE_128BIT=4,
          SIZE_256BIT=5,
          SIZE_512BIT=6,
          SIZE_1024BIT=7
     } xfer_size_enum;
     typedef enum{
          BURST_FIXED=0,
          BURST_INCR=1,
          BURST_WRAP=2
     } burst_type_enum;
     typedef enum{
          NORMAL=0,
          EXCLUSIVE=1,
          LOCKED=2
     } lock_type_enum;
     typedef enum{
          NON_CACHEABLE_NON_BUFFERABLE=0,
          BUFFERABLE_ONLY=1,
          CACHEABLE_BUT_NO_ALLOC=2,
          CACHEABLE_BUFFERABLE_BUT_NO_ALLOC=3,
          CACHEABLE_WR_THRU_ALLOC_ON_RD_ONLY=6,
          CACHEABLE_WR_BACK_ALLOC_ON_RD_ONLY=7,
          CACHEABLE_WR_THRU_ALLOC_ON_WR_ONLY=10,
          CACHEABLE_WR_BACK_ALLOC_ON_WR_ONLY=11,
          CACHEABLE_WR_THRU_ALLOC_ON_BOTH_RD_WR=14,
          CACHEABLE_WR_BACK_ALLOC_ON_BOTH_RD_WR=15
     } cache_type_enum;
     typedef enum{
          DATA_SECURE_NORMAL=0,
          DATA_SECURE_PRIVILEGED=1,
          DATA_NON_SECURE_NORMAL=2,
          DATA_NON_SECURE_PRIVILEGED=3,
          INSTRUCTION_SECURE_NORMAL=4,
          INSTRUCTION_SECURE_PRIVILEGED=5,
          INSTRUCTION_NON_SECURE_NORMAL=6,
          INSTRUCTION_NON_SECURE_PRIVILEGED=7
     } prot_type_enum;
     typedef enum{
          OKAY=0,
          EXOKAY=1,
          SLVERR=2,
          DECERR=3
     } resp_type_enum;
     typedef enum{
          NO_FORCE=0,
          FORCE_EXOKAY=1,
          FORCE_SLVERR=2,
          FORCE_DECERR=3,
          FORCE_OKAY=4
     } status_error_type_enum;
     bit [63:0] m_bvXactStartTime ;
     AxiXferTimingInfo  m_oAddrXferTimingInfo ;
     AxiXferTimingInfo  m_ovDataXferTimingInfo [*] ;
     AxiXferTimingInfo  m_oRespXferTimingInfo ;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand dir_enum  m_enXactDir ;
     rand length_enum  m_enXactLength ;
     rand xfer_size_enum  m_enXferSize ;
     rand burst_type_enum  m_enXactBurst ;
     rand lock_type_enum  m_enXactLock ;
     rand cache_type_enum  m_enXactCache ;
     rand prot_type_enum  m_enXactProt ;
     rand bit [32-1:0] m_bvAid ;
     rand bit [63:0] m_bvAddr ;
     rand bit [127:0] m_bvvWstrb [*] ;
     rand bit [1023:0] m_bvvData [*] ;
     rand bit [9:0] m_bvXactLength ;
     rand resp_type_enum  m_envResp [*] ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual task display ();
endtask 
     virtual function string psdisplay ();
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
     virtual function string getClassName ();
endfunction 
     virtual protected task copy_data ();
endtask 
     local task alignAddressBasedOnTotalBytes ();
endtask 
     task post_randomize ();
endtask 
 endclass 

class dw_vip_axi_transaction_channel  extends vmm_channel_class ;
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

class AxiMatchMgr  ;
 endclass 

class AxiMatchObj  extends vmm_data ;
     VmtModel  m_oModel ;
     rand vmm_data  m_oResponse ;
     integer  m_nReuseCount ;
     integer  m_nTimeToLive ;
     static VmtLog  m_oLog ;
     AxiMatchObj  m_oPrevMatch ;
     AxiMatchObj  m_oNextMatch ;
     task new ();
endtask 
     task setMatchMgr ();
endtask 
     function getMatchMgr ();
endfunction 
     function getResponse ();
endfunction 
     task setResponse ();
endtask 
     task setReuseCount ();
endtask 
     function integer getReuseCount ();
endfunction 
     task setTimeToLive ();
endtask 
     function integer getTimeToLive ();
endfunction 
     function getMatch ();
endfunction 
     task removeFromList ();
endtask 
     function integer addToList ();
endfunction 
     task setRandomize ();
endtask 
     virtual function copy ();
endfunction 
     task removeThisObject ();
endtask 
     task startTimeOutWatcher ();
endtask 
     function getModel ();
endfunction 
     virtual protected function integer isMatch ();
endfunction 
     virtual protected function copyRespFrom ();
endfunction 
 endclass 

class AxiTransactionInternal  extends vmm_data ;
     static vmm_log  m_oLog ;
     integer  m_blWrite ;
     bit [10-1:0] m_bvAlen ;
     bit [2:0] m_bvAsize ;
     bit [1:0] m_bvAburst ;
     bit [1:0] m_bvAlock ;
     bit [3:0] m_bvAcache ;
     bit [2:0] m_bvAprot ;
     bit [32-1:0] m_bvAid ;
     bit [63:0] m_bvAddr ;
     bit [127:0] m_bvvWstrb [*] ;
     bit [1023:0] m_bvvData [*] ;
     bit [1:0] m_bvvResp [*] ;
     bit [64-1:0] m_bvAddrSideband ;
     bit [64-1:0] m_bvvDataSideband [*] ;
     bit [64-1:0] m_bvBrespSideband ;
     task new ();
endtask 
     virtual task setBitvecAttr ();
endtask 
     virtual function bit getBitvecAttr ();
endfunction 
     virtual task setIntAttr ();
endtask 
     virtual function integer getIntAttr ();
endfunction 
     virtual function copy ();
endfunction 
     virtual protected task sendInvalidPosMsg ();
endtask 
     virtual protected task sendInvalidAttrIntMsg ();
endtask 
     protected task sendInvalidAttrMsg ();
endtask 
     virtual protected task reset ();
endtask 
 endclass 

class AxiSigMatch  extends AxiMatchObj ;
     static VmtLog  m_oLog ;
     integer  m_nCmdHandle ;
     integer  m_nBufHandle ;
     task new ();
endtask 
     virtual task setBitvecAttr ();
endtask 
     virtual function bit getBitvecAttr ();
endfunction 
     virtual task setIntAttr ();
endtask 
     virtual function integer getIntAttr ();
endfunction 
     virtual function copy ();
endfunction 
     virtual protected function integer isMatch ();
endfunction 
     virtual protected function copyRespFrom ();
endfunction 
     task setCmdHandle ();
endtask 
     function integer getCmdHandle ();
endfunction 
     task setBufHandle ();
endtask 
     function integer getBufHandle ();
endfunction 
 endclass 

class AxiXact  extends AxiTransactionInternal ;
     VmtModel  m_modelRef ;
     integer  m_nCmdHandle ;
     integer  m_nBufHandle ;
     task new ();
endtask 
     virtual protected task reset ();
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
     virtual function integer getAttrType ();
endfunction 
     virtual function string attrIdToStr ();
endfunction 
     function getModel ();
endfunction 
     task setCmdHandle ();
endtask 
     function integer getCmdHandle ();
endfunction 
     task setBufHandle ();
endtask 
     function integer getBufHandle ();
endfunction 
     virtual protected task sendInvalidPosMsg ();
endtask 
     virtual protected task sendInvalidAttrIntMsg ();
endtask 
 endclass 

class AxiLib  ;
     task new ();
endtask 
     task gen_next_addr ();
endtask 
     task gen_xfer_addr ();
endtask 
     task getHilLo ();
endtask 
     function integer widthToSize ();
endfunction 
     function integer log2 ();
endfunction 
 endclass 

class AxiBufferMgr  ;
     VmtModel  m_model ;
     vmm_data  m_bufArray [*] ;
     integer  m_nCmdHandleArray [*] ;
     integer  m_nNotifyHandleArray [*] ;
     integer  m_nNotifyHandle ;
     integer  m_nLastAddTime ;
     task new ();
endtask 
     function getModel ();
endfunction 
     function integer addBuffer ();
endfunction 
     function getBuffer ();
endfunction 
     task deleteBuffer ();
endtask 
     function integer addNotifyBuffer ();
endfunction 
     task deleteNotifyBuffers ();
endtask 
     function integer isValidBufHandle ();
endfunction 
     function getAxiXact ();
endfunction 
     function getAxiResp ();
endfunction 
     task mapCmdHandleToBufHandle ();
endtask 
     function integer getBufHandle ();
endfunction 
     task removeBufHandle ();
endtask 
     function integer isValidBufCmdHandle ();
endfunction 
     virtual task execNewBuffer ();
endtask 
     virtual task execCopyBuffer ();
endtask 
     virtual task execDeleteBuffer ();
endtask 
     virtual task execSetBufAttrBitvec ();
endtask 
     virtual task execGetBufAttrBitvec ();
endtask 
     virtual task execSetBufAttrInt ();
endtask 
     virtual task execGetBufAttrInt ();
endtask 
     virtual function integer isAxiXact ();
endfunction 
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

class AxiBitVectorArg10  extends VmtArg ;
     bit [(10-1):0] m_value ;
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

class AxiModel  extends VmtModel ;
     static integer  AXI_MSGID_INVALID_SLV_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MEM_OVERLAP_NOTIFY_ID ;
     static integer  AXI_MSGID_MEMCONFIG_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_SMALL_MEMMAP_PAGE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_END_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_MEMMAP_NOT_PRESENT_NOTIFY_ID ;
     static integer  AXI_MSGID_CLEAR_MEM_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_NOTES_DISABLED_NOTIFY_ID ;
     static integer  AXI_MSGID_CURRENT_MEMCONFIG_NOTIFY_ID ;
     static integer  AXI_MSGID_WAIT_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_END_WAIT_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_HIGH_DURING_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_EARLY_RESET_EXIT_NOTIFY_ID ;
     static integer  AXI_MSGID_DETECTED_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SLAVE_INDEX_NOTIFY_ID ;
     static integer  AXI_MSGID_TRANSACTION_LOGGER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_TRANSACTION_LOGGER_STOP_NOTIFY_ID ;
     static integer  AXI_MSGID_PROTOCOL_CHECKER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_PROTOCOL_CHECKER_STOP_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_INT_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_STR_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_CANT_SET_PARAM_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_CANT_SET_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_CHAIN_INVALID_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_ID_WIDTH_EXCEEDS_IC_MSTR_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_SLV_ID_WIDTH_EXCEEDS_IC_SLV_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_LESS_THAN_IC_MSTR_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_NONZERO_ALIASED_SLV_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_EXCEEDS_NEEDED_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_EXCEEDS_SLV_COUNT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PARAMETER_NOTIFY_ID ;
     static integer  AXI_MSGID_WRONG_CONFIG_ACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_LATE_SET_COV_CLASS_NOTIFY_ID ;
     static integer  AXI_MSGID_COV_CLASS_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_INSTANCE_GROUP_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_TOO_SMALL_NOTIFY_ID ;
     static integer  AXI_MSGID_PORT_ID_WIDTH_EXCEEDS_IC_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_SAME_SYSTEM_MASTER_SPECIFIED_FOR_MULTIPLE_MASTER_PORTS_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MASTERS_NUM_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MASTER_COUNT_FOR_BICMD_NOTIFY_ID ;
     static integer  AXI_MSGID_ICM_COUNT_EQUALS_OR_EXCEEDS_MASTER_COUNT_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MASTER_NUMBER_NOT_SPECIFIED_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_SLV_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_BURST_LEN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXCL_ACC_BURST_LEN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ASIZE_FOR_DATA_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_ASIZE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BURST_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_BURST_CROSSES_4K_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXCL_ACC_CACHE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_CACHE_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_LOCK_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_DECERR_FROM_SLV_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_ENCOUNTERED_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_DATA_ENCOUNTERED_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SYSTEM_MASTER_ON_ICM_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SYSTEM_MASTER_ON_SLV_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_PORT_CONNECTION_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PORT_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_MSTR_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_SLV_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIASED_PORT_CONNECTED_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_BITS_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_INTER_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EARLY_TERM_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_DATA_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_DATA_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_EXCEEDS_DEPTH_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_DATA_OUT_OF_ORDER_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_ADDR_RANGE_OVERLAP_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_BLOCK_DANGER_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_BLOCK_DEADLOCK_NOTIFY_ID ;
     static integer  AXI_MSGID_SURPRISE_RD_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_SURPRISE_WR_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_RESP_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_BLOCK_DANGER_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_BLOCK_DEADLOCK_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_CONSISTENCY_INFO_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_READ_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_WRITE_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_READ_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_WRITE_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_WRITE_RESPONSE_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_ACTIVITY_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_UNSTABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_CHNL_UNSTABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_VALID_COLLISION_NOTIFY_ID ;
     static integer  AXI_MSGID_READY_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_EARLY_LAST_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_LAST_NOTIFY_ID ;
     static integer  AXI_MSGID_HS_RVALID_EARLY_NOTIFY_ID ;
     static integer  AXI_MSGID_HS_BVALID_EARLY_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_UNALIGNED_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_EMPTY_WRITES_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WRITE_NOT_COMPLETED_NOTIFY_ID ;
     static integer  AXI_MSGID_UNSUPPORTED_EXCL_ACC_WRITE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXOKAY_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WR_WO_RD_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WR_WO_RD_INVALID_EXOKAY_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_CTRL_INFO_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EXCEEDS_4K_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EXCEEDS_2_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_SLVERR_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACT_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_DEFAULT_SLAVE_RESPONSE_NOT_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_RESP_TO_NON_EXCL_WR_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_RRESP_TO_NON_EXCL_RD_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_OUSTANDING_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_RELEASE_XACT_NOT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_START_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_RESTART_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_XACT_SEQ_START_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_XACT_SEQ_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_COV_OBJ_WAS_MODIFIED_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_RD_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_WR_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_REQUEST_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_READY_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_ADDRESS_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_ADDRESS_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_WR_RESP_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_WR_RESP_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_NEW_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_DATA_XACT_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_DATA_XACT_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_GETS_WRONG_MODEL_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_CREATION_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_CROSS_4KB_BOUNDARY_NOTIFY_ID ;
     static integer  AXI_MSGID_UNALIGNED_WRAP_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACCESS_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACCESS_ACACHE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_POSITION_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_UNEXPECTED_BUFFER_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_INDEXED_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_UNEXPECTED_BUFFER_INDEXED_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_VALUE_EXCEEDS_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_VALUE_RESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_DROP_INVALID_BUFFER_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_OPERATION_ERROR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_FOR_MODEL_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_FOR_COMMAND_NOTIFY_ID ;
     static integer  AXI_MSGID_ATTRIBUTE_VALUE_EXCEEDS_MAX_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_EXCEEDS_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_RESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_INT_NOTIFY_ID ;
     static integer  AXI_MSGID_NON_EXCLUSIVE_ACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_DATA_FILL_PATTERN_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_BUFFER_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_MISMATCH_LOCK_AID_NOTIFY_ID ;
     static integer  AXI_MSGID_MISMATCH_XACCESS_CTRL_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_CROSS_LOCK_BOUNDARY_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_RDATA_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_RRESP_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCEEDS_MAX_INTERLEAVE_NOTIFY_ID ;
     static integer  AXI_MSGID_NO_RESULT_BUF_FOR_CMD_HANDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_SEND_XACT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_FLUSH_XACT_IN_PROTOCOL_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_TOTAL_FLUSHED_XACT_IN_PROTOCOL_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_COFIG_VID_WIDTH_ZERO_NOTIFY_ID ;
     static integer  AXI_MSGID_UNALIGNED_XACCESS_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_FAILED_XACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_UNMATCHED_XACCESS_WR_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_XACT_START_NOTIFY_ID ;
     static integer  AXI_MSGID_RDATA_MATCHED_WITH_X_Z_VALUES_NOTIFY_ID ;
     static integer  AXI_MSGID_RRESP_RETURNED_X_Z_VALUES_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_VID_ON_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_ADDR_ON_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MIX_MSTRCNT_VID_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MASTER_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SLAVE_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PORT_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_DELAY_CYCLE_LESS_ZERO_NOTIFY_ID ;
     static integer  AXI_MSGID_OVERRIDE_PREVIOUS_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_DELAY_CYCLES_DONE_NOTIFY_ID ;
     static integer  AXI_MSGID_DEFAULT_SLAVE_ACCESSED_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_COUNT_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_HIGH_THRESHOLD_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_LOW_THRESHOLD_NOTIFY_ID ;
     static integer  AXI_MSGID_COUNTER_THRESHOLD_NOT_PRESENT_NOTIFY_ID ;
     static integer  AXI_MSGID_CLEAR_COUNTER_THRESHOLD_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_COUNT_AID_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_CALLED_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_CALLED_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUS_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_NO_CLOSE_LOOP_BETWEEN_ADDR_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_NOT_VALID_MSTR_SLV_CNT_PARAM_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_CANT_ROUTED_TO_EXTERNAL_DEFAULT_SLAVE_NOTIFY_ID ;
     static integer  AXI_MSGID_CURRENT_BUS_ARCH_CFG_NOTIFY_ID ;
     static integer  AXI_MSGID_ATTACH_DETACH_NOT_APPLICALBE_TO_PREDEFINED_BUS_ARCH_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_REQ_ID_NOT_ON_ANY_TIER_FOR_ARBTRATION_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_TIER_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_REQ_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INTERNAL_ERROR_INVALID_REQ_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_INDEX_TO_TIER_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_EXCEEDS_MAX_EXCL_ACC_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCEEDS_WRITE_INTERLEAVE_DEPTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ENABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ENABLE_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_XACT_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_EXTRA_RESPONSE_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_TERMINATE_SIMULATION_NOTIFY_ID ;
     AxiBufferMgr  m_oBufMgr ;
     task new ();
endtask 
     virtual function integer supportedResetTypes ();
endfunction 
     task set_config_param ();
endtask 
     task get_config_param ();
endtask 
     task block_stream ();
endtask 
     task sync_stream ();
endtask 
     task reset_model ();
endtask 
     virtual task execSetConfigParam ();
endtask 
     virtual task execGetConfigParam ();
endtask 
 endclass 

class AxiSystemModel  extends AxiModel ;
     task new ();
endtask 
     task configure_memmap ();
endtask 
     task configure_base_address ();
endtask 
     task get_memmap_entry_count ();
endtask 
     task get_memmap_entry ();
endtask 
     task get_base_address ();
endtask 
     task clear_memmap ();
endtask 
     task print_memmap ();
endtask 
     virtual task execConfigureMemmap ();
endtask 
     virtual task execGetMemmapEntryCount ();
endtask 
     virtual task execGetMemmapEntry ();
endtask 
     virtual task execClearMemmap ();
endtask 
     virtual task execPrintMemmap ();
endtask 
     virtual task execConfigureBaseAddress ();
endtask 
     virtual task execGetBaseAddress ();
endtask 
 endclass 

class AxiSystemActivityModel  extends AxiSystemModel ;
     task new ();
endtask 
     task set_config_string_param ();
endtask 
     task get_config_string_param ();
endtask 
     task copy_buffer ();
endtask 
     task delete_buffer ();
endtask 
     task get_buffer_attr_bitvec ();
endtask 
     task get_buffer_attr_int ();
endtask 
     virtual task execSetConfigStringParam ();
endtask 
     virtual task execGetConfigStringParam ();
endtask 
 endclass 

class AxiRequestModel  extends AxiModel ;
     task new ();
endtask 
     task copy_buffer ();
endtask 
     task delete_buffer ();
endtask 
     task get_buffer_attr_bitvec ();
endtask 
     task get_buffer_attr_int ();
endtask 
     task new_buffer ();
endtask 
     task set_buffer_attr_bitvec ();
endtask 
     task set_buffer_attr_int ();
endtask 
     virtual task send_xact ();
endtask 
 endclass 

class AxiResponseModel  extends AxiModel ;
     task new ();
endtask 
     task copy_buffer ();
endtask 
     task delete_buffer ();
endtask 
     task get_buffer_attr_bitvec ();
endtask 
     task get_buffer_attr_int ();
endtask 
     task new_buffer ();
endtask 
     task set_buffer_attr_bitvec ();
endtask 
     task set_buffer_attr_int ();
endtask 
     virtual task add_to_match_list ();
endtask 
 endclass 

class dw_vip_axi_model_rvm  extends dw_vip_gasket_rvm ;
     static integer  AXI_MSGID_INVALID_SLV_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MEM_OVERLAP_NOTIFY_ID ;
     static integer  AXI_MSGID_MEMCONFIG_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_SMALL_MEMMAP_PAGE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_END_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_MEMMAP_NOT_PRESENT_NOTIFY_ID ;
     static integer  AXI_MSGID_CLEAR_MEM_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_NOTES_DISABLED_NOTIFY_ID ;
     static integer  AXI_MSGID_CURRENT_MEMCONFIG_NOTIFY_ID ;
     static integer  AXI_MSGID_WAIT_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_END_WAIT_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_HIGH_DURING_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_EARLY_RESET_EXIT_NOTIFY_ID ;
     static integer  AXI_MSGID_DETECTED_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SLAVE_INDEX_NOTIFY_ID ;
     static integer  AXI_MSGID_TRANSACTION_LOGGER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_TRANSACTION_LOGGER_STOP_NOTIFY_ID ;
     static integer  AXI_MSGID_PROTOCOL_CHECKER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_PROTOCOL_CHECKER_STOP_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_INT_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_STR_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_CANT_SET_PARAM_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_CANT_SET_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_CHAIN_INVALID_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_ID_WIDTH_EXCEEDS_IC_MSTR_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_SLV_ID_WIDTH_EXCEEDS_IC_SLV_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_LESS_THAN_IC_MSTR_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_NONZERO_ALIASED_SLV_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_EXCEEDS_NEEDED_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_EXCEEDS_SLV_COUNT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PARAMETER_NOTIFY_ID ;
     static integer  AXI_MSGID_WRONG_CONFIG_ACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_LATE_SET_COV_CLASS_NOTIFY_ID ;
     static integer  AXI_MSGID_COV_CLASS_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_INSTANCE_GROUP_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_TOO_SMALL_NOTIFY_ID ;
     static integer  AXI_MSGID_PORT_ID_WIDTH_EXCEEDS_IC_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_SAME_SYSTEM_MASTER_SPECIFIED_FOR_MULTIPLE_MASTER_PORTS_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MASTERS_NUM_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MASTER_COUNT_FOR_BICMD_NOTIFY_ID ;
     static integer  AXI_MSGID_ICM_COUNT_EQUALS_OR_EXCEEDS_MASTER_COUNT_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MASTER_NUMBER_NOT_SPECIFIED_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_SLV_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_BURST_LEN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXCL_ACC_BURST_LEN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ASIZE_FOR_DATA_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_ASIZE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BURST_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_BURST_CROSSES_4K_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXCL_ACC_CACHE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_CACHE_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_LOCK_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_DECERR_FROM_SLV_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_ENCOUNTERED_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_DATA_ENCOUNTERED_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SYSTEM_MASTER_ON_ICM_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SYSTEM_MASTER_ON_SLV_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_PORT_CONNECTION_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PORT_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_MSTR_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_SLV_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIASED_PORT_CONNECTED_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_BITS_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_INTER_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EARLY_TERM_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_DATA_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_DATA_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_EXCEEDS_DEPTH_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_DATA_OUT_OF_ORDER_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_ADDR_RANGE_OVERLAP_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_BLOCK_DANGER_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_BLOCK_DEADLOCK_NOTIFY_ID ;
     static integer  AXI_MSGID_SURPRISE_RD_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_SURPRISE_WR_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_RESP_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_BLOCK_DANGER_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_BLOCK_DEADLOCK_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_CONSISTENCY_INFO_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_READ_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_WRITE_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_READ_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_WRITE_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_WRITE_RESPONSE_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_ACTIVITY_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_UNSTABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_CHNL_UNSTABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_VALID_COLLISION_NOTIFY_ID ;
     static integer  AXI_MSGID_READY_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_EARLY_LAST_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_LAST_NOTIFY_ID ;
     static integer  AXI_MSGID_HS_RVALID_EARLY_NOTIFY_ID ;
     static integer  AXI_MSGID_HS_BVALID_EARLY_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_UNALIGNED_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_EMPTY_WRITES_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WRITE_NOT_COMPLETED_NOTIFY_ID ;
     static integer  AXI_MSGID_UNSUPPORTED_EXCL_ACC_WRITE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXOKAY_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WR_WO_RD_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WR_WO_RD_INVALID_EXOKAY_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_CTRL_INFO_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EXCEEDS_4K_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EXCEEDS_2_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_SLVERR_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACT_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_DEFAULT_SLAVE_RESPONSE_NOT_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_RESP_TO_NON_EXCL_WR_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_RRESP_TO_NON_EXCL_RD_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_OUSTANDING_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_RELEASE_XACT_NOT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_START_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_RESTART_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_XACT_SEQ_START_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_XACT_SEQ_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_COV_OBJ_WAS_MODIFIED_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_RD_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_WR_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_REQUEST_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_READY_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_ADDRESS_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_ADDRESS_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_WR_RESP_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_WR_RESP_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_NEW_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_DATA_XACT_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_DATA_XACT_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_GETS_WRONG_MODEL_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_CREATION_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_CROSS_4KB_BOUNDARY_NOTIFY_ID ;
     static integer  AXI_MSGID_UNALIGNED_WRAP_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACCESS_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACCESS_ACACHE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_POSITION_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_UNEXPECTED_BUFFER_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_INDEXED_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_UNEXPECTED_BUFFER_INDEXED_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_VALUE_EXCEEDS_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_VALUE_RESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_DROP_INVALID_BUFFER_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_OPERATION_ERROR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_FOR_MODEL_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_FOR_COMMAND_NOTIFY_ID ;
     static integer  AXI_MSGID_ATTRIBUTE_VALUE_EXCEEDS_MAX_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_EXCEEDS_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_RESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_INT_NOTIFY_ID ;
     static integer  AXI_MSGID_NON_EXCLUSIVE_ACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_DATA_FILL_PATTERN_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_BUFFER_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_MISMATCH_LOCK_AID_NOTIFY_ID ;
     static integer  AXI_MSGID_MISMATCH_XACCESS_CTRL_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_CROSS_LOCK_BOUNDARY_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_RDATA_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_RRESP_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCEEDS_MAX_INTERLEAVE_NOTIFY_ID ;
     static integer  AXI_MSGID_NO_RESULT_BUF_FOR_CMD_HANDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_SEND_XACT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_FLUSH_XACT_IN_PROTOCOL_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_TOTAL_FLUSHED_XACT_IN_PROTOCOL_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_COFIG_VID_WIDTH_ZERO_NOTIFY_ID ;
     static integer  AXI_MSGID_UNALIGNED_XACCESS_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_FAILED_XACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_UNMATCHED_XACCESS_WR_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_XACT_START_NOTIFY_ID ;
     static integer  AXI_MSGID_RDATA_MATCHED_WITH_X_Z_VALUES_NOTIFY_ID ;
     static integer  AXI_MSGID_RRESP_RETURNED_X_Z_VALUES_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_VID_ON_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_ADDR_ON_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MIX_MSTRCNT_VID_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MASTER_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SLAVE_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PORT_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_DELAY_CYCLE_LESS_ZERO_NOTIFY_ID ;
     static integer  AXI_MSGID_OVERRIDE_PREVIOUS_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_DELAY_CYCLES_DONE_NOTIFY_ID ;
     static integer  AXI_MSGID_DEFAULT_SLAVE_ACCESSED_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_COUNT_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_HIGH_THRESHOLD_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_LOW_THRESHOLD_NOTIFY_ID ;
     static integer  AXI_MSGID_COUNTER_THRESHOLD_NOT_PRESENT_NOTIFY_ID ;
     static integer  AXI_MSGID_CLEAR_COUNTER_THRESHOLD_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_COUNT_AID_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_CALLED_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_CALLED_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUS_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_NO_CLOSE_LOOP_BETWEEN_ADDR_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_NOT_VALID_MSTR_SLV_CNT_PARAM_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_CANT_ROUTED_TO_EXTERNAL_DEFAULT_SLAVE_NOTIFY_ID ;
     static integer  AXI_MSGID_CURRENT_BUS_ARCH_CFG_NOTIFY_ID ;
     static integer  AXI_MSGID_ATTACH_DETACH_NOT_APPLICALBE_TO_PREDEFINED_BUS_ARCH_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_REQ_ID_NOT_ON_ANY_TIER_FOR_ARBTRATION_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_TIER_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_REQ_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INTERNAL_ERROR_INVALID_REQ_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_INDEX_TO_TIER_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_EXCEEDS_MAX_EXCL_ACC_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCEEDS_WRITE_INTERLEAVE_DEPTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ENABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ENABLE_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_XACT_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_EXTRA_RESPONSE_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_TERMINATE_SIMULATION_NOTIFY_ID ;
     integer  ERROR_INJECTED ;
     protected function getAxiModel ();
endfunction 
     task new ();
endtask 
     virtual protected function newTypedCfg ();
endfunction 
     virtual protected function newTypedOutXact ();
endfunction 
     virtual task start_xactor ();
endtask 
     virtual task stop_xactor ();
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
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected task mapToTransaction ();
endtask 
     virtual protected task setMaxActiveChanMgr ();
endtask 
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

class AxiMasterTransactionInternal  extends AxiTransactionInternal ;
     integer  m_blReadExp ;
     bit [1024-1:0] m_bvvReadExpData [*] ;
     bit [2-1:0] m_bvvReadExpResp [*] ;
     rand integer  m_nAvalidWvalidDelay ;
     rand integer  m_nNextAvalidDelay ;
     rand integer  m_nBvalidBreadyDelay ;
     rand integer  m_nvRreadyDelay [*] ;
     rand integer  m_nBreadyDelay ;
     rand integer  m_nvNextWvalidDelay [*] ;
     rand integer  m_nvRvalidRreadyDelay [*] ;
     rand integer  m_nWriteInterleaveSize ;
     rand integer  m_nvWriteInterleave  ;
     rand integer  m_blStartNewInterleave ;
     rand integer  m_nXactTimeOut ;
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
     virtual function string getClassName ();
endfunction 
     virtual task setBitvecAttr ();
endtask 
     virtual function bit getBitvecAttr ();
endfunction 
     virtual task setIntAttr ();
endtask 
     virtual function integer getIntAttr ();
endfunction 
     virtual protected task reset ();
endtask 
 endclass 

class AxiMasterBuffer  extends AxiMasterTransactionInternal ;
     VmtModel  m_modelRef ;
     integer  m_nCmdHandle ;
     integer  m_nBufHandle ;
     bit [128-1:0] m_bvvDrivenWstrb [*] ;
     AxiLib  m_oAxiLib ;
     integer  m_nIntlvCount ;
     integer  m_nBufStatus ;
     integer  m_blReadExpFailed ;
     integer  m_bFillPatternUsed ;
     integer  m_nFillPattern ;
     bit [1024-1:0] m_bvInitialValue ;
     bit [64-1:0] m_bvvAddr [*] ;
     task new ();
endtask 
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
     virtual function string getClassName ();
endfunction 
     function getModel ();
endfunction 
     task setCmdHandle ();
endtask 
     function integer getCmdHandle ();
endfunction 
     task setBufHandle ();
endtask 
     function integer getBufHandle ();
endfunction 
     virtual protected task sendInvalidPosMsg ();
endtask 
     virtual protected task sendInvalidAttrIntMsg ();
endtask 
     task setBufferDataPattern ();
endtask 
     virtual task setBitvecAttr ();
endtask 
     virtual function bit getBitvecAttr ();
endfunction 
     virtual protected task reset ();
endtask 
     function integer getXactDir ();
endfunction 
     function integer getIntlvCount ();
endfunction 
     task setIntlvCount ();
endtask 
     function integer validateBuffer ();
endfunction 
     function bit getIndexAddr ();
endfunction 
     local function integer genAddr ();
endfunction 
     virtual function string attrIdToStr ();
endfunction 
     virtual function integer getAttrType ();
endfunction 
     virtual function integer getIntAttr ();
endfunction 
     function integer status ();
endfunction 
     task setStatus ();
endtask 
     function integer resultOk ();
endfunction 
     function integer isReadExpFailed ();
endfunction 
     task setReadExpFailed ();
endtask 
     function integer hasValidModelRefStarted ();
endfunction 
 endclass 

class VeraListNodeAxiMasterBuffer  ;
     AxiMasterBuffer  _VERA_List_Node_Data_ ;
     VeraListNodeAxiMasterBuffer  _VERA_List_Node_m_next_ ;
     VeraListNodeAxiMasterBuffer  _VERA_List_Node_m_prev_ ;
     function data ();
endfunction 
 endclass 

class VeraListIterator_AxiMasterBuffer  ;
     VeraListNodeAxiMasterBuffer  _VERA_List_Iterator_M_node_ ;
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

class VeraList_AxiMasterBuffer  extends _Synopsys_Vera_List_ ;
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

class AxiMasterBuffer_channel  extends vmm_channel_class ;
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

class AxiChXfer  ;
     DW_VIP_AXI_CH_XFER_TYPE_ENUM  m_enXferType ;
     task new ();
endtask 
     function void getXferType ();
endfunction 
 endclass 

class AxiAddrChXfer  extends AxiChXfer ;
     bit [64-1:0] m_bvAddr ;
     integer  m_blWrite ;
     bit [10-1:0] m_bvAlen ;
     bit [3-1:0] m_bvAsize ;
     bit [2-1:0] m_bvAburst ;
     bit [2-1:0] m_bvAlock ;
     bit [4-1:0] m_bvAcache ;
     bit [3-1:0] m_bvAprot ;
     bit [32-1:0] m_bvAid ;
     bit [64-1:0] m_bvAddrSideband ;
     task new ();
endtask 
 endclass 

class AxiReadChXfer  extends AxiChXfer ;
     bit  m_bRlast ;
     bit [1024-1:0] m_bvRdata ;
     bit [2-1:0] m_bvRresp ;
     bit [32-1:0] m_bvRid ;
     bit [64-1:0] m_bvRdataSideband ;
     task new ();
endtask 
 endclass 

class AxiWriteChXfer  extends AxiChXfer ;
     bit  m_bWlast ;
     bit [1024-1:0] m_bvWdata ;
     bit [128-1:0] m_bvWstrb ;
     bit [32-1:0] m_bvWid ;
     bit [64-1:0] m_bvWdataSideband ;
     task new ();
endtask 
 endclass 

class AxiRespChXfer  extends AxiChXfer ;
     bit [2-1:0] m_bvBresp ;
     bit [32-1:0] m_bvBid ;
     bit [64-1:0] m_bvBrespSideband ;
     task new ();
endtask 
 endclass 

class AxiRcvMgr  ;
     VmtModel  m_model ;
     task new ();
endtask 
     virtual function integer lookupValidReadyDelay ();
endfunction 
     virtual function integer lookupNextReadyDelay ();
endfunction 
     virtual task saveXferData ();
endtask 
     function getModel ();
endfunction 
 endclass 

class AxiReceiver  extends VmtModule ;
     integer  m_nDataBusWidth ;
     bit [32-1:0] m_nIdWidth ;
     bit  m_bDefaultReady ;
     integer  m_bDestruct ;
     integer  m_nReadyDlyCnt ;
     integer  m_nDefaultReadyDlyCnt ;
     bit  m_bPrevReady ;
     bit  m_bReady ;
     integer  m_blXferStarted ;
     integer  m_blSetReady ;
     integer  m_blSetReadyOneshot ;
     bit  m_bValid ;
     bit  m_bLastReady ;
     AxiRcvMgr  m_oRcvMgr ;
     AxiChXfer  m_oXfer ;
     event  m_evClockEdgeActDone ;
     task new ();
endtask 
     task destruct ();
endtask 
     task setRcvMgr ();
endtask 
     task setPortReady ();
endtask 
     protected function integer getValidReadyDelay ();
endfunction 
     virtual protected task reportRcvdData ();
endtask 
     task linkEdgeDoneEvent ();
endtask 
     virtual protected task driveDefaultReady ();
endtask 
     virtual protected task sampleValid ();
endtask 
     virtual protected task sampleInputs ();
endtask 
     virtual protected task atPosedge ();
endtask 
     virtual protected function integer isReadyHigh ();
endfunction 
     virtual protected task driveReady ();
endtask 
     task process ();
endtask 
 endclass 

class AxiReadChReceiver  extends AxiReceiver ;
     AxiReadChXfer  m_oReadXfer ;
     bit  m_vmtLog_rready ;
     VmtSPDrive  m_vmtSPDrive_rready ;
     task new ();
endtask 
     virtual protected task driveDefaultReady ();
endtask 
     virtual protected task sampleValid ();
endtask 
     virtual protected task sampleInputs ();
endtask 
     virtual protected task atPosedge ();
endtask 
     virtual protected function integer isReadyHigh ();
endfunction 
     virtual protected task driveReady ();
endtask 
 endclass 

class AxiRespChReceiver  extends AxiReceiver ;
     AxiRespChXfer  m_oRespChXfer ;
     bit  m_vmtLog_bready ;
     VmtSPDrive  m_vmtSPDrive_bready ;
     task new ();
endtask 
     virtual protected task driveDefaultReady ();
endtask 
     virtual protected task sampleValid ();
endtask 
     virtual protected task sampleInputs ();
endtask 
     virtual protected task atPosedge ();
endtask 
     virtual protected function integer isReadyHigh ();
endfunction 
     virtual protected task driveReady ();
endtask 
 endclass 

class AxiDriver  extends VmtModule ;
     bit  m_bLastValid ;
     bit [32-1:0] m_nIdWidth ;
     integer  m_bDestruct ;
     integer  m_blDriveHard ;
     task new ();
endtask 
     virtual task idle ();
endtask 
     task drive ();
endtask 
     task driveBus ();
endtask 
     task destruct ();
endtask 
     virtual protected task atPosedge ();
endtask 
     virtual protected task driveValid ();
endtask 
     virtual protected task driveInfo ();
endtask 
     virtual protected task waitOnReadyHigh ();
endtask 
 endclass 

class AxiAddrChDriver  extends AxiDriver ;
     integer  m_nAddrBusWidth ;
     AxiAddrChXfer  m_oLastXfer ;
     bit  m_ready ;
     bit  m_vmtLog_avalid ;
     VmtSPDrive  m_vmtSPDrive_avalid ;
     bit [(64-1):0] m_vmtLog_addr ;
     VmtSPDrive  m_vmtSPDrive_addr ;
     bit  m_vmtLog_awrite ;
     VmtSPDrive  m_vmtSPDrive_awrite ;
     bit [(10-1):0] m_vmtLog_alen ;
     VmtSPDrive  m_vmtSPDrive_alen ;
     bit [(3-1):0] m_vmtLog_asize ;
     VmtSPDrive  m_vmtSPDrive_asize ;
     bit [(2-1):0] m_vmtLog_aburst ;
     VmtSPDrive  m_vmtSPDrive_aburst ;
     bit [(2-1):0] m_vmtLog_alock ;
     VmtSPDrive  m_vmtSPDrive_alock ;
     bit [(4-1):0] m_vmtLog_acache ;
     VmtSPDrive  m_vmtSPDrive_acache ;
     bit [(3-1):0] m_vmtLog_aprot ;
     VmtSPDrive  m_vmtSPDrive_aprot ;
     bit [(32-1):0] m_vmtLog_aid ;
     VmtSPDrive  m_vmtSPDrive_aid ;
     bit [(64-1):0] m_vmtLog_asideband ;
     VmtSPDrive  m_vmtSPDrive_asideband ;
     task new ();
endtask 
     virtual protected task atPosedge ();
endtask 
     virtual protected task driveValid ();
endtask 
     virtual protected task driveInfo ();
endtask 
     virtual protected task waitOnReadyHigh ();
endtask 
     function integer isReadyHigh ();
endfunction 
     task sampleReady ();
endtask 
 endclass 

class AxiWriteChDriver  extends AxiDriver ;
     integer  m_nDataBusWidth ;
     AxiWriteChXfer  m_oLastXfer ;
     bit  m_ready ;
     bit  m_vmtLog_wvalid ;
     VmtSPDrive  m_vmtSPDrive_wvalid ;
     bit  m_vmtLog_wlast ;
     VmtSPDrive  m_vmtSPDrive_wlast ;
     bit [(1024-1):0] m_vmtLog_wdata ;
     VmtSPDrive  m_vmtSPDrive_wdata ;
     bit [(128-1):0] m_vmtLog_wstrb ;
     VmtSPDrive  m_vmtSPDrive_wstrb ;
     bit [(32-1):0] m_vmtLog_wid ;
     VmtSPDrive  m_vmtSPDrive_wid ;
     bit [(64-1):0] m_vmtLog_wsideband ;
     VmtSPDrive  m_vmtSPDrive_wsideband ;
     task new ();
endtask 
     virtual task idle ();
endtask 
     virtual protected task atPosedge ();
endtask 
     virtual protected task driveValid ();
endtask 
     virtual protected task driveInfo ();
endtask 
     virtual protected task waitOnReadyHigh ();
endtask 
     function integer isReadyHigh ();
endfunction 
     task sampleReady ();
endtask 
 endclass 

class AxiCfgInternalBase  extends vmm_data ;
     static vmm_log  m_oLog ;
     task new ();
endtask 
     virtual task clear ();
endtask 
     virtual task display ();
endtask 
     virtual function bit load ();
endfunction 
     virtual task save ();
endtask 
     virtual function string getClassName ();
endfunction 
     virtual task displayClassPrefix ();
endtask 
     virtual task displayClassContents ();
endtask 
     virtual task displayClassSuffix ();
endtask 
 endclass 

class AxiPortConfiguration  extends AxiCfgInternalBase ;
     integer  m_nIdWidth ;
     integer  m_nNumOutstandingXact ;
     integer  m_nMaxExclAcc ;
     integer  m_nWrIntrlvDepth ;
     integer  m_nRdIntrlvDepth ;
     integer  m_blExclAccSupp ;
     integer  m_nAlias ;
     integer  m_blDefaultAwready ;
     integer  m_blDefaultArready ;
     integer  m_blDefaultWready ;
     integer  m_blDefaultRready ;
     integer  m_blDefaultBready ;
     integer  m_nWrStrbIdle ;
     string  m_sName ;
     integer  m_nMaxDelay ;
     integer  m_nMaxOutOfOrder ;
     task new ();
endtask 
     virtual task setIdWidth ();
endtask 
     virtual function integer getIdWidth ();
endfunction 
     virtual task setNumOutstandingXact ();
endtask 
     virtual function integer getNumOutstandingXact ();
endfunction 
     virtual task setMaxExclAcc ();
endtask 
     virtual function integer getMaxExclAcc ();
endfunction 
     virtual task setWrIntrlvDepth ();
endtask 
     virtual function integer getWrIntrlvDepth ();
endfunction 
     virtual task setRdIntrlvDepth ();
endtask 
     virtual function integer getRdIntrlvDepth ();
endfunction 
     virtual task setExclAccSupp ();
endtask 
     virtual function integer getExclAccSupp ();
endfunction 
     virtual task setAlias ();
endtask 
     virtual function integer getAlias ();
endfunction 
     virtual task setDefaultArready ();
endtask 
     virtual function integer getDefaultArready ();
endfunction 
     virtual task setDefaultAwready ();
endtask 
     virtual function integer getDefaultAwready ();
endfunction 
     virtual task setDefaultWready ();
endtask 
     virtual function integer getDefaultWready ();
endfunction 
     virtual task setDefaultRready ();
endtask 
     virtual function integer getDefaultRready ();
endfunction 
     virtual task setDefaultBready ();
endtask 
     virtual function integer getDefaultBready ();
endfunction 
     virtual task setWrStrbIdle ();
endtask 
     virtual function integer getWrStrbIdle ();
endfunction 
     virtual task setName ();
endtask 
     virtual function string getName ();
endfunction 
     virtual task setMaxDelay ();
endtask 
     virtual function integer getMaxDelay ();
endfunction 
     virtual task setMaxOutOfOrder ();
endtask 
     virtual function integer getMaxOutOfOrder ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual task displayClassContents ();
endtask 
 endclass 

class AxiSystemModelConfiguration  extends AxiCfgInternalBase ;
     integer  m_nMstrCnt ;
     integer  m_nSlvCnt ;
     AxiPortConfiguration  m_ovMstrCfgs  ;
     AxiPortConfiguration  m_ovSlvCfgs  ;
     integer  m_nMstrIdWidth ;
     integer  m_nSlvIdWidth ;
     integer  m_nMaxSameAidWr ;
     integer  m_nMaxSameAidRd ;
     integer  m_nAddrWidth ;
     integer  m_nDataWidth ;
     integer  m_nBusArch ;
     integer  m_blRcmndDev ;
     integer  m_nMaxBurstLength ;
     integer  m_nMaxBurstLengthInBits ;
     integer  m_blSidebandEnable ;
     integer  m_blEnforceCompliant ;
     AxiSlaveRange  m_ovRanges [*] ;
     integer  m_nNextEmptyRange ;
     task new ();
endtask 
     virtual task clear ();
endtask 
     function createPortMdlCfg ();
endfunction 
     virtual task setMstrPortCfg ();
endtask 
     virtual function getMstrPortCfg ();
endfunction 
     virtual task clearMstrPortCfgs ();
endtask 
     virtual task setSlvPortCfg ();
endtask 
     virtual function getSlvPortCfg ();
endfunction 
     virtual task clearSlvPortCfgs ();
endtask 
     virtual task addRange ();
endtask 
     virtual function getRange ();
endfunction 
     virtual task clearRanges ();
endtask 
     virtual function integer getRangeCnt ();
endfunction 
     virtual task setMstrCnt ();
endtask 
     virtual function integer getMstrCnt ();
endfunction 
     virtual task setSlvCnt ();
endtask 
     virtual function integer getSlvCnt ();
endfunction 
     virtual task setMstrIdWidth ();
endtask 
     virtual function integer getMstrIdWidth ();
endfunction 
     virtual task setSlvIdWidth ();
endtask 
     virtual function integer getSlvIdWidth ();
endfunction 
     virtual task setMaxSameAidWr ();
endtask 
     virtual function integer getMaxSameAidWr ();
endfunction 
     virtual task setMaxSameAidRd ();
endtask 
     virtual function integer getMaxSameAidRd ();
endfunction 
     virtual task setAddrWidth ();
endtask 
     virtual function integer getAddrWidth ();
endfunction 
     virtual task setDataWidth ();
endtask 
     virtual function integer getDataWidth ();
endfunction 
     virtual task setBusArch ();
endtask 
     virtual function integer getBusArch ();
endfunction 
     virtual task setRcmndDev ();
endtask 
     virtual function integer getRcmndDev ();
endfunction 
     virtual task setMaxBurstLength ();
endtask 
     virtual function integer getMaxBurstLength ();
endfunction 
     virtual task setSidebandEnable ();
endtask 
     virtual function integer getSidebandEnable ();
endfunction 
     virtual task setEnforceCompliant ();
endtask 
     virtual function integer getEnforceCompliant ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual task displayClassContents ();
endtask 
     virtual function sysOnlyCopy ();
endfunction 
     virtual function allocateRange ();
endfunction 
 endclass 

class AxiPortModelConfiguration  extends AxiCfgInternalBase ;
     AxiSystemModelConfiguration  m_oSysCfg ;
     AxiPortConfiguration  m_oPortCfg ;
     task new ();
endtask 
     virtual task clear ();
endtask 
     virtual task setSysCfg ();
endtask 
     virtual function getSysCfg ();
endfunction 
     virtual task setPortCfg ();
endtask 
     virtual function getPortCfg ();
endfunction 
     virtual task setMstrCnt ();
endtask 
     virtual function integer getMstrCnt ();
endfunction 
     virtual task setSlvCnt ();
endtask 
     virtual function integer getSlvCnt ();
endfunction 
     virtual task setMstrIdWidth ();
endtask 
     virtual function integer getMstrIdWidth ();
endfunction 
     virtual task setSlvIdWidth ();
endtask 
     virtual function integer getSlvIdWidth ();
endfunction 
     virtual task setMaxSameAidWr ();
endtask 
     virtual function integer getMaxSameAidWr ();
endfunction 
     virtual task setMaxSameAidRd ();
endtask 
     virtual function integer getMaxSameAidRd ();
endfunction 
     virtual task setAddrWidth ();
endtask 
     virtual function integer getAddrWidth ();
endfunction 
     virtual task setDataWidth ();
endtask 
     virtual function integer getDataWidth ();
endfunction 
     virtual task setBusArch ();
endtask 
     virtual function integer getBusArch ();
endfunction 
     virtual task setMaxBurstLength ();
endtask 
     virtual function integer getMaxBurstLength ();
endfunction 
     virtual task setSidebandEnable ();
endtask 
     virtual function integer getSidebandEnable ();
endfunction 
     virtual task setEnforceCompliant ();
endtask 
     virtual function integer getEnforceCompliant ();
endfunction 
     virtual task setRcmndDev ();
endtask 
     virtual function integer getRcmndDev ();
endfunction 
     virtual task setIdWidth ();
endtask 
     virtual function integer getIdWidth ();
endfunction 
     virtual task setNumOutstandingXact ();
endtask 
     virtual function integer getNumOutstandingXact ();
endfunction 
     virtual task setMaxExclAcc ();
endtask 
     virtual function integer getMaxExclAcc ();
endfunction 
     virtual task setWrIntrlvDepth ();
endtask 
     virtual function integer getWrIntrlvDepth ();
endfunction 
     virtual task setRdIntrlvDepth ();
endtask 
     virtual function integer getRdIntrlvDepth ();
endfunction 
     virtual task setExclAccSupp ();
endtask 
     virtual function integer getExclAccSupp ();
endfunction 
     virtual task setAlias ();
endtask 
     virtual function integer getAlias ();
endfunction 
     virtual task setDefaultArready ();
endtask 
     virtual function integer getDefaultArready ();
endfunction 
     virtual task setDefaultAwready ();
endtask 
     virtual function integer getDefaultAwready ();
endfunction 
     virtual task setDefaultWready ();
endtask 
     virtual function integer getDefaultWready ();
endfunction 
     virtual task setDefaultRready ();
endtask 
     virtual function integer getDefaultRready ();
endfunction 
     virtual task setDefaultBready ();
endtask 
     virtual function integer getDefaultBready ();
endfunction 
     virtual task setWrStrbIdle ();
endtask 
     virtual function integer getWrStrbIdle ();
endfunction 
     virtual task setName ();
endtask 
     virtual function string getName ();
endfunction 
     virtual task setMaxDelay ();
endtask 
     virtual function integer getMaxDelay ();
endfunction 
     virtual task setMaxOutOfOrder ();
endtask 
     virtual function integer getMaxOutOfOrder ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual task displayClassContents ();
endtask 
 endclass 

class AxiIntSlvRange  extends AxiSlaveRange ;
     AxiIntSysCfg  m_oSysCfg ;
     task new ();
endtask 
     virtual function integer getAddrWidth ();
endfunction 
     virtual function string getSlvName ();
endfunction 
 endclass 

class AxiIntPortCfg  extends AxiPortConfiguration ;
     VmtModel  m_oMdl ;
     task new ();
endtask 
     function getModel ();
endfunction 
     function integer isChangeToConsider ();
endfunction 
     virtual task resetCfgData ();
endtask 
     virtual function string getIdStr ();
endfunction 
     virtual function string getParamIdStr ();
endfunction 
     virtual task setIdWidth ();
endtask 
     virtual task setNumOutstandingXact ();
endtask 
     virtual task setMaxExclAcc ();
endtask 
     virtual task setWrIntrlvDepth ();
endtask 
     virtual task setRdIntrlvDepth ();
endtask 
     virtual task setExclAccSupp ();
endtask 
     virtual task setAlias ();
endtask 
     virtual task setDefaultArready ();
endtask 
     virtual task setDefaultAwready ();
endtask 
     virtual task setDefaultWready ();
endtask 
     virtual task setDefaultRready ();
endtask 
     virtual task setDefaultBready ();
endtask 
     virtual task setWrStrbIdle ();
endtask 
 endclass 

class AxiIntSysCfg  extends AxiSystemModelConfiguration ;
     VmtModel  m_oMdl ;
     task new ();
endtask 
     function getModel ();
endfunction 
     function integer isChangeToConsider ();
endfunction 
     virtual task resetCfgData ();
endtask 
     virtual task setMstrCnt ();
endtask 
     virtual task setSlvCnt ();
endtask 
     virtual task setMaxSameAidWr ();
endtask 
     virtual task setMaxSameAidRd ();
endtask 
     virtual task setAddrWidth ();
endtask 
     virtual task setDataWidth ();
endtask 
     virtual task setMstrIdWidth ();
endtask 
     virtual task setSlvIdWidth ();
endtask 
     virtual task setBusArch ();
endtask 
     virtual task setRcmndDev ();
endtask 
     virtual task setMaxBurstLength ();
endtask 
     virtual task setSidebandEnable ();
endtask 
     virtual task setEnforceCompliant ();
endtask 
     function allocateRange ();
endfunction 
     task addRange ();
endtask 
     task clearRanges ();
endtask 
     task printRanges ();
endtask 
     function findAddrMatch ();
endfunction 
     function findRangeMatch ();
endfunction 
     function findRangeOverlap ();
endfunction 
     function integer is4kAligned ();
endfunction 
     function integer is4kPage ();
endfunction 
     function integer crosses4k ();
endfunction 
 endclass 

class AxiIntPortMdlCfg  extends AxiPortModelConfiguration ;
     VmtModel  m_oMdl ;
     task new ();
endtask 
     function getModel ();
endfunction 
     function integer isChangeToConsider ();
endfunction 
     virtual task resetCfgData ();
endtask 
 endclass 

class AxiMstrCfg  extends AxiIntPortMdlCfg ;
     integer  m_nSaveRsltReadExp ;
     task new ();
endtask 
     function getAxiMstr ();
endfunction 
     function integer getBusSize ();
endfunction 
 endclass 

class AxiMstrPortConnectVars  ;
     integer  m_missing_connection ;
     integer  m_incorrect_width ;
 endclass 

class AxiMstrOutStndngMgr  ;
 endclass 

class AxiMstrXmitMgr  ;
 endclass 

class AxiMstrRcvMgr  extends AxiRcvMgr ;
 endclass 

class AxiMasterInternalSendXactCmd  extends VmtCmd ;
     static integer  m_blvIsDescribed [*] ;
     VmtIntegerArg  m_oStreamId ;
     VmtIntegerArg  m_oXactBufferHandle ;
     VmtIntegerArg  m_oCmdHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class AxiMasterBitVectorArg13  extends VmtArg ;
     bit [(13-1):0] m_value ;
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

class AxiMasterInternal  extends AxiRequestModel ;
     static integer  AXI_MSGID_INVALID_SLV_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MEM_OVERLAP_NOTIFY_ID ;
     static integer  AXI_MSGID_MEMCONFIG_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_SMALL_MEMMAP_PAGE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_END_ADDRESS_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_MEMMAP_NOT_PRESENT_NOTIFY_ID ;
     static integer  AXI_MSGID_CLEAR_MEM_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_NOTES_DISABLED_NOTIFY_ID ;
     static integer  AXI_MSGID_CURRENT_MEMCONFIG_NOTIFY_ID ;
     static integer  AXI_MSGID_WAIT_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_END_WAIT_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_HIGH_DURING_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_EARLY_RESET_EXIT_NOTIFY_ID ;
     static integer  AXI_MSGID_DETECTED_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SLAVE_INDEX_NOTIFY_ID ;
     static integer  AXI_MSGID_TRANSACTION_LOGGER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_TRANSACTION_LOGGER_STOP_NOTIFY_ID ;
     static integer  AXI_MSGID_PROTOCOL_CHECKER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_PROTOCOL_CHECKER_STOP_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_INT_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_STR_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_CANT_SET_PARAM_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_CANT_SET_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_CHAIN_INVALID_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_ID_WIDTH_EXCEEDS_IC_MSTR_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_SLV_ID_WIDTH_EXCEEDS_IC_SLV_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_LESS_THAN_IC_MSTR_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_NONZERO_ALIASED_SLV_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_EXCEEDS_NEEDED_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_EXCEEDS_SLV_COUNT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PARAMETER_NOTIFY_ID ;
     static integer  AXI_MSGID_WRONG_CONFIG_ACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_LATE_SET_COV_CLASS_NOTIFY_ID ;
     static integer  AXI_MSGID_COV_CLASS_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_INSTANCE_GROUP_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_IC_SLV_ID_WIDTH_TOO_SMALL_NOTIFY_ID ;
     static integer  AXI_MSGID_PORT_ID_WIDTH_EXCEEDS_IC_ID_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_SAME_SYSTEM_MASTER_SPECIFIED_FOR_MULTIPLE_MASTER_PORTS_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MASTERS_NUM_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MASTER_COUNT_FOR_BICMD_NOTIFY_ID ;
     static integer  AXI_MSGID_ICM_COUNT_EQUALS_OR_EXCEEDS_MASTER_COUNT_NOTIFY_ID ;
     static integer  AXI_MSGID_SYSTEM_MASTER_NUMBER_NOT_SPECIFIED_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_SLV_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_BURST_LEN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXCL_ACC_BURST_LEN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ASIZE_FOR_DATA_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_ASIZE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BURST_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_BURST_CROSSES_4K_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXCL_ACC_CACHE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_CACHE_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_LOCK_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_DECERR_FROM_SLV_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_ENCOUNTERED_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_DATA_ENCOUNTERED_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SYSTEM_MASTER_ON_ICM_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SYSTEM_MASTER_ON_SLV_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_PORT_CONNECTION_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PORT_WIDTH_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_MSTR_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_SLV_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIASED_PORT_CONNECTED_NOTIFY_ID ;
     static integer  AXI_MSGID_PHANTOM_BITS_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_INTER_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EARLY_TERM_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_DATA_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_DATA_ORDER_NOT_PRESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_EXCEEDS_DEPTH_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_DATA_OUT_OF_ORDER_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_INTRLV_ADDR_RANGE_OVERLAP_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_BLOCK_DANGER_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_BLOCK_DEADLOCK_NOTIFY_ID ;
     static integer  AXI_MSGID_SURPRISE_RD_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_SURPRISE_WR_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_RD_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_RESP_CONSISTENCY_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_BLOCK_DANGER_NOTIFY_ID ;
     static integer  AXI_MSGID_WR_BLOCK_DEADLOCK_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_CONSISTENCY_INFO_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_READ_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_ADDR_WRITE_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_READ_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_WRITE_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_WRITE_RESPONSE_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_ACTIVITY_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_START_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_UNSTABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_CHNL_UNSTABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_ALIAS_VALID_COLLISION_NOTIFY_ID ;
     static integer  AXI_MSGID_READY_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_VALID_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_EARLY_LAST_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_LAST_NOTIFY_ID ;
     static integer  AXI_MSGID_HS_RVALID_EARLY_NOTIFY_ID ;
     static integer  AXI_MSGID_HS_BVALID_EARLY_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WSTRB_FOR_UNALIGNED_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_EMPTY_WRITES_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WRITE_NOT_COMPLETED_NOTIFY_ID ;
     static integer  AXI_MSGID_UNSUPPORTED_EXCL_ACC_WRITE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_EXOKAY_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WR_WO_RD_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_WR_WO_RD_INVALID_EXOKAY_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_CTRL_INFO_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EXCEEDS_4K_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_EXCEEDS_2_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_SLVERR_NOTIFY_ID ;
     static integer  AXI_MSGID_MISSING_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACT_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_NOT_ALIGNED_NOTIFY_ID ;
     static integer  AXI_MSGID_DEFAULT_SLAVE_RESPONSE_NOT_DECERR_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_RESP_TO_NON_EXCL_WR_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_RRESP_TO_NON_EXCL_RD_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_OUSTANDING_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_RELEASE_XACT_NOT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_START_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_RESTART_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCL_ACC_XACT_SEQ_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_XACT_SEQ_START_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_ACC_XACT_SEQ_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_COV_OBJ_WAS_MODIFIED_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_RD_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_WR_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_REQUEST_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_READY_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_ADDRESS_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_ADDRESS_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_DATA_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_WR_RESP_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_WR_RESP_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_NEW_XACT_NOTIFY_ID ;
     static integer  AXI_MSGID_START_OF_DATA_XACT_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_END_OF_DATA_XACT_PHASE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_GETS_WRONG_MODEL_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_CREATION_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_CROSS_4KB_BOUNDARY_NOTIFY_ID ;
     static integer  AXI_MSGID_UNALIGNED_WRAP_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_WRAP_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACCESS_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_XACCESS_ACACHE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_POSITION_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_UNEXPECTED_BUFFER_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_INDEXED_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_UNEXPECTED_BUFFER_INDEXED_ATTRIBUTE_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_VALUE_EXCEEDS_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_VALUE_RESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_DROP_INVALID_BUFFER_NOTIFY_ID ;
     static integer  AXI_MSGID_BUFFER_ATTRIBUTE_OPERATION_ERROR_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_FOR_MODEL_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ID_FOR_COMMAND_NOTIFY_ID ;
     static integer  AXI_MSGID_ATTRIBUTE_VALUE_EXCEEDS_MAX_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_EXCEEDS_CONFIGURATION_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_RESERVED_NOTIFY_ID ;
     static integer  AXI_MSGID_SET_BUFFER_ATTRIBUTE_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_INT_NOTIFY_ID ;
     static integer  AXI_MSGID_NON_EXCLUSIVE_ACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUFFER_DATA_FILL_PATTERN_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_BUFFER_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_MISMATCH_LOCK_AID_NOTIFY_ID ;
     static integer  AXI_MSGID_MISMATCH_XACCESS_CTRL_NOTIFY_ID ;
     static integer  AXI_MSGID_XACT_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_CROSS_LOCK_BOUNDARY_NOTIFY_ID ;
     static integer  AXI_MSGID_LOCK_LENGTH_NOTIFY_ID ;
     static integer  AXI_MSGID_RDATA_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_RRESP_MISMATCH_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCEEDS_MAX_INTERLEAVE_NOTIFY_ID ;
     static integer  AXI_MSGID_NO_RESULT_BUF_FOR_CMD_HANDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_SEND_XACT_COMPLETE_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_FLUSH_XACT_IN_PROTOCOL_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_TOTAL_FLUSHED_XACT_IN_PROTOCOL_RESET_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_COFIG_VID_WIDTH_ZERO_NOTIFY_ID ;
     static integer  AXI_MSGID_UNALIGNED_XACCESS_ADDR_NOTIFY_ID ;
     static integer  AXI_MSGID_FAILED_XACCESS_NOTIFY_ID ;
     static integer  AXI_MSGID_UNMATCHED_XACCESS_WR_NOTIFY_ID ;
     static integer  AXI_MSGID_MASTER_XACT_START_NOTIFY_ID ;
     static integer  AXI_MSGID_RDATA_MATCHED_WITH_X_Z_VALUES_NOTIFY_ID ;
     static integer  AXI_MSGID_RRESP_RETURNED_X_Z_VALUES_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_VID_ON_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_UNKNOWN_ADDR_ON_PORT_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MIX_MSTRCNT_VID_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_MASTER_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_SLAVE_IDX_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_PORT_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_DELAY_CYCLE_LESS_ZERO_NOTIFY_ID ;
     static integer  AXI_MSGID_OVERRIDE_PREVIOUS_VALUE_NOTIFY_ID ;
     static integer  AXI_MSGID_DELAY_CYCLES_DONE_NOTIFY_ID ;
     static integer  AXI_MSGID_DEFAULT_SLAVE_ACCESSED_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_COUNT_TYPE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_HIGH_THRESHOLD_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_LOW_THRESHOLD_NOTIFY_ID ;
     static integer  AXI_MSGID_COUNTER_THRESHOLD_NOT_PRESENT_NOTIFY_ID ;
     static integer  AXI_MSGID_CLEAR_COUNTER_THRESHOLD_OUTSIDE_IDLE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_COUNT_AID_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_CALLED_BEFORE_START_NOTIFY_ID ;
     static integer  AXI_MSGID_CMD_CALLED_AFTER_START_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_BUS_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_NO_CLOSE_LOOP_BETWEEN_ADDR_DATA_NOTIFY_ID ;
     static integer  AXI_MSGID_NOT_VALID_MSTR_SLV_CNT_PARAM_NOTIFY_ID ;
     static integer  AXI_MSGID_MSTR_CANT_ROUTED_TO_EXTERNAL_DEFAULT_SLAVE_NOTIFY_ID ;
     static integer  AXI_MSGID_CURRENT_BUS_ARCH_CFG_NOTIFY_ID ;
     static integer  AXI_MSGID_ATTACH_DETACH_NOT_APPLICALBE_TO_PREDEFINED_BUS_ARCH_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_REQ_ID_NOT_ON_ANY_TIER_FOR_ARBTRATION_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_TIER_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_REQ_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INTERNAL_ERROR_INVALID_REQ_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_ARBITER_INVALID_INDEX_TO_TIER_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_EXCEEDS_MAX_EXCL_ACC_NOTIFY_ID ;
     static integer  AXI_MSGID_EXCEEDS_WRITE_INTERLEAVE_DEPTH_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ENABLE_NOTIFY_ID ;
     static integer  AXI_MSGID_INVALID_ATTRIBUTE_ENABLE_ID_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_XACT_TIMEOUT_NOTIFY_ID ;
     static integer  AXI_MSGID_SLAVE_EXTRA_RESPONSE_NOTIFY_ID ;
     static integer  AXI_MSGID_X_Z_TERMINATE_SIMULATION_NOTIFY_ID ;
     bit  m_vmtLog_awvalid ;
     VmtSPDrive  m_vmtSPDrive_awvalid ;
     bit [(64-1):0] m_vmtLog_awaddr ;
     VmtSPDrive  m_vmtSPDrive_awaddr ;
     bit [(10-1):0] m_vmtLog_awlen ;
     VmtSPDrive  m_vmtSPDrive_awlen ;
     bit [(3-1):0] m_vmtLog_awsize ;
     VmtSPDrive  m_vmtSPDrive_awsize ;
     bit [(2-1):0] m_vmtLog_awburst ;
     VmtSPDrive  m_vmtSPDrive_awburst ;
     bit [(2-1):0] m_vmtLog_awlock ;
     VmtSPDrive  m_vmtSPDrive_awlock ;
     bit [(4-1):0] m_vmtLog_awcache ;
     VmtSPDrive  m_vmtSPDrive_awcache ;
     bit [(3-1):0] m_vmtLog_awprot ;
     VmtSPDrive  m_vmtSPDrive_awprot ;
     bit [(32-1):0] m_vmtLog_awid ;
     VmtSPDrive  m_vmtSPDrive_awid ;
     bit [(64-1):0] m_vmtLog_awsideband ;
     VmtSPDrive  m_vmtSPDrive_awsideband ;
     bit  m_vmtLog_arvalid ;
     VmtSPDrive  m_vmtSPDrive_arvalid ;
     bit [(64-1):0] m_vmtLog_araddr ;
     VmtSPDrive  m_vmtSPDrive_araddr ;
     bit [(10-1):0] m_vmtLog_arlen ;
     VmtSPDrive  m_vmtSPDrive_arlen ;
     bit [(3-1):0] m_vmtLog_arsize ;
     VmtSPDrive  m_vmtSPDrive_arsize ;
     bit [(2-1):0] m_vmtLog_arburst ;
     VmtSPDrive  m_vmtSPDrive_arburst ;
     bit [(2-1):0] m_vmtLog_arlock ;
     VmtSPDrive  m_vmtSPDrive_arlock ;
     bit [(4-1):0] m_vmtLog_arcache ;
     VmtSPDrive  m_vmtSPDrive_arcache ;
     bit [(3-1):0] m_vmtLog_arprot ;
     VmtSPDrive  m_vmtSPDrive_arprot ;
     bit [(32-1):0] m_vmtLog_arid ;
     VmtSPDrive  m_vmtSPDrive_arid ;
     bit [(64-1):0] m_vmtLog_arsideband ;
     VmtSPDrive  m_vmtSPDrive_arsideband ;
     bit  m_vmtLog_rready ;
     VmtSPDrive  m_vmtSPDrive_rready ;
     bit  m_vmtLog_wvalid ;
     VmtSPDrive  m_vmtSPDrive_wvalid ;
     bit  m_vmtLog_wlast ;
     VmtSPDrive  m_vmtSPDrive_wlast ;
     bit [(1024-1):0] m_vmtLog_wdata ;
     VmtSPDrive  m_vmtSPDrive_wdata ;
     bit [(64-1):0] m_vmtLog_wsideband ;
     VmtSPDrive  m_vmtSPDrive_wsideband ;
     bit [(128-1):0] m_vmtLog_wstrb ;
     VmtSPDrive  m_vmtSPDrive_wstrb ;
     bit [(32-1):0] m_vmtLog_wid ;
     VmtSPDrive  m_vmtSPDrive_wid ;
     bit  m_vmtLog_bready ;
     VmtSPDrive  m_vmtSPDrive_bready ;
     bit [(64-1):0] m_vmtLog_bsideband ;
     VmtSPDrive  m_vmtSPDrive_bsideband ;
     bit  m_vmtLog_csysack ;
     VmtSPDrive  m_vmtSPDrive_csysack ;
     bit  m_vmtLog_cactive ;
     VmtSPDrive  m_vmtSPDrive_cactive ;
     AxiMstrCfg  m_oCfg ;
     AxiAddrChDriver  m_oWrAddrChDr ;
     AxiAddrChDriver  m_oRdAddrChDr ;
     AxiWriteChDriver  m_oWriteChDr ;
     AxiReadChReceiver  m_oReadChRcvr ;
     AxiRespChReceiver  m_oRespChRcvr ;
     AxiMstrXmitMgr  m_oXmitMgr ;
     AxiMstrRcvMgr  m_oRcvrMgr ;
     AxiMstrOutStndngMgr  m_oOutngXactMgr ;
     AxiMasterBuffer_channel  m_oRequestChan ;
     AxiMasterBuffer_channel  m_oResultChan ;
     AxiMasterBuffer_channel  m_rvfRequstedXactCh ;
     integer  m_semaReqRvmCh ;
     AxiMasterBuffer_channel  m_rvfResultXactCh ;
     AxiMstrPortConnectVars  m_port_connect ;
     integer  m_flushOption ;
     integer  m_bInternalProcessRunning ;
     integer  m_blPortsRunning ;
     integer  m_blAllowRcvrProcess ;
     event  m_evTerminateAll ;
     event  m_evTerminateAllDone ;
     integer  m_bResetCmdSrc ;
     event  m_evTerminateResetControl ;
     integer  m_blXactorStopped ;
     task new ();
endtask 
     virtual task checkPortConnect ();
endtask 
     virtual protected task resetModelConfiguration ();
endtask 
     virtual protected task resetModelSpecific ();
endtask 
     virtual function bit mapRvmToVmtResetTypes ();
endfunction 
     task sendBasicXactObj ();
endtask 
     function string getName ();
endfunction 
     function string getSuiteName ();
endfunction 
     function string getType ();
endfunction 
     virtual task execSetConfigParam ();
endtask 
     virtual task execGetConfigParam ();
endtask 
     task execSendXact ();
endtask 
     task execGetResult ();
endtask 
     task execSetBufferDataPattern ();
endtask 
     function integer execValidateBuffer ();
endfunction 
     task completeCommand ();
endtask 
     function integer constructXactNotification ();
endfunction 
     local task doSaveReslutCheckOnXact ();
endtask 
     virtual protected task logPorts ();
endtask 
     virtual protected task logVersions ();
endtask 
     protected function integer hasCSupport ();
endfunction 
     local task internalClockGen ();
endtask 
     local task rcvAclk ();
endtask 
     local task resetControl ();
endtask 
     local task connect_module ();
endtask 
     local task connect_module_port_signal ();
endtask 
     local task check_required_ports ();
endtask 
     local task check_configurable_ports ();
endtask 
     local task drive_reset ();
endtask 
     function getRequestedXactRvfCh ();
endfunction 
     function getResultXactRvfCh ();
endfunction 
     function void getPort ();
endfunction 
     local task constructInternalMgrs ();
endtask 
     local task startAllInternalObjsProcess ();
endtask 
     local task protocolReset ();
endtask 
     local task resetBufMgr ();
endtask 
     local task cleanupNotifiyBufObjs ();
endtask 
     function getMstrCfg ();
endfunction 
     function getXmitMgr ();
endfunction 
     task execSetBufDataPattern ();
endtask 
     task execSetReady ();
endtask 
 endclass 

class AxiMaster  extends AxiMasterInternal ;
     task new ();
endtask 
     task start ();
endtask 
     task send_xact ();
endtask 
     task get_result ();
endtask 
     task set_buffer_data_pattern ();
endtask 
     task set_ready ();
endtask 
     function string getSuiteLicVer ();
endfunction 
     task new_stream ();
endtask 
     task end_stream ();
endtask 
     task set_port ();
endtask 
     task get_port ();
endtask 
     task delete_handle ();
endtask 
     task get_version ();
endtask 
     task execGetVersion ();
endtask 
 endclass 

class dw_vip_axi_master_status  extends dw_vip_data ;
     typedef enum{
          MASTER_SEND_XACT_COMPLETE=0,
          MASTER_FLUSH_XACT_IN_PROTOCOL_RESET=1,
          MISMATCH_XACCESS_CTRL=2,
          UNMATCHED_XACCESS_WR=3
     } status_enum;
     status_enum  m_enStatus ;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     function allocate ();
endfunction 
     function copy ();
endfunction 
     task new ();
endtask 
 endclass 

class dw_vip_axi_master_transaction  extends dw_vip_axi_transaction ;
     VmtBooleanEnum  m_enReadExp ;
     bit [1024-1:0] m_bvvReadExpData [*] ;
     resp_type_enum  m_envReadExpResp [*] ;
     static vmm_log  m_oSharedLog ;
     rand integer  m_nAvalidWvalidDelay ;
     rand integer  m_nNextAvalidDelay ;
     rand integer  m_nBvalidBreadyDelay ;
     rand integer  m_nRreadyDelay ;
     rand integer  m_nBreadyDelay ;
     rand integer  m_nvRreadyDelay [*] ;
     rand integer  m_nvNextWvalidDelay [*] ;
     rand integer  m_nvRvalidRreadyDelay [*] ;
     rand integer  m_nWriteInterleaveSize ;
     rand integer  m_nvWriteInterleave  ;
     rand VmtBooleanEnum  m_enStartNewInterleave ;
     rand integer  m_nXactTimeOut ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual task display ();
endtask 
     virtual function string psdisplay ();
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
     virtual function string getClassName ();
endfunction 
     virtual protected task copy_data ();
endtask 
 endclass 

class dw_vip_axi_master_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_axi_master_extended_transaction  extends dw_vip_axi_master_transaction ;
     static vmm_log  m_oSharedLog ;
     rand bit [63:0] m_bvAddrSideband ;
     rand bit [63:0] m_bvvDataSideband [*] ;
     bit [63:0] m_bvBrespSideband ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     virtual task display ();
endtask 
     virtual function string psdisplay ();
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
     virtual function string getClassName ();
endfunction 
     virtual protected task copy_data ();
endtask 
     virtual task resizeArrays ();
endtask 
 endclass 

class dw_vip_axi_master_rvm  extends dw_vip_axi_model_rvm ;
     dw_vip_axi_master_transaction  m_oOutputFactory ;
     dw_vip_axi_master_transaction_channel  m_oInputChannel ;
     dw_vip_axi_master_transaction_channel  m_oOutputChannel ;
     dw_vip_axi_master_extended_transaction  m_oOutputExtendedFactory ;
     dw_vip_axi_port_model_configuration  m_oRvmPortCfg ;
     task new ();
endtask 
     function getModel ();
endfunction 
     function getAxiMaster ();
endfunction 
     virtual task reset_xactor ();
endtask 
     protected function integer extendedMasterXact ();
endfunction 
     virtual protected task main_t ();
endtask 
     virtual protected function newTypedCfg ();
endfunction 
     virtual protected function integer newTypedXactHandle ();
endfunction 
     virtual protected function newTypedOutXact ();
endfunction 
     virtual protected task mapStaticConfiguration ();
endtask 
     virtual protected task mapDynamicConfiguration ();
endtask 
     virtual protected task loadStaticConfiguration ();
endtask 
     virtual protected task loadDynamicConfiguration ();
endtask 
     virtual protected task doPostChanGet ();
endtask 
     virtual protected task doPreChanPut ();
endtask 
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected task mapToTransaction ();
endtask 
     virtual protected task setMaxActiveChanMgr ();
endtask 
     virtual protected function integer isValidChan ();
endfunction 
     virtual task sneakXact ();
endtask 
     virtual function getXact_t ();
endfunction 
     protected task copyResultToCommandXact ();
endtask 
     local function integer isValidConfig ();
endfunction 
     local task localEndCommand ();
endtask 
     local task localCatchCompletion ();
endtask 
     protected task post_input_channel_get ();
endtask 
     protected task pre_output_channel_put ();
endtask 
 endclass 

class dw_vip_axi_master_rvm_callbacks  extends vmm_xactor_callbacks ;
     virtual task post_input_channel_get ();
endtask 
     virtual task pre_output_channel_put ();
endtask 
     virtual task input_channel_cov ();
endtask 
     virtual task output_channel_cov ();
endtask 
 endclass 


endpackage
