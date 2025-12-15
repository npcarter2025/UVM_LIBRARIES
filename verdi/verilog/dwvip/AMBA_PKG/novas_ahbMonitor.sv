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

package AhbMonitor_rvm;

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
     dw_vip_amba_ahbmonitorcore_idle,
     dw_vip_amba_ahbmonitorcore_nseq,
     dw_vip_amba_ahbmonitorcore_seq,
     dw_vip_amba_ahbmonitorcore_busy
} DW_VIP_AMBA_AHBMONITORCORE_BUS_STATES_ENUM;
typedef enum{
     dw_vip_amba_ahbmonitorcore_idle2idle,
     dw_vip_amba_ahbmonitorcore_idle2nseq,
     dw_vip_amba_ahbmonitorcore_idle2seq,
     dw_vip_amba_ahbmonitorcore_idle2busy,
     dw_vip_amba_ahbmonitorcore_idle2any,
     dw_vip_amba_ahbmonitorcore_idle2legal,
     dw_vip_amba_ahbmonitorcore_nseq2nseq,
     dw_vip_amba_ahbmonitorcore_nseq2idle,
     dw_vip_amba_ahbmonitorcore_nseq2seq,
     dw_vip_amba_ahbmonitorcore_nseq2busy,
     dw_vip_amba_ahbmonitorcore_nseq2any,
     dw_vip_amba_ahbmonitorcore_seq2seq,
     dw_vip_amba_ahbmonitorcore_seq2nseq,
     dw_vip_amba_ahbmonitorcore_seq2busy,
     dw_vip_amba_ahbmonitorcore_seq2idle,
     dw_vip_amba_ahbmonitorcore_seq2new,
     dw_vip_amba_ahbmonitorcore_seq2any,
     dw_vip_amba_ahbmonitorcore_busy2busy,
     dw_vip_amba_ahbmonitorcore_busy2seq,
     dw_vip_amba_ahbmonitorcore_busy2nseq,
     dw_vip_amba_ahbmonitorcore_busy2idle,
     dw_vip_amba_ahbmonitorcore_busy2new,
     dw_vip_amba_ahbmonitorcore_busy2any
} DW_VIP_AMBA_AHBMONITORCORE_BUS_TRANS_ENUM;
typedef enum{
     dw_vip_amba_ahbmonitorcore_read,
     dw_vip_amba_ahbmonitorcore_write,
     dw_vip_amba_ahbmonitorcore_single,
     dw_vip_amba_ahbmonitorcore_incr,
     dw_vip_amba_ahbmonitorcore_incr4,
     dw_vip_amba_ahbmonitorcore_incr8,
     dw_vip_amba_ahbmonitorcore_incr16,
     dw_vip_amba_ahbmonitorcore_wrap4,
     dw_vip_amba_ahbmonitorcore_wrap8,
     dw_vip_amba_ahbmonitorcore_wrap16,
     dw_vip_amba_ahbmonitorcore_anywrap,
     dw_vip_amba_ahbmonitorcore_anyincr,
     dw_vip_amba_ahbmonitorcore_anytype,
     dw_vip_amba_ahbmonitorcore_fixed_incr,
     dw_vip_amba_ahbmonitorcore_no_burst
} DW_VIP_AMBA_AHBMONITORCORE_XFERMODE_ENUM;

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
typedef class dw_vip_ahb_transaction ;
typedef class dw_vip_ahb_transaction_channel ;
typedef class dw_vip_ahb_sequence_response_per_beat ;
typedef class dw_vip_ahb_monitor_transaction ;
typedef class dw_vip_ahb_monitor_transaction_channel ;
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
typedef class VmtAddPtmIntRangeCommand ;
typedef class VmtAddPtmBitvecRangeCommand ;
typedef class VmtAllowEnumItemCommand ;
typedef class VmtDisallowEnumItemCommand ;
typedef class VmtSetPtmConstraintsCommand ;
typedef class VmtClearPtmConstraintsCommand ;
typedef class VmtSetPtmAttrRelationsCommand ;
typedef class VmtPtmDumpCommand ;
typedef class VmtNewTsmCommand ;
typedef class VmtTsmDumpCommand ;
typedef class VmtAddTsmItemCommand ;
typedef class VmtAddTsmRepeatRangeCommand ;
typedef class VmtGetTsmLastIndexCommand ;
typedef class VmtGetTsmItemCommand ;
typedef class VmtClearTsmItemsCommand ;
typedef class VmtSetTsmAttrRelationsCommand ;
typedef class VmtClearTsmConstraintsCommand ;
typedef class VmtClearTsmRepeatRangesCommand ;
typedef class VmtNewTcmCommand ;
typedef class VmtTcmDumpCommand ;
typedef class VmtAddTcmItemCommand ;
typedef class VmtAddTcmRepeatRangeCommand ;
typedef class VmtGetTcmLastIndexCommand ;
typedef class VmtGetTcmItemCommand ;
typedef class VmtClearTcmItemsCommand ;
typedef class VmtNewCoverageGroupCommand ;
typedef class VmtNewCoveragePointCommand ;
typedef class VmtGetCpByNameCommand ;
typedef class VmtCovDumpCommand ;
typedef class VmtAddCpItemCommand ;
typedef class VmtAddCpRepeatRangeCommand ;
typedef class VmtGetCpLastIndexCommand ;
typedef class VmtGetCpItemCommand ;
typedef class VmtClearCpItemsCommand ;
typedef class VmtSetCpAttrRelationsCommand ;
typedef class VmtAddCpKeywordCommand ;
typedef class VmtEnableCpCommand ;
typedef class VmtDisableCpCommand ;
typedef class VmtIsCpEnabledCommand ;
typedef class VmtEnableCpNotificationCommand ;
typedef class VmtDisableCpNotificationCommand ;
typedef class VmtIsCpNotificationEnabledCommand ;
typedef class VmtSetCpNotifyIdCommand ;
typedef class VmtSetCpHitCountLimitCommand ;
typedef class VmtGetCpHitCountCommand ;
typedef class VmtEnableCpsByGroupCommand ;
typedef class VmtDisableCpsByGroupCommand ;
typedef class VmtEnableCpNotificationByGroupCommand ;
typedef class VmtDisableCpNotificationByGroupCommand ;
typedef class VmtEnableCpsByKeywordCommand ;
typedef class VmtDisableCpsByKeywordCommand ;
typedef class VmtEnableCpNotificationByKeywordCommand ;
typedef class VmtDisableCpNotificationByKeywordCommand ;
typedef class VmtCopyTmCommand ;
typedef class VmtClearCpHitCountCommand ;
typedef class VmtClearCpHitCountByGroupCommand ;
typedef class VmtClearCpHitCountByKeywordCommand ;
typedef class AhbMonitorReportCoverageCommand ;
typedef class AhbMonitorQueryCoverageCommand ;
typedef class AhbMonitorSaveCoverageCommand ;
typedef class AhbMonitorNewAhbTransactionMonitorCommand ;
typedef class AhbMonitorStartCoverageCommand ;
typedef class AhbMonitorStopCoverageCommand ;
typedef class AhbMonitorClearCoverageCommand ;
typedef class AmbaLibrary ;
typedef class AmbaXact ;
typedef class RespPerBeat ;
typedef class Arm11RespPerBeat ;
typedef class AhbXact ;
typedef class AmbaBufferMgr ;
typedef class Fevent ;
typedef class AmbaModel ;
typedef class AhbCoverage ;
typedef class AhbMonitorCore ;
typedef class VmtProtocolTransactionMonitor ;
typedef class AhbAddressBitVectorRange64 ;
typedef class AhbDataBitVectorRange1024 ;
typedef class AhbProtBitVectorRange4 ;
typedef class AhbTransactionMonitor ;
typedef class AhbMonitorInputVars ;
typedef class AhbMonitor ;
typedef class dw_vip_ahb_monitor_rvm_callbacks ;
typedef class dw_vip_ahb_monitor_rvm ;
typedef class dw_vip_ahb_monitor_error_cov ;
typedef class dw_vip_ahb_monitor_activity_cov ;
typedef class dw_vip_ahb_monitor_def_cov_data_callbacks ;
typedef class dw_vip_ahb_monitor_def_cov_callbacks ;
typedef class dw_vip_ahb_monitor_arm11_def_cov_callbacks ;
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

class dw_vip_ahb_transaction  extends dw_vip_data ;
     typedef enum{
          XFER_SIZE_8BIT=0,
          XFER_SIZE_16BIT=1,
          XFER_SIZE_32BIT=2,
          XFER_SIZE_64BIT=3,
          XFER_SIZE_128BIT=4,
          XFER_SIZE_256BIT=5,
          XFER_SIZE_512BIT=6,
          XFER_SIZE_1024BIT=7
     } xfer_size_enum;
     typedef enum{
          SINGLE,
          INCR,
          WRAP4,
          INCR4,
          WRAP8,
          INCR8,
          WRAP16,
          INCR16
     } burst_type_enum;
     typedef enum{
          READ,
          WRITE,
          IDLE
     } xact_type_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand integer  m_nNumBytes ;
     rand bit [7:0] m_bvvData [*] ;
     rand integer  m_nNumBeats ;
     rand integer  m_nvBusy [*] ;
     rand bit [63:0] m_bvAddress ;
     rand xfer_size_enum  m_enXferSize ;
     rand burst_type_enum  m_enBurstType ;
     rand xact_type_enum  m_enXactType ;
     rand VmtBooleanEnum  m_enLock ;
     rand VmtBooleanEnum  m_enDataAccess ;
     rand VmtBooleanEnum  m_enPrivAccess ;
     rand VmtBooleanEnum  m_enBufferable ;
     rand VmtBooleanEnum  m_enCacheable ;
     integer  BURST_STARTED ;
     rand bit [127:0] m_bvvHbstrbArm11 [*] ;
     rand bit [1:0] m_bvHprotArm11 ;
     task new ();
endtask 
     task post_randomize ();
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
     virtual function integer rand_mode_op ();
endfunction 
 endclass 

class dw_vip_ahb_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_ahb_sequence_response_per_beat  extends dw_vip_data ;
     bit [1:0] m_bvResponses ;
     integer  m_nvNumWaits ;
     bit  m_bvArm11Responses ;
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

class dw_vip_ahb_monitor_transaction  extends dw_vip_ahb_transaction ;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     integer  m_nTransmittedBeats ;
     integer  m_nSrcMaster ;
     integer  m_nDestSlave ;
     VmtBooleanEnum  m_enEbtInBurst ;
     dw_vip_ahb_sequence_response_per_beat  m_ovAhbBeatSeqResponses ;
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
 endclass 

class dw_vip_ahb_monitor_transaction_channel  extends vmm_channel_class ;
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

class VmtAddPtmIntRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_ptm_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_low ;
     VmtIntegerArg  m_high ;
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

class VmtAddPtmBitvecRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_ptm_handle ;
     VmtStringArg  m_attr_id ;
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

class VmtAllowEnumItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_ptm_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_item_id ;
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

class VmtDisallowEnumItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_ptm_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_item_id ;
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

class VmtSetPtmConstraintsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_ptm_handle ;
     VmtStringArg  m_expression ;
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

class VmtClearPtmConstraintsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_ptmHandle ;
     VmtStringArg  m_attrId ;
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

class VmtSetPtmAttrRelationsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_ptm_handle ;
     VmtStringArg  m_expression ;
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

class VmtPtmDumpCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_ptm_handle ;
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

class VmtNewTsmCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsmHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtTsmDumpCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsm_handle ;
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

class VmtAddTsmItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsmHandle ;
     VmtIntegerArg  m_tmHandle ;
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

class VmtAddTsmRepeatRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsmHandle ;
     VmtIntegerArg  m_low ;
     VmtIntegerArg  m_high ;
     VmtIntegerArg  m_index ;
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

class VmtGetTsmLastIndexCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsmHandle ;
     VmtIntegerArg  m_lastIndex ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getLastIndex ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetTsmItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsmHandle ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_tmHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearTsmItemsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsmHandle ;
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

class VmtSetTsmAttrRelationsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsm_handle ;
     VmtStringArg  m_expression ;
     VmtIntegerArg  m_index ;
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

class VmtClearTsmConstraintsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsm_handle ;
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

class VmtClearTsmRepeatRangesCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tsm_handle ;
     VmtIntegerArg  m_index ;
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

class VmtNewTcmCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tcmHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtTcmDumpCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tcm_handle ;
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

class VmtAddTcmItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tcmHandle ;
     VmtIntegerArg  m_tmHandle ;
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

class VmtAddTcmRepeatRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tcmHandle ;
     VmtIntegerArg  m_low ;
     VmtIntegerArg  m_high ;
     VmtIntegerArg  m_index ;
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

class VmtGetTcmLastIndexCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tcmHandle ;
     VmtIntegerArg  m_lastIndex ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getLastIndex ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetTcmItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tcmHandle ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_tmHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearTcmItemsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_tcmHandle ;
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

class VmtNewCoverageGroupCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cgHandle ;
     VmtStringArg  m_cgName ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtNewCoveragePointCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cgHandle ;
     VmtIntegerArg  m_cpHandle ;
     VmtStringArg  m_cpName ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetCpByNameCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtStringArg  m_cpName ;
     VmtIntegerArg  m_cpHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtCovDumpCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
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

class VmtAddCpItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_tmHandle ;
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

class VmtAddCpRepeatRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_low ;
     VmtIntegerArg  m_high ;
     VmtIntegerArg  m_index ;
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

class VmtGetCpLastIndexCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_lastIndex ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getLastIndex ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetCpItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_tmHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearCpItemsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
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

class VmtSetCpAttrRelationsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cp_handle ;
     VmtStringArg  m_expression ;
     VmtIntegerArg  m_index ;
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

class VmtAddCpKeywordCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtStringArg  m_keyword ;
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

class VmtEnableCpCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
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

class VmtDisableCpCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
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

class VmtIsCpEnabledCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_enabled ;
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
     function integer getEnabled ();
endfunction 
 endclass 

class VmtEnableCpNotificationCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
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

class VmtDisableCpNotificationCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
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

class VmtIsCpNotificationEnabledCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_enabled ;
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
     function integer getEnabled ();
endfunction 
 endclass 

class VmtSetCpNotifyIdCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_notifyId ;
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

class VmtSetCpHitCountLimitCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_hitCountLimit ;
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

class VmtGetCpHitCountCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
     VmtIntegerArg  m_hitCount ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHitCount ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtEnableCpsByGroupCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cgHandle ;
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

class VmtDisableCpsByGroupCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cgHandle ;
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

class VmtEnableCpNotificationByGroupCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cgHandle ;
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

class VmtDisableCpNotificationByGroupCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cgHandle ;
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

class VmtEnableCpsByKeywordCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtStringArg  m_keyword ;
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

class VmtDisableCpsByKeywordCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtStringArg  m_keyword ;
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

class VmtEnableCpNotificationByKeywordCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtStringArg  m_keyword ;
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

class VmtDisableCpNotificationByKeywordCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtStringArg  m_keyword ;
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

class VmtCopyTmCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tm_handle ;
     VmtIntegerArg  m_new_tm_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getNewTmHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearCpHitCountCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cpHandle ;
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

class VmtClearCpHitCountByGroupCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtIntegerArg  m_cgHandle ;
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

class VmtClearCpHitCountByKeywordCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtModel  m_modelRef ;
     VmtStringArg  m_keyword ;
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

class AhbMonitorReportCoverageCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtStringArg  m_prefix ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class AhbMonitorQueryCoverageCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtStringArg  m_prefix ;
     VmtIntegerArg  m_query_type ;
     VmtIntegerArg  m_cp_handle ;
     VmtIntegerArg  m_reply ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getReply ();
endfunction 
 endclass 

class AhbMonitorSaveCoverageCommand  extends VmtCmd ;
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

class AhbMonitorNewAhbTransactionMonitorCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_xactHandle ;
     VmtStringArg  m_constraints ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class AhbMonitorStartCoverageCommand  extends VmtCmd ;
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

class AhbMonitorStopCoverageCommand  extends VmtCmd ;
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

class AhbMonitorClearCoverageCommand  extends VmtCmd ;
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

class AmbaLibrary  ;
     function integer check_natural ();
endfunction 
     function integer check_boolean ();
endfunction 
     function integer check_ahb_data_bit_width ();
endfunction 
     function integer check_ahb_addr_bit_width ();
endfunction 
     function bit gen_addr_string ();
endfunction 
     function bit gen_data_string ();
endfunction 
     function integer log2 ();
endfunction 
     function integer pow2 ();
endfunction 
     function integer check_bus_param ();
endfunction 
     task dec_byte_en ();
endtask 
     task gen_next_addr ();
endtask 
     function integer chk_addr_align ();
endfunction 
     function integer chk_addr ();
endfunction 
     function integer chk_addr_size ();
endfunction 
     function integer dec_burst_beats ();
endfunction 
 endclass 

class AmbaXact  ;
     VmtModel  m_modelRef ;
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
     virtual function bit load ();
endfunction 
     virtual task save ();
endtask 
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
     virtual protected task sendInvalidAttrMsg ();
endtask 
 endclass 

class RespPerBeat  ;
     bit [1:0] m_bvResponses ;
     integer  m_nvNumWaits ;
     task new ();
endtask 
 endclass 

class Arm11RespPerBeat  ;
     bit  m_bvArm11Responses ;
     task new ();
endtask 
 endclass 

class AhbXact  extends AmbaXact ;
     bit [64-1:0] m_bvHaddr ;
     bit  m_bHwrite ;
     bit [3-1:0] m_bvHsize ;
     bit [3-1:0] m_bvHburst ;
     bit [4-1:0] m_bvHprot ;
     bit  m_bHlock ;
     bit [1024-1:0] m_bvvHdata ;
     integer  m_nvBusys ;
     RespPerBeat  m_ovResponses ;
     integer  m_nvBeatAllocated ;
     bit [127:0] m_bvvHbstrbArm11 ;
     bit [1:0] m_bvHprotArm11 ;
     Arm11RespPerBeat  m_ovArm11Responses ;
     integer  m_nSrcMaster ;
     integer  m_nDestSlave ;
     integer  m_nTransmittedBeats ;
     bit  m_bEbtInBurst ;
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
     virtual task getBeatResponse ();
endtask 
     virtual task getBeatArm11Response ();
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
     virtual function bit load ();
endfunction 
     virtual task save ();
endtask 
     virtual function integer getAttrType ();
endfunction 
     virtual function string attrIdToStr ();
endfunction 
 endclass 

class AmbaBufferMgr  ;
     VmtModel  m_model ;
     AmbaXact  m_bufArray [*] ;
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
     function getAmbaXact ();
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
     virtual function integer isAmbaXact ();
endfunction 
     virtual task execGetBeatResponse ();
endtask 
     virtual task execGetBeatArm11Response ();
endtask 
     virtual function getAhbXact ();
endfunction 
 endclass 

class Fevent  ;
     event  e ;
     integer  f ;
     task ftrigger ();
endtask 
     task freset ();
endtask 
     function integer fcheck ();
endfunction 
 endclass 

class AmbaModel  extends VmtXactModel ;
     static integer  AMBA_MSGID_INVALID_POSITION_NOTIFY_ID ;
     static integer  AMBA_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  AMBA_MSGID_INVALID_ATTRIBUTE_INT_NOTIFY_ID ;
     static integer  AMBA_MSGID_INVALID_ATTRIBUTE_ID_NOTIFY_ID ;
     static integer  AMBA_MSGID_BUFFER_ATTRIBUTE_OPERATION_ERROR_NOTIFY_ID ;
     static integer  AMBA_MSGID_INVALID_RESPONSE_POSITION_INDEX_OF_BEAT_NOTIFY_ID ;
     static integer  AMBA_MSGID_INVALID_ATTRIBUTE_BITVEC_NOTIFY_ID ;
     integer  m_killApp ;
     integer  m_startApp ;
     static AmbaLibrary  m_ambalib ;
     AmbaBufferMgr  m_oBufMgr ;
     task new ();
endtask 
     function integer check_illegal ();
endfunction 
     function integer get_illegal ();
endfunction 
     task flush_illegal ();
endtask 
     virtual function string getType ();
endfunction 
     protected task load_illegal ();
endtask 
     protected function integer Started ();
endfunction 
     protected function integer Killed ();
endfunction 
     protected task WaitStopKill ();
endtask 
     protected function string amba_lib_get_version ();
endfunction 
 endclass 

class AhbCoverage  ;
     task new ();
endtask 
     task new_coverage ();
endtask 
     task on ();
endtask 
     task off ();
endtask 
     task clear ();
endtask 
     task report ();
endtask 
     function integer report_cross ();
endfunction 
     task save ();
endtask 
     task load ();
endtask 
     function integer query_hits ();
endfunction 
     function integer incr_handle ();
endfunction 
     function integer get_cov_obj_bin ();
endfunction 
 endclass 

class AhbMonitorCore  extends AmbaModel ;
     static integer  AHBMONITOR_MSGID_WAIT_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_END_WAIT_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DETECTED_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HWDATA_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HWRITE_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HADDR_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HPROT_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HSIZE_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HBURST_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HBUSREQ_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HLOCK_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_TRANSACTION_LOGGER_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_TRANSACTION_LOGGER_STOP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_PROTOCOL_CHECKER_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_PROTOCOL_CHECKER_STOP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_MONITOR_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_MONITOR_STOP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_SAVED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_LOADED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_FILE_NOT_FOUND_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_CLEARED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SAVE_COVERAGE_WITHOUT_INCR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_CANT_CHANGE_COVERAGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_NO_CROSS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INCRCOV_CHANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_COVERAGE_POINT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_COVERAGE_QUERY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_CANT_SET_PARAM_BEFORE_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_CANT_SET_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ABSENT_SLV_SPLIT_CAPABLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_INVALID_PARAM_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_INT_VALUE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_STR_VALUE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_NOT_PRESENT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_HBURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_HSIZE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_BUS_WIDTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_STATE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_SIZE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_BURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_HADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_PORT_DEPTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MISSING_PORT_CONNECTION_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_PORT_DEPTH_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_PORT_WIDTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HADDR_INVALID_WIDTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HDATA_INVALID_WIDTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_ARBITER_SIGNAL_NOT_CONNECTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_ARBITER_SIGNAL_IGNORE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_HGRANT_NOT_HIGH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_SLAVE_RETRY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_SLAVE_SPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_REQ_BUS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_OWNS_BUS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_DROP_B4_GRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_LOST_BUT_REQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_REQ_BUS_DONE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DEFAULT_OR_DUMMY_NOT_GRANTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DUMMY_MASTER_NOT_GRANTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_COMPLETE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_WR_DATAPHASE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_RD_DATAPHASE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_VERBOSE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HTRANS_CHANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_SPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SPLIT_COMPLETE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCKED_XFER_SPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCKED_SPLIT_COMPLETE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_NON_SPLIT_SLAVE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MULT_HSPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RESPONSE_TIMEOUT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERROR_RESP_IN_WAIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RETRY_RESP_IN_WAIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SPLIT_RESP_IN_WAIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERROR_NOT_2CYCLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SPLIT_NOT_2CYCLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RETRY_NOT_2CYCLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DEFAULT_SLAVE_RESP_TO_NSEQ_SEQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DEFAULT_SLAVE_RESP_TO_IDLE_BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCKED_TRANSFER_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_COMPLETED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_RETRY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_WITHOUT_REQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_HGRANT_REMOVED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_EBT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_EBT_DETECTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_REBUILT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_DONE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_BURST_TRANS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_WILL_CROSS_1K_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_NO_HREADY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_CTRL_CHG_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HBUSREQ_BTWN_XFERS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_ADDR_CHG_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HSIZE_TOO_WIDE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ADDR_MISALIGN_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_SUMMARY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_CONTINUATION_BURST_SUMMARY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DUMMY_MASTER_NOT_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_END_OF_XACT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XACT_MAX_INT_RANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_DUT_VIOLATED_CONFIGURATION_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRMVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS1_ERROR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS1_CHANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS2_SEQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS2_BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS3_ERROR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS3_CHANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMWDATA_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_IDLE2BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_IDLE2SEQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMCTL_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBUSYCTL_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_CROSS_1K_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMHIGHADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMINCRADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMWRAPADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ADDR_MISALIGN_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_SIZE_EXCEED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBUSYEND_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMSINGLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURSTCMP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_2CYCLE_RESP_TO_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMSRADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURSTSTART_BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURSTSTART_SEQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURSTEND_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRMTOOWIDE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RECMDATAVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRMNOGRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMREQ1_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRMREQ2_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HBUSREQ_REMOVED_PREMATURE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMREQINCR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMLOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMASTLK_CHG_IN_BURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_LAST_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HTRANS_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_HTRANS_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMHBSTRB_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERREXACCESS_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRL2CACHE_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRSVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_IDLE_EXPECTED_ZERO_CYCLE_OK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BUSY_EXPECTED_ZERO_CYCLE_OK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_16WAITS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSRESP1_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSRESP2_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RECSDVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SPLIT_MORE_THAN_1CLK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSSPLIT2_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_RECSREADY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_RECSRESP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSRESP1_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSRESP2_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRXFAILRESP1_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRXFAILRESP2_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRAVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MULTI_HGRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMASTER_CHG_WAIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMASTER_NE_GRANTED_MASTER_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMSTLK_NOT_ASSERTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_HMLOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMASTER_CHG_LOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_GRANT_NOT_MASKED_FOR_SPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DUMMY_NOT_SPLIT_LOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_NO_IDLE_IN_SPLIT_LOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_LAST_GRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ZERO_HGRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRDVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MULT_HSEL_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HSEL_CHG_DURING_BURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HSEL_NOT_ASSERTED_NOTIFY_ID ;
     integer  err_mboxid ;
     event  clk_event ;
     event  reset_event ;
     AhbCoverage  cov ;
     integer  m_incremental_cov ;
     task new ();
endtask 
     protected function integer this_state ();
endfunction 
     protected function integer prev_state ();
endfunction 
     protected function integer this_trans ();
endfunction 
     protected function integer this_xfer ();
endfunction 
     protected function integer waitstate ();
endfunction 
     protected function integer prev_waitstate ();
endfunction 
     protected function string rwmode_str ();
endfunction 
     protected function string htrans_str ();
endfunction 
     protected function string size_str ();
endfunction 
     protected function string burst_str ();
endfunction 
     protected function integer burst_addr_inc ();
endfunction 
     protected function integer beats_in_burst ();
endfunction 
 endclass 

class VmtProtocolTransactionMonitor  extends VmtTransactionMonitor ;
     task new ();
endtask 
     virtual function string getType ();
endfunction 
     function integer getTransactionType ();
endfunction 
     task initializeXact ();
endtask 
     virtual local function integer parseIntegerAttribute ();
endfunction 
     virtual local function integer parseBitvecAttribute ();
endfunction 
     virtual local function integer parseEnumAttribute ();
endfunction 
     virtual protected task clearConstraintsInternal ();
endtask 
     task addIntRange ();
endtask 
     virtual task getIntRanges ();
endtask 
     virtual task addIntRangeInternal ();
endtask 
     virtual task getIntRangesInternal ();
endtask 
     task allowEnumItem ();
endtask 
     task getAllowedEnumItems ();
endtask 
     virtual task allowEnumItemInternal ();
endtask 
     virtual task getAllowedEnumItemsInternal ();
endtask 
     task disallowEnumItem ();
endtask 
     virtual task disallowEnumItemInternal ();
endtask 
     virtual task addBitvecRangeInternal ();
endtask 
     virtual task getBitvecRangesInternal ();
endtask 
     virtual function integer getIntAttr ();
endfunction 
     virtual function bit getBitvecAttrInternal ();
endfunction 
     virtual function integer getEnumAttr ();
endfunction 
     task setAttrRelations ();
endtask 
     virtual function integer evaluate ();
endfunction 
     protected function string getRelationExpressionString ();
endfunction 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     virtual task dump ();
endtask 
     function integer log ();
endfunction 
     virtual function string newName ();
endfunction 
 endclass 

class AhbAddressBitVectorRange64  ;
     bit [64-1:0] lo [*] ;
     bit [64-1:0] hi [*] ;
     task addRange ();
endtask 
     task getRanges ();
endtask 
     function integer isInRange ();
endfunction 
     task clearConstraints ();
endtask 
     function copy ();
endfunction 
 endclass 

class AhbDataBitVectorRange1024  ;
     bit [1024-1:0] lo [*] ;
     bit [1024-1:0] hi [*] ;
     task addRange ();
endtask 
     task getRanges ();
endtask 
     function integer isInRange ();
endfunction 
     task clearConstraints ();
endtask 
     function copy ();
endfunction 
 endclass 

class AhbProtBitVectorRange4  ;
     bit [4-1:0] lo [*] ;
     bit [4-1:0] hi [*] ;
     task addRange ();
endtask 
     task getRanges ();
endtask 
     function integer isInRange ();
endfunction 
     task clearConstraints ();
endtask 
     function copy ();
endfunction 
 endclass 

class AhbTransactionMonitor  extends VmtProtocolTransactionMonitor ;
     AhbMonitor  m_monitor ;
     VmtMonitorTransactionPipe  m_pending ;
     AhbAddressBitVectorRange64  m_address ;
     AhbAddressBitVectorRange64  m_start_address ;
     AhbDataBitVectorRange1024  m_data ;
     AhbProtBitVectorRange4  m_protection ;
     VmtTransactionEnumeration  m_xfer_type ;
     VmtTransactionEnumeration  m_xfer_dir ;
     VmtTransactionEnumeration  m_xfer_size ;
     VmtTransactionEnumeration  m_burst_type ;
     VmtTransactionEnumeration  m_locked ;
     VmtTransactionEnumeration  m_aligned ;
     VmtTransactionEnumeration  m_response ;
     VmtTransactionEnumeration  m_end_of_burst ;
     VmtTransactionEnumeration  m_cancelled ;
     VmtTransactionEnumeration  m_continued ;
     VmtTransactionEnumeration  m_valid ;
     VmtTransactionEnumeration  m_busy_position ;
     VmtTransactionEnumeration  m_rebuilt ;
     VmtTransactionEnumeration  m_before_wrap ;
     VmtTransactionEnumeration  m_just_before_wrap ;
     VmtTransactionEnumeration  m_just_after_wrap ;
     VmtTransactionEnumeration  m_prev_xfer ;
     VmtTransactionIntegerRange  m_offset ;
     VmtTransactionIntegerRange  m_offset_8 ;
     VmtTransactionIntegerRange  m_master ;
     VmtTransactionIntegerRange  m_slave ;
     VmtTransactionIntegerRange  m_num_ws ;
     VmtTransactionIntegerRange  m_num_beats ;
     VmtTransactionIntegerRange  m_num_transfers ;
     VmtTransactionIntegerRange  m_num_busys ;
     task new ();
endtask 
     virtual function string getType ();
endfunction 
     virtual protected task clearConstraintsInternal ();
endtask 
     virtual task addIntRangeInternal ();
endtask 
     virtual task getIntRanges ();
endtask 
     virtual task allowEnumItemInternal ();
endtask 
     virtual task disallowEnumItemInternal ();
endtask 
     virtual task getAllowedEnumItemsInternal ();
endtask 
     virtual task addBitvecRange ();
endtask 
     virtual task addBitvecRangeInternal ();
endtask 
     virtual task getBitvecRanges ();
endtask 
     virtual task getBitvecRangesInternal ();
endtask 
     virtual function integer evaluate ();
endfunction 
     virtual task dump ();
endtask 
     virtual function copy ();
endfunction 
     virtual protected task copyData ();
endtask 
     virtual function string newName ();
endfunction 
     local task allowEnum ();
endtask 
     local task disallowEnum ();
endtask 
     local task dumpEnum ();
endtask 
     local task dumpBitvec ();
endtask 
     local task dumpInteger ();
endtask 
     local function integer match_address ();
endfunction 
     local function integer match_data ();
endfunction 
     local function integer match_protection ();
endfunction 
     local function integer match_start_address ();
endfunction 
     local function integer match_integer ();
endfunction 
     local function integer match_enum ();
endfunction 
 endclass 

class AhbMonitorInputVars  ;
     bit  hresetn ;
     bit  hready ;
     bit  hwrite ;
     bit  hmastlock ;
     bit [64-1:0] haddr ;
     bit [3-1:0] hburst ;
     bit [4-1:0] hprot ;
     bit [3-1:0] hsize ;
     bit [2-1:0] htrans ;
     bit [1024-1:0] hrdata ;
     bit [1024-1:0] hwdata ;
     bit [16-1:0] hsel ;
     bit [16-1:0] hsplit [16] ;
     bit [2-1:0] hresp ;
     bit [4-1:0] hmaster ;
     bit [16-1:0] hbusreq ;
     bit [16-1:0] hgrant ;
     bit [16-1:0] hlock ;
     bit  prev_hresetn ;
     bit  prev_hready ;
     bit  prev_hwrite ;
     bit  prev_hmastlock ;
     bit [64-1:0] prev_haddr ;
     bit [3-1:0] prev_hburst ;
     bit [4-1:0] prev_hprot ;
     bit [3-1:0] prev_hsize ;
     bit [2-1:0] prev_htrans ;
     bit [1024-1:0] prev_hrdata ;
     bit [1024-1:0] prev_hwdata ;
     bit [16-1:0] prev_hsel ;
     bit [16-1:0] prev_hsplit [16] ;
     bit [2-1:0] prev_hresp ;
     bit [4-1:0] prev_hmaster ;
     bit [16-1:0] prev_hbusreq ;
     bit [16-1:0] prev_hgrant ;
     bit [16-1:0] prev_hlock ;
     bit [4-1:0] prev_hmaster_with_hready ;
     bit [4-1:0] hmaster_with_hready ;
     bit [16-1:0] prev_hsplit_OR ;
     bit [16-1:0] hsplit_OR ;
     bit [127:0] hbstrb_arm11 ;
     bit [127:0] prev_hbstrb_arm11 ;
     bit [1:0] hprot_arm11 ;
     bit [1:0] prev_hprot_arm11 ;
     bit  hresp_arm11 ;
     bit  prev_hresp_arm11 ;
 endclass 

class AhbMonitor  extends AhbMonitorCore ;
     integer  dummy_mst_num ;
     AhbMonitorInputVars  m_input ;
     integer  arbmon ;
     integer  master_present [16] ;
     integer  slave_present [16] ;
     integer  split_capable [16] ;
     task new ();
endtask 
     virtual task checkPortConnect ();
endtask 
     task report_coverage ();
endtask 
     task query_coverage ();
endtask 
     task save_coverage ();
endtask 
     task start_coverage ();
endtask 
     task stop_coverage ();
endtask 
     task clear_coverage ();
endtask 
     task new_ahb_transaction_monitor ();
endtask 
     virtual function string getName ();
endfunction 
     virtual function string getSuiteName ();
endfunction 
     virtual function string getType ();
endfunction 
     virtual protected task logPorts ();
endtask 
     virtual protected task logVersions ();
endtask 
     protected function integer hasCSupport ();
endfunction 
     function string getSuiteLicVer ();
endfunction 
     virtual task execSetConfigParam ();
endtask 
     virtual task execGetConfigParam ();
endtask 
     virtual task execReportCoverage ();
endtask 
     virtual task execQueryCoverage ();
endtask 
     virtual task execSaveCoverage ();
endtask 
     virtual task execStartCoverage ();
endtask 
     virtual task execStopCoverage ();
endtask 
     virtual task execClearCoverage ();
endtask 
     virtual task execNewAhbTransactionMonitor ();
endtask 
     task get_txn ();
endtask 
     task cm_trigger ();
endtask 
     function get_input_vars ();
endfunction 
     function event get_clock_event ();
endfunction 
     function event get_done_track_slave_event ();
endfunction 
     function event get_done_track_master_event ();
endfunction 
     function integer get_slave_master_split ();
endfunction 
     function integer is_arm11_enabled ();
endfunction 
     task init_arm11_monitor_ports ();
endtask 
     virtual task ahb_message ();
endtask 
     virtual function integer master_cert_began ();
endfunction 
     virtual function integer slave_cert_began ();
endfunction 
     virtual task execDWACTSetConfigParam ();
endtask 
     virtual task execDWACTGetConfigParam ();
endtask 
     function getBufManager ();
endfunction 
     task block_stream ();
endtask 
     task sync_stream ();
endtask 
     task set_config_param ();
endtask 
     task get_config_param ();
endtask 
     task get_port ();
endtask 
     task start_stream ();
endtask 
     task new_stream ();
endtask 
     task end_stream ();
endtask 
     task get_version ();
endtask 
     task execGetVersion ();
endtask 
     virtual function integer getMaxBitvecSize ();
endfunction 
     task copy_tm ();
endtask 
     task add_ptm_int_range ();
endtask 
     task add_ptm_bitvec_range ();
endtask 
     task allow_enum_item ();
endtask 
     task disallow_enum_item ();
endtask 
     task set_ptm_constraints ();
endtask 
     task clear_ptm_constraints ();
endtask 
     task set_ptm_attr_relations ();
endtask 
     task ptm_dump ();
endtask 
     task new_tsm ();
endtask 
     task tsm_dump ();
endtask 
     task add_tsm_item ();
endtask 
     task add_tsm_repeat_range ();
endtask 
     task get_tsm_last_index ();
endtask 
     task get_tsm_item ();
endtask 
     task clear_tsm_items ();
endtask 
     task set_tsm_attr_relations ();
endtask 
     task clear_tsm_constraints ();
endtask 
     task clear_tsm_repeat_ranges ();
endtask 
     task new_tcm ();
endtask 
     task tcm_dump ();
endtask 
     task add_tcm_item ();
endtask 
     task add_tcm_repeat_range ();
endtask 
     task get_tcm_last_index ();
endtask 
     task get_tcm_item ();
endtask 
     task clear_tcm_items ();
endtask 
     task new_coverage_point ();
endtask 
     task get_cp_by_name ();
endtask 
     task add_cp_item ();
endtask 
     task add_cp_repeat_range ();
endtask 
     task get_cp_last_index ();
endtask 
     task get_cp_item ();
endtask 
     task clear_cp_items ();
endtask 
     task set_cp_attr_relations ();
endtask 
     task add_cp_keyword ();
endtask 
     task enable_cp ();
endtask 
     task disable_cp ();
endtask 
     task is_cp_enabled ();
endtask 
     task enable_cp_notification ();
endtask 
     task disable_cp_notification ();
endtask 
     task is_cp_notification_enabled ();
endtask 
     task set_cp_notify_id ();
endtask 
     task set_cp_hit_count_limit ();
endtask 
     task get_cp_hit_count ();
endtask 
     task new_coverage_group ();
endtask 
     task enable_cps_by_group ();
endtask 
     task disable_cps_by_group ();
endtask 
     task enable_cp_notification_by_group ();
endtask 
     task disable_cp_notification_by_group ();
endtask 
     task enable_cps_by_keyword ();
endtask 
     task disable_cps_by_keyword ();
endtask 
     task enable_cp_notification_by_keyword ();
endtask 
     task disable_cp_notification_by_keyword ();
endtask 
     task clear_cp_hit_count ();
endtask 
     task clear_cp_hit_count_by_group ();
endtask 
     task clear_cp_hit_count_by_keyword ();
endtask 
     task cov_dump ();
endtask 
     task copy_buffer ();
endtask 
     task delete_buffer ();
endtask 
     task get_buffer_attr_bitvec ();
endtask 
     task get_buffer_attr_int ();
endtask 
     task get_buffer_beat_response ();
endtask 
     task get_buffer_beat_arm11_response ();
endtask 
 endclass 

class dw_vip_ahb_monitor_rvm_callbacks  extends vmm_xactor_callbacks ;
     virtual task pre_transaction_activity_channel_put ();
endtask 
     virtual task transaction_activity_channel_cov ();
endtask 
     virtual task error_significant_event_cov ();
endtask 
     virtual task activity_significant_event_cov ();
endtask 
     virtual task report_cov ();
endtask 
 endclass 

class dw_vip_ahb_monitor_rvm  extends dw_vip_gasket_rvm ;
     VmtBooleanEnum  m_blEnableArm11 ;
     dw_vip_ahb_monitor_transaction_channel  m_oTransactionActivityChan ;
     dw_vip_ahb_monitor_transaction  m_oTransactionActivityFactory ;
     dw_vip_ahb_monitor_error_cov  m_oErrorCovFactory ;
     dw_vip_ahb_monitor_activity_cov  m_oActivityCovFactory ;
     static integer  AHBMONITOR_MSGID_WAIT_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_END_WAIT_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DETECTED_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HWDATA_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HWRITE_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HADDR_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HPROT_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HSIZE_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HBURST_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HBUSREQ_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HLOCK_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_TRANSACTION_LOGGER_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_TRANSACTION_LOGGER_STOP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_PROTOCOL_CHECKER_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_PROTOCOL_CHECKER_STOP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_MONITOR_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_MONITOR_STOP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_SAVED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_LOADED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_FILE_NOT_FOUND_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_CLEARED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SAVE_COVERAGE_WITHOUT_INCR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_CANT_CHANGE_COVERAGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_COVERAGE_NO_CROSS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INCRCOV_CHANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_COVERAGE_POINT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_COVERAGE_QUERY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_CANT_SET_PARAM_BEFORE_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_CANT_SET_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ABSENT_SLV_SPLIT_CAPABLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_INVALID_PARAM_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_INT_VALUE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_STR_VALUE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_NOT_PRESENT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_HBURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_HSIZE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_BUS_WIDTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_STATE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_SIZE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_BURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_HADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_PORT_DEPTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MISSING_PORT_CONNECTION_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_PORT_DEPTH_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_INVALID_PORT_WIDTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HADDR_INVALID_WIDTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HDATA_INVALID_WIDTH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_ARBITER_SIGNAL_NOT_CONNECTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_ARBITER_SIGNAL_IGNORE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_HGRANT_NOT_HIGH_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_SLAVE_RETRY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_AHBLITE_SLAVE_SPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_REQ_BUS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_OWNS_BUS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_DROP_B4_GRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_LOST_BUT_REQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MASTER_REQ_BUS_DONE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DEFAULT_OR_DUMMY_NOT_GRANTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DUMMY_MASTER_NOT_GRANTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_START_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_COMPLETE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_WR_DATAPHASE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_RD_DATAPHASE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_VERBOSE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HTRANS_CHANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XFER_SPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SPLIT_COMPLETE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCKED_XFER_SPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCKED_SPLIT_COMPLETE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_NON_SPLIT_SLAVE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MULT_HSPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RESPONSE_TIMEOUT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERROR_RESP_IN_WAIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RETRY_RESP_IN_WAIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SPLIT_RESP_IN_WAIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERROR_NOT_2CYCLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SPLIT_NOT_2CYCLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RETRY_NOT_2CYCLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DEFAULT_SLAVE_RESP_TO_NSEQ_SEQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DEFAULT_SLAVE_RESP_TO_IDLE_BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCKED_TRANSFER_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_COMPLETED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_RETRY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_WITHOUT_REQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_HGRANT_REMOVED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_EBT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_EBT_DETECTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_REBUILT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_DONE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_BURST_TRANS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_WILL_CROSS_1K_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_NO_HREADY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_CTRL_CHG_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HBUSREQ_BTWN_XFERS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_ADDR_CHG_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HSIZE_TOO_WIDE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ADDR_MISALIGN_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_SUMMARY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_CONTINUATION_BURST_SUMMARY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DUMMY_MASTER_NOT_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_END_OF_XACT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_XACT_MAX_INT_RANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_DUT_VIOLATED_CONFIGURATION_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRMVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS1_ERROR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS1_CHANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS2_SEQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS2_BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS3_ERROR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMTRANS3_CHANGE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMWDATA_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_IDLE2BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_IDLE2SEQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMCTL_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBUSYCTL_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_CROSS_1K_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMHIGHADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMINCRADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMWRAPADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ADDR_MISALIGN_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BURST_SIZE_EXCEED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBUSYEND_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMSINGLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURSTCMP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_2CYCLE_RESP_TO_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMSRADDR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURSTSTART_BUSY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURSTSTART_SEQ_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMBURSTEND_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRMTOOWIDE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RECMDATAVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRMNOGRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMREQ1_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRMREQ2_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HBUSREQ_REMOVED_PREMATURE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMREQINCR_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMLOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMASTLK_CHG_IN_BURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_LAST_IDLE_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HTRANS_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_HTRANS_INVALID_RESET_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRMHBSTRB_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERREXACCESS_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRL2CACHE_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_ERRSVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_IDLE_EXPECTED_ZERO_CYCLE_OK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_BUSY_EXPECTED_ZERO_CYCLE_OK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_16WAITS_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSRESP1_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSRESP2_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_RECSDVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_SPLIT_MORE_THAN_1CLK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSSPLIT2_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_RECSREADY_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ACTMONITOR_RECSRESP_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSRESP1_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRSRESP2_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRXFAILRESP1_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRXFAILRESP2_ARM11_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRAVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MULTI_HGRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMASTER_CHG_WAIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMASTER_NE_GRANTED_MASTER_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMSTLK_NOT_ASSERTED_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ILLEGAL_HMLOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HMASTER_CHG_LOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_GRANT_NOT_MASKED_FOR_SPLIT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_DUMMY_NOT_SPLIT_LOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_NO_IDLE_IN_SPLIT_LOCK_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_LOCK_LAST_GRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ZERO_HGRANT_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_ERRDVALID_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_MULT_HSEL_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HSEL_CHG_DURING_BURST_NOTIFY_ID ;
     static integer  AHBMONITOR_MSGID_HSEL_NOT_ASSERTED_NOTIFY_ID ;
     task new ();
endtask 
     function getAhbMonitor ();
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
     protected task pre_transaction_activity_channel_put ();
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
     virtual protected task mapToXact ();
endtask 
     virtual protected task setMaxActiveChanMgr ();
endtask 
     protected task catchBvMsgTrigger ();
endtask 
     protected task catchBvMsg ();
endtask 
     local task watchpoint_handlers_t ();
endtask 
 endclass 

class dw_vip_ahb_monitor_error_cov  extends dw_vip_data ;
     typedef enum{
          ERROR,
          PROTO_ERROR
     } cov_type_enum;
     static vmm_log  m_oSharedLog ;
     cov_type_enum  m_enKind ;
     integer  m_nErrMsgId ;
     integer  m_nProtoErrMsgId ;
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

class dw_vip_ahb_monitor_activity_cov  extends dw_vip_data ;
     typedef enum{
          ARB_REQS,
          ARB_OWNS,
          HTRANS
     } cov_type_enum;
     static vmm_log  m_oSharedLog ;
     cov_type_enum  m_enKind ;
     bit [15:0] m_bvHBusReq ;
     bit [3:0] m_bvHMaster ;
     bit [1:0] m_bvHTrans ;
     bit  m_bHWrite ;
     bit  m_bPrevHReady ;
     bit [1:0] m_bvPrevHResp ;
     bit [2:0] m_bvHBurst ;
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

class dw_vip_ahb_monitor_def_cov_data_callbacks  extends dw_vip_ahb_monitor_rvm_callbacks ;
     typedef enum{
          IDLE=2'b00,
          BUSY=2'b01,
          NSEQ=2'b10,
          SEQ=2'b11
     } htrans_enum;
     typedef enum{
          OKAY=2'b00,
          ERROR=2'b01,
          RETRY=2'b10,
          SPLIT=2'b11
     } hresp_enum;
     typedef enum{
          SINGLE=3'b000,
          INCR=3'b001,
          WRAP4=3'b010,
          INCR4=3'b011,
          WRAP8=3'b100,
          INCR8=3'b101,
          WRAP16=3'b110,
          INCR16=3'b111
     } hburst_enum;
     event  m_evArbReqSample ;
     bit [15:0] m_bvHBusReq ;
     event  m_evArbGrantSample ;
     bit [3:0] m_bvHMaster ;
     bit [3:0] m_bvPrevHMaster ;
     bit [3:0] m_bvCurrHMaster ;
     bit [3:0] m_bvHBurst ;
     event  m_evHTransSample ;
     event  m_evHAddrSample ;
     event  m_evHAddrLastSample ;
     bit [1:0] m_bvHTrans ;
     bit  m_bHWrite ;
     bit  m_bPrevHReady ;
     bit [1:0] m_bvPrevHResp ;
     integer  m_nBeatPosition ;
     integer  m_nBusy ;
     integer  m_nNumWaits ;
     integer  m_nNumBeatErrorResponse ;
     event  m_evXactResponseSample ;
     event  m_evBusySample ;
     event  m_evXactNumWaitsSample ;
     bit [1:0] m_bvXactResponse ;
     event  m_evActivitySample ;
     event  m_evMbtErrorSample ;
     dw_vip_ahb_monitor_transaction  m_oCoverXact ;
     event  m_evErrMsg ;
     integer  m_nErrMsgId ;
     integer  m_nProtoErrMsgId ;
     bit [1023:0] m_bvHAddr ;
     bit [1023:0] m_bvHAddrLast ;
     virtual task transaction_activity_channel_cov ();
endtask 
     virtual task error_significant_event_cov ();
endtask 
     virtual task activity_significant_event_cov ();
endtask 
 endclass 

class dw_vip_ahb_monitor_def_cov_callbacks  extends dw_vip_ahb_monitor_def_cov_data_callbacks ;
     dw_vip_ahb_system_configuration  m_oCfg ;
     task new ();
endtask 
     virtual protected task shape_for_cfg ();
endtask 
     virtual task transaction_activity_channel_cov ();
endtask 
     virtual task error_significant_event_cov ();
endtask 
     virtual task activity_significant_event_cov ();
endtask 
     virtual task report_cov ();
endtask 
 endclass 

class dw_vip_ahb_monitor_arm11_def_cov_callbacks  extends dw_vip_ahb_monitor_def_cov_data_callbacks ;
     bit [127:0] m_bvHbstrbArm11 ;
     bit  m_bAllOneHbstrbArm11 ;
     bit  m_bDisContiguousHbstrbArm11 ;
     event  m_evArm11ActivitySample ;
     event  m_evArm11XactActivitySample ;
     event  m_evArm11XactResponseSample ;
     event  m_evArm11TransactionSample ;
     bit [63:0] m_bvCurAddr ;
     bit [2:0] m_bvArm11XactResponse ;
     bit [2:0] m_bvHprot4To2 ;
     integer  m_nXferSize ;
     integer  m_nDataWidth ;
     integer  m_nArm11BeatPosition ;
     dw_vip_ahb_system_configuration  m_oVipCfg ;
     static vmm_log  m_oArm11Log ;
     task new ();
endtask 
     virtual protected task shape_for_cfg ();
endtask 
     virtual task transaction_activity_channel_cov ();
endtask 
     virtual task activity_significant_event_cov ();
endtask 
     virtual task report_cov ();
endtask 
 endclass 


endpackage
