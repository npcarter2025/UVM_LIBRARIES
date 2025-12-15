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

package PcieTxrx_rvm;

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
     dw_vip_pcie_off_item,
     dw_vip_pcie_on_item
} DW_VIP_PCIETXRX_ONOFF_ENUM;
typedef enum{
     dw_vip_pcie_be_0000,
     dw_vip_pcie_be_0001,
     dw_vip_pcie_be_0010,
     dw_vip_pcie_be_0011,
     dw_vip_pcie_be_0100,
     dw_vip_pcie_be_0101,
     dw_vip_pcie_be_0110,
     dw_vip_pcie_be_0111,
     dw_vip_pcie_be_1000,
     dw_vip_pcie_be_1001,
     dw_vip_pcie_be_1010,
     dw_vip_pcie_be_1011,
     dw_vip_pcie_be_1100,
     dw_vip_pcie_be_1101,
     dw_vip_pcie_be_1110,
     dw_vip_pcie_be_1111
} DW_VIP_PCIETXRX_BE_ENUM;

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
typedef class dw_vip_pcie_configuration ;
typedef class dw_vip_pcie_tlp_transaction ;
typedef class dw_vip_pcie_tlp_transaction_channel ;
typedef class dw_vip_pcie_tlp_tx_exception ;
typedef class dw_vip_pcie_tlp_tx_exception_list ;
typedef class dw_vip_pcie_tlp_rx_exception ;
typedef class dw_vip_pcie_tlp_rx_exception_list ;
typedef class dw_vip_pcie_symbol ;
typedef class dw_vip_pcie_phy_transaction ;
typedef class dw_vip_pcie_phy_transaction_channel ;
typedef class dw_vip_pcie_dllp_transaction ;
typedef class dw_vip_pcie_dllp_transaction_channel ;
typedef class dw_vip_pcie_dllp_tx_exception ;
typedef class dw_vip_pcie_dllp_tx_exception_list ;
typedef class dw_vip_pcie_dllp_rx_exception ;
typedef class dw_vip_pcie_dllp_rx_exception_list ;
typedef class dw_vip_pcie_phy_exception ;
typedef class dw_vip_pcie_phy_exception_list ;
typedef class dw_vip_pcie_req_result ;
typedef class dw_vip_pcie_os_transaction ;
typedef class dw_vip_pcie_os_transaction_channel ;
typedef class dw_vip_pcie_os_tx_exception ;
typedef class dw_vip_pcie_os_tx_exception_list ;
typedef class dw_vip_pcie_os_rx_exception ;
typedef class dw_vip_pcie_os_rx_exception_list ;
typedef class dw_vip_pcie_ltssm_state ;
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
typedef class PcieTransLayer ;
typedef class PcieTxrxTransLayer ;
typedef class PcieLinkLayer ;
typedef class PcieTxrxLinkLayer ;
typedef class PciePhyLayer ;
typedef class PcieTxrxPhyLayer ;
typedef class PcieLaneSample ;
typedef class PcieLane ;
typedef class PcieBufferMgr ;
typedef class PciePowerMgmt ;
typedef class PcieBuffer ;
typedef class PcieOSBuffer ;
typedef class PcieReqBuffer ;
typedef class PciePktBuffer ;
typedef class PcieTLPktBuffer ;
typedef class PcieLoopBackBuffer ;
typedef class PciePhyErrorInject8B10B ;
typedef class PciePhyErrorInjectScramble ;
typedef class PciePhyErrorInjectSymbol ;
typedef class PciePhyErrorInjectionClass ;
typedef class PcieTxrxInternal ;
typedef class PcieMemoryPTG ;
typedef class VmtTransactionSequenceGenerator ;
typedef class VmtTransactionChoiceGenerator ;
typedef class VmtSetTgPayloadCommand ;
typedef class VmtSetTgBeginNotifyIdCommand ;
typedef class VmtSetTgEndNotifyIdCommand ;
typedef class VmtEnableTgBeginNotifyCommand ;
typedef class VmtDisableTgBeginNotifyCommand ;
typedef class VmtEnableTgEndNotifyCommand ;
typedef class VmtDisableTgEndNotifyCommand ;
typedef class VmtCopyTgCommand ;
typedef class VmtGetTgTypeCommand ;
typedef class VmtDumpTgCommand ;
typedef class VmtDeleteTgCommand ;
typedef class VmtAddPtgIntRangeCommand ;
typedef class VmtAddPtgBitvecRangeCommand ;
typedef class VmtSetPtgEnumWeightCommand ;
typedef class VmtClearPtgConstraintsCommand ;
typedef class VmtSetPtgConstraintsCommand ;
typedef class VmtSetPtgAttrRelationsCommand ;
typedef class VmtGetPtgIntAttrCommand ;
typedef class VmtGetPtgIndexedIntAttrCommand ;
typedef class VmtGetPtgIndexedEnumAttrCommand ;
typedef class VmtGetPtgBitvecAttrCommand ;
typedef class VmtGetPtgEnumAttrCommand ;
typedef class VmtNewTsgCommand ;
typedef class VmtAddTsgItemCommand ;
typedef class VmtAddTsgRepeatRangeCommand ;
typedef class VmtClearTsgRepeatRangesCommand ;
typedef class VmtSetTsgAttrRelationsCommand ;
typedef class VmtGetTsgLastIndexCommand ;
typedef class VmtGetTsgItemCommand ;
typedef class VmtClearTsgItemsCommand ;
typedef class VmtNewTcgCommand ;
typedef class VmtAddTcgItemCommand ;
typedef class VmtChangeTcgItemWeightCommand ;
typedef class VmtAddTcgRepeatRangeCommand ;
typedef class VmtClearTcgRepeatRangesCommand ;
typedef class VmtGetTcgLastIndexCommand ;
typedef class VmtGetTcgItemCommand ;
typedef class VmtClearTcgItemsCommand ;
typedef class VmtNewRandomPayloadCommand ;
typedef class VmtNewFilePayloadCommand ;
typedef class VmtNewFifoPayloadCommand ;
typedef class VmtPushFifoPayloadCommand ;
typedef class VmtPopFifoPayloadCommand ;
typedef class VmtPeekFifoPayloadCommand ;
typedef class VmtNewMemoryPayloadCommand ;
typedef class VmtSetMemoryPayloadPatternCommand ;
typedef class VmtFillMemoryPayloadCommand ;
typedef class VmtWriteMemoryPayloadCommand ;
typedef class VmtReadMemoryPayloadCommand ;
typedef class VmtSetTgMemoryPayloadCommand ;
typedef class VmtGetXactInfoGeneratorCommand ;
typedef class VmtGetXactInfoDataHandleCommand ;
typedef class VmtStartTransactionsCommand ;
typedef class VmtStopTransactionsCommand ;
typedef class VmtSetTransactionThrottleLimitCommand ;
typedef class VmtSetRandomSeedCommand ;
typedef class PcieTxrx ;
typedef class dw_vip_pcie_txrx_rvm_callbacks ;
typedef class dw_vip_pcie_txrx_rvm ;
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

class dw_vip_pcie_configuration  extends dw_vip_data ;
     typedef enum{
          PATTERN_ZERO=0,
          PATTERN_ONE=1,
          PATTERN_A5=2,
          PATTERN_5A=3,
          PATTERN_WALK0=4,
          PATTERN_WALK1=5,
          PATTERN_INCR=6,
          PATTERN_DECR=7,
          PATTERN_X=8
     } mem_pat_enum;
     typedef enum{
          SAVE_RESULTS_NEVER=0,
          SAVE_RESULTS_ALWAYS=1,
          SAVE_RESULTS_ONLY_ON_MISMATCH=2
     } save_res_enum;
     typedef enum{
          PIPE16=0,
          PIPE8=1,
          AMSB_10B=2,
          ALSB_10B=3,
          SERIAL=4,
          PHY_PIPE16=5,
          PHY_PIPE8=6,
          MAC_PIPE16=7,
          MAC_PIPE8=8,
          PIPE8_16=9,
          PHY_PIPE8_16=10,
          MAC_PIPE8_16=11
     } intf_enum;
     typedef enum{
          UPSTREAM=0,
          DOWNSTREAM=1
     } position_enum;
     typedef enum{
          DETECT=0,
          POLLING=1,
          CONFIG=2,
          RECOVERY=3,
          L0=4,
          L0S=5,
          L1=6,
          L2=7,
          DISABLED=8,
          LOOPBACK=9,
          RESET=10
     } init_state_enum;
     typedef enum{
          GEN1_LINK_SPEED=0,
          GEN2_LINK_SPEED=1
     } link_speed_enum;
     typedef enum{
          BYTE_SWAP_NEVER,
          BYTE_SWAP_ONLY_CFG_WRITE,
          BYTE_SWAP_BOTH_CFG_READ_WRITE
     } byte_swap_ctrl_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     integer  m_nTlpInputChannelDepth ;
     integer  m_nMaxLaneToLaneSkew ;
     integer  m_nMaxSkewIncrement ;
     bit [31:0] m_bvCapabilityMappings [*] ;
     bit [31:0] m_bvBarROMap [*] ;
     bit [31:0] m_bvVFBarROMap [*] ;
     VmtBooleanEnum  m_bVarianceEncoded ;
     VmtBooleanEnum  m_bOptimizeOsFlow ;
     VmtBooleanEnum  m_bOptimizeDllpFlow ;
     VmtBooleanEnum  m_bOptimizeLtssmTransition ;
     byte_swap_ctrl_enum  m_bEndianByteSwapCtrl ;
     VmtBooleanEnum  m_bOverrideInadequateFcCredit ;
     VmtBooleanEnum  m_bEnableBackToBackPackets ;
     VmtBooleanEnum  m_bComplianceChecking ;
     VmtBooleanEnum  m_bComplianceCheckList [integer] ;
     rand VmtBooleanEnum  m_bDeprecMsgs ;
     rand VmtBooleanEnum  m_bScrambling ;
     rand integer  m_nSkipInterval ;
     rand integer  m_nSkipLength ;
     rand integer  m_nMaxConcurrentReq ;
     rand bit [15:0] m_bvReqId ;
     rand bit [15:0] m_bvCplId ;
     rand VmtBooleanEnum  m_bAutoComplete ;
     rand integer  m_nRxTlpProcessRate ;
     rand integer  m_nCplTlpCreateRate ;
     rand integer  m_nRxTlpProcessInitialLatency ;
     rand integer  m_nCplTlpGenInitialLatency ;
     rand VmtBooleanEnum  m_bAutogenTagRawPkt ;
     rand VmtBooleanEnum  m_bExtendedTag ;
     rand VmtBooleanEnum  m_bCyclicTag ;
     rand integer  m_nTagIncrement ;
     rand integer  m_nMaxPayloadSize ;
     rand VmtBooleanEnum  m_bReordering ;
     rand integer  m_nMaxReadReqSize ;
     rand integer  m_nRcb ;
     rand integer  m_nUpdateFCLatency ;
     rand integer  m_nInitFCLatency ;
     rand integer  m_nAckLatency ;
     rand integer  m_nRetryTimeout ;
     rand integer  m_nMaxRetries ;
     rand mem_pat_enum  m_enDefMemPattern ;
     rand mem_pat_enum  m_enDefIOPattern ;
     rand mem_pat_enum  m_enDefConfig0Pattern ;
     rand mem_pat_enum  m_enDefConfig1Pattern ;
     rand VmtBooleanEnum  m_bLegacy ;
     rand VmtBooleanEnum  m_bCfgType1 ;
     rand integer  m_nCompletionTimeout ;
     rand save_res_enum  m_enSaveResultsOnRead ;
     rand VmtBooleanEnum  m_bUserFCInit ;
     rand VmtBooleanEnum  m_bLtssmFastTimeouts ;
     rand integer  m_nLtssmDetQTimeout ;
     rand integer  m_nLtssmDetActTimeout ;
     rand integer  m_nLtssmPollActTimeout ;
     rand integer  m_nLtssmPollActRxCount ;
     rand integer  m_nLtssmPollActTxCount ;
     rand integer  m_nLtssmPollCTimeout ;
     rand integer  m_nLtssmPollCRxCount ;
     rand integer  m_nLtssmPollCTxCount ;
     rand integer  m_nLtssmCfgLinkStart ;
     rand integer  m_nLtssmCfgLinkStartRxCount ;
     rand integer  m_nLtssmCfgLinkAccept ;
     rand integer  m_nLtssmCfgLinkAcceptRxCount ;
     rand integer  m_nLtssmCfgLnumWait ;
     rand integer  m_nLtssmCfgLnumAcceptRxCount ;
     rand integer  m_nLtssmCfgCmpTimeout ;
     rand integer  m_nLtssmCfgCmpRxCount ;
     rand integer  m_nLtssmCfgCmpTxCount ;
     rand integer  m_nLtssmCfgIdlTimeout ;
     rand integer  m_nLtssmCfgIdlRxCount ;
     rand integer  m_nLtssmCfgIdlTxCount ;
     rand integer  m_nLtssmRecRlkTimeout ;
     rand integer  m_nLtssmRecRlkTxCount ;
     rand integer  m_nLtssmRecRlkRxCount ;
     rand integer  m_nLtssmRecRlkExtendedTxCount ;
     rand integer  m_nLtssmRecRcfTimeout ;
     rand integer  m_nLtssmRecRcfRxCount ;
     rand integer  m_nLtssmRecRcfTxCount ;
     rand integer  m_nLtssmRecRcfToSpdTxCount ;
     rand integer  m_nLtssmRecSpdTimeout ;
     rand integer  m_nLtssmRecIdlTimeout ;
     rand integer  m_nLtssmRecIdlRxCount ;
     rand integer  m_nLtssmRecIdlTxCount ;
     rand integer  m_nLtssmLoopExTimeout ;
     rand integer  m_nLtssmDisabledTimeout ;
     rand integer  m_nLtssmDisabledTxCount ;
     rand integer  m_nLtssmHotResetTimeout ;
     rand integer  m_nLtssmHotResetRxCount ;
     rand integer  m_nLtssmL0sTxCount ;
     rand integer  m_nLtssmL0sExtendedTxCount ;
     rand integer  m_nLtssmNFts ;
     rand integer  m_nLtssmFtsTimeout ;
     rand VmtBooleanEnum  m_bSupportLaneReversal ;
     rand VmtBooleanEnum  m_bPollingCompliance ;
     rand VmtBooleanEnum  m_bExtendedSyncEnabled ;
     rand integer  m_nPipeResetToRdyTime ;
     rand integer  m_nPipeP0sEntryTime ;
     rand integer  m_nPipeP0sExitTime ;
     rand integer  m_nPipeP1EntryTime ;
     rand integer  m_nPipeP1ExitTime ;
     rand integer  m_nPipeP2EntryTime ;
     rand integer  m_nPipeP2ExitTime ;
     rand integer  m_nPipeP2EntryDlyTime ;
     rand integer  m_nPipeP2ExitDlyTime ;
     rand integer  m_nPipeDetectRcvrTime ;
     rand integer  m_nPipeDataRateChangeTime ;
     rand VmtBooleanEnum  m_bAspmL0sEnable ;
     rand integer  m_nAspmL0sTimeout ;
     rand VmtBooleanEnum  m_bAspmL1Enable ;
     rand integer  m_nAspmL1Timeout ;
     rand integer  m_nAspmL1NakTimeout ;
     rand VmtBooleanEnum  m_bAutoAckPme ;
     rand VmtBooleanEnum  m_bPmEnabled ;
     rand VmtBooleanEnum  m_bGenEcrcDefault ;
     rand integer  m_nPipeRxElecIdleEntryTimeout ;
     rand integer  m_nPipeTxElecIdleEntryTimeout ;
     rand integer  m_nPhyPipePollingEntryDelay ;
     rand integer  m_nMonPhyMacPollingEntryDelay ;
     rand VmtBooleanEnum  m_bGen2DataRateSupported ;
     rand integer  m_nEiesInterval ;
     rand VmtBooleanEnum  m_bUpconfigureCapabilitySupported ;
     rand VmtBooleanEnum  m_bInfrElecIdle ;
     rand integer  m_nRecSpeedElecIdleInferenceTimeout ;
     rand integer  m_nRecRcfElecIdleInferenceTimeout ;
     rand integer  m_nL0ElecIdleInferenceTimeout ;
     rand integer  m_nLoopActElecIdleInferenceTimeout ;
     rand integer  m_nLtssmPollCompElecIdleEnter ;
     rand integer  m_nLtssmPollCompElecIdleExit ;
     rand VmtBooleanEnum  m_bEnterCompliance ;
     rand VmtBooleanEnum  m_bComplianceSOS ;
     rand integer  m_nRecoverySpeedTxElecIdle ;
     rand integer  m_nLoopbackEntryTxElecIdle ;
     rand integer  m_nLoopbackEntryTxTs1 ;
     rand integer  m_nLoopbackEntryTimeout ;
     rand bit [31:0] m_bvPollingPredeterminedLanes ;
     rand bit [31:0] m_bvL2PredeterminedLanes ;
     rand VmtBooleanEnum  m_bAutoNegLinkSpeed ;
     rand VmtBooleanEnum  m_bAutoNegLinkWidth ;
     rand integer  m_nLtssmDetQMinStayTimeout ;
     rand integer  m_nLtssmCfgLinkStartUpconfigureTimeout ;
     rand integer  m_nLtssmL1IdleMinStayTimeout ;
     rand integer  m_nLtssmL0sEIETxCount ;
     rand link_speed_enum  m_enTargetLinkSpeed ;
     rand VmtBooleanEnum  m_bEnterModifiedCompliance ;
     rand bit [31:0] m_bvAutoLinkWidthSizingLanes ;
     rand intf_enum  m_enInterfaceType ;
     rand VmtBooleanEnum  m_bLittleEndian ;
     rand VmtBooleanEnum  m_bBypassFcInit ;
     rand VmtBooleanEnum  m_bSupport2Lanes ;
     rand VmtBooleanEnum  m_bSupport4Lanes ;
     rand VmtBooleanEnum  m_bSupport8Lanes ;
     rand VmtBooleanEnum  m_bSupport12Lanes ;
     rand VmtBooleanEnum  m_bSupport16Lanes ;
     rand VmtBooleanEnum  m_bSupport32Lanes ;
     rand position_enum  m_enPosition ;
     rand init_state_enum  m_enInitialLtssmState ;
     rand VmtBooleanEnum  m_bPhyPclkEnable ;
     rand VmtBooleanEnum  m_bClkToleranceMode ;
     rand VmtBooleanEnum  m_bGen2Compatibility ;
     rand integer  m_nPhCredits [8] ;
     rand integer  m_nPdCredits [8] ;
     rand integer  m_nNphCredits [8] ;
     rand integer  m_nNpdCredits [8] ;
     rand integer  m_nCplhCredits [8] ;
     rand integer  m_nCpldCredits [8] ;
     rand integer  m_nPhCreditLimit [8] ;
     rand integer  m_nPdCreditLimit [8] ;
     rand integer  m_nNphCreditLimit [8] ;
     rand integer  m_nNpdCreditLimit [8] ;
     rand integer  m_nCplhCreditLimit [8] ;
     rand integer  m_nCpldCreditLimit [8] ;
     rand VmtBooleanEnum  m_bVcEnable [8] ;
     rand integer  m_nTCMap [8] ;
     rand integer  m_nNumMemCplAddrRanges ;
     rand integer  m_nNumIoCplAddrRanges ;
     rand bit [63:0] m_bvMemCplStartAddr [*] ;
     rand bit [63:0] m_bvMemCplEndAddr [*] ;
     rand bit [31:0] m_bvIoCplStartAddr [*] ;
     rand bit [31:0] m_bvIoCplEndAddr [*] ;
     rand integer  m_nLtssmCfgLinkStartCrosslinkTxTsCount ;
     rand integer  m_nCrosslinkTimeout ;
     rand integer  m_nFirstPktDelayInL0 ;
     rand integer  m_nPhantomFuncSupport ;
     rand VmtBooleanEnum  m_bPhantomFuncEnable ;
     rand VmtBooleanEnum  m_bVcCapabilityStruct ;
     rand integer  m_nErrMsgEnable ;
     rand integer  m_nErrMsgTimeout ;
     rand integer  m_nIntMsgTimeout ;
     rand VmtBooleanEnum  m_bEcrcGenerationEnable ;
     rand integer  m_nCrrsValidPeriod ;
     rand integer  m_nMonIntfFuncNum ;
     rand VmtBooleanEnum  m_bPoisonedTlpAdvNonFatal ;
     rand integer  m_nPhy02280xIdleCount ;
     rand integer  m_nPhy022806SkipIntervalVariance ;
     rand integer  m_nTxn060312FcpLatencyLimit ;
     rand integer  m_nTxn060110FcInitLatency ;
     rand integer  m_nMaxFcUpdateLatency ;
     rand integer  m_nMonNakLatency ;
     rand integer  m_nDll050211FirstReplayTlpLatencyLimit ;
     rand integer  m_nDll050201RetryAfterNakLatency ;
     rand integer  m_nSys020707LinkRetrainEntryLatency ;
     rand integer  m_nSys020707LinkRetrainCompletionLatency ;
     rand integer  m_nDll030101FcInitVcDisabledVerifPeriod ;
     rand integer  m_nMonRcRcb ;
     rand VmtBooleanEnum  m_bLtssmTracking ;
     rand VmtBooleanEnum  m_bMonFcTracking ;
     rand VmtBooleanEnum  m_bFuncBasedMaxPayloadSize ;
     rand VmtBooleanEnum  m_bIovLogging ;
     rand integer  m_nIovByteCount ;
     rand integer  m_nTxStartSeqNum ;
     rand integer  m_nRxStartSeqNum ;
     rand VmtBooleanEnum  m_bMonRegTracking ;
     rand VmtBooleanEnum  m_bMonDefCapabMapping ;
     rand VmtBooleanEnum  m_bInitialTxDisparityNegative ;
     rand bit [255:0] m_bvPhysicalFunctionsEnable ;
     rand integer  m_nFlrExecutionTimeout ;
     rand VmtBooleanEnum  m_bPipeTurnOffLanes ;
     rand VmtBooleanEnum  m_bFlushScheduledTLPktsAfterLinkDown ;
     rand integer  m_nMemCplAddrRangeFunctionNum [*] ;
     rand VmtBooleanEnum  m_bMemCplAddrRangeVirtualFunction [*] ;
     rand integer  m_nIoCplAddrRangeFunctionNum [*] ;
     rand VmtBooleanEnum  m_bSrIovEnable ;
     rand VmtBooleanEnum  m_bAriEnable ;
     rand VmtBooleanEnum  m_bFillRegionUponFLR ;
     rand VmtBooleanEnum  m_bCrosslinkSupport ;
     task new ();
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function bit is_valid ();
endfunction 
 endclass 

class dw_vip_pcie_tlp_transaction  extends dw_vip_data ;
     typedef enum{
          FALSE=1'b0,
          TRUE=1'b1
     } boolean_enum;
     typedef enum{
          MEM_RD_32,
          MEM_RD_64,
          MEM_RD_LK_32,
          MEM_RD_LK_64,
          MEM_WR_32,
          MEM_WR_64,
          IO_RD,
          IO_WR,
          CFG_RD_0,
          CFG_WR_0,
          CFG_RD_1,
          CFG_WR_1,
          MSG,
          MSG_D,
          CPL,
          CPL_D,
          CPL_LK,
          CPL_D_LK,
          RESERVED_TYPE,
          UNSET
     } type_enum;
     typedef enum{
          ASSERT_INTA=8'b0010_0000,
          ASSERT_INTB=8'b0010_0001,
          ASSERT_INTC=8'b0010_0010,
          ASSERT_INTD=8'b0010_0011,
          DEASSERT_INTA=8'b0010_0100,
          DEASSERT_INTB=8'b0010_0101,
          DEASSERT_INTC=8'b0010_0110,
          DEASSERT_INTD=8'b0010_0111,
          PM_ACTIVE_STATE_NAK=8'b0001_0100,
          PM_PME=8'b0001_1000,
          PME_TURN_OFF=8'b0001_1001,
          PME_TO_ACK=8'b0001_1011,
          ERR_COR=8'b0011_0000,
          ERR_NONFATAL=8'b0011_0001,
          ERR_FATAL=8'b0011_0011,
          UNLOCK=8'b0000_0000,
          SET_SLOT_POWER_LIMIT=8'b0101_0000,
          VENDOR_DEFINED_0=8'b0111_1110,
          VENDOR_DEFINED_1=8'b0111_1111,
          ATTENTION_INDICATOR_ON=8'b0100_0001,
          ATTENTION_INDICATOR_BLINK=8'b0100_0011,
          ATTENTION_INDICATOR_OFF=8'b0100_0000,
          POWER_INDICATOR_ON=8'b0100_0101,
          POWER_INDICATOR_BLINK=8'b0100_0111,
          POWER_INDICATOR_OFF=8'b0100_0100,
          ATTENTION_BUTTON_PRESSED=8'b0100_1000,
          RESERVED_MSG_CODE
     } msg_code_enum;
     typedef enum{
          ROUTE_TO_RC,
          ROUTE_BY_ADDR,
          ROUTE_BY_ID,
          BROADCAST_FROM_RC,
          LOCAL,
          GATHER,
          RESERVED_ROUTING
     } routing_enum;
     typedef enum{
          SUCCESSFUL,
          UNSUPPORTED_REQ,
          CONFIG_RETRY,
          COMPLETER_ABORT,
          RESERVED_CPL_STATUS
     } cpl_status_enum;
     typedef enum{
          TLP_LLTP=8'b00000001,
          TLP_ECRC=8'b00000010,
          TLP_TAG=8'b00000100,
          DLLP_CRC=8'b00001000,
          TLP_IOV=8'b00010000
     } transaction_variance;
     static vmm_log  m_oSharedLog ;
     boolean_enum  m_enVarianceLLTP ;
     boolean_enum  m_enVarianceECRC ;
     boolean_enum  m_enVarianceTAG_VALID ;
     boolean_enum  m_enVarianceIOV ;
     boolean_enum  m_enAutogeneratedPkt ;
     vmm_log  log ;
     dw_vip_pcie_tlp_tx_exception_list  m_oTxExceptionList ;
     dw_vip_pcie_tlp_rx_exception_list  m_oRxExceptionList ;
     dw_vip_pcie_phy_exception_list  m_oPhyExceptionList ;
     dw_vip_pcie_req_result  m_oRequestResults ;
     bit [11:0] m_bvSeqNum ;
     bit [31:0] m_bvLcrc ;
     bit [31:0] m_bvEcrc ;
     integer  m_nBufHandle ;
     boolean_enum  m_enRetryPkt ;
     boolean_enum  m_enSwapBytes ;
     boolean_enum  m_enFLRDiscardedTLP ;
     boolean_enum  m_enARIEnable ;
     bit  m_bReservedByte0Bit7 ;
     bit  m_bReservedByte1Bit7 ;
     bit [3:0] m_bvReservedByte1Bit3To0 ;
     bit [1:0] m_bvReservedByte2Bit3To2 ;
     bit [15:0] m_bvReservedByte8To9 ;
     bit [63:0] m_bvReservedByte8To15 ;
     bit [3:0] m_bvReservedByte10Bit7To4 ;
     bit [1:0] m_bvReservedByte11Bit1To0 ;
     bit  m_bReservedByte11Bit7 ;
     bit [1:0] m_bvReservedByte15Bit1To0 ;
     rand type_enum  m_enType ;
     rand routing_enum  m_enRouting ;
     rand bit [2:0] m_bvTC ;
     rand bit  m_bTD ;
     rand bit  m_bEP ;
     rand bit  m_bRelaxedOrdering ;
     rand bit  m_bNoSnoop ;
     rand bit [1:0] m_bvAT ;
     rand bit [9:0] m_bvLength ;
     rand bit [10:0] m_bvPayloadSize ;
     rand bit [15:0] m_bvRequesterId ;
     rand bit [7:0] m_bvTag ;
     rand bit [3:0] m_bvLastDWBE ;
     rand bit [3:0] m_bvFirstDWBE ;
     rand msg_code_enum  m_enMsgCode ;
     rand bit [63:0] m_bvAddr ;
     rand bit [7:0] m_bvBusNum ;
     rand bit [4:0] m_bvDevNum ;
     rand bit [2:0] m_bvFuncNum ;
     rand bit [7:0] m_bvARIFuncNum ;
     rand bit [9:0] m_bvRegNum ;
     rand bit [15:0] m_bvVendorId ;
     rand bit [31:0] m_bvVendorMsg ;
     rand bit [15:0] m_bvCompleterId ;
     rand cpl_status_enum  m_enCplStatus ;
     rand bit  m_bBCM ;
     rand bit [11:0] m_bvByteCount ;
     rand bit [6:0] m_bvLowerAddr ;
     rand bit [31:0] m_bvvPayload  ;
     rand bit [6:0] m_bvReservedFmtType ;
     rand bit [2:0] m_bvReservedRouting ;
     rand bit [7:0] m_bvReservedMsgCode ;
     rand bit [2:0] m_bvReservedCplStatus ;
     rand bit [95:0] m_bvReservedHeader ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     task set_fields_to_unknown ();
endtask 
     task set_fields_to_zero ();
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
     function bit is_LLTP ();
endfunction 
     function bit is_ECRC ();
endfunction 
     function bit is_TAG_VALID ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_tlp_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_pcie_tlp_tx_exception  extends dw_vip_data ;
     typedef enum{
          BAD_ECRC,
          MALFORMED_TLP,
          DATA_CORRUPTION,
          BAD_LCRC,
          BAD_SEQUENCE_NUMBER,
          RESERVEBIT_ERROR,
          SYMBOL_TIME_DELAY,
          NULLIFY_PACKET
     } error_enum;
     typedef enum{
          RESERVED_FMT_TYPE,
          CROSS_4K_BOUNDARY,
          LENGTH_GT_MAX_PAYLOAD_SIZE,
          TD_SET_ECRC_ABSENT,
          LENGTH_MISMATCH,
          MEM_TLP_LENGTH_GT_1_FBE_EQ_0,
          MEM_TLP_LENGTH_GT_1_LBE_EQ_0,
          TLP_LENGTH_EQ_1_LBE_NE_0,
          MEM_TLP_LENGTH_GT_2_FBE_NON_CONTIGUOUS,
          MEM_TLP_LENGTH_GT_2_LBE_NON_CONTIGUOUS,
          MEM_TLP_LENGTH_EQ_2_FBE_NON_CONTIGUOUS_ADDR_NOT_QW_ALIGNED,
          MEM_TLP_LENGTH_EQ_2_LBE_NON_CONTIGUOUS_ADDR_NOT_QW_ALIGNED,
          INVALID_TC,
          NONZERO_TC_WHEN_ZERO_IS_REQD,
          INVALID_AT
     } malformed_enum;
     typedef enum{
          NOT_RANDOMIZED,
          CHANNEL,
          AUTO_GEN_RETRY,
          AUTO_GEN_CPL
     } rand_point_enum;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_tlp_transaction  m_oTlp ;
     dw_vip_pcie_configuration  m_oConfig ;
     rand_point_enum  m_enRandomizationPoint ;
     integer  m_nRetryCount ;
     VmtBooleanEnum  m_enTcEnable [8] ;
     integer  m_nBadEcrc_wt ;
     integer  m_nMalformedTlp_wt ;
     integer  m_nDataCorruption_wt ;
     integer  m_nBadLcrc_wt ;
     integer  m_nBadSeqNum_wt ;
     integer  m_nReserveBitError_wt ;
     integer  m_nSymbolTimeDelay_wt ;
     integer  m_nNullifyPacket_wt ;
     integer  m_nReservedFmtType_wt ;
     integer  m_nCross4kBoundary_wt ;
     integer  m_nLengthGtMaxPayloadSize_wt ;
     integer  m_nTdSetEcrcAbsent_wt ;
     integer  m_nLengthMismatch_wt ;
     integer  m_nMemTlpLengthGt1FbeEq0_wt ;
     integer  m_nMemTlpLengthGt1LbeEq0_wt ;
     integer  m_nTlpLengthEq1LbeNe0_wt ;
     integer  m_nMemTlpLengthGt2FbeNonContiguous_wt ;
     integer  m_nMemTlpLengthGt2LbeNonContiguous_wt ;
     integer  m_nMemTlpLengthEq2FbeNonContiguousAddrNotQwAligned_wt ;
     integer  m_nMemTlpLengthEq2LbeNonContiguousAddrNotQwAligned_wt ;
     integer  m_nInvalidTc_wt ;
     integer  m_nNonzeroTcWhenZeroIsReqd_wt ;
     integer  m_nInvalidAt_wt ;
     rand error_enum  m_enKind ;
     rand malformed_enum  m_enMalformedKind ;
     rand bit [6:0] m_bvBadFormatType ;
     rand bit [9:0] m_bvLength ;
     rand bit [10:0] m_bvPayloadLength ;
     rand bit [11:0] m_bvAddr ;
     rand bit [2:0] m_bvTc ;
     rand bit [1:0] m_bvAt ;
     rand bit [3:0] m_bvLastDWBE ;
     rand bit [3:0] m_bvFirstDWBE ;
     rand bit [31:0] m_bvEcrcMask ;
     rand bit [31:0] m_bvLcrcMask ;
     rand integer  m_nSeqNumRelation ;
     rand bit  m_bReservedByte0Bit7 ;
     rand bit  m_bReservedByte1Bit7 ;
     rand bit [3:0] m_bvReservedByte1Bit3To0 ;
     rand bit [1:0] m_bvReservedByte2Bit3To2 ;
     rand bit [15:0] m_bvReservedByte8To9 ;
     rand bit [63:0] m_bvReservedByte8To15 ;
     rand bit [3:0] m_bvReservedByte10Bit7To4 ;
     rand bit [1:0] m_bvReservedByte11Bit1To0 ;
     rand bit  m_bReservedByte11Bit7 ;
     rand bit [1:0] m_bvReservedByte15Bit1To0 ;
     rand integer  m_nSymbolTimeDelay ;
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
     task pre_randomize ();
endtask 
     task inject_error_into_tlp ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_tlp_tx_exception_list  extends dw_vip_data ;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_tlp_transaction  m_oTlp ;
     dw_vip_pcie_tlp_tx_exception  m_oTlpTxExceptionFactory ;
     rand integer  m_nNumExceptions ;
     dw_vip_pcie_tlp_tx_exception  m_oExceptionList [*] ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_tlp_rx_exception  extends dw_vip_data ;
     typedef enum{
          DISPOSITION_RESPONSE,
          RX_PACKET_PROCESSING_RATE,
          COMPLETION_PACKET_CREATION_RATE,
          RX_PACKET_PROCESSING_INITIAL_LATENCY,
          COMPLETION_GEN_INITIAL_LATENCY,
          COMPLETION_STATUS,
          ERROR_SIGNALING,
          ERROR_SIGNALING_WITH_COMPLETION_STATUS,
          COMPLETION_PACKET_SIZE,
          COMPLETION_PACKET_SIZE_WITH_COMPLETION_STATUS
     } error_enum;
     typedef enum{
          ACCEPT_NO_RESPONSE,
          DISCARD_NAK,
          DISCARD_NO_RESPONSE
     } disposition_response_enum;
     typedef enum{
          UNSUPPORTED_REQUEST,
          CONFIGURATION_REQUEST_RETRY,
          COMPLETER_ABORT,
          RESERVED_CPL_STATUS
     } completion_status_enum;
     typedef enum{
          FATAL_NO_RESPONSE,
          FATAL_NAK,
          NONFATAL_NO_RESPONSE,
          NONFATAL_NAK,
          NONFATAL_ACK,
          COR_NO_RESPONSE,
          COR_NAK,
          COR_ACK
     } error_signaling_enum;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_tlp_transaction  m_oTlp ;
     dw_vip_pcie_configuration  m_oConfig ;
     integer  m_nCurrentDisposition ;
     integer  m_nCurrentResponse ;
     integer  m_nDispositionResponse_wt ;
     integer  m_nRxPacketProcessingRate_wt ;
     integer  m_nCompletionPacketCreationRate_wt ;
     integer  m_nRxPacketProcessingInitialLatency_wt ;
     integer  m_nCompletionGenInitialLatency_wt ;
     integer  m_nCompletionStatus_wt ;
     integer  m_nErrorSignaling_wt ;
     integer  m_nErrorSignalingWithCompletionStatus_wt ;
     integer  m_nCompletionPacketSize_wt ;
     integer  m_nCompletionPacketSizeWithCompletionStatus_wt ;
     rand error_enum  m_enKind ;
     rand disposition_response_enum  m_enDispositionResponse ;
     rand integer  m_nRxProcessRate ;
     rand integer  m_nCplCreateRate ;
     rand integer  m_nRxProcessInitialLatency ;
     rand integer  m_nCplGenInitialLatency ;
     rand completion_status_enum  m_enCompletionStatus ;
     rand integer  m_nCplStatusPktNum ;
     rand error_signaling_enum  m_enErrorSignaling ;
     rand integer  m_nNumSizedCplPkts ;
     rand integer  m_nFirstCplPktSize ;
     rand integer  m_nSecondCplPktSize ;
     rand integer  m_nThirdCplPktSize ;
     rand integer  m_nFourthCplPktSize ;
     rand integer  m_nFifthCplPktSize ;
     rand bit [2:0] m_bvReservedCplStatus ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_tlp_rx_exception_list  extends dw_vip_data ;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_tlp_transaction  m_oTlp ;
     dw_vip_pcie_tlp_rx_exception  m_oTlpRxExceptionFactory ;
     rand integer  m_nNumExceptions ;
     dw_vip_pcie_tlp_rx_exception  m_oExceptionList [*] ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_symbol  ;
     typedef enum{
          COM,
          STP,
          SDP,
          END,
          EDB,
          PAD,
          SKP,
          FTS,
          IDL,
          EIE,
          DATA
     } kind_enum;
     rand kind_enum  m_enKind ;
     rand bit [7:0] m_bvValue ;
     task set_data ();
endtask 
     task set_kcode ();
endtask 
     function string psdisplay ();
endfunction 
     function copy ();
endfunction 
 endclass 

class dw_vip_pcie_phy_transaction  extends dw_vip_data ;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_pcie_phy_exception_list  m_oExceptionList ;
     dw_vip_pcie_symbol  m_sqSymbol ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_phy_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_pcie_dllp_transaction  extends dw_vip_data ;
     typedef enum{
          FALSE=1'b0,
          TRUE=1'b1
     } boolean_enum;
     typedef enum{
          ACK=0,
          NAK=16,
          PM_ENTER_L1=32,
          PM_ENTER_L2L3=33,
          PM_ACTIVE_STATE_REQUEST_L1=35,
          PM_REQUEST_ACK=36,
          VENDOR_SPECIFIC=48,
          INIT_FC1_P=64,
          INIT_FC1_NP=80,
          INIT_FC1_CPL=96,
          INIT_FC2_P=192,
          INIT_FC2_NP=208,
          INIT_FC2_CPL=224,
          UPDATE_FC_P=128,
          UPDATE_FC_NP=144,
          UPDATE_FC_CPL=160,
          RESERVED_TYPE,
          UNSET
     } type_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_pcie_dllp_tx_exception_list  m_oTxExceptionList ;
     dw_vip_pcie_dllp_rx_exception_list  m_oRxExceptionList ;
     dw_vip_pcie_phy_exception_list  m_oPhyExceptionList ;
     boolean_enum  m_enVarianceCrcPresent ;
     bit [15:0] m_bvCrc ;
     bit [11:0] m_bvReservedAckNak ;
     bit [1:0] m_bvReservedByte1Bit7to6 ;
     bit [1:0] m_bvReservedByte2Bit5To4 ;
     bit [23:0] m_bvReservedPM ;
     rand type_enum  m_enType ;
     rand bit [11:0] m_bvAckNakSeqNum ;
     rand bit [2:0] m_bvVC ;
     rand bit [7:0] m_bvHdrFC ;
     rand bit [11:0] m_bvDataFC ;
     rand bit [23:0] m_bvVendorSpecific ;
     rand bit [7:0] m_bvReservedType ;
     rand bit [23:0] m_bvReservedBody ;
     integer  m_nBufHandle ;
     task new ();
endtask 
     task pre_randomize ();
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
     local task set_fields_to_unknown ();
endtask 
     function bit is_CrcPresent ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_dllp_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_pcie_dllp_tx_exception  extends dw_vip_data ;
     typedef enum{
          BAD_CRC,
          RESERVEBIT_ERROR,
          SYMBOL_TIME_DELAY,
          SUPPRESS_DLLP
     } error_enum;
     typedef enum{
          NOT_RANDOMIZED,
          CHANNEL,
          AUTO_GEN
     } rand_point_enum;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_dllp_transaction  m_oDllp ;
     dw_vip_pcie_configuration  m_oConfig ;
     rand_point_enum  m_enRandomizationPoint ;
     integer  m_nBadCrc_wt ;
     integer  m_nReserveBitError_wt ;
     integer  m_nSymbolTimeDelay_wt ;
     integer  m_nSuppressDllp_wt ;
     rand error_enum  m_enKind ;
     rand bit [15:0] m_bvCrcMask ;
     rand bit [11:0] m_bvReservedAckNak ;
     rand bit [1:0] m_bvReservedByte1Bit7to6 ;
     rand bit [1:0] m_bvReservedByte2Bit5To4 ;
     rand bit [23:0] m_bvReservedPM ;
     rand integer  m_nSymbolTimeDelay ;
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
     task inject_error_into_dllp ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_dllp_tx_exception_list  extends dw_vip_data ;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_dllp_transaction  m_oDllp ;
     dw_vip_pcie_dllp_tx_exception  m_oDllpTxExceptionFactory ;
     rand integer  m_nNumExceptions ;
     dw_vip_pcie_dllp_tx_exception  m_oExceptionList [*] ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_dllp_rx_exception  extends dw_vip_data ;
     typedef enum{
          SUPPRESS,
          ERROR_SIGNALING
     } error_enum;
     typedef enum{
          FATAL,
          NONFATAL,
          CORRECTABLE
     } error_signaling_enum;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_dllp_transaction  m_oDllp ;
     dw_vip_pcie_configuration  m_oConfig ;
     integer  m_nSuppress_wt ;
     integer  m_nErrorSignaling_wt ;
     rand error_enum  m_enKind ;
     rand error_signaling_enum  m_enErrorSignaling ;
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
     task inject_error_into_dllp ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_dllp_rx_exception_list  extends dw_vip_data ;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_dllp_transaction  m_oDllp ;
     dw_vip_pcie_dllp_rx_exception  m_oDllpRxExceptionFactory ;
     rand integer  m_nNumExceptions ;
     dw_vip_pcie_dllp_rx_exception  m_oExceptionList [*] ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_phy_exception  extends dw_vip_data ;
     typedef enum{
          ENCODE,
          DISPARITY,
          MISSING_START_FRAME,
          MISSING_END_FRAME,
          BAD_START_FRAME_PLACEMENT,
          BUFFER_OVERFLOW,
          BUFFER_UNDERFLOW
     } error_enum;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_phy_transaction  m_oPhy ;
     dw_vip_pcie_tlp_transaction  m_oTlp ;
     dw_vip_pcie_dllp_transaction  m_oDllp ;
     dw_vip_pcie_configuration  m_oConfig ;
     integer  m_nNumTlpErrors ;
     integer  m_nNumDllpErrors ;
     integer  m_nEncode_wt ;
     integer  m_nDisparity_wt ;
     integer  m_nMissingStartFrame_wt ;
     integer  m_nMissingEndFrame_wt ;
     integer  m_nBadStartFramePlacement_wt ;
     integer  m_nBufferOverflow_wt ;
     integer  m_nBufferUnderflow_wt ;
     integer  m_nLinkWidth ;
     integer  m_nPhySymbolSize ;
     rand error_enum  m_enKind ;
     rand integer  m_nIndex ;
     rand integer  m_nStartFramePlacementOffset ;
     rand bit [9:0] m_bvEncodeValue ;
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
     task pre_randomize ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_phy_exception_list  extends dw_vip_data ;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_phy_exception  m_oPhyExceptionFactory ;
     rand integer  m_nNumExceptions ;
     dw_vip_pcie_phy_exception  m_oExceptionList [*] ;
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
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_req_result  extends dw_vip_data ;
     typedef enum{
          FALSE=1'b0,
          TRUE=1'b1
     } boolean_enum;
     typedef enum{
          XFER_SUCCESSFUL,
          XFER_UNSUPPORTED_REQ,
          XFER_CONFIG_RETRY,
          XFER_COMPLETER_ABORT,
          XFER_RESERVED_CPL_STATUS,
          XFER_TIMEOUT,
          XFER_NULLIFIED_TX_PKT,
          XFER_FLR_TIMEOUT,
          XFER_TERMINATED_FOR_LINKDOWN,
          XFER_NONE
     } xfer_status_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     integer  m_nCmdHandle ;
     integer  m_nBufHandle ;
     bit [31:0] m_bvvPayload [*] ;
     xfer_status_enum  m_enXferStatus ;
     integer  m_nNumComplPkts ;
     integer  m_nExpectDataLength ;
     integer  m_nActualDataLength ;
     bit [15:0] m_bvCompleterId ;
     bit [26:0] m_bvTransId ;
     boolean_enum  m_enSwapBytes ;
     boolean_enum  m_enFLRCplTimeout ;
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

class dw_vip_pcie_os_transaction  extends dw_vip_data ;
     typedef enum{
          FALSE=1'b0,
          TRUE=1'b1
     } boolean_enum;
     typedef enum{
          TS1=2100,
          TS2=2101,
          SKIP=2102,
          ELEC_IDLE=2104,
          FTS=2103,
          EIES=2112,
          UNSET,
          UNKNOWN
     } type_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_pcie_os_tx_exception_list  m_oTxExceptionList ;
     dw_vip_pcie_os_rx_exception_list  m_oRxExceptionList ;
     boolean_enum  m_enVariancePhysical ;
     dw_vip_pcie_symbol  m_sqLane0 ;
     dw_vip_pcie_symbol  m_sqLane1 ;
     dw_vip_pcie_symbol  m_sqLane2 ;
     dw_vip_pcie_symbol  m_sqLane3 ;
     dw_vip_pcie_symbol  m_sqLane4 ;
     dw_vip_pcie_symbol  m_sqLane5 ;
     dw_vip_pcie_symbol  m_sqLane6 ;
     dw_vip_pcie_symbol  m_sqLane7 ;
     dw_vip_pcie_symbol  m_sqLane8 ;
     dw_vip_pcie_symbol  m_sqLane9 ;
     dw_vip_pcie_symbol  m_sqLane10 ;
     dw_vip_pcie_symbol  m_sqLane11 ;
     dw_vip_pcie_symbol  m_sqLane12 ;
     dw_vip_pcie_symbol  m_sqLane13 ;
     dw_vip_pcie_symbol  m_sqLane14 ;
     dw_vip_pcie_symbol  m_sqLane15 ;
     rand type_enum  m_enType ;
     task new ();
endtask 
     local function integer get_longest_queue_size ();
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
     function bit is_Physical ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_os_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_pcie_os_tx_exception  extends dw_vip_data ;
     typedef enum{
          SKEW_INJECTION,
          NON_CONSECUTIVE,
          MALFORMED,
          SUPPRESS,
          DISPARITY_ERROR
     } error_enum;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_os_transaction  m_oOS ;
     dw_vip_pcie_configuration  m_oConfig ;
     integer  m_nLinkWidth ;
     integer  m_nLogLaneZero ;
     integer  m_nCurrentSkew [16] ;
     integer  m_nMaxOffset ;
     integer  m_nSkewInjection_wt ;
     integer  m_nNonConsecutive_wt ;
     integer  m_nMalformed_wt ;
     integer  m_nSuppress_wt ;
     integer  m_nDisparityError_wt ;
     rand error_enum  m_enKind ;
     rand integer  m_nSkew [16] ;
     rand integer  m_nLane ;
     rand integer  m_nOffset ;
     rand dw_vip_pcie_symbol  m_nMalformedSymbol ;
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
     task pre_randomize ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_os_tx_exception_list  extends dw_vip_data ;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_os_transaction  m_oOS ;
     dw_vip_pcie_os_tx_exception  m_oOSTxExceptionFactory ;
     integer  m_nLastSkew ;
     rand integer  m_nNumExceptions ;
     dw_vip_pcie_os_tx_exception  m_oExceptionList [*] ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_os_rx_exception  extends dw_vip_data ;
     typedef enum{
          SUPPRESS
     } error_enum;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_os_transaction  m_oOS ;
     dw_vip_pcie_configuration  m_oConfig ;
     integer  m_nSuppress_wt ;
     rand error_enum  m_enKind ;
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
     task inject_error_into_os ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_os_rx_exception_list  extends dw_vip_data ;
     static vmm_log  m_oLog ;
     vmm_log  log ;
     dw_vip_pcie_os_transaction  m_oOS ;
     dw_vip_pcie_os_rx_exception  m_oOSRxExceptionFactory ;
     rand integer  m_nNumExceptions ;
     dw_vip_pcie_os_rx_exception  m_oExceptionList [*] ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
 endclass 

class dw_vip_pcie_ltssm_state  extends dw_vip_data ;
     typedef enum{
          FALSE=1'b0,
          TRUE=1'b1
     } boolean_enum;
     typedef enum{
          DETECT_QUIET,
          DETECT_ACTIVE,
          POLLING_ACTIVE,
          POLLING_COMPLIANCE,
          POLLING_CONFIGURATION,
          CONFIGURATION_LINKWIDTH_START,
          CONFIGURATION_LINKWIDTH_ACCEPT,
          CONFIGURATION_LANENUM_ACCEPT,
          CONFIGURATION_COMPLETE,
          CONFIGURATION_IDLE,
          RECOVERY_RCVRLOCK,
          RECOVERY_RCVRCFG,
          RECOVERY_SPEED,
          RECOVERY_IDLE,
          L0,
          L0S_ENTRY,
          L0S_IDLE,
          L0S_FTS,
          L1_ENTRY,
          L1_IDLE,
          L2_IDLE,
          L2_TRANSMIT_WAKE,
          DISABLED,
          LOOPBACK_ENTRY,
          LOOPBACK_ACTIVE,
          LOOPBACK_EXIT,
          HOT_RESET
     } ltssm_state_enum;
     typedef enum{
          LTSSM_TRANSITION_STANDARD,
          LTSSM_TRANSITION_TIMEOUT,
          LTSSM_TRANSITION_ELEC_IDLE,
          LTSSM_TRANSITION_ELEC_IDLE_EXIT,
          LTSSM_TRANSITION_PKT_QUEUED,
          LTSSM_TRANSITION_LINK_CONTROL,
          LTSSM_TRANSITION_DIRECTED,
          LTSSM_TRANSITION_POWER_MGMT,
          LTSSM_TRANSITION_PIPE_EVENT,
          LTSSM_TRANSITION_ELEC_IDLE_INF,
          LTSSM_TRANSITION_DATA_RATE,
          LTSSM_TRANSITION_LINK_WIDTH,
          LTSSM_TRANSITION_IDLE_TO_RLOCK,
          LTSSM_TRANSITION_CROSSLINK_POSITION_CHANGE
     } ltssm_state_transition_reason_enum;
     typedef enum{
          TARGET_STATE_NONE,
          TARGET_STATE_DETECT,
          TARGET_STATE_POLLING_COMPLIANCE,
          TARGET_STATE_CONFIGURATION,
          TARGET_STATE_RECOVERY,
          TARGET_STATE_L0S,
          TARGET_STATE_L1,
          TARGET_STATE_L2,
          TARGET_STATE_L2_TRANSMIT_WAKE,
          TARGET_STATE_DISABLED,
          TARGET_STATE_LOOPBACK,
          TARGET_STATE_LOOPBACK_EXIT,
          TARGET_STATE_HOT_RESET
     } directed_ltssm_state_enum;
     typedef enum{
          NOT_APPLICABLE,
          WAKEUP_FROM_L2,
          DIRECTED,
          LINK_WIDTH_NEGOTIATION,
          LINK_WIDTH_DOWNSIZING,
          LINK_SPEED_NEGOTIATION,
          POWER_MANAGEMENT
     } directed_reason_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     ltssm_state_enum  m_enLtssmRxState ;
     ltssm_state_enum  m_enLtssmTxState ;
     ltssm_state_transition_reason_enum  m_enRxLtssmStateTransitionReason ;
     ltssm_state_transition_reason_enum  m_enTxLtssmStateTransitionReason ;
     integer  m_nTargetStateNone_wt ;
     integer  m_nTargetStateDetect_wt ;
     integer  m_nTargetStatePollingCompliance_wt ;
     integer  m_nTargetStateConfiguration_wt ;
     integer  m_nTargetStateRecovery_wt ;
     integer  m_nTargetStateL0s_wt ;
     integer  m_nTargetStateL1_wt ;
     integer  m_nTargetStateL2_wt ;
     integer  m_nTargetStateL2TransmitWake_wt ;
     integer  m_nTargetStateDisabled_wt ;
     integer  m_nTargetStateLoopback_wt ;
     integer  m_nTargetStateLoopbackExit_wt ;
     integer  m_nTargetStateHotReset_wt ;
     integer  m_nNotApplicable_wt ;
     integer  m_nWakeupFromL2_wt ;
     integer  m_nDirected_wt ;
     integer  m_nLinkWidthNegotiation_wt ;
     integer  m_nLinkWidthDownsizing_wt ;
     integer  m_nLinkSpeedNegotiation_wt ;
     integer  m_nPowerManagement_wt ;
     rand directed_ltssm_state_enum  m_enDirectedNextState ;
     rand directed_reason_enum  m_enReason ;
     rand boolean_enum  m_bPassiveTransition ;
     rand integer  m_nCallbackDelay ;
     rand integer  m_nDirectedTransitionInitDelay ;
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
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function bit is_valid ();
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

class PcieTransLayer  ;
 endclass 

class PcieTxrxTransLayer  extends PcieTransLayer ;
 endclass 

class PcieLinkLayer  ;
 endclass 

class PcieTxrxLinkLayer  extends PcieLinkLayer ;
 endclass 

class PciePhyLayer  ;
 endclass 

class PcieTxrxPhyLayer  extends PciePhyLayer ;
 endclass 

class PcieLaneSample  extends VmtModule ;
 endclass 

class PcieLane  extends PcieLaneSample ;
 endclass 

class PcieBufferMgr  ;
 endclass 

class PciePowerMgmt  ;
 endclass 

class PcieBuffer  ;
 endclass 

class PcieOSBuffer  extends PcieBuffer ;
 endclass 

class PcieReqBuffer  extends PcieBuffer ;
 endclass 

class PciePktBuffer  extends PcieReqBuffer ;
 endclass 

class PcieTLPktBuffer  extends PciePktBuffer ;
 endclass 

class PcieLoopBackBuffer  extends PcieReqBuffer ;
 endclass 

class PciePhyErrorInject8B10B  ;
 endclass 

class PciePhyErrorInjectScramble  ;
 endclass 

class PciePhyErrorInjectSymbol  ;
 endclass 

class PciePhyErrorInjectionClass  ;
 endclass 

class PcieTxrxInternal  extends VmtXactModel ;
     static integer  PCIE_MSGID_TX_CMD_TLP_QUEUED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_CPL_TLP_QUEUED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_TLP_TO_LINK_LAYER_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_TLP_TO_PHY_LAYER_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_TLP_SENT_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_TLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_TLP_READY_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_TLP_POPPED_NOTIFY_ID ;
     static integer  PCIE_MSGID_XFER_COMPLETE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MISALIGNED_OFFSET_NOTIFY_ID ;
     static integer  PCIE_MSGID_MISALIGNED_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_WRONG_BUFFER_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_RDATA_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_WRITE_LENGTH_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_READ_LENGTH_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_MESSAGE_CODE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_BUFFER_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_ATTR_ID_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_MEM_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_ADDR_SPACE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_IO_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_CONFIG_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_NOT_MEM_OR_IO_SPACE_NOTIFY_ID ;
     static integer  PCIE_MSGID_END_ADDR_LT_START_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_NOT_BOOLEAN_VAL_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_RANGE_INDEX_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_VIRTUAL_CHANNEL_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_CREDIT_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_NUM_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_VC0_CREDITS_BEFORE_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_PARAM_ID_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_INITIAL_NUM_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_CFG_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_CFG_PARAM_INVALID_SETTING_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_CMD_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_BUFFER_NOT_DELETED_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_LCRC_INVALID_TLP_DATA_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_LCRC_ZERO_LENGTH_TLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_LCRC_INVALID_LLP_DATA_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_LCRC_ZERO_LENGTH_LLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_TX_TLP_NO_LCRC_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_TX_LLP_NO_LCRC_NOTIFY_ID ;
     static integer  PCIE_MSGID_LEGACY_CMDS_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_RESULT_BUF_FOR_CMD_HANDLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_XFER_PKT_FOR_CMD_HANDLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_TRAFFIC_CLASS_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_VC_ENABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_TC_VC_MAP_BEFORE_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_EXCESS_CPL_DATA_NOTIFY_ID ;
     static integer  PCIE_MSGID_CLK_TOLERANCE_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_TLP_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_TLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_DLLP_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_DLLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_OS_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_TLP_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_TLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_DLLP_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_DLLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_OS_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_FC_TRANSITION_STATE_NOTIFY_ID ;
     static integer  PCIE_MSGID_LL_TRANSITION_STATE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RCVD_VENDOR_TYPE_0_MSG_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CLK_TOLERANCE_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CMD_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_UNEXPECTED_NAK_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_TLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_TLP_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_TLP_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_LLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_LLP_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_ACK_NAK_SEQ_NUM_NOTIFY_ID ;
     static integer  PCIE_MSGID_TOO_MANY_RETRIES_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNEXPECTED_COMPLETION_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNSUPPORTED_REQUEST_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLETER_ABORT_NOTIFY_ID ;
     static integer  PCIE_MSGID_ACCESS_OUTSIDE_ADDRESS_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_IO_REQ_WHILE_LEGACY_DISABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INSUFFICIENT_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TYPE1_ACCESS_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_REPLAY_NUMBER_ROLLOVER_OCCURRED_NOTIFY_ID ;
     static integer  PCIE_MSGID_SYS020707_LINK_RETRAIN_ENTRY_LATENCY_EXPIRED_NOTIFY_ID ;
     static integer  PCIE_MSGID_SYS020707_LINK_RETRAIN_COMPLETION_LATENCY_EXPIRED_NOTIFY_ID ;
     static integer  PCIE_MSGID_POISONED_DATA_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_INITIAL_CREDITS_ALLOCATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_INITIAL_CREDIT_LIMIT_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_CREDITS_ALLOCATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_CREDITS_RECEIVED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_CREDITS_FREED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_CREDIT_LIMIT_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_CREDITS_CONSUMED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RECEIVED_ACK_NOTIFY_ID ;
     static integer  PCIE_MSGID_RECEIVED_NAK_NOTIFY_ID ;
     static integer  PCIE_MSGID_SENDING_ACK_NOTIFY_ID ;
     static integer  PCIE_MSGID_SENDING_NAK_NOTIFY_ID ;
     static integer  PCIE_MSGID_STARTING_RETRY_NOTIFY_ID ;
     static integer  PCIE_MSGID_LOCKED_TRANS_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_TO_ACCEPT_NOT_ALLOWED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_RESPONSE_DISPOSITION_PAIR_NOTIFY_ID ;
     static integer  PCIE_MSGID_IO_ADDR_RANGE_TO_NON_EXISTENT_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_MEM_ADDR_RANGE_TO_NON_EXISTENT_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CONFIG_REQ_TO_NON_EXISTENT_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_TO_NON_EXISTENT_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_EXECUTION_TIMEOUT_STATUS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MEM_ADDR_RANGE_FUNCTION_IS_IN_FLR_NOTIFY_ID ;
     static integer  PCIE_MSGID_IO_ADDR_RANGE_FUNCTION_IS_IN_FLR_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_COMPLETION_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_IN_PROGRESS_UNEXPECTED_COMPLETION_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_RCVD_WHILE_FLR_IS_IN_PROGRESS_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_COMMAND_IGNORED_FLR_IN_PROGRESS_NOTIFY_ID ;
     static integer  PCIE_MSGID_PHYSICAL_FUNCTION_CANNOT_BE_DISABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_FUNCTION_NUM_NOTIFY_ID ;
     static integer  PCIE_MSGID_IOV_NOT_YET_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_VIRTUAL_IO_ADDR_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_VIRTUAL_FUNCTION_NUM_NOTIFY_ID ;
     static integer  PCIE_MSGID_SKIP_SEQ_QUEUED_NOTIFY_ID ;
     static integer  PCIE_MSGID_REORDERED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_BLOCKED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_UNBLOCKED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_BLOCKED_INADEQUATE_FC_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_BLOCKED_TAGS_UNAVAILABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_OVERRIDE_INADEQUATE_FC_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_NOT_APPLICABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_FLR_CMD_UNAVAILABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DEPRECATED_PARAM_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_8B_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_10B_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISPARITY_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_INCR_RCVR_ERROR_IN_MODIFIED_COMPLIANCE_PATTERN_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_SKIP_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_SKIP_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_ELEC_IDLE_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_ELEC_IDLE_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_FTS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_FTS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_LTSSM_TRANSITION_STATE_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_LTSSM_TRANSITION_STATE_NOTIFY_ID ;
     static integer  PCIE_MSGID_LINK_WIDTH_NEGOTIATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_INVALID_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNUSED_BITS_NOT_ZERO_IN_SETATTR_NOTIFY_ID ;
     static integer  PCIE_MSGID_MONITOR_UNEXPECTED_COMPLETION_NOTIFY_ID ;
     static integer  PCIE_MSGID_FAILED_COMPLETION_HEADER_CHECK_NOTIFY_ID ;
     static integer  PCIE_MSGID_OVERRIDING_CONFIG_PARAM_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_EIES_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_EIES_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_ILLEGAL_SEQNUM_FOR_COMPLETION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CANNOT_OPEN_LOG_NOTIFY_ID ;
     static integer  PCIE_MSGID_LOG_CMD_FAILED_NOTIFY_ID ;
     static integer  PCIE_MSGID_LOOPBACK_BUFFER_CREATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_LOOPBACK_BUFFER_WRITE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_LOOPBACK_BUFFER_READ_NOTIFY_ID ;
     static integer  PCIE_MSGID_LCRC_FAILED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_SYMBOL_POSITION_NOTIFY_ID ;
     static integer  PCIE_MSGID_FTS_TIMEOUT_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_LANE_ORDER_REVERSED_NOTIFY_ID ;
     static integer  PCIE_MSGID_LANE_REVERSAL_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_POLARITY_INVERTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_POLARITY_INVERSION_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_LANE_ID_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_PATTERN_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_PATTERN_ENDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_COMPLIANCE_PATTERN_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_CONFIG_PARAM_NOTIFY_ID ;
     static integer  PCIE_MSGID_ISSUED_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_FOUND_TLP_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RECEIVER_DETECT_IN_RESET_SEQUENCE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RECEIVER_DETECT_NOT_DONE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ILLEGAL_POWER_STATE_TRANSITION_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_POWER_STATE_TRANSITION_DURING_RECEIVER_DETECT_NOTIFY_ID ;
     static integer  PCIE_MSGID_PHY_INVERT_POLARITY_AFTER_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_DUT_MUST_INVERT_POLARITY_NOTIFY_ID ;
     static integer  PCIE_MSGID_SKEW_BUFFER_OVERFLOW_NOTIFY_ID ;
     static integer  PCIE_MSGID_SKEW_BUFFER_UNDERFLOW_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_NUM_SKP_SYMBOLS_NOTIFY_ID ;
     static integer  PCIE_MSGID_SKEW_BUFFER_MODIFIED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_SKEW_INDEX_NOTIFY_ID ;
     static integer  PCIE_MSGID_INITIAL_SKEW_INDEX_BEFORE_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_DLLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_AUTO_DLLP_TO_PHY_LAYER_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_USER_DLLP_TO_PHY_LAYER_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_DLLP_SENT_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNSUPPORTED_REQUEST_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNSUPPORTED_REQUEST_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_DEVICE_NOT_COMPLIANT_NOTIFY_ID ;
     static integer  PCIE_MSGID_ENABLE_COVERAGE_CMD_FAILED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_COMPLIANCE_ID_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_COMPLIANCE_CMD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CANNOT_OPEN_COVERAGE_DIR_NOTIFY_ID ;
     static integer  PCIE_MSGID_ENABLE_COMPLIANCE_CMD_FAILED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_TLP_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_COMPLETION_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_ERR_COR_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_ERR_NONFATAL_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_ERR_FATAL_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_TLP_MALFORMED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_TLP_MALFORMED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DEPRECATED_COMMAND_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INV_COMPLIANCE_ITEM_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_UPSTREAM_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TRACKING_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_LTSSM_INIT_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DUT_COMPLETION_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TESTBENCH_COMPLETION_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_RX_TLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_TX_TLP_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_RX_DLLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_TX_DLLP_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_TX_TLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_TX_TLP_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INV_COV_OBJ_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DESKEW_BUFFER_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DEPRECATED_COMPLIANCE_ITEM_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_DEASSERT_INTX_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_TC_NOT_MAPPED_TO_ENABLED_VC_NOTIFY_ID ;
     static integer  PCIE_MSGID_TC_MAPPED_TO_MULTIPLE_ENABLED_VCS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_MALFORMED_FC_DLLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_MALFORMED_FC_DLLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_FC_DLLP_DIS_VC_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_FC_DLLP_DIS_VC_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_MALFORMED_TLP_FC_IGNORE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_MALFORMED_TLP_FC_ACCOUNT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_MALFORMED_TLP_FC_IGNORE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_MALFORMED_TLP_FC_ACCOUNT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_INIT_FC_DLLP_BYPASS_FC_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_INIT_FC_DLLP_BYPASS_FC_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TXN060116_MIN_CREDIT_ADVERT_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TXN050104_CFG_SPACE_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TXN060110_FC_INIT_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_PHY022806_SKP_SET_TIMING_OFF_NOTIFY_ID ;
     static integer  PCIE_MSGID_INV_ERR_SEVERITY_NOTIFY_ID ;
     static integer  PCIE_MSGID_AUTO_GEN_COMPL_STATUS_SET_AUTO_COMPL_DISABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_AUTO_GEN_COMPLETION_NOT_SUCCESSFUL_FOR_POSTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL030103_FC_INIT1_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL030104_FC_INIT1_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL030106_FC_INIT2_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL030107_FC_INIT2_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_FUNC_SPECIFIC_NONFATAL_ERR_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_FUNC_SPECIFIC_FATAL_ERR_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_FUNC_SPECIFIC_COR_ERR_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_ON_HOLD_COMPLIANCE_ITEM_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_IMPROPER_MSG_ROUTING_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INVALID_FUNC_NUM_TO_GET_MAX_PAYLOAD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_NON_EXISTENT_FUNC_NUM_TO_GET_MAX_PAYLOAD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL050332_NAK_TX_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL050332_ERR_MSG_TX_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL050332_TX_NAK_ACKS_INVALID_TLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL050332_TX_ACK_ACKS_INVALID_TLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_FC_INIT1_TRIPLET_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISABLING_IOV_MODE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_INSUFFICIENT_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_INSUFFICIENT_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DESKEW_FAILURE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_PHY022805_MISSING_SKIP_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_EIDLE_EXIT_DETECTED_BEFORE_MIN_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_BAD_GEN2_COMPATIBILITY_PARAM_ORDER_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DUT_FLR_COMPLETION_TERMINATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TESTBENCH_FLR_COMPLETION_TERMINATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TLP_RCVD_WHILE_FLR_IS_IN_PROGRESS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TLP_TX_WHILE_FLR_IS_IN_PROGRESS_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_GEN_NOT_CREATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_OUT_INT_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_OUT_BITVEC_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_ADDR_ADJUSTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_EXCL_ERR_WEIGHTS_ZERO_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_MAX_PAYLOAD_SIZE_NOT_EXCEEDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_MAX_READ_REQ_SIZE_NOT_EXCEEDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_VIRTUAL_FUNCTION_OUT_OF_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_SRIOV_NOT_APPLICABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_SRIOV_CMD_UNAVAILABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_SRIOV_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PHYSICAL_FUNCTION_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_NUM_OF_VIRTUAL_FUNCTIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_SAMPLED_INVALID_PORT_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DESKEW_BUFFER_ACTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_DESKEW_BUFFER_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_ECRC_INVALID_TLP_DATA_NOTIFY_ID ;
     static integer  PCIE_MSGID_ECRC_NOT_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_FAILED_ECRC_DATA_CHECK_NOTIFY_ID ;
     static integer  PCIE_MSGID_PASSED_ECRC_DATA_CHECK_NOTIFY_ID ;
     static integer  PCIE_MSGID_PM_CMD_NOT_DOWNSTREAM_NOTIFY_ID ;
     static integer  PCIE_MSGID_ASPM_L0S_ENTRY_NOTIFY_ID ;
     static integer  PCIE_MSGID_ASPM_L1_ENTRY_NOTIFY_ID ;
     static integer  PCIE_MSGID_PM_ENTRY_REQUIREMENTS_NOT_MET_NOTIFY_ID ;
     static integer  PCIE_MSGID_PM_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_ZERO_LEN_SKIP_INVALID_NOTIFY_ID ;
     static integer  PCIE_MSGID_SYMBOL_LOCK_ACHIEVED_NOTIFY_ID ;
     static integer  PCIE_MSGID_SYMBOL_LOCK_LOST_NOTIFY_ID ;
     static integer  PCIE_MSGID_DEPRECATED_PARAM_NO_ALTERNATIVE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CHANGE_IN_RATE_BUFF_ATTR_IGNORED_NOTIFY_ID ;
     static integer  PCIE_MSGID_ELEC_IDLE_ENTRY_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_COLUMNS_PADDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_SYMBOL_OFFSET_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_OS_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_SYMBOL_NOTIFY_ID ;
     static integer  PCIE_MSGID_OS_SELECTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_OS_DETECTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_FATAL_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CANNOT_MODIFY_RX_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_DESKEW_FAILURE_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_CHECK_RESET_CHECK_TASK_NOTIFY_ID ;
     static integer  PCIE_MSGID_INTERNAL_INFO_NOT_FOUND_NOTIFY_ID ;
     static integer  PCIE_MSGID_INTERNAL_INFO_ID1_INVALID_NOTIFY_ID ;
     static integer  PCIE_MSGID_INTERNAL_INFO_ID2_INVALID_NOTIFY_ID ;
     static integer  PCIE_MSGID_ISSUE_RESET_BEFORE_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_CMD_TERMINATED_BY_RESET_NOTIFY_ID ;
     static integer  PCIE_MSGID_XFER_TERMINATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_SCHEDULED_TL_PKTS_FLUSHED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_UNAVAIL_REG_TRACKING_OFF_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAPABILITY_SET_MAPPING_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CHANGING_CAP_MAP_NOT_ALLOWED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAP_BASE_ADDR_NOT_DWORD_ALIGNED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAP_BASE_ADDR_OUT_OF_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_CAPABILITY_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_EXT_CAPABILITY_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNMAPPED_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_INVALID_ARG_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_SET_CFG_PARAM_AFTER_INIT_CFG_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_ACCESS_TO_UNMAPPED_REG_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAP_STRUCT_MAPPED_TO_INVALID_FUNC_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_FUNC_NOT_PRESENT_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_MAP_CAPABILITY_BASE_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_DETECTED_FUNCTION_PRESENCE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAPABILITY_SET_PRESENCE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAPABILITY_MAPPINGS_NOT_DONE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_BASE_ADDR_OUT_OF_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_MINIMUM_MEMORY_ADDR_RANGE_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_OPTIONAL_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_GEN2_EXT_CAPABILITY_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_GEN2_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNMAPPED_GEN2_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_VNDR_SPC_ENH_CAPAB_INCORRECT_LENGTH_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_VNDR_SPC_ENH_CAPAB_OVERFLOW_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_FUNC_CAPABILITY_NOT_PRESENT_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_VIRTUAL_FUNCTION_MINIMUM_MEMORY_ADDR_RANGE_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_VIRTUAL_FUNCTION_CAPABILITY_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RXSTATUS_EVENT_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RXSTATUS_EVENT_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RXDATA_COM_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RXDATA_EDB_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RECEIVER_DETECT_DONE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RECEIVER_DETECT_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_EVENT_OVERWRITE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELASTIC_BUF_UNDERFLOW_NOT_INSERTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELASTIC_BUF_OVERFLOW_NOT_INSERTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INJECTING_RXSTATUS_ON_NON_ACTIVE_LANE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELEC_IDLE_ENTRY_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELEC_IDLE_EXIT_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_WRONG_INTERFACE_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_WRONG_INTERFACE_TYPE_FOR_ERROR_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELEC_IDLE_ENTRY_PROTOCOL_MISMATCH_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELEC_IDLE_EXIT_PROTOCOL_MISMATCH_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MODIFIED_COMPLIANCE_PATTERN_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MODIFIED_COMPLIANCE_PATTERN_ENDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_MODIFIED_COMPLIANCE_PATTERN_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_ATTR_INT_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_DATA_RATE_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_EIES_NOT_SUPPORTED_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_EIE_NOT_SUPPORTED_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_DUT_L1_IDLE_TIMEOUT_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_DATA_RATE_SELECTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_LTSSM_CMD_UNAVAIL_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_DATA_WIDTH_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PHY_PIPE_DATA_WIDTH_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MAC_PIPE_DATA_WIDTH_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_CONFIG_PARAM_UNAVAIL_NOTIFY_ID ;
     static integer  PCIE_MSGID_BAR_PROGRAM_INCORRECT_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_CFG_PARAM_IGNORE_SETTING_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_LTSSM_TRANSITION_REQ_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLETER_ID_FUNCTION_NUMBER_FIELD_IGNORED_NOTIFY_ID ;
     static integer  PCIE_MSGID_OVERLAPPING_ADDRESS_RANGE_IGNORED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INCORRECT_STRIDE_OFFSET_PROGRAMMING_NOTIFY_ID ;
     static integer  PCIE_MSGID_VIRTUAL_FUNCTION_BAR_PROGRAM_INCORRECT_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_FUNC_NOT_PHYSICAL_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_OVERLAPPING_VIRTUAL_ADDRESS_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_PHANTOM_FUNCTIONS_SUPPORTED_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_ARI_CAPABLE_FUNCTION_NUMBER_NOTIFY_ID ;
     static integer  PCIE_MSGID_CONFIG_REQ_TYPE1_USING_CAPTURED_BUS_NUM_NOTIFY_ID ;
     static integer  PCIE_MSGID_BAR_RO_MAP_IGNORED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INVALID_TX_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_LOOPBACK_SIG_NOT_DEASSERTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_DUT_NOT_IN_EIDLE_DURING_SPEED_CHANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TESTBENCH_NOT_IN_EIDLE_DURING_SPEED_CHANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DUT_NOT_IN_EIDLE_DURING_SPEED_CHANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INIT_L1_ENTRY_TX_TLP_QUEUED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_LINK_UPCONFIG_LANES_TURNED_ON_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_PARAM_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CROSSLINK_LTSSM_INITIAL_STATE_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_CROSSLINK_DEVICE_POSITION_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CROSSLINK_TIMER_EXPIRED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_REQUIRE_EIDLE_DURING_SPEED_CHANGE_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_REQUIRE_EIDLE_DURING_SPEED_CHANGE_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CROSSLINK_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CROSSLINK_EXPECT_TS2_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_LOW_POWER_STATE_ENTRY_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_LOW_POWER_STATE_EXIT_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_DATA_RATE_CHANGE_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_P2_POWER_STATE_ENTRY_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_P2_POWER_STATE_EXIT_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PM_ENTRY_HANDSHAKE_NULLIFIED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_UPSTREAM_REG_TRACKING_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_ENCODER_RUNNING_DISPARITY_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INSUFFICIENT_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_UNEXPECTED_POWER_STATE_DURING_RESET_NOTIFY_ID ;
     static integer  PCIE_MSGID_INCORRECT_OS_COUNT_RCVD_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INCORRECT_OS_COUNT_RCVD_ERROR_NOTIFY_ID ;
     PciePhyErrorInjectionClass  m_phyErrorInjectClass ;
     bit [(16-1):0] m_vmtLog_lane0_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane0_txdata ;
     bit [(2-1):0] m_vmtLog_lane0_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane0_txdatak ;
     bit [(16-1):0] m_vmtLog_lane1_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane1_txdata ;
     bit [(2-1):0] m_vmtLog_lane1_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane1_txdatak ;
     bit [(16-1):0] m_vmtLog_lane2_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane2_txdata ;
     bit [(2-1):0] m_vmtLog_lane2_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane2_txdatak ;
     bit [(16-1):0] m_vmtLog_lane3_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane3_txdata ;
     bit [(2-1):0] m_vmtLog_lane3_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane3_txdatak ;
     bit [(16-1):0] m_vmtLog_lane4_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane4_txdata ;
     bit [(2-1):0] m_vmtLog_lane4_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane4_txdatak ;
     bit [(16-1):0] m_vmtLog_lane5_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane5_txdata ;
     bit [(2-1):0] m_vmtLog_lane5_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane5_txdatak ;
     bit [(16-1):0] m_vmtLog_lane6_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane6_txdata ;
     bit [(2-1):0] m_vmtLog_lane6_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane6_txdatak ;
     bit [(16-1):0] m_vmtLog_lane7_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane7_txdata ;
     bit [(2-1):0] m_vmtLog_lane7_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane7_txdatak ;
     bit [(16-1):0] m_vmtLog_lane8_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane8_txdata ;
     bit [(2-1):0] m_vmtLog_lane8_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane8_txdatak ;
     bit [(16-1):0] m_vmtLog_lane9_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane9_txdata ;
     bit [(2-1):0] m_vmtLog_lane9_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane9_txdatak ;
     bit [(16-1):0] m_vmtLog_lane10_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane10_txdata ;
     bit [(2-1):0] m_vmtLog_lane10_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane10_txdatak ;
     bit [(16-1):0] m_vmtLog_lane11_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane11_txdata ;
     bit [(2-1):0] m_vmtLog_lane11_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane11_txdatak ;
     bit [(16-1):0] m_vmtLog_lane12_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane12_txdata ;
     bit [(2-1):0] m_vmtLog_lane12_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane12_txdatak ;
     bit [(16-1):0] m_vmtLog_lane13_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane13_txdata ;
     bit [(2-1):0] m_vmtLog_lane13_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane13_txdatak ;
     bit [(16-1):0] m_vmtLog_lane14_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane14_txdata ;
     bit [(2-1):0] m_vmtLog_lane14_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane14_txdatak ;
     bit [(16-1):0] m_vmtLog_lane15_txdata ;
     VmtSPDrive  m_vmtSPDrive_lane15_txdata ;
     bit [(2-1):0] m_vmtLog_lane15_txdatak ;
     VmtSPDrive  m_vmtSPDrive_lane15_txdatak ;
     bit [(16-1):0] m_vmtLog_txdetectrx ;
     VmtSPDrive  m_vmtSPDrive_txdetectrx ;
     bit [(16-1):0] m_vmtLog_txelecidle ;
     VmtSPDrive  m_vmtSPDrive_txelecidle ;
     bit [(16-1):0] m_vmtLog_txcompliance ;
     VmtSPDrive  m_vmtSPDrive_txcompliance ;
     bit [(16-1):0] m_vmtLog_rxpolarity ;
     VmtSPDrive  m_vmtSPDrive_rxpolarity ;
     bit [(16-1):0] m_vmtLog_reset_n ;
     VmtSPDrive  m_vmtSPDrive_reset_n ;
     bit [(2-1):0] m_vmtLog_powerdown0 ;
     VmtSPDrive  m_vmtSPDrive_powerdown0 ;
     bit [(2-1):0] m_vmtLog_powerdown1 ;
     VmtSPDrive  m_vmtSPDrive_powerdown1 ;
     bit [(2-1):0] m_vmtLog_powerdown2 ;
     VmtSPDrive  m_vmtSPDrive_powerdown2 ;
     bit [(2-1):0] m_vmtLog_powerdown3 ;
     VmtSPDrive  m_vmtSPDrive_powerdown3 ;
     bit [(2-1):0] m_vmtLog_powerdown4 ;
     VmtSPDrive  m_vmtSPDrive_powerdown4 ;
     bit [(2-1):0] m_vmtLog_powerdown5 ;
     VmtSPDrive  m_vmtSPDrive_powerdown5 ;
     bit [(2-1):0] m_vmtLog_powerdown6 ;
     VmtSPDrive  m_vmtSPDrive_powerdown6 ;
     bit [(2-1):0] m_vmtLog_powerdown7 ;
     VmtSPDrive  m_vmtSPDrive_powerdown7 ;
     bit [(2-1):0] m_vmtLog_powerdown8 ;
     VmtSPDrive  m_vmtSPDrive_powerdown8 ;
     bit [(2-1):0] m_vmtLog_powerdown9 ;
     VmtSPDrive  m_vmtSPDrive_powerdown9 ;
     bit [(2-1):0] m_vmtLog_powerdown10 ;
     VmtSPDrive  m_vmtSPDrive_powerdown10 ;
     bit [(2-1):0] m_vmtLog_powerdown11 ;
     VmtSPDrive  m_vmtSPDrive_powerdown11 ;
     bit [(2-1):0] m_vmtLog_powerdown12 ;
     VmtSPDrive  m_vmtSPDrive_powerdown12 ;
     bit [(2-1):0] m_vmtLog_powerdown13 ;
     VmtSPDrive  m_vmtSPDrive_powerdown13 ;
     bit [(2-1):0] m_vmtLog_powerdown14 ;
     VmtSPDrive  m_vmtSPDrive_powerdown14 ;
     bit [(2-1):0] m_vmtLog_powerdown15 ;
     VmtSPDrive  m_vmtSPDrive_powerdown15 ;
     bit [(16-1):0] m_vmtLog_rate ;
     VmtSPDrive  m_vmtSPDrive_rate ;
     bit [(16-1):0] m_vmtLog_txdeemph ;
     VmtSPDrive  m_vmtSPDrive_txdeemph ;
     bit [(3-1):0] m_vmtLog_txmargin0 ;
     VmtSPDrive  m_vmtSPDrive_txmargin0 ;
     bit [(3-1):0] m_vmtLog_txmargin1 ;
     VmtSPDrive  m_vmtSPDrive_txmargin1 ;
     bit [(3-1):0] m_vmtLog_txmargin2 ;
     VmtSPDrive  m_vmtSPDrive_txmargin2 ;
     bit [(3-1):0] m_vmtLog_txmargin3 ;
     VmtSPDrive  m_vmtSPDrive_txmargin3 ;
     bit [(3-1):0] m_vmtLog_txmargin4 ;
     VmtSPDrive  m_vmtSPDrive_txmargin4 ;
     bit [(3-1):0] m_vmtLog_txmargin5 ;
     VmtSPDrive  m_vmtSPDrive_txmargin5 ;
     bit [(3-1):0] m_vmtLog_txmargin6 ;
     VmtSPDrive  m_vmtSPDrive_txmargin6 ;
     bit [(3-1):0] m_vmtLog_txmargin7 ;
     VmtSPDrive  m_vmtSPDrive_txmargin7 ;
     bit [(3-1):0] m_vmtLog_txmargin8 ;
     VmtSPDrive  m_vmtSPDrive_txmargin8 ;
     bit [(3-1):0] m_vmtLog_txmargin9 ;
     VmtSPDrive  m_vmtSPDrive_txmargin9 ;
     bit [(3-1):0] m_vmtLog_txmargin10 ;
     VmtSPDrive  m_vmtSPDrive_txmargin10 ;
     bit [(3-1):0] m_vmtLog_txmargin11 ;
     VmtSPDrive  m_vmtSPDrive_txmargin11 ;
     bit [(3-1):0] m_vmtLog_txmargin12 ;
     VmtSPDrive  m_vmtSPDrive_txmargin12 ;
     bit [(3-1):0] m_vmtLog_txmargin13 ;
     VmtSPDrive  m_vmtSPDrive_txmargin13 ;
     bit [(3-1):0] m_vmtLog_txmargin14 ;
     VmtSPDrive  m_vmtSPDrive_txmargin14 ;
     bit [(3-1):0] m_vmtLog_txmargin15 ;
     VmtSPDrive  m_vmtSPDrive_txmargin15 ;
     bit [(16-1):0] m_vmtLog_txswing ;
     VmtSPDrive  m_vmtSPDrive_txswing ;
     bit [(16-1):0] m_vmtLog_rxvalid ;
     VmtSPDrive  m_vmtSPDrive_rxvalid ;
     bit [(16-1):0] m_vmtLog_phystatus ;
     VmtSPDrive  m_vmtSPDrive_phystatus ;
     bit [(16-1):0] m_vmtLog_rxelecidle ;
     VmtSPDrive  m_vmtSPDrive_rxelecidle ;
     bit [(3-1):0] m_vmtLog_rxstatus0 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus0 ;
     bit [(3-1):0] m_vmtLog_rxstatus1 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus1 ;
     bit [(3-1):0] m_vmtLog_rxstatus2 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus2 ;
     bit [(3-1):0] m_vmtLog_rxstatus3 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus3 ;
     bit [(3-1):0] m_vmtLog_rxstatus4 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus4 ;
     bit [(3-1):0] m_vmtLog_rxstatus5 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus5 ;
     bit [(3-1):0] m_vmtLog_rxstatus6 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus6 ;
     bit [(3-1):0] m_vmtLog_rxstatus7 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus7 ;
     bit [(3-1):0] m_vmtLog_rxstatus8 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus8 ;
     bit [(3-1):0] m_vmtLog_rxstatus9 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus9 ;
     bit [(3-1):0] m_vmtLog_rxstatus10 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus10 ;
     bit [(3-1):0] m_vmtLog_rxstatus11 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus11 ;
     bit [(3-1):0] m_vmtLog_rxstatus12 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus12 ;
     bit [(3-1):0] m_vmtLog_rxstatus13 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus13 ;
     bit [(3-1):0] m_vmtLog_rxstatus14 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus14 ;
     bit [(3-1):0] m_vmtLog_rxstatus15 ;
     VmtSPDrive  m_vmtSPDrive_rxstatus15 ;
     bit  m_vmtLog_pclk ;
     VmtSPDrive  m_vmtSPDrive_pclk ;
     PcieLane  m_lanes [*] ;
     PciePowerMgmt  m_pmController ;
     PcieTxrxTransLayer  m_transLayer ;
     PcieTxrxLinkLayer  m_linkLayer ;
     PcieTxrxPhyLayer  m_phyLayer ;
     PcieBufferMgr  m_bufferMgr ;
     bit [15:0] m_reqId ;
     integer  m_littleEndian ;
     integer  m_legacyEnabled ;
     integer  m_saveResults ;
     event  m_ResetModelSpecificEvent ;
     event  m_cycleLayersCompleteEvent ;
     bit [31:0] m_cycleLayersCompleteTime ;
     integer  m_concurrentReqSemaphore ;
     integer  m_enabledVC [8] ;
     integer  m_fast_timeouts ;
     integer  m_loopBkCreated ;
     integer  m_loopBackHandle ;
     integer  m_autogenerateTags ;
     integer  m_maxReadReq ;
     integer  m_genEcrcDefault ;
     integer  m_overrideInadequateFcCredits ;
     integer  m_issueDeprecatedMsgs ;
     integer  m_clkToleranceMode ;
     integer  m_pcieGen2Compatibility ;
     integer  m_backToBackPackets ;
     task new ();
endtask 
     function string getType ();
endfunction 
     function string getName ();
endfunction 
     function string getSuiteName ();
endfunction 
     task execSetConfigParam ();
endtask 
     task execGetConfigParam ();
endtask 
     local function integer isValidInt ();
endfunction 
     task execNewBuffer ();
endtask 
     task execCopyBuffer ();
endtask 
     task execSetBufferDataPattern ();
endtask 
     task execSetBufferDWord ();
endtask 
     task execSetBufferByte ();
endtask 
     task execGetBufferDWord ();
endtask 
     task execGetBufferByte ();
endtask 
     task execSetBufferAttrBitVec ();
endtask 
     task execGetBufferAttrBitVec ();
endtask 
     task execSetBufferAttrInt ();
endtask 
     task execGetBufferAttrInt ();
endtask 
     task execClearBufferData ();
endtask 
     task execDeleteBuffer ();
endtask 
     task execSetBufferSymbol ();
endtask 
     task execGetBufferSymbol ();
endtask 
     task execSetOSBufferSymbol ();
endtask 
     task execGetOSBufferSymbol ();
endtask 
     task execSetInitCreditsAlloc ();
endtask 
     task execGetInitCreditsAlloc ();
endtask 
     task execSetInitCreditLimit ();
endtask 
     task execGetInitCreditLimit ();
endtask 
     task execSetVirtualChannelEnable ();
endtask 
     task execGetVirtualChannelEnable ();
endtask 
     task execSetTCVCMap ();
endtask 
     task execGetTCVCMap ();
endtask 
     task execWriteMem ();
endtask 
     task execReadMem ();
endtask 
     task execReadMemExpect ();
endtask 
     task execWriteMemBlock ();
endtask 
     task execReadMemBlock ();
endtask 
     task execReadMemBlockExpect ();
endtask 
     task execWriteIO ();
endtask 
     task execReadIO ();
endtask 
     task execReadIOExpect ();
endtask 
     task execWriteCfg ();
endtask 
     task execReadCfg ();
endtask 
     task execReadCfgExpect ();
endtask 
     task execSendMessage ();
endtask 
     task execSendRawPacket ();
endtask 
     task execSendRawDLLPacket ();
endtask 
     task execSendRawOS ();
endtask 
     task execGetResult ();
endtask 
     task execGetXferPacket ();
endtask 
     task execDirectLTSSML0 ();
endtask 
     task execDirectLTSSMRecovery ();
endtask 
     task execDirectLTSSMConfiguration ();
endtask 
     task execDirectLTSSML2Wake ();
endtask 
     task execDirectLTSSMResetLeave ();
endtask 
     task execDirectLTSSMLoopbackExit ();
endtask 
     task execDirectLTSSMDisabledExit ();
endtask 
     task execDirectLTSSML1 ();
endtask 
     task execDirectLTSSMPollingComplianceExit ();
endtask 
     task execDirectLTSSMPollingActive ();
endtask 
     task waitForCycleLayersComplete ();
endtask 
     task execSetCplDWord ();
endtask 
     task execGetCplDWord ();
endtask 
     task execFillCplRegion ();
endtask 
     task execAddCplAddrRange ();
endtask 
     task execGetCplNumRanges ();
endtask 
     task execGetCplAddrRange ();
endtask 
     task execProgramCplAddrRange ();
endtask 
     task execRetrieveCplNumRanges ();
endtask 
     task execRetrieveCplAddrRange ();
endtask 
     task commandComplete ();
endtask 
     function getPhyLayer ();
endfunction 
     protected task logPorts ();
endtask 
     protected task logVersions ();
endtask 
     local task connectLanePorts ();
endtask 
     local task internalClockGen ();
endtask 
     local task resetControl ();
endtask 
     local task restoreDefaults ();
endtask 
     function integer supportedResetTypes ();
endfunction 
     protected task resetModelConfiguration ();
endtask 
     protected task resetModelSpecific ();
endtask 
     local task commandDispatch ();
endtask 
     local task cycleLayers ();
endtask 
     local task cyclePhyRxLayer ();
endtask 
     local task setBufferAttr ();
endtask 
     local task getBufferAttr ();
endtask 
     local task setReqId ();
endtask 
     local function bit getReqId ();
endfunction 
     local task enableLegacy ();
endtask 
     protected function integer isLegacyEnabled ();
endfunction 
     local task setSaveResults ();
endtask 
     protected function integer getSaveResults ();
endfunction 
     function integer isAddrAligned ();
endfunction 
     local function integer checkUnusedBitsZero ();
endfunction 
     task execInjectPhyErrorCommand ();
endtask 
     function integer execNewMemoryPTG ();
endfunction 
     task execEnablePTGErrors ();
endtask 
     task execDisablePTGErrors ();
endtask 
     task execPipeDriveElecIdle ();
endtask 
     task execPipeDetectRcvr ();
endtask 
     task execPipeInjectRxstatus ();
endtask 
     task execPipeDrivePowerdown ();
endtask 
     task execPipeInjectReset ();
endtask 
     task execPipeTransmitBeacon ();
endtask 
     task execPhyInvertPolarity ();
endtask 
     task execSetTxSkew ();
endtask 
     task execGetTxSkew ();
endtask 
     task execSetInitialTxSkew ();
endtask 
     task execPmToL1 ();
endtask 
     task execPmToL23 ();
endtask 
     function integer getGenEcrcDefault ();
endfunction 
     task execGetInternalInfo ();
endtask 
     task execSetPhysicalFunctionEnable ();
endtask 
     task execGetPhysicalFunctionEnable ();
endtask 
     task execInitiateFunctionLevelReset ();
endtask 
     task execIsFLRInProgress ();
endtask 
     task execSetTotalVirtualFunctions ();
endtask 
     task execGetTotalVirtualFunctions ();
endtask 
     task execSetVirtualFunctionsEnable ();
endtask 
     task execGetVirtualFunctionsEnable ();
endtask 
     function integer isGen2Compatible ();
endfunction 
     function integer getCurrentLinkSpeed ();
endfunction 
 endclass 

class PcieMemoryPTG  extends VmtProtocolTransactionGenerator ;
     task new ();
endtask 
     local task addIntRangeInternal ();
endtask 
     task addBitvecRange ();
endtask 
     task addBitvecRangeInternal ();
endtask 
     local task setEnumWeightInternal ();
endtask 
     protected task clearConstraintsInternal ();
endtask 
     task getIntRanges ();
endtask 
     task getBitvecRanges ();
endtask 
     task getBitvecRangesInternal ();
endtask 
     task getEnumWeights ();
endtask 
     function integer getIntAttr ();
endfunction 
     function integer getIndexedIntAttr ();
endfunction 
     function bit getBitvecAttrInternal ();
endfunction 
     function bit getBitvecAttr ();
endfunction 
     function integer getEnumAttr ();
endfunction 
     task setIntAttr ();
endtask 
     task setBitvecAttr ();
endtask 
     task setEnumAttr ();
endtask 
     task setIndexedIntAttr ();
endtask 
     task enableErrors ();
endtask 
     task disableErrors ();
endtask 
     function string newName ();
endfunction 
     function copy ();
endfunction 
     function notificationCopy ();
endfunction 
     function string getType ();
endfunction 
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     task validateAttributes ();
endtask 
 endclass 

class VmtTransactionSequenceGenerator  extends VmtTransactionGenerator ;
     VmtTransactionContainer  m_container ;
     task new ();
endtask 
     function string getType ();
endfunction 
     function integer getTransactionType ();
endfunction 
     function integer hasContainer ();
endfunction 
     function getContainer ();
endfunction 
     function integer execute ();
endfunction 
     task addItem ();
endtask 
     function getItem ();
endfunction 
     function integer getLastIndex ();
endfunction 
     task addRepeatRange ();
endtask 
     task clearRepeatRanges ();
endtask 
     task setAttrRelations ();
endtask 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     task clearItems ();
endtask 
     function integer addExpression ();
endfunction 
     task setConstraints ();
endtask 
     task clearConstraints ();
endtask 
     function string dump ();
endfunction 
     function integer log ();
endfunction 
 endclass 

class VmtTransactionChoiceGenerator  extends VmtTransactionGenerator ;
     VmtTransactionContainer  m_container ;
     rand integer  m_choice ;
     integer  m_index ;
     integer  m_weight [25] ;
     task new ();
endtask 
     function string getType ();
endfunction 
     function integer getTransactionType ();
endfunction 
     function integer hasContainer ();
endfunction 
     function getContainer ();
endfunction 
     function integer execute ();
endfunction 
     task addItem ();
endtask 
     function integer getLastIndex ();
endfunction 
     function getItem ();
endfunction 
     task changeItemWeight ();
endtask 
     local function integer checkWeights ();
endfunction 
     function integer getChoice ();
endfunction 
     local task setChoice ();
endtask 
     task addRepeatRange ();
endtask 
     task clearRepeatRanges ();
endtask 
     virtual protected task copyData ();
endtask 
     virtual function copy ();
endfunction 
     task clearItems ();
endtask 
     function integer addExpression ();
endfunction 
     task setConstraints ();
endtask 
     task clearConstraints ();
endtask 
     function string dump ();
endfunction 
     function integer log ();
endfunction 
     task post_randomize ();
endtask 
 endclass 

class VmtSetTgPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
     VmtIntegerArg  m_payload_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetTgBeginNotifyIdCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
     VmtIntegerArg  m_notify_id ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetTgEndNotifyIdCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
     VmtIntegerArg  m_notify_id ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtEnableTgBeginNotifyCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtDisableTgBeginNotifyCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtEnableTgEndNotifyCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtDisableTgEndNotifyCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtCopyTgCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
     VmtIntegerArg  m_new_tg_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getNewGeneratorHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetTgTypeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
     VmtStringArg  m_generator_type ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function string getGeneratorType ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtDumpTgCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtDeleteTgCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtAddPtgIntRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_low ;
     VmtIntegerArg  m_high ;
     VmtIntegerArg  m_weight ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtAddPtgBitvecRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_weight ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetPtgEnumWeightCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_item_id ;
     VmtIntegerArg  m_weight ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearPtgConstraintsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetPtgConstraintsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_constraints ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetPtgAttrRelationsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_expression ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetPtgIntAttrCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getValue ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetPtgIndexedIntAttrCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getValue ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetPtgIndexedEnumAttrCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getValue ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetPtgBitvecAttrCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getValue ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetPtgEnumAttrCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_ptg_handle ;
     VmtStringArg  m_attr_id ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getValue ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtNewTsgCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tsg_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getSequenceHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtAddTsgItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tsg_handle ;
     VmtIntegerArg  m_tg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtAddTsgRepeatRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tsg_handle ;
     VmtIntegerArg  m_low ;
     VmtIntegerArg  m_high ;
     VmtIntegerArg  m_weight ;
     VmtIntegerArg  m_index ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearTsgRepeatRangesCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tsg_handle ;
     VmtIntegerArg  m_index ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetTsgAttrRelationsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tsg_handle ;
     VmtStringArg  m_relationship ;
     VmtIntegerArg  m_index ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetTsgLastIndexCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tsg_handle ;
     VmtIntegerArg  m_last_index ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getLastIndex ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetTsgItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tsg_handle ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_tg_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getGeneratorHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearTsgItemsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tsg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtNewTcgCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tcg_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getChoiceHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtAddTcgItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tcg_handle ;
     VmtIntegerArg  m_tg_handle ;
     VmtIntegerArg  m_weight ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtChangeTcgItemWeightCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tcg_handle ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_weight ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtAddTcgRepeatRangeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tcg_handle ;
     VmtIntegerArg  m_low ;
     VmtIntegerArg  m_high ;
     VmtIntegerArg  m_weight ;
     VmtIntegerArg  m_index ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearTcgRepeatRangesCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tcg_handle ;
     VmtIntegerArg  m_index ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetTcgLastIndexCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tcg_handle ;
     VmtIntegerArg  m_last_index ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getLastIndex ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetTcgItemCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tcg_handle ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_tg_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getGeneratorHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtClearTcgItemsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tcg_handle ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtNewRandomPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_num_bytes ;
     VmtIntegerArg  m_payload_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getPayloadHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtNewFilePayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtStringArg  m_filename ;
     VmtIntegerArg  m_recycle ;
     VmtIntegerArg  m_payload_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getPayloadHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtNewFifoPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_fifoWidth ;
     VmtIntegerArg  m_fifoDepth ;
     VmtIntegerArg  m_littleEndian ;
     VmtIntegerArg  m_payload_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getPayloadHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtPushFifoPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_payload_handle ;
     VmtIntegerArg  m_width ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getStatus ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtPopFifoPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_payload_handle ;
     VmtIntegerArg  m_words ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtPeekFifoPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_payload_handle ;
     VmtIntegerArg  m_index ;
     VmtIntegerArg  m_status ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getStatus ();
endfunction 
     function bit getData ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtNewMemoryPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_memoryWidth ;
     VmtIntegerArg  m_memoryDepth ;
     VmtIntegerArg  m_littleEndian ;
     VmtIntegerArg  m_payload_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getPayloadHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetMemoryPayloadPatternCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_payload_handle ;
     VmtIntegerArg  m_defaultPattern ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtFillMemoryPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_payload_handle ;
     VmtIntegerArg  m_pattern ;
     VmtIntegerArg  m_words ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtWriteMemoryPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_payload_handle ;
     VmtIntegerArg  m_width ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtReadMemoryPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_payload_handle ;
     VmtIntegerArg  m_width ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetTgMemoryPayloadCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_tg_handle ;
     VmtIntegerArg  m_payload_handle ;
     VmtIntegerArg  m_num_bytes ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetXactInfoGeneratorCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_info_handle ;
     VmtIntegerArg  m_tg_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getGeneratorHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtGetXactInfoDataHandleCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_info_handle ;
     VmtIntegerArg  m_handle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getHandle ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getCmdType ();
endfunction 
 endclass 

class VmtStartTransactionsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_tg_handle ;
     integer  m_interruptedXactCmd ;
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

class VmtStopTransactionsCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class VmtSetTransactionThrottleLimitCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_lowerLimit ;
     VmtIntegerArg  m_upperLimit ;
     integer  m_interruptedXactCmd ;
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

class VmtSetRandomSeedCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtBitVectorArg32  m_seed ;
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
     function integer getCmdType ();
endfunction 
 endclass 

class PcieTxrx  extends PcieTxrxInternal ;
     task new ();
endtask 
     function string getSuiteLicVer ();
endfunction 
     task write_mem ();
endtask 
     task read_mem ();
endtask 
     task read_mem_expect ();
endtask 
     task write_mem_block ();
endtask 
     task read_mem_block ();
endtask 
     task read_mem_block_expect ();
endtask 
     task write_io ();
endtask 
     task read_io ();
endtask 
     task read_io_expect ();
endtask 
     task write_config ();
endtask 
     task read_config ();
endtask 
     task read_config_expect ();
endtask 
     task send_message ();
endtask 
     task send_raw_packet ();
endtask 
     task send_raw_dll_packet ();
endtask 
     task send_raw_os ();
endtask 
     task get_result ();
endtask 
     task get_xfer_packet ();
endtask 
     task new_buffer ();
endtask 
     task copy_buffer ();
endtask 
     task set_buffer_data_pattern ();
endtask 
     task clear_buffer_data ();
endtask 
     task set_buffer_dword ();
endtask 
     task set_buffer_byte ();
endtask 
     task get_buffer_dword ();
endtask 
     task get_buffer_byte ();
endtask 
     task set_buffer_attr_bitvec ();
endtask 
     task get_buffer_attr_bitvec ();
endtask 
     task set_buffer_attr_int ();
endtask 
     task get_buffer_attr_int ();
endtask 
     task set_loopback_buffer_symbol ();
endtask 
     task get_loopback_buffer_symbol ();
endtask 
     task set_os_buffer_symbol ();
endtask 
     task get_os_buffer_symbol ();
endtask 
     task delete_buffer ();
endtask 
     task set_cpl_dword ();
endtask 
     task get_cpl_dword ();
endtask 
     task fill_cpl_region ();
endtask 
     task add_cpl_addr_range ();
endtask 
     task get_cpl_num_ranges ();
endtask 
     task get_cpl_addr_range ();
endtask 
     task program_cpl_addr_range ();
endtask 
     task retrieve_cpl_num_ranges ();
endtask 
     task retrieve_cpl_addr_range ();
endtask 
     task set_initial_credits_allocated ();
endtask 
     task get_initial_credits_allocated ();
endtask 
     task set_initial_credit_limit ();
endtask 
     task get_initial_credit_limit ();
endtask 
     task direct_LTSSM_L0 ();
endtask 
     task direct_LTSSM_Recovery ();
endtask 
     task direct_LTSSM_Configuration ();
endtask 
     task direct_LTSSM_L2_Wake ();
endtask 
     task direct_LTSSM_Reset_Leave ();
endtask 
     task direct_LTSSM_Loopback_Exit ();
endtask 
     task direct_LTSSM_Disabled_Exit ();
endtask 
     task direct_LTSSM_L1 ();
endtask 
     task direct_LTSSM_Polling_Compliance_Exit ();
endtask 
     task direct_LTSSM_Polling_Active ();
endtask 
     task inject_phy_error ();
endtask 
     task set_virtual_channel_enable ();
endtask 
     task get_virtual_channel_enable ();
endtask 
     task set_tc_vc_map ();
endtask 
     task get_tc_vc_map ();
endtask 
     task pipe_drive_elec_idle ();
endtask 
     task pipe_detect_rcvr ();
endtask 
     task pipe_inject_rxstatus ();
endtask 
     task pipe_drive_powerdown ();
endtask 
     task pipe_inject_reset ();
endtask 
     task pipe_transmit_beacon ();
endtask 
     task phy_invert_polarity ();
endtask 
     task set_tx_skew ();
endtask 
     task get_tx_skew ();
endtask 
     task set_initial_tx_skew ();
endtask 
     task pm_to_L1 ();
endtask 
     task pm_to_L23 ();
endtask 
     task get_internal_info ();
endtask 
     task set_physical_function_enable ();
endtask 
     task get_physical_function_enable ();
endtask 
     task initiate_function_level_reset ();
endtask 
     task is_FLR_in_progress ();
endtask 
     task set_total_virtual_functions ();
endtask 
     task get_total_virtual_functions ();
endtask 
     task set_virtual_functions_enable ();
endtask 
     task get_virtual_functions_enable ();
endtask 
     task new_memory_ptg ();
endtask 
     task enable_ptg_errors ();
endtask 
     task disable_ptg_errors ();
endtask 
     function integer executeTransaction ();
endfunction 
     task execEndProtocolTransactionMarker ();
endtask 
     local function integer executeMemoryTransaction ();
endfunction 
     local function integer setXactAttrTLPBuffer ();
endfunction 
     local function integer setPayloadMemBuffer ();
endfunction 
     task get_version ();
endtask 
     task execGetVersion ();
endtask 
     task set_config_param ();
endtask 
     task get_config_param ();
endtask 
     task set_port ();
endtask 
     task get_port ();
endtask 
     task block_stream ();
endtask 
     task sync_stream ();
endtask 
     task new_stream ();
endtask 
     task end_stream ();
endtask 
     task reset_model ();
endtask 
     task set_tg_payload ();
endtask 
     task set_tg_begin_notify_id ();
endtask 
     task set_tg_end_notify_id ();
endtask 
     task enable_tg_begin_notify ();
endtask 
     task disable_tg_begin_notify ();
endtask 
     task enable_tg_end_notify ();
endtask 
     task disable_tg_end_notify ();
endtask 
     task copy_tg ();
endtask 
     task get_tg_type ();
endtask 
     task dump_tg ();
endtask 
     task delete_tg ();
endtask 
     task clear_ptg_constraints ();
endtask 
     task set_ptg_constraints ();
endtask 
     task set_ptg_attr_relations ();
endtask 
     task new_random_payload ();
endtask 
     task new_file_payload ();
endtask 
     task get_xact_info_generator ();
endtask 
     task get_xact_info_data_handle ();
endtask 
     task start_transactions ();
endtask 
     task stop_transactions ();
endtask 
     task set_random_seed ();
endtask 
     task set_transaction_throttle_limit ();
endtask 
     task new_fifo_payload ();
endtask 
     task push_fifo_payload ();
endtask 
     task pop_fifo_payload ();
endtask 
     task peek_fifo_payload ();
endtask 
     task new_memory_payload ();
endtask 
     task set_memory_payload_pattern ();
endtask 
     task fill_memory_payload ();
endtask 
     task write_memory_payload ();
endtask 
     task read_memory_payload ();
endtask 
     task set_tg_memory_payload ();
endtask 
     task new_tsg ();
endtask 
     task add_tsg_item ();
endtask 
     task add_tsg_repeat_range ();
endtask 
     task clear_tsg_repeat_ranges ();
endtask 
     task set_tsg_attr_relations ();
endtask 
     task get_tsg_last_index ();
endtask 
     task get_tsg_item ();
endtask 
     task clear_tsg_items ();
endtask 
     task new_tcg ();
endtask 
     task add_tcg_item ();
endtask 
     task change_tcg_item_weight ();
endtask 
     task add_tcg_repeat_range ();
endtask 
     task clear_tcg_repeat_ranges ();
endtask 
     task get_tcg_last_index ();
endtask 
     task get_tcg_item ();
endtask 
     task clear_tcg_items ();
endtask 
     task add_ptg_int_range ();
endtask 
     task get_ptg_int_attr ();
endtask 
     task set_ptg_enum_weight ();
endtask 
     task get_ptg_enum_attr ();
endtask 
     task add_ptg_bitvec_range ();
endtask 
     task get_ptg_bitvec_attr ();
endtask 
     task get_ptg_indexed_int_attr ();
endtask 
 endclass 

class dw_vip_pcie_txrx_rvm_callbacks  extends vmm_xactor_callbacks ;
     virtual task post_tlp_channel_get ();
endtask 
     virtual task pre_tlp_channel_put ();
endtask 
     virtual task post_dllp_channel_get ();
endtask 
     virtual task pre_dllp_channel_put ();
endtask 
     virtual task post_os_channel_get ();
endtask 
     virtual task pre_os_channel_put ();
endtask 
     virtual task tx_tlp_trans_layer_dataflow ();
endtask 
     virtual task tx_tlp_link_layer_dataflow ();
endtask 
     virtual task tx_tlp_phy_layer_dataflow ();
endtask 
     virtual task rx_tlp_phy_layer_dataflow ();
endtask 
     virtual task rx_tlp_link_layer_dataflow ();
endtask 
     virtual task rx_tlp_trans_layer_dataflow ();
endtask 
     virtual task tx_dllp_link_layer_dataflow ();
endtask 
     virtual task tx_dllp_phy_layer_dataflow ();
endtask 
     virtual task rx_dllp_phy_layer_dataflow ();
endtask 
     virtual task rx_dllp_link_layer_dataflow ();
endtask 
     virtual task tx_os_phy_layer_dataflow ();
endtask 
     virtual task rx_os_phy_layer_dataflow ();
endtask 
     virtual task tlp_input_channel_cov ();
endtask 
     virtual task tlp_output_channel_cov ();
endtask 
     virtual task dllp_input_channel_cov ();
endtask 
     virtual task dllp_output_channel_cov ();
endtask 
     virtual task os_input_channel_cov ();
endtask 
     virtual task os_output_channel_cov ();
endtask 
     virtual task ltssm_state_transition ();
endtask 
     virtual task phy_exception_rand ();
endtask 
     virtual task tlp_exception_rand ();
endtask 
     virtual task dllp_exception_rand ();
endtask 
     virtual task os_exception_rand ();
endtask 
 endclass 

class dw_vip_pcie_txrx_rvm  extends dw_vip_gasket_rvm ;
     dw_vip_pcie_tlp_transaction_channel  m_oTlpTxInputChan ;
     dw_vip_pcie_tlp_transaction_channel  m_oTlpRxOutputChan ;
     dw_vip_pcie_tlp_transaction  m_oTlpRxOutputFactory ;
     dw_vip_pcie_tlp_tx_exception_list  m_oTlpTxExceptionListFactory ;
     dw_vip_pcie_tlp_rx_exception_list  m_oTlpRxExceptionListFactory ;
     dw_vip_pcie_dllp_transaction_channel  m_oDllpTxInputChan ;
     dw_vip_pcie_dllp_transaction_channel  m_oDllpRxOutputChan ;
     dw_vip_pcie_dllp_transaction  m_oDllpRxOutputFactory ;
     dw_vip_pcie_dllp_tx_exception_list  m_oDllpTxExceptionListFactory ;
     dw_vip_pcie_dllp_rx_exception_list  m_oDllpRxExceptionListFactory ;
     dw_vip_pcie_os_transaction_channel  m_oOSTxInputChan ;
     dw_vip_pcie_os_transaction_channel  m_oOSRxOutputChan ;
     dw_vip_pcie_os_transaction  m_oOSRxOutputFactory ;
     dw_vip_pcie_os_tx_exception_list  m_oOSTxExceptionListFactory ;
     dw_vip_pcie_os_rx_exception_list  m_oOSRxExceptionListFactory ;
     dw_vip_pcie_phy_transaction  m_oPhyFactory ;
     dw_vip_pcie_phy_exception_list  m_oPhyExceptionListFactory ;
     dw_vip_pcie_ltssm_state  m_oLtssmStateFactory ;
     integer  m_cmdToBufHandle [*] ;
     event  m_terminateModel ;
     integer  m_nObjectId ;
     event  m_evInitiatePmToL1 ;
     event  m_evInitiatePmToL23 ;
     integer  m_directedToL2 ;
     integer  m_directedToHotReset ;
     integer  m_directedToDisabled ;
     integer  m_directedToLoopback ;
     integer  m_directedToPollingCompliance ;
     integer  m_mcd_id_terminateModel ;
     integer  m_mcd_id_change_tlp_rx_process_rate ;
     integer  m_mcd_id_change_tlp_cpl_create_rate ;
     integer  m_mcd_id_get_internal_info ;
     integer  m_mcd_id_initiate_function_level_reset ;
     integer  m_mcd_id_is_flr_in_progress ;
     integer  m_mcd_id_set_total_virtual_functions ;
     integer  m_mcd_id_get_total_virtual_functions ;
     integer  m_mcd_id_set_virtual_functions_enable ;
     integer  m_mcd_id_get_virtual_functions_enable ;
     integer  m_mcd_id_pm_to_L1 ;
     integer  m_mcd_id_pm_to_L23 ;
     integer  m_mcd_id_mac_trigger_beacon ;
     integer  m_mcd_id_get_cpl_dword ;
     integer  m_mcd_id_set_cpl_dword ;
     integer  m_mcd_id_fill_cpl_region ;
     integer  m_mcd_cb_id_post_tlp_channel_get ;
     integer  m_mcd_cb_id_pre_tlp_channel_put ;
     integer  m_mcd_cb_id_post_dllp_channel_get ;
     integer  m_mcd_cb_id_pre_dllp_channel_put ;
     integer  m_mcd_cb_id_post_os_channel_get ;
     integer  m_mcd_cb_id_pre_os_channel_put ;
     integer  m_mcd_cb_id_tx_tlp_trans_layer_dataflow ;
     integer  m_mcd_cb_id_tx_tlp_link_layer_dataflow ;
     integer  m_mcd_cb_id_tx_tlp_phy_layer_dataflow ;
     integer  m_mcd_cb_id_rx_tlp_phy_layer_dataflow ;
     integer  m_mcd_cb_id_rx_tlp_link_layer_dataflow ;
     integer  m_mcd_cb_id_rx_tlp_trans_layer_dataflow ;
     integer  m_mcd_cb_id_tx_dllp_link_layer_dataflow ;
     integer  m_mcd_cb_id_tx_dllp_phy_layer_dataflow ;
     integer  m_mcd_cb_id_rx_dllp_phy_layer_dataflow ;
     integer  m_mcd_cb_id_rx_dllp_link_layer_dataflow ;
     integer  m_mcd_cb_id_tx_os_phy_layer_dataflow ;
     integer  m_mcd_cb_id_rx_os_phy_layer_dataflow ;
     integer  m_mcd_cb_id_tlp_input_channel_cov ;
     integer  m_mcd_cb_id_tlp_output_channel_cov ;
     integer  m_mcd_cb_id_dllp_input_channel_cov ;
     integer  m_mcd_cb_id_dllp_output_channel_cov ;
     integer  m_mcd_cb_id_os_input_channel_cov ;
     integer  m_mcd_cb_id_os_output_channel_cov ;
     integer  m_mcd_cb_id_ltssm_state_transition ;
     integer  m_mcd_cb_id_phy_exception_rand ;
     integer  m_mcd_cb_id_tlp_exception_rand ;
     integer  m_mcd_cb_id_dllp_exception_rand ;
     integer  m_mcd_cb_id_os_exception_rand ;
     integer  m_mcd_m_id_oTlpTxExceptionListFactory ;
     integer  m_mcd_m_id_oTlpRxExceptionListFactory ;
     integer  m_mcd_m_id_oDllpTxExceptionListFactory ;
     integer  m_mcd_m_id_oDllpRxExceptionListFactory ;
     integer  m_mcd_m_id_oOSTxExceptionListFactory ;
     integer  m_mcd_m_id_oOSRxExceptionListFactory ;
     integer  m_mcd_m_id_oPhyExceptionListFactory ;
     event  m_mcd_check_exception_lists_at_start ;
     static integer  PCIE_MSGID_TX_CMD_TLP_QUEUED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_CPL_TLP_QUEUED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_TLP_TO_LINK_LAYER_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_TLP_TO_PHY_LAYER_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_TLP_SENT_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_TLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_TLP_READY_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_TLP_POPPED_NOTIFY_ID ;
     static integer  PCIE_MSGID_XFER_COMPLETE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MISALIGNED_OFFSET_NOTIFY_ID ;
     static integer  PCIE_MSGID_MISALIGNED_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_WRONG_BUFFER_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_RDATA_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_WRITE_LENGTH_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_READ_LENGTH_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_MESSAGE_CODE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_BUFFER_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_ATTR_ID_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_MEM_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_ADDR_SPACE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_IO_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_CONFIG_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_NOT_MEM_OR_IO_SPACE_NOTIFY_ID ;
     static integer  PCIE_MSGID_END_ADDR_LT_START_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_NOT_BOOLEAN_VAL_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_RANGE_INDEX_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_VIRTUAL_CHANNEL_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_CREDIT_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_NUM_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_VC0_CREDITS_BEFORE_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_PARAM_ID_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_INITIAL_NUM_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_CFG_PARAM_AFTER_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_CFG_PARAM_INVALID_SETTING_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_CMD_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_BUFFER_NOT_DELETED_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_LCRC_INVALID_TLP_DATA_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_LCRC_ZERO_LENGTH_TLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_LCRC_INVALID_LLP_DATA_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_LCRC_ZERO_LENGTH_LLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_TX_TLP_NO_LCRC_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_TX_LLP_NO_LCRC_NOTIFY_ID ;
     static integer  PCIE_MSGID_LEGACY_CMDS_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_RESULT_BUF_FOR_CMD_HANDLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_XFER_PKT_FOR_CMD_HANDLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_TRAFFIC_CLASS_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_VC_ENABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_TC_VC_MAP_BEFORE_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_EXCESS_CPL_DATA_NOTIFY_ID ;
     static integer  PCIE_MSGID_CLK_TOLERANCE_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_TLP_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_TLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_DLLP_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_DLLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_OS_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_TLP_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_TLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_DLLP_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_DLLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_OS_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_FC_TRANSITION_STATE_NOTIFY_ID ;
     static integer  PCIE_MSGID_LL_TRANSITION_STATE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RCVD_VENDOR_TYPE_0_MSG_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CLK_TOLERANCE_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CMD_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_UNEXPECTED_NAK_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_TLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_TLP_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_TLP_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_LLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_RX_LLP_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_ACK_NAK_SEQ_NUM_NOTIFY_ID ;
     static integer  PCIE_MSGID_TOO_MANY_RETRIES_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNEXPECTED_COMPLETION_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNSUPPORTED_REQUEST_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLETER_ABORT_NOTIFY_ID ;
     static integer  PCIE_MSGID_ACCESS_OUTSIDE_ADDRESS_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_IO_REQ_WHILE_LEGACY_DISABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INSUFFICIENT_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TYPE1_ACCESS_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_REPLAY_NUMBER_ROLLOVER_OCCURRED_NOTIFY_ID ;
     static integer  PCIE_MSGID_SYS020707_LINK_RETRAIN_ENTRY_LATENCY_EXPIRED_NOTIFY_ID ;
     static integer  PCIE_MSGID_SYS020707_LINK_RETRAIN_COMPLETION_LATENCY_EXPIRED_NOTIFY_ID ;
     static integer  PCIE_MSGID_POISONED_DATA_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_INITIAL_CREDITS_ALLOCATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_INITIAL_CREDIT_LIMIT_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_CREDITS_ALLOCATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_CREDITS_RECEIVED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_CREDITS_FREED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_CREDIT_LIMIT_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_CREDITS_CONSUMED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RECEIVED_ACK_NOTIFY_ID ;
     static integer  PCIE_MSGID_RECEIVED_NAK_NOTIFY_ID ;
     static integer  PCIE_MSGID_SENDING_ACK_NOTIFY_ID ;
     static integer  PCIE_MSGID_SENDING_NAK_NOTIFY_ID ;
     static integer  PCIE_MSGID_STARTING_RETRY_NOTIFY_ID ;
     static integer  PCIE_MSGID_LOCKED_TRANS_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISCARD_TO_ACCEPT_NOT_ALLOWED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_RESPONSE_DISPOSITION_PAIR_NOTIFY_ID ;
     static integer  PCIE_MSGID_IO_ADDR_RANGE_TO_NON_EXISTENT_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_MEM_ADDR_RANGE_TO_NON_EXISTENT_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CONFIG_REQ_TO_NON_EXISTENT_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_TO_NON_EXISTENT_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_EXECUTION_TIMEOUT_STATUS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MEM_ADDR_RANGE_FUNCTION_IS_IN_FLR_NOTIFY_ID ;
     static integer  PCIE_MSGID_IO_ADDR_RANGE_FUNCTION_IS_IN_FLR_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_COMPLETION_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_IN_PROGRESS_UNEXPECTED_COMPLETION_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_RCVD_WHILE_FLR_IS_IN_PROGRESS_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_COMMAND_IGNORED_FLR_IN_PROGRESS_NOTIFY_ID ;
     static integer  PCIE_MSGID_PHYSICAL_FUNCTION_CANNOT_BE_DISABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_FUNCTION_NUM_NOTIFY_ID ;
     static integer  PCIE_MSGID_IOV_NOT_YET_SUPPORTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_VIRTUAL_IO_ADDR_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_VIRTUAL_FUNCTION_NUM_NOTIFY_ID ;
     static integer  PCIE_MSGID_SKIP_SEQ_QUEUED_NOTIFY_ID ;
     static integer  PCIE_MSGID_REORDERED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_BLOCKED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_UNBLOCKED_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_BLOCKED_INADEQUATE_FC_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TLP_BLOCKED_TAGS_UNAVAILABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_OVERRIDE_INADEQUATE_FC_CREDITS_NOTIFY_ID ;
     static integer  PCIE_MSGID_FLR_NOT_APPLICABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_FLR_CMD_UNAVAILABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DEPRECATED_PARAM_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_8B_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_10B_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DISPARITY_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_INCR_RCVR_ERROR_IN_MODIFIED_COMPLIANCE_PATTERN_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_SKIP_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_SKIP_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_ELEC_IDLE_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_ELEC_IDLE_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_FTS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_FTS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_LTSSM_TRANSITION_STATE_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_LTSSM_TRANSITION_STATE_NOTIFY_ID ;
     static integer  PCIE_MSGID_LINK_WIDTH_NEGOTIATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_INVALID_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNUSED_BITS_NOT_ZERO_IN_SETATTR_NOTIFY_ID ;
     static integer  PCIE_MSGID_MONITOR_UNEXPECTED_COMPLETION_NOTIFY_ID ;
     static integer  PCIE_MSGID_FAILED_COMPLETION_HEADER_CHECK_NOTIFY_ID ;
     static integer  PCIE_MSGID_OVERRIDING_CONFIG_PARAM_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_EIES_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_EIES_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_ILLEGAL_SEQNUM_FOR_COMPLETION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CANNOT_OPEN_LOG_NOTIFY_ID ;
     static integer  PCIE_MSGID_LOG_CMD_FAILED_NOTIFY_ID ;
     static integer  PCIE_MSGID_LOOPBACK_BUFFER_CREATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_LOOPBACK_BUFFER_WRITE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_LOOPBACK_BUFFER_READ_NOTIFY_ID ;
     static integer  PCIE_MSGID_LCRC_FAILED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_SYMBOL_POSITION_NOTIFY_ID ;
     static integer  PCIE_MSGID_FTS_TIMEOUT_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_LANE_ORDER_REVERSED_NOTIFY_ID ;
     static integer  PCIE_MSGID_LANE_REVERSAL_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_POLARITY_INVERTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_POLARITY_INVERSION_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_LANE_ID_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_PATTERN_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_PATTERN_ENDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_COMPLIANCE_PATTERN_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_CONFIG_PARAM_NOTIFY_ID ;
     static integer  PCIE_MSGID_ISSUED_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_FOUND_TLP_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RECEIVER_DETECT_IN_RESET_SEQUENCE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RECEIVER_DETECT_NOT_DONE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ILLEGAL_POWER_STATE_TRANSITION_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_POWER_STATE_TRANSITION_DURING_RECEIVER_DETECT_NOTIFY_ID ;
     static integer  PCIE_MSGID_PHY_INVERT_POLARITY_AFTER_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_DUT_MUST_INVERT_POLARITY_NOTIFY_ID ;
     static integer  PCIE_MSGID_SKEW_BUFFER_OVERFLOW_NOTIFY_ID ;
     static integer  PCIE_MSGID_SKEW_BUFFER_UNDERFLOW_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_NUM_SKP_SYMBOLS_NOTIFY_ID ;
     static integer  PCIE_MSGID_SKEW_BUFFER_MODIFIED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_SKEW_INDEX_NOTIFY_ID ;
     static integer  PCIE_MSGID_INITIAL_SKEW_INDEX_BEFORE_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_RX_DLLP_RCVD_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_AUTO_DLLP_TO_PHY_LAYER_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_USER_DLLP_TO_PHY_LAYER_NOTIFY_ID ;
     static integer  PCIE_MSGID_TX_DLLP_SENT_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNSUPPORTED_REQUEST_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_UNSUPPORTED_REQUEST_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_DEVICE_NOT_COMPLIANT_NOTIFY_ID ;
     static integer  PCIE_MSGID_ENABLE_COVERAGE_CMD_FAILED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_COMPLIANCE_ID_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_COMPLIANCE_CMD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CANNOT_OPEN_COVERAGE_DIR_NOTIFY_ID ;
     static integer  PCIE_MSGID_ENABLE_COMPLIANCE_CMD_FAILED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_TLP_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_COMPLETION_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_ERR_COR_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_ERR_NONFATAL_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_ERR_FATAL_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_TLP_MALFORMED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_TLP_MALFORMED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DEPRECATED_COMMAND_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INV_COMPLIANCE_ITEM_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_UPSTREAM_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TRACKING_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_LTSSM_INIT_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DUT_COMPLETION_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TESTBENCH_COMPLETION_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_RX_TLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_TX_TLP_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_RX_DLLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_TX_DLLP_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_TX_TLP_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISCARD_TX_TLP_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INV_COV_OBJ_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DESKEW_BUFFER_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DEPRECATED_COMPLIANCE_ITEM_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_DEASSERT_INTX_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_TC_NOT_MAPPED_TO_ENABLED_VC_NOTIFY_ID ;
     static integer  PCIE_MSGID_TC_MAPPED_TO_MULTIPLE_ENABLED_VCS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_MALFORMED_FC_DLLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_MALFORMED_FC_DLLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_FC_DLLP_DIS_VC_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_FC_DLLP_DIS_VC_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_MALFORMED_TLP_FC_IGNORE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_MALFORMED_TLP_FC_ACCOUNT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_MALFORMED_TLP_FC_IGNORE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_MALFORMED_TLP_FC_ACCOUNT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_INIT_FC_DLLP_BYPASS_FC_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_INIT_FC_DLLP_BYPASS_FC_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TXN060116_MIN_CREDIT_ADVERT_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TXN050104_CFG_SPACE_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TXN060110_FC_INIT_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_PHY022806_SKP_SET_TIMING_OFF_NOTIFY_ID ;
     static integer  PCIE_MSGID_INV_ERR_SEVERITY_NOTIFY_ID ;
     static integer  PCIE_MSGID_AUTO_GEN_COMPL_STATUS_SET_AUTO_COMPL_DISABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_AUTO_GEN_COMPLETION_NOT_SUCCESSFUL_FOR_POSTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL030103_FC_INIT1_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL030104_FC_INIT1_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL030106_FC_INIT2_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL030107_FC_INIT2_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_FUNC_SPECIFIC_NONFATAL_ERR_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_FUNC_SPECIFIC_FATAL_ERR_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_FUNC_SPECIFIC_COR_ERR_MSG_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_ON_HOLD_COMPLIANCE_ITEM_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_IMPROPER_MSG_ROUTING_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INVALID_FUNC_NUM_TO_GET_MAX_PAYLOAD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_NON_EXISTENT_FUNC_NUM_TO_GET_MAX_PAYLOAD_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL050332_NAK_TX_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL050332_ERR_MSG_TX_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL050332_TX_NAK_ACKS_INVALID_TLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DLL050332_TX_ACK_ACKS_INVALID_TLP_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_FC_INIT1_TRIPLET_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DISABLING_IOV_MODE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_INSUFFICIENT_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_RX_INSUFFICIENT_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DESKEW_FAILURE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_PHY022805_MISSING_SKIP_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TX_EIDLE_EXIT_DETECTED_BEFORE_MIN_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_BAD_GEN2_COMPATIBILITY_PARAM_ORDER_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DUT_FLR_COMPLETION_TERMINATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TESTBENCH_FLR_COMPLETION_TERMINATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TLP_RCVD_WHILE_FLR_IS_IN_PROGRESS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TLP_TX_WHILE_FLR_IS_IN_PROGRESS_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_GEN_NOT_CREATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_OUT_INT_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_OUT_BITVEC_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_ADDR_ADJUSTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_EXCL_ERR_WEIGHTS_ZERO_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_MAX_PAYLOAD_SIZE_NOT_EXCEEDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_XACT_MAX_READ_REQ_SIZE_NOT_EXCEEDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_VIRTUAL_FUNCTION_OUT_OF_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_SRIOV_NOT_APPLICABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_SRIOV_CMD_UNAVAILABLE_NOTIFY_ID ;
     static integer  PCIE_MSGID_SRIOV_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PHYSICAL_FUNCTION_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_NUM_OF_VIRTUAL_FUNCTIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_SAMPLED_INVALID_PORT_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_DESKEW_BUFFER_ACTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_DESKEW_BUFFER_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_NO_ECRC_INVALID_TLP_DATA_NOTIFY_ID ;
     static integer  PCIE_MSGID_ECRC_NOT_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_FAILED_ECRC_DATA_CHECK_NOTIFY_ID ;
     static integer  PCIE_MSGID_PASSED_ECRC_DATA_CHECK_NOTIFY_ID ;
     static integer  PCIE_MSGID_PM_CMD_NOT_DOWNSTREAM_NOTIFY_ID ;
     static integer  PCIE_MSGID_ASPM_L0S_ENTRY_NOTIFY_ID ;
     static integer  PCIE_MSGID_ASPM_L1_ENTRY_NOTIFY_ID ;
     static integer  PCIE_MSGID_PM_ENTRY_REQUIREMENTS_NOT_MET_NOTIFY_ID ;
     static integer  PCIE_MSGID_PM_NOT_ENABLED_NOTIFY_ID ;
     static integer  PCIE_MSGID_ZERO_LEN_SKIP_INVALID_NOTIFY_ID ;
     static integer  PCIE_MSGID_SYMBOL_LOCK_ACHIEVED_NOTIFY_ID ;
     static integer  PCIE_MSGID_SYMBOL_LOCK_LOST_NOTIFY_ID ;
     static integer  PCIE_MSGID_DEPRECATED_PARAM_NO_ALTERNATIVE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CHANGE_IN_RATE_BUFF_ATTR_IGNORED_NOTIFY_ID ;
     static integer  PCIE_MSGID_ELEC_IDLE_ENTRY_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_COLUMNS_PADDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_SYMBOL_OFFSET_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_OS_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_SYMBOL_NOTIFY_ID ;
     static integer  PCIE_MSGID_OS_SELECTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_OS_DETECTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_FATAL_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CANNOT_MODIFY_RX_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_DESKEW_FAILURE_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLIANCE_CHECK_RESET_CHECK_TASK_NOTIFY_ID ;
     static integer  PCIE_MSGID_INTERNAL_INFO_NOT_FOUND_NOTIFY_ID ;
     static integer  PCIE_MSGID_INTERNAL_INFO_ID1_INVALID_NOTIFY_ID ;
     static integer  PCIE_MSGID_INTERNAL_INFO_ID2_INVALID_NOTIFY_ID ;
     static integer  PCIE_MSGID_ISSUE_RESET_BEFORE_START_NOTIFY_ID ;
     static integer  PCIE_MSGID_CMD_TERMINATED_BY_RESET_NOTIFY_ID ;
     static integer  PCIE_MSGID_XFER_TERMINATED_NOTIFY_ID ;
     static integer  PCIE_MSGID_SCHEDULED_TL_PKTS_FLUSHED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_UNAVAIL_REG_TRACKING_OFF_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAPABILITY_SET_MAPPING_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CHANGING_CAP_MAP_NOT_ALLOWED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAP_BASE_ADDR_NOT_DWORD_ALIGNED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAP_BASE_ADDR_OUT_OF_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_CAPABILITY_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_EXT_CAPABILITY_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNMAPPED_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_INVALID_ARG_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_SET_CFG_PARAM_AFTER_INIT_CFG_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_ACCESS_TO_UNMAPPED_REG_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAP_STRUCT_MAPPED_TO_INVALID_FUNC_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_FUNC_NOT_PRESENT_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_MAP_CAPABILITY_BASE_ADDR_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_DETECTED_FUNCTION_PRESENCE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAPABILITY_SET_PRESENCE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CAPABILITY_MAPPINGS_NOT_DONE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_BASE_ADDR_OUT_OF_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_MINIMUM_MEMORY_ADDR_RANGE_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_OPTIONAL_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_GEN2_EXT_CAPABILITY_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_GEN2_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNMAPPED_GEN2_REGISTER_FIELD_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_VNDR_SPC_ENH_CAPAB_INCORRECT_LENGTH_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_VNDR_SPC_ENH_CAPAB_OVERFLOW_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_FUNC_CAPABILITY_NOT_PRESENT_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_VIRTUAL_FUNCTION_MINIMUM_MEMORY_ADDR_RANGE_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_UNSUPPORTED_VIRTUAL_FUNCTION_CAPABILITY_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RXSTATUS_EVENT_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RXSTATUS_EVENT_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RXDATA_COM_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RXDATA_EDB_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RECEIVER_DETECT_DONE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_RECEIVER_DETECT_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_EVENT_OVERWRITE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELASTIC_BUF_UNDERFLOW_NOT_INSERTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELASTIC_BUF_OVERFLOW_NOT_INSERTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INJECTING_RXSTATUS_ON_NON_ACTIVE_LANE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELEC_IDLE_ENTRY_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELEC_IDLE_EXIT_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_WRONG_INTERFACE_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_WRONG_INTERFACE_TYPE_FOR_ERROR_TYPE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELEC_IDLE_ENTRY_PROTOCOL_MISMATCH_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_ELEC_IDLE_EXIT_PROTOCOL_MISMATCH_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MODIFIED_COMPLIANCE_PATTERN_STARTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MODIFIED_COMPLIANCE_PATTERN_ENDED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_MODIFIED_COMPLIANCE_PATTERN_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_ATTR_INT_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_DATA_RATE_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_EIES_NOT_SUPPORTED_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_EIE_NOT_SUPPORTED_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_DUT_L1_IDLE_TIMEOUT_VIOLATION_NOTIFY_ID ;
     static integer  PCIE_MSGID_DATA_RATE_SELECTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_LTSSM_CMD_UNAVAIL_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_DATA_WIDTH_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PHY_PIPE_DATA_WIDTH_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MAC_PIPE_DATA_WIDTH_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_GEN2_CONFIG_PARAM_UNAVAIL_NOTIFY_ID ;
     static integer  PCIE_MSGID_BAR_PROGRAM_INCORRECT_NOTIFY_ID ;
     static integer  PCIE_MSGID_SET_CFG_PARAM_IGNORE_SETTING_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_LTSSM_TRANSITION_REQ_NOTIFY_ID ;
     static integer  PCIE_MSGID_COMPLETER_ID_FUNCTION_NUMBER_FIELD_IGNORED_NOTIFY_ID ;
     static integer  PCIE_MSGID_OVERLAPPING_ADDRESS_RANGE_IGNORED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INCORRECT_STRIDE_OFFSET_PROGRAMMING_NOTIFY_ID ;
     static integer  PCIE_MSGID_VIRTUAL_FUNCTION_BAR_PROGRAM_INCORRECT_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_FUNC_NOT_PHYSICAL_FUNCTION_NOTIFY_ID ;
     static integer  PCIE_MSGID_OVERLAPPING_VIRTUAL_ADDRESS_RANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_PHANTOM_FUNCTIONS_SUPPORTED_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CFG_SPACE_CMD_ARI_CAPABLE_FUNCTION_NUMBER_NOTIFY_ID ;
     static integer  PCIE_MSGID_CONFIG_REQ_TYPE1_USING_CAPTURED_BUS_NUM_NOTIFY_ID ;
     static integer  PCIE_MSGID_BAR_RO_MAP_IGNORED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INVALID_TX_TS_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_LOOPBACK_SIG_NOT_DEASSERTED_NOTIFY_ID ;
     static integer  PCIE_MSGID_DUT_NOT_IN_EIDLE_DURING_SPEED_CHANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_TESTBENCH_NOT_IN_EIDLE_DURING_SPEED_CHANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_DUT_NOT_IN_EIDLE_DURING_SPEED_CHANGE_NOTIFY_ID ;
     static integer  PCIE_MSGID_INIT_L1_ENTRY_TX_TLP_QUEUED_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_LINK_UPCONFIG_LANES_TURNED_ON_NOTIFY_ID ;
     static integer  PCIE_MSGID_INVALID_PARAM_VALUE_NOTIFY_ID ;
     static integer  PCIE_MSGID_CROSSLINK_LTSSM_INITIAL_STATE_SET_NOTIFY_ID ;
     static integer  PCIE_MSGID_CROSSLINK_DEVICE_POSITION_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_CROSSLINK_TIMER_EXPIRED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_REQUIRE_EIDLE_DURING_SPEED_CHANGE_NOTE_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_REQUIRE_EIDLE_DURING_SPEED_CHANGE_WARNING_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CROSSLINK_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_CROSSLINK_EXPECT_TS2_OS_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_LOW_POWER_STATE_ENTRY_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_LOW_POWER_STATE_EXIT_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_DATA_RATE_CHANGE_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_P2_POWER_STATE_ENTRY_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_P2_POWER_STATE_EXIT_PROTOCOL_MISMATCH_NOTIFY_ID ;
     static integer  PCIE_MSGID_PM_ENTRY_HANDSHAKE_NULLIFIED_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_UPSTREAM_REG_TRACKING_LIMITATIONS_NOTIFY_ID ;
     static integer  PCIE_MSGID_ENCODER_RUNNING_DISPARITY_CHANGED_NOTIFY_ID ;
     static integer  PCIE_MSGID_INSUFFICIENT_TIMEOUT_NOTIFY_ID ;
     static integer  PCIE_MSGID_PIPE_UNEXPECTED_POWER_STATE_DURING_RESET_NOTIFY_ID ;
     static integer  PCIE_MSGID_INCORRECT_OS_COUNT_RCVD_ERROR_NOTIFY_ID ;
     static integer  PCIE_MSGID_MON_INCORRECT_OS_COUNT_RCVD_ERROR_NOTIFY_ID ;
     task new ();
endtask 
     protected task logModelCfgData ();
endtask 
     protected function string cfgType ();
endfunction 
     function getPcieTxrx ();
endfunction 
     virtual protected function newTypedCfg ();
endfunction 
     virtual protected function integer newTypedXactHandle ();
endfunction 
     virtual protected function newTypedOutXact ();
endfunction 
     virtual protected task main_t ();
endtask 
     virtual task reset_xactor ();
endtask 
     virtual task start_xactor ();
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
     protected task post_tlp_channel_get ();
endtask 
     protected task pre_tlp_channel_put ();
endtask 
     protected task post_dllp_channel_get ();
endtask 
     protected task pre_dllp_channel_put ();
endtask 
     protected task post_os_channel_get ();
endtask 
     protected task pre_os_channel_put ();
endtask 
     virtual protected task doPostChanGet ();
endtask 
     virtual protected task doPreChanPut ();
endtask 
     virtual task tx_tlp_trans_layer_dataflow ();
endtask 
     virtual task tx_tlp_link_layer_dataflow ();
endtask 
     virtual task tx_tlp_phy_layer_dataflow ();
endtask 
     virtual task rx_tlp_phy_layer_dataflow ();
endtask 
     virtual task rx_tlp_link_layer_dataflow ();
endtask 
     virtual task rx_tlp_trans_layer_dataflow ();
endtask 
     virtual task tx_dllp_link_layer_dataflow ();
endtask 
     virtual task tx_dllp_phy_layer_dataflow ();
endtask 
     virtual task rx_dllp_phy_layer_dataflow ();
endtask 
     virtual task rx_dllp_link_layer_dataflow ();
endtask 
     virtual task tx_os_phy_layer_dataflow ();
endtask 
     virtual task rx_os_phy_layer_dataflow ();
endtask 
     virtual task ltssm_state_transition ();
endtask 
     virtual task phy_exception_rand ();
endtask 
     virtual task tlp_exception_rand ();
endtask 
     virtual task dllp_exception_rand ();
endtask 
     virtual task os_exception_rand ();
endtask 
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected function integer mapTlpTransaction ();
endfunction 
     virtual protected function integer mapDllpTransaction ();
endfunction 
     virtual protected function integer mapOSTransaction ();
endfunction 
     virtual protected task mapToTransaction ();
endtask 
     virtual protected task mapToTlpTransaction ();
endtask 
     virtual protected task mapToDllpTransaction ();
endtask 
     virtual protected task mapToOSTransaction ();
endtask 
     local function integer tlpToBuffer ();
endfunction 
     local function integer dllpToBuffer ();
endfunction 
     local function integer osToBuffer ();
endfunction 
     local function integer phyToBuffer ();
endfunction 
     local task bufferToTlp ();
endtask 
     local task bufferToDllp ();
endtask 
     local task bufferToOS ();
endtask 
     local task bufferToPhy ();
endtask 
     virtual protected task setMaxActiveChanMgr ();
endtask 
     local task watchNotifications_t ();
endtask 
     local task watchNotificationsLtssm_t ();
endtask 
     local task issue_direct_ltssm_commands ();
endtask 
     local task check_for_possible_deadlocks ();
endtask 
     local task issue_pm_to_L1_L23_commands ();
endtask 
     protected task retire_malformed_tlp ();
endtask 
     function bit calculate_crc ();
endfunction 
     function bit calculate_lcrc ();
endfunction 
     function bit calculate_ecrc ();
endfunction 
     task terminateModel ();
endtask 
     virtual protected task manageChan ();
endtask 
     task change_tlp_rx_process_rate ();
endtask 
     task change_tlp_cpl_create_rate ();
endtask 
     task get_internal_info ();
endtask 
     task initiate_function_level_reset ();
endtask 
     task is_flr_in_progress ();
endtask 
     task set_total_virtual_functions ();
endtask 
     task get_total_virtual_functions ();
endtask 
     task set_virtual_functions_enable ();
endtask 
     task get_virtual_functions_enable ();
endtask 
     task pm_to_L1 ();
endtask 
     task pm_to_L23 ();
endtask 
     task mac_trigger_beacon ();
endtask 
     task get_cpl_dword ();
endtask 
     task set_cpl_dword ();
endtask 
     task fill_cpl_region ();
endtask 
 endclass 


endpackage
