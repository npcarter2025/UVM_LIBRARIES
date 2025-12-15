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

package EthernetTxrx_rvm;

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
     ethernet_xact_false=0,
     ethernet_xact_true=1
} DW_VIP_ETHERNET_ONOFF_ENUM;
typedef enum{
     DW_VIP_ETHERNET_XAUI_I_TYPE,
     DW_VIP_ETHERNET_XAUI_Q_TYPE,
     DW_VIP_ETHERNET_XAUI_T_TYPE,
     DW_VIP_ETHERNET_XAUI_OTHERS_TYPE
} DW_VIP_ETHERNET_XAUI_TX_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_SGMII_C_ORDERED_SET,
     DW_VIP_ETHERNET_SGMII_I_ORDERED_SET,
     DW_VIP_ETHERNET_SGMII_R_ORDERED_SET,
     DW_VIP_ETHERNET_SGMII_S_ORDERED_SET,
     DW_VIP_ETHERNET_SGMII_T_ORDERED_SET,
     DW_VIP_ETHERNET_SGMII_V_ORDERED_SET,
     DW_VIP_ETHERNET_SGMII_D_CODE_GROUP,
     DW_VIP_ETHERNET_SGMII_INVALID_ORDERED_SET
} DW_VIP_ETHERNET_SGMII_ORDERED_SET_TYPE_ENUM;
typedef enum{
     SGMII_CONFIGURATION,
     SGMII_IDLE,
     SGMII_DATA
} DW_VIP_ETHERNET_SGMII_XMIT_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_SGMII_FIRST_BLOCK_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_SECOND_BLOCK_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_LINK_FAILED_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_WAIT_FOR_K_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_RX_K_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_RX_CB_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_RX_CC_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_RX_CD_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_IDLE_D_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_FALSE_CARRIER_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_RX_INVALID_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_START_OF_PACKET_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_EARLY_END_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_RX_DATA_ERROR_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_TRI_OR_RRI_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_TRR_OR_EXTEND_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_RX_DATA_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_EARLY_END_EXT_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_PACKET_BURST_RRS_RECEIVE_STATE,
     DW_VIP_ETHERNET_SGMII_EXTEND_ERR_RECEIVE_STATE
} DW_VIP_ETHERNET_SGMII_RECEIVE_STATE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_SGMII_TRANSMIT_TX_TEST_XMIT_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_IDLE_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_XMIT_DATA_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_START_OF_PACKET_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_TX_DATA_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_END_OF_PACKET_NOEXT_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_EPD2_NOEXT_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_EPD3_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_EXTEND_BY_1_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_END_OF_PACKET_EXT_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CARRIER_EXTEND_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_START_ERROR_ORDERED_SET_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_TX_DATA_ERROR_ORDERED_SET_STATE
} DW_VIP_ETHERNET_SGMII_TRANSMIT_ORDERED_SET_STATE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_SGMII_TRANSMIT_INIT_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_SPECIAL_GO_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_DATA_GO_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_IDLE_DISPARITY_WRONG_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_IDLE_I1B_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_IDLE_DISPARITY_OK_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_IDLE_I2B_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_C1A_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_C1B_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_C1C_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_C1D_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_C2A_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_C2B_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_C2C_CODE_GROUP_STATE,
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CONFIGURATION_C2D_CODE_GROUP_STATE
} DW_VIP_ETHERNET_SGMII_TRANSMIT_CODE_GROUP_STATE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_SGMII_LOSS_OF_SYNC_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_COMMA_DETECT_1_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_ACQUIRE_SYNC_1_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_COMMA_DETECT_2_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_ACQUIRE_SYNC_2_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_COMMA_DETECT_3_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_SYNC_ACQUIRED_1_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_SYNC_ACQUIRED_2_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_SYNC_ACQUIRED_2A_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_SYNC_ACQUIRED_3_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_SYNC_ACQUIRED_3A_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_SYNC_ACQUIRED_4_SYNCHRO_STATE,
     DW_VIP_ETHERNET_SGMII_SYNC_ACQUIRED_4A_SYNCHRO_STATE
} DW_VIP_ETHERNET_SGMII_SYNCHRO_STATE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_SGMII_LINK_FAIL_SYNC_STATUS,
     DW_VIP_ETHERNET_SGMII_LINK_OK_SYNC_STATUS
} DW_VIP_ETHERNET_SGMII_SYNC_STATUS_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_AN_BASE_PAGE,
     DW_VIP_ETHERNET_AN_MESSAGE_PAGE,
     DW_VIP_ETHERNET_AN_UNFORMATTED_PAGE
} DW_VIP_ETHERNET_AN_PAGE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_SGMII_AN_ENABLE_STATE,
     DW_VIP_ETHERNET_SGMII_AN_RESTART_STATE,
     DW_VIP_ETHERNET_SGMII_AN_DISABLE_LINK_OK_STATE,
     DW_VIP_ETHERNET_SGMII_AN_ABILITY_DETECT_STATE,
     DW_VIP_ETHERNET_SGMII_AN_ACKNOWLEDGE_DETECT_STATE,
     DW_VIP_ETHERNET_SGMII_AN_COMPLETE_ACKNOWLEDGE_STATE,
     DW_VIP_ETHERNET_TBI_AN_NEXT_PAGE_WAIT_STATE,
     DW_VIP_ETHERNET_SGMII_AN_IDLE_DETECT_STATE,
     DW_VIP_ETHERNET_SGMII_AN_LINK_OK_STATE
} DW_VIP_ETHERNET_SGMII_AN_STATE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_BACKPLANE_AN_BASE_PAGE,
     DW_VIP_ETHERNET_BACKPLANE_AN_MESSAGE_PAGE,
     DW_VIP_ETHERNET_BACKPLANE_AN_UNFORMATTED_PAGE
} DW_VIP_ETHERNET_BACKPLANE_AN_PAGE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_BACKPLANE_TRANSMIT_IDLE,
     DW_VIP_ETHERNET_BACKPLANE_TRANSMIT_DELIMITER,
     DW_VIP_ETHERNET_BACKPLANE_TRANSMIT_REMAINING_ACK,
     DW_VIP_ETHERNET_BACKPLANE_TRANSMIT_COUNT_ACK,
     DW_VIP_ETHERNET_BACKPLANE_TRANSMIT_ABILITY,
     DW_VIP_ETHERNET_BACKPLANE_TRANSMIT_CLOCK_BIT,
     DW_VIP_ETHERNET_BACKPLANE_TRANSMIT_DATA_BIT
} DW_VIP_ETHERNET_BACKPLANE_AN_TRANSMIT_STATE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_BACKPLANE_RECEIVE_IDLE,
     DW_VIP_ETHERNET_BACKPLANE_RECEIVE_DELIMTER_DETECT,
     DW_VIP_ETHERNET_BACKPLANE_RECEIVE_DME_CAPTURE,
     DW_VIP_ETHERNET_BACKPLANE_RECEIVE_DME_CLOCK,
     DW_VIP_ETHERNET_BACKPLANE_RECEIVE_DME_DATA_0,
     DW_VIP_ETHERNET_BACKPLANE_RECEIVE_DME_DATA_1
} DW_VIP_ETHERNET_BACKPLANE_AN_RECEIVE_STATE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_BACKPLANE_ABILITY_DETECT,
     DW_VIP_ETHERNET_BACKPLANE_TRANSMIT_DISABLE,
     DW_VIP_ETHERNET_BACKPLANE_PARALLEL_DETECTION_FAULT,
     DW_VIP_ETHERNET_BACKPLANE_ACKNOWLEDGE_DETECT,
     DW_VIP_ETHERNET_BACKPLANE_LINK_STATUS_CHECK,
     DW_VIP_ETHERNET_BACKPLANE_COMPLETE_ACK,
     DW_VIP_ETHERNET_BACKPLANE_AN_ENABLE,
     DW_VIP_ETHERNET_BACKPLANE_AN_GOOD,
     DW_VIP_ETHERNET_BACKPLANE_AN_GOOD_CHECK,
     DW_VIP_ETHERNET_BACKPLANE_AN_NEXT_PAGE_WAIT
} DW_VIP_ETHERNET_BACKPLANE_AN_ARBITRATION_STATE_TYPE_ENUM;
typedef enum{
     DW_VIP_ETHERNET_BACKPLANE_AN_MV_DELIMITER,
     DW_VIP_ETHERNET_BACKPLANE_AN_CLOCK_BIT,
     DW_VIP_ETHERNET_BACKPLANE_AN_DATA_BIT
} DW_VIP_ETHERNET_BACKPLANE_AN_TD_ANEG_TYPE_ENUM;
typedef enum{
     XGMII_IDLE_STATE,
     XGMII_IPG_STATE,
     XGMII_FRAME_STATE
} XgmiiStateEnum;
typedef enum{
     DW_VIP_ETHERNET_10GBASEKR_LOCK_INIT_STATE,
     DW_VIP_ETHERNET_10GBASEKR_RESET_CNT_STATE,
     DW_VIP_ETHERNET_10GBASEKR_TEST_SH_STATE,
     DW_VIP_ETHERNET_10GBASEKR_VALID_SH_STATE,
     DW_VIP_ETHERNET_10GBASEKR_INVALID_SH_STATE,
     DW_VIP_ETHERNET_10GBASEKR_64_GOOD_STATE,
     DW_VIP_ETHERNET_10GBASEKR_SLIP_STATE
} DW_VIP_ETHERNET_10GBASEKR_SYNC_STATES;
typedef enum{
     DW_VIP_ETHERNET_RX_INIT_STATE,
     DW_VIP_ETHERNET_RX_C_STATE,
     DW_VIP_ETHERNET_RX_D_STATE,
     DW_VIP_ETHERNET_RX_T_STATE,
     DW_VIP_ETHERNET_RX_E_STATE
} DW_VIP_ETHERNET_10GBASEKR_RX_STATES;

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
typedef class dw_vip_ethernet_shared_enums ;
typedef class dw_vip_ethernet_an_base_page ;
typedef class dw_vip_ethernet_link_transaction ;
typedef class dw_vip_ethernet_link_transaction_channel ;
typedef class dw_vip_ethernet_single_port_txrx_configuration ;
typedef class dw_vip_ethernet_single_port_system_configuration ;
typedef class dw_vip_ethernet_system_configuration ;
typedef class dw_vip_ethernet_txrx_configuration ;
typedef class dw_vip_ethernet_transaction ;
typedef class dw_vip_ethernet_transaction_channel ;
typedef class dw_vip_ethernet_xactor_state ;
typedef class dw_vip_ethernet_txrx_transaction_exception ;
typedef class dw_vip_ethernet_txrx_transaction_exception_list ;
typedef class dw_vip_ethernet_link_transaction_exception ;
typedef class dw_vip_ethernet_link_transaction_exception_list ;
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
typedef class VmtUtilsTemp ;
typedef class EthernetUtils ;
typedef class EthernetConfiguration ;
typedef class EthernetTxConfig ;
typedef class EthernetRxConfig ;
typedef class EthernetBitVectorArg48 ;
typedef class EthernetBitVectorArg12 ;
typedef class EthernetConfigParam ;
typedef class EthernetLinkMsg ;
typedef class EthernetProtocolError ;
typedef class EthernetLinkStatus ;
typedef class EthernetPauseTimer ;
typedef class EthernetFrame ;
typedef class EthernetFrameAddrHeader ;
typedef class EthernetFrameTypeHeader ;
typedef class EthernetFrameQTagPrefix ;
typedef class EthernetFrameMacControlOpCode ;
typedef class EthernetFrameDataAndFcs ;
typedef class EthernetFrameList ;
typedef class EthernetPTPModule ;
typedef class EthernetPTPSystemTimer ;
typedef class EthernetPTPRegister ;
typedef class EthernetPTPSyncIntervalTimer ;
typedef class EthernetTransmitter ;
typedef class EthernetRsWord ;
typedef class EthernetCodeGroupName ;
typedef class EthernetXgmiiFrame ;
typedef class Ethernet8b10bCodec ;
typedef class EthernetXauiEncoder ;
typedef class EthernetGenericPrbs ;
typedef class EthernetPrbs7Randomizer ;
typedef class EthernetXauiTransmitSm ;
typedef class EthernetXauiTransmitter ;
typedef class EthernetRxauiTransmitter ;
typedef class EthernetRxauiReceiver ;
typedef class EthernetReceiver ;
typedef class EthernetReceptionStatistics ;
typedef class EthernetMulticastGroupAddrList ;
typedef class EthernetQtagList ;
typedef class EthernetGmiiFrame ;
typedef class EthernetMiiFrame ;
typedef class EthernetRsGmiiRxOctet ;
typedef class EthernetSgmiiReceiveSm ;
typedef class EthernetSgmiiTransmitOrderedSetSm ;
typedef class EthernetSgmiiTransmitCodeGroupSm ;
typedef class EthernetSgmiiTransmitter ;
typedef class EthernetSgmiiDeserializer ;
typedef class EthernetSynchroBuffer ;
typedef class EthernetSgmiiSynchroSm ;
typedef class EthernetSgmiiReceiver ;
typedef class EthernetAnPage ;
typedef class EthernetAnError ;
typedef class EthernetSgmiiAutonegotiationSm ;
typedef class EthernetBackplaneAnPage ;
typedef class EthernetBackplaneAnError ;
typedef class EthernetBackplaneAnSm ;
typedef class EthernetRgmiiTransmitter ;
typedef class EthernetRmiiTransmitter ;
typedef class EthernetRgmiiReceiver ;
typedef class EthernetRmiiReceiver ;
typedef class Ethernet10GBaseKRTransmitter ;
typedef class EthernetGmiiTransmitter ;
typedef class EthernetQsgmiiTransmitter ;
typedef class Ethernet10GBaseKRSyncSm ;
typedef class Ethernet10GBaseKRReceiver ;
typedef class Ethernet10GBaseKRDecoder ;
typedef class Ethernet10GBaseKRDeserializer ;
typedef class Ethernet10GBaseKRReceiveSm ;
typedef class EthernetTxrxImplementation ;
typedef class EthernetTxrxBitVectorArg48 ;
typedef class EthernetTxrxBitVectorArg24 ;
typedef class EthernetTxrxBitVectorArg16 ;
typedef class EthernetTxrxCommand ;
typedef class EthernetTxrxSetConfigParamQsgmiiCommand ;
typedef class EthernetTxrxGetConfigParamQsgmiiCommand ;
typedef class EthernetTxrxIdleCommand ;
typedef class EthernetTxrxSetMacAddrQsgmiiCommand ;
typedef class EthernetTxrxGetMacAddrQsgmiiCommand ;
typedef class EthernetTxrxSetMacAddrCommand ;
typedef class EthernetTxrxGetMacAddrCommand ;
typedef class EthernetTxrxSetFrameFieldCommand ;
typedef class EthernetTxrxGetFrameFieldCommand ;
typedef class EthernetTxrxSetFrameAttributeCommand ;
typedef class EthernetTxrxGetFrameAttributeCommand ;
typedef class EthernetTxrxInitFrameDataCommand ;
typedef class EthernetTxrxSetFrameDataCommand ;
typedef class EthernetTxrxGetFrameDataCommand ;
typedef class EthernetTxrxGetErrorStatusCommand ;
typedef class EthernetTxrxGetErrorInfoCommand ;
typedef class EthernetTxrxNewFrameQsgmiiCommand ;
typedef class EthernetTxrxNewFrameCommand ;
typedef class EthernetTxrxCopyFrameCommand ;
typedef class EthernetTxrxDeleteFrameCommand ;
typedef class EthernetTxrxAddGroupAddrQsgmiiCommand ;
typedef class EthernetTxrxDeleteGroupAddrQsgmiiCommand ;
typedef class EthernetTxrxReadGroupAddrQsgmiiCommand ;
typedef class EthernetTxrxQueryGroupAddrQsgmiiCommand ;
typedef class EthernetTxrxAddGroupAddrCommand ;
typedef class EthernetTxrxDeleteGroupAddrCommand ;
typedef class EthernetTxrxReadGroupAddrCommand ;
typedef class EthernetTxrxQueryGroupAddrCommand ;
typedef class EthernetTxrxAddQtagValueCommand ;
typedef class EthernetTxrxGetReceptionStatisticsCommand ;
typedef class EthernetTxrxGetCsmacdStatisticsCommand ;
typedef class EthernetTxrxSetCsmacdControlCommand ;
typedef class EthernetTxrxGeneratePauseFrameQsgmiiCommand ;
typedef class EthernetTxrxGeneratePauseFrameCommand ;
typedef class EthernetTxrxInjectXgmiiErrorCommand ;
typedef class EthernetTxrxInjectGmiiErrorCommand ;
typedef class EthernetTxrxInjectMiiErrorCommand ;
typedef class EthernetTxrxInjectXauiErrorCommand ;
typedef class EthernetTxrxInjectRxauiErrorCommand ;
typedef class EthernetTxrxInject10GBaseKx4ErrorCommand ;
typedef class EthernetTxrxInjectSgmiiErrorCommand ;
typedef class EthernetTxrxInjectTbiErrorCommand ;
typedef class EthernetTxrxInjectQsgmiiErrorCommand ;
typedef class EthernetTxrxInject1000BaseKxErrorCommand ;
typedef class EthernetTxrxInjectRtbiErrorCommand ;
typedef class EthernetTxrxTransmitQsgmiiCommand ;
typedef class EthernetTxrxTransmitCommand ;
typedef class EthernetTxrxGenerateFaultCommand ;
typedef class EthernetTxrxInsertLinkMsgCommand ;
typedef class EthernetTxrxGetLinkMsgInfoCommand ;
typedef class EthernetTxrxInjectSmiiErrorCommand ;
typedef class EthernetTxrxSetPageAttributeCommand ;
typedef class EthernetTxrxSetPageFieldQsgmiiCommand ;
typedef class EthernetTxrxSetPageFieldCommand ;
typedef class EthernetTxrxGetPageAttributeCommand ;
typedef class EthernetTxrxGetPageFieldQsgmiiCommand ;
typedef class EthernetTxrxGetPageFieldCommand ;
typedef class EthernetTxrxInjectAnErrorCommand ;
typedef class EthernetTxrxGetAnErrorInfoCommand ;
typedef class EthernetTxrxAnRestartQsgmiiCommand ;
typedef class EthernetTxrxAnRestartCommand ;
typedef class EthernetTxrxAnAbortCommand ;
typedef class EthernetTxrxGetPhyStatusCommand ;
typedef class EthernetTxrxCreatePTPMsgCommand ;
typedef class EthernetTxrxGetPTPTimestampCommand ;
typedef class EthernetTxrxInject10GBaseKRErrorCommand ;
typedef class EthernetTxrxGenerateLpIdleCommand ;
typedef class EthernetTxrxInternal ;
typedef class EthernetTxrx ;
typedef class dw_vip_ethernet_txrx_rvm_callbacks ;
typedef class dw_vip_ethernet_txrx_rvm ;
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

class dw_vip_ethernet_shared_enums  ;
     typedef enum{
          ONE_GIG=2,
          HUNDRED_MB=1,
          TEN_MB=0
     } speed_of_op_enum;
 endclass 

class dw_vip_ethernet_an_base_page  extends dw_vip_data ;
     typedef enum{
          LINK_OK=0,
          OFFLINE=1,
          LINK_FAILURE=2,
          AN_ERROR=3
     } an_remote_fault_type_enum;
     typedef enum{
          KX=0,
          KX4=1,
          KR=2
     } backplane_an_technology_ability_enum;
     dw_vip_ethernet_txrx_configuration  m_oTxrxCfg ;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     rand VmtBooleanEnum  m_enBackplaneAnFECAbility ;
     rand VmtBooleanEnum  m_enBackplaneAnFECRequest ;
     rand VmtBooleanEnum  m_enBackplaneAnPauseAbility ;
     rand VmtBooleanEnum  m_enBackplaneAnAsmDirAbility ;
     rand VmtBooleanEnum  m_enBackplaneRemoteFault ;
     rand VmtBooleanEnum  m_enBackplaneNextPageAbility ;
     rand backplane_an_technology_ability_enum  m_enBackplaneAnTechnologyAbilityType ;
     rand VmtBooleanEnum  m_enAnFullDuplexAbility ;
     rand VmtBooleanEnum  m_enAnHalfDuplexAbility ;
     rand VmtBooleanEnum  m_enAnPauseAbility ;
     rand VmtBooleanEnum  m_enAnAsmDirAbility ;
     rand an_remote_fault_type_enum  m_enRemoteFaultType ;
     rand VmtBooleanEnum  m_enFullDuplexMode ;
     rand VmtBooleanEnum  m_enLinkUp ;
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

class dw_vip_ethernet_link_transaction  extends dw_vip_data ;
     typedef enum{
          FAULT_SIGNALING,
          TBI_AUTONEGOTIATION,
          SGMII_AUTONEGOTIATION,
          BACKPLANE_AUTONEGOTIATION,
          LP_IDLE
     } link_transaction_type_enum;
     typedef enum{
          LOCAL_FAULT=0,
          REMOTE_FAULT=1,
          RESERVED_SEQUENCE=2
     } fault_type_enum;
     typedef enum{
          UNFORMATTED_NEXT_PAGE=0,
          MESSAGE_NEXT_PAGE=1
     } an_next_page_type_enum;
     typedef enum{
          BACKPLANE_UNFORMATTED_NEXT_PAGE=0,
          BACKPLANE_MESSAGE_NEXT_PAGE=1
     } backplane_an_next_page_type_enum;
     static vmm_log  m_oSharedLog ;
     dw_vip_exception_list  m_oExceptionList ;
     dw_vip_ethernet_txrx_configuration  m_oTxrxCfg ;
     vmm_log  log ;
     rand link_transaction_type_enum  m_enKind ;
     rand fault_type_enum  m_enFaultType ;
     rand bit [23:0] m_bvReservedSequenceValue ;
     rand integer  m_nFaultDuration ;
     rand integer  m_nLpIdleDuration ;
     rand dw_vip_ethernet_an_base_page  m_oAnBasePage ;
     rand integer  m_nAnNumNextPages ;
     rand integer  m_nBackplaneAnNumNextPages ;
     rand an_next_page_type_enum  m_envAnNextPageType [*] ;
     rand backplane_an_next_page_type_enum  m_envBackplaneAnNextPageType [*] ;
     rand bit [10:0] m_bvvAnNextPageCode [*] ;
     rand bit [10:0] m_bvvBackplaneAnNextPageCode [*] ;
     rand integer  m_iQsgmiiPortNum ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     task pre_randomize ();
endtask 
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

class dw_vip_ethernet_link_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_ethernet_single_port_txrx_configuration  extends dw_vip_data ;
     typedef enum{
          MAC=0,
          PHY=1
     } common_interface_comp_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_ethernet_single_port_system_configuration  m_oSysCfg ;
     rand bit [47:0] m_bvMacAddr ;
     rand bit [11:0] m_bvMacVid ;
     rand common_interface_comp_enum  m_enCommonInterfaceComp ;
     rand bit [2:0] m_bvDefaultPriority ;
     rand bit  m_bDefaultCfi ;
     rand VmtBooleanEnum  m_enPromiscuousStatus ;
     rand integer  m_nNbrOfGroupAddr ;
     rand bit [47:0] m_bvvGroupAddr [*] ;
     rand bit [15:0] m_bvAutoPauseQuanta ;
     rand integer  m_nAttemptLimit ;
     rand integer  m_nBackoffLimit ;
     rand integer  m_nJamSize ;
     rand bit [7:0] m_bvJamValue ;
     rand VmtBooleanEnum  m_enNoRetryOnCollision ;
     rand integer  m_nDeferCrsMonitor ;
     rand integer  m_nMaxDeferTime ;
     rand integer  m_nTxDelayCrsToTxEn ;
     rand integer  m_nRxDelayCrsAfterRxDvHigh ;
     rand integer  m_nRxDelayCrsAfterRxDvLow ;
     rand integer  m_nDelayToColl ;
     rand dw_vip_ethernet_link_transaction  m_oAnPagesAutoResponseInit ;
     task new ();
endtask 
     task pre_randomize ();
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

class dw_vip_ethernet_single_port_system_configuration  extends dw_vip_data ;
     typedef enum{
          XGMII=0,
          XAUI=2,
          SMII=1,
          GMII=4,
          SGMII=6,
          RGMII=8,
          TBI=7,
          MII=3,
          RMII=9,
          BACKPLANE_KR=12,
          BACKPLANE_KX=10,
          QSGMII=13
     } interface_type_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     integer  m_nNumofQtags ;
     bit [15:0] m_bvvQtagList [*] ;
     rand dw_vip_ethernet_single_port_txrx_configuration  m_oTxPortCfg ;
     rand dw_vip_ethernet_single_port_txrx_configuration  m_oRxPortCfg ;
     rand interface_type_enum  m_enInterfaceType ;
     rand integer  m_nMaxFrameSize ;
     rand integer  m_nMaxJumboFrameSize ;
     rand integer  m_nMinIpgLength ;
     rand VmtBooleanEnum  m_en64BytesMinTaggedDataFrameSize ;
     rand VmtBooleanEnum  m_enFullDuplexMode ;
     rand VmtBooleanEnum  m_enBurstMode ;
     rand integer  m_nSlotTime ;
     rand integer  m_nBurstLimit ;
     rand integer  m_nANLinkTimer ;
     rand integer  m_nANTimeout ;
     task new ();
endtask 
     task pre_randomize ();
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
     local function bit isValidPortCfg ();
endfunction 
 endclass 

class dw_vip_ethernet_system_configuration  extends dw_vip_data ;
     typedef enum{
          XGMII=0,
          XAUI=2,
          RXAUI=14,
          SMII=1,
          GMII=4,
          SGMII=6,
          RGMII=8,
          TBI=7,
          MII=3,
          RMII=9,
          RTBI=5,
          BACKPLANE_KR=12,
          BACKPLANE_KX=10,
          BACKPLANE_KX4=11,
          QSGMII=13
     } interface_type_enum;
     typedef enum{
          PTP_USER=2,
          PTP_AUTO=1,
          PTP_DISABLED=3
     } ptp_enable_enum;
     typedef enum{
          RXAUI_SERIAL=0,
          RXAUI_PARALLEL=1
     } rxaui_mode_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     integer  m_nNumofQtags ;
     bit [15:0] m_bvvQtagList [*] ;
     rand dw_vip_ethernet_txrx_configuration  m_oTxPortCfg ;
     rand dw_vip_ethernet_txrx_configuration  m_oRxPortCfg ;
     rand dw_vip_ethernet_single_port_system_configuration  m_oPortSysCfg [4] ;
     rand VmtBooleanEnum  m_enScramblerBypass ;
     rand rxaui_mode_enum  m_enRxauiMode ;
     rand interface_type_enum  m_enInterfaceType ;
     rand integer  m_nMaxFrameSize ;
     rand integer  m_nMaxJumboFrameSize ;
     rand integer  m_nMinIpgLength ;
     rand bit [7:0] m_bvSmiiTxControl ;
     rand bit [7:0] m_bvSmiiRxControl ;
     rand VmtBooleanEnum  m_en64BytesMinTaggedDataFrameSize ;
     rand VmtBooleanEnum  m_enFullDuplexMode ;
     rand VmtBooleanEnum  m_enBurstMode ;
     rand integer  m_nSlotTime ;
     rand integer  m_nBurstLimit ;
     rand integer  m_nANLinkTimer ;
     rand integer  m_nANTimeout ;
     rand integer  m_nBackplaneANLinkTimer ;
     rand integer  m_nBackplaneANLinkFailInhibitTimer ;
     VmtBooleanEnum  m_enBackplaneANParallelDetectionEnable ;
     rand integer  m_nBackplaneANWaitTimer ;
     rand integer  m_nBackplaneANTimeout ;
     rand ptp_enable_enum  m_enPTPEnable ;
     rand VmtBooleanEnum  m_enLpModeEnable ;
     rand integer  m_nLpModeWakeupTime ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     task post_randomize ();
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
     local function bit isValidPortCfg ();
endfunction 
 endclass 

class dw_vip_ethernet_txrx_configuration  extends dw_vip_data ;
     typedef enum{
          MII_GMII_MAC=0,
          MII_GMII_PHY=1
     } mii_gmii_interface_comp_enum;
     typedef enum{
          SMII_MAC2MAC_MASTER=0,
          SMII_MAC2MAC_SLAVE=1,
          SMII_MAC2PHY=2,
          SMII_PHY=3
     } smii_interface_comp_enum;
     typedef enum{
          SGMII_MAC=0,
          SGMII_PHY=1
     } sgmii_interface_comp_enum;
     typedef enum{
          MAC=0,
          PHY=1
     } common_interface_comp_enum;
     typedef enum{
          X7_X3_1=0,
          X7_X6_1=1
     } prbs_polynomial_enum;
     typedef enum{
          PTP_SLAVE=2,
          PTP_MASTER=1
     } ptp_mode_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_ethernet_system_configuration  m_oSysCfg ;
     rand bit [47:0] m_bvMacAddr ;
     rand bit [11:0] m_bvMacVid ;
     rand smii_interface_comp_enum  m_enSmiiInterfaceComp ;
     rand mii_gmii_interface_comp_enum  m_enMiiGmiiInterfaceComp ;
     rand sgmii_interface_comp_enum  m_enSgmiiInterfaceComp ;
     rand common_interface_comp_enum  m_enCommonInterfaceComp ;
     rand dw_vip_ethernet_single_port_txrx_configuration  m_oPortTxrxCfg [4] ;
     rand bit [2:0] m_bvDefaultPriority ;
     rand bit  m_bDefaultCfi ;
     rand VmtBooleanEnum  m_enPromiscuousStatus ;
     rand integer  m_nNbrOfGroupAddr ;
     rand bit [47:0] m_bvvGroupAddr [*] ;
     rand bit [15:0] m_bvAutoPauseQuanta ;
     rand prbs_polynomial_enum  m_enPrbsPolynomial ;
     rand integer  m_nAttemptLimit ;
     rand integer  m_nBackoffLimit ;
     rand integer  m_nJamSize ;
     rand bit [7:0] m_bvJamValue ;
     rand VmtBooleanEnum  m_enNoRetryOnCollision ;
     rand integer  m_nDeferCrsMonitor ;
     rand integer  m_nMaxDeferTime ;
     rand integer  m_nTxDelayCrsToTxEn ;
     rand integer  m_nRxDelayCrsAfterRxDvHigh ;
     rand integer  m_nRxDelayCrsAfterRxDvLow ;
     rand integer  m_nDelayToColl ;
     rand integer  m_nEwrapDelay ;
     rand integer  m_nNonAlignmentSkew ;
     rand bit [9:0] m_bvNonAlignmentInitialValue ;
     rand dw_vip_ethernet_link_transaction  m_oAnPagesAutoResponseInit ;
     rand VmtBooleanEnum  m_enLinkUp ;
     rand integer  m_nCrsDvToggleLimit ;
     rand ptp_mode_enum  m_enPTPMode ;
     rand VmtBooleanEnum  m_enPTPFollowupEnable ;
     rand integer  m_nPTPSyncMsgInterval ;
     rand integer  m_nPTPSystemTimerValue ;
     integer  m_nPTPSystemTimerIncrementValue ;
     integer  m_nLpClockHaltInterval ;
     task new ();
endtask 
     task pre_randomize ();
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

class dw_vip_ethernet_transaction  extends dw_vip_data ;
     typedef enum{
          UNTAGGED_DATA_FRAME=1,
          UNTAGGED_PAUSE_CONTROL_FRAME=2,
          UNTAGGED_RESERVED_CONTROL_FRAME=3,
          UNTAGGED_JUMBO_FRAME=4,
          VLAN_TAGGED_DATA_FRAME=5,
          VLAN_TAGGED_PAUSE_CONTROL_FRAME=6,
          VLAN_TAGGED_RESERVED_CONTROL_FRAME=7,
          VLAN_TAGGED_JUMBO_FRAME=8,
          PRIORITY_TAGGED_DATA_FRAME=9,
          PRIORITY_TAGGED_PAUSE_CONTROL_FRAME=10,
          PRIORITY_TAGGED_RESERVED_CONTROL_FRAME=11,
          PRIORITY_TAGGED_JUMBO_FRAME=12
     } frame_type_enum;
     typedef enum{
          NON_PTP_FRAME,
          PTP_SYNC_MSG=0,
          PTP_FOLLOWUP_MSG=2,
          PTP_DELAY_REQ_MSG=1,
          PTP_DELAY_RESP_MSG=3
     } msg_type_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     dw_vip_exception_list  m_oExceptionList ;
     dw_vip_ethernet_txrx_configuration  m_oDefaultCfg ;
     integer  m_nPreambleLength ;
     integer  m_nPadLength ;
     rand bit [15:0] m_bvLengthType ;
     integer  m_iFrameHandle ;
     integer  m_nFrameSize ;
     bit [31:0] m_bvCrc ;
     bit [15:0] m_bvQtag ;
     rand integer  m_iQsgmiiPortNum ;
     rand frame_type_enum  m_enFrameType ;
     rand integer  m_nIpgLength ;
     rand bit [47:0] m_bvDestAddr ;
     rand bit [47:0] m_bvSrcAddr ;
     rand bit [2:0] m_bvPriority ;
     rand bit  m_bCfi ;
     rand bit [11:0] m_bvVid ;
     rand bit [15:0] m_bvMacControlOpcode ;
     rand bit [15:0] m_bvPauseQuanta ;
     rand msg_type_enum  m_enPTPMsgType ;
     bit [63:0] m_bvPTPMsgTimestamp ;
     bit [63:0] m_bvPTPTxrxTimestamp ;
     rand integer  m_nDataLength ;
     rand bit [7:0] m_bvvData [*] ;
     rand bit [7:0] m_bvRsvdIpgChar ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function integer default_constraint_mode ();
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
     function bit calculateCrc ();
endfunction 
     local task queryQtagList ();
endtask 
     function integer getPTPMsgType ();
endfunction 
 endclass 

class dw_vip_ethernet_transaction_channel  extends vmm_channel_class ;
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

class dw_vip_ethernet_xactor_state  extends dw_vip_data ;
     typedef enum{
          RGMII_IN_BAND_STATUS
     } state_type_enum;
     typedef enum{
          FREQ_2500KHZ=0,
          FREQ_25MHZ=1,
          FREQ_125MHZ=2
     } clock_speed_enum;
     static vmm_log  m_oSharedLog ;
     vmm_log  log ;
     state_type_enum  m_enKind ;
     VmtBooleanEnum  m_enLinkUp ;
     clock_speed_enum  m_enClkSpeed ;
     VmtBooleanEnum  m_enFullDuplexMode ;
     task new ();
endtask 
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

class dw_vip_ethernet_txrx_transaction_exception  extends dw_vip_exception ;
     typedef enum{
          LESS_IPG=0,
          UNDERSIZE_FRAME=12,
          OVERSIZE_FRAME=13,
          PREAMBLE_LENGTH=1,
          PREAMBLE_CONTENT=2,
          LENGTH_TYPE,
          PAUSE_FRAME_DEST_ADDR=14,
          PAD_LENGTH=17,
          CRC=8,
          TERMINATION=5,
          START_CHAR_LANE=3,
          SFD_LANE=4,
          CONTROL_FRAME_SIZE=11,
          FALSE_CARRIER_INDICATION=47,
          IPG_RESERVED=43,
          DATA=44,
          ALIGNMENT=48,
          EXTENSION_LENGTH=39,
          CARRIER_EXTEND=46,
          ERROR_CODE_GROUP_IN_FRAME=33,
          ERROR_CODE_GROUP_IN_IPG=32,
          RUNNING_DISPARITY_ERROR_IN_FRAME=31,
          RUNNING_DISPARITY_ERROR_IN_IPG=30,
          REPLACE_CODE_GROUP_NAME_IN_FRAME=27,
          REPLACE_CODE_GROUP_NAME_IN_IPG=26,
          REPLACE_CODE_GROUP_VALUE_IN_FRAME=29,
          REPLACE_CODE_GROUP_VALUE_IN_IPG=28,
          REPLACE_R_CODEWORD=67,
          REPLACE_S_CODEWORD=65,
          REPLACE_T_CODEWORD=66,
          ERROR_CHAR_IN_IPG=15,
          ERROR_CHAR_IN_FRAME=16,
          INVALID_CODE_GROUP_IN_FRAME=35,
          INVALID_CODE_GROUP_IN_IPG=34,
          INVALID_CHAR_IN_IPG=6,
          INVALID_START_ORDERED_SET=36,
          INVALID_TERMINATE_ORDERED_SET=37,
          INVALID_ORDERED_SET=38,
          A_SPACING_ERROR=41,
          LOSS_OF_ALIGNMENT=40,
          LOSS_OF_SYNCHRONIZATION,
          MAC2MAC=18,
          SPEED_CONFIG=19,
          DUPLEX_CONFIG=20,
          LINK_CONFIG=21,
          JABBER=22,
          INVALID_UPPER_NIBBLE=23,
          FCD=24,
          INCORRECT_BIT_VALUE=25,
          COLLISION_FRAGMENT=68,
          SYNC=69,
          BLOCK_TYPE_FIELD=70,
          REPLACE_CODE_GROUP=71,
          RXAUI_RD_ERROR_ON_LANE_0=54,
          RXAUI_RD_ERROR_ON_LANE_1=55,
          RXAUI_INVALID_CODE_GROUP_ON_LANE_0=57,
          RXAUI_INVALID_CODE_GROUP_ON_LANE_1=56
     } error_type_enum;
     static vmm_log  m_oSharedLog ;
     dw_vip_ethernet_transaction  m_oXact ;
     dw_vip_ethernet_txrx_configuration  m_oConfig ;
     integer  m_nLessIpg_wt ;
     integer  m_nUndersizeFrame_wt ;
     integer  m_nOversizeFrame_wt ;
     integer  m_nPreambleLength_wt ;
     integer  m_nPreambleContent_wt ;
     integer  m_nLengthType_wt ;
     integer  m_nPauseFrameDestAddr_wt ;
     integer  m_nPadLength_wt ;
     integer  m_nCrc_wt ;
     integer  m_nFalseCarrierIndication_wt ;
     integer  m_nIpgReserved_wt ;
     integer  m_nData_wt ;
     integer  m_nAlignment_wt ;
     integer  m_nExtensionLength_wt ;
     integer  m_nCarrierExtend_wt ;
     integer  m_nErrorCgInFrame_wt ;
     integer  m_nErrorCgInIpg_wt ;
     integer  m_nReplaceCgNameInFrame_wt ;
     integer  m_nReplaceCgNameInIpg_wt ;
     integer  m_nReplaceCgValueInFrame_wt ;
     integer  m_nReplaceCgValueInIpg_wt ;
     integer  m_nRdErrorInIpg_wt ;
     integer  m_nRdErrorInFrame_wt ;
     integer  m_nReplaceRCWord_wt ;
     integer  m_nReplaceSCWord_wt ;
     integer  m_nReplaceTCWord_wt ;
     integer  m_nTermination_wt ;
     integer  m_nStartCharLane_wt ;
     integer  m_nErrorCharInIpg_wt ;
     integer  m_nErrorCharInFrame_wt ;
     integer  m_nMac2mac_wt ;
     integer  m_nSpeedConfig_wt ;
     integer  m_nDuplexConfig_wt ;
     integer  m_nLinkConfig_wt ;
     integer  m_nJabber_wt ;
     integer  m_nInvalidUpperNibble_wt ;
     integer  m_nFCD_wt ;
     integer  m_nIncorrectBitValue_wt ;
     integer  m_nSync_wt ;
     integer  m_nBlockTypeField_wt ;
     integer  m_nReplaceCodeGroup_wt ;
     rand error_type_enum  m_enKind ;
     rand integer  m_nLessIpgErrorValue ;
     rand integer  m_nUndersizeFrameErrorValue ;
     rand integer  m_nOversizeFrameErrorValue ;
     rand integer  m_nPreambleLengthErrorValue ;
     rand bit [7:0] m_bvPreambleContentErrorValue ;
     rand bit [15:0] m_bvLengthTypeErrorValue ;
     rand bit [47:0] m_bvPauseFrameDestAddrErrorValue ;
     rand integer  m_nPadLengthErrorValue ;
     rand bit [31:0] m_bvCrcErrorValue ;
     rand bit [7:0] m_bvTerminationErrorValue ;
     rand integer  m_nStartCharLaneErrorValue ;
     rand integer  m_nSFDLaneErrorValue ;
     rand integer  m_nControlFrameSizeErrorValue ;
     rand integer  m_nPhyErrorIndex ;
     rand bit [47:0] m_bvPhyErrorValue ;
     rand integer  m_nExtensionLengthPhyErrorValue ;
     rand bit [1:0] m_bvSyncErrorValue ;
     rand bit [7:0] m_bvBlockTypeFieldErrorValue ;
     rand bit [7:0] m_bvReplaceCodeGroupErrorValue ;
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
     virtual task inject_error_into_xact ();
endtask 
     virtual function integer collision ();
endfunction 
 endclass 

class dw_vip_ethernet_txrx_transaction_exception_list  extends dw_vip_exception_list ;
     static vmm_log  m_oSharedLog ;
     task new ();
endtask 
     task post_randomize ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     function getTxrxTransactionException ();
endfunction 
     function getTxrxTransactionExceptionFactory ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function allocate ();
endfunction 
 endclass 

class dw_vip_ethernet_link_transaction_exception  extends dw_vip_exception ;
     typedef enum{
          ABILITY_DETECT=0,
          ACKNOWLEDGE_DETECT=1,
          COMPLETE_ACKNOWLEDGE=2,
          NEXT_PAGE_WAIT=3,
          IDLE_DETECT=4,
          RESERVED_MESSAGE_CODE=7
     } error_type_enum;
     static vmm_log  m_oSharedLog ;
     dw_vip_ethernet_link_transaction  m_oXact ;
     dw_vip_ethernet_txrx_configuration  m_oTxrxCfg ;
     integer  m_nAbilityDetect_wt ;
     integer  m_nAcknowledgeDetect_wt ;
     integer  m_nCompleteAcknowledge_wt ;
     integer  m_nNextpageWait_wt ;
     integer  m_nIdleDectect_wt ;
     rand error_type_enum  m_enKind ;
     rand integer  m_nAnErrorPageIndex ;
     rand integer  m_nAnErrorIndex ;
     rand bit [15:0] m_bvAnErrorValue ;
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
     virtual function integer collision ();
endfunction 
     virtual task inject_error_into_xact ();
endtask 
 endclass 

class dw_vip_ethernet_link_transaction_exception_list  extends dw_vip_exception_list ;
     static vmm_log  m_oSharedLog ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     function getLinkTransactionException ();
endfunction 
     function getLinkTransactionExceptionFactory ();
endfunction 
     virtual function string getClassName ();
endfunction 
     virtual function allocate ();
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

class VmtUtilsTemp  extends VmtModelBase ;
     task new ();
endtask 
     task getCRC32 ();
endtask 
 endclass 

class EthernetUtils  extends VmtUtilsTemp ;
     task new ();
endtask 
     function string frameTypeIntToString ();
endfunction 
     function string frameAttrIntToString ();
endfunction 
     function string frameFieldIntToString ();
endfunction 
     function string firstNxtIntToString ();
endfunction 
     function string statMemberIntToString ();
endfunction 
     function string errTypeIntToString ();
endfunction 
     function string linkMsgTypeIntToString ();
endfunction 
     function string paramNameIntToString ();
endfunction 
     function string ptpMsgTypeIntToString ();
endfunction 
     function string bvToString ();
endfunction 
     function string collisionTypeIntToString ();
endfunction 
 endclass 

class EthernetConfiguration  extends VmtModelBase ;
     integer  m_iInterfaceType ;
     integer  m_iCrsDvToggleLimit ;
     bit [47:0] m_bvMacAddr ;
     integer  m_iMinIpgLength ;
     integer  m_iMaxFrameSize ;
     integer  m_iMaxJumboFrameSize ;
     integer  m_iAutoPauseQuanta ;
     bit [11:0] m_bvMacVlanId ;
     integer  m_iSmiiInterfaceComp ;
     integer  m_iIs6xCoverageActivated ;
     integer  m_64BytesTaggedDataFrame ;
     bit  m_bMiiGmiiMacPhy ;
     bit  m_bMiiGmiiFullDuplex ;
     bit  m_bMiiGmiiBurstMode ;
     bit  m_bMiiGmiiNoRetryCollision ;
     integer  m_iMiiGmiiJamValue ;
     integer  m_iMiiGmiiMaxJamSizeValue ;
     integer  m_iMiiGmiiDeferCrsValue ;
     integer  m_iMiiGmiiMaxDeferTimeValue ;
     integer  m_iMiiGmiiDelayToCollValue ;
     integer  m_iMiiGmiiDelayCrsToTxEnValue ;
     integer  m_iMiiGmiiDelayCrsAfterRxDvHighValue ;
     integer  m_iMiiGmiiDelayCrsAfterRxDvLowValue ;
     integer  m_iMiiGmiiBackoffLimit ;
     integer  m_iMiiGmiiAttemptLimit ;
     integer  m_iMiiGmiiSlotTimeValue ;
     integer  m_iMiiGmiiBurstLimit ;
     integer  m_iMiiGmiiDelayCrsAfterTxenLowValue ;
     integer  m_iMiiGmiiDelayCrsAfterTxenHighValue ;
     integer  m_iMiiGmiiDelayCrsToRxdvValue ;
     bit  m_bSgmiiMacPhy ;
     integer  m_iSgmiiSpeedOfOperationValue ;
     integer  m_iSgmiiAnTxConfigRegValue ;
     integer  m_iSgmiiAnEnableParam ;
     integer  m_iSgmiiAnLinkTimerParam ;
     bit  m_bTbiMacPhy ;
     integer  m_iTbiEwrapDelay ;
     integer  m_iTbiNonAlignmentSkew ;
     integer  m_iTbiNonAlignmentInitialValue ;
     integer  m_iPTPEnableParam ;
     bit  m_bPTPFollowupEnableParam ;
     integer  m_iPTPModeParam ;
     integer  m_iPTPSyncMsgIntervalValue ;
     bit [63:0] m_bvPTPSystemTimerValue ;
     bit [15:0] m_bvPTPSystemTimerIncrementValue ;
     integer  m_iRxauiModeParam ;
     integer  m_iScramblerBypassParam ;
     bit  m_bDisparityCheckEnableParam ;
     integer  m_iLpModeEnableParam ;
     integer  m_iLpModeWakeupTimeValue ;
     integer  m_iLpClockHaltIntervalValue ;
     integer  m_iCommonSpeedOfOperationValue ;
     bit  m_bCommonMacPhy ;
     bit  m_bKxFlag ;
     bit  m_bRtbiFlag ;
     task new ();
endtask 
     virtual function integer setConfigParam ();
endfunction 
     virtual function integer getConfigParam ();
endfunction 
     task setMacAddr ();
endtask 
     task getMacAddr ();
endtask 
 endclass 

class EthernetTxConfig  extends EthernetConfiguration ;
     bit [2:0] m_bvDefaultPriority ;
     bit  m_bDefaultCFI ;
     bit  m_bIsPrbsX7X6 ;
     bit [7:0] m_bvSmiiTxControl ;
     bit [7:0] m_bvSmiiRxControl ;
     integer  m_iUpdateRdAfterErrorInjection ;
     bit  m_bRgmiiPhyLinkStatus ;
     task new ();
endtask 
     virtual function integer setConfigParam ();
endfunction 
     virtual function integer getConfigParam ();
endfunction 
 endclass 

class EthernetRxConfig  extends EthernetConfiguration ;
     integer  m_bPromiscuousMode ;
     integer  m_iRxBufferAutoFlushTimer ;
     integer  m_iRxBufferDepth ;
     integer  m_iRxBufferThreshold ;
     integer  m_iTurnOffReceiverMsgs ;
     bit  m_bLinkFaultFsm ;
     bit [7:0] m_bvSmiiTxControl ;
     bit [7:0] m_bvSmiiRxControl ;
     integer  m_iSmiiPortRxComp ;
     integer  m_iSmiiPortTxComp ;
     task new ();
endtask 
     virtual function integer setConfigParam ();
endfunction 
     virtual function integer getConfigParam ();
endfunction 
 endclass 

class EthernetBitVectorArg48  extends VmtArg ;
     bit [(48-1):0] m_value ;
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

class EthernetBitVectorArg12  extends VmtArg ;
     bit [(12-1):0] m_value ;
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

class EthernetConfigParam  extends VmtModelBase ;
     integer  m_iName ;
     integer  m_iValue ;
     task new ();
endtask 
     task setConfigParam ();
endtask 
     task getConfigParam ();
endtask 
 endclass 

class EthernetLinkMsg  extends VmtModelBase ;
     string  m_sLinkMsgType ;
     integer  m_iLinkMsgType ;
     integer  m_iLocation ;
     bit [23:0] m_bvMsgData ;
     task new ();
endtask 
     task setLinkMsg ();
endtask 
     task getLinkMsg ();
endtask 
 endclass 

class EthernetProtocolError  extends VmtModelBase ;
     string  m_sErrorType ;
     integer  m_iErrorType ;
     integer  m_iErrorLocation ;
     bit [47:0] m_bvErrorValue ;
     task new ();
endtask 
     task setProtocolError ();
endtask 
     task getProtocolError ();
endtask 
 endclass 

class EthernetLinkStatus  extends VmtModelBase ;
     EthernetRxConfig  m_rxConfig ;
     string  m_iLinkStatus ;
     event  m_evLinkStatusChanged ;
     event  m_evSyncOnStart ;
     integer  m_iTurnOffReceiverMsgs ;
     integer  m_iLinkFaultFsm ;
     bit [31:0] m_Rxd_val ;
     bit [3:0] m_Rxc_val ;
     event  m_evXgmiiDataReady ;
     task new ();
endtask 
     task setConfig ();
endtask 
     local task linkStatusFsm ();
endtask 
     function string getLinkStatus ();
endfunction 
     task setXgmiiDataReady ();
endtask 
     task setXgmiiData ();
endtask 
 endclass 

class EthernetPauseTimer  extends VmtModelBase ;
     integer  m_iPauseTimer ;
     event  m_evPauseTimerLoaded ;
     event  m_evPauseTimerZero ;
     event  m_evPauseTimerLoaded_gmii [4] ;
     event  m_evPauseTimerLoaded_mii [4] ;
     event  m_evPauseTimerZero_gmii [4] ;
     event  m_evPauseTimerZero_mii [4] ;
     task new ();
endtask 
     task setPauseTimer ();
endtask 
     function integer getPauseTimer ();
endfunction 
     task decrPauseTimer ();
endtask 
 endclass 

class EthernetFrame  extends VmtModelBase ;
     bit [64-1:0] m_errorStatus ;
     integer  m_iAttrCountOfErrorsInFrame ;
     integer  m_iFrameHandle ;
     integer  m_isNonDefQtag ;
     EthernetConfiguration  m_configuration ;
     EthernetFrameAddrHeader  m_addrHeader ;
     EthernetFrameTypeHeader  m_typeHeader ;
     EthernetFrameQTagPrefix  m_qTagPrefix ;
     EthernetFrameMacControlOpCode  m_macControlOpCode ;
     EthernetFrameDataAndFcs  m_dataAndFcs ;
     integer  m_iAttrIpgLength ;
     integer  m_iAttrPreambleLength ;
     integer  m_iAttrFrameType ;
     integer  m_iAttrFrameDataLength ;
     integer  m_iAttrPadLength ;
     integer  m_iAttrFrameSize ;
     integer  m_iExtensionLength ;
     integer  m_iInternalAttrMaxFrameSize ;
     integer  m_iAttrCountOfErrors ;
     integer  m_iAttrCountOfProtocolErrors ;
     VmtBooleanEnum  m_enAttrColStatus ;
     EthernetProtocolError  m_aProtocolErrors [*] ;
     EthernetProtocolError  m_aProtocolErrorsAtIpgLocation [*] ;
     EthernetProtocolError  m_aProtocolErrorsAtFrameLocation [*] ;
     EthernetProtocolError  m_aProtocolErrorsAtErrorType [*] ;
     bit  m_bForceCrc ;
     bit  m_bForceFrameSize ;
     EthernetUtils  m_Utils ;
     integer  m_iErrorNum ;
     integer  m_iErrorIndex ;
     task new ();
endtask 
     virtual task copy ();
endtask 
     virtual function clone ();
endfunction 
     task getFrameType ();
endtask 
     task assembleFrame ();
endtask 
     task disassembleFrame ();
endtask 
     task getErrorStatus ();
endtask 
     task setErrorInfo ();
endtask 
     task setErrorInfoAtLocation ();
endtask 
     virtual task getErrorInfo ();
endtask 
     task deleteAllErrors ();
endtask 
     function void getErrorInfoAtIpgLocation ();
endfunction 
     function void getErrorInfoAtFrameLocation ();
endfunction 
     function void getErrorInfoAtErrorType ();
endfunction 
     task setFrameField ();
endtask 
     task getFrameField ();
endtask 
     virtual task setFrameAttribute ();
endtask 
     virtual task getFrameAttribute ();
endtask 
     task initFrameData ();
endtask 
     task setFrameData ();
endtask 
     task getFrameData ();
endtask 
     virtual function integer pack ();
endfunction 
     virtual function integer unpack ();
endfunction 
     virtual protected task updateErrorStatus ();
endtask 
     virtual protected task injectError ();
endtask 
     local task setFrameType ();
endtask 
     local task setConfigurableFrameAttributes ();
endtask 
     local task setDefaultValues ();
endtask 
     local function integer calculatePadLength ();
endfunction 
     function bit calculateCrc ();
endfunction 
     local function integer calculateFrameSize ();
endfunction 
     local task preSetFrameAttributes ();
endtask 
     local task postSetFrameAttributes ();
endtask 
     local task injectErrors ();
endtask 
     local task preExtractFrameAttributes ();
endtask 
     local task postExtractFrameAttributes ();
endtask 
     local task detectErrors ();
endtask 
 endclass 

class EthernetFrameAddrHeader  extends VmtModelBase ;
     bit [47:0] m_bvDestAddr ;
     bit [47:0] m_bvSrcAddr ;
     task new ();
endtask 
     task setFrameField ();
endtask 
     task getFrameField ();
endtask 
 endclass 

class EthernetFrameTypeHeader  extends VmtModelBase ;
     bit [15:0] m_bvTypeLength ;
     task new ();
endtask 
     task setFrameField ();
endtask 
     task getFrameField ();
endtask 
 endclass 

class EthernetFrameQTagPrefix  extends VmtModelBase ;
     bit [15:0] m_bvQTagType ;
     bit [2:0] m_bvPriority ;
     bit  m_bvCfi ;
     bit [11:0] m_bvVlanId ;
     task new ();
endtask 
     task setFrameField ();
endtask 
     task getFrameField ();
endtask 
 endclass 

class EthernetFrameMacControlOpCode  extends VmtModelBase ;
     bit [15:0] m_bvMacControlOpcode ;
     task new ();
endtask 
     task setFrameField ();
endtask 
     task getFrameField ();
endtask 
 endclass 

class EthernetFrameDataAndFcs  extends VmtModelBase ;
     integer  m_iFrameDataLength ;
     VmtMem  m_frameDataField ;
     bit [7:0] m_frameData8  ;
     bit [31:0] m_bvFcs ;
     task new ();
endtask 
     function copy ();
endfunction 
     task updateFrameData ();
endtask 
     task updateVmtMem ();
endtask 
     task setFrameField ();
endtask 
     task getFrameField ();
endtask 
     function integer getDataLength ();
endfunction 
     task write ();
endtask 
 endclass 

class EthernetFrameList  extends VmtModelBase ;
     EthernetFrame  m_aFrameBuffer [*] ;
     integer  m_iCountOfFrames ;
     integer  m_iFrameHandle ;
     integer  m_aRxFrameBuffer [*] ;
     integer  m_iBytesReceivedOk ;
     task new ();
endtask 
     function integer addFrame ();
endfunction 
     task deleteFrame ();
endtask 
     function integer getFrameCount ();
endfunction 
     function getFrameObject ();
endfunction 
     function integer queryFrame ();
endfunction 
     task dumpFrameInRxBuffer ();
endtask 
     function integer flushOldestFrameFromRxBuffer ();
endfunction 
     function integer getCountOfBytesInRxBuffer ();
endfunction 
 endclass 

class EthernetPTPModule  extends VmtModelBase ;
     EthernetPTPSystemTimer  m_SysTimer ;
     EthernetPTPRegister  m_TxTimeStampReg ;
     EthernetPTPRegister  m_RxTimeStampReg ;
     EthernetConfiguration  m_Config ;
     EthernetFrameList  m_frameList ;
     bit [63:0] m_rxFrameTimeStamp ;
     bit  m_rxPTPAssist ;
     bit [63:0] m_delayReceiptTime ;
     event  m_evSFDTransmitted ;
     event  m_evTimestampCaptured ;
     event  m_evSFDReceived ;
     event  m_evPTPSyncMsgReceived ;
     event  m_evPTPFollowupMsgReceived ;
     event  m_evPTPDelayReqMsgSent ;
     event  m_evPTPDelayReqMsgReceived ;
     event  m_evPTPDelayRespMsgReceived ;
     integer  m_ptpMsgFifo ;
     task new ();
endtask 
     task setPTPSysTimer ();
endtask 
     task getPTPSysTimer ();
endtask 
     task resetPTPSysTimer ();
endtask 
     task setTimeStamp ();
endtask 
     task getTimeStamp ();
endtask 
     task setFrameTimestamp ();
endtask 
     function bit getFrameTimestamp ();
endfunction 
     task runSysTimer ();
endtask 
     function bit isPTPFrame ();
endfunction 
     function integer getPTPMsgType ();
endfunction 
     task runPTPFsm ();
endtask 
 endclass 

class EthernetPTPSystemTimer  ;
     EthernetPTPRegister  m_SystemTimerReg ;
     task new ();
endtask 
     task setNSecs ();
endtask 
     task setSecs ();
endtask 
     task resetNSecs ();
endtask 
     task resetSecs ();
endtask 
     function bit getNSecs ();
endfunction 
     function bit getSecs ();
endfunction 
     task incr ();
endtask 
 endclass 

class EthernetPTPRegister  ;
     bit [31:0] m_bvRegisterLow ;
     bit [31:0] m_bvRegisterHigh ;
     task setVal ();
endtask 
     function bit getVal ();
endfunction 
     task resetVal ();
endtask 
     task incr ();
endtask 
 endclass 

class EthernetPTPSyncIntervalTimer  extends VmtModelBase ;
     integer  m_iPTPSyncMsgIntervalValue ;
     event  m_evPTPTimerExpired ;
     EthernetConfiguration  m_Config ;
     task new ();
endtask 
     task runPTPTimer ();
endtask 
 endclass 

class EthernetTransmitter  extends VmtModule ;
     EthernetTxConfig  m_txConfig ;
     bit [3:0] m_bvRxauiTxc ;
     bit [31:0] m_bvRxauiTxd ;
     integer  m_iChannelId ;
     EthernetUtils  m_utils ;
     EthernetFrameList  m_frameList ;
     EthernetPauseTimer  m_pauseTimer ;
     event  m_evSFDTransmitted ;
     bit  m_bTriggerSFDTx ;
     bit  m_bPTPEnabled ;
     EthernetPTPModule  m_ptpModule ;
     integer  m_ptpMsgFifo ;
     VmtBooleanEnum  m_enBpAnInProgress ;
     bit [(32-1):0] m_vmtLog_txd ;
     VmtSPDrive  m_vmtSPDrive_txd ;
     bit [(4-1):0] m_vmtLog_txc ;
     VmtSPDrive  m_vmtSPDrive_txc ;
     bit  m_vmtLog_sl0_p ;
     VmtSPDrive  m_vmtSPDrive_sl0_p ;
     bit  m_vmtLog_sl0_n ;
     VmtSPDrive  m_vmtSPDrive_sl0_n ;
     bit  m_vmtLog_sl1_p ;
     VmtSPDrive  m_vmtSPDrive_sl1_p ;
     bit  m_vmtLog_sl1_n ;
     VmtSPDrive  m_vmtSPDrive_sl1_n ;
     bit  m_vmtLog_sl2_p ;
     VmtSPDrive  m_vmtSPDrive_sl2_p ;
     bit  m_vmtLog_sl2_n ;
     VmtSPDrive  m_vmtSPDrive_sl2_n ;
     bit  m_vmtLog_sl3_p ;
     VmtSPDrive  m_vmtSPDrive_sl3_p ;
     bit  m_vmtLog_sl3_n ;
     VmtSPDrive  m_vmtSPDrive_sl3_n ;
     bit  m_vmtLog_smii_tx_clk ;
     VmtSPDrive  m_vmtSPDrive_smii_tx_clk ;
     bit  m_vmtLog_smii_tx_sync ;
     VmtSPDrive  m_vmtSPDrive_smii_tx_sync ;
     bit  m_vmtLog_smii_tx ;
     VmtSPDrive  m_vmtSPDrive_smii_tx ;
     bit  m_vmtLog_mii_gmii_tx_er ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_tx_er ;
     bit  m_vmtLog_mii_gmii_tx_en ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_tx_en ;
     bit [(8-1):0] m_vmtLog_mii_gmii_txd ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_txd ;
     bit  m_vmtLog_mii_gmii_col ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_col ;
     bit  m_vmtLog_mii_gmii_crs ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_crs ;
     bit  m_vmtLog_sgmii_tx_p ;
     VmtSPDrive  m_vmtSPDrive_sgmii_tx_p ;
     bit  m_vmtLog_sgmii_tx_n ;
     VmtSPDrive  m_vmtSPDrive_sgmii_tx_n ;
     bit [(10-1):0] m_vmtLog_tbi_tx_code_group ;
     VmtSPDrive  m_vmtSPDrive_tbi_tx_code_group ;
     bit  m_vmtLog_tbi_com_det ;
     VmtSPDrive  m_vmtSPDrive_tbi_com_det ;
     bit  m_vmtLog_rgmii_mac_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rgmii_mac_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rgmii_mac_td ;
     VmtSPDrive  m_vmtSPDrive_rgmii_mac_td ;
     bit  m_vmtLog_rgmii_phy_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rgmii_phy_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rgmii_phy_td ;
     VmtSPDrive  m_vmtSPDrive_rgmii_phy_td ;
     bit [(2-1):0] m_vmtLog_rmii_mac_txd ;
     VmtSPDrive  m_vmtSPDrive_rmii_mac_txd ;
     bit  m_vmtLog_rmii_mac_tx_en ;
     VmtSPDrive  m_vmtSPDrive_rmii_mac_tx_en ;
     bit [(2-1):0] m_vmtLog_rmii_phy_txd ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_txd ;
     bit  m_vmtLog_rmii_phy_tx_er ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_tx_er ;
     bit  m_vmtLog_rmii_phy_crs_dv ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_crs_dv ;
     bit  m_vmtLog_tx0_p ;
     VmtSPDrive  m_vmtSPDrive_tx0_p ;
     bit  m_vmtLog_tx0_n ;
     VmtSPDrive  m_vmtSPDrive_tx0_n ;
     bit  m_vmtLog_tx1_p ;
     VmtSPDrive  m_vmtSPDrive_tx1_p ;
     bit  m_vmtLog_tx1_n ;
     VmtSPDrive  m_vmtSPDrive_tx1_n ;
     bit  m_vmtLog_tx2_p ;
     VmtSPDrive  m_vmtSPDrive_tx2_p ;
     bit  m_vmtLog_tx2_n ;
     VmtSPDrive  m_vmtSPDrive_tx2_n ;
     bit  m_vmtLog_tx3_p ;
     VmtSPDrive  m_vmtSPDrive_tx3_p ;
     bit  m_vmtLog_tx3_n ;
     VmtSPDrive  m_vmtSPDrive_tx3_n ;
     bit  m_vmtLog_qsgmii_tx_p ;
     VmtSPDrive  m_vmtSPDrive_qsgmii_tx_p ;
     bit  m_vmtLog_qsgmii_tx_n ;
     VmtSPDrive  m_vmtSPDrive_qsgmii_tx_n ;
     bit  m_vmtLog_rtbi_mac_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rtbi_mac_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rtbi_mac_td ;
     VmtSPDrive  m_vmtSPDrive_rtbi_mac_td ;
     bit  m_vmtLog_rtbi_phy_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rtbi_phy_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rtbi_phy_td ;
     VmtSPDrive  m_vmtSPDrive_rtbi_phy_td ;
     bit  m_vmtLog_rxaui_tx0_p ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx0_p ;
     bit  m_vmtLog_rxaui_tx0_n ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx0_n ;
     bit  m_vmtLog_rxaui_tx1_p ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx1_p ;
     bit  m_vmtLog_rxaui_tx1_n ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx1_n ;
     bit [(20-1):0] m_vmtLog_rxaui_txd_0 ;
     VmtSPDrive  m_vmtSPDrive_rxaui_txd_0 ;
     bit [(20-1):0] m_vmtLog_rxaui_txd_1 ;
     VmtSPDrive  m_vmtSPDrive_rxaui_txd_1 ;
     task new ();
endtask 
     function getConfiguration ();
endfunction 
     virtual task createFrame ();
endtask 
     virtual task transmitPauseFrame ();
endtask 
     virtual task transmitPTPFrame ();
endtask 
     virtual task createPTPMsg ();
endtask 
     task getPTPtimestamp ();
endtask 
     task setUDPHeader ();
endtask 
     task setPTPModule ();
endtask 
     local task computeChecksum ();
endtask 
 endclass 

class EthernetRsWord  ;
     bit  m_bTxcs [4] ;
     bit [7:0] m_bvTxds [4] ;
     task new ();
endtask 
     task Copy ();
endtask 
     task SetLinkFault ();
endtask 
     task SetIdle ();
endtask 
     function void GetTxType ();
endfunction 
     function bit IsTerminate ();
endfunction 
     function bit IsIType ();
endfunction 
     function bit IsQType ();
endfunction 
     function integer FindTerminate ();
endfunction 
 endclass 

class EthernetCodeGroupName  ;
     bit [9:0] m_abcdei_fghj ;
     bit  m_bIsK ;
     integer  m_iFirstDigit ;
     integer  m_iSecondDigit ;
     bit  m_bDisparity ;
     bit  m_bIsInvalid ;
     bit [7:0] m_bvOctetValue ;
     bit  m_bHasDisparityError ;
     bit  m_bIsAnErrorCodeGroup ;
     task new ();
endtask 
     task ResetIfInvalid ();
endtask 
     function string GetCodeGroupLaneName ();
endfunction 
     task Copy ();
endtask 
 endclass 

class EthernetXgmiiFrame  extends EthernetFrame ;
     integer  m_iAttrTerminationLaneNum ;
     integer  m_iAttrStartCharLaneNum ;
     integer  m_iAttrSfdLaneNum ;
     integer  m_iAttrCountOfErrorCharsInIpg ;
     integer  m_iAttrCountOfErrorCharsInFrame ;
     integer  m_iAttrCountOfLinkMsgs ;
     EthernetLinkMsg  m_aLinkMsgs [*] ;
     integer  m_iMsgNum ;
     integer  m_iKRResCtrlChar ;
     task new ();
endtask 
     task copy ();
endtask 
     function clone ();
endfunction 
     task setFrameAttribute ();
endtask 
     task getFrameAttribute ();
endtask 
     task setLinkMsgInfo ();
endtask 
     task getLinkMsgInfo ();
endtask 
     protected task updateErrorStatus ();
endtask 
     protected task injectError ();
endtask 
     local task setXgmiiDefaultValues ();
endtask 
 endclass 

class Ethernet8b10bCodec  ;
     static bit  m_bInitDone ;
     static bit [9:0] m_D10b [512] ;
     static bit [9:0] m_K10b [*] ;
     static bit  m_bIsQsgmii ;
     static bit  m_bDisableDisparityChk ;
     static bit [8:0] m_To8b [*] ;
     bit  m_bEncRd ;
     bit  m_bDecRd ;
     bit  m_bChangeDecodeFunc ;
     task new ();
endtask 
     function bit EncodeD ();
endfunction 
     function bit EncodeK ();
endfunction 
     task RxauiEncode ();
endtask 
     task RxauiDecode ();
endtask 
     function string xy ();
endfunction 
     function bit Decode ();
endfunction 
     function bit DecodeWithoutRDUpdate ();
endfunction 
     function bit DecodeWithoutRDUpdate2 ();
endfunction 
     function bit ToggleEncoderRd ();
endfunction 
     function bit ToggleDecoderRd ();
endfunction 
     function bit GetEncRd ();
endfunction 
     function bit GetDecRd ();
endfunction 
     task SetEncRd ();
endtask 
     task SetDecRd ();
endtask 
     function bit IsRdError ();
endfunction 
     task UpdateRd ();
endtask 
     task Reset ();
endtask 
     function bit DecodePrescient ();
endfunction 
 endclass 

class EthernetXauiEncoder  ;
     Ethernet8b10bCodec  m_8b10bEncoderTab [4] ;
     local task EncodeLane ();
endtask 
     task new ();
endtask 
     task Encode ();
endtask 
     task Encode_K ();
endtask 
     task Encode_R ();
endtask 
     task Encode_A ();
endtask 
     task Encode_T_OnLane ();
endtask 
     task Encode_Q ();
endtask 
     task InjectRdError ();
endtask 
 endclass 

class EthernetGenericPrbs  ;
     integer  m_iDegree ;
     bit [31:0] m_bvPolynomial ;
     bit [31:0] m_bvShiftRegister ;
     task new ();
endtask 
     task GetBit ();
endtask 
     task Init ();
endtask 
     function bit GetRegister ();
endfunction 
 endclass 

class EthernetPrbs7Randomizer  ;
     integer  m_ir ;
     integer  m_iA_CNT ;
     EthernetGenericPrbs  m_PrbsGenerator ;
     task new ();
endtask 
     task setPrbsMode ();
endtask 
     task Generate_r ();
endtask 
     task Calculate_New_A_CNT ();
endtask 
     task Decrease_A_CNT ();
endtask 
     function integer Get_A_CNT ();
endfunction 
     function bit Get_code_sel ();
endfunction 
 endclass 

class EthernetXauiTransmitSm  ;
     integer  m_iCurrentState ;
     bit  m_Q_det ;
     EthernetRsWord  m_TQMSG ;
     bit  m_IsNextIfgA ;
     EthernetXauiEncoder  m_XgxsEncoder ;
     EthernetPrbs7Randomizer  m_XgxsIdleRandomData ;
     task new ();
endtask 
     task setPrbsMode ();
endtask 
     task Execute ();
endtask 
     task InjectRdError ();
endtask 
     local task NextStateCalculation ();
endtask 
     local task StateExecution ();
endtask 
 endclass 

class EthernetXauiTransmitter  extends VmtModule ;
     EthernetCodeGroupName  m_XauiData [4] ;
     EthernetXauiTransmitSm  m_TransmitSM ;
     integer  m_iGetLanesCount ;
     EthernetFrameList  m_frameList ;
     integer  m_iFrameHandleFifo ;
     integer  m_iOctetNumFifo ;
     integer  m_iXgmiiOctetNum ;
     event  m_evXgmiiDataReady ;
     event  m_evAnStarted ;
     event  m_evAnComplete ;
     event  m_evAnRestarted ;
     event  m_evAnInProgress ;
     bit  m_bTransmitting ;
     bit  m_bTransmittingIdle ;
     EthernetRsWord  m_rsWord ;
     bit  m_bFrameWasNull ;
     EthernetXgmiiFrame  m_xgmiiFrame ;
     integer  m_iUpdateRdAfterErrorInjectionValue ;
     bit [9:0] m_bvXauiLane0Data ;
     bit [9:0] m_bvXauiLane1Data ;
     bit [9:0] m_bvXauiLane2Data ;
     bit [9:0] m_bvXauiLane3Data ;
     bit [3:0] m_bvRxauiTxc ;
     bit [31:0] m_bvRxauiTxd ;
     bit  m_bErrorFlag [4] ;
     bit  m_bSetErrorFlag [4] ;
     bit [9:0] m_bvErrDataForRxaui [4] ;
     bit  m_bRxauiInjectRdErrFlag [4] ;
     bit  m_bSetRxauiInjectRdErrFlag [4] ;
     integer  m_iInterfaceType ;
     bit  m_vmtLog_sl0_p ;
     VmtSPDrive  m_vmtSPDrive_sl0_p ;
     bit  m_vmtLog_sl0_n ;
     VmtSPDrive  m_vmtSPDrive_sl0_n ;
     bit  m_vmtLog_sl1_p ;
     VmtSPDrive  m_vmtSPDrive_sl1_p ;
     bit  m_vmtLog_sl1_n ;
     VmtSPDrive  m_vmtSPDrive_sl1_n ;
     bit  m_vmtLog_sl2_p ;
     VmtSPDrive  m_vmtSPDrive_sl2_p ;
     bit  m_vmtLog_sl2_n ;
     VmtSPDrive  m_vmtSPDrive_sl2_n ;
     bit  m_vmtLog_sl3_p ;
     VmtSPDrive  m_vmtSPDrive_sl3_p ;
     bit  m_vmtLog_sl3_n ;
     VmtSPDrive  m_vmtSPDrive_sl3_n ;
     bit  m_vmtLog_tx0_p ;
     VmtSPDrive  m_vmtSPDrive_tx0_p ;
     bit  m_vmtLog_tx0_n ;
     VmtSPDrive  m_vmtSPDrive_tx0_n ;
     bit  m_vmtLog_tx1_p ;
     VmtSPDrive  m_vmtSPDrive_tx1_p ;
     bit  m_vmtLog_tx1_n ;
     VmtSPDrive  m_vmtSPDrive_tx1_n ;
     bit  m_vmtLog_tx2_p ;
     VmtSPDrive  m_vmtSPDrive_tx2_p ;
     bit  m_vmtLog_tx2_n ;
     VmtSPDrive  m_vmtSPDrive_tx2_n ;
     bit  m_vmtLog_tx3_p ;
     VmtSPDrive  m_vmtSPDrive_tx3_p ;
     bit  m_vmtLog_tx3_n ;
     VmtSPDrive  m_vmtSPDrive_tx3_n ;
     integer  m_iChannelId ;
     task new ();
endtask 
     task setPrbsMode ();
endtask 
     task setUpdateRdAfterErrorInjection ();
endtask 
     task transmittingIdle ();
endtask 
     function bit transmitting ();
endfunction 
     task PutXgmiiData ();
endtask 
     function bit GetTxLane ();
endfunction 
     task sampleXgmii ();
endtask 
     task driveXaui ();
endtask 
 endclass 

class EthernetRxauiTransmitter  extends EthernetTransmitter ;
     EthernetTxConfig  m_txConfig ;
     Ethernet8b10bCodec  m_XauiCodec0 ;
     Ethernet8b10bCodec  m_XauiCodec1 ;
     integer  m_iRxauiSerialOrParallelMode ;
     bit  m_vmtLog_rxaui_tx0_p ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx0_p ;
     bit  m_vmtLog_rxaui_tx0_n ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx0_n ;
     bit  m_vmtLog_rxaui_tx1_p ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx1_p ;
     bit  m_vmtLog_rxaui_tx1_n ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx1_n ;
     bit [(20-1):0] m_vmtLog_rxaui_txd_0 ;
     VmtSPDrive  m_vmtSPDrive_rxaui_txd_0 ;
     bit [(20-1):0] m_vmtLog_rxaui_txd_1 ;
     VmtSPDrive  m_vmtSPDrive_rxaui_txd_1 ;
     bit [9:0] m_bvXauiLane0Data ;
     bit [9:0] m_bvXauiLane1Data ;
     bit [9:0] m_bvXauiLane2Data ;
     bit [9:0] m_bvXauiLane3Data ;
     bit [9:0] m_bvErrDataForRxaui [4] ;
     bit  m_bErrorFlag [4] ;
     bit  m_bRxauiInjectRdErrFlag [4] ;
     bit [19:0] m_bvRxauiLane0Data ;
     bit [19:0] m_bvRxauiLane1Data ;
     local task TransmitRxauiOutput ();
endtask 
     local task DriveRxauiSerial ();
endtask 
     local task DriveRxauiParallel ();
endtask 
     task new ();
endtask 
     virtual task transmitPTPFrame ();
endtask 
     task transmitPauseFrame ();
endtask 
 endclass 

class EthernetRxauiReceiver  extends VmtModule ;
     EthernetRxConfig  m_rxConfig ;
     Ethernet8b10bCodec  m_rxauiDecode0 ;
     Ethernet8b10bCodec  m_rxauiDecode1 ;
     Ethernet8b10bCodec  m_xauiEncode0 ;
     Ethernet8b10bCodec  m_xauiEncode1 ;
     Ethernet8b10bCodec  m_xauiEncode2 ;
     Ethernet8b10bCodec  m_xauiEncode3 ;
     bit [9:0] m_bvXauiLane0DataInRxaui ;
     bit [9:0] m_bvXauiLane1DataInRxaui ;
     bit [9:0] m_bvXauiLane2DataInRxaui ;
     bit [9:0] m_bvXauiLane3DataInRxaui ;
     bit  m_bInvalidCodeGroup0 ;
     bit  m_bInvalidCodeGroup1 ;
     bit  m_bInvalidCodeGroup2 ;
     bit  m_bInvalidCodeGroup3 ;
     bit  m_bInvalidRdError0 ;
     bit  m_bInvalidRdError1 ;
     bit  m_bInvalidRdError2 ;
     bit  m_bInvalidRdError3 ;
     bit [9:0] m_bvDelayedSynchedData0 ;
     bit [9:0] m_bvDelayedSynchedData1 ;
     bit [19:0] m_bvSynchedData0 ;
     bit [19:0] m_bvSynchedData1 ;
     bit [3:0] m_bvSampledXauiData ;
     bit  m_bXauiFlagSet0 ;
     bit  m_bXauiFlagSet1 ;
     bit  m_bRxauiLane0Sync ;
     bit  m_bRxauiLane1Sync ;
     bit  m_bRdErrorFlag0 ;
     bit  m_bRdErrorFlag1 ;
     bit  m_bInvalidCodeGroupError0 ;
     bit  m_bInvalidCodeGroupError1 ;
     local task getSynchedDataOnRxauiLane0 ();
endtask 
     local task getSynchedDataOnRxauiLane1 ();
endtask 
     local task DecodedRxauiLane0 ();
endtask 
     local task DecodedRxauiLane1 ();
endtask 
     local task SampledXauiLaneForXauiReceiver ();
endtask 
     local task startRxauiSerialReception ();
endtask 
     local task startRxauiParallelReception ();
endtask 
     task new ();
endtask 
 endclass 

class EthernetReceiver  extends VmtModule ;
     event  m_evRxBufferThresholdReached ;
     event  m_evRxBufferOverflow ;
     event  m_evReceivedFrame ;
     event  m_evStoredFrame ;
     event  m_evSFDReceived ;
     event  m_evPTPSyncMsgReceived ;
     event  m_evPTPFollowupMsgReceived ;
     EthernetPTPModule  m_ptpModule ;
     EthernetRxConfig  m_rxConfig ;
     EthernetMulticastGroupAddrList  m_multiGroupAddrList ;
     EthernetReceptionStatistics  m_receptionStatistics ;
     EthernetFrame  m_receivedFrame ;
     EthernetQtagList  m_qtagList ;
     EthernetUtils  m_utils ;
     EthernetFrameList  m_frameList ;
     EthernetPauseTimer  m_pauseTimer ;
     bit  m_bPTPEnabled ;
     bit  m_bFrameReceptionStatus ;
     integer  m_iMaxFrameSize ;
     integer  m_iMinIPG ;
     integer  m_iTurnOffReceiverMsgs ;
     task new ();
endtask 
     function getConfiguration ();
endfunction 
     task setConfiguration ();
endtask 
     function getReceivedFrame ();
endfunction 
     task getReceptionStatistics ();
endtask 
     task addGroupAddr ();
endtask 
     task deleteGroupAddr ();
endtask 
     task readGroupAddr ();
endtask 
     task queryGroupAddr ();
endtask 
     task addQtagValue ();
endtask 
     task queryQtagValue ();
endtask 
     task readQtagValue ();
endtask 
     task setPTPModule ();
endtask 
     protected task frameDisassemblyAndAnalysis ();
endtask 
     protected task checkFrameReception ();
endtask 
     virtual protected function createFrame ();
endfunction 
     virtual task resetStatistics ();
endtask 
 endclass 

class EthernetReceptionStatistics  extends VmtModelBase ;
     integer  m_iFramesRcvOkCount ;
     integer  m_iFrameOctetsRcvOkCount ;
     integer  m_iMulticastFramesRcvOkCount ;
     integer  m_iBroadcastFramesRcvOkCount ;
     integer  m_iVlanTaggedFramesRcvOkCount ;
     integer  m_iPriorityTaggedFramesRcvOkCount ;
     integer  m_iPauseFramesRcvOkCount ;
     integer  m_iReservedControlFramesRcvOkCount ;
     integer  m_iJumboFramesRcvOkCount ;
     integer  m_iAutoGeneratedPauseFramesCount ;
     integer  m_iFcsErrFramesRcvCount ;
     integer  m_iInrangeLengthErrFramesRcvCount ;
     integer  m_iOutOfRangeLengthErrFramesRcvCount ;
     integer  m_iOversizeErrFramesRcvCount ;
     integer  m_iUndersizeErrFramesRcvCount ;
     integer  m_iUnknowTypeErrFramesRcvCount ;
     integer  m_iMiiGmiiCodingErrFramesRcvCount ;
     integer  m_iSingleCollisionFramesCount ;
     integer  m_iMultipleCollisionFramesCount ;
     integer  m_iLateCollisionCount ;
     integer  m_iFramesAbortedDueToXsCollsCount ;
     integer  m_iFramesWithDeferredXmissionsCount ;
     integer  m_iCarrierSenseErrorsCount ;
     integer  m_iFramesWithExcessiveDeferralCount ;
     integer  m_iCollisionFramesArray [*] ;
     integer  m_iFilteredCollisionCount ;
     integer  m_iCollisionCount ;
     task new ();
endtask 
     virtual task incrCounter ();
endtask 
     virtual task readCounter ();
endtask 
     virtual task resetStatistics ();
endtask 
 endclass 

class EthernetMulticastGroupAddrList  extends VmtModelBase ;
     bit [47:0] m_multicastGroupAddrList [*] ;
     integer  m_iIndex ;
     bit  m_bFirstDone ;
     task new ();
endtask 
     task addGroupAddr ();
endtask 
     task deleteGroupAddr ();
endtask 
     task readGroupAddr ();
endtask 
     task queryGroupAddr ();
endtask 
     local task querylist ();
endtask 
 endclass 

class EthernetQtagList  extends VmtModelBase ;
     bit [15:0] m_qtagList [*] ;
     integer  m_iIndex ;
     bit  m_bFirstDone ;
     task new ();
endtask 
     task addQtagValue ();
endtask 
     task queryQtagValue ();
endtask 
     task readQtagValue ();
endtask 
 endclass 

class EthernetGmiiFrame  extends EthernetFrame ;
     task new ();
endtask 
     function clone ();
endfunction 
     protected task updateErrorStatus ();
endtask 
 endclass 

class EthernetMiiFrame  extends EthernetFrame ;
     integer  m_iIpgLengthInBits ;
     task new ();
endtask 
     function clone ();
endfunction 
     protected task updateErrorStatus ();
endtask 
     virtual task setFrameAttribute ();
endtask 
     virtual task getFrameAttribute ();
endtask 
 endclass 

class EthernetRsGmiiRxOctet  ;
     bit  m_bRxDv ;
     bit  m_bRxEr ;
     bit [7:0] m_bvRxD ;
     task new ();
endtask 
     task Copy ();
endtask 
 endclass 

class EthernetSgmiiReceiveSm  ;
     DW_VIP_ETHERNET_SGMII_RECEIVE_STATE_TYPE_ENUM  m_enCurrentState ;
     EthernetCodeGroupName  m_SgmiiBlock [3] ;
     EthernetCodeGroupName  m_PrevSgmiiBlock ;
     bit  m_bIsPrevSgmiiBlockValid ;
     bit  m_bIsReceiving ;
     integer  m_iSgmiiBlockNum ;
     bit  m_bIsQsgmii ;
     integer  m_iQsgmiiPortNum ;
     bit  m_bDisableDisparityChk ;
     event  m_evK281Received ;
     bit  m_bSyncStatus [3] ;
     DW_VIP_ETHERNET_SGMII_XMIT_TYPE_ENUM  m_enXmit ;
     Ethernet8b10bCodec  m_SgmiiDecoder ;
     event  m_evOsetReceived ;
     DW_VIP_ETHERNET_SGMII_ORDERED_SET_TYPE_ENUM  m_enOsetReceived ;
     bit [15:0] m_bvRxConfigReg ;
     bit [7:0] m_bvDecodedValue ;
     task new ();
endtask 
     task Execute ();
endtask 
     local task Receive ();
endtask 
     local task Epd2CheckEnd ();
endtask 
     local function bit carrier_detect ();
endfunction 
     local function bit Decode ();
endfunction 
     local task CopySgmiiBlock ();
endtask 
     task registerOsetReceivedEvent ();
endtask 
     task getOsetReceived ();
endtask 
     local task setOsetReceived ();
endtask 
     task setXmit ();
endtask 
 endclass 

class EthernetSgmiiTransmitOrderedSetSm  ;
     bit  m_bIsTransmitting ;
     bit  m_bIsCol ;
     DW_VIP_ETHERNET_SGMII_TRANSMIT_ORDERED_SET_STATE_TYPE_ENUM  m_enCurrentState ;
     DW_VIP_ETHERNET_SGMII_XMIT_TYPE_ENUM  m_enXmit ;
     VmtBooleanEnum  m_enIsXmitChange ;
     EthernetSgmiiReceiveSm  m_SgmiiReceiveSm ;
     task new ();
endtask 
     task Execute ();
endtask 
     local task StateTransition ();
endtask 
     local task StateExecution ();
endtask 
     local task TransmitPacket ();
endtask 
     local function bit VoidFunction ();
endfunction 
     task setXmit ();
endtask 
 endclass 

class EthernetSgmiiTransmitCodeGroupSm  ;
     bit  m_bIsTxEven ;
     bit  m_IsPortZeroSm ;
     DW_VIP_ETHERNET_SGMII_TRANSMIT_CODE_GROUP_STATE_TYPE_ENUM  m_enCurrentState ;
     bit [15:0] m_bvTxConfigReg ;
     bit [15:0] m_bvNewTxConfigReg ;
     Ethernet8b10bCodec  m_8b10bEncoder ;
     task new ();
endtask 
     task Execute ();
endtask 
     local task StateTransition ();
endtask 
     local task StateExecution ();
endtask 
     local task GenerateCodeGroups ();
endtask 
     task InjectRdError ();
endtask 
     task setTxConfigReg ();
endtask 
 endclass 

class EthernetSgmiiTransmitter  extends VmtModule ;
     bit [10:0] m_bvEncodedCodeGroup ;
     bit [10:0] m_bvQsgmii10Bitdata ;
     bit  m_bIsPortZero ;
     bit  m_bIsQsgmiiInterface ;
     bit [9:0] m_bvgmiiMiiData ;
     bit [5:0] m_bvgmiiMiiDataMii ;
     bit  m_bcrs ;
     bit  m_bcol ;
     EthernetSgmiiTransmitOrderedSetSm  m_TransmitOrderedSetSM ;
     EthernetSgmiiTransmitCodeGroupSm  m_TransmitCodeGroupSM ;
     DW_VIP_ETHERNET_SGMII_ORDERED_SET_TYPE_ENUM  m_enTxOrderedSet ;
     bit  m_bIsTxEven ;
     bit  m_bIsTxOdd ;
     bit  m_bTxOsetDotIndicate ;
     integer  m_iNumSgmiiCgs ;
     integer  m_iUpdateRdAfterErrorInjectionValue ;
     integer  m_iEwrapTimer ;
     integer  m_iTbiMacPhy ;
     integer  m_iEwrapDelay ;
     integer  m_iEwrapBufferHandle ;
     integer  m_iTbiNonAlignmentSkew ;
     bit [9:0] m_bvTbiNonAlignmentInitialValue ;
     bit  m_bTbiMacPhy ;
     VmtBooleanEnum  m_enIsTbiInterface ;
     EthernetFrameList  m_frameList ;
     integer  m_iFrameHandleFifo ;
     integer  m_iChannelId ;
     EthernetConfiguration  m_txrxConfig ;
     event  m_evAnInProgress ;
     bit  m_vmtLog_sgmii_tx_p ;
     VmtSPDrive  m_vmtSPDrive_sgmii_tx_p ;
     bit  m_vmtLog_sgmii_tx_n ;
     VmtSPDrive  m_vmtSPDrive_sgmii_tx_n ;
     bit [(10-1):0] m_vmtLog_tbi_tx_code_group ;
     VmtSPDrive  m_vmtSPDrive_tbi_tx_code_group ;
     bit  m_vmtLog_tbi_com_det ;
     VmtSPDrive  m_vmtSPDrive_tbi_com_det ;
     bit [(10-1):0] m_vmtLog_tbi_mac_tx_code_group ;
     VmtSPDrive  m_vmtSPDrive_tbi_mac_tx_code_group ;
     bit [(10-1):0] m_vmtLog_tbi_phy_tx_code_group ;
     VmtSPDrive  m_vmtSPDrive_tbi_phy_tx_code_group ;
     bit  m_vmtLog_tbi_phy_com_det ;
     VmtSPDrive  m_vmtSPDrive_tbi_phy_com_det ;
     bit  m_vmtLog_tx0_p ;
     VmtSPDrive  m_vmtSPDrive_tx0_p ;
     bit  m_vmtLog_tx0_n ;
     VmtSPDrive  m_vmtSPDrive_tx0_n ;
     bit  m_vmtLog_rtbi_mac_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rtbi_mac_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rtbi_mac_td ;
     VmtSPDrive  m_vmtSPDrive_rtbi_mac_td ;
     bit  m_vmtLog_rtbi_phy_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rtbi_phy_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rtbi_phy_td ;
     VmtSPDrive  m_vmtSPDrive_rtbi_phy_td ;
     task UpdateSgmiiOutput ();
endtask 
     task new ();
endtask 
     function bit PutGmiiData ();
endfunction 
     function getTxOsetSm ();
endfunction 
     function getTxCgSm ();
endfunction 
     task setTbiConfigParams ();
endtask 
     task setUpdateRdAfterErrorInjection ();
endtask 
 endclass 

class EthernetSgmiiDeserializer  ;
     integer  m_iMailBox ;
     task new ();
endtask 
     task PutRxBit ();
endtask 
     function bit GetUnSynchCodeGroup ();
endfunction 
 endclass 

class EthernetSynchroBuffer  ;
     bit [9:0] m_bvInputData ;
     bit [9:0] m_bvContainer ;
     integer  m_iBitCounter ;
     bit [9:0] m_bvBufferedBits ;
     integer  m_iBufferedBitPointer ;
     bit  m_bHasTheMandatorySlipBeenExecuted ;
     bit  m_bDisparityToBeSent ;
     bit  m_bNewDisparity ;
     Ethernet8b10bCodec  m_Decoder ;
     task new ();
endtask 
     task PutData ();
endtask 
     task SendData ();
endtask 
     function bit IsValidComma ();
endfunction 
     function bit IsFirstValidComma ();
endfunction 
     function bit IsInvalid ();
endfunction 
     task Next ();
endtask 
     function bit Test ();
endfunction 
     task Slip ();
endtask 
     task ForcesDisparities ();
endtask 
     function GetDecoder ();
endfunction 
     function bit IsValidComma2 ();
endfunction 
     function bit IsValidCodeGroup ();
endfunction 
     function bit IsK28_1 ();
endfunction 
     function bit IsValidComma3 ();
endfunction 
 endclass 

class EthernetSgmiiSynchroSm  ;
     bit  firstidleflag_det ;
     DW_VIP_ETHERNET_SGMII_SYNCHRO_STATE_TYPE_ENUM  m_enCurrentState ;
     DW_VIP_ETHERNET_SGMII_SYNC_STATUS_TYPE_ENUM  m_enSyncStatus ;
     event  m_evSgmiiSyncStatusChange ;
     bit  m_RxEven ;
     bit  m_bHasTheFirstCommaBeenDetected ;
     integer  m_iGoodCgs ;
     EthernetSynchroBuffer  m_Buffer ;
     bit  m_bIsQsgmii ;
     integer  m_iQsgmiiPortnum ;
     task new ();
endtask 
     local task SetInputData ();
endtask 
     local task GetOutputData ();
endtask 
     function bit GetHasTheFirstCommaBeenDetected ();
endfunction 
     local task Execute ();
endtask 
     task SetRunSyncAndGet ();
endtask 
     task TriggerSyncStatusChangeEvent ();
endtask 
 endclass 

class EthernetSgmiiReceiver  extends VmtModule ;
     bit  firstidleflag ;
     EthernetSgmiiDeserializer  m_Deserializer ;
     EthernetSgmiiSynchroSm  m_SynchroMachine ;
     EthernetSgmiiReceiveSm  m_ReceiveMachine ;
     bit  m_bv_RxDataValue ;
     bit [9:0] m_bv_UnsynchCodeGroup ;
     EthernetCodeGroupName  m_SyncCodeGroup ;
     EthernetRsGmiiRxOctet  m_OutputRsGmiiRxOctet ;
     bit  m_b_RxData_Ready ;
     bit  m_b_SyncStatus ;
     event  m_evSgmiiSyncStatusChange ;
     bit  m_b_RxEven ;
     bit  m_b_RxEvenLatched ;
     VmtBooleanEnum  m_enIsTbiCodeGroupOdd ;
     integer  m_iTbiMacPhy ;
     integer  m_iCommonMacPhy ;
     EthernetFrame  m_receivedFrame ;
     EthernetFrame  m_tmpFrame ;
     VmtBooleanEnum  m_enIsTmpFrame ;
     VmtBooleanEnum  m_enIsTbiInterface ;
     bit [9:0] b_EwrapTransmitBuffer ;
     integer  m_iEwrapBufferHandle ;
     bit  m_bIsMonitorInstantiator ;
     EthernetRxConfig  m_rxConfig ;
     integer  m_iNumSgmiiCgs ;
     task UpdateGmiiData ();
endtask 
     task getReceivedFrameErrors ();
endtask 
     task new ();
endtask 
     task PutRxBit ();
endtask 
     task GetRsGmiiRxOctet ();
endtask 
     function void GetSingleCgErrorInfo ();
endfunction 
     task GetSgmiiBlockBeforeSync ();
endtask 
     task GetSgmiiBlockAfterSync ();
endtask 
     task GetSynchroStatus ();
endtask 
     task getSgmiiSyncStatusChangeEvent ();
endtask 
     function getRxSm ();
endfunction 
 endclass 

class EthernetAnPage  extends VmtModelBase ;
     DW_VIP_ETHERNET_AN_PAGE_TYPE_ENUM  m_enPageType ;
     bit [15:0] m_bvConfigReg ;
     integer  m_iRxNumberOfErrors ;
     EthernetAnError  m_oAbilityDetectErrorVectors ;
     EthernetAnError  m_oAckDetectErrorVectors ;
     EthernetAnError  m_oCompleteAckErrorVectors ;
     EthernetAnError  m_oNextPageWaitErrorVectors ;
     EthernetAnError  m_oReceivedErrors ;
     task new ();
endtask 
     task setAnField ();
endtask 
     task getAnField ();
endtask 
     task setErrorValue ();
endtask 
     task setPageAttribute ();
endtask 
     task getPageAttribute ();
endtask 
     task updateAnErrorInfo ();
endtask 
     task getAnErrorInfo ();
endtask 
 endclass 

class EthernetAnError  extends VmtModelBase ;
     integer  m_iErrorLocation ;
     bit [15:0] m_bvErrorValue ;
     integer  m_iErrorState ;
     integer  m_iErrorType ;
     task new ();
endtask 
     task setErrorValue ();
endtask 
 endclass 

class EthernetSgmiiAutonegotiationSm  extends VmtModule ;
     EthernetAnPage  m_oPageList ;
     integer  m_iTbiTxNumOfNextPages ;
     EthernetAnPage  m_oRxPageList ;
     integer  m_iTbiRxNumOfNextPages ;
     DW_VIP_ETHERNET_SGMII_AN_STATE_TYPE_ENUM  m_enCurrentState ;
     VmtModel  m_oModelReference ;
     bit [15:0] m_bvConfigValuesInState ;
     EthernetAnPage  m_oRxCurrentPage ;
     integer  m_iAnId ;
     integer  m_iAnEnable ;
     integer  m_iAnTimeoutEnable ;
     integer  m_iAnTimeoutParam ;
     bit [15:0] m_bvTxConfigReg ;
     bit [15:0] m_bvAdvAbility ;
     bit [15:0] m_bvRxConfigReg ;
     bit [15:0] m_bvRxNextPageReg ;
     bit [15:0] m_bvAllRxNextPageReg ;
     bit [15:0] m_bvRxBasePageReg ;
     integer  m_iLinkTimerParam ;
     VmtBooleanEnum  m_enIsTbiInterface ;
     VmtBooleanEnum  m_enIsRtbiInterface ;
     bit  m_enIsKxInterface ;
     bit  m_bIsQsgmiiInterface ;
     integer  m_iPortNumber ;
     integer  m_iTbiInterfaceCompParam ;
     event  m_evRestartAn ;
     integer  m_iTbiNextPageAble ;
     integer  m_iTbiWriteNextPageNumber ;
     bit [15:0] m_bvTxNextPageReg ;
     bit  m_bRxPageReceived ;
     integer  m_iTbiRxNumberOfNp ;
     integer  m_iTbiTxNpWritePointer ;
     integer  m_iTbiRxNpReadPointer ;
     integer  m_iTbiTxNpReadPointer ;
     VmtBooleanEnum  m_enStartHasExecuted ;
     event  evAnEnableChange ;
     event  evStartAutoNegotiation ;
     integer  m_iTbiAnErrorVector ;
     integer  m_iTbiAnErrorState ;
     integer  m_iTbiAnErrorLocation ;
     bit [15:0] m_bvAbilityDetectErrorVectors ;
     bit [15:0] m_bvAckDetectErrorVectors ;
     bit [15:0] m_bvCompleteAckErrorVectors ;
     bit [15:0] m_bvNextPageWaitErrorVectors ;
     EthernetAnError  m_oIdleDetectErrors ;
     integer  m_iAbilityDetectErrorLocations ;
     integer  m_iAckDetectErrorLocations ;
     integer  m_iCompleteAckErrorLocations ;
     integer  m_iNextPageWaitErrorLocations ;
     bit [15:0] m_bvRxErrorValues ;
     integer  m_iNumberOfErrors ;
     bit  m_bLocalNpAbility ;
     bit  m_bRemoteNpAbility ;
     bit  m_bNpRx ;
     bit  m_bToggleTx ;
     bit  m_bToggleRx ;
     integer  m_iTbiCurrentNextPage ;
     VmtBooleanEnum  m_enTbiResetCodeGroupAfterError ;
     VmtBooleanEnum  m_enTbiReceivedLastNp ;
     bit [15:0] m_bvErrorValue ;
     integer  m_iErrorLocation ;
     integer  m_iErrorLocationsElapsed ;
     VmtBooleanEnum  m_enResetTxConfigRegAfterError ;
     bit  m_bIsBasePage ;
     bit  m_bErrorInjectDone ;
     event  m_evAnComplete ;
     event  m_evAnAbort ;
     integer  m_iSgmiiInterfaceCompParam ;
     VmtBooleanEnum  m_enIsAnComplete ;
     VmtBooleanEnum  m_enIsAnInProgress ;
     integer  m_iLinkTimer ;
     VmtBooleanEnum  m_enIsLinkTimerDone ;
     bit [15:0] m_bvRxAbilityMatchConfigReg ;
     integer  m_iAbilityMatchCount ;
     VmtBooleanEnum  m_enIsAbilityMatch ;
     integer  m_iAcknowledgeMatchCount ;
     VmtBooleanEnum  m_enIsAcknowledgeMatch ;
     VmtBooleanEnum  m_enIsConsistencyMatch ;
     integer  m_iIdleMatchCount ;
     VmtBooleanEnum  m_enIsIdleMatch ;
     event  m_evAutonegotiationProcess ;
     EthernetSgmiiTransmitOrderedSetSm  m_TxOsetSm ;
     EthernetSgmiiTransmitCodeGroupSm  m_TxCgSm ;
     EthernetSgmiiReceiveSm  m_RxSm ;
     event  m_evOsetReceived ;
     bit  m_bNullPageRx ;
     DW_VIP_ETHERNET_SGMII_ORDERED_SET_TYPE_ENUM  m_enOsetReceived ;
     bit [15:0] m_bvAllConfigRegValues ;
     bit  m_bIsBasePageDone ;
     task new ();
endtask 
     task restartAn ();
endtask 
     task abortAn ();
endtask 
     protected task autonegotiationProcess ();
endtask 
     virtual function integer setAnConfigParam ();
endfunction 
     virtual function integer getAnConfigParam ();
endfunction 
     task setErrorValue ();
endtask 
     local task readRxConfigRegProcess ();
endtask 
     local task stateExecution ();
endtask 
     local task startLinkTimer ();
endtask 
     local task decrementLinkTimer ();
endtask 
     virtual protected task resolvePriority ();
endtask 
     virtual protected task resolveTbiPriority ();
endtask 
     local task setXmit ();
endtask 
     local task resetInternalVariables ();
endtask 
     local task injectTbiAnError ();
endtask 
     local task storeConfigRegValues ();
endtask 
     local task getErrorValues ();
endtask 
     local task storeConfigValues ();
endtask 
     local task storeErrorValuesInState ();
endtask 
     local task checkErrorValuesInState ();
endtask 
     local task sortAnErrors ();
endtask 
 endclass 

class EthernetBackplaneAnPage  extends VmtModelBase ;
     DW_VIP_ETHERNET_BACKPLANE_AN_PAGE_TYPE_ENUM  m_enPageType ;
     bit [47:0] m_bvConfigReg ;
     integer  m_iRxNumberOfErrors ;
     EthernetBackplaneAnError  m_oAbilityDetectErrorVectors ;
     EthernetBackplaneAnError  m_oAckDetectErrorVectors ;
     EthernetBackplaneAnError  m_oCompleteAckErrorVectors ;
     EthernetBackplaneAnError  m_oNextPageWaitErrorVectors ;
     EthernetBackplaneAnError  m_oReceivedErrors ;
     task new ();
endtask 
     task setAnField ();
endtask 
     task getAnField ();
endtask 
     task setErrorValue ();
endtask 
     task setPageAttribute ();
endtask 
     task getPageAttribute ();
endtask 
     task updateAnErrorInfo ();
endtask 
     task getAnErrorInfo ();
endtask 
 endclass 

class EthernetBackplaneAnError  extends VmtModelBase ;
     integer  m_iErrorLocation ;
     bit [15:0] m_bvErrorValue ;
     integer  m_iErrorState ;
     integer  m_iErrorType ;
     task new ();
endtask 
     task setErrorValue ();
endtask 
 endclass 

class EthernetBackplaneAnSm  extends VmtModule ;
     EthernetBackplaneAnPage  m_oTxPageList ;
     integer  m_iTxNumOfNextPages ;
     EthernetBackplaneAnPage  m_oRxPageList ;
     integer  m_iRxNumOfNextPages ;
     bit [48:0] m_bvTxLinkCodeword ;
     bit [48:0] m_bvRxLinkCodeword ;
     VmtBooleanEnum  m_enIsAnComplete ;
     VmtBooleanEnum  m_enIsAnInProgress ;
     event  m_evAnInProgress ;
     DW_VIP_ETHERNET_BACKPLANE_AN_TRANSMIT_STATE_TYPE_ENUM  m_enCurrentStateTx ;
     DW_VIP_ETHERNET_BACKPLANE_AN_RECEIVE_STATE_TYPE_ENUM  m_enCurrentStateRx ;
     DW_VIP_ETHERNET_BACKPLANE_AN_ARBITRATION_STATE_TYPE_ENUM  m_enCurrentStateArb ;
     VmtModel  m_oModelReference ;
     EthernetBackplaneAnPage  m_oRxCurrentPage ;
     integer  m_iAnId ;
     integer  m_iInterfaceType ;
     VmtBooleanEnum  m_enAnEnable ;
     VmtBooleanEnum  m_enLpAnEnable ;
     VmtBooleanEnum  m_enAnAble ;
     VmtBooleanEnum  m_enAnTimeoutEnable ;
     VmtBooleanEnum  m_enAnParallelDetectionEnable ;
     integer  m_iAnTimeoutParam ;
     bit [47:0] m_bvTxConfigReg ;
     bit [47:0] m_bvRxConfigReg ;
     bit [47:0] m_bvAdvAbilityReg ;
     bit [47:0] m_bvLpAdvAbilityReg ;
     bit [47:0] m_bvNextPageTx ;
     bit [47:0] m_bvRxNextPageReg ;
     bit [47:0] m_bvTxNextPageReg ;
     bit [4:0] m_bvTxNonce ;
     bit [4:0] m_bvRxNonce ;
     bit [4:0] m_bvEchoedNonce ;
     bit  m_bRxPageReceived ;
     integer  m_iRxNumberOfNp ;
     integer  m_iTxNpPointer ;
     integer  m_iRxNpPointer ;
     integer  m_iTxNpReadPointer ;
     VmtBooleanEnum  m_enStartHasExecuted ;
     event  evAnEnableChange ;
     event  evStartAutoNegotiation ;
     VmtBooleanEnum  m_enTransDetected ;
     event  m_evPageReceived ;
     event  m_evMvDetected ;
     integer  m_iAnErrorVector ;
     integer  m_iAnErrorState ;
     integer  m_iAnErrorLocation ;
     bit [15:0] m_bvAbilityDetectErrorVectors ;
     bit [15:0] m_bvAckDetectErrorVectors ;
     bit [15:0] m_bvCompleteAckErrorVectors ;
     bit [15:0] m_bvNextPageWaitErrorVectors ;
     integer  m_iAbilityDetectErrorLocations ;
     integer  m_iAckDetectErrorLocations ;
     integer  m_iCompleteAckErrorLocations ;
     integer  m_iNextPageWaitErrorLocations ;
     bit [15:0] m_bvRxErrorValues ;
     integer  m_iNumberOfErrors ;
     bit [2:0] m_bvLinkStatus ;
     bit [2:0] m_bvLinkControl ;
     bit [7:0] m_bvCodeSelReg ;
     bit  m_bLocalNpAbility ;
     bit  m_bRemoteNpAbility ;
     bit  m_bNpRx ;
     bit  m_bToggleTx ;
     bit  m_bToggleRx ;
     bit [15:0] m_bvErrorValue ;
     integer  m_iErrorLocation ;
     integer  m_iErrorLocationsElapsed ;
     VmtBooleanEnum  m_enResetTxConfigRegAfterError ;
     bit  m_bIsBasePage ;
     bit  m_bErrorInjectDone ;
     event  m_evAnComplete ;
     event  m_evAnStarted ;
     event  m_evAnRestarted ;
     event  m_evAnTimedOut ;
     event  m_evAnAbort ;
     VmtBooleanEnum  m_enAbilityMatch ;
     bit [47:0] m_bvAbilityMatchWord ;
     VmtBooleanEnum  m_enAckFinished ;
     VmtBooleanEnum  m_enAckNonceMatch ;
     VmtBooleanEnum  m_enNonceMatch ;
     VmtBooleanEnum  m_enAckMatch ;
     VmtBooleanEnum  m_enAnLinkGood ;
     VmtBooleanEnum  m_enAnReceiveIdle ;
     VmtBooleanEnum  m_enIsBasePage ;
     bit  m_bCodeSel ;
     VmtBooleanEnum  m_enCompleteAck ;
     VmtBooleanEnum  m_enTransmitAbility ;
     VmtBooleanEnum  m_enTransmitDisable ;
     VmtBooleanEnum  m_enTransmitAck ;
     VmtBooleanEnum  m_enConsistencyMatch ;
     VmtBooleanEnum  m_enDetectMvPair ;
     VmtBooleanEnum  m_enDetectTransition ;
     VmtBooleanEnum  m_enIncompatibleLink ;
     VmtBooleanEnum  m_enPageTestMaxTimerDone ;
     VmtBooleanEnum  m_enPageTestMinTimerDone ;
     VmtBooleanEnum  m_enClockDetMaxTimerDone ;
     VmtBooleanEnum  m_enClockDetMinTimerDone ;
     VmtBooleanEnum  m_enDataDetMaxTimerDone ;
     VmtBooleanEnum  m_enDataDetMinTimerDone ;
     VmtBooleanEnum  m_enPulseTooShort ;
     VmtBooleanEnum  m_enPulseTooLong ;
     VmtBooleanEnum  m_enNextPageLoaded ;
     VmtBooleanEnum  m_enParallelDetFault ;
     VmtBooleanEnum  m_enSingleLinkReady ;
     VmtBooleanEnum  m_enPageRx ;
     DW_VIP_ETHERNET_BACKPLANE_AN_TD_ANEG_TYPE_ENUM  m_enTdAneg ;
     integer  m_iHcd ;
     integer  m_iBreakLinkTimer ;
     integer  m_iClockDetectMinTimer ;
     integer  m_iClockDetectMaxTimer ;
     integer  m_iDataDetectMinTimer ;
     integer  m_iDataDetectMaxTimer ;
     integer  m_iIntervalTimer ;
     integer  m_iLinkFailInhibitTimer ;
     integer  m_iPageTestMaxTimer ;
     integer  m_iPageTestMinTimer ;
     integer  m_iAnegWaitTimer ;
     bit  m_bDataDetected ;
     bit  m_bClockDetected ;
     integer  m_iShortPulseWidth ;
     integer  m_iMvDelimiterTimer ;
     integer  m_iMvDetectWindow ;
     bit  m_bTdAnegLast ;
     integer  m_iRemainingAckCnt ;
     integer  m_iRxBitCnt ;
     integer  m_iTxBitCnt ;
     VmtBooleanEnum  m_enIsLinkTimerDone ;
     task new ();
endtask 
     task restartAn ();
endtask 
     task abortAn ();
endtask 
     virtual function integer setAnConfigParam ();
endfunction 
     virtual function integer getAnConfigParam ();
endfunction 
     local task txAneg ();
endtask 
     local task rxSmProcess ();
endtask 
     local task txSmProcess ();
endtask 
     local task arbSmProcess ();
endtask 
     local task anSmProcess ();
endtask 
     local function bit codeSel ();
endfunction 
     local task detectMvPair ();
endtask 
     local task detectTransition ();
endtask 
     local task startClockDetMaxTimer ();
endtask 
     local task startClockDetMinTimer ();
endtask 
     local task startDataDetMaxTimer ();
endtask 
     local task startDataDetMinTimer ();
endtask 
     local task startLinkFailInhibitTimer ();
endtask 
 endclass 

class EthernetRgmiiTransmitter  extends VmtModule ;
     EthernetTxConfig  m_txConfig ;
     integer  m_iMacPhy ;
     bit [1:0] m_bvSpeedOfOperation ;
     integer  m_iChannelId ;
     bit  m_vmtLog_rgmii_mac_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rgmii_mac_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rgmii_mac_td ;
     VmtSPDrive  m_vmtSPDrive_rgmii_mac_td ;
     bit  m_vmtLog_rgmii_phy_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rgmii_phy_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rgmii_phy_td ;
     VmtSPDrive  m_vmtSPDrive_rgmii_phy_td ;
     task TransmitRgmiiMacOutput ();
endtask 
     task TransmitRgmiiPhyOutput ();
endtask 
     task new ();
endtask 
 endclass 

class EthernetRmiiTransmitter  extends VmtModule ;
     EthernetTxConfig  m_txConfig ;
     integer  m_iMacPhy ;
     bit [1:0] m_bvSpeedOfOperation ;
     integer  m_iChannelId ;
     bit [(2-1):0] m_vmtLog_rmii_mac_txd ;
     VmtSPDrive  m_vmtSPDrive_rmii_mac_txd ;
     bit  m_vmtLog_rmii_mac_tx_en ;
     VmtSPDrive  m_vmtSPDrive_rmii_mac_tx_en ;
     bit [(2-1):0] m_vmtLog_rmii_phy_txd ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_txd ;
     bit  m_vmtLog_rmii_phy_tx_er ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_tx_er ;
     bit  m_vmtLog_rmii_phy_crs_dv ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_crs_dv ;
     task TransmitRmiiMacOutput ();
endtask 
     task TransmitRmiiPhyOutput ();
endtask 
     task new ();
endtask 
 endclass 

class EthernetRgmiiReceiver  extends VmtModule ;
     bit  m_bIsMonitorInstantiator ;
     integer  m_iSpeedOfOperation ;
     integer  m_iDirection ;
     integer  m_iFullDuplex ;
     bit [7:0] m_bvSampledRgmiiRd ;
     bit  m_bSampledRgmiiRxCtl_Pos ;
     bit  m_bSampledRgmiiRxCtl_Neg ;
     bit  m_bLinkStatus ;
     bit [1:0] m_bSpeedStatus ;
     bit  m_bDuplexStatus ;
     bit  m_bChangeDetected ;
     EthernetRxConfig  m_rxConfig ;
     task ReceiveRgmiiMonitor ();
endtask 
     task ReceiveRgmiiTxrx ();
endtask 
     task getRgmiiData ();
endtask 
     task execGetPhyStatus ();
endtask 
     task new ();
endtask 
 endclass 

class EthernetRmiiReceiver  extends VmtModule ;
     bit  m_bIsMonitorInstantiator ;
     integer  m_iSpeedOfOperation ;
     integer  m_iDirection ;
     integer  m_iFullDuplex ;
     bit [1:0] m_bvSampledRmiiRxd_1st_dibit ;
     bit [1:0] m_bvSampledRmiiRxd_2nd_dibit ;
     bit  m_bSampledRmiiCrs_Dv ;
     bit  m_bSampledRmiiRx_Er ;
     bit  m_bSampledRmiiRx_En ;
     bit [1:0] bvRmiiRxd_1st_dibit ;
     bit [1:0] bvRmiiRxd_2nd_dibit ;
     bit  bRmiiCrs_Dv ;
     bit  bRmiiRx_Er ;
     bit  bRmiiRx_En ;
     EthernetRxConfig  m_rxConfig ;
     task ReceiveRmiiMonitor ();
endtask 
     task ReceiveRmiiTxrx ();
endtask 
     task getRmiiData ();
endtask 
     task new ();
endtask 
 endclass 

class Ethernet10GBaseKRTransmitter  extends VmtModule ;
     EthernetTxConfig  m_txConfig ;
     integer  m_bBypassScrambler ;
     integer  m_iChannelId ;
     EthernetXgmiiFrame  FrameXgmii ;
     integer  m_iKRFrameHandleFifo ;
     VmtBooleanEnum  m_enIsAnInProgress ;
     event  m_evAnStarted ;
     event  m_evAnRestarted ;
     event  m_evAnComplete ;
     event  m_evAnInProgress ;
     bit [31:0] m_bvScramState [2] ;
     integer  m_iErrorCount ;
     integer  m_iErrorType [*] ;
     bit [15:0] m_bvErrorLocAndBlockNum [*] ;
     integer  m_iBlockNum [*] ;
     bit [47:0] m_bvErrorValue [*] ;
     bit [7:0] m_bv8ErrorValue [*] ;
     integer  m_iBlockNumCount ;
     XgmiiStateEnum  enXgmiiState ;
     XgmiiStateEnum  nxtState ;
     bit  m_bResetBlockCount ;
     bit [65:0] m_bvTxEncodedData ;
     bit [65:0] m_bvTxEncodedDataWithInjectedError ;
     bit [2:0] m_bvCurrState ;
     bit [2:0] m_bvNextState ;
     bit  m_bLsbOtherThanOST ;
     bit  m_bLsbOrderedSet ;
     bit  m_bOneOrdSetAnd4ValidCtrlCodes ;
     bit  m_bValidOrderedSet ;
     bit  m_bAllIdles ;
     bit  m_bMsbOtherThanOST ;
     bit  m_bBlockTypeT ;
     bit  m_bBlockTypeE ;
     bit  m_bBlockTypeD ;
     bit  m_bBlockTypeS ;
     bit  m_bBlockTypeC ;
     bit  m_vmtLog_tx0_p ;
     VmtSPDrive  m_vmtSPDrive_tx0_p ;
     bit  m_vmtLog_tx0_n ;
     VmtSPDrive  m_vmtSPDrive_tx0_n ;
     bit  m_vmtLog_tx1_p ;
     VmtSPDrive  m_vmtSPDrive_tx1_p ;
     bit  m_vmtLog_tx1_n ;
     VmtSPDrive  m_vmtSPDrive_tx1_n ;
     bit  m_vmtLog_tx2_p ;
     VmtSPDrive  m_vmtSPDrive_tx2_p ;
     bit  m_vmtLog_tx2_n ;
     VmtSPDrive  m_vmtSPDrive_tx2_n ;
     bit  m_vmtLog_tx3_p ;
     VmtSPDrive  m_vmtSPDrive_tx3_p ;
     bit  m_vmtLog_tx3_n ;
     VmtSPDrive  m_vmtSPDrive_tx3_n ;
     task Transmit10GBaseKROutput ();
endtask 
     local function bit get10GBaseKRScrambledData ();
endfunction 
     local function bit getEncodedIdleOrError ();
endfunction 
     local task Encode10GBaseKR ();
endtask 
     local task TransmitSm ();
endtask 
     local task Serializer ();
endtask 
     local task get10GBaseKRErrorValue ();
endtask 
     local task XgmiiFrameSm ();
endtask 
     task new ();
endtask 
 endclass 

class EthernetGmiiTransmitter  extends EthernetTransmitter ;
     integer  m_iMedium ;
     string  m_sTxState ;
     integer  m_iComponentType ;
     integer  m_halfDuplex ;
     integer  m_bTransmitting ;
     integer  m_bTransmittingDataFrame ;
     integer  m_bTransmittingIdle ;
     event  m_evSyncIsSet ;
     bit  m_bSyncHasBeenSet ;
     bit  m_bSyncHasBeenDetected ;
     integer  m_iPortNumber ;
     bit [7:0] m_bvtempMiiGmiiTxd ;
     bit  m_btempMiiGmiiTxEr ;
     bit  m_btempMiiGmiiTxEn ;
     bit  m_btempMiiGmiiCrs ;
     bit  m_btempMiiGmiiCol ;
     bit  m_btempMiiGmiiRxDv ;
     bit  m_btempMiiGmiiRxEr ;
     bit [7:0] m_bvtempMiiGmiiRxD ;
     bit  m_bTransmitHalted ;
     integer  m_iWaitBeforeTx ;
     integer  m_iNumOfBytesToBeSent ;
     EthernetFrame  m_currentFrame ;
     EthernetFrame  m_transmittedFrame ;
     integer  m_iMaxJamSizeValue ;
     integer  m_iDeferCrsValue ;
     bit [7:0] m_bvJamValue ;
     integer  m_iDelayToCollValue ;
     integer  m_iDelayCrsToTxEnValue ;
     integer  m_iDelayCrsAfterRxDvHighValue ;
     integer  m_iDelayCrsAfterRxDvLowValue ;
     integer  m_iExtensionBitLength ;
     integer  m_iBackoffLimit ;
     integer  m_iMaxDeferTimeValue ;
     bit  m_bBurstMode ;
     integer  m_iBurstLimit ;
     bit  m_bNoRetryCollision ;
     integer  m_iAttemptLimit ;
     integer  m_iAttempts ;
     integer  m_iSlotTimeValue ;
     bit  m_bDecrementIpgLength ;
     bit  m_bDeferralCounterIncremented ;
     bit  m_bTransmittingValues ;
     integer  m_iSingleCollisionFramesCount ;
     integer  m_iMultipleCollisionFramesCount ;
     integer  m_iLateCollisionCount ;
     integer  m_iFramesAbortedDueToXsCollsCount ;
     integer  m_iFramesWithDeferredXmissionsCount ;
     integer  m_iCarrierSenseErrorsCount ;
     integer  m_iFramesWithExcessiveDeferralCount ;
     integer  m_iCollisionFramesArray [*] ;
     integer  m_iFilteredCollisionCount ;
     EthernetSgmiiTransmitter  m_EthernetSgmiiTransmitter ;
     EthernetRgmiiTransmitter  m_EthernetRgmiiTransmitter ;
     VmtBooleanEnum  m_enIsSgmiiInterface ;
     VmtBooleanEnum  m_enIsTbiInterface ;
     VmtBooleanEnum  m_enIsRgmiiInterface ;
     VmtBooleanEnum  m_enIsQsgmiiInterface ;
     integer  m_iFrameHandleFifo ;
     EthernetSgmiiTransmitter  m_EthernetTbiTransmitter ;
     task setSgmiiTx ();
endtask 
     task setTbiTx ();
endtask 
     task setRgmiiTx ();
endtask 
     task driveCrsCol ();
endtask 
     task new ();
endtask 
     task createFrame ();
endtask 
     task createPTPMsg ();
endtask 
     task transmitIdle ();
endtask 
     task destroyIdle ();
endtask 
     virtual task transmitTxFrame ();
endtask 
     task transmitPauseFrame ();
endtask 
     protected task decrementPauseTimer ();
endtask 
     protected task transmitFrame ();
endtask 
     virtual protected task putOctet ();
endtask 
     protected function bit getNextOctet ();
endfunction 
     task transmitPTPFrame ();
endtask 
     local function bit waitForCrs ();
endfunction 
     virtual task incrCounter ();
endtask 
     virtual task readCounter ();
endtask 
     task transmitLpIdle ();
endtask 
     task resetStatistics ();
endtask 
     task initConfigParams ();
endtask 
     task sendTransmittedMessage ();
endtask 
     function void isSgmiiInterfaceType ();
endfunction 
     function void isRgmiiInterfaceType ();
endfunction 
 endclass 

class EthernetQsgmiiTransmitter  extends EthernetTransmitter ;
     bit [7:0] m_bvMiiGmiiTxd [4] ;
     bit  m_bMiiGmiiTxEr [4] ;
     bit  m_bMiiGmiiTxEn [4] ;
     bit [10:0] m_bvInput10BitData [4] ;
     bit [8:0] m_bOutputOfMux ;
     Ethernet8b10bCodec  m_qsgmiiEncoderDecoder ;
     bit  m_vmtLog_qsgmii_tx_p ;
     VmtSPDrive  m_vmtSPDrive_qsgmii_tx_p ;
     bit  m_vmtLog_qsgmii_tx_n ;
     VmtSPDrive  m_vmtSPDrive_qsgmii_tx_n ;
     task new ();
endtask 
     task muxGmiiMiiPorts ();
endtask 
     virtual task transmitPTPFrame ();
endtask 
     virtual task transmitPauseFrame ();
endtask 
 endclass 

class Ethernet10GBaseKRSyncSm  ;
     DW_VIP_ETHERNET_10GBASEKR_SYNC_STATES  m_enCurrentState ;
     bit [65:0] m_bvBufferedBlock ;
     bit [65:0] m_bvContainer ;
     integer  m_iBufferPtr ;
     integer  m_iNumBits ;
     VmtBooleanEnum  m_enBlockLock ;
     bit  m_bFirstBlock ;
     VmtBooleanEnum  m_enTestSyncHdr ;
     integer  m_iSyncHdrCount ;
     integer  m_iInvalidSyncHdrCount ;
     task new ();
endtask 
     task SetInputBlock ();
endtask 
     task Execute ();
endtask 
     task GetOutputBlock ();
endtask 
     task NextBlock ();
endtask 
     local function bit SyncHdrValid ();
endfunction 
     local task Slip ();
endtask 
 endclass 

class Ethernet10GBaseKRReceiver  extends VmtModule ;
     EthernetRxConfig  m_rxConfig ;
     Ethernet10GBaseKRDeserializer  m_deSerializer ;
     Ethernet10GBaseKRSyncSm  m_synchroSm ;
     Ethernet10GBaseKRReceiveSm  m_receiveSm ;
     event  m_evBlkClk ;
     event  m_evXgmiiDriven ;
     bit [31:0] m_bvDescramState [2] ;
     event  m_evAnComplete ;
     event  m_evStartHasExecuted ;
     bit [65:0] m_bvScrambledBlock ;
     event  m_evAnInProgress ;
     task new ();
endtask 
     function bit deScrambleParallel ();
endfunction 
     task getBlockErrorInfo ();
endtask 
     function bit getUnScrambledBlock ();
endfunction 
     function bit getScrambledBlock ();
endfunction 
     local task driveXgmii ();
endtask 
     local task generateBlkClk ();
endtask 
 endclass 

class Ethernet10GBaseKRDecoder  ;
     bit [7:0] m_bvCtrlMap [bit] ;
     task new ();
endtask 
     function integer Decode ();
endfunction 
     local function bit isValidCtrlChar ();
endfunction 
     local function bit isValidOcode ();
endfunction 
 endclass 

class Ethernet10GBaseKRDeserializer  ;
     integer  m_iMailBox ;
     task new ();
endtask 
     task PutRxBit ();
endtask 
     function bit GetUnSynchedBlock ();
endfunction 
 endclass 

class Ethernet10GBaseKRReceiveSm  ;
     bit [71:0] m_bvRxRaw ;
     bit [65:0] m_bvRxCoded ;
     bit [65:0] m_bvRxCodedNxt ;
     integer  m_iblockNumber ;
     DW_VIP_ETHERNET_10GBASEKR_RX_STATES  m_enCurrentState ;
     integer  m_iRxType ;
     integer  m_iRxTypeNxt ;
     task new ();
endtask 
     task run ();
endtask 
 endclass 

class EthernetTxrxImplementation  extends VmtModelBase ;
     EthernetTransmitter  m_transmitter ;
     EthernetTransmitter  m_transmitterArray [4] ;
     EthernetReceiver  m_receiver ;
     EthernetReceiver  m_receiverArray [4] ;
     EthernetXauiTransmitter  m_XauiTransmitter ;
     EthernetRxauiTransmitter  m_rxauiTransmitter ;
     EthernetRxauiReceiver  m_rxauiReceiver ;
     Ethernet10GBaseKRTransmitter  m_10GBaseKRTransmitter ;
     Ethernet10GBaseKRReceiver  m_10GBaseKRReceiver ;
     EthernetPTPModule  m_ptpModule ;
     EthernetPTPSyncIntervalTimer  m_ptpTimer ;
     EthernetSgmiiTransmitter  m_SgmiiTransmitter ;
     EthernetSgmiiTransmitter  m_SgmiiTransmitterArray [4] ;
     EthernetSgmiiReceiver  m_SgmiiReceiver ;
     EthernetSgmiiReceiver  m_SgmiiReceiverArray [4] ;
     EthernetSgmiiAutonegotiationSm  m_AutonegotiationSm ;
     EthernetBackplaneAnSm  m_BackplaneAutonegotiationSm ;
     EthernetSgmiiAutonegotiationSm  m_AutonegotiationSmArray [4] ;
     EthernetSgmiiTransmitter  m_TbiTransmitter ;
     EthernetSgmiiReceiver  m_TbiReceiver ;
     EthernetRgmiiTransmitter  m_RgmiiTransmitter ;
     EthernetRmiiTransmitter  m_RmiiTransmitter ;
     EthernetRgmiiReceiver  m_RgmiiReceiver ;
     EthernetRmiiReceiver  m_RmiiReceiver ;
     EthernetPauseTimer  m_pauseTimer ;
     EthernetFrameList  m_frameList ;
     bit  m_bLaunching ;
     EthernetTxConfig  txConfigArray [4] ;
     EthernetRxConfig  rxConfigArray [4] ;
     EthernetConfiguration  mConfig ;
     event  m_evLaunchDone ;
     event  m_evPTPEnabled ;
     task new ();
endtask 
     function getTransmitter ();
endfunction 
     function getReceiver ();
endfunction 
     task launchDone ();
endtask 
     virtual task execSetConfigParam ();
endtask 
     virtual task execGetConfigParam ();
endtask 
     virtual task execSetMacAddr ();
endtask 
     virtual task execGetMacAddr ();
endtask 
     virtual task execGetReceptionStatistics ();
endtask 
     virtual task execGetCsmacdStatistics ();
endtask 
     virtual task execGetErrorStatus ();
endtask 
     virtual task execGetErrorInfo ();
endtask 
     virtual task execAddGroupAddr ();
endtask 
     virtual task execDeleteGroupAddr ();
endtask 
     virtual task execReadGroupAddr ();
endtask 
     virtual task execQueryGroupAddr ();
endtask 
     virtual task execAddQtagValue ();
endtask 
     virtual task execQueryQtagValue ();
endtask 
     virtual task execResetModelSpecific ();
endtask 
     task execNewFrame ();
endtask 
     task execCopyFrame ();
endtask 
     task execDeleteFrame ();
endtask 
     task execSetFrameField ();
endtask 
     task execGetFrameField ();
endtask 
     virtual task execSetFrameAttribute ();
endtask 
     virtual task execGetFrameAttribute ();
endtask 
     task execInitFrameData ();
endtask 
     task execSetFrameData ();
endtask 
     task execGetFrameData ();
endtask 
     virtual task execGeneratePauseFrame ();
endtask 
     virtual task execTransmit ();
endtask 
     virtual task execIdle ();
endtask 
     virtual task destroyIdle ();
endtask 
     virtual task execInjectXgmiiError ();
endtask 
     virtual task execGenerateFault ();
endtask 
     virtual task execInsertLinkMsg ();
endtask 
     virtual task execGetLinkMsgInfo ();
endtask 
     virtual task execInjectXauiError ();
endtask 
     virtual task execInjectSmiiError ();
endtask 
     virtual task execInjectMiiError ();
endtask 
     virtual task execInjectGmiiError ();
endtask 
     virtual task execSetCsmacdControl ();
endtask 
     virtual task execInjectSgmiiError ();
endtask 
     virtual task generateClock ();
endtask 
     virtual task execSetPageAttribute ();
endtask 
     virtual task execSetPageField ();
endtask 
     virtual task execGetPageAttribute ();
endtask 
     virtual task execGetPageField ();
endtask 
     virtual task execInjectAnError ();
endtask 
     virtual task execGetAnErrorInfo ();
endtask 
     virtual task execRestartAn ();
endtask 
     virtual task execAbortAn ();
endtask 
     virtual task execGetPhyStatus ();
endtask 
     virtual task execCreatePTPMsg ();
endtask 
     virtual task execGetPTPtimeStamp ();
endtask 
     virtual task execInject10GBaseKRError ();
endtask 
     virtual task execGenerateLpIdle ();
endtask 
     virtual protected task waitForInternalClock ();
endtask 
     local task connectSignals ();
endtask 
 endclass 

class EthernetTxrxBitVectorArg48  extends VmtArg ;
     bit [(48-1):0] m_value ;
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

class EthernetTxrxBitVectorArg24  extends VmtArg ;
     bit [(24-1):0] m_value ;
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

class EthernetTxrxBitVectorArg16  extends VmtArg ;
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

class EthernetTxrxCommand  extends VmtCmd ;
     EthernetUtils  ethernetUtilsObj ;
     task new ();
endtask 
     protected task checkMacAddress ();
endtask 
     protected task checkFrameHandle ();
endtask 
     protected task checkFieldName ();
endtask 
     protected task checkAttributeName ();
endtask 
     protected task checkAttributeValue ();
endtask 
     protected task checkLocation ();
endtask 
     protected task checkErrorNum ();
endtask 
     protected task checkFrameType ();
endtask 
     protected task checkGroupAddress ();
endtask 
     protected task checkFirstNextAddr ();
endtask 
     protected task checkQtagVal ();
endtask 
     protected task checkMemberName ();
endtask 
     protected task checkPauseQuanta ();
endtask 
     protected task checkErrorType ();
endtask 
     protected task checkErrorValue ();
endtask 
     protected task checkFaultDuration ();
endtask 
     protected task checkFaultInterval ();
endtask 
     protected task checkLinkMsgType ();
endtask 
     protected task checkLinkMsgLocation ();
endtask 
     protected task checkMsgNum ();
endtask 
     protected task checkCsmacdMemberName ();
endtask 
     protected function integer checkWidth ();
endfunction 
     protected task checkAnRestart ();
endtask 
     protected task checkAnPageNumber ();
endtask 
     protected task checkAnAttributeName ();
endtask 
     protected task checkAnAttributeValue ();
endtask 
     protected task checkAnFieldName ();
endtask 
     protected task checkAnFieldValue ();
endtask 
     protected task checkAnErrorValues ();
endtask 
 endclass 

class EthernetTxrxSetConfigParamQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_parameter ;
     VmtIntegerArg  m_value ;
     VmtIntegerArg  m_portNum ;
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

class EthernetTxrxGetConfigParamQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_parameter ;
     VmtIntegerArg  m_value ;
     VmtIntegerArg  m_portNum ;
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

class EthernetTxrxIdleCommand  extends VmtCmd ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     task destructor ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxSetMacAddrQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     EthernetTxrxBitVectorArg48  m_macAddr ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
 endclass 

class EthernetTxrxGetMacAddrQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     EthernetTxrxBitVectorArg48  m_macAddr ;
     VmtIntegerArg  m_portNum ;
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
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
 endclass 

class EthernetTxrxSetMacAddrCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     EthernetTxrxBitVectorArg48  m_macAddr ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
 endclass 

class EthernetTxrxGetMacAddrCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     EthernetTxrxBitVectorArg48  m_macAddr ;
     VmtIntegerArg  m_portNum ;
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
     function integer isZeroCycle ();
endfunction 
     function integer isConfigureCommand ();
endfunction 
 endclass 

class EthernetTxrxSetFrameFieldCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_fieldName ;
     EthernetTxrxBitVectorArg48  m_fieldValue ;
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

class EthernetTxrxGetFrameFieldCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_fieldName ;
     EthernetTxrxBitVectorArg48  m_fieldValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxSetFrameAttributeCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_attributeName ;
     VmtIntegerArg  m_attributeValue ;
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

class EthernetTxrxGetFrameAttributeCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_attributeName ;
     VmtIntegerArg  m_attributeValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxInitFrameDataCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_pattern ;
     VmtBitVectorArg32  m_dataValue ;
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

class EthernetTxrxSetFrameDataCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_width ;
     VmtIntegerArg  m_location ;
     VmtBitVectorArg32  m_dataValue ;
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

class EthernetTxrxGetFrameDataCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_width ;
     VmtIntegerArg  m_location ;
     VmtBitVectorArg32  m_dataValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxGetErrorStatusCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtBitVectorArg64  m_errorStatus ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function bit getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxGetErrorInfoCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorNum ;
     VmtIntegerArg  m_errorType ;
     VmtIntegerArg  m_errorLocation ;
     EthernetTxrxBitVectorArg48  m_errorVal ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     task getData ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxNewFrameQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameType ;
     VmtIntegerArg  m_dataLength ;
     EthernetTxrxBitVectorArg48  m_dest ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxNewFrameCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameType ;
     VmtIntegerArg  m_dataLength ;
     EthernetTxrxBitVectorArg48  m_dest ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxCopyFrameCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_newFrameHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxDeleteFrameCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxAddGroupAddrQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     EthernetTxrxBitVectorArg48  m_addAddr ;
     VmtIntegerArg  m_portNum ;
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

class EthernetTxrxDeleteGroupAddrQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     EthernetTxrxBitVectorArg48  m_deleteAddr ;
     VmtIntegerArg  m_portNum ;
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

class EthernetTxrxReadGroupAddrQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_firstNextAddr ;
     EthernetTxrxBitVectorArg48  m_readAddr ;
     VmtIntegerArg  m_status ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     task getData ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxQueryGroupAddrQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     EthernetTxrxBitVectorArg48  m_queryAddr ;
     VmtIntegerArg  m_status ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxAddGroupAddrCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     EthernetTxrxBitVectorArg48  m_addAddr ;
     VmtIntegerArg  m_portNum ;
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

class EthernetTxrxDeleteGroupAddrCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     EthernetTxrxBitVectorArg48  m_deleteAddr ;
     VmtIntegerArg  m_portNum ;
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

class EthernetTxrxReadGroupAddrCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_firstNextAddr ;
     EthernetTxrxBitVectorArg48  m_readAddr ;
     VmtIntegerArg  m_status ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     task getData ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxQueryGroupAddrCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     EthernetTxrxBitVectorArg48  m_queryAddr ;
     VmtIntegerArg  m_status ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxAddQtagValueCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     EthernetTxrxBitVectorArg16  m_addQtag ;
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

class EthernetTxrxGetReceptionStatisticsCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_memberName ;
     VmtIntegerArg  m_memberValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxGetCsmacdStatisticsCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_memberName ;
     VmtIntegerArg  m_memberValue ;
     VmtIntegerArg  m_attemptsNumber ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getData ();
endfunction 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxSetCsmacdControlCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_controlId ;
     VmtIntegerArg  m_value ;
     VmtIntegerArg  m_numDelayClocks ;
     VmtIntegerArg  m_numDriveClocks ;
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
     task checkSetCsmacdControl ();
endtask 
 endclass 

class EthernetTxrxGeneratePauseFrameQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pauseQuanta ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxGeneratePauseFrameCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pauseQuanta ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxInjectXgmiiErrorCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorType ;
     VmtIntegerArg  m_location ;
     EthernetTxrxBitVectorArg48  m_value ;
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

class EthernetTxrxInjectGmiiErrorCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorType ;
     VmtIntegerArg  m_location ;
     VmtIntegerArg  m_duration ;
     EthernetTxrxBitVectorArg48  m_value ;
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

class EthernetTxrxInjectMiiErrorCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorType ;
     VmtIntegerArg  m_location ;
     VmtIntegerArg  m_duration ;
     EthernetTxrxBitVectorArg48  m_value ;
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

class EthernetTxrxInjectXauiErrorCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorType ;
     VmtIntegerArg  m_location ;
     EthernetTxrxBitVectorArg48  m_value ;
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

class EthernetTxrxInjectRxauiErrorCommand  extends EthernetTxrxInjectXauiErrorCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorType ;
     VmtIntegerArg  m_location ;
     EthernetTxrxBitVectorArg48  m_value ;
     task new ();
endtask 
     function string getName ();
endfunction 
 endclass 

class EthernetTxrxInject10GBaseKx4ErrorCommand  extends EthernetTxrxInjectXauiErrorCommand ;
     task new ();
endtask 
     function string getName ();
endfunction 
 endclass 

class EthernetTxrxInjectSgmiiErrorCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorType ;
     VmtIntegerArg  m_location ;
     EthernetTxrxBitVectorArg48  m_value ;
     task new ();
endtask 
     virtual function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxInjectTbiErrorCommand  extends EthernetTxrxInjectSgmiiErrorCommand ;
     task new ();
endtask 
     function string getName ();
endfunction 
 endclass 

class EthernetTxrxInjectQsgmiiErrorCommand  extends EthernetTxrxInjectSgmiiErrorCommand ;
     task new ();
endtask 
     function string getName ();
endfunction 
 endclass 

class EthernetTxrxInject1000BaseKxErrorCommand  extends EthernetTxrxInjectSgmiiErrorCommand ;
     task new ();
endtask 
     function string getName ();
endfunction 
 endclass 

class EthernetTxrxInjectRtbiErrorCommand  extends EthernetTxrxInjectSgmiiErrorCommand ;
     task new ();
endtask 
     function string getName ();
endfunction 
 endclass 

class EthernetTxrxTransmitQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_portNum ;
     event  m_cmdCompleteFlag [4] ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxTransmitCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_portNum ;
     event  m_cmdCompleteFlag [4] ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxGenerateFaultCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     EthernetTxrxBitVectorArg24  m_faultTypeValue ;
     VmtIntegerArg  m_duration ;
     VmtIntegerArg  m_faultInterval ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxInsertLinkMsgCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_linkMsgType ;
     VmtIntegerArg  m_msgLocation ;
     EthernetTxrxBitVectorArg24  m_msgVal ;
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

class EthernetTxrxGetLinkMsgInfoCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_msgNum ;
     VmtIntegerArg  m_linkMsgType ;
     VmtIntegerArg  m_msgLocation ;
     EthernetTxrxBitVectorArg24  m_msgVal ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     task getData ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxInjectSmiiErrorCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorType ;
     VmtIntegerArg  m_location ;
     EthernetTxrxBitVectorArg48  m_value ;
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

class EthernetTxrxSetPageAttributeCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pageNumber ;
     VmtIntegerArg  m_attributeName ;
     VmtIntegerArg  m_attributeValue ;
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
 endclass 

class EthernetTxrxSetPageFieldQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pageNumber ;
     VmtIntegerArg  m_fieldName ;
     VmtBitVectorArg16  m_fieldValue ;
     VmtIntegerArg  m_portNum ;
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
 endclass 

class EthernetTxrxSetPageFieldCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pageNumber ;
     VmtIntegerArg  m_fieldName ;
     VmtBitVectorArg16  m_fieldValue ;
     VmtIntegerArg  m_portNum ;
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
 endclass 

class EthernetTxrxGetPageAttributeCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pageNumber ;
     VmtIntegerArg  m_attributeName ;
     VmtIntegerArg  m_attributeValue ;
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

class EthernetTxrxGetPageFieldQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pageNumber ;
     VmtIntegerArg  m_fieldName ;
     VmtBitVectorArg16  m_fieldValue ;
     VmtIntegerArg  m_portNum ;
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

class EthernetTxrxGetPageFieldCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pageNumber ;
     VmtIntegerArg  m_fieldName ;
     VmtBitVectorArg16  m_fieldValue ;
     VmtIntegerArg  m_portNum ;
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

class EthernetTxrxInjectAnErrorCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pageNumber ;
     VmtIntegerArg  m_errorState ;
     VmtIntegerArg  m_errorLocation ;
     VmtBitVectorArg16  m_errorValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxGetAnErrorInfoCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_pageNumber ;
     VmtIntegerArg  m_errorNum ;
     VmtIntegerArg  m_errorState ;
     VmtIntegerArg  m_errorLocation ;
     VmtIntegerArg  m_errorType ;
     VmtBitVectorArg16  m_errorValue ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
     task getData ();
endtask 
 endclass 

class EthernetTxrxAnRestartQsgmiiCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_anId ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxAnRestartCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_anId ;
     VmtIntegerArg  m_portNum ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxAnAbortCommand  extends EthernetTxrxCommand ;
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

class EthernetTxrxGetPhyStatusCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtBitArg  m_duplexStatus ;
     VmtBitVectorArg2  m_speedStatus ;
     VmtBitArg  m_linkStatus ;
     task new ();
endtask 
     function string getName ();
endfunction 
     task execute ();
endtask 
     task getData ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxCreatePTPMsgCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_msgType ;
     EthernetTxrxBitVectorArg48  m_dest ;
     VmtIntegerArg  m_frameHandle ;
     task new ();
endtask 
     function string getName ();
endfunction 
     function integer getData ();
endfunction 
     task execute ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxGetPTPTimestampCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_direction ;
     VmtBitVectorArg64  m_timestampVal ;
     task new ();
endtask 
     function string getName ();
endfunction 
     function integer getData ();
endfunction 
     task execute ();
endtask 
     function integer getCmdType ();
endfunction 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxInject10GBaseKRErrorCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_frameHandle ;
     VmtIntegerArg  m_errorType ;
     VmtBitVectorArg16  m_blockNo ;
     VmtBitVectorArg8  m_value ;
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

class EthernetTxrxGenerateLpIdleCommand  extends EthernetTxrxCommand ;
     static integer  m_isDescribed [*] ;
     VmtIntegerArg  m_streamId ;
     VmtIntegerArg  m_duration ;
     task new ();
endtask 
     function string getName ();
endfunction 
     function integer getData ();
endfunction 
     task execute ();
endtask 
     function integer getDescribed ();
endfunction 
 endclass 

class EthernetTxrxInternal  extends VmtModel ;
     static integer  ETHERNET_MSGID_INVALID_VALUE_BV_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_VALUE_BV_DEFAULT_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_VALUE_INT_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_VALUE_INT_DEFAULT_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_SETTING_READ_ONLY_ATTR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_FRAME_HANDLE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ADDR_NOT_FOUND_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_NEXT_WITHOUT_FIRST_IS_ILLEGAL_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_SET_MAC_ADDR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CHANGE_IN_LINK_STATUS_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_DROPPED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_XAUI_SYNCHRONIZATION_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_XAUI_ALIGNMENT_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PTP_FRAME_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_PTP_MSGID_MASTER_TIMER_SET_NOTIFY_ID ;
     static integer  ETHERNET_PTP_MSGID_SLAVE_SYSTEM_TIMER_UPDATED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_AN_PAGE_NUMBER_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_AN_PAGE_ATTRIBUTE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_AN_PAGE_FIELD_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_NP_BIT_SET_FOR_LAST_PAGE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_XACT_INVALID_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTONEGOTIATION_UNSUPPORTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RGMII_LINK_STATUS_CHANGE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RGMII_CLOCK_SPEED_STATUS_CHANGE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RGMII_DUPLEX_STATUS_CHANGE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RGMII_PHY_STATUS_CHANGE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CURRENT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_TBI_WRITE_INTO_RESERVED_FIELD_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_10GBASE_KR_BLOCK_LOCK_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_10GBASE_KX4_SYNCHRONIZATION_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_10GBASE_KX4_ALIGNMENT_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BACKPLANE_AN_WRITE_INTO_RESERVED_FIELD_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_LANE_0_SYNCHRONIZATION_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_LANE_1_SYNCHRONIZATION_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_FIRST_ALIGN_ON_LANE_0_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_FIRST_ALIGN_ON_LANE_1_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_RD_ERROR_ON_LANE_1_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_RD_ERROR_ON_LANE_0_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_INVALID_CODE_GROUP_DETECTED_ON_LANE_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_INVALID_CODE_GROUP_DETECTED_ON_LANE_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_LOSS_OF_SYNC_ON_LANE_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_LOSS_OF_SYNC_ON_LANE_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_LP_IDLE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ENTERED_LP_MODE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXITED_LP_MODE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_RECEIVED_DURING_WAKEUP_TIME_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXECUTING_CMD_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_BEFORE_START_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_WITH_THIS_INTF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_WITH_THIS_CONF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_FRAME_TYPE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_FRAME_FIELD_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_FRAME_ATTRIBUTE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_UNKNOWN_PARAMID_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_ILLEGAL_WITH_THIS_INTF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_ILLEGAL_WITH_THIS_CONF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_ILLEGAL_WITH_SGMII_INTF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_VALUE_UNSUPPORTED_WITH_SGMII_INTF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_LINK_MSG_TYPE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_ERROR_TYPE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ILLEGAL_READ_GROUP_ADDR_ARGUMENT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_STATISTICS_MEMBER_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_0_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_1_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_2_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_3_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_STARTED_SENDING_FAULT_MSGS_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COMPLETED_SENDING_FAULT_MSGS_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RESPONSE_TO_LINKSTATUS_LF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RESPONSE_TO_LINKSTATUS_RF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RESPONSE_TO_LINKSTATUS_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DEFERRED_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ABORTED_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_SENSE_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_0_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_1_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_2_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_3_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_INVALID_PARAM_VALUE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_SETTING_READ_ONLY_ATTR_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_READING_WRITE_ONLY_ATTR_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_WITH_SGMII_MAC_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_INITIATED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_COMPLETED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ABILITY_MATCH_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_CONSISTENCY_MATCH_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_IDLE_MATCH_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_STARTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_DONE_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_TIMEOUT_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_PRIORITY_RESOLVED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_INITIATED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_COMPLETED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ABILITY_MATCH_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_CONSISTENCY_MATCH_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_IDLE_MATCH_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_STARTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_DONE_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_TIMEOUT_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_PRIORITY_RESOLVED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_INITIATED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_COMPLETED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ABILITY_MATCH_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_CONSISTENCY_MATCH_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_IDLE_MATCH_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_STARTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_DONE_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_TIMEOUT_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_PRIORITY_RESOLVED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_INITIATED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_COMPLETED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ABILITY_MATCH_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_CONSISTENCY_MATCH_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_IDLE_MATCH_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_STARTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_DONE_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_TIMEOUT_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_PRIORITY_RESOLVED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_RESTARTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_RESTARTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_RESTARTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_RESTARTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NEW_NEXT_PAGE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NEW_NEXT_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NULL_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NULL_MESSAGE_CODE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_BASE_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_OFFLINE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_LINK_FAILURE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ERROR_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_NO_NEXT_PAGE_PROVIDED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_RESERVED_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ERROR_VALUE_IN_ABILITY_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NO_CONSISTENCY_MATCH_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_ERROR_VALUE_IN_ACK_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_BREAK_LINK_SEQUENCE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ERROR_GROUP_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ABORTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SET_CSMACD_CONTROL_DEPRECATED_WITH_SGMII_INTERFACE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_ILLEGAL_IN_MAC_MODE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PTP_FRAME_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NEW_NEXT_PAGE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NEW_NEXT_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NULL_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NULL_MESSAGE_CODE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_BASE_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_OFFLINE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_LINK_FAILURE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ERROR_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_NO_NEXT_PAGE_PROVIDED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_RESERVED_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ERROR_VALUE_IN_ABILITY_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NO_CONSISTENCY_MATCH_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_ERROR_VALUE_IN_ACK_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_BREAK_LINK_SEQUENCE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ERROR_GROUP_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ABORTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NEW_NEXT_PAGE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NEW_NEXT_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NULL_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NULL_MESSAGE_CODE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_BASE_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_OFFLINE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_LINK_FAILURE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ERROR_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_NO_NEXT_PAGE_PROVIDED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_RESERVED_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ERROR_VALUE_IN_ABILITY_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NO_CONSISTENCY_MATCH_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_ERROR_VALUE_IN_ACK_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_BREAK_LINK_SEQUENCE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ERROR_GROUP_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ABORTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NEW_NEXT_PAGE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NEW_NEXT_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NULL_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NULL_MESSAGE_CODE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_BASE_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_LINK_FAILURE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ERROR_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_NO_NEXT_PAGE_PROVIDED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_RESERVED_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ERROR_VALUE_IN_ABILITY_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NO_CONSISTENCY_MATCH_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_ERROR_VALUE_IN_ACK_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_BREAK_LINK_SEQUENCE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ERROR_GROUP_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ABORTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     integer  m_iInterfaceType ;
     EthernetTxrxImplementation  m_txrxImplementation ;
     event  m_evImplementationLaunched ;
     bit [47:0] m_bvMacAddr ;
     EthernetConfigParam  m_aConfigParams [*] ;
     integer  m_iNumOfConfigParams ;
     EthernetMulticastGroupAddrList  m_groupAddr ;
     EthernetQtagList  m_qtagList ;
     EthernetTxConfig  m_defaultTxConfig ;
     EthernetRxConfig  m_defaultRxConfig ;
     integer  m_resetProtocolIsCalled ;
     bit [(32-1):0] m_vmtLog_txd ;
     VmtSPDrive  m_vmtSPDrive_txd ;
     bit [(4-1):0] m_vmtLog_txc ;
     VmtSPDrive  m_vmtSPDrive_txc ;
     bit [(32-1):0] m_vmtLog_rxd ;
     VmtSPDrive  m_vmtSPDrive_rxd ;
     bit [(4-1):0] m_vmtLog_rxc ;
     VmtSPDrive  m_vmtSPDrive_rxc ;
     bit  m_vmtLog_sl0_p ;
     VmtSPDrive  m_vmtSPDrive_sl0_p ;
     bit  m_vmtLog_sl0_n ;
     VmtSPDrive  m_vmtSPDrive_sl0_n ;
     bit  m_vmtLog_sl1_p ;
     VmtSPDrive  m_vmtSPDrive_sl1_p ;
     bit  m_vmtLog_sl1_n ;
     VmtSPDrive  m_vmtSPDrive_sl1_n ;
     bit  m_vmtLog_sl2_p ;
     VmtSPDrive  m_vmtSPDrive_sl2_p ;
     bit  m_vmtLog_sl2_n ;
     VmtSPDrive  m_vmtSPDrive_sl2_n ;
     bit  m_vmtLog_sl3_p ;
     VmtSPDrive  m_vmtSPDrive_sl3_p ;
     bit  m_vmtLog_sl3_n ;
     VmtSPDrive  m_vmtSPDrive_sl3_n ;
     bit  m_vmtLog_smii_tx_clk ;
     VmtSPDrive  m_vmtSPDrive_smii_tx_clk ;
     bit  m_vmtLog_smii_tx_sync ;
     VmtSPDrive  m_vmtSPDrive_smii_tx_sync ;
     bit  m_vmtLog_smii_tx ;
     VmtSPDrive  m_vmtSPDrive_smii_tx ;
     bit  m_vmtLog_mii_gmii_tx_en ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_tx_en ;
     bit  m_vmtLog_mii_gmii_tx_er ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_tx_er ;
     bit  m_vmtLog_mii_gmii_crs ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_crs ;
     bit  m_vmtLog_mii_gmii_col ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_col ;
     bit [(8-1):0] m_vmtLog_mii_gmii_txd ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_txd ;
     bit  m_vmtLog_mii_gmii_rx_dv ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_rx_dv ;
     bit  m_vmtLog_mii_gmii_rx_er ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_rx_er ;
     bit [(8-1):0] m_vmtLog_mii_gmii_rxd ;
     VmtSPDrive  m_vmtSPDrive_mii_gmii_rxd ;
     bit  m_vmtLog_sgmii_tx_p ;
     VmtSPDrive  m_vmtSPDrive_sgmii_tx_p ;
     bit  m_vmtLog_sgmii_tx_n ;
     VmtSPDrive  m_vmtSPDrive_sgmii_tx_n ;
     bit [(10-1):0] m_vmtLog_tbi_mac_tx_code_group ;
     VmtSPDrive  m_vmtSPDrive_tbi_mac_tx_code_group ;
     bit [(10-1):0] m_vmtLog_tbi_phy_tx_code_group ;
     VmtSPDrive  m_vmtSPDrive_tbi_phy_tx_code_group ;
     bit  m_vmtLog_tbi_phy_com_det ;
     VmtSPDrive  m_vmtSPDrive_tbi_phy_com_det ;
     bit  m_vmtLog_rgmii_mac_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rgmii_mac_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rgmii_mac_td ;
     VmtSPDrive  m_vmtSPDrive_rgmii_mac_td ;
     bit  m_vmtLog_rgmii_phy_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rgmii_phy_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rgmii_phy_td ;
     VmtSPDrive  m_vmtSPDrive_rgmii_phy_td ;
     bit [(2-1):0] m_vmtLog_rmii_mac_txd ;
     VmtSPDrive  m_vmtSPDrive_rmii_mac_txd ;
     bit  m_vmtLog_rmii_mac_tx_en ;
     VmtSPDrive  m_vmtSPDrive_rmii_mac_tx_en ;
     bit [(2-1):0] m_vmtLog_rmii_phy_txd ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_txd ;
     bit  m_vmtLog_rmii_phy_crs_dv ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_crs_dv ;
     bit  m_vmtLog_rmii_phy_tx_er ;
     VmtSPDrive  m_vmtSPDrive_rmii_phy_tx_er ;
     bit  m_vmtLog_tx0_p ;
     VmtSPDrive  m_vmtSPDrive_tx0_p ;
     bit  m_vmtLog_tx0_n ;
     VmtSPDrive  m_vmtSPDrive_tx0_n ;
     bit  m_vmtLog_tx1_p ;
     VmtSPDrive  m_vmtSPDrive_tx1_p ;
     bit  m_vmtLog_tx1_n ;
     VmtSPDrive  m_vmtSPDrive_tx1_n ;
     bit  m_vmtLog_tx2_p ;
     VmtSPDrive  m_vmtSPDrive_tx2_p ;
     bit  m_vmtLog_tx2_n ;
     VmtSPDrive  m_vmtSPDrive_tx2_n ;
     bit  m_vmtLog_tx3_p ;
     VmtSPDrive  m_vmtSPDrive_tx3_p ;
     bit  m_vmtLog_tx3_n ;
     VmtSPDrive  m_vmtSPDrive_tx3_n ;
     bit  m_vmtLog_rtbi_mac_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rtbi_mac_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rtbi_mac_td ;
     VmtSPDrive  m_vmtSPDrive_rtbi_mac_td ;
     bit  m_vmtLog_rtbi_phy_tx_ctl ;
     VmtSPDrive  m_vmtSPDrive_rtbi_phy_tx_ctl ;
     bit [(4-1):0] m_vmtLog_rtbi_phy_td ;
     VmtSPDrive  m_vmtSPDrive_rtbi_phy_td ;
     bit  m_vmtLog_qsgmii_tx_p ;
     VmtSPDrive  m_vmtSPDrive_qsgmii_tx_p ;
     bit  m_vmtLog_qsgmii_tx_n ;
     VmtSPDrive  m_vmtSPDrive_qsgmii_tx_n ;
     bit  m_vmtLog_rxaui_tx0_p ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx0_p ;
     bit  m_vmtLog_rxaui_tx0_n ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx0_n ;
     bit  m_vmtLog_rxaui_tx1_p ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx1_p ;
     bit  m_vmtLog_rxaui_tx1_n ;
     VmtSPDrive  m_vmtSPDrive_rxaui_tx1_n ;
     bit [(20-1):0] m_vmtLog_rxaui_txd_0 ;
     VmtSPDrive  m_vmtSPDrive_rxaui_txd_0 ;
     bit [(20-1):0] m_vmtLog_rxaui_txd_1 ;
     VmtSPDrive  m_vmtSPDrive_rxaui_txd_1 ;
     task new ();
endtask 
     function string getType ();
endfunction 
     function string getName ();
endfunction 
     function string getSuiteName ();
endfunction 
     task commandComplete ();
endtask 
     task triggerInternalClock ();
endtask 
     task execSetConfigParam1 ();
endtask 
     task execGetConfigParam1 ();
endtask 
     task execSetConfigParam ();
endtask 
     task execGetConfigParam ();
endtask 
     task execSetMacAddr ();
endtask 
     task execGetMacAddr ();
endtask 
     function integer getInterfaceType ();
endfunction 
     task execGetReceptionStatistics ();
endtask 
     task execGetErrorStatus ();
endtask 
     task execGetErrorInfo ();
endtask 
     task execAddGroupAddr ();
endtask 
     task execDeleteGroupAddr ();
endtask 
     task execReadGroupAddr ();
endtask 
     task execQueryGroupAddr ();
endtask 
     task execAddQtagValue ();
endtask 
     task execQueryQtagValue ();
endtask 
     task execNewFrame ();
endtask 
     task execCopyFrame ();
endtask 
     task execDeleteFrame ();
endtask 
     task execSetFrameField ();
endtask 
     task execGetFrameField ();
endtask 
     task execSetFrameAttribute ();
endtask 
     task execGetFrameAttribute ();
endtask 
     task execInitFrameData ();
endtask 
     task execSetFrameData ();
endtask 
     task execGetFrameData ();
endtask 
     task execGeneratePauseFrame ();
endtask 
     task execTransmit ();
endtask 
     task execIdle ();
endtask 
     task destroyIdle ();
endtask 
     task execInjectXgmiiError ();
endtask 
     task execInject10GBaseKRError ();
endtask 
     task execInjectXauiError ();
endtask 
     task execInjectSgmiiError ();
endtask 
     task execGenerateFault ();
endtask 
     task execInsertLinkMsg ();
endtask 
     task execGetLinkMsgInfo ();
endtask 
     task execGenerateLpIdle ();
endtask 
     task execInjectSmiiError ();
endtask 
     task execInjectMiiError ();
endtask 
     task execInjectGmiiError ();
endtask 
     task execSetCsmacdControl ();
endtask 
     task execGetCsmacdStatistics ();
endtask 
     task execSetPageAttribute ();
endtask 
     task execSetPageField ();
endtask 
     task execGetPageAttribute ();
endtask 
     task execGetPageField ();
endtask 
     task execInjectAnError ();
endtask 
     task execGetAnErrorInfo ();
endtask 
     task execRestartAn ();
endtask 
     task execAbortAn ();
endtask 
     task execGetPhyStatus ();
endtask 
     task execCreatePTPMsg ();
endtask 
     task execGetPTPtimeStamp ();
endtask 
     protected task logPorts ();
endtask 
     protected task logVersions ();
endtask 
     protected task generateClock ();
endtask 
     protected task launchImplementation ();
endtask 
     protected task resetModelConfiguration ();
endtask 
     task connectPorts ();
endtask 
     function integer supportedResetTypes ();
endfunction 
     protected task resetModelSpecific ();
endtask 
 endclass 

class EthernetTxrx  extends EthernetTxrxInternal ;
     EthernetUtils  ethernetUtilsObj ;
     function string getSuiteLicVer ();
endfunction 
     task new ();
endtask 
     function string getType ();
endfunction 
     function string getName ();
endfunction 
     function string getSuiteName ();
endfunction 
     task idle ();
endtask 
     task set_mac_addr ();
endtask 
     task set_mac_addr_qsgmii ();
endtask 
     task get_mac_addr ();
endtask 
     task get_mac_addr_qsgmii ();
endtask 
     task set_frame_field ();
endtask 
     task get_frame_field ();
endtask 
     task set_frame_attribute ();
endtask 
     task get_frame_attribute ();
endtask 
     task init_frame_data ();
endtask 
     task set_frame_data ();
endtask 
     task get_frame_data ();
endtask 
     task get_error_status ();
endtask 
     task get_error_info ();
endtask 
     task new_frame ();
endtask 
     task new_frame_qsgmii ();
endtask 
     task copy_frame ();
endtask 
     task delete_frame ();
endtask 
     task add_group_addr ();
endtask 
     task delete_group_addr ();
endtask 
     task read_group_addr ();
endtask 
     task query_group_addr ();
endtask 
     task add_group_addr_qsgmii ();
endtask 
     task delete_group_addr_qsgmii ();
endtask 
     task read_group_addr_qsgmii ();
endtask 
     task query_group_addr_qsgmii ();
endtask 
     task add_qtag_value ();
endtask 
     task get_reception_statistics ();
endtask 
     task generate_pause_frame ();
endtask 
     task generate_pause_frame_qsgmii ();
endtask 
     task inject_xgmii_error ();
endtask 
     task inject_gmii_error ();
endtask 
     task inject_mii_error ();
endtask 
     task get_csmacd_statistics ();
endtask 
     task set_csmacd_control ();
endtask 
     task inject_xaui_error ();
endtask 
     task inject_rxaui_error ();
endtask 
     task inject_10GBase_KX4_error ();
endtask 
     task inject_smii_error ();
endtask 
     task inject_sgmii_error ();
endtask 
     task inject_qsgmii_error ();
endtask 
     task inject_1000BaseKx_error ();
endtask 
     task inject_tbi_error ();
endtask 
     task inject_rtbi_error ();
endtask 
     task transmit_qsgmii ();
endtask 
     task transmit ();
endtask 
     task generate_fault ();
endtask 
     task insert_link_msg ();
endtask 
     task get_link_msg_info ();
endtask 
     task set_an_page_attribute ();
endtask 
     task set_an_page_field ();
endtask 
     task set_an_page_field_qsgmii ();
endtask 
     task get_an_page_attribute ();
endtask 
     task get_an_page_field ();
endtask 
     task get_an_page_field_qsgmii ();
endtask 
     task an_restart_qsgmii ();
endtask 
     task an_restart ();
endtask 
     task inject_an_error ();
endtask 
     task an_abort ();
endtask 
     task get_an_error_info ();
endtask 
     task get_phy_status ();
endtask 
     task create_ptp_msg ();
endtask 
     task get_ptp_timestamp ();
endtask 
     task inject_10GBaseKR_error ();
endtask 
     task generate_lp_idle ();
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
     task set_config_param_qsgmii ();
endtask 
     task get_config_param_qsgmii ();
endtask 
     protected function string bitToString ();
endfunction 
 endclass 

class dw_vip_ethernet_txrx_rvm_callbacks  extends vmm_xactor_callbacks ;
     virtual task post_transaction_input_channel_get ();
endtask 
     virtual task pre_transaction_output_channel_put ();
endtask 
     virtual task post_link_transaction_input_channel_get ();
endtask 
     virtual task pre_link_transaction_output_channel_put ();
endtask 
     virtual task an_priority_resolve ();
endtask 
     virtual task transaction_input_channel_cov ();
endtask 
     virtual task transaction_output_channel_cov ();
endtask 
     virtual task link_transaction_input_channel_cov ();
endtask 
     virtual task link_transaction_output_channel_cov ();
endtask 
 endclass 

class dw_vip_ethernet_txrx_rvm  extends dw_vip_gasket_rvm ;
     dw_vip_ethernet_transaction_channel  m_oTransactionInputChan ;
     dw_vip_ethernet_transaction_channel  m_oTransactionOutputChan ;
     dw_vip_ethernet_transaction  m_oTransactionOutputFactory ;
     dw_vip_ethernet_txrx_transaction_exception_list  m_oTxrxTransactionExceptionListFactory ;
     dw_vip_ethernet_link_transaction_channel  m_oLinkTransactionInputChan ;
     dw_vip_ethernet_link_transaction_channel  m_oLinkTransactionOutputChan ;
     dw_vip_ethernet_link_transaction  m_oLinkTransactionOutputFactory ;
     dw_vip_ethernet_link_transaction_exception_list  m_oLinkTransactionExceptionListFactory ;
     integer  m_iCurrStream ;
     integer  m_iQsgmiiStream [4] ;
     bit  m_bIsQsgmii ;
     static integer  ETHERNET_MSGID_INVALID_VALUE_BV_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_VALUE_BV_DEFAULT_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_VALUE_INT_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_VALUE_INT_DEFAULT_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_SETTING_READ_ONLY_ATTR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_FRAME_HANDLE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ADDR_NOT_FOUND_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_NEXT_WITHOUT_FIRST_IS_ILLEGAL_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_SET_MAC_ADDR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_RECEIVED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_OVERFLOW_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FLUSHING_OUT_OLDEST_FRAME_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_THRESHOLD_REACHED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_TIMER_LOADED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CHANGE_IN_LINK_STATUS_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_DROPPED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RCV_BUFFER_DEPTH_INSUFFICIENT_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTO_FLUSHED_RCV_BUFFER_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_XAUI_SYNCHRONIZATION_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_XAUI_ALIGNMENT_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PTP_FRAME_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_PTP_MSGID_MASTER_TIMER_SET_NOTIFY_ID ;
     static integer  ETHERNET_PTP_MSGID_SLAVE_SYSTEM_TIMER_UPDATED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_FILTERED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ALIGNMENT_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FALSE_CARRIER_INDICATION_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_EXTEND_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_IPG_RESERVED_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_PAUSE_FRAME_DETECTED_IN_HALF_DUPLEX_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXTENSION_LENGTH_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BURST_LIMIT_EXCEEDED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_AN_PAGE_NUMBER_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_AN_PAGE_ATTRIBUTE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_INVALID_AN_PAGE_FIELD_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_NP_BIT_SET_FOR_LAST_PAGE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_FRAME_STORED_NOTIFICATION_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_XACT_INVALID_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_AUTONEGOTIATION_UNSUPPORTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RGMII_LINK_STATUS_CHANGE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RGMII_CLOCK_SPEED_STATUS_CHANGE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RGMII_DUPLEX_STATUS_CHANGE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RGMII_PHY_STATUS_CHANGE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CURRENT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_TBI_WRITE_INTO_RESERVED_FIELD_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_10GBASE_KR_BLOCK_LOCK_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_10GBASE_KX4_SYNCHRONIZATION_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_10GBASE_KX4_ALIGNMENT_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_BACKPLANE_AN_WRITE_INTO_RESERVED_FIELD_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_LANE_0_SYNCHRONIZATION_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_LANE_1_SYNCHRONIZATION_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_FIRST_ALIGN_ON_LANE_0_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_FIRST_ALIGN_ON_LANE_1_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_RD_ERROR_ON_LANE_1_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_RD_ERROR_ON_LANE_0_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_INVALID_CODE_GROUP_DETECTED_ON_LANE_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_INVALID_CODE_GROUP_DETECTED_ON_LANE_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_LOSS_OF_SYNC_ON_LANE_0_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_RXAUI_LOSS_OF_SYNC_ON_LANE_1_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_LP_IDLE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ENTERED_LP_MODE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_EXITED_LP_MODE_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DATA_RECEIVED_DURING_WAKEUP_TIME_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXECUTING_CMD_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_BEFORE_START_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_AFTER_START_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_WITH_THIS_INTF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_WITH_THIS_CONF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_FRAME_TYPE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_FRAME_FIELD_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_FRAME_ATTRIBUTE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_UNKNOWN_PARAMID_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_ILLEGAL_WITH_THIS_INTF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_ILLEGAL_WITH_THIS_CONF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_ILLEGAL_WITH_SGMII_INTF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_VALUE_UNSUPPORTED_WITH_SGMII_INTF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_LINK_MSG_TYPE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_ERROR_TYPE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ILLEGAL_READ_GROUP_ADDR_ARGUMENT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_INVALID_STATISTICS_MEMBER_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_0_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_1_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_2_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_FRAME_TRANSMITTED_ON_PORT_3_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ENTERED_PAUSE_STATE_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_EXITED_PAUSE_STATE_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_STARTED_SENDING_FAULT_MSGS_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COMPLETED_SENDING_FAULT_MSGS_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RESPONSE_TO_LINKSTATUS_LF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RESPONSE_TO_LINKSTATUS_RF_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RESPONSE_TO_LINKSTATUS_OK_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_COLLISION_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_DEFERRED_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_ABORTED_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_MSGID_CARRIER_SENSE_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_0_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_1_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_2_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_START_FRAME_TRANSMISSION_ON_PORT_3_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_NOTIFICATION_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_COLLISION_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_DEFERRED_FRAME_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_ABORTED_FRAME_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CARRIER_SENSE_ERROR_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_INVALID_PARAM_VALUE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_SETTING_READ_ONLY_ATTR_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SGMII_AN_READING_WRITE_ONLY_ATTR_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_CMD_ILLEGAL_WITH_SGMII_MAC_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_INITIATED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_COMPLETED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ABILITY_MATCH_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_CONSISTENCY_MATCH_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_IDLE_MATCH_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_STARTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_DONE_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_TIMEOUT_DETECTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_PRIORITY_RESOLVED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_INITIATED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_COMPLETED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ABILITY_MATCH_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_CONSISTENCY_MATCH_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_IDLE_MATCH_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_STARTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_DONE_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_TIMEOUT_DETECTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_PRIORITY_RESOLVED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_INITIATED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_COMPLETED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ABILITY_MATCH_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_CONSISTENCY_MATCH_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_IDLE_MATCH_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_STARTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_DONE_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_TIMEOUT_DETECTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_PRIORITY_RESOLVED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_INITIATED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_COMPLETED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ABILITY_MATCH_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_ACKNOWLEDGE_MATCH_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_CONSISTENCY_MATCH_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_IDLE_MATCH_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_STARTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_LINK_TIMER_DONE_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_TIMEOUT_DETECTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_PRIORITY_RESOLVED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_RESTARTED_ON_PORT_0_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_RESTARTED_ON_PORT_1_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_RESTARTED_ON_PORT_2_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_QSGMII_AN_RESTARTED_ON_PORT_3_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NEW_NEXT_PAGE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NEW_NEXT_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NULL_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NULL_MESSAGE_CODE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_BASE_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_OFFLINE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_LINK_FAILURE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ERROR_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_NO_NEXT_PAGE_PROVIDED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_RESERVED_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ERROR_VALUE_IN_ABILITY_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_NO_CONSISTENCY_MATCH_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_ERROR_VALUE_IN_ACK_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_BREAK_LINK_SEQUENCE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ERROR_GROUP_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_TBI_AN_ABORTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_SET_CSMACD_CONTROL_DEPRECATED_WITH_SGMII_INTERFACE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PARAM_ILLEGAL_IN_MAC_MODE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_PTP_FRAME_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NEW_NEXT_PAGE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NEW_NEXT_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NULL_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NULL_MESSAGE_CODE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_BASE_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_OFFLINE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_LINK_FAILURE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ERROR_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_NO_NEXT_PAGE_PROVIDED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_RESERVED_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ERROR_VALUE_IN_ABILITY_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_NO_CONSISTENCY_MATCH_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_ERROR_VALUE_IN_ACK_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_BREAK_LINK_SEQUENCE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ERROR_GROUP_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_C37_AN_ABORTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NEW_NEXT_PAGE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NEW_NEXT_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NULL_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NULL_MESSAGE_CODE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_BASE_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_OFFLINE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_LINK_FAILURE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ERROR_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_NO_NEXT_PAGE_PROVIDED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_RESERVED_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ERROR_VALUE_IN_ABILITY_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_NO_CONSISTENCY_MATCH_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_ERROR_VALUE_IN_ACK_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_BREAK_LINK_SEQUENCE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ERROR_GROUP_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_RTBI_AN_ABORTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_INITIATED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_COMPLETED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ABILITY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ACKNOWLEDGE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_CONSISTENCY_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_IDLE_MATCH_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_LINK_TIMER_STARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_LINK_TIMER_DONE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_TIMEOUT_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_RESTARTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NEW_NEXT_PAGE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NEW_NEXT_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NULL_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NULL_MESSAGE_CODE_TRANSMIT_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_BASE_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_LINK_FAILURE_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ERROR_DETECTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_NO_NEXT_PAGE_PROVIDED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_PAGE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_RESERVED_MESSAGE_CODE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ERROR_VALUE_IN_ABILITY_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_NO_CONSISTENCY_MATCH_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_ERROR_VALUE_IN_ACK_DETECT_STATE_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_BREAK_LINK_SEQUENCE_RECEIVED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ERROR_GROUP_TRANSMITTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_ABORTED_NOTIFY_ID ;
     static integer  ETHERNET_TXRX_MSGID_BACKPLANE_AN_PRIORITY_RESOLVED_NOTIFY_ID ;
     task new ();
endtask 
     function getEthernetTxrx ();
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
     virtual protected task mapStaticConfigurationQsgmii ();
endtask 
     virtual protected task mapDynamicConfigurationQsgmii ();
endtask 
     virtual protected task loadStaticConfiguration ();
endtask 
     virtual protected task loadDynamicConfiguration ();
endtask 
     virtual protected task loadStaticConfigurationQsgmii ();
endtask 
     virtual protected task loadDynamicConfigurationQsgmii ();
endtask 
     virtual protected function integer isValidCfgType ();
endfunction 
     virtual protected function integer isValidXactType ();
endfunction 
     virtual protected function integer isValidChan ();
endfunction 
     virtual protected task manageChan ();
endtask 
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
     protected task post_transaction_input_channel_get ();
endtask 
     protected task pre_transaction_output_channel_put ();
endtask 
     protected task post_link_transaction_input_channel_get ();
endtask 
     protected task pre_link_transaction_output_channel_put ();
endtask 
     protected task an_priority_resolve ();
endtask 
     virtual protected task doPostChanGet ();
endtask 
     virtual protected task doPreChanPut ();
endtask 
     virtual protected task doBufferCb ();
endtask 
     virtual protected function integer getPTPMsgType ();
endfunction 
     virtual protected function integer mapTransaction ();
endfunction 
     virtual protected function integer mapFrame ();
endfunction 
     virtual protected function integer mapFrameQsgmii ();
endfunction 
     virtual protected function integer mapExceptionList ();
endfunction 
     virtual protected function integer mapLink ();
endfunction 
     virtual protected task mapFault ();
endtask 
     virtual protected function integer mapTbiAn ();
endfunction 
     virtual protected function integer mapBackplaneAn ();
endfunction 
     virtual protected task mapSgmiiAn ();
endtask 
     virtual protected task mapQsgmiiAn ();
endtask 
     virtual protected task mapLpIdle ();
endtask 
     virtual protected function integer mapLinkExceptionList ();
endfunction 
     virtual protected task mapToTransaction ();
endtask 
     virtual protected task mapToFrame ();
endtask 
     virtual protected task mapToExceptionList ();
endtask 
     virtual protected task mapToLink ();
endtask 
     virtual protected task mapToTbiAn ();
endtask 
     virtual protected task mapToBackplaneAn ();
endtask 
     virtual protected task mapToSgmiiAn ();
endtask 
     virtual protected task mapToLinkExceptionList ();
endtask 
     virtual protected task setMaxActiveChanMgr ();
endtask 
     virtual protected task catchAnPriorityResolvedEvent ();
endtask 
     virtual protected task catchPTPTransmission ();
endtask 
     virtual protected task catchOutputTransactionQsgmii ();
endtask 
     virtual protected task catchOutputTransactionAN ();
endtask 
     virtual function get_xactor_state ();
endfunction 
 endclass 


endpackage
