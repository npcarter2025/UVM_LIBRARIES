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

package UsbDevice_rvm;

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
     DW_VIP_USB_J,
     DW_VIP_USB_K,
     DW_VIP_USB_SE0,
     DW_VIP_USB_SE1,
     DW_VIP_USB_Z,
     DW_VIP_USB_X
} DW_VIP_USB_USBSTATE_ENUM;
typedef enum{
     DW_VIP_USB_LOW_SPEED,
     DW_VIP_USB_FULL_SPEED,
     DW_VIP_USB_HIGH_SPEED,
     DW_VIP_USB_UNDEFINED_SPEED
} DW_VIP_USB_USBSPEED_ENUM;
typedef enum{
     DW_VIP_USB_SOF_PACKET,
     DW_VIP_USB_PREAMBLE,
     DW_VIP_USB_OTHER,
     DW_VIP_USB_SPLIT_PACKET
} DW_VIP_USB_PACKET_ENUM;
typedef enum{
     DW_VIP_USB_IDLE,
     DW_VIP_USB_START_OF_PACKET
} DW_VIP_USB_STARTOFPACKETSTATE_ENUM;
typedef enum{
     DW_VIP_USB_SPLITTYPES_SSPLIT,
     DW_VIP_USB_SPLITTYPES_CSPLIT,
     DW_VIP_USB_SPLITTYPES_NO_SPLIT
} DW_VIP_USB_SPLITTYPES_ENUM;
typedef enum{
     DW_VIP_USB_ENDPOINTTYPES_CONTROL,
     DW_VIP_USB_ENDPOINTTYPES_ISO,
     DW_VIP_USB_ENDPOINTTYPES_BULK,
     DW_VIP_USB_ENDPOINTTYPES_INTERRUPT
} DW_VIP_USB_ENDPOINTTYPES_ENUM;
typedef enum{
     DW_VIP_USB_DEVICE_NORMAL_TRANSACTION,
     DW_VIP_USB_DEVICE_START_SPLIT_TRANSACTION,
     DW_VIP_USB_DEVICE_COMPLETE_SPLIT_TRANSACTION
} DW_VIP_USB_DEVICE_TRANSACTIONTYPE_ENUM;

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
typedef class dw_vip_usb_configuration ;
typedef class dw_vip_usb_device_configuration ;
typedef class dw_vip_usb_device_timing_configuration ;
typedef class dw_vip_usb_monitor_configuration ;
typedef class dw_vip_usb_monitor_timing_configuration ;
typedef class dw_vip_usb_state ;
typedef class dw_vip_usb_device_properties ;
typedef class dw_vip_usb_endpoint_properties ;
typedef class dw_vip_usb_phy ;
typedef class dw_vip_usb_phy_channel ;
typedef class dw_vip_usb_packet ;
typedef class dw_vip_usb_packet_channel ;
typedef class dw_vip_usb_transaction ;
typedef class dw_vip_usb_transaction_channel ;
typedef class dw_vip_usb_packet_snd_exception ;
typedef class dw_vip_usb_packet_snd_exception_list ;
typedef class dw_vip_usb_transaction_snd_exception ;
typedef class dw_vip_usb_transaction_snd_exception_list ;
typedef class VmtMemRandomPattern ;
typedef class VmtMem ;
typedef class DwVipUsbBuffer ;
typedef class DwVipUsbResultBuffer ;
typedef class UsbHostDeviceBitVectorArg7 ;
typedef class UsbHostDeviceBitVectorArg11 ;
typedef class DwVipUsbIdleCommand ;
typedef class DwVipUsbInjectErrorCommand ;
typedef class DwVipUsbDriveRxErrorCommand ;
typedef class DwVipUsbDriveResetCommand ;
typedef class DwVipUsbDriveUsbStateCommand ;
typedef class DwVipUsbDriveSuspendCommand ;
typedef class DwVipUsbDriveResumeCommand ;
typedef class DwVipUsbHighSpeedDisconnectCommand ;
typedef class DwVipUsbUtmiAttachCommand ;
typedef class DwVipUsbUlpiAttachCommand ;
typedef class DwVipUsbUtmiDetachCommand ;
typedef class DwVipUsbUlpiDetachCommand ;
typedef class DwVipUsbUlpiAbortLinkCommand ;
typedef class DwVipUsbUlpiRegisterResponseCommand ;
typedef class DwVipUsbTransmitTokenCommand ;
typedef class DwVipUsbTransmitLpmTokenCommand ;
typedef class DwVipUsbTransmitDataCommand ;
typedef class DwVipUsbTransmitHandshakeCommand ;
typedef class DwVipUsbTransmitSofCommand ;
typedef class DwVipUsbReceiveDataCommand ;
typedef class DwVipUsbReceiveDataExpectCommand ;
typedef class DwVipUsbReceiveHandshakeCommand ;
typedef class DwVipUsbReceiveHandshakeExpectCommand ;
typedef class DwVipUsbReceiveLpmHandshakeCommand ;
typedef class DwVipUsbReceiveLpmHandshakeExpectCommand ;
typedef class DwVipUsbInTransactionCommand ;
typedef class DwVipUsbInTransactionExpectCommand ;
typedef class DwVipUsbOutTransactionCommand ;
typedef class DwVipUsbOutTransactionExpectCommand ;
typedef class DwVipUsbSetupTransactionCommand ;
typedef class DwVipUsbSetupTransactionExpectCommand ;
typedef class DwVipUsbPingTransactionCommand ;
typedef class DwVipUsbPingTransactionExpectCommand ;
typedef class DwVipUsbExtendedTransactionCommand ;
typedef class DwVipUsbExtendedTransactionExpectCommand ;
typedef class DwVipUsbNewBufferCommand ;
typedef class DwVipUsbCopyBufferCommand ;
typedef class DwVipUsbDeleteBufferCommand ;
typedef class DwVipUsbSetPayloadDataCommand ;
typedef class DwVipUsbSetPayloadPatternCommand ;
typedef class DwVipUsbSetPayloadByteCommand ;
typedef class DwVipUsbSetBufferAttrBitvecCommand ;
typedef class DwVipUsbSetBufferAttrIntCommand ;
typedef class DwVipUsbGetResultCommand ;
typedef class DwVipUsbGetPayloadDataCommand ;
typedef class DwVipUsbGetPayloadByteCommand ;
typedef class DwVipUsbGetRawPacketDataCommand ;
typedef class DwVipUsbGetRawPacketByteCommand ;
typedef class DwVipUsbGetBufferAttrBitvecCommand ;
typedef class DwVipUsbGetBufferAttrBitvec512Command ;
typedef class DwVipUsbGetBufferAttrIntCommand ;
typedef class DwVipUsbTransmitPreambleCommand ;
typedef class DwVipUsbTransmitSplitCommand ;
typedef class DwVipUsbLsOnFsBusCommand ;
typedef class DwVipUsbPhyDriveCommand ;
typedef class DwVipUsbDriveIcvddCommand ;
typedef class DwVipUsbGetIcvddThresholdCommand ;
typedef class DwVipUsbAdpProbeCommand ;
typedef class DwVipUsbInjectError ;
typedef class DwVipUsbDriver ;
typedef class DwVipUsbBasePacket ;
typedef class DwVipUsbTokenPacket ;
typedef class DwVipUsbExtTokenPacket ;
typedef class DwVipUsbSofPacket ;
typedef class DwVipUsbDataPacket ;
typedef class DwVipUsbHandshakePacket ;
typedef class DwVipUsbRawPacket ;
typedef class DwVipUsbSplitTokenPacket ;
typedef class DwVipUsbPreambleTokenPacket ;
typedef class UsbHostDeviceBitVectorArg5 ;
typedef class DwVipUsbTransmit ;
typedef class DwVipUsbReceive ;
typedef class DwVipUsbModelConfig ;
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
typedef class DwVipUsbHostDeviceInternal ;
typedef class DwVipUsbHostFSM ;
typedef class DwVipUsbHostDevice ;
typedef class DwVipUsbDeviceAttachCommand ;
typedef class DwVipUsbDeviceDetachCommand ;
typedef class DwVipUsbDetachCableCommand ;
typedef class DwVipUsbDeviceVbusPowerDownCommand ;
typedef class DwVipUsbDeviceSendResponseCommand ;
typedef class DwVipUsbDevicePushRespFifoCommand ;
typedef class DwVipUsbDeviceClearRespFifoCommand ;
typedef class DwVipUsbDeviceResponseBuffer ;
typedef class DwVipUsbDeviceInResponseBuffer ;
typedef class DwVipUsbDeviceOutResponseBuffer ;
typedef class DwVipUsbDeviceConfig ;
typedef class DwVipUsbDeviceInternal ;
typedef class DwVipUsbDeviceFSM ;
typedef class UsbDevice ;
typedef class dw_vip_usb_device_rvm_callbacks ;
typedef class dw_vip_usb_device_rvm ;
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

class dw_vip_usb_configuration  extends dw_vip_data ;
     typedef enum{
          SERIAL=35,
          UTMI=36,
          ULPI=37
     } interface_enum;
     typedef enum{
          NONE=38,
          HSIC=39,
          ICUSB=40
     } inter_chip_interface_enum;
     typedef enum{
          SPEC_TIMER_VALUES=3,
          DEFAULT_TIMER_VALUES=4
     } timing_mode_enum;
     typedef enum{
          LS=30,
          FS=31,
          HS=32
     } speed_enum;
     typedef enum{
          UTMI_8_BIT=0,
          UTMI_16_BIT=1
     } utmi_interface_size_enum;
     typedef enum{
          ICUSB_VC10=5'b00001,
          ICUSB_VC12=5'b00010,
          ICUSB_VC15=5'b00100,
          ICUSB_VC18=5'b01000,
          ICUSB_VC30=5'b10000
     } icusb_voltage_class_enum;
     typedef enum{
          ICVDD_OFF=5'b00001,
          ICVDD_VMIN=5'b00010,
          ICVDD_VOP_LOW=5'b00100,
          ICVDD_VOP_NOM=5'b01000,
          ICVDD_VOP_HIGH=5'b10000
     } icusb_icvdd_enum;
     task new ();
endtask 
 endclass 

class dw_vip_usb_device_configuration  extends dw_vip_usb_configuration ;
     typedef enum{
          NON_OTG_HOST=24,
          SRPONLY_HOST=25,
          NON_OTG=26,
          DUAL_A_OTG=27,
          DUAL_B_OTG=28,
          SRPONLY_DEVICE=29,
          EMBEDDED_HOST=41
     } mode_enum;
     typedef enum{
          J=0,
          K=1,
          SE0=2,
          SE1=3
     } drive_state_enum;
     typedef enum{
          DATA_LINE_PULSING=33,
          VBUS_PULSING=34
     } srp_detect_enum;
     typedef enum{
          HOST,
          PERIPHERAL
     } device_function_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     interface_enum  m_enInterface ;
     utmi_interface_size_enum  m_enUTMIInterface ;
     timing_mode_enum  m_enTimingMode ;
     VmtBooleanEnum  m_enHighSpeedCapableDevice ;
     VmtBooleanEnum  m_enADPCapable ;
     VmtBooleanEnum  m_enOtgAndEHRev_20_Mode ;
     VmtBooleanEnum  m_enWaitForPeripheralSRP ;
     VmtBooleanEnum  m_enAutoReset ;
     VmtBooleanEnum  m_enAutoAttach ;
     VmtBooleanEnum  m_enLsOnFsBitrate ;
     VmtBooleanEnum  m_enUlpiSuppressRxCmd ;
     VmtBooleanEnum  m_enAutoL1Resume ;
     VmtBooleanEnum  m_enIgnoreBadBusStatesDuringResumeMode ;
     inter_chip_interface_enum  m_enInterChipInterface ;
     VmtBooleanEnum  m_enICUSBICVDDRealInterface ;
     rand mode_enum  m_enMode ;
     rand bit [6:0] m_bvDeviceAddress ;
     rand bit [6:0] m_bvHubAddress ;
     rand VmtBooleanEnum  m_enRespondAllAddressesMode ;
     rand speed_enum  m_enSpeed ;
     rand integer  m_nUlpiTimeToClkStable ;
     rand integer  m_nDirLengthAfterReset ;
     rand integer  m_nAutoAttachDelay ;
     rand integer  m_nDribbleBit ;
     rand drive_state_enum  m_envHighSpeedEOPDribbleBitVector  ;
     rand integer  m_nUlpiFSToLSNxtDelay ;
     rand VmtBooleanEnum  m_enAutoSuspend ;
     rand VmtBooleanEnum  m_enAutoResume ;
     rand VmtBooleanEnum  m_enSRPResponse ;
     rand srp_detect_enum  m_enSRPDetection ;
     rand VmtBooleanEnum  m_enSRPInitiate ;
     rand VmtBooleanEnum  m_enHNPResponse ;
     rand VmtBooleanEnum  m_enHNPInitiate ;
     rand icusb_voltage_class_enum  m_enICUSBVoltageClass ;
     rand icusb_voltage_class_enum  m_enICUSBExpectedAttachmentVoltageClass ;
     rand integer  m_nResetHighSpeedDetectionTimer ;
     rand integer  m_nResetHighSpeedDetectionFromFSTimer ;
     rand integer  m_nDriveChirpKTimer ;
     rand integer  m_nDriveChirpKFromFSTimer ;
     rand integer  m_nMinChirpTimer ;
     rand integer  m_nResponseToChirpKTimerHostMode ;
     rand integer  m_nResponseToChirpKTimerDeviceMode ;
     rand integer  m_nChirpKJWidthTimer ;
     rand integer  m_nEndOfChirpKJToEndOfResetTimerHostMode ;
     rand integer  m_nEndOfChirpKJToEndOfResetTimerDeviceMode ;
     rand integer  m_nChirpDetectToHighSpeedEnableTimer ;
     rand integer  m_nChirpKJPairsHostMode ;
     rand integer  m_nChirpKJPairsDeviceMode ;
     rand dw_vip_usb_device_timing_configuration  m_oLSTiming ;
     rand dw_vip_usb_device_timing_configuration  m_oFSTiming ;
     rand dw_vip_usb_device_timing_configuration  m_oHSTiming ;
     rand integer  m_nUlpiTxcmdPidNxtThrottle ;
     rand integer  m_nUlpiTxcmdNopidNxtThrottle ;
     rand integer  m_nUlpiTxcmdRegRNxtThrottle ;
     rand integer  m_nUlpiTxcmdRegWNxtThrottle ;
     rand integer  m_nUlpiTxcmdExtRNxtThrottle ;
     rand integer  m_nUlpiTxcmdExtWNxtThrottle ;
     rand integer  m_nUlpiExtRAddrNxtThrottle ;
     rand integer  m_nUlpiExtWAddrNxtThrottle ;
     rand integer  m_nUlpiRegWDataNxtThrottle ;
     rand integer  m_nUlpiExtWDataNxtThrottle ;
     rand integer  m_nUlpiLpEnterToClkStopDelayParam ;
     rand integer  m_nUlpiLpStpToClkStartDelayParam ;
     rand integer  m_nUlpiLpClkStartToExitDelayParam ;
     rand integer  m_nHsicConnectDriveHigh ;
     rand integer  m_nHsicConnectDriveLow ;
     rand integer  m_nHsicConnectIdle ;
     VmtBooleanEnum  m_enAcceptCorruptPackets ;
     dw_vip_usb_state  m_oCurrUsbState ;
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

class dw_vip_usb_device_timing_configuration  extends dw_vip_data ;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_usb_device_configuration  m_oParent ;
     rand integer  m_nResetDetectTimer ;
     rand integer  m_nTDCNNTimer ;
     rand integer  m_nTADPRiseTimer ;
     rand integer  m_nTADPDschgTimer ;
     rand integer  m_nTaADPPrbTimer ;
     rand integer  m_nTbADPPrbTimer ;
     rand integer  m_nTaVbusAttTimer ;
     rand integer  m_nTbADPDetachTimer ;
     rand integer  m_nTaSsendPrbTimer ;
     rand integer  m_nTbVbusAttTimer ;
     rand integer  m_nTbSsendSRPTimer ;
     rand integer  m_nResetTimer ;
     rand integer  m_nEOPTimeout ;
     rand integer  m_nInterpacketDelayDiffSource ;
     rand integer  m_nInterpacketDelaySameSource ;
     rand integer  m_nEndToEndDelay ;
     rand integer  m_nUtmiTxvalidToTxreadyDelay ;
     rand integer  m_nDriveSuspendTimer ;
     rand integer  m_nResumeDeviceTimer ;
     rand integer  m_nResumeListenTimer ;
     rand integer  m_nDriveResumeHostTimer ;
     rand integer  m_nResumeInitiateTimer ;
     rand integer  m_nWaitForDeviceWakeupTimer ;
     rand integer  m_nDeviceWakeupTimer ;
     rand integer  m_nWaitForSuspendTimer ;
     rand integer  m_nResumeDetectToRebroadcastTimer ;
     rand integer  m_nSRPTimeout ;
     rand integer  m_nTaSRPRspns ;
     rand integer  m_nSRPInitiateTimer ;
     rand integer  m_nTbSE0SRP ;
     rand integer  m_nTbDataPls ;
     rand integer  m_nTaDataPlsMin ;
     rand integer  m_nTaDataPlsMax ;
     rand integer  m_nTaVbusPlsMin ;
     rand integer  m_nTaSE0SRPMin ;
     rand integer  m_nTbSRPInit ;
     rand integer  m_nTbSRPFail ;
     rand integer  m_nTaAIdlBDis ;
     rand integer  m_nTaBDisACon ;
     rand integer  m_nTaBIdlADis ;
     rand integer  m_nTaBconSdb ;
     rand integer  m_nHNPInitiateTimer ;
     rand integer  m_nTbFSBDis ;
     rand integer  m_nTbAConBSE0 ;
     rand integer  m_nTbASE0BRst ;
     rand integer  m_nVbusSessionEndTimer ;
     rand integer  m_nVbusFastDischargeTimer ;
     rand integer  m_nTDDISTimer ;
     rand integer  m_nTDDISResetTimer ;
     rand integer  m_nWaitForDeviceL1WakeupTimer ;
     rand integer  m_nL1ResumeInitiateTimer ;
     rand integer  m_nTL1ResidencyTimer ;
     rand integer  m_nTL1TokenRetryMinTimer ;
     rand integer  m_nTL1TokenRetryMaxTimer ;
     rand integer  m_nHirdToNumClkCyclesConversionFactor ;
     rand integer  m_nTL1HubDrvResume1Timer ;
     rand integer  m_nTL1DevDrvResumeTimer ;
     rand integer  m_nTL1ExitDevRecoveryTimer ;
     rand integer  m_nTL1HubDrvResume2Timer ;
     rand integer  m_nTL1HubReflectTimer ;
     rand integer  m_nLpmHandshakeTimeout ;
     rand integer  m_nIcusbTP1Timer ;
     rand integer  m_nIcusbTH2Timer ;
     task new ();
endtask 
     virtual function integer silent_reasonable_constraint_mode ();
endfunction 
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

class dw_vip_usb_monitor_configuration  extends dw_vip_usb_configuration ;
     typedef enum{
          HOST_OR_OTG_A=0,
          DEVICE_OR_OTG_B=1
     } sie_enum;
     typedef enum{
          NO_OTG=0,
          HNP_CAPABLE=1,
          SRP_CAPABLE=2,
          DUAL_ROLE_OTG=3
     } otg_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     VmtBooleanEnum  m_enAutoDetectSpeed ;
     otg_enum  m_enOtg ;
     sie_enum  m_enSieType ;
     dw_vip_usb_device_properties  m_ovDevices [128] ;
     rand integer  m_nChirpKJMaxPairs ;
     rand integer  m_nChirpKJMinPairs ;
     rand integer  m_nMinChirpKTimer ;
     rand integer  m_nEndChirpKTimer ;
     rand integer  m_nMaxChirpKJWidthTimer ;
     rand integer  m_nMinChirpKJWidthTimer ;
     rand integer  m_nMinEndOfChirpKJToEndOfResetTimer ;
     rand integer  m_nResponseToChirpKTimer ;
     rand dw_vip_usb_monitor_timing_configuration  m_oLSTiming ;
     rand dw_vip_usb_monitor_timing_configuration  m_oFSTiming ;
     rand dw_vip_usb_monitor_timing_configuration  m_oHSTiming ;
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

class dw_vip_usb_monitor_timing_configuration  extends dw_vip_data ;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_usb_monitor_configuration  m_oParent ;
     rand integer  m_nResetDetectTimer ;
     rand integer  m_nConnectTimer ;
     rand integer  m_nDisconnectTimer ;
     rand integer  m_nMinInterpacketDelay ;
     rand integer  m_nMaxInterpacketDelay ;
     rand integer  m_nEndToEndDelay ;
     rand integer  m_nEOPTimeout ;
     rand integer  m_nSuspendTimer ;
     rand integer  m_nUTMISuspendMTimer ;
     rand integer  m_nResumeTimer ;
     rand integer  m_nTbDataPls ;
     rand integer  m_nTaSRPRspns ;
     rand integer  m_nTbSRPInit ;
     rand integer  m_nTbSE0SRP ;
     rand integer  m_nTbSRPFail ;
     rand integer  m_nTaAIdlBDis ;
     rand integer  m_nTaBDisACon ;
     rand integer  m_nTaBIdlADis ;
     rand integer  m_nTbAConBSE0 ;
     rand integer  m_nVbusSessionEndTimer ;
     rand integer  m_nVbusFastDischargeTimer ;
     rand integer  m_nResponseToSE0Timer ;
     task new ();
endtask 
     virtual function integer silent_reasonable_constraint_mode ();
endfunction 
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

class dw_vip_usb_state  extends dw_vip_data ;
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

class dw_vip_usb_device_properties  extends dw_vip_data ;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand dw_vip_usb_endpoint_properties  m_ovEndpoints [16] ;
     task new ();
endtask 
     virtual function integer silent_reasonable_constraint_mode ();
endfunction 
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

class dw_vip_usb_endpoint_properties  extends dw_vip_data ;
     typedef enum{
          CONTROL,
          BULK,
          INTERRUPT,
          ISOCHRONOUS
     } transfer_type_enum;
     typedef enum{
          BIDIRECTIONAL,
          FROM_HOST,
          TO_HOST
     } transfer_direction_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand transfer_type_enum  m_enTransferType ;
     rand transfer_direction_enum  m_enTransferDirection ;
     task new ();
endtask 
     virtual function integer silent_reasonable_constraint_mode ();
endfunction 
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

class dw_vip_usb_phy  extends dw_vip_data ;
     typedef enum{
          DRIVE_RESET,
          DRIVE_RESUME,
          DRIVE_SUSPEND,
          DRIVE_USB_STATE,
          HIGH_SPEED_DISCONNECT,
          ULPI_ATTACH,
          ULPI_DETACH,
          UTMI_ATTACH,
          UTMI_DETACH,
          ATTACH,
          ADP_PROBE,
          DETACH,
          VBUS_POWER_DOWN,
          DRIVE_RXERROR,
          PHY_DRIVE,
          DRIVE_ICVDD,
          SET_VOLTAGE_CLASS
     } phy_cmd_enum;
     typedef enum{
          J_STATE=0,
          K_STATE=1,
          SE0_STATE=2,
          SE1_STATE=3
     } drive_state_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_exception_list  m_oExceptionList ;
     rand phy_cmd_enum  m_enKind ;
     rand drive_state_enum  m_enDriveState ;
     rand integer  m_nDriveStateNumCycles ;
     rand integer  m_nDriveRxErrorLength ;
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

class dw_vip_usb_phy_channel  extends vmm_channel_class ;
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

class dw_vip_usb_packet  extends dw_vip_data ;
     typedef enum{
          TOKEN,
          DATA,
          HANDSHAKE,
          SPECIAL,
          EXT_TOKEN,
          NO_PID
     } pid_type_enum;
     typedef enum{
          OUT,
          IN,
          SOF,
          SETUP,
          EXT,
          DATA0,
          DATA1,
          DATA2,
          MDATA,
          ACK,
          NAK,
          STALL,
          NYET,
          PRE,
          ERR,
          SPLIT,
          PING,
          LPM,
          NO_HANDSHAKE,
          WAIT_FOR_TIMEOUT,
          NO_DATA,
          IDLE
     } pid_name_enum;
     typedef enum{
          SHORT_SYNC_ERR=0,
          SHORT_EOP_ERR=1,
          INVALID_EOP_ERR=2,
          BITSTUFF_ERR=3,
          PID_INVALID_ERR=4,
          PID_INVERSE_ERR=5,
          INVALID_BIT_ERR=6,
          EOP_TIMEOUT_ERR=7,
          CRC_ERR=8,
          INVALID_PACKET_SIZE_ERR=9,
          BYTE_BOUNDARY_ERR=10,
          INTERMIN_ERR=11,
          INTERMAX_ERR=12,
          ENDTOEND_ERR=13,
          RESERVED_LINK_STATE_ERR=14,
          RESERVED2=15
     } packet_error_status_bits_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_exception_list  m_oExceptionList ;
     bit [4:0] m_bvTokenCrc ;
     bit [15:0] m_bvDataCrc ;
     bit [15:0] m_bvStatus ;
     bit  m_bPreamble ;
     integer  m_nPostPreambleDelay ;
     rand pid_type_enum  m_enPidType ;
     rand pid_name_enum  m_enPidName ;
     rand bit [7:0] m_bvPid ;
     rand bit [6:0] m_bvDeviceAddr ;
     rand bit [3:0] m_bvDeviceEndpt ;
     rand integer  m_nNumDataBytes ;
     rand bit [7:0] m_bvvDataBytes ;
     rand integer  m_nIdleDelay ;
     rand bit [10:0] m_bvFrameNumber ;
     rand bit [6:0] m_bvHubAddr ;
     rand bit  m_bSC ;
     rand bit [6:0] m_bvHubPort ;
     rand bit  m_bS ;
     rand bit  m_bE ;
     rand bit [1:0] m_bvET ;
     rand bit [1:0] m_bvLpmReserved ;
     rand bit  m_bLpmBRemoteWake ;
     rand bit [3:0] m_bvLpmHird ;
     rand bit [3:0] m_bvLpmBLinkState ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual task resetDataBytes ();
endtask 
     virtual task calculateCrc5 ();
endtask 
     virtual task calculateCrc16 ();
endtask 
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

class dw_vip_usb_packet_channel  extends vmm_channel_class ;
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

class dw_vip_usb_transaction  extends dw_vip_data ;
     typedef enum{
          CONTROL,
          BULK,
          INTERRUPT,
          ISOCHRONOUS
     } endpoint_type_enum;
     typedef enum{
          IN,
          OUT,
          SETUP,
          PING,
          SOF,
          EXT
     } kind_enum;
     typedef enum{
          PKT_0_ERR=0,
          PKT_1_ERR=1,
          PKT_2_ERR=2,
          PREAMBLE_PKT_ERR=3,
          ENDTOEND_ERR=4,
          EOP_ERR=5,
          SPLIT_PKT_ERR=6,
          MISSING_PREAMBLE_ERR=7,
          EXTENDED_TOKEN_PKT_ERR=8,
          UNSUPPORTED_EXTENDED_TOKEN_PID=9,
          RESERVED5=10,
          RESERVED6=11,
          RESERVED7=12,
          RESERVED8=13,
          RESERVED9=14,
          RESERVED10=15
     } transaction_error_status_bits_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_exception_list  m_oExceptionList ;
     dw_vip_usb_packet  m_oPktFactory ;
     integer  m_nCompletedPkts ;
     bit [15:0] m_bvStatus ;
     rand kind_enum  m_enKind ;
     rand integer  m_nNumPkts ;
     rand dw_vip_usb_packet  m_ovPkts [3] ;
     rand bit [6:0] m_bvDeviceAddr ;
     rand endpoint_type_enum  m_enDeviceEndptType ;
     rand bit [3:0] m_bvDeviceEndpt ;
     rand integer  m_nInterpacketDelaySameSource ;
     rand integer  m_nInterpacketDelayDiffSource ;
     rand integer  m_nInterTransactionIdle ;
     rand bit  m_bPreamble ;
     rand integer  m_nPostPreambleDelay ;
     rand bit  m_bSplit ;
     rand dw_vip_usb_packet  m_oSplit ;
     rand dw_vip_usb_packet  m_oExtendedToken ;
     VmtBooleanEnum  m_enEnterL1Sleep ;
     task new ();
endtask 
     task pre_randomize ();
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
     virtual function bit is_valid ();
endfunction 
 endclass 

class dw_vip_usb_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_usb_packet_snd_exception  extends dw_vip_exception ;
     typedef enum{
          SYNC=0,
          PID=1,
          CRC5=2,
          CRC16=3,
          EOP=4,
          BIT_STUFF=5,
          BYTE_BOUNDARY=6,
          SHORT_SYNC=7,
          LONG_EOP=9
     } packet_error_type_enum;
     static vmm_log  m_oSharedLog ;
     dw_vip_usb_packet  m_oXact ;
     dw_vip_usb_device_configuration  m_oConfig ;
     integer  m_nSync_wt ;
     integer  m_nShortSync_wt ;
     integer  m_nPid_wt ;
     integer  m_nCrc5_wt ;
     integer  m_nCrc16_wt ;
     integer  m_nEop_wt ;
     integer  m_nBitStuff_wt ;
     integer  m_nByteBoundary_wt ;
     integer  m_nLongEop_wt ;
     rand packet_error_type_enum  m_enKind ;
     rand bit [31:0] m_bvErrorMask ;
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
     virtual task inject_error_into_xact ();
endtask 
     virtual function integer collision ();
endfunction 
 endclass 

class dw_vip_usb_packet_snd_exception_list  extends dw_vip_exception_list ;
     static vmm_log  m_oSharedLog ;
     task new ();
endtask 
     function getPacketSndException ();
endfunction 
     function getPacketSndFactory ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function allocate ();
endfunction 
 endclass 

class dw_vip_usb_transaction_snd_exception  extends dw_vip_exception ;
     typedef enum{
          INTER_PKT_DELAY_SAME_SOURCE,
          INTER_PKT_DELAY_DIFF_SOURCE,
          PACKET_0_EXCEPTION,
          PACKET_1_EXCEPTION,
          PACKET_2_EXCEPTION,
          TOKEN_PREAMBLE_PACKET_EXCEPTION,
          DATA_HS_PREAMBLE_PACKET_EXCEPTION,
          SPLIT_PACKET_EXCEPTION,
          EXT_TOKEN_PACKET_EXCEPTION,
          NO_DATA,
          NO_HANDSHAKE,
          NO_TOKEN_PREAMBLE,
          NO_DATA_PREAMBLE,
          NO_HANDSHAKE_PREAMBLE
     } transaction_error_type_enum;
     static vmm_log  m_oSharedLog ;
     dw_vip_usb_transaction  m_oXact ;
     dw_vip_usb_device_configuration  m_oConfig ;
     dw_vip_usb_packet_snd_exception  m_oPktExceptionFactory ;
     integer  m_nInterpacketDelaySameSource_wt ;
     integer  m_nInterpacketDelayDiffSource_wt ;
     integer  m_nPacket0Exception_wt ;
     integer  m_nPacket1Exception_wt ;
     integer  m_nPacket2Exception_wt ;
     integer  m_nTokenPreamblePacketException_wt ;
     integer  m_nDataHSPreamblePacketException_wt ;
     integer  m_nSplitPacketException_wt ;
     integer  m_nExtTokenPacketException_wt ;
     integer  m_nNoData_wt ;
     integer  m_nNoHandshake_wt ;
     integer  m_nNoTokenPreamble_wt ;
     integer  m_nNoDataPreamble_wt ;
     integer  m_nNoHandshakePreamble_wt ;
     rand transaction_error_type_enum  m_enKind ;
     rand integer  m_nInterpacketDelaySameSource ;
     rand integer  m_nInterpacketDelayDiffSource ;
     rand dw_vip_usb_packet_snd_exception  m_ovPacketException [3] ;
     rand dw_vip_usb_packet_snd_exception  m_oSplitException ;
     rand dw_vip_usb_packet_snd_exception  m_oExtTokenException ;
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
     virtual task inject_error_into_xact ();
endtask 
     virtual function integer collision ();
endfunction 
 endclass 

class dw_vip_usb_transaction_snd_exception_list  extends dw_vip_exception_list ;
     static vmm_log  m_oSharedLog ;
     task new ();
endtask 
     function getTransactionSndException ();
endfunction 
     function getTransactionSndFactory ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function allocate ();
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

class DwVipUsbBuffer  extends VmtModelBase ;
     bit [7:0] m_packetPid ;
     bit [7:0] m_dataPid ;
     bit [7:0] m_handshakePid ;
     bit [15:0] m_crc16 ;
     integer  m_dataPayloadSize ;
     integer  m_splitType ;
     integer  m_splitHubAddress ;
     integer  m_splitPortNumber ;
     bit [1:0] m_splitSE ;
     integer  m_splitEndpointType ;
     integer  m_rawPacketSize ;
     VmtMem  m_dataPayload ;
     VmtMem  m_rawPacket ;
     VmtModel  m_model ;
     bit  m_isochronousType ;
     bit  m_lpmBmAttributesBRemoteWakeup ;
     bit [3:0] m_lpmBmAttributesHird ;
     bit [3:0] m_lpmBmAttributesBLinkState ;
     bit [1:0] m_lpmBmAttributesReserved ;
     bit [7:0] m_extTokenSubPid ;
     task new ();
endtask 
     task setPacketPid ();
endtask 
     protected function integer checkValidPidValues ();
endfunction 
     function bit getPacketPid ();
endfunction 
     function bit getDataPid ();
endfunction 
     function bit getHandshakePid ();
endfunction 
     function bit getSubPid ();
endfunction 
     function bit getLpmBmAttributes ();
endfunction 
     task setCrc16 ();
endtask 
     task setDataPayloadSize ();
endtask 
     function integer getDataPayloadSize ();
endfunction 
     task setDataPayload ();
endtask 
     function getDataPayload ();
endfunction 
     task setRawPacketSize ();
endtask 
     function integer getRawPacketSize ();
endfunction 
     task setRawPacket ();
endtask 
     function getRawPacket ();
endfunction 
     virtual function copy ();
endfunction 
     task setPayloadData ();
endtask 
     task setPayloadPattern ();
endtask 
     task setPayloadByte ();
endtask 
     function bit getPayloadData ();
endfunction 
     function bit getPayloadByte ();
endfunction 
     function bit getRawPacketData ();
endfunction 
     function bit getRawPacketByte ();
endfunction 
     function bit getIsochronousType ();
endfunction 
     virtual task setBufferAttrBitvec ();
endtask 
     virtual task setBufferAttrInt ();
endtask 
     virtual function bit getBufferAttrBitvec ();
endfunction 
     virtual function integer getBufferAttrInt ();
endfunction 
 endclass 

class DwVipUsbResultBuffer  extends DwVipUsbBuffer ;
     bit [3:0] m_endpointAddr ;
     bit [7:0] m_tokenPid ;
     bit [4:0] m_crc5 ;
     bit [511:0] m_status ;
     bit [10:0] m_frameNumber ;
     bit [6:0] m_portNumber ;
     bit [3:0] m_SEETBits ;
     bit [4:0] m_splitCrc5 ;
     integer  m_reqBuffer ;
     integer  m_respBuffer ;
     integer  m_ssRsltBuffer ;
     bit  m_splitAttrValid ;
     bit [6:0] m_hubAddress ;
     bit  m_scBit ;
     bit [6:0] m_deviceAddress ;
     bit  m_bLsOnFsTransaction ;
     bit [7:0] m_extTokenSubPid ;
     bit [4:0] m_extTokenCrc5 ;
     bit [1:0] m_lpmReserved ;
     bit  m_lpmBRemoteWakeup ;
     bit [3:0] m_lpmHIRD ;
     bit [3:0] m_lpmBLinkState ;
     task new ();
endtask 
     task setEndpointAddr ();
endtask 
     task setTokenPid ();
endtask 
     task setCrc5 ();
endtask 
     task setReqBuffer ();
endtask 
     task setRespBuffer ();
endtask 
     task setFrameNumber ();
endtask 
     task setPortNumber ();
endtask 
     task setSEETBits ();
endtask 
     task setSplitCrc5 ();
endtask 
     task setSsRsltBuffer ();
endtask 
     task setSplitAttrValid ();
endtask 
     task setHubAddress ();
endtask 
     task setScBit ();
endtask 
     task setDeviceAddress ();
endtask 
     task setExtTokenSubPid ();
endtask 
     task setLPMReserved ();
endtask 
     task setLPMbRemoteWakeup ();
endtask 
     task setLPMHIRD ();
endtask 
     task setLPMbLinkState ();
endtask 
     task setExtTokenCrc5 ();
endtask 
     function bit getBufferAttrBitvec ();
endfunction 
     function integer getBufferAttrInt ();
endfunction 
     task setStatus ();
endtask 
     function bit getStatus ();
endfunction 
     task setUsbPort ();
endtask 
     task setLsOnFsTransaction ();
endtask 
     function bit getLsOnFsTransaction ();
endfunction 
 endclass 

class UsbHostDeviceBitVectorArg7  extends VmtArg ;
     bit [(7-1):0] m_value ;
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

class UsbHostDeviceBitVectorArg11  extends VmtArg ;
     bit [(11-1):0] m_value ;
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

class DwVipUsbIdleCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_num_cycles ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbInjectErrorCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_fieldType ;
     VmtBitArg  m_errorEnableOrDisable ;
     VmtBitVectorArg32  m_mask ;
     VmtBitVectorArg8  m_packetType ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbDriveRxErrorCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitArg  m_errorEnableOrDisable ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbDriveResetCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_resetMode ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbDriveUsbStateCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_usbState ;
     VmtIntegerArg  m_numCycles ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbDriveSuspendCommand  extends VmtCmd ;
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

class DwVipUsbDriveResumeCommand  extends VmtCmd ;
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

class DwVipUsbHighSpeedDisconnectCommand  extends VmtCmd ;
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

class DwVipUsbUtmiAttachCommand  extends VmtCmd ;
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

class DwVipUsbUlpiAttachCommand  extends VmtCmd ;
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

class DwVipUsbUtmiDetachCommand  extends VmtCmd ;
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

class DwVipUsbUlpiDetachCommand  extends VmtCmd ;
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

class DwVipUsbUlpiAbortLinkCommand  extends VmtCmd ;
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

class DwVipUsbUlpiRegisterResponseCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitVectorArg8  m_regValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbTransmitTokenCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitVectorArg8  m_tokenPid ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbTransmitLpmTokenCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitArg  m_bRemoteWakeup ;
     VmtBitVectorArg4  m_bvHird ;
     VmtBitVectorArg4  m_bvLinkState ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbTransmitDataCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbTransmitHandshakeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitVectorArg8  m_handshakePid ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbTransmitSofCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg11  m_frameNumber ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbReceiveDataCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_resultBufferHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbReceiveDataExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbReceiveHandshakeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_resultBufferHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbReceiveHandshakeExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbReceiveLpmHandshakeCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_enterL1Sleep ;
     VmtIntegerArg  m_resultBufferHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbReceiveLpmHandshakeExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_enterL1Sleep ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbInTransactionCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbInTransactionExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbOutTransactionCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbOutTransactionExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbSetupTransactionCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbSetupTransactionExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbPingTransactionCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbPingTransactionExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbExtendedTransactionCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbExtendedTransactionExpectCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_deviceAddr ;
     VmtBitVectorArg4  m_deviceEndpt ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_copyBufferHandle ;
     VmtIntegerArg  m_cmdHandle ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer storeResult ();
endfunction 
     function integer getDescribed ();
endfunction 
     function getData ();
endfunction 
     task setData ();
endtask 
 endclass 

class DwVipUsbNewBufferCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_bufferType ;
     VmtIntegerArg  m_bufferHandle ;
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
     function integer getData ();
endfunction 
 endclass 

class DwVipUsbCopyBufferCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_origBufferHandle ;
     VmtIntegerArg  m_newBufferHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
     function integer getData ();
endfunction 
 endclass 

class DwVipUsbDeleteBufferCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_bufferHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbSetPayloadDataCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_bufferIdx ;
     VmtIntegerArg  m_numValidBytes ;
     VmtBitVectorArg512  m_data ;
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

class DwVipUsbSetPayloadPatternCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_pattern ;
     VmtBitVectorArg32  m_initVal ;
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

class DwVipUsbSetPayloadByteCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_bufferIdx ;
     VmtBitVectorArg8  m_byteData ;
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

class DwVipUsbSetBufferAttrBitvecCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_attrName ;
     VmtBitVectorArg32  m_data ;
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

class DwVipUsbSetBufferAttrIntCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_attrName ;
     VmtIntegerArg  m_data ;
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

class DwVipUsbGetResultCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_cmdHandle ;
     VmtIntegerArg  m_resultBufferHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer getResultBufferHandle ();
endfunction 
 endclass 

class DwVipUsbGetPayloadDataCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_resultBufferHandle ;
     VmtIntegerArg  m_bufferIdx ;
     VmtIntegerArg  m_numValidBytes ;
     VmtBitVectorArg512  m_data ;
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
     function integer getNumValidBytes ();
endfunction 
     function bit getData ();
endfunction 
 endclass 

class DwVipUsbGetPayloadByteCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_resultBufferHandle ;
     VmtIntegerArg  m_bufferIdx ;
     VmtBitVectorArg8  m_byteData ;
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
     function bit getData ();
endfunction 
 endclass 

class DwVipUsbGetRawPacketDataCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_resultBufferHandle ;
     VmtIntegerArg  m_bufferIdx ;
     VmtIntegerArg  m_numValidBytes ;
     VmtBitVectorArg512  m_data ;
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
     function integer getNumValidBytes ();
endfunction 
     function bit getData ();
endfunction 
 endclass 

class DwVipUsbGetRawPacketByteCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_resultBufferHandle ;
     VmtIntegerArg  m_bufferIdx ;
     VmtBitVectorArg8  m_byteData ;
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
     function bit getData ();
endfunction 
 endclass 

class DwVipUsbGetBufferAttrBitvecCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_resultBufferHandle ;
     VmtIntegerArg  m_attrName ;
     VmtBitVectorArg32  m_value ;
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
     function bit getValue ();
endfunction 
 endclass 

class DwVipUsbGetBufferAttrBitvec512Command  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_resultBufferHandle ;
     VmtIntegerArg  m_attrName ;
     VmtBitVectorArg512  m_value ;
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
     function bit getValue ();
endfunction 
 endclass 

class DwVipUsbGetBufferAttrIntCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_resultBufferHandle ;
     VmtIntegerArg  m_attrName ;
     VmtIntegerArg  m_value ;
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
     function integer getValue ();
endfunction 
 endclass 

class DwVipUsbTransmitPreambleCommand  extends VmtCmd ;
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

class DwVipUsbTransmitSplitCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     UsbHostDeviceBitVectorArg7  m_hubAddr ;
     VmtBitArg  m_startCompleteSplit ;
     UsbHostDeviceBitVectorArg7  m_port ;
     VmtBitArg  m_speed ;
     VmtBitArg  m_endU ;
     VmtBitVectorArg2  m_endpointType ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbLsOnFsBusCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitArg  m_enabled ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbPhyDriveCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtBitArg  m_enabled ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbDriveIcvddCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_icVddValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbGetIcvddThresholdCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
     function integer getValue ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbAdpProbeCommand  extends VmtCmd ;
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

class DwVipUsbInjectError  ;
     bit [7:0] m_errorEnableForPacket [10] ;
     bit [31:0] m_errorMask [10] ;
     task new ();
endtask 
     task setErrorField ();
endtask 
     function bit getErrorFieldEnable ();
endfunction 
     function bit getMaskField ();
endfunction 
 endclass 

class DwVipUsbDriver  extends VmtModule ;
     bit  m_vmtLog_tx_dp ;
     VmtSPDrive  m_vmtSPDrive_tx_dp ;
     bit  m_vmtLog_tx_dm ;
     VmtSPDrive  m_vmtSPDrive_tx_dm ;
     bit  m_vmtLog_pullup_dp ;
     VmtSPDrive  m_vmtSPDrive_pullup_dp ;
     bit  m_vmtLog_pullup_dm ;
     VmtSPDrive  m_vmtSPDrive_pullup_dm ;
     bit  m_vmtLog_pulldown_dp ;
     VmtSPDrive  m_vmtSPDrive_pulldown_dp ;
     bit  m_vmtLog_pulldown_dm ;
     VmtSPDrive  m_vmtSPDrive_pulldown_dm ;
     bit  m_vmtLog_gdrive_chirpk ;
     VmtSPDrive  m_vmtSPDrive_gdrive_chirpk ;
     bit  m_vmtLog_gdrive_se0 ;
     VmtSPDrive  m_vmtSPDrive_gdrive_se0 ;
     bit  m_vmtLog_avalid ;
     VmtSPDrive  m_vmtSPDrive_avalid ;
     bit  m_vmtLog_bvalid ;
     VmtSPDrive  m_vmtSPDrive_bvalid ;
     bit  m_vmtLog_vbusvalid ;
     VmtSPDrive  m_vmtSPDrive_vbusvalid ;
     bit  m_vmtLog_sessend ;
     VmtSPDrive  m_vmtSPDrive_sessend ;
     bit  m_vmtLog_iddig ;
     VmtSPDrive  m_vmtSPDrive_iddig ;
     bit  m_vmtLog_hostdisconnect ;
     VmtSPDrive  m_vmtSPDrive_hostdisconnect ;
     bit [(2-1):0] m_vmtLog_linestate ;
     VmtSPDrive  m_vmtSPDrive_linestate ;
     bit  m_vmtLog_txready ;
     VmtSPDrive  m_vmtSPDrive_txready ;
     bit [(16-1):0] m_vmtLog_dataout ;
     VmtSPDrive  m_vmtSPDrive_dataout ;
     bit  m_vmtLog_rxvalid ;
     VmtSPDrive  m_vmtSPDrive_rxvalid ;
     bit  m_vmtLog_rxvalidh ;
     VmtSPDrive  m_vmtSPDrive_rxvalidh ;
     bit  m_vmtLog_rxactive ;
     VmtSPDrive  m_vmtSPDrive_rxactive ;
     bit  m_vmtLog_rxerror ;
     VmtSPDrive  m_vmtSPDrive_rxerror ;
     bit [(8-1):0] m_vmtLog_data ;
     VmtSPDrive  m_vmtSPDrive_data ;
     bit  m_vmtLog_dir ;
     VmtSPDrive  m_vmtSPDrive_dir ;
     bit  m_vmtLog_nxt ;
     VmtSPDrive  m_vmtSPDrive_nxt ;
     bit  m_vmtLog_vstatus ;
     VmtSPDrive  m_vmtSPDrive_vstatus ;
     DW_VIP_USB_USBSPEED_ENUM  m_busSpeed ;
     bit [7:0] m_regIdValue ;
     event  m_registerResponse ;
     bit  m_stpDetected ;
     bit  m_phyAborted ;
     task new ();
endtask 
     virtual task waitFor ();
endtask 
     virtual function bit readSignal ();
endfunction 
     virtual task writeSignal ();
endtask 
     virtual task setSpeed ();
endtask 
     virtual task utmiDriveUsb ();
endtask 
     virtual task utmiDriveUsbState ();
endtask 
     virtual function void utmiSampleLineState ();
endfunction 
 endclass 

class DwVipUsbBasePacket  ;
     bit [7:0] m_packetPid ;
     task new ();
endtask 
     function bit getPid ();
endfunction 
     function string packetName ();
endfunction 
 endclass 

class DwVipUsbTokenPacket  extends DwVipUsbBasePacket ;
     bit [6:0] m_deviceAddr ;
     bit [3:0] m_endpointAddr ;
     bit [4:0] m_crc5 ;
     task new ();
endtask 
     task setDeviceAddr ();
endtask 
     task setEndpointAddr ();
endtask 
     task setCrc5 ();
endtask 
     function bit getDeviceAddr ();
endfunction 
     function bit getEndpointAddr ();
endfunction 
     function bit getCrc5 ();
endfunction 
     function bit calculateCrc5 ();
endfunction 
 endclass 

class DwVipUsbExtTokenPacket  extends DwVipUsbBasePacket ;
     bit [10:0] m_bmAttributes ;
     bit [4:0] m_crc5 ;
     task new ();
endtask 
     task setBmAttributes ();
endtask 
     task setCrc5 ();
endtask 
     function bit getBmAttributes ();
endfunction 
     function bit getCrc5 ();
endfunction 
     function bit calculateCrc5 ();
endfunction 
     function string extPacketName ();
endfunction 
 endclass 

class DwVipUsbSofPacket  extends DwVipUsbBasePacket ;
     bit [10:0] m_frameNumber ;
     bit [4:0] m_crc5 ;
     task new ();
endtask 
     task setFrameNumber ();
endtask 
     task setCrc5 ();
endtask 
     function bit getFrameNumber ();
endfunction 
     function bit getCrc5 ();
endfunction 
     function bit calculateCrc5 ();
endfunction 
 endclass 

class DwVipUsbDataPacket  extends DwVipUsbBasePacket ;
     integer  m_dataPayloadSize ;
     bit [7:0] m_dataPayload  ;
     bit [15:0] m_crc16 ;
     VmtMem  m_dataPayloadBuffer ;
     VmtModel  m_model ;
     task new ();
endtask 
     task setDataPayloadSize ();
endtask 
     task setDataPayload ();
endtask 
     task writeDataPayload ();
endtask 
     task setCrc16 ();
endtask 
     function integer getDataPayloadSize ();
endfunction 
     function getDataPayload ();
endfunction 
     function bit getCrc16 ();
endfunction 
     function bit calculateCrc16 ();
endfunction 
 endclass 

class DwVipUsbHandshakePacket  extends DwVipUsbBasePacket ;
     task new ();
endtask 
 endclass 

class DwVipUsbRawPacket  ;
     integer  m_rawPacketSize ;
     bit [7:0] m_rawPacketData  ;
     VmtMem  m_rawPacketBuffer ;
     VmtModel  m_model ;
     task new ();
endtask 
     task setRawPacketSize ();
endtask 
     function integer getRawPacketSize ();
endfunction 
     function getRawPacketData ();
endfunction 
     task setRawPacketData ();
endtask 
 endclass 

class DwVipUsbSplitTokenPacket  extends DwVipUsbBasePacket ;
     bit [6:0] m_hubAddr ;
     bit  m_SCBit ;
     bit [6:0] m_portNumber ;
     bit  m_SBit ;
     bit  m_EUBit ;
     bit [1:0] m_ETBit ;
     bit [4:0] m_crc5 ;
     task new ();
endtask 
     task setHubAddr ();
endtask 
     task setScBit ();
endtask 
     task setPortNumber ();
endtask 
     task setSEEtBits ();
endtask 
     task setCrc5 ();
endtask 
     function bit getHubAddr ();
endfunction 
     function bit getScBit ();
endfunction 
     function bit getPortNumber ();
endfunction 
     function bit getSEEtBits ();
endfunction 
     function bit getCrc5 ();
endfunction 
     function bit calculateCrc5 ();
endfunction 
 endclass 

class DwVipUsbPreambleTokenPacket  extends DwVipUsbBasePacket ;
     task new ();
endtask 
 endclass 

class UsbHostDeviceBitVectorArg5  extends VmtArg ;
     bit [(5-1):0] m_value ;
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

class DwVipUsbTransmit  extends VmtModule ;
     bit  m_vmtLog_tx_dp ;
     VmtSPDrive  m_vmtSPDrive_tx_dp ;
     bit  m_vmtLog_tx_dm ;
     VmtSPDrive  m_vmtSPDrive_tx_dm ;
     bit [(16-1):0] m_vmtLog_dataout ;
     VmtSPDrive  m_vmtSPDrive_dataout ;
     bit  m_vmtLog_rxvalid ;
     VmtSPDrive  m_vmtSPDrive_rxvalid ;
     bit  m_vmtLog_rxvalidh ;
     VmtSPDrive  m_vmtSPDrive_rxvalidh ;
     bit  m_vmtLog_rxactive ;
     VmtSPDrive  m_vmtSPDrive_rxactive ;
     bit  m_vmtLog_rxerror ;
     VmtSPDrive  m_vmtSPDrive_rxerror ;
     bit [(2-1):0] m_vmtLog_linestate ;
     VmtSPDrive  m_vmtSPDrive_linestate ;
     bit [(8-1):0] m_vmtLog_data ;
     VmtSPDrive  m_vmtSPDrive_data ;
     bit  m_vmtLog_dir ;
     VmtSPDrive  m_vmtSPDrive_dir ;
     bit  m_vmtLog_nxt ;
     VmtSPDrive  m_vmtSPDrive_nxt ;
     bit  m_transmitPacket [*] ;
     integer  m_packetbitSize ;
     DwVipUsbTokenPacket  m_tokenPacket ;
     DwVipUsbExtTokenPacket  m_extTokenPacket ;
     DwVipUsbSofPacket  m_sofPacket ;
     DwVipUsbDataPacket  m_dataPacket ;
     DwVipUsbHandshakePacket  m_handshakePacket ;
     DwVipUsbSplitTokenPacket  m_splitPacket ;
     DwVipUsbInjectError  m_errorInject ;
     DW_VIP_USB_PACKET_ENUM  m_packetType ;
     bit [7:0] m_packetPid ;
     bit  m_rxactiveReg ;
     DwVipUsbBasePacket  m_basePacket ;
     DwVipUsbHostDeviceInternal  m_model ;
     DwVipUsbDriver  m_driver ;
     DwVipUsbModelConfig  m_modelConfig ;
     DW_VIP_USB_USBSPEED_ENUM  m_busSpeed ;
     integer  m_utmiDataWidth ;
     integer  m_syncBits ;
     integer  m_modifiedDueToDetachCable ;
     reg [31:0] m_nRxActiveDeassertionCycle ;
     bit  m_bPreviousStrobe ;
     integer  m_bStateHasBeenDriven ;
     DW_VIP_USB_USBSTATE_ENUM  m_enPreviousStateDrive ;
     event  m_TransmitPacketDone ;
     task new ();
endtask 
     task constructTokenPacket ();
endtask 
     task constructExtTokenPacket ();
endtask 
     task constructSplitPacket ();
endtask 
     task constructHandshakePacket ();
endtask 
     task constructDataPacket ();
endtask 
     task constructSofPacket ();
endtask 
     task transmitPacket ();
endtask 
     task transmitKeepAlive ();
endtask 
     task driveUsb ();
endtask 
     task driveUsbState ();
endtask 
     task driveSerialUsbState ();
endtask 
     task driveSerialHSICUsbState ();
endtask 
     task setSpeed ();
endtask 
     local task insertSync ();
endtask 
     local task notifyAboutEndOfTransmission ();
endtask 
     local task transmitOnBus ();
endtask 
     task utmiSetWidth ();
endtask 
     local task utmiTransmitPacket ();
endtask 
     local task utmiDriveData ();
endtask 
     local task utmiInsertSync ();
endtask 
     task cleanupOnDetachCmd ();
endtask 
 endclass 

class DwVipUsbReceive  extends VmtModule ;
     bit  m_vmtLog_txready ;
     VmtSPDrive  m_vmtSPDrive_txready ;
     bit [(2-1):0] m_vmtLog_linestate ;
     VmtSPDrive  m_vmtSPDrive_linestate ;
     bit [(8-1):0] m_vmtLog_data ;
     VmtSPDrive  m_vmtSPDrive_data ;
     bit  m_vmtLog_stp ;
     VmtSPDrive  m_vmtSPDrive_stp ;
     bit  m_vmtLog_databus8_4 ;
     VmtSPDrive  m_vmtSPDrive_databus8_4 ;
     bit  m_packet [*] ;
     bit  m_rawPacketData [*] ;
     integer  m_stuffedBitCount ;
     integer  m_resultBufferHandle ;
     bit [31:0] m_status ;
     bit [7:0] m_packetPid ;
     bit [7:0] m_previousPacketPid ;
     DwVipUsbSplitTokenPacket  m_splitTokenPacket ;
     DwVipUsbPreambleTokenPacket  m_preambleTokenPacket ;
     DwVipUsbTokenPacket  m_tokenPacket ;
     DwVipUsbExtTokenPacket  m_extTokenPacket ;
     DwVipUsbSofPacket  m_sofPacket ;
     DwVipUsbDataPacket  m_dataPacket ;
     DwVipUsbHandshakePacket  m_handshakePacket ;
     DwVipUsbRawPacket  m_rawPacket ;
     integer  m_packetBit ;
     integer  m_rawPacketDataBit ;
     DwVipUsbBasePacket  m_basePacket ;
     DW_VIP_USB_USBSTATE_ENUM  m_previousState ;
     DwVipUsbHostDeviceInternal  m_model ;
     DwVipUsbDriver  m_driver ;
     DwVipUsbModelConfig  m_modelConfig ;
     DW_VIP_USB_USBSPEED_ENUM  m_speed ;
     integer  m_utmiDataWidth ;
     integer  m_modifiedDueToDetachCable ;
     bit  m_rcvdCorruptPkt ;
     event  m_startWaitForEOP ;
     event  m_startOfPacketDetected ;
     task new ();
endtask 
     function void sampleUsbState ();
endfunction 
     function void sampleSerialUsbState ();
endfunction 
     function void sampleSerialHSICUsbState ();
endfunction 
     local function bit waitForSync ();
endfunction 
     local task waitForEop ();
endtask 
     local task withoutNrziDecode ();
endtask 
     local task nrziDecode ();
endtask 
     local task checkForInterpacketDelay ();
endtask 
     local function bit checkForXInPacket ();
endfunction 
     local function bit checkForXInPid ();
endfunction 
     local function bit checkForXInPidInverse ();
endfunction 
     local function bit checkAndStripStuffedBit ();
endfunction 
     local function bit compareCrc5 ();
endfunction 
     local function bit compareCrc16 ();
endfunction 
     local function bit validateSplitTokenPacket ();
endfunction 
     local function bit validatePreambleTokenPacket ();
endfunction 
     local function bit validateTokenPacket ();
endfunction 
     local function bit validateExtTokenPacket ();
endfunction 
     local function bit validateSofPacket ();
endfunction 
     local function bit validateDataPacket ();
endfunction 
     local function bit validateHandshakePacket ();
endfunction 
     local function integer packetLength ();
endfunction 
     local function integer alignPacket ();
endfunction 
     local function integer alignTokenOrDataPacket ();
endfunction 
     local function integer alignSplitTokenPacket ();
endfunction 
     local function integer alignPreambleTokenPacket ();
endfunction 
     local function bit decodePacket ();
endfunction 
     local function bit checkValidPid ();
endfunction 
     local function bit checkPidInverse ();
endfunction 
     local function bit detectStartOfPacket ();
endfunction 
     local task storeRawPacket ();
endtask 
     function bit receivePacket ();
endfunction 
     task setStatus ();
endtask 
     function bit getStatus ();
endfunction 
     task setSpeed ();
endtask 
     function getPacketHandle ();
endfunction 
     function getRawPacketHandle ();
endfunction 
     function bit getPacketPid ();
endfunction 
     task utmiSetWidth ();
endtask 
     local function bit utmiDetectStartOfPacket ();
endfunction 
     local task utmiWaitForEop ();
endtask 
     local task ulpiWaitForEop ();
endtask 
     function bit rcvdCorruptPkt ();
endfunction 
     task cleanupOnDetachCmd ();
endtask 
 endclass 

class DwVipUsbModelConfig  ;
     integer  m_modelInterfaceParam ;
     integer  m_timingModeParam ;
     integer  m_TDCNNTimerParam ;
     integer  m_suspendTimerParam ;
     integer  m_autoResetParam ;
     integer  m_waitForSuspendTimerParam ;
     integer  m_deviceWakeUpTimerParam ;
     integer  m_resumeTimerParam ;
     integer  m_resetTimerParam ;
     integer  m_resetHighSpeedDetectionTimerParam ;
     integer  m_minChirpTimerParam ;
     integer  m_responseToChirpKTimerParam ;
     integer  m_chirpKJWidthParam ;
     integer  m_endOfChirpKJToEndOfResetTimerParam ;
     integer  m_chirpKJPairsParam ;
     integer  m_interPacketDelaySameSourceParam ;
     integer  m_interPacketDelayDiffSourceParam ;
     integer  m_endToEndDelayParam ;
     integer  m_eopTimeoutParam ;
     integer  m_autoResumeParam ;
     integer  m_autoSuspendParam ;
     integer  m_autoConfigAfterResetParam ;
     integer  m_dribbleBitParam ;
     integer  m_HSEOPDribbleBitVectorParam [20] ;
     integer  m_lowSpeedDeviceAddressParam [*] ;
     integer  m_highSpeedCapableDeviceParam ;
     integer  m_modeParam ;
     integer  m_saveResultsOnReadExpectParam ;
     integer  m_waitForDeviceWakeUpTimerParam ;
     integer  m_taWaitBconTimeoutParam ;
     integer  m_srpTimeoutParam ;
     integer  m_tbDataPlsParam ;
     integer  m_srpDetectionParam ;
     integer  m_taSrpRspnsParam ;
     integer  m_srpResponseParam ;
     integer  m_sessEndTimerParam ;
     integer  m_vbusFastDischargeTimerParam ;
     integer  m_tbSrpInitParam ;
     integer  m_taAidlBdisTimeoutParam ;
     integer  m_hnpResponseParam ;
     integer  m_taBdisAconParam ;
     integer  m_taBidlAdisParam ;
     integer  m_tAdpDschgTimerParam ;
     integer  m_tAdpRiseTimerParam ;
     integer  m_taAdpPrbTimerParam ;
     integer  m_tbAdpPrbTimerParam ;
     integer  m_tbAdpDetachTimerParam ;
     integer  m_taSsendPrbTimerParam ;
     integer  m_tbVbusAttTimerParam ;
     integer  m_taVbusAttTimerParam ;
     integer  m_taBconSdbParam ;
     integer  m_tbAconBse0Param ;
     integer  m_speedParam ;
     DW_VIP_USB_USBSPEED_ENUM  m_speed ;
     integer  m_deviceDisconnectionTimerParam ;
     integer  m_TDDISResetTimerParam ;
     integer  m_resetDetectTimerParam ;
     integer  m_waitForResetCmdTimer ;
     integer  m_dirLengthAfterResetParam ;
     integer  m_ulpiTimeToClkStableParam ;
     integer  m_detachCableTimerParam ;
     integer  m_detachCableRxerrorTimerParam ;
     integer  m_autoAttachParam ;
     integer  m_autoAttachDelayParam ;
     integer  m_ulpiFsToLsNxtDelayParam ;
     integer  m_utmiTxValidTxReadyDelayParam ;
     integer  m_testModeParam ;
     integer  m_testModeHostdiscToggleParam ;
     integer  m_ulpiTxcmdPidNxtThrottle ;
     integer  m_ulpiTxcmdNopidNxtThrottle ;
     integer  m_ulpiTxcmdRegRNxtThrottle ;
     integer  m_ulpiTxcmdRegWNxtThrottle ;
     integer  m_ulpiTxcmdExtRNxtThrottle ;
     integer  m_ulpiTxcmdExtWNxtThrottle ;
     integer  m_ulpiExtRAddrNxtThrottle ;
     integer  m_ulpiExtWAddrNxtThrottle ;
     integer  m_ulpiRegWDataNxtThrottle ;
     integer  m_ulpiExtWDataNxtThrottle ;
     integer  m_upliLpEnterToClkStopDelayParam ;
     integer  m_upliLpStpToClkStartDelayParam ;
     integer  m_upliLpClkStartToExitDelayParam ;
     integer  m_respondAllAddressesModeParam ;
     integer  m_ulpiSuppressRxCmdParam ;
     integer  m_taDataPlsMinParam ;
     integer  m_taDataPlsMaxParam ;
     integer  m_taSe0SrpMinParam ;
     integer  m_taVbusPlsMinParam ;
     integer  m_postPreambleDelayParam ;
     integer  m_automaticLsOnFsParam ;
     integer  m_modelInterChipInterfaceParam ;
     integer  m_disableHSICParam ;
     integer  m_hsicConnectIdleParam ;
     integer  m_hsicConnectDriveHighParam ;
     integer  m_hsicConnectDriveLowParam ;
     integer  m_autoL1ResumeParam ;
     integer  m_waitForDeviceL1WakeupTimerParam ;
     integer  m_L1ResumeInitiateTimerParam ;
     integer  m_TL1ResidencyTimerParam ;
     integer  m_TL1TokenRetryMinTimerParam ;
     integer  m_TL1TokenRetryMaxTimerParam ;
     integer  m_hirdToNumClkCyclesConversionFactorParam ;
     integer  m_TL1HubDrvResume1TimerParam ;
     integer  m_TL1DevDrvResumeTimerParam ;
     integer  m_TL1ExitDevRecoveryTimerParam ;
     integer  m_TL1HubDrvResume2TimerParam ;
     integer  m_TL1HubReflectTimerParam ;
     integer  m_LpmHirdInBitsReadonlyParam ;
     integer  m_LpmHandshakeTimeoutParam ;
     integer  m_icusbVoltageClassParam ;
     integer  m_icusbTp1TimerParam ;
     integer  m_icusbTh2TimerParam ;
     integer  m_icusbExpectedVoltageClassParam ;
     integer  m_icusbRealInterfaceParam ;
     integer  m_acceptCorruptPacketsParam ;
     integer  m_otgRev20ModeParam ;
     integer  m_waitForPeripheralSrpParam ;
     integer  m_adpCapabilityParam ;
     integer  m_utmiDataWidth ;
     event  m_utmiWidthEstablished ;
     bit  m_utmi8BitTimingValuesLoaded ;
     integer  m_retainUserTimerValuesParam ;
     bit  m_retainUserValues [200] ;
     task new ();
endtask 
     task setHostTimers ();
endtask 
     local task setLpmTimers ();
endtask 
     task setSpeed ();
endtask 
     task utmiSetWidth ();
endtask 
     local task setResetTimers ();
endtask 
     local task updateResetDetectTimer ();
endtask 
     function integer getNumberOfClocksPerByte ();
endfunction 
     virtual task setDeviceTimers ();
endtask 
     function integer isHSIC ();
endfunction 
     function integer isSerialHSIC ();
endfunction 
     function integer isUtmiHSIC ();
endfunction 
     function integer isICUSB ();
endfunction 
     function string convertICUSBVoltageClassToString ();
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

class DwVipUsbHostDeviceInternal  extends VmtModel ;
     typedef enum{
          DW_VIP_USBHOST_CONNECT_STATE,
          DW_VIP_USBHOST_DRIVE_RESET_STATE,
          DW_VIP_USBHOST_AWAKE_STATE,
          DW_VIP_USBHOST_SUSPEND_STATE,
          DW_VIP_USBHOST_RESUME_STATE,
          DW_VIP_USBHOST_SRP_STATE,
          DW_VIP_USBHOST_HNP_STATE,
          DW_VIP_USBDEVICE_RESET_RESPONSE_STATE,
          DW_VIP_USBDEVICE_AWAKE_STATE,
          DW_VIP_USBDEVICE_SUSPEND_STATE,
          DW_VIP_USBDEVICE_RESUME_STATE,
          DW_VIP_USBDEVICE_L1SLEEP_STATE,
          DW_VIP_USBHOST_TEST_MODE_STATE,
          DW_VIP_USBHOST_L1SLEEP_STATE,
          DW_VIP_USBHOST_L1RESUME_STATE
     } host_fsm_state_enum;
     static integer  USB_MSGID_H_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_USB_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_H_HIGH_SPEED_DEVICE_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_INJECTING_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_PID_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_DEVICE_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_B_DEVICE_SE0_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DATALINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_B_DEVICE_DISCONNECT_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_TOKEN_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_PID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_SUSPEND_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_ARG_NOTIFY_ID ;
     static integer  USB_MSGID_UNKNOWN_PARAMID_SET_CONFIG_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_HIGH_SPEED_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CMD_IN_DEVICEMODE_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_PING_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_CMD_HANDLE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_PARAM_HIGH_SPEED_CAPABLE_NOTIFY_ID ;
     static integer  USB_MSGID_MIN_INTER_PKT_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_INTER_PKT_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_SHORT_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_SHORT_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_LONG_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DEVICE_WAKEUP_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DRIVE_RESUME_CMD_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_DATA_PAYLOAD_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_DATA_PAYLOAD_SIZE_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MIN_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MAX_CHIRP_K_DEVICE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_PID_ARG_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MIN_CHIRP_K_DEVICE_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_RESET_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_FULL_SPEED_AFTER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_OVERALL_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_LENGTH_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_DATA_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_HANDSHAKE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_SUSPEND_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_INITIATED_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_FOR_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_CHIRP_KJ_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_CRC5_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_CRC16_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DEVICE_INITIATED_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_FULL_SPEED_REVERSION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESET_SIGNALING_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_SPLIT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_PREAMBLE_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_DATALINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_VBUS_POWER_OFF_NOTIFY_ID ;
     static integer  USB_MSGID_H_SESS_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DATA_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DATA_PULSING_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_VBUS_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_RESPONSE_NOTIFY_ID ;
     static integer  USB_MSGID_HIGH_SPEED_AFTER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_H_A_DEVICE_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_H_HNP_RESPONSE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_REVERT_TO_FS_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_ROLE_CHANGE_TO_HOST_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_ROLE_CHANGE_TO_PERIPH_NOTIFY_ID ;
     static integer  USB_MSGID_H_FS_REVERSION_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_D_A_DEVICE_DETACHED_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DRIBBLE_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_DRIBBLE_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_IN_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_OUT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SETUP_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PING_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_IN_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_OUT_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_SETUP_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_PING_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_BYTE_BOUNDARY_NOT_ALLIGNED_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_HANDSHAKE_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_DATA_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PING_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_NYET_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_SETUP_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_IN_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_DATA_PID_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_PREAMBLE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PKT_DATA_PHASE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_CRC16_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_INVERSE_PID_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_USB_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_CRC5_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PID_NOTIFY_ID ;
     static integer  USB_MSGID_END_TO_END_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SOF_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PKT_HANDSHAKE_PHASE_NOTIFY_ID ;
     static integer  USB_MSGID_PID_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_CRC_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SPLIT_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PREAMBLE_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SPLIT_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PREAMBLE_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_PID_INVERSE_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_VALID_RESET_LOW_FULL_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_ERR_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_NO_IDLE_STATE_AFTER_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_IDLE_STATE_BEFORE_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_TIMER_PARAMS_STABLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_INVALID_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_RESET_LOW_FULL_COMPLETED_WAITING_FOR_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_RESET_LOW_FULL_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_PREMATURE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_HIGH_SPEED_XCVR_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_HIGH_SPEED_TERM_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_PHY_SUSPENDED_NOTIFY_ID ;
     static integer  USB_MSGID_WRONG_MODE_CMD_CALL_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_XCVRSELECT_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TERMSELECT_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_OPMODE_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TXVALID_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DATAIN_CHIRPK_NOTIFY_ID ;
     static integer  USB_MSGID_H_CHIRP_K_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_D_HIGH_SPEED_DETECTION_TIMER_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_DATAIN_CHIRPKJ_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_DETACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATABUS16_8_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_TRANSCEIVER_RESET_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_CHANGE_UTMI_DATABUS_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_WAIT_TRANSCEIVER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_FS_LS_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_TERMSELECT_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_OPMODE_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATABUS16_8_SAMPLED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ULPI_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_ULPI_DETACH_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGISTER_RESPONSE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGREAD_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGWRITE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_TRANSCEIVER_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_ARRAY_INDEX_TOO_LARGE_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_SUSPEND_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_WAITING_FOR_SUSPEND_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_TO_REVERT_TO_HOST_NOTIFY_ID ;
     static integer  USB_MSGID_TA_BIDL_ADIS_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_EXIT_HNP_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGWRITE_READONLY_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_INVALID_REG_ADDR_NOTIFY_ID ;
     static integer  USB_MSGID_AUTO_SUSPEND_IS_DISABLED_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_DURING_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_HANDSHAKE_DURING_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DATA_DURING_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_SPEED_FOR_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_START_SPLIT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_COMPLETE_SPLIT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_MIN_LINK_DECISION_TIME_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_LINK_DECISION_TIME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_KEEP_ALIVE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_STP_VAL_AT_START_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_STP_BEFORE_CLK_STABLE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_WAIT_FOR_STP_DEASSERT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_XCVR_RESET_NEXT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_INITIATED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ABORT_LINK_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ABORT_LINK_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_RCVD_TX_CMD_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_END_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_TXCMD_PID_INVALID_OPMODE_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_J_SUPPRESSED_FOR_DETACH_CABLE_NOTIFY_ID ;
     static integer  USB_MSGID_FSLS_DETACH_CABLE_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_PACKET_SUPPRESSED_FOR_DETACH_CABLE_NOTIFY_ID ;
     static integer  USB_MSGID_DETACH_CABLE_NO_SUPPORT_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_SECOND_CHANGE_NOTIFY_ID ;
     static integer  USB_MGSID_TEST_MODE_BUS_SPEED_WRONG_NOTIFY_ID ;
     static integer  USB_MGSID_TEST_MODE_BUS_NOT_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_READY_FOR_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_VALID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PAYLOAD_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PAYLOAD_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_OPMODE_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_WRONG_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_WAIT_FOR_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHECK_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_IS_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_HS_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_READY_FOR_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_TOGGLE_HOSTDISC_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_MALFORMED_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_WAIT_FOR_FS_REVERSION_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_FS_REVERSION_OCCURED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ENTERING_LOW_POWER_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_EXITING_LOW_POWER_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_STOP_PHY_OUT_CLK_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_START_PHY_OUT_CLK_NOTIFY_ID ;
     static integer  USB_MSGID_H_ATTACH_WAIT_FOR_TERMSELECT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_ENDING_NO_SE0_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_NOT_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_NOT_FS_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_STATUS_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_XCVRSELECT_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_PACKET_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_PACKET_RECEIVE_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_IDLE_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_TIMER_TOO_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_INVALID_SOF_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_INVALID_PREAMBLE_NOTIFY_ID ;
     static integer  USB_MSGID_COMMAND_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  USB_MSGID_CONFIGURATION_OVERRIDDEN_NOTIFY_ID ;
     static integer  USB_MSGID_CONFIGURATION_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  USB_MSGID_INTERNAL_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_IN_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_IN_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_OUT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_OUT_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_SETUP_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_SETUP_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_PING_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_PING_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_START_OF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_END_OF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_DATA_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_HANDSHAKE_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_SOF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESET_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_DETECTED_END_TO_END_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_HIGH_SPEED_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_RESET_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_SPLIT_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGREAD_REQUEST_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_PREAMBLE_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_START_SPLIT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_COMPLETE_SPLIT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_INJECT_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_TIMERS_SET_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_SRP_ORDER_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VBUS_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VBUS_PULSING_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_VBUS_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_SESS_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_CHARGE_VBUS_ASSERTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DISCHARGE_VBUS_NOTIFY_ID ;
     static integer  USB_MSGID_H_DISCHARGE_VBUS_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_CHARGE_DISCHARGE_VBUS_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_XCVR_SELECT_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_DP_PULL_DOWN_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_SRP_INITIATION_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_SERIAL_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_STP_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_DATA_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  USB_MSGID_H_ATTACH_WAIT_FOR_OPMODE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_UNEXPECTED_DP_PULL_DOWN_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_TIMERS_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_ERROR_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_WARNING_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_RETAIN_USER_VALUES_NOTIFY_ID ;
     static integer  USB_MSGID_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SHORT_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_VBUS_PULSING_NOT_SUPPORTED_FOR_OTG_REV20_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PHY_ABORTED_BY_LINK_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_TRANSACTION_ABORTED_NOTIFY_ID ;
     static integer  USB_MSGID_TL1TOKENRETRY_MIN_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TL1TOKENRETRY_MAX_TIMER_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1SLEEP_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_TL1RESIDENCY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_RESUME_DETECTED_BEFORE_TL1RESIDENCY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_L1RESUME_CONDITIONS_NOT_MET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_FULL_SPEED_TRANSITION_BEFORE_TL1TOKENRETRY_MIN_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_L1_NOT_FULL_SPEED_AT_TL1RESIDENCY_END_NOTIFY_ID ;
     static integer  USB_MSGID_L1SLEEP_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1SLEEP_ENTRY_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_INITIATED_L1RESUME_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DEVICE_INITIATED_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DEVICE_INITIATED_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_EXTENDED_TOKEN_LPM_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_EXTENDED_TOKEN_LPM_PKT_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_EXT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_DETECTED_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_H_FULL_SPEED_TRANSITION_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_EXT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_EXT_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_UNSUPPORTED_SUB_PID_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_ILLEGAL_SUB_PID_NOTIFY_ID ;
     static integer  USB_MSGID_EXT_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_EXT_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_L1_REMOTE_WAKE_ILLEGAL_TIMER_CONFIGURATION_PROVIDED_NOTIFY_ID ;
     static integer  USB_MSGID_TL1EXITDEVRECOVERY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_K_DRIVE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_CONNECT_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_HSIC_CONNECT_LONG_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_CONNECT_IS_ONE_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_HSIC_ATTACH_BEGIN_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_RESET_START_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_END_OF_RESUME_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_PHY_DRIVE_INVALID_USE_NOTIFY_ID ;
     static integer  USB_MSGID_PHY_DRIVE_STATUS_NOTIFY_ID ;
     static integer  USB_MSGID_UNSUPPORTED_IN_SERIAL_HSIC_USE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_RESUME_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_DETECTED_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_HSIC_CONNECT_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_HSIC_EXTRA_BITS_NOTIFY_ID ;
     static integer  USB_MSGID_D_WAIT_FOR_TL1TOKENRETRY_MIN_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_D_L1SLEEP_ENTRY_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_DRIVE_RESUME_CMD_NOTIFY_ID ;
     static integer  USB_MSGID_SUBPID_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_SUBPID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_LPM_HANDSHAKE_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_ICUSB_CHANGE_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_EXPECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_BAD_VC_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_UNEXPECTED_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_ICUSB_COMMAND_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_TH2_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_ICVDD_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_START_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_SUCCESSFUL_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_NOT_SUCCESSFUL_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_ABORTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_REMOTE_ADP_PROBE_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_REMOTE_ADP_PROBE_NOT_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ADP_PRB_NOT_DETECTED_AFTER_SESSION_END_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_CYCLE_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_SENSING_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_DSCHG_TIMER_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_HOST_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESUME_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_J_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_INCONSISTENT_CONFIGURATION_OF_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_H_CHIRPK_NOT_COMPLETED_NOTIFY_ID ;
     DwVipUsbIdleCommand  idleCommand ;
     bit  m_receiveStatus ;
     DwVipUsbInjectError  m_injectError ;
     DwVipUsbTransmit  m_usbTransmit ;
     DwVipUsbReceive  m_usbReceive ;
     DwVipUsbModelConfig  m_modelConfig ;
     DW_VIP_USB_USBSPEED_ENUM  m_speed ;
     DwVipUsbDriver  m_driver ;
     integer  m_resultBufferHandle [*] ;
     integer  m_minInterPacketDelay ;
     integer  m_maxInterPacketDelay ;
     integer  m_minLinkDecisionTime ;
     integer  m_maxLinkDecisionTime ;
     event  m_awakeState ;
     event  m_resetState ;
     event  m_hnpOrSrpState ;
     integer  m_cableAttachStatus ;
     integer  m_attachFSConditionsMet ;
     bit  m_hostInitiatedResume ;
     bit  m_attachStatus ;
     bit  m_adpProbeTriggered ;
     bit  m_resetStarted ;
     bit  m_icusbResetStarted ;
     bit  m_cmdPresent ;
     bit  m_highSpeedDeviceDisconnect ;
     bit  m_vbusDropStatus ;
     bit  m_resetStatus ;
     bit  m_resumeStatus ;
     bit  m_resumeStarted ;
     bit  m_utmiAttach ;
     bit  m_utmiAutoAttach ;
     event  m_autoAttachOn ;
     event  m_autoAttachOff ;
     event  m_utmiTransceiverResetAutoAttach ;
     host_fsm_state_enum  m_fsmCurrState ;
     host_fsm_state_enum  m_fsmPrevState ;
     bit  m_deviceAttached ;
     event  m_attachDone ;
     event  m_detachCheck ;
     event  m_hostState ;
     event  m_deviceState ;
     event  m_suspendState ;
     event  m_suspendCondition ;
     event  m_busActivity ;
     event  m_deviceWakeupResumeDetect ;
     event  ev_resetDeviceFSM ;
     event  ev_resetHostFSM ;
     event  m_hnpResponse ;
     event  m_hostInSrpOrConnectSate ;
     integer  m_utmiDataWidth ;
     integer  m_utmiTmpDataWidth ;
     integer  m_utmiTransceiverResetDone ;
     integer  m_utmiTransceiverResetDoneAgain ;
     integer  m_utmiTransceiverResetDoneMsg ;
     integer  m_detachCablePending ;
     bit  m_bIsL1ResumeCapable ;
     event  m_evL1ResumeCompleted ;
     event  m_killIcusbConnectCheck ;
     integer  m_pureHost ;
     integer  m_lsOnFsBus ;
     integer  m_enterL1Sleep ;
     integer  m_phyDrive ;
     event  m_usbStartHasExecuted ;
     integer  m_bufferHandle ;
     DwVipUsbBuffer  m_usbBuffer [*] ;
     DwVipUsbBuffer  m_resultBuffer [*] ;
     DwVipUsbBasePacket  m_receivedPacket ;
     DwVipUsbTokenPacket  m_tokenPacket ;
     DwVipUsbDataPacket  m_dataPacket ;
     DwVipUsbHandshakePacket  m_handshakePacket ;
     DwVipUsbSofPacket  m_sofPacket ;
     DwVipUsbRawPacket  m_rawPacket ;
     integer  m_driveIcvddCycle ;
     bit  m_waitForTokenPkt ;
     bit  m_firstPacketReception ;
     integer  m_interPacketDelayTimer ;
     integer  m_interPacketDelayTimerExpected ;
     integer  m_interPacketDelayHsicOffset ;
     integer  m_linkDecisionTimeTimer ;
     integer  m_linkDecisionTimeTimerExpected ;
     event  m_hsLinkDecisionTimeTrigger ;
     event  m_interPacketDelay ;
     event  m_interPacketDelayDone ;
     bit  m_resumeFailStatus ;
     bit  m_adpProbeSuccessful ;
     integer  m_tAdpPrbTimer ;
     integer  m_lsOnFsDisableInterPktChecks ;
     function string getSuiteName ();
endfunction 
     function integer addBuffer ();
endfunction 
     task new ();
endtask 
     task setSpeed ();
endtask 
     task commandComplete ();
endtask 
     task execIdle ();
endtask 
     task execInjectError ();
endtask 
     task execDriveReset ();
endtask 
     task execDriveUsbState ();
endtask 
     task execDriveSuspend ();
endtask 
     task execDriveResume ();
endtask 
     task execHighSpeedDisconnect ();
endtask 
     task execTransmitToken ();
endtask 
     task execTransmitLpmToken ();
endtask 
     task execTransmitSplit ();
endtask 
     task execTransmitData ();
endtask 
     task execTransmitHandshake ();
endtask 
     task execTransmitSof ();
endtask 
     task execReceiveData ();
endtask 
     task execReceiveDataExpect ();
endtask 
     task execReceiveHandshake ();
endtask 
     task execReceiveHandshakeExpect ();
endtask 
     task execReceiveLpmHandshake ();
endtask 
     task execReceiveLpmHandshakeExpect ();
endtask 
     task execInTransaction ();
endtask 
     task execInTransactionExpect ();
endtask 
     task execOutTransaction ();
endtask 
     task execOutTransactionExpect ();
endtask 
     task execSetupTransaction ();
endtask 
     task execSetupTransactionExpect ();
endtask 
     task execPingTransaction ();
endtask 
     task execPingTransactionExpect ();
endtask 
     task execExtendedTransaction ();
endtask 
     task execExtendedTransactionExpect ();
endtask 
     virtual task execNewBuffer ();
endtask 
     virtual task execCopyBuffer ();
endtask 
     task execDeleteBuffer ();
endtask 
     virtual task execSetPayloadData ();
endtask 
     virtual task execSetPayloadPattern ();
endtask 
     virtual task execSetPayloadByte ();
endtask 
     virtual task execSetBufferAttrBitvec ();
endtask 
     virtual task execSetBufferAttrInt ();
endtask 
     function integer execGetResult ();
endfunction 
     virtual task execGetPayloadData ();
endtask 
     task execGetPayloadByte ();
endtask 
     virtual task execGetRawPacketData ();
endtask 
     task execGetRawPacketByte ();
endtask 
     virtual task execGetBufferAttrBitvec ();
endtask 
     virtual task execGetBufferAttrBitvec512 ();
endtask 
     virtual task execGetBufferAttrInt ();
endtask 
     task executeReset ();
endtask 
     task executeSerialReset ();
endtask 
     task executeSerialHSICReset ();
endtask 
     task executeResume ();
endtask 
     task utmiAutoAttach ();
endtask 
     task utmiExecuteReset ();
endtask 
     local function bit utmiPreSignalingCheckDuringReset ();
endfunction 
     local function bit utmiCheckFullSpeedTerminations ();
endfunction 
     task utmiExecuteResume ();
endtask 
     local task storeDataPacket ();
endtask 
     local task storeRawPacket ();
endtask 
     protected task waitForSE0toJ ();
endtask 
     protected task waitForRxActiveLow ();
endtask 
     local task loadLinkDecisionTimers ();
endtask 
     virtual task loadDerivedLinkDecisionTimers ();
endtask 
     local task loadInterPacketTimers ();
endtask 
     local function bit receiveData ();
endfunction 
     local task receiveHandshake ();
endtask 
     protected task countInterpacketDelay ();
endtask 
     protected task countLinkDecisionTime ();
endtask 
     protected task comparePacket ();
endtask 
     protected task transmitPreamble ();
endtask 
     protected function bit enableTransmitPreamble ();
endfunction 
     protected task executeOutSetupTransaction ();
endtask 
     protected task executeInTransaction ();
endtask 
     protected task executePingTransaction ();
endtask 
     protected task executeExtendedTransaction ();
endtask 
     protected task utmiSetWidth ();
endtask 
     protected task utmiTransceiverResetMonitor ();
endtask 
     local function bit checkValidArgs ();
endfunction 
     local task checkValidState ();
endtask 
     local task saveResultsOnReadExpect ();
endtask 
     task execTransmitPreamble ();
endtask 
     function integer copyReqBuffer ();
endfunction 
     task execUtmiAttach ();
endtask 
     task execUtmiDetach ();
endtask 
     task execUlpiAttach ();
endtask 
     task execUlpiDetach ();
endtask 
     task execUlpiAbortLink ();
endtask 
     task execDriveRxError ();
endtask 
     task execUlpiRegisterResponse ();
endtask 
     task hasUsbStartExecuted ();
endtask 
     function integer getDetachCablePending ();
endfunction 
     task execLsOnFsBus ();
endtask 
     task resetLsOnFsBusState ();
endtask 
     task execPhyDrive ();
endtask 
     task resetPhyDrive ();
endtask 
     task execDriveIcVdd ();
endtask 
     task execGetIcvddThreshold ();
endtask 
     task utmiHSICExecuteReset ();
endtask 
     function integer areHSICResetStartConditionsMet ();
endfunction 
     function integer areHSICResetEndConditionsMet ();
endfunction 
     task utmiHSICExecuteResume ();
endtask 
     function integer areHSICEndOfResumeConditionsMet ();
endfunction 
     task utmiHSICPhyDrive ();
endtask 
     task execAdpProbe ();
endtask 
 endclass 

class DwVipUsbHostFSM  extends DwVipUsbHostDeviceInternal ;
     typedef enum{
          DW_VIP_USB_INT_POWER_OFF,
          DW_VIP_USB_INT_SESS_END,
          DW_VIP_USB_INT_DATALINE_PULSING,
          DW_VIP_USB_INT_VBUS_PULSING,
          DW_VIP_USB_INT_SRP_RESPONSE,
          DW_VIP_USB_INT_SRP_NO_RESPONSE
     } host_srp_state_enum;
     typedef enum{
          DW_VIP_USB_INT_HNP_RESPONSE,
          DW_VIP_USB_INT_END_HNP_RESPONSE,
          DW_VIP_USB_INT_WAIT_FOR_B_DEVICE_RESET
     } host_hnp_state_enum;
     typedef enum{
          DW_VIP_USB_LPM_ST_L1TOKENRETRY_MIN,
          DW_VIP_USB_LPM_ST_L1RESIDENCY,
          DW_VIP_USB_LPM_ST_L1HUBREFLECT,
          DW_VIP_USB_LPM_ST_L1DEVDRVRESUME,
          DW_VIP_USB_LPM_ST_L1HUBDRVRESUME1,
          DW_VIP_USB_LPM_ST_L1HUBDRVRESUME2,
          DW_VIP_USB_LPM_ST_L1_EOR_LS_BT_0_1,
          DW_VIP_USB_LPM_ST_L1_EOR_LS_BT_2,
          DW_VIP_USB_LPM_ST_L1EXITDEVRECOVERY,
          DW_VIP_USB_LPM_ST_L1_TRAFFIC_CAPABLE
     } lpm_l1_state_enum;
     integer  m_autoResetTimer ;
     integer  m_suspendTimer ;
     integer  m_deviceWakeUpTimeout ;
     integer  m_expTDCNNTimer ;
     integer  m_expTDCNNTimerLS ;
     integer  m_expTDCNNTimerFS ;
     bit  m_hnpReversed ;
     bit  m_xcvrselectCheck ;
     integer  m_resetDetachTimer ;
     integer  m_taWaitBconTimeout ;
     integer  m_taAidlBdisTimeout ;
     bit  m_FsReverted ;
     integer  m_srpTimeout ;
     integer  m_waitForSuspendTimer ;
     bit  m_srpStatus ;
     bit  m_resetResponseStatus ;
     bit  m_hnpFailStatus ;
     integer  m_deviceWakeupTimer ;
     event  m_deviceStateMachineActive ;
     event  m_hostStateMachineActive ;
     bit  m_vbusDischrg ;
     bit  m_sessEndReached ;
     integer  m_tbVbusPlsCounter ;
     integer  m_tbDataPlsCounter ;
     integer  m_fastDischargeTimerCounter ;
     integer  m_sessEndTimerCounter ;
     integer  m_taSrpRspnsCount ;
     host_srp_state_enum  m_srpPrevState ;
     host_srp_state_enum  m_srpCurrState ;
     host_hnp_state_enum  m_hnpPrevState ;
     host_hnp_state_enum  m_hnpCurrState ;
     integer  m_taBdisAconCount ;
     integer  m_taBidlAdisCount ;
     integer  m_tbAconBse0Count ;
     integer  m_srpRequirementMeet ;
     integer  m_waitForPeripheralSrp ;
     integer  m_adpSessEnd ;
     integer  m_waitForSessionEndProbe ;
     integer  m_taSsendPrbTimer ;
     bit  m_srp_action ;
     bit  m_DataLinePulsingendFlag ;
     bit  m_DataLinePulsingendGlitchFlag ;
     bit  m_invalidDataLinePulsingFlag ;
     bit  m_DataLinePulsingmaxFlag ;
     bit  m_VbusPulsingmaxFlag ;
     bit  m_DischargeVbusmsgFlag ;
     bit  m_DischargeVbuserrFlag ;
     bit  m_chargeVbuserrFlag ;
     bit  m_DischargeVbusFlag ;
     bit  m_XcvrSelectFlag ;
     bit  m_DppulldownFlag ;
     bit  m_SrpErrorFlag ;
     integer  m_SrpSe0Count ;
     bit  m_SrpSe0MsgFlag ;
     bit  m_vbuspulsingend_flag ;
     bit  m_srp_data_timeout ;
     bit  m_srp_vbus_timeout ;
     bit  m_srp_resp_flag ;
     bit  m_srp_data_resp_flag ;
     integer  m_taVbusPlsCounter ;
     bit  m_vbusPulsingNotSupportedMsgIssued ;
     bit  m_rcvdValidDataLinePulsingFlag ;
     integer  m_resetBitTimer ;
     DW_VIP_USB_USBSTATE_ENUM  m_previousUsbState ;
     DW_VIP_USB_USBSPEED_ENUM  m_deviceWorkingSpeed ;
     integer  m_suspendBitTimer ;
     integer  m_chirpIndex ;
     integer  m_resetTimeout ;
     bit  m_resetFail ;
     integer  m_detachCommand ;
     VmtMem  m_respFifoQueue ;
     integer  m_resetIdleBeforeChirpJKTimer ;
     integer  m_resetSe0StateTimer ;
     bit  m_detectedSE0 ;
     integer  m_chirpkjPairs ;
     integer  m_se0StateTimer ;
     integer  m_hsicDisabledPowerOn ;
     integer  m_hsicEnabledPowerOn ;
     integer  m_hsicConnected ;
     integer  m_hsicConnectCountDHigh ;
     integer  m_hsicConnectCountDLow ;
     integer  m_hsicConnectInvalidCnt ;
     integer  m_taBidlAdisTimer ;
     integer  suspendDetected ;
     bit  m_resetSignalingDetected ;
     integer  m_hsicRemoteWakeupInProgress ;
     bit  m_resumeDetectStatus ;
     bit  m_deviceInitiatedResumeEnd ;
     string  m_resumeFailureReason ;
     string  m_resumeFailureHint ;
     integer  m_resumeInitiateTimer ;
     event  m_hostStateDone ;
     integer  m_sentWaitForSuspendTimerMsg ;
     integer  m_sentSuspendPendingMsg ;
     bit  m_bHnpDriveToJ ;
     bit  m_bHnpDriveToSE0 ;
     bit  m_bSuspendDrivenJ ;
     integer  m_taBconSdbCount ;
     bit  m_startTaBconSdbCount ;
     integer  m_TDDISResetTimer ;
     integer  m_waitForDeviceL1WakeupTimer ;
     integer  m_L1ResumeInitiateTimer ;
     integer  m_TL1TokenRetryMinToEndOfResidencyTimer ;
     integer  m_TL1TokenRetryMinTimer ;
     integer  m_TL1TokenRetryMaxTimer ;
     integer  m_TL1HubDrvResumeTimer ;
     integer  m_TL1HubReflectToDevDrvResumeTimer ;
     integer  m_TL1HubReflectTimer ;
     integer  m_TL1DevDrvResumeTimer ;
     integer  m_TEorDurationTimer ;
     integer  m_TL1TokenRetryMinTimerSnapshot ;
     integer  m_TL1ResidencyTimerSnapshot ;
     integer  m_TL1HubReflectTimerSnapshot ;
     integer  m_TL1DevDrvResumeTimerSnapshot ;
     integer  m_TL1HubDrvResumeTimerSnapshot ;
     integer  m_TL1TokenRetryMinToEndOfResidencyTimerSnapshot ;
     lpm_l1_state_enum  m_enLpmL1CurrSt ;
     lpm_l1_state_enum  m_enLpmL1NextSt ;
     DW_VIP_USB_USBSTATE_ENUM  m_enPrevLinestate ;
     bit  m_bIsL1StateInitialCondition ;
     bit  m_bIsFullSpeedTransitionDetected ;
     bit  m_bIsTL1ResidencyTimerElapsed ;
     bit  m_bDevEnterL1Sleep ;
     bit  m_bIsResumeRcvdTillExpectedDuration ;
     bit  m_bIsKDetectedAtEndOfDevDrvResume ;
     event  m_evDetachCmdIssued ;
     task SrpResponse ();
endtask 
     task SrpAction ();
endtask 
     task new ();
endtask 
     function bit deviceConnected ();
endfunction 
     protected function bit hostHnpDetected ();
endfunction 
     protected function bit hostHnpExit ();
endfunction 
     protected function bit highSpeedDeviceConnected ();
endfunction 
     protected task checkForDisconnection ();
endtask 
     protected function bit resetComplete ();
endfunction 
     protected function bit resumeDetect ();
endfunction 
     protected function bit resumeDone ();
endfunction 
     protected function bit resetCommand ();
endfunction 
     local function bit autoResetStatus ();
endfunction 
     local function bit waitForSesendProbeTime ();
endfunction 
     protected task initialiseTimers ();
endtask 
     protected task utmiInitialiseTimers ();
endtask 
     protected function bit resumeDetected ();
endfunction 
     local function bit resumeInitiate ();
endfunction 
     local function bit resumeInitiated ();
endfunction 
     protected function bit l1resumeInitiate ();
endfunction 
     local task startBusInactivityTimer ();
endtask 
     local task endOfResumeSignaling ();
endtask 
     protected function bit resumeComplete ();
endfunction 
     protected function bit resumeFail ();
endfunction 
     local task initialiseAsHost ();
endtask 
     protected function bit busSuspended ();
endfunction 
     local function bit srpEnabled ();
endfunction 
     local function bit srpDetected ();
endfunction 
     local function bit srpTimeout ();
endfunction 
     local function bit cmdPresent ();
endfunction 
     local function bit taWaitBconTimeout ();
endfunction 
     local function bit taAidlBdisTimeout ();
endfunction 
     local function bit hnpEnabled ();
endfunction 
     local function bit aBusResume ();
endfunction 
     local function bit aBusDrop ();
endfunction 
     local function bit bDeviceConnect ();
endfunction 
     local function bit hnpFail ();
endfunction 
     protected function bit busL1Entry ();
endfunction 
     function bit deviceL1Entry ();
endfunction 
     protected function bit resetDone ();
endfunction 
     protected function bit resetDetect ();
endfunction 
     protected function bit resetDetectSerial ();
endfunction 
     protected function bit resetDetectSerialHsic ();
endfunction 
     protected function bit resetTimeout ();
endfunction 
     protected function bit taBidlAdisTimerExpired ();
endfunction 
     protected function bit suspendDetect ();
endfunction 
     protected function bit detachReq ();
endfunction 
     protected function bit testModeReq ();
endfunction 
     local function bit utmiResumeDetected ();
endfunction 
     local function bit utmil1RemoteWkupDetected ();
endfunction 
     protected function bit utmiBusSuspended ();
endfunction 
     protected function bit utmiResetDone ();
endfunction 
     protected function bit utmiResetDetect ();
endfunction 
     protected function bit utmiSuspendDetect ();
endfunction 
     protected function bit getAttachFSConditionsMet ();
endfunction 
     task hostStateMachine ();
endtask 
     local task connectStateAction ();
endtask 
     local task resetStateAction ();
endtask 
     local task awakeStateAction ();
endtask 
     protected task suspendStateAction ();
endtask 
     protected task l1SleepStateAction ();
endtask 
     protected task resumeStateAction ();
endtask 
     task hostUtmiStateMachine ();
endtask 
     local task utmiResetStateAction ();
endtask 
     local task utmiAwakeStateAction ();
endtask 
     local task utmiResumeStateAction ();
endtask 
     protected task l1ResumeStateAction ();
endtask 
     local task srpStateAction ();
endtask 
     local task hnpStateAction ();
endtask 
     local task resetResponseStateAction ();
endtask 
     local task deviceAwakeStateAction ();
endtask 
     local task deviceSuspendStateAction ();
endtask 
     local task deviceResumeStateAction ();
endtask 
     protected task decideResetStatus ();
endtask 
     protected task utmiDecideResetStatus ();
endtask 
     local task utmiResetResponseStateAction ();
endtask 
     protected task hostTestModeState ();
endtask 
     protected function integer testModeForceEnableHSConfigCheck ();
endfunction 
     protected task receiveTestModePacket ();
endtask 
     protected task receiveTestModeChirpKJ ();
endtask 
     protected function void utmiSampleDataAtReset ();
endfunction 
     protected task utmiUpdateLinestate ();
endtask 
     protected task checkForFsReversion ();
endtask 
     protected task utmiHSICUpdateLinestate ();
endtask 
     protected task resetHsicConnected ();
endtask 
     protected task utmiUpdateLinestateDuringL1Sleep ();
endtask 
     protected task utmiHSICUpdateLinestateDuringL1Sleep ();
endtask 
     protected function integer areHSICConnectConditionsMet ();
endfunction 
     protected function integer areHSICRemoteWakeupConditionsMet ();
endfunction 
     protected function integer areHSICDeviceStoppedDrivingKConditionsMet ();
endfunction 
     function integer isHSICConnected ();
endfunction 
 endclass 

class DwVipUsbHostDevice  extends DwVipUsbHostFSM ;
     task new ();
endtask 
     task idle ();
endtask 
     task drive_reset ();
endtask 
     task drive_usb_state ();
endtask 
     task drive_suspend ();
endtask 
     task drive_resume ();
endtask 
     task high_speed_disconnect ();
endtask 
     task utmi_attach ();
endtask 
     task ulpi_attach ();
endtask 
     task utmi_detach ();
endtask 
     task ulpi_detach ();
endtask 
     task ulpi_abort_link ();
endtask 
     task inject_error ();
endtask 
     task drive_rxerror ();
endtask 
     task ulpi_register_response ();
endtask 
     task phy_drive ();
endtask 
     task drive_icvdd ();
endtask 
     task transmit_token ();
endtask 
     task transmit_lpm_token ();
endtask 
     task transmit_split ();
endtask 
     task transmit_data ();
endtask 
     task transmit_handshake ();
endtask 
     task transmit_sof ();
endtask 
     task receive_data ();
endtask 
     task receive_data_expect ();
endtask 
     task receive_handshake ();
endtask 
     task receive_handshake_expect ();
endtask 
     task ls_on_fs_bus ();
endtask 
     task receive_lpm_handshake ();
endtask 
     task receive_lpm_handshake_expect ();
endtask 
     task in_transaction ();
endtask 
     task in_transaction_expect ();
endtask 
     task out_transaction ();
endtask 
     task out_transaction_expect ();
endtask 
     task setup_transaction ();
endtask 
     task setup_transaction_expect ();
endtask 
     task ping_transaction ();
endtask 
     task ping_transaction_expect ();
endtask 
     task extended_transaction ();
endtask 
     task extended_transaction_expect ();
endtask 
     task transmit_preamble ();
endtask 
     task new_buffer ();
endtask 
     task copy_buffer ();
endtask 
     task delete_buffer ();
endtask 
     task set_payload_data ();
endtask 
     task set_payload_pattern ();
endtask 
     task set_payload_byte ();
endtask 
     task set_buffer_attr_bitvec ();
endtask 
     task set_buffer_attr_int ();
endtask 
     task get_result ();
endtask 
     task get_payload_data ();
endtask 
     task get_payload_byte ();
endtask 
     task get_raw_packet_data ();
endtask 
     task get_raw_packet_byte ();
endtask 
     task get_buffer_attr_bitvec ();
endtask 
     task get_buffer_attr_bitvec_512 ();
endtask 
     task get_buffer_attr_int ();
endtask 
     task get_icvdd_threshold ();
endtask 
     task adp_probe ();
endtask 
 endclass 

class DwVipUsbDeviceAttachCommand  extends VmtCmd ;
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

class DwVipUsbDeviceDetachCommand  extends VmtCmd ;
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

class DwVipUsbDetachCableCommand  extends VmtCmd ;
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

class DwVipUsbDeviceVbusPowerDownCommand  extends VmtCmd ;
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

class DwVipUsbDeviceSendResponseCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_bufferHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbDevicePushRespFifoCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_bufferHandle ;
     VmtIntegerArg  m_endpointAddr ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbDeviceClearRespFifoCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_endpointAddr ;
     VmtIntegerArg  m_fifoIdx ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class DwVipUsbDeviceResponseBuffer  extends DwVipUsbBuffer ;
     integer  m_repeatCount ;
     bit  m_compareRslts ;
     bit [7:0] m_ssResponsePid ;
     bit [6:0] m_portNumber ;
     bit [3:0] m_SEETBits ;
     task new ();
endtask 
     function integer getRepeatCount ();
endfunction 
     function bit getCompareRslts ();
endfunction 
     function bit getSsResponsePid ();
endfunction 
     function bit getPortNumber ();
endfunction 
     function bit getSEETBits ();
endfunction 
     task setSsResponsePid ();
endtask 
 endclass 

class DwVipUsbDeviceInResponseBuffer  extends DwVipUsbDeviceResponseBuffer ;
     task new ();
endtask 
     function copy ();
endfunction 
     task setBufferAttrBitvec ();
endtask 
     task setBufferAttrInt ();
endtask 
     function bit getBufferAttrBitvec ();
endfunction 
     function integer getBufferAttrInt ();
endfunction 
 endclass 

class DwVipUsbDeviceOutResponseBuffer  extends DwVipUsbDeviceResponseBuffer ;
     bit [7:0] m_tokenPid ;
     task new ();
endtask 
     function bit getTokenPid ();
endfunction 
     function copy ();
endfunction 
     task setBufferAttrBitvec ();
endtask 
     task setBufferAttrInt ();
endtask 
     function bit getBufferAttrBitvec ();
endfunction 
     function integer getBufferAttrInt ();
endfunction 
 endclass 

class DwVipUsbDeviceConfig  extends DwVipUsbModelConfig ;
     integer  m_deviceAddressParam ;
     integer  m_hubAddressParam ;
     integer  m_resumeDeviceTimerParam ;
     integer  m_resumeInitiateTimerParam ;
     integer  m_resumeListenTimerParam ;
     integer  m_resumeDetectToRebroadcastTimerParam ;
     integer  m_srpInitiateTimerParam ;
     integer  m_driveChirpkTimerParam ;
     integer  m_srpInitiateParam ;
     integer  m_tbSe0SrpParam ;
     integer  m_tbSrpFailParam ;
     integer  m_hnpInitiateParam ;
     integer  m_hnpInitiateTimerParam ;
     integer  m_tbFsBdisParam ;
     integer  m_tbASeoBrstParam ;
     integer  m_tbSsendSrpParam ;
     integer  m_userProgrammableHighSpeedResetParam ;
     integer  m_chirpDetectToHighSpeedEnableTimerParam ;
     integer  m_ignoreBadBusStatesDuringResumeModeParam ;
     task new ();
endtask 
     task setDeviceTimers ();
endtask 
     task setDeviceParameters ();
endtask 
     local task setValues ();
endtask 
 endclass 

class DwVipUsbDeviceInternal  extends DwVipUsbHostDevice ;
     static integer  USB_MSGID_H_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_USB_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_H_HIGH_SPEED_DEVICE_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_INJECTING_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_PID_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_DEVICE_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_B_DEVICE_SE0_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DATALINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_B_DEVICE_DISCONNECT_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_TOKEN_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_PID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_SUSPEND_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_ARG_NOTIFY_ID ;
     static integer  USB_MSGID_UNKNOWN_PARAMID_SET_CONFIG_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_HIGH_SPEED_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CMD_IN_DEVICEMODE_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_PING_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_CMD_HANDLE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_PARAM_HIGH_SPEED_CAPABLE_NOTIFY_ID ;
     static integer  USB_MSGID_MIN_INTER_PKT_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_INTER_PKT_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_SHORT_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_SHORT_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_LONG_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DEVICE_WAKEUP_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DRIVE_RESUME_CMD_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_DATA_PAYLOAD_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_DATA_PAYLOAD_SIZE_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MIN_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MAX_CHIRP_K_DEVICE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_PID_ARG_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MIN_CHIRP_K_DEVICE_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_RESET_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_FULL_SPEED_AFTER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_OVERALL_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_LENGTH_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_DATA_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_HANDSHAKE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_SUSPEND_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_INITIATED_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_FOR_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_CHIRP_KJ_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_CRC5_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_CRC16_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DEVICE_INITIATED_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_FULL_SPEED_REVERSION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESET_SIGNALING_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_SPLIT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_PREAMBLE_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_DATALINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_VBUS_POWER_OFF_NOTIFY_ID ;
     static integer  USB_MSGID_H_SESS_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DATA_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DATA_PULSING_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_VBUS_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_RESPONSE_NOTIFY_ID ;
     static integer  USB_MSGID_HIGH_SPEED_AFTER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_H_A_DEVICE_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_H_HNP_RESPONSE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_REVERT_TO_FS_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_ROLE_CHANGE_TO_HOST_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_ROLE_CHANGE_TO_PERIPH_NOTIFY_ID ;
     static integer  USB_MSGID_H_FS_REVERSION_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_D_A_DEVICE_DETACHED_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DRIBBLE_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_DRIBBLE_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_IN_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_OUT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SETUP_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PING_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_IN_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_OUT_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_SETUP_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_PING_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_BYTE_BOUNDARY_NOT_ALLIGNED_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_HANDSHAKE_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_DATA_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PING_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_NYET_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_SETUP_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_IN_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_DATA_PID_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_PREAMBLE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PKT_DATA_PHASE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_CRC16_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_INVERSE_PID_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_USB_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_CRC5_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PID_NOTIFY_ID ;
     static integer  USB_MSGID_END_TO_END_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SOF_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PKT_HANDSHAKE_PHASE_NOTIFY_ID ;
     static integer  USB_MSGID_PID_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_CRC_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SPLIT_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PREAMBLE_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SPLIT_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PREAMBLE_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_PID_INVERSE_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_VALID_RESET_LOW_FULL_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_ERR_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_NO_IDLE_STATE_AFTER_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_IDLE_STATE_BEFORE_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_TIMER_PARAMS_STABLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_INVALID_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_RESET_LOW_FULL_COMPLETED_WAITING_FOR_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_RESET_LOW_FULL_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_PREMATURE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_HIGH_SPEED_XCVR_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_HIGH_SPEED_TERM_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_PHY_SUSPENDED_NOTIFY_ID ;
     static integer  USB_MSGID_WRONG_MODE_CMD_CALL_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_XCVRSELECT_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TERMSELECT_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_OPMODE_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TXVALID_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DATAIN_CHIRPK_NOTIFY_ID ;
     static integer  USB_MSGID_H_CHIRP_K_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_D_HIGH_SPEED_DETECTION_TIMER_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_DATAIN_CHIRPKJ_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_DETACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATABUS16_8_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_TRANSCEIVER_RESET_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_CHANGE_UTMI_DATABUS_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_WAIT_TRANSCEIVER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_FS_LS_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_TERMSELECT_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_OPMODE_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATABUS16_8_SAMPLED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ULPI_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_ULPI_DETACH_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGISTER_RESPONSE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGREAD_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGWRITE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_TRANSCEIVER_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_ARRAY_INDEX_TOO_LARGE_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_SUSPEND_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_WAITING_FOR_SUSPEND_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_TO_REVERT_TO_HOST_NOTIFY_ID ;
     static integer  USB_MSGID_TA_BIDL_ADIS_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_EXIT_HNP_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGWRITE_READONLY_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_INVALID_REG_ADDR_NOTIFY_ID ;
     static integer  USB_MSGID_AUTO_SUSPEND_IS_DISABLED_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_DURING_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_HANDSHAKE_DURING_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DATA_DURING_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_SPEED_FOR_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_START_SPLIT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_COMPLETE_SPLIT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_MIN_LINK_DECISION_TIME_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_LINK_DECISION_TIME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_KEEP_ALIVE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_STP_VAL_AT_START_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_STP_BEFORE_CLK_STABLE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_WAIT_FOR_STP_DEASSERT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_XCVR_RESET_NEXT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_INITIATED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ABORT_LINK_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ABORT_LINK_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_RCVD_TX_CMD_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_END_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_TXCMD_PID_INVALID_OPMODE_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_J_SUPPRESSED_FOR_DETACH_CABLE_NOTIFY_ID ;
     static integer  USB_MSGID_FSLS_DETACH_CABLE_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_PACKET_SUPPRESSED_FOR_DETACH_CABLE_NOTIFY_ID ;
     static integer  USB_MSGID_DETACH_CABLE_NO_SUPPORT_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_SECOND_CHANGE_NOTIFY_ID ;
     static integer  USB_MGSID_TEST_MODE_BUS_SPEED_WRONG_NOTIFY_ID ;
     static integer  USB_MGSID_TEST_MODE_BUS_NOT_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_READY_FOR_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_VALID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PAYLOAD_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PAYLOAD_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_OPMODE_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_WRONG_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_WAIT_FOR_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHECK_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_IS_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_HS_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_READY_FOR_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_TOGGLE_HOSTDISC_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_MALFORMED_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_WAIT_FOR_FS_REVERSION_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_FS_REVERSION_OCCURED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ENTERING_LOW_POWER_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_EXITING_LOW_POWER_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_STOP_PHY_OUT_CLK_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_START_PHY_OUT_CLK_NOTIFY_ID ;
     static integer  USB_MSGID_H_ATTACH_WAIT_FOR_TERMSELECT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_ENDING_NO_SE0_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_NOT_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_NOT_FS_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_STATUS_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_XCVRSELECT_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_PACKET_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_PACKET_RECEIVE_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_IDLE_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_TIMER_TOO_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_INVALID_SOF_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_INVALID_PREAMBLE_NOTIFY_ID ;
     static integer  USB_MSGID_COMMAND_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  USB_MSGID_CONFIGURATION_OVERRIDDEN_NOTIFY_ID ;
     static integer  USB_MSGID_CONFIGURATION_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  USB_MSGID_INTERNAL_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_IN_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_IN_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_OUT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_OUT_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_SETUP_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_SETUP_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_PING_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_PING_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_START_OF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_END_OF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_DATA_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_HANDSHAKE_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_SOF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESET_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_DETECTED_END_TO_END_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_HIGH_SPEED_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_RESET_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_SPLIT_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGREAD_REQUEST_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_PREAMBLE_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_START_SPLIT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_COMPLETE_SPLIT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_INJECT_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_TIMERS_SET_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_SRP_ORDER_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VBUS_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VBUS_PULSING_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_VBUS_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_SESS_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_CHARGE_VBUS_ASSERTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DISCHARGE_VBUS_NOTIFY_ID ;
     static integer  USB_MSGID_H_DISCHARGE_VBUS_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_CHARGE_DISCHARGE_VBUS_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_XCVR_SELECT_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_DP_PULL_DOWN_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_SRP_INITIATION_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_SERIAL_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_STP_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_DATA_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  USB_MSGID_H_ATTACH_WAIT_FOR_OPMODE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_UNEXPECTED_DP_PULL_DOWN_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_TIMERS_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_ERROR_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_WARNING_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_RETAIN_USER_VALUES_NOTIFY_ID ;
     static integer  USB_MSGID_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SHORT_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_VBUS_PULSING_NOT_SUPPORTED_FOR_OTG_REV20_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PHY_ABORTED_BY_LINK_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_TRANSACTION_ABORTED_NOTIFY_ID ;
     static integer  USB_MSGID_TL1TOKENRETRY_MIN_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TL1TOKENRETRY_MAX_TIMER_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1SLEEP_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_TL1RESIDENCY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_RESUME_DETECTED_BEFORE_TL1RESIDENCY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_L1RESUME_CONDITIONS_NOT_MET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_FULL_SPEED_TRANSITION_BEFORE_TL1TOKENRETRY_MIN_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_L1_NOT_FULL_SPEED_AT_TL1RESIDENCY_END_NOTIFY_ID ;
     static integer  USB_MSGID_L1SLEEP_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1SLEEP_ENTRY_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_INITIATED_L1RESUME_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DEVICE_INITIATED_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DEVICE_INITIATED_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_EXTENDED_TOKEN_LPM_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_EXTENDED_TOKEN_LPM_PKT_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_EXT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_DETECTED_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_H_FULL_SPEED_TRANSITION_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_EXT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_EXT_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_UNSUPPORTED_SUB_PID_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_ILLEGAL_SUB_PID_NOTIFY_ID ;
     static integer  USB_MSGID_EXT_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_EXT_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_L1_REMOTE_WAKE_ILLEGAL_TIMER_CONFIGURATION_PROVIDED_NOTIFY_ID ;
     static integer  USB_MSGID_TL1EXITDEVRECOVERY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_K_DRIVE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_CONNECT_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_HSIC_CONNECT_LONG_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_CONNECT_IS_ONE_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_HSIC_ATTACH_BEGIN_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_RESET_START_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_END_OF_RESUME_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_PHY_DRIVE_INVALID_USE_NOTIFY_ID ;
     static integer  USB_MSGID_PHY_DRIVE_STATUS_NOTIFY_ID ;
     static integer  USB_MSGID_UNSUPPORTED_IN_SERIAL_HSIC_USE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_RESUME_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_DETECTED_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_HSIC_CONNECT_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_HSIC_EXTRA_BITS_NOTIFY_ID ;
     static integer  USB_MSGID_D_WAIT_FOR_TL1TOKENRETRY_MIN_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_D_L1SLEEP_ENTRY_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_DRIVE_RESUME_CMD_NOTIFY_ID ;
     static integer  USB_MSGID_SUBPID_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_SUBPID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_LPM_HANDSHAKE_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_ICUSB_CHANGE_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_EXPECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_BAD_VC_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_UNEXPECTED_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_ICUSB_COMMAND_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_TH2_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_ICVDD_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_START_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_SUCCESSFUL_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_NOT_SUCCESSFUL_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_ABORTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_REMOTE_ADP_PROBE_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_REMOTE_ADP_PROBE_NOT_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ADP_PRB_NOT_DETECTED_AFTER_SESSION_END_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_CYCLE_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_SENSING_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_DSCHG_TIMER_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_HOST_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESUME_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_J_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_INCONSISTENT_CONFIGURATION_OF_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_H_CHIRPK_NOT_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_DETACHED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_DIFF_DEVICE_ADDRESS_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_DIFF_HUB_ADDRESS_NOTIFY_ID ;
     static integer  USB_MSGID_D_A_DEVICE_CONNECT_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CONFIGURATION_IN_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CONFIGURATION_AFTER_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_PARAM_NON_HIGH_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_CHIRPK_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CHIRPK_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CHIRPJ_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_HANDSHAKE_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_HOSTDISCONNECT_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_MIN_CHIRP_WIDTH_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_MAX_CHIRP_WIDTH_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI16_RESUME_TXVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_BUFFER_HANDLE_SEND_RESPONSE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PING_IN_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_CMD_IN_HOSTMODE_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_PARAM_LOW_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI16_INVALID_RESUME_K_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI8_INVALID_RESUME_K_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_ATTACH_HIGH_SPEED_XCVR_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_ATTACH_HIGH_SPEED_TERM_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_ATTACH_PHY_SUSPENDED_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_VBUS_OFF_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_DP_DM_SE0_NOTIFY_ID ;
     static integer  USB_MSGID_D_A_DEVICE_CONNECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DRIVE_CHIRPK_NOTIFY_ID ;
     static integer  USB_MSGID_D_CHIRPK_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_CHIRPJ_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_XMT_DEVICE_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_XMT_DEVICE_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_HOST_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_HIGH_SPEED_REVERSION_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_SUSPEND_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_RESPONSE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_DISCONNECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATA_LINE_PULSING_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_VBUS_PULSING_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATA_LINE_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_VBUS_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_NO_ELEMENT_IN_FIFO_NOTIFY_ID ;
     static integer  USB_MSGID_D_ELEMENT_IN_FIFO_NOTIFY_ID ;
     static integer  USB_MSGID_D_NO_MATCHING_COMPLETE_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_D_TURNING_HIGH_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_IN_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_END_OF_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SETUP_DATA_PAYLOAD_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESP_FIFO_OVERFLOW_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_PERIPHERAL_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_VBUS_ON_NOTIFY_ID ;
     static integer  USB_MSGID_D_ATTACH_WAIT_FOR_TERMSELECT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESUME_REBROADCAST_TIMER_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_CONNECT_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_CONNECT_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_D_HSIC_ATTACH_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_D_HSIC_CONNECT_LENGTH_PADDED_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_ATTACH_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_ICVDD_THRESHOLD_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_ICVDD_VALUE_EXCEEDS_VDDMAX_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESPONSE_TO_CHIRPK_TIMER_EXPIRED_BEFORE_CHIRPKJ_PAIRS_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_D_CALCULATED_TIMER_EXPIRED_BEFORE_CHIRPKJ_PAIRS_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_D_RECEIVED_LESS_CHIRPKJ_PAIRS_NOTIFY_ID ;
     static integer  USB_MSGID_D_USER_PROGRAMMABLE_HIGH_SPEED_RESET_PARAM_ENABLED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT_ANY_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT0_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT1_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT2_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT3_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT4_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT5_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT6_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT7_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT8_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT9_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT10_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT11_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT12_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT13_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT14_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT15_NOTIFY_ID ;
     static integer  USB_MSGID_D_START_SPLIT_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_D_COMPLETE_SPLIT_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEFAULT_RESPONSE_USED_NOTIFY_ID ;
     static integer  USB_MSGID_D_B_PERIPHERAL_NOTIFY_ID ;
     static integer  USB_MSGID_D_SEND_RESPONSE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_NONPREAMBLE_END_OF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_LS_ON_FS_RCVD_INVALID_PID_NOTIFY_ID ;
     static integer  USB_MSGID_D_LS_ON_FS_MISSING_PRE_IN_RCVD_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_D_L1SLEEP_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_HOST_L1RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_PACKET_RCVD_BEFORE_TL1EXITDEVRECOVERY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_D_XMT_DEVICE_L1RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_XMT_DEVICE_L1RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_L1RESUME_DETECTED_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_L1RESUME_NOT_DETECTED_AT_TL1HUBREFLECT_NOTIFY_ID ;
     static integer  USB_MSGID_D_FULL_SPEED_REVERSION_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_L1RESUME_K_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_LINK_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_D_EOR_SIGNALING_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_EOR_SIGNALING_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_DETECTED_UNEXPECTED_SIGNALING_DURING_EOR_NOTIFY_ID ;
     static integer  USB_MSGID_D_DETECTED_HS_TRANSCEIVER_DURING_EOR_NOTIFY_ID ;
     static integer  USB_MSGID_D_DETECTED_BAD_BUS_STATE_DURING_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_CORRUPT_PACKET_NOTIFY_ID ;
     bit  m_vmtLog_gtx_dp ;
     VmtSPDrive  m_vmtSPDrive_gtx_dp ;
     bit  m_vmtLog_gtx_dm ;
     VmtSPDrive  m_vmtSPDrive_gtx_dm ;
     bit  m_vmtLog_gpullup_dp ;
     VmtSPDrive  m_vmtSPDrive_gpullup_dp ;
     bit  m_vmtLog_gpullup_dm ;
     VmtSPDrive  m_vmtSPDrive_gpullup_dm ;
     bit  m_vmtLog_gpulldown_dp ;
     VmtSPDrive  m_vmtSPDrive_gpulldown_dp ;
     bit  m_vmtLog_gpulldown_dm ;
     VmtSPDrive  m_vmtSPDrive_gpulldown_dm ;
     bit  m_vmtLog_gdrive_chirpk ;
     VmtSPDrive  m_vmtSPDrive_gdrive_chirpk ;
     bit  m_vmtLog_gdrive_se0 ;
     VmtSPDrive  m_vmtSPDrive_gdrive_se0 ;
     bit [(2-1):0] m_vmtLog_linestate ;
     VmtSPDrive  m_vmtSPDrive_linestate ;
     bit  m_vmtLog_txready ;
     VmtSPDrive  m_vmtSPDrive_txready ;
     bit [(16-1):0] m_vmtLog_dataout ;
     VmtSPDrive  m_vmtSPDrive_dataout ;
     bit  m_vmtLog_rxvalid ;
     VmtSPDrive  m_vmtSPDrive_rxvalid ;
     bit  m_vmtLog_rxvalidh ;
     VmtSPDrive  m_vmtSPDrive_rxvalidh ;
     bit  m_vmtLog_rxactive ;
     VmtSPDrive  m_vmtSPDrive_rxactive ;
     bit  m_vmtLog_rxerror ;
     VmtSPDrive  m_vmtSPDrive_rxerror ;
     bit [(8-1):0] m_vmtLog_vstatus ;
     VmtSPDrive  m_vmtSPDrive_vstatus ;
     bit  m_vmtLog_vbusvalid ;
     VmtSPDrive  m_vmtSPDrive_vbusvalid ;
     bit  m_vmtLog_avalid ;
     VmtSPDrive  m_vmtSPDrive_avalid ;
     bit  m_vmtLog_bvalid ;
     VmtSPDrive  m_vmtSPDrive_bvalid ;
     bit  m_vmtLog_sessend ;
     VmtSPDrive  m_vmtSPDrive_sessend ;
     bit  m_vmtLog_iddig ;
     VmtSPDrive  m_vmtSPDrive_iddig ;
     bit  m_vmtLog_hostdisconnect ;
     VmtSPDrive  m_vmtSPDrive_hostdisconnect ;
     bit  m_vmtLog_rx_dp ;
     VmtSPDrive  m_vmtSPDrive_rx_dp ;
     bit  m_vmtLog_rx_dm ;
     VmtSPDrive  m_vmtSPDrive_rx_dm ;
     bit  m_vmtLog_rx_rcv ;
     VmtSPDrive  m_vmtSPDrive_rx_rcv ;
     bit [(5-1):0] m_vmtLog_gpio ;
     VmtSPDrive  m_vmtSPDrive_gpio ;
     bit [(8-1):0] m_vmtLog_data ;
     VmtSPDrive  m_vmtSPDrive_data ;
     bit  m_vmtLog_dir ;
     VmtSPDrive  m_vmtSPDrive_dir ;
     bit  m_vmtLog_nxt ;
     VmtSPDrive  m_vmtSPDrive_nxt ;
     DwVipUsbDeviceConfig  m_deviceConfig ;
     integer  m_manualRespBufferHandle ;
     event  m_sendManualResponse ;
     integer  m_nFlushType ;
     integer  m_currentCommand ;
     bit [15:0] m_resetType ;
     bit [2:0] m_lastIcvddThresholdValue ;
     bit  m_deviceDetached ;
     event  m_evProtocolReset ;
     VmtMem  m_fifoQueue ;
     integer  m_deviceAddrIndex ;
     integer  m_dribbleBitIndex ;
     integer  lowSpeedIndex ;
     bit  m_bDribbelBitSet ;
     bit  m_autoAttachInProgress ;
     bit  m_hsicSignalConnect ;
     bit  m_hsicSignalConnectStarted ;
     bit  m_badSignalMsgDuringConnectIssued ;
     event  m_startTP1check ;
     event  m_killTP1checker ;
     task new ();
endtask 
     virtual function string getType ();
endfunction 
     virtual function string getName ();
endfunction 
     virtual function string convertConfigParamIdToString ();
endfunction 
     local task internalClockGen ();
endtask 
     local task autoAttachCheck ();
endtask 
     local task drivePinsAtStart ();
endtask 
     local task icvddCheck ();
endtask 
     local task CommandDispatch ();
endtask 
     task commandComplete ();
endtask 
     task serialAttach ();
endtask 
     task utmiAttach ();
endtask 
     task serialHSICAttach ();
endtask 
     task utmiHSICAttach ();
endtask 
     task execAttach ();
endtask 
     task execDetach ();
endtask 
     task execDetachCable ();
endtask 
     task execVbusPowerDown ();
endtask 
     task execSendResponse ();
endtask 
     task execPushRespFifo ();
endtask 
     task execClearRespFifo ();
endtask 
     task execSetConfigParam ();
endtask 
     task execGetConfigParam ();
endtask 
     task execNewBuffer ();
endtask 
     task execCopyBuffer ();
endtask 
     task execSetPayloadData ();
endtask 
     task execSetPayloadPattern ();
endtask 
     task execSetPayloadByte ();
endtask 
     task execSetBufferAttrBitvec ();
endtask 
     task execSetBufferAttrInt ();
endtask 
     task execGetPayloadData ();
endtask 
     task execGetRawPacketData ();
endtask 
     task execGetBufferAttrBitvec ();
endtask 
     task execGetBufferAttrBitvec512 ();
endtask 
     task execGetBufferAttrInt ();
endtask 
     local task signalConnect ();
endtask 
     local task enableEndptRespFifoQueue ();
endtask 
     protected task driveIdPin ();
endtask 
     protected task logPorts ();
endtask 
     protected task logVersions ();
endtask 
     protected task setTimers ();
endtask 
     local task setDeviceActions ();
endtask 
     protected task setHostActions ();
endtask 
     local task checkPortConnect ();
endtask 
     local task sendWidthMsg ();
endtask 
     local task ResetControl ();
endtask 
     function integer supportedResetTypes ();
endfunction 
     protected task resetModelConfiguration ();
endtask 
     protected task resetModelSpecific ();
endtask 
     virtual protected task clearCSplitTransactionResponses ();
endtask 
     function string getTestModeAsString ();
endfunction 
     local task icusbTP1Check ();
endtask 
     local task setBitToRetainUserValue ();
endtask 
 endclass 

class DwVipUsbDeviceFSM  extends DwVipUsbDeviceInternal ;
     typedef enum{
          DW_VIP_USB_DEVICE_CONNECT_DISCONNECT_STATE,
          DW_VIP_USB_DEVICE_RESPONSE_RESET_STATE,
          DW_VIP_USB_DEVICE_DEVICE_AWAKE_STATE,
          DW_VIP_USB_DEVICE_DEVICE_L1SLEEP_STATE,
          DW_VIP_USB_DEVICE_SUSPEND_STATE,
          DW_VIP_USB_DEVICE_L1SLEEP_STATE,
          DW_VIP_USB_DEVICE_RESUME_STATE,
          DW_VIP_USB_DEVICE_SRP_STATE,
          DW_VIP_USB_DEVICE_HNP_STATE,
          DW_VIP_USB_DRIVE_RESET_STATE,
          DW_VIP_USB_DEVICE_HOST_AWAKE_STATE,
          DW_VIP_USB_DEVICE_HOST_L1SLEEP_STATE,
          DW_VIP_USB_DEVICE_HOST_L1RESUME_STATE,
          DW_VIP_USB_DEVICE_WAIT_TO_DRIVE_CHIRPK_STATE,
          DW_VIP_USB_DEVICE_DRIVE_CHIRPK_STATE,
          DW_VIP_USB_DEVICE_WAIT_FOR_CHIRPK_STATE,
          DW_VIP_USB_DEVICE_WAIT_FOR_CHIRPJ_STATE,
          DW_VIP_USB_DEVICE_WAIT_FOR_SE0_IN_RESET_STATE,
          DW_VIP_USB_DEVICE_IDLE_STATE_BEFORE_CHIRPJK_STATE,
          DW_VIP_USB_DEVICE_WAIT_FOR_SRP_INITIAL_CONDITIONS_STATE,
          DW_VIP_USB_DEVICE_DATA_LINE_PULSING_STATE,
          DW_VIP_USB_DEVICE_VBUS_PULSING_STATE,
          DW_VIP_USB_DEVICE_WAIT_FOR_SRP_RESPONSE_STATE,
          DW_VIP_USB_DEVICE_TEST_MODE_STATE,
          DW_VIP_USB_DEVICE_HOST_SUSPEND_STATE,
          DW_VIP_USB_DEVICE_HOST_RESUME_STATE
     } device_state_enum;
     typedef enum{
          DW_VIP_USB_DEVICE_DEVICE_INITIATE_RESUME,
          DW_VIP_USB_DEVICE_HOST_INITIATED_RESUME,
          DW_VIP_USB_DEVICE_END_OF_RESUME_SE0,
          DW_VIP_USB_DEVICE_END_OF_RESUME_J,
          DW_VIP_USB_DEVICE_END_OF_RESUME,
          DW_VIP_USB_DEVICE_BAD_BUS_STATE
     } resume_state_enum;
     typedef enum{
          DW_VIP_USB_DEVICE_WAIT_FOR_TXVALID_HIGH,
          DW_VIP_USB_DEVICE_WAIT_FOR_TXVALID_LOW,
          DW_VIP_USB_DEVICE_WAIT_FOR_2_LS_BIT_TIME,
          DW_VIP_USB_DEVICE_WAIT_FOR_1_LS_BIT_TIME
     } transmit_state_enum;
     DW_VIP_USB_USBSTATE_ENUM  m_usbState ;
     device_state_enum  m_fsm_PrevState ;
     device_state_enum  m_fsm_CurrState ;
     integer  m_tbAdpDetachTimer ;
     integer  m_hnpInitiateTimer ;
     integer  m_srpInitiateTimer ;
     integer  m_tbASe0BrstTime ;
     integer  m_srpResponseTimeout ;
     integer  m_idleBeforeChirpJKTimer ;
     integer  m_chirpJKWidthTimer ;
     integer  m_resumeDeviceTimerParam ;
     integer  m_tbSe0SrpTimer ;
     integer  m_sessEndTimer ;
     integer  m_tbFsBdisMin ;
     integer  m_expEndOfResumeSe0StateCount ;
     integer  m_expEndOfResumeJStateCount ;
     integer  m_resultBufferHandle ;
     integer  m_endpointBufferHandle ;
     string  m_endOfResumeFailureReason ;
     bit  m_receiveStatus ;
     bit  m_srpInitiationDone ;
     integer  m_highSpeedReversionTimer ;
     bit  m_discFromHNP ;
     DwVipUsbBasePacket  m_startSplitPacketHandle ;
     DwVipUsbBasePacket  m_tokenPacketHandle ;
     integer  m_responseHandle ;
     event  m_receivedPacketTrigger ;
     event  m_deviceInReceiveMode ;
     integer  m_resetDriveChirpkTimer ;
     integer  m_resetChirpJKWidthTimer ;
     device_state_enum  m_resetCurrentState ;
     device_state_enum  m_resetNextState ;
     integer  m_detectedChirp ;
     integer  m_highSpeedSe0Time ;
     bit [5:0] m_prevUtmiHsicSignalState ;
     integer  m_utmiHsicDriveEORHSIdle ;
     integer  m_minChirpTimeOfHost ;
     integer  m_maxChirpTimeOfHost ;
     integer  m_chirpWidth ;
     bit  m_driveIdlestate ;
     integer  m_resumeCount ;
     integer  m_resumeDeviceTimer ;
     integer  m_resumeDetectToRebroadcastTimer ;
     integer  m_endOfResumeSe0StateCount ;
     integer  m_endOfResumeJStateCount ;
     resume_state_enum  m_resumeCurrState ;
     resume_state_enum  m_resumePrevState ;
     integer  m_endOfResumeStpAsserted ;
     integer  m_badBusStatesCount ;
     string  m_badLinestate ;
     bit  m_badBusStateFound ;
     integer  m_dataLinePulsingTimer ;
     integer  m_vbusPulsingTimer ;
     device_state_enum  m_srpCurrState ;
     device_state_enum  m_srpNextState ;
     bit  m_connectionDone ;
     bit  m_vbusPulsingStart ;
     bit  m_vbusOnPreviousClk ;
     integer  m_hnpCurrentState ;
     integer  m_hnpNextState ;
     bit  m_detachDone ;
     bit  m_issuedDeviceConnectedMsg ;
     integer  m_tbAconBse0Param ;
     bit  m_driveReset ;
     bit  m_enteringState ;
     bit  m_disconnectDueToVbus ;
     DW_VIP_USB_DEVICE_TRANSACTIONTYPE_ENUM  m_currentTransaction ;
     bit  m_matchFoundForSplit ;
     bit  m_fifoEntryFound ;
     bit [127:0] m_unCompletedSplitTransactions [*] ;
     integer  m_unCompletedSplitTransactionIndex ;
     bit  m_rcvdCorruptPkt ;
     DwVipUsbBasePacket  m_receivedPacket ;
     DwVipUsbPreambleTokenPacket  m_preamblePacket ;
     DwVipUsbTokenPacket  m_tokenPacket ;
     DwVipUsbExtTokenPacket  m_extTokenPacket ;
     DwVipUsbDataPacket  m_dataPacket ;
     DwVipUsbSofPacket  m_sofPacket ;
     DwVipUsbHandshakePacket  m_handshakePacket ;
     DwVipUsbSplitTokenPacket  m_startSplitPacket ;
     DwVipUsbSplitTokenPacket  m_completeSplitPacket ;
     DwVipUsbResultBuffer  m_resultBuffer ;
     DwVipUsbResultBuffer  m_currentResultBuffer ;
     DwVipUsbDeviceInResponseBuffer  m_inEndpointDefaultBuffer ;
     DwVipUsbDeviceOutResponseBuffer  m_outEndpointDefaultBuffer ;
     DwVipUsbDeviceInResponseBuffer  m_inEndpointBuffer ;
     DwVipUsbDeviceOutResponseBuffer  m_outEndpointBuffer ;
     bit  m_utmiResetSignalFail ;
     bit  m_currentSourceType ;
     bit  m_bIsLsOnFsTransaction ;
     integer  m_adpVbusDrop ;
     bit  m_adpSensingStarted ;
     integer  m_tbVbusTimerValue ;
     bit  m_remoteProbeNotDetected ;
     bit  m_remoteProbeDetected ;
     integer  m_deviceSessionEnd ;
     integer  m_updateLinestateWithJAtEndOfSe0 ;
     integer  m_endOfResumeSignalingInProgress ;
     integer  m_hostResumeKDriveStarted ;
     event  m_evPktRcvdDuringTL1ExitDevRecovery ;
     task new ();
endtask 
     task deviceSerialFsm ();
endtask 
     local task startStateMachine ();
endtask 
     task deviceUtmiFsm ();
endtask 
     local function bit attachDone ();
endfunction 
     local function bit deviceResetDone ();
endfunction 
     local function bit aBusResume ();
endfunction 
     local function bit remoteProbeDetected ();
endfunction 
     local function bit isTbVbusAttachTimerExpired ();
endfunction 
     local function bit initiateSrpForADP ();
endfunction 
     local function bit isAdpCapable ();
endfunction 
     local function bit utmiResumeDetect ();
endfunction 
     local function bit resumeInitiate ();
endfunction 
     local function bit resumeInitiated ();
endfunction 
     local function bit hnpInitiate ();
endfunction 
     local function bit srpInitiate ();
endfunction 
     local function bit vbusDrv ();
endfunction 
     local function bit utmiResumeDone ();
endfunction 
     local function bit srpResponseDone ();
endfunction 
     local function bit srpTerminate ();
endfunction 
     local function bit aConnectionDone ();
endfunction 
     local function bit tbASe0BrstTimeout ();
endfunction 
     local function bit srpResponseTimeout ();
endfunction 
     local function bit findFifoEntry ();
endfunction 
     local function integer getEndpointAddr ();
endfunction 
     local function bit checkForSessionEnd ();
endfunction 
     local function bit checkforSeoSrpTimer ();
endfunction 
     local function bit aDeviceDisconnected ();
endfunction 
     local task responseResetState ();
endtask 
     local task responseHSICResetState ();
endtask 
     local task sanityCheckTimers ();
endtask 
     local task responseToChirpKTimerExpiryCheck ();
endtask 
     local task utmiResponseResetState ();
endtask 
     local task utmiHSICResponseResetState ();
endtask 
     local function void utmiSampleDataInResume ();
endfunction 
     local task resumeState ();
endtask 
     local task utmiResumeState ();
endtask 
     local task srpState ();
endtask 
     local task hnpState ();
endtask 
     local task deviceAwakeState ();
endtask 
     local task utmiDeviceAwakeState ();
endtask 
     local task suspendState ();
endtask 
     local task utmiSuspendState ();
endtask 
     local task driveResetState ();
endtask 
     local task hostAwakeState ();
endtask 
     local task testModeState ();
endtask 
     local task connectDisconnectState ();
endtask 
     local task utmiConnectDisconnectState ();
endtask 
     local task loadResetTimers ();
endtask 
     local task packetReception ();
endtask 
     local task saveTokenReceived ();
endtask 
     local task saveExtTokenReceived ();
endtask 
     local task saveDataReceived ();
endtask 
     local task saveHandshakeReceived ();
endtask 
     local task saveSofReceived ();
endtask 
     local task savePreambleReceived ();
endtask 
     local function bit checkForPreamble ();
endfunction 
     local task executeInTransactionResponse ();
endtask 
     local task executeOutTransactionResponse ();
endtask 
     local task executePingTransactionResponse ();
endtask 
     local task executeExtTransactionResponse ();
endtask 
     local task transmitDataPacket ();
endtask 
     local task transmitHandshakePacket ();
endtask 
     local task loadLinkDecisionTimers ();
endtask 
     virtual task loadDerivedLinkDecisionTimers ();
endtask 
     local task loadInterPacketTimers ();
endtask 
     local task notifyAboutToken ();
endtask 
     local task initializeDeviceParameters ();
endtask 
     local function bit tokenPacketStatus ();
endfunction 
     local function bit dataHandshakePacketStatus ();
endfunction 
     local function bit extTokenPacketStatus ();
endfunction 
     local function bit handleTokenPacket ();
endfunction 
     local task handleSofPacket ();
endtask 
     local task handlePreamblePacket ();
endtask 
     local task handleSplitPacket ();
endtask 
     local task startSplitAction ();
endtask 
     local task addCSplitTransactionResponse ();
endtask 
     virtual protected task clearCSplitTransactionResponses ();
endtask 
     local task saveSplitReceived ();
endtask 
     local task setDefaultSSplitResponse ();
endtask 
     local function bit splitPacketStatus ();
endfunction 
     local function bit FindMatchingStartSplit ();
endfunction 
     local task autoDeleteRcvdEndOfPacketSendMsg ();
endtask 
     local task handleLsOnFsBusState ();
endtask 
     local task handleLsOnFsEndToEndTimeout ();
endtask 
     local task checkForValidConfiguration ();
endtask 
     local task deviceL1SleepState ();
endtask 
     local task utmiHSICVipDeviceUpdateLinestate ();
endtask 
     local task l1ResumeFail ();
endtask 
     local task detectBadBusState ();
endtask 
     local task utmiVipDeviceUpdateLinestate ();
endtask 
     local task assignExpValuesToEORTimers ();
endtask 
 endclass 

class UsbDevice  extends DwVipUsbDeviceFSM ;
     task new ();
endtask 
     task attach ();
endtask 
     task detach ();
endtask 
     task detach_cable ();
endtask 
     task vbus_power_down ();
endtask 
     task send_response ();
endtask 
     task push_resp_fifo ();
endtask 
     task clear_resp_fifo ();
endtask 
     function string getSuiteLicVer ();
endfunction 
     task block_stream ();
endtask 
     task sync_stream ();
endtask 
     task delete_handle ();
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

class dw_vip_usb_device_rvm_callbacks  extends vmm_xactor_callbacks ;
     virtual task post_phy_input_channel_get ();
endtask 
     virtual task post_packet_input_channel_get ();
endtask 
     virtual task pre_packet_output_channel_put ();
endtask 
     virtual task post_transaction_input_channel_get ();
endtask 
     virtual task pre_transaction_output_channel_put ();
endtask 
     virtual task post_transaction_response_channel_get ();
endtask 
     virtual task phy_input_channel_cov ();
endtask 
     virtual task packet_input_channel_cov ();
endtask 
     virtual task packet_output_channel_cov ();
endtask 
     virtual task transaction_input_channel_cov ();
endtask 
     virtual task transaction_output_channel_cov ();
endtask 
     virtual task transaction_response_channel_cov ();
endtask 
     virtual task transaction_started ();
endtask 
     virtual task ulpi_register_response ();
endtask 
 endclass 

class dw_vip_usb_device_rvm  extends dw_vip_gasket_rvm ;
     dw_vip_usb_phy_channel  m_oPhyInputChan ;
     dw_vip_usb_packet_channel  m_oPacketInputChan ;
     dw_vip_usb_packet_channel  m_oPacketOutputChan ;
     dw_vip_usb_transaction_channel  m_oTransactionInputChan ;
     dw_vip_usb_transaction_channel  m_oTransactionOutputChan ;
     dw_vip_usb_transaction_channel  m_oTransactionResponseChan ;
     dw_vip_usb_packet  m_oPacketOutputFactory ;
     dw_vip_usb_transaction  m_oTransactionOutputFactory ;
     dw_vip_usb_transaction_snd_exception_list  m_oTransactionSndExceptionListFactory ;
     dw_vip_usb_packet_snd_exception_list  m_oPacketSndExceptionListFactory ;
     dw_vip_usb_transaction  m_oCurrXact ;
     integer  m_nCurrXactCycle ;
     string  m_sChanIdAsString [*] ;
     event  m_evXactStart ;
     event  m_evXactContinue ;
     event  m_evXactEnd ;
     event  m_evPktDone ;
     event  m_evConnectionActive ;
     integer  m_nDeviceDisconnectWpHandle ;
     integer  m_nHostResetDoneWpHandle ;
     integer  m_nHighSpeedResetFail ;
     VmtBooleanEnum  m_enResetDone ;
     integer  m_nHostUtmiAttachWpHandle ;
     integer  m_nHostDeviceAttachWpHandle ;
     integer  m_nHostUlpiAttachWpHandle ;
     integer  m_nDeviceDeviceDetachedWpHandle ;
     integer  m_nDeviceDeviceAttachedWpHandle ;
     integer  m_nADPProbeSuccesfulWpHandle ;
     integer  m_nADPProbeAbortedWpHandle ;
     integer  m_nDeviceDeviceAttachedWpHandle_stateTracking ;
     integer  m_nHostDeviceSpeedWpHandle ;
     integer  m_nDeviceResetDetectedWpHandle ;
     integer  m_nResetCompletedWpHandle ;
     integer  m_nTimersSetWpHandle ;
     integer  m_nUtmiTransceiverResetDoneWpHandle ;
     integer  m_nHNPResponseDoneWpHandle ;
     integer  m_nADeviceDetachedWpHandle ;
     integer  m_nDeviceDisconnectedWpHandle ;
     integer  m_nBPeripheralWpHandle ;
     dw_vip_usb_state  m_oUsbState ;
     VmtBooleanEnum  m_enReceivedPreamblePacket ;
     VmtBooleanEnum  m_enDropNextPreamble ;
     integer  m_nDLSonFSMissingPreInTransactionWpHandle ;
     integer  m_nTokenStartWpHandle ;
     integer  m_nTokenEndWpHandle ;
     integer  m_nExtendedTokenStartWpHandle ;
     integer  m_nExtendedTokenEndWpHandle ;
     integer  m_nSOFStartWpHandle ;
     integer  m_nSOFEndWpHandle ;
     integer  m_nDataStartWpHandle ;
     integer  m_nDataEndWpHandle ;
     integer  m_nHandshakeStartWpHandle ;
     integer  m_nHandshakeEndWpHandle ;
     integer  m_nPreambleStartWpHandle ;
     integer  m_nPreambleEndWpHandle ;
     integer  m_nSplitStartWpHandle ;
     integer  m_nSplitEndWpHandle ;
     integer  m_nIdleStartWpHandle ;
     integer  m_nHandshakeEnd2WpHandle ;
     integer  m_nRcvdDataPacketWpHandle ;
     integer  m_nRcvdHandshakePacketWpHandle ;
     integer  m_nRcvdInvalidPktDataPhaseWpHandle ;
     integer  m_nRcvdInvalidPktHandshakePhaseWpHandle ;
     integer  m_nRcvdInvalidNyetHandshakeWpHandle ;
     integer  m_nRcvdInvaliddErrHandshakeWpHandle ;
     integer  m_nEOPTimeoutWpHandle ;
     integer  m_nEOPTokenTimeoutWpHandle ;
     integer  m_nIdleStateBeforeEOPWpHandle ;
     integer  m_nEndToEndDelayWpHandle ;
     integer  m_nLPMHandshakeTimeoutWpHandle ;
     integer  m_nXmtSOFPktWpHandle ;
     integer  m_nRcvdKeepAliveWpHandle ;
     integer  m_nXmtDataPacketEndWpHandle ;
     integer  m_nULPIRegReadRequestWpHandle ;
     integer  m_nRcvdNonPreambleEOPWpHandle ;
     integer  m_nRcvdInvalidSync ;
     integer  m_nHostDisconectInvalidWpHandle ;
     integer  m_nInvalidCmdInDeviceModeWpHandle ;
     integer  m_nUTMIAttachHSTermWpHandle ;
     integer  m_nUTMIAttachHSXcvrWpHandle ;
     integer  m_nUTMIAttachPhySuspendedWpHandle ;
     integer  m_nHighSpeedDeviceDisconnectWpHandle ;
     integer  m_nInvalidCmdInHostmodeWpHandle ;
     integer  m_nInvalidDriveResumeCmdWpHandle ;
     integer  m_nInvalidHSDisconnectWpHandle ;
     integer  m_nResumeDoneWpHandle ;
     integer  m_nSuspendFailWpHandle ;
     integer  m_nSuspendStateWpHandle ;
     integer  m_nUlpiDetachWpHandle ;
     integer  m_nUtmiDetachWpHandle ;
     integer  m_nVbusPowerOffWpHandle ;
     integer  m_nWrongModeCmdCallWpHandle ;
     integer  m_nPhyDriveInvalidUseWpHandle ;
     integer  m_nInvalidArgWpHandle ;
     integer  m_nCommandNotSupportedWpHandle ;
     integer  m_nSendResponseDoneWpHandle ;
     integer  m_nDatabus168SampledWpHandle ;
     integer  m_nICUSBCommandIgnoredWpHandle ;
     integer  m_nICUSBChangeIgnoredWpHandle ;
     VmtBooleanEnum  m_enConfigUpdateRequested ;
     static integer  USB_MSGID_H_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_USB_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_H_HIGH_SPEED_DEVICE_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_INJECTING_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_PID_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_DEVICE_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_B_DEVICE_SE0_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DATALINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_B_DEVICE_DISCONNECT_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_TOKEN_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_PID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_SUSPEND_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_ARG_NOTIFY_ID ;
     static integer  USB_MSGID_UNKNOWN_PARAMID_SET_CONFIG_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_HIGH_SPEED_DISCONNECT_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_BUFFER_HANDLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CMD_IN_DEVICEMODE_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_PING_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_CMD_HANDLE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_PARAM_HIGH_SPEED_CAPABLE_NOTIFY_ID ;
     static integer  USB_MSGID_MIN_INTER_PKT_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_INTER_PKT_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_SHORT_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_SHORT_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_LONG_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DEVICE_WAKEUP_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DRIVE_RESUME_CMD_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_DATA_PAYLOAD_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_DATA_PAYLOAD_SIZE_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MIN_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MAX_CHIRP_K_DEVICE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_PID_ARG_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_MIN_CHIRP_K_DEVICE_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_RESET_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_FULL_SPEED_AFTER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_OVERALL_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_DATA_LENGTH_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_DATA_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_HANDSHAKE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_SUSPEND_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_INITIATED_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_FOR_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_CHIRP_K_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_CHIRP_KJ_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_CRC5_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_VALID_CRC16_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DEVICE_INITIATED_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_FULL_SPEED_REVERSION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESET_SIGNALING_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_SPLIT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_PREAMBLE_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_DATALINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_VBUS_POWER_OFF_NOTIFY_ID ;
     static integer  USB_MSGID_H_SESS_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DATA_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DATA_PULSING_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VALID_VBUS_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_RESPONSE_NOTIFY_ID ;
     static integer  USB_MSGID_HIGH_SPEED_AFTER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_H_A_DEVICE_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_H_HNP_RESPONSE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_REVERT_TO_FS_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_ROLE_CHANGE_TO_HOST_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_DEVICE_ROLE_CHANGE_TO_PERIPH_NOTIFY_ID ;
     static integer  USB_MSGID_H_FS_REVERSION_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_D_A_DEVICE_DETACHED_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DRIBBLE_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_DRIBBLE_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_IN_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_OUT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SETUP_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PING_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_IN_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_OUT_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_SETUP_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_PING_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_BYTE_BOUNDARY_NOT_ALLIGNED_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_HANDSHAKE_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_DATA_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PING_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_NYET_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_SETUP_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_IN_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_DATA_PID_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_PREAMBLE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_SYNC_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PKT_DATA_PHASE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SOF_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_CRC16_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_INVERSE_PID_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_BIT_STUFF_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_USB_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_BIT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_CRC5_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PID_NOTIFY_ID ;
     static integer  USB_MSGID_END_TO_END_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SOF_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_PKT_HANDSHAKE_PHASE_NOTIFY_ID ;
     static integer  USB_MSGID_PID_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_CRC_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SPLIT_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PREAMBLE_TOKEN_PKT_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SPLIT_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PREAMBLE_TOKEN_NOTIFY_ID ;
     static integer  USB_MSGID_PID_INVERSE_ERROR_X_NOTIFY_ID ;
     static integer  USB_MSGID_VALID_RESET_LOW_FULL_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_INVALID_ERR_HANDSHAKE_NOTIFY_ID ;
     static integer  USB_MSGID_NO_IDLE_STATE_AFTER_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_IDLE_STATE_BEFORE_EOP_NOTIFY_ID ;
     static integer  USB_MSGID_H_TIMER_PARAMS_STABLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_INVALID_RESET_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_RESET_LOW_FULL_COMPLETED_WAITING_FOR_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_RESET_LOW_FULL_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_PREMATURE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_HIGH_SPEED_XCVR_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_HIGH_SPEED_TERM_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_PHY_SUSPENDED_NOTIFY_ID ;
     static integer  USB_MSGID_WRONG_MODE_CMD_CALL_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_XCVRSELECT_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TERMSELECT_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_OPMODE_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TXVALID_DURING_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DATAIN_CHIRPK_NOTIFY_ID ;
     static integer  USB_MSGID_H_CHIRP_K_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_D_HIGH_SPEED_DETECTION_TIMER_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_DATAIN_CHIRPKJ_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_DETACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATABUS16_8_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_TRANSCEIVER_RESET_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_CHANGE_UTMI_DATABUS_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_WAIT_TRANSCEIVER_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_FS_LS_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_TERMSELECT_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_OPMODE_IN_SUSPEND_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATABUS16_8_SAMPLED_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ULPI_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_ULPI_DETACH_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGISTER_RESPONSE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGREAD_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGWRITE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_TRANSCEIVER_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_ARRAY_INDEX_TOO_LARGE_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_SUSPEND_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_WAITING_FOR_SUSPEND_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_H_WAIT_TO_REVERT_TO_HOST_NOTIFY_ID ;
     static integer  USB_MSGID_TA_BIDL_ADIS_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_EXIT_HNP_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGWRITE_READONLY_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_INVALID_REG_ADDR_NOTIFY_ID ;
     static integer  USB_MSGID_AUTO_SUSPEND_IS_DISABLED_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_XCVRSELECT_DURING_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_HANDSHAKE_DURING_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DATA_DURING_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_SPEED_FOR_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_START_SPLIT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_COMPLETE_SPLIT_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_MIN_LINK_DECISION_TIME_NOTIFY_ID ;
     static integer  USB_MSGID_MAX_LINK_DECISION_TIME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_KEEP_ALIVE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_STP_VAL_AT_START_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_STP_BEFORE_CLK_STABLE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_WAIT_FOR_STP_DEASSERT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_XCVR_RESET_NEXT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PWR_UP_SEQ_INITIATED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ABORT_LINK_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ABORT_LINK_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_RCVD_TX_CMD_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_END_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_TXCMD_PID_INVALID_OPMODE_NOTIFY_ID ;
     static integer  USB_MSGID_EOP_J_SUPPRESSED_FOR_DETACH_CABLE_NOTIFY_ID ;
     static integer  USB_MSGID_FSLS_DETACH_CABLE_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_PACKET_SUPPRESSED_FOR_DETACH_CABLE_NOTIFY_ID ;
     static integer  USB_MSGID_DETACH_CABLE_NO_SUPPORT_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_SECOND_CHANGE_NOTIFY_ID ;
     static integer  USB_MGSID_TEST_MODE_BUS_SPEED_WRONG_NOTIFY_ID ;
     static integer  USB_MGSID_TEST_MODE_BUS_NOT_IDLE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_READY_FOR_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_VALID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PAYLOAD_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_PAYLOAD_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHIRP_OPMODE_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_WRONG_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_WAIT_FOR_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_CHECK_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_IS_HS_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_HS_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_READY_FOR_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_FORCE_ENABLE_TOGGLE_HOSTDISC_NOTIFY_ID ;
     static integer  USB_MSGID_TEST_MODE_PACKET_MALFORMED_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_WAIT_FOR_FS_REVERSION_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_FS_REVERSION_OCCURED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_ENTERING_LOW_POWER_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_EXITING_LOW_POWER_MODE_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_STOP_PHY_OUT_CLK_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_START_PHY_OUT_CLK_NOTIFY_ID ;
     static integer  USB_MSGID_H_ATTACH_WAIT_FOR_TERMSELECT_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_ENDED_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_AUTORESUME_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_ENDING_NO_SE0_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_NOT_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_NOT_FS_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_STATUS_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_XCVRSELECT_WRONG_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_PACKET_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_PACKET_RECEIVE_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_FS_XCVR_FOR_LS_PACKETS_IDLE_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_HS_RESET_TIMER_TOO_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_INVALID_SOF_NOTIFY_ID ;
     static integer  USB_MSGID_LS_ON_FS_INVALID_PREAMBLE_NOTIFY_ID ;
     static integer  USB_MSGID_COMMAND_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  USB_MSGID_CONFIGURATION_OVERRIDDEN_NOTIFY_ID ;
     static integer  USB_MSGID_CONFIGURATION_NOT_SUPPORTED_NOTIFY_ID ;
     static integer  USB_MSGID_INTERNAL_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_DRIVE_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_IN_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_IN_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_OUT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_OUT_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_SETUP_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_SETUP_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_PING_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_PING_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_TOKEN_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SOF_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_DATA_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_XMT_HANDSHAKE_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_START_OF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_END_OF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_DATA_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_HANDSHAKE_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_SOF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESET_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_DETECTED_END_TO_END_DELAY_NOTIFY_ID ;
     static integer  USB_MSGID_HIGH_SPEED_RESET_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_RESET_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_PREAMBLE_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_SPLIT_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_REGREAD_REQUEST_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_PREAMBLE_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PACKET_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_SPLIT_PACKET_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_START_SPLIT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_COMPLETE_SPLIT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_INJECT_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_TIMERS_SET_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_SRP_ORDER_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VBUS_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_VBUS_PULSING_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_VBUS_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_SESS_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_CHARGE_VBUS_ASSERTION_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_DISCHARGE_VBUS_NOTIFY_ID ;
     static integer  USB_MSGID_H_DISCHARGE_VBUS_ERROR_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_CHARGE_DISCHARGE_VBUS_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_XCVR_SELECT_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_INVALID_DP_PULL_DOWN_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_SRP_INITIATION_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_FAILED_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_SERIAL_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_H_DETECT_INVALID_DATA_LINE_PULSING_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_STP_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_DATA_VALUE_UNKNOWN_NOTIFY_ID ;
     static integer  USB_MSGID_H_ATTACH_WAIT_FOR_OPMODE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SRP_UNEXPECTED_DP_PULL_DOWN_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_TIMERS_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_ERROR_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_WARNING_EXCEPTION_NOTIFY_ID ;
     static integer  USB_MSGID_RETAIN_USER_VALUES_NOTIFY_ID ;
     static integer  USB_MSGID_RESET_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_SHORT_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_H_VBUS_PULSING_NOT_SUPPORTED_FOR_OTG_REV20_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_PHY_ABORTED_BY_LINK_NOTIFY_ID ;
     static integer  USB_MSGID_ULPI_TRANSACTION_ABORTED_NOTIFY_ID ;
     static integer  USB_MSGID_TL1TOKENRETRY_MIN_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_TL1TOKENRETRY_MAX_TIMER_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1SLEEP_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_TL1RESIDENCY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_RESUME_DETECTED_BEFORE_TL1RESIDENCY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_L1RESUME_CONDITIONS_NOT_MET_NOTIFY_ID ;
     static integer  USB_MSGID_INVALID_FULL_SPEED_TRANSITION_BEFORE_TL1TOKENRETRY_MIN_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_L1_NOT_FULL_SPEED_AT_TL1RESIDENCY_END_NOTIFY_ID ;
     static integer  USB_MSGID_L1SLEEP_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1SLEEP_ENTRY_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_INITIATED_L1RESUME_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_DEVICE_INITIATED_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_RCVD_INVALID_DEVICE_INITIATED_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_EXTENDED_TOKEN_LPM_PKT_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_XMT_EXTENDED_TOKEN_LPM_PKT_END_NOTIFY_ID ;
     static integer  USB_MSGID_H_EXT_TRANSACTION_START_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_DETECTED_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_H_FULL_SPEED_TRANSITION_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_EXT_TOKEN_PKT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_EXT_TOKEN_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_UNSUPPORTED_SUB_PID_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_ILLEGAL_SUB_PID_NOTIFY_ID ;
     static integer  USB_MSGID_EXT_TRANSACTION_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_EXT_TRANSACTION_END_NOTIFY_ID ;
     static integer  USB_MSGID_L1_REMOTE_WAKE_ILLEGAL_TIMER_CONFIGURATION_PROVIDED_NOTIFY_ID ;
     static integer  USB_MSGID_TL1EXITDEVRECOVERY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_H_L1RESUME_K_DRIVE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_CONNECT_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_HSIC_CONNECT_LONG_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_CONNECT_IS_ONE_BYTE_NOTIFY_ID ;
     static integer  USB_MSGID_H_DEVICE_HSIC_ATTACH_BEGIN_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_RESET_START_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_END_OF_RESUME_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_PHY_DRIVE_INVALID_USE_NOTIFY_ID ;
     static integer  USB_MSGID_PHY_DRIVE_STATUS_NOTIFY_ID ;
     static integer  USB_MSGID_UNSUPPORTED_IN_SERIAL_HSIC_USE_NOTIFY_ID ;
     static integer  USB_MSGID_H_UTMI_HSIC_RESUME_CONDITIONS_WAIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_RESUME_DETECTED_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_HSIC_CONNECT_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_UTMI_HSIC_EXTRA_BITS_NOTIFY_ID ;
     static integer  USB_MSGID_D_WAIT_FOR_TL1TOKENRETRY_MIN_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_D_L1SLEEP_ENTRY_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_DRIVE_RESUME_CMD_NOTIFY_ID ;
     static integer  USB_MSGID_SUBPID_MATCH_NOTIFY_ID ;
     static integer  USB_MSGID_SUBPID_MISMATCH_NOTIFY_ID ;
     static integer  USB_MSGID_H_LPM_HANDSHAKE_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_ICUSB_CHANGE_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_EXPECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_TP1_EXPIRED_BAD_VC_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_UNEXPECTED_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_ICUSB_COMMAND_IGNORED_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_TH2_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ICUSB_ICVDD_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_START_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_SUCCESSFUL_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_NOT_SUCCESSFUL_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_ABORTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_REMOTE_ADP_PROBE_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_REMOTE_ADP_PROBE_NOT_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_ADP_PRB_NOT_DETECTED_AFTER_SESSION_END_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_PROBE_CYCLE_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_SENSING_STARTED_NOTIFY_ID ;
     static integer  USB_MSGID_ADP_DSCHG_TIMER_EXPIRED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_HOST_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESUME_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_J_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_INCONSISTENT_CONFIGURATION_OF_TIMER_NOTIFY_ID ;
     static integer  USB_MSGID_H_CHIRPK_NOT_COMPLETED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_ATTACHED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_DETACHED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_DIFF_DEVICE_ADDRESS_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_DIFF_HUB_ADDRESS_NOTIFY_ID ;
     static integer  USB_MSGID_D_A_DEVICE_CONNECT_TIMEOUT_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_FAIL_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CONFIGURATION_IN_ATTACH_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CONFIGURATION_AFTER_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_PARAM_NON_HIGH_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_CHIRPK_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CHIRPK_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_CHIRPJ_WIDTH_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_RESET_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_HANDSHAKE_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_HOSTDISCONNECT_INVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_MIN_CHIRP_WIDTH_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_MAX_CHIRP_WIDTH_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI16_RESUME_TXVALID_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_BUFFER_HANDLE_SEND_RESPONSE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_PING_IN_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_H_INVALID_CMD_IN_HOSTMODE_NOTIFY_ID ;
     static integer  USB_MSGID_D_INVALID_PARAM_LOW_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI16_INVALID_RESUME_K_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI8_INVALID_RESUME_K_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_ATTACH_HIGH_SPEED_XCVR_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_ATTACH_HIGH_SPEED_TERM_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_ATTACH_PHY_SUSPENDED_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_VBUS_OFF_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_DP_DM_SE0_NOTIFY_ID ;
     static integer  USB_MSGID_D_A_DEVICE_CONNECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DRIVE_CHIRPK_NOTIFY_ID ;
     static integer  USB_MSGID_D_CHIRPK_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_CHIRPJ_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_XMT_DEVICE_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_XMT_DEVICE_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_HOST_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_HIGH_SPEED_REVERSION_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_SUSPEND_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_RESPONSE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_DISCONNECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATA_LINE_PULSING_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_VBUS_PULSING_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_DATA_LINE_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_VBUS_PULSING_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_NO_ELEMENT_IN_FIFO_NOTIFY_ID ;
     static integer  USB_MSGID_D_ELEMENT_IN_FIFO_NOTIFY_ID ;
     static integer  USB_MSGID_D_NO_MATCHING_COMPLETE_SPLIT_NOTIFY_ID ;
     static integer  USB_MSGID_D_TURNING_HIGH_SPEED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_IN_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_END_OF_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_SETUP_DATA_PAYLOAD_SIZE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESP_FIFO_OVERFLOW_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_PERIPHERAL_NOTIFY_ID ;
     static integer  USB_MSGID_D_SRP_VBUS_ON_NOTIFY_ID ;
     static integer  USB_MSGID_D_ATTACH_WAIT_FOR_TERMSELECT_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESUME_REBROADCAST_TIMER_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_CONNECT_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_CONNECT_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_D_HSIC_ATTACH_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_D_HSIC_CONNECT_LENGTH_PADDED_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_ATTACH_PENDING_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_ICVDD_THRESHOLD_VALUE_NOTIFY_ID ;
     static integer  USB_MSGID_D_ICUSB_ICVDD_VALUE_EXCEEDS_VDDMAX_NOTIFY_ID ;
     static integer  USB_MSGID_D_RESPONSE_TO_CHIRPK_TIMER_EXPIRED_BEFORE_CHIRPKJ_PAIRS_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_D_CALCULATED_TIMER_EXPIRED_BEFORE_CHIRPKJ_PAIRS_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_D_RECEIVED_LESS_CHIRPKJ_PAIRS_NOTIFY_ID ;
     static integer  USB_MSGID_D_USER_PROGRAMMABLE_HIGH_SPEED_RESET_PARAM_ENABLED_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEVICE_RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT_ANY_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT0_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT1_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT2_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT3_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT4_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT5_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT6_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT7_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT8_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT9_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT10_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT11_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT12_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT13_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT14_NOTIFY_ID ;
     static integer  USB_MSGID_D_TOKEN_RCVD_ENDPOINT15_NOTIFY_ID ;
     static integer  USB_MSGID_D_START_SPLIT_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_D_COMPLETE_SPLIT_RCVD_NOTIFY_ID ;
     static integer  USB_MSGID_D_DEFAULT_RESPONSE_USED_NOTIFY_ID ;
     static integer  USB_MSGID_D_B_PERIPHERAL_NOTIFY_ID ;
     static integer  USB_MSGID_D_SEND_RESPONSE_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_RCVD_NONPREAMBLE_END_OF_PACKET_NOTIFY_ID ;
     static integer  USB_MSGID_D_LS_ON_FS_RCVD_INVALID_PID_NOTIFY_ID ;
     static integer  USB_MSGID_D_LS_ON_FS_MISSING_PRE_IN_RCVD_TRANSACTION_NOTIFY_ID ;
     static integer  USB_MSGID_D_L1SLEEP_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_HOST_L1RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_VALID_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_L1RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_PACKET_RCVD_BEFORE_TL1EXITDEVRECOVERY_TIMER_ELAPSED_NOTIFY_ID ;
     static integer  USB_MSGID_D_XMT_DEVICE_L1RESUME_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_XMT_DEVICE_L1RESUME_END_NOTIFY_ID ;
     static integer  USB_MSGID_D_L1RESUME_DETECTED_SHORT_NOTIFY_ID ;
     static integer  USB_MSGID_D_UTMI_L1RESUME_NOT_DETECTED_AT_TL1HUBREFLECT_NOTIFY_ID ;
     static integer  USB_MSGID_D_FULL_SPEED_REVERSION_DETECTED_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_L1RESUME_K_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_INVALID_LINK_STATE_NOTIFY_ID ;
     static integer  USB_MSGID_D_EOR_SIGNALING_START_NOTIFY_ID ;
     static integer  USB_MSGID_D_EOR_SIGNALING_DONE_NOTIFY_ID ;
     static integer  USB_MSGID_D_DETECTED_UNEXPECTED_SIGNALING_DURING_EOR_NOTIFY_ID ;
     static integer  USB_MSGID_D_DETECTED_HS_TRANSCEIVER_DURING_EOR_NOTIFY_ID ;
     static integer  USB_MSGID_D_DETECTED_BAD_BUS_STATE_DURING_RESUME_NOTIFY_ID ;
     static integer  USB_MSGID_D_RCVD_CORRUPT_PACKET_NOTIFY_ID ;
     task new ();
endtask 
     function getUsbDevice ();
endfunction 
     virtual protected function newTypedCfg ();
endfunction 
     virtual protected function newTypedState ();
endfunction 
     virtual protected function integer newXactSpecificHandle ();
endfunction 
     virtual protected function newTypedOutXact ();
endfunction 
     virtual protected task main_t ();
endtask 
     virtual task start_xactor ();
endtask 
     virtual task reset_xactor ();
endtask 
     virtual protected task mapStaticConfiguration ();
endtask 
     virtual protected task mapDynamicConfiguration ();
endtask 
     virtual protected task mapDynamicTimingConfiguration ();
endtask 
     virtual protected task loadStaticConfiguration ();
endtask 
     virtual protected task loadDynamicConfiguration ();
endtask 
     virtual protected task loadDynamicTimingConfiguration ();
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
     protected task post_phy_input_channel_get ();
endtask 
     protected task post_packet_input_channel_get ();
endtask 
     protected task pre_packet_output_channel_put ();
endtask 
     protected task post_transaction_input_channel_get ();
endtask 
     protected task pre_transaction_output_channel_put ();
endtask 
     protected task post_transaction_response_channel_get ();
endtask 
     protected task transaction_started ();
endtask 
     protected task ulpi_register_response ();
endtask 
     virtual protected task doPostChanGet ();
endtask 
     virtual protected task doPreChanPut ();
endtask 
     local function integer sendXactHostResponse ();
endfunction 
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected function integer mapPhy ();
endfunction 
     virtual protected function bit validPktConfig ();
endfunction 
     virtual protected function integer mapPkt ();
endfunction 
     virtual protected function integer mapXactPkt ();
endfunction 
     virtual protected function integer mapXact ();
endfunction 
     virtual protected task mapToTransaction ();
endtask 
     virtual protected task mapToPkt ();
endtask 
     virtual protected task mapPktToXact ();
endtask 
     virtual protected task mapToXact ();
endtask 
     virtual protected task setMaxActiveChanMgr ();
endtask 
     protected task trackXact ();
endtask 
     protected task trackPkt ();
endtask 
     protected task catchXactMsgByHandle ();
endtask 
     protected task trackInternalState ();
endtask 
     protected task trackRegReadRequest ();
endtask 
     protected task trackNonPreamblePackets ();
endtask 
     protected task trackLowSpeedKeepAlives ();
endtask 
 endclass 


endpackage
