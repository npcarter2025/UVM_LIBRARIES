// SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work
// of Synopsys, Inc., and is fully protected under copyright and trade
// secret laws. You may not view, use, disclose, copy, or distribute
// this file or any information contained herein except pursuant to a
// valid written license from Synopsys.
// Author: Ashish Chamoli


//Keep only the table here. It is read by C++ files as well as SV files

//TABLE ENTRY MACRO ( MSG ID                Severity      isEnabled       isInternal         Message text)

lp_msg_table_T    lp_msg_table = '{

'{"LP_MSG_ONOFF",                           InfoC,      `true,    `true, "Message '%s' is now '%s'.\n"},
'{"LP_MSG_NF",                              WarningC,   `true,    `true, "'%s', '%s': Message '%s' referenced in function '%s' not found.\n"},
'{"LP_MSG_INVALID_ARG",                     WarningC,   `true,    `true, "'%s', '%s': Argument '%s' in function '%s' is invalid. Valid values are '%s'.\n"},
'{"LP_MSG_SEV",                             InfoC,      `true,    `true, "Severity of message '%s' is now '%s'.\n"},
'{"LP_MSG_REG",                             InfoC,      `true,    `true, "Message '%s' is registered successfully.\n"},
'{"LP_MSG_INT",                             WarningC,   `true,    `true, "'%s', '%s': '%s' is an internal message. 'lp_msg_print' can be used only with messages registered through 'lp_msg_register'.\n"},
'{"LP_MSG_AE",                              WarningC,   `true,    `true, "'%s', '%s': Message '%s' in function '%s' already Exists. Already registered message cannot be registered again.\n"},
                                           
//Power Domain Related Messages            
'{"LP_PD_INIT_STATE",                       InfoC,      `true,    `false, "Power domain '%s' started in '%s' state.\n"},
//'{LP_PD_STATE_CHANGE,                     InfoC,      `true,    `false, "Power domain '%s' state changed from '%s' to '%s'.\n"},
//'{LP_PD_TRANS,                            InfoC,      `true,    `false, "Power Domain '%s' transitioned to state '%s' \n"},
//'{LP_PD_PWRUP,                            InfoC,      `true,    `false, "Power Domain '%s' powered up.\n"},
//'{LP_PD_PWRDN,                            InfoC,      `true,    `false, "Power Domain '%s' powered down.\n"},
//'{LP_MACRO_PD_PWRUP,                      InfoC,      `true,    `false, "Power Domain '%s' powered up.\n"},
//'{LP_MACRO_PD_PWRDN,                      InfoC,      `true,    `false, "Power Domain '%s' powered down.\n"},
//'{LP_SNET_HDL_SNET_UPDATE,                InfoC,      `true,    `false, "HDL Supply Net '%s' updated to value '%s'.\n"},
//'{LP_SNET_HDL_SNET_CONN_UPDATE,           InfoC,      `true,    `false, "HDL Supply Port '%s' driving UPF Supply Net '%s' updated to value '%s'.\n"},
//                                           
////Related to CPF Domain mapping            
//'{LP_DM_MISMATCH,                         ErrorC,     `true,    `false, "State mismatch between domains '%s' and '%s' specified by domain mapping command.\n"},
//                                           
////Power Net related messages               
//'{LP_PPN_INIT_STATE,                      InfoC,      `true,    `false, "Primary power net '%s' of power domain '%s' started in %s state.\n"},
//'{LP_PPN_INIT_VALUE,                      InfoC,      `true,    `false, "Primary power net '%s' of power domain '%s' started with voltage %s V.\n"},
//'{LP_PGN_INIT_STATE,                      InfoC,      `true,    `false, "Primary ground net '%s' of power domain '%s' started in %s state.\n"},
//'{LP_PGN_INIT_VALUE,                      InfoC,      `true,    `false, "Primary ground net '%s' of power domain '%s' started with voltage %s V.\n"},
//'{LP_PPN_STATE_CHANGE,                    InfoC,      `true,    `false, "State of the primary power net '%s' of power domain '%s' changed from %s to %s.\n"},
//'{LP_PGN_STATE_CHANGE,                    InfoC,      `true,    `false, "State of the primary ground net '%s' of power domain '%s' changed from %s to %s.\n"},
//'{LP_PPN_VALUE_CHANGE,                    InfoC,      `true,    `false, "Voltage of the primary power net '%s' of power domain '%s' changed from %s V to %s V.\n"},
//'{LP_PGN_VALUE_CHANGE,                    InfoC,      `true,    `false, "Voltage of the primary ground net '%s' of power domain '%s' changed from %s V to %s V.\n"},
//
////Power State Table related messages
//'{LP_PST_INIT_STATE,                      InfoC,      `true,    `false, "Design started with '%s' state in pst '%s'.\n"},
//'{LP_PST_INIT_ILLEGAL,                    WarningC,   `true,    `false, "Design started with '%s' state (illegal) in pst '%s'.\n"},
//'{LP_PST_STATE_CHANGE,                    InfoC,      `true,    `false, "Design state changed from '%s' to '%s' in pst '%s'.\n"},
//'{LP_PST_STATE_ILLEGAL,                   WarningC,   `true,    `false, "Design state changed from '%s' to '%s' (illegal) in pst '%s'.\n"},
//                                           
////Power Switch related messages            
//'{LP_PSW_CTRL_INIT_INVALID,               ErrorC,     `true,    `false, "Signal '%s' connected to control port '%s' of power switch '%s' started with an invalid value '%s'.\n"},
//'{LP_PSW_CTRL_INIT_VALUE,                 InfoC,      `true,    `false, "Signal '%s' connected to control port '%s' of power switch '%s' started with a value '%s'.\n"},
//'{LP_PSW_ISP_INIT_STATE,                  InfoC,      `true,    `false, "Supply net '%s' tied to input supply port '%s' of power switch '%s' started with state %s.\n"},
//'{LP_PSW_ISP_INIT_VALUE,                  InfoC,      `true,    `false, "Supply net '%s' tied to input supply port '%s' of power switch '%s' started with voltage %s V.\n"},
//'{LP_PSW_OSP_INIT_STATE,                  InfoC,      `true,    `false, "Supply net '%s' tied to output supply port '%s' of power switch '%s' started with state %s.\n"},
//'{LP_PSW_OSP_INIT_VALUE,                  InfoC,      `true,    `false, "Supply net '%s' tied to output supply port '%s' of power switch '%s' started with voltage %s V.\n"},
//'{LP_PSW_INIT_STATE,                      InfoC,      `true,    `false, "Power switch '%s' started in %s (%s) state.\n"},
//'{LP_PSW_STATE_CHANGE,                    InfoC,      `true,    `false, "State of power switch '%s' changed from %s (%s) to %s (%s).\n"},
//'{LP_PSW_CTRL_CHANGE,                     InfoC,      `true,    `false, "Signal '%s' connected to control port '%s' of power switch '%s' changed from '%s' to '%s'.\n"},
//'{LP_PSW_CTRL_INVALID,                    ErrorC,     `true,    `false, "Signal '%s' connected to control port '%s' of power switch '%s' changed from '%s' to an invalid value '%s'.\n"},
//'{LP_PSW_OSP_STATE,                       InfoC,      `true,    `false, "State of supply net '%s' tied to output supply port '%s' of power switch '%s' changed from %s to %s.\n"},
//'{LP_PSW_OSP_VALUE,                       InfoC,      `true,    `false, "Voltage of supply net '%s' tied to output supply port '%s' of power switch '%s' changed from %s V to %s V.\n"},
//'{LP_PSW_ISP_STATE,                       InfoC,      `true,    `false, "State of supply net '%s' tied to input supply port '%s' of power switch '%s' changed from %s to %s.\n"},
//'{LP_RESET_ASSERT_FAIL,                   WarningC,   `true,    `false, "Reset has not been asserted within '%s' timeunit after power up. Instance: '%s', Domain : '%s', Clock : '%s', Reset : '%s'.\n"},
//'{LP_RESET_DEASSERT_FAIL,                 WarningC,   `true,    `false, "Reset is de-asserted within '%s' timeunit after power up. Instance: '%s', Domain : '%s', Clock : '%s', Reset : '%s'.\n"},
//'{LP_PSW_ISP_VALUE,                       InfoC,      `true,    `false, "Voltage of supply net '%s' tied to input supply port '%s' of power switch '%s' changed from %s V to %s V.\n"},
//'{LP_PSW_SUPPLY_CHANGE,                   InfoC,      `true,    `false, "Output Supply Port of Power Switch '%s' changed to state = '%s' and voltage = %s volt(s) with enable expression '%s'.\n"},
//'{LP_PSW_INIT,                            InfoC,      `true,    `false, "Output Supply Port of Power Switch '%s' initialized to state = '%s' and enable expression '%s'.\n"},
//                                            
//// Active State Conditions                  
//'{LP_ACTIVE_STATE_COND_EXPR,              InfoC,    `true,    `false, "active_state_condition expression corresponding to Nominal condition '%s' for Power Domain '%s' is at logic value '%s'.\n"},
//'{LP_ACTIVE_STATE_COND_MULTIPLE,          ErrorC,    `true,    `false, "For Power Domain '%s', multiple active_state_condition expressions corresponding to Nominal conditions '%s' have evaluated to `true at the same time.\n"},
//'{LP_ACTIVE_STATE_COND_MULTIPLE_INIT,     ErrorC,    `true,    `false, "For Power Domain '%s', multiple active_state_condition expressions corresponding to Nominal conditions '%s' have started in `true state.\n"},
//'{LP_ACTIVE_STATE_COND_SHUTOFF,           WarningC,    `true,    `false, "For Power Domain '%s', none of the active_state_condition expressions have evaluated to `true and the Power Domain has not shut off.\n"},
//'{LP_ACTIVE_STATE_COND_SHUTOFF_INIT,      WarningC,    `true,    `false, "For Power Domain '%s', none of the active_state_condition expressions have started in `true state and the Power Domain has not started in shut off.\n"},
//'{LP_ACTIVE_STATE_COND_NOT_ON,            WarningC,    `true,    `false, "For Power Domain '%s',  active_state_condition expression corresponding to Nominal condition '%s' has evaluated to `true, however the Power Domain is shut off.\n"},
//'{LP_ACTIVE_STATE_COND_NOT_ON_INIT,       WarningC,    `true,    `false, "For Power Domain '%s',  active_state_condition expression corresponding to Nominal condition '%s' has started in `true state, however the Power Domain has started in shut off.\n"},
//'{LP_ACTIVE_STATE_COND_TRANSITION,        InfoC,    `true,    `false, "Power Domain '%s' has transitioned to active_state_condition Nominal condition '%s'.\n"},
//'{LP_ACTIVE_STATE_COND_TRANSITION_INIT,   InfoC,    `true,    `false, "Power Domain '%s' has started in active_state_condition Nominal condition '%s'.\n"},
//
////Retention Related Messages
//'{LP_RETPN_INIT,                  InfoC,      `true,    `false, "Retention power net '%s' for retention strategy '%s' of power domain '%s' started with %s state.\n"},
//'{LP_RETGN_INIT,                  InfoC,      `true,    `false, "Retention ground net '%s' for retention strategy '%s' of power domain '%s' started with %s state.\n"},
//'{LP_RETPN_STATE,                 InfoC,      `true,    `false, "State of retention power net '%s' for retention strategy '%s' of power domain '%s' changed from %s to %s.\n"},
//'{LP_RETGN_STATE,                 InfoC,      `true,    `false, "State of retention ground net '%s' for retention strategy '%s' of power domain '%s' changed from %s to %s.\n"},
//'{LP_RET_PWR_OFF,              WarningC,      `true,    `false, "Retention power for retention strategy '%s' of power domain '%s' turned OFF. Shadow registers are corrupted.\n"},
//
////Save Restore related Messages
//'{LP_SAVE_ON,                     InfoC,      `true,    `false, "Save asserted for retention strategy '%s' of power domain '%s'.\n"},
//'{LP_SAVE_ON_GENERIC_CLOCK_ASYNC_LOAD,         InfoC,      `true,    `false, "Save asserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s.\n"},
//'{LP_SAVE_ON_GENERIC_CLOCK,             InfoC,      `true,    `false, "Save asserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_SAVE_ON_GENERIC_ASYNC_LOAD,             InfoC,      `true,    `false, "Save asserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Async Load: %s.\n"},
//'{LP_SAVE_OFF,                    InfoC,      `true,    `false, "Save deasserted for retention strategy '%s' of power domain '%s'.\n"},
//'{LP_SAVE_OFF_GENERIC_CLOCK_ASYNC_LOAD,        InfoC,      `true,    `false, "Save deasserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s.\n"},
//'{LP_SAVE_OFF_GENERIC_CLOCK,            InfoC,      `true,    `false, "Save deasserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_SAVE_OFF_GENERIC_ASYNC_LOAD,            InfoC,      `true,    `false, "Save deasserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_SAVE_RETPWRDN,               ErrorC,      `true,    `false, "Save event triggered for retention strategy '%s' of power domain '%s' when retention power is OFF.\n"},
//'{LP_SAVE_RETPWRDN_GENERIC_CLOCK_ASYNC_LOAD,   ErrorC,      `true,    `false, "Save event triggered for retention strategy '%s' of power domain '%s' when retention power is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s.\n"},
//'{LP_SAVE_RETPWRDN_GENERIC_CLOCK,       ErrorC,      `true,    `false, "Save event triggered for retention strategy '%s' of power domain '%s' when retention power is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_SAVE_RETPWRDN_GENERIC_ASYNC_LOAD,       ErrorC,      `true,    `false, "Save event triggered for retention strategy '%s' of power domain '%s' when retention power is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Async Load: %s.\n"},
//'{LP_RESTORE_ON,                  InfoC,      `true,    `false, "Restore asserted for retention strategy '%s' of power domain '%s'.\n"},
//'{LP_RESTORE_ON_GENERIC_CLOCK_ASYNC_LOAD,      InfoC,      `true,    `false, "Restore asserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s.\n"},
//'{LP_RESTORE_ON_GENERIC_CLOCK,          InfoC,      `true,    `false, "Restore asserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_RESTORE_ON_GENERIC_ASYNC_LOAD,          InfoC,      `true,    `false, "Restore asserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Async Load: %s.\n"},
//'{LP_RESTORE_OFF,                 InfoC,      `true,    `false, "Restore deasserted for retention strategy '%s' of power domain '%s'.\n"},
//'{LP_RESTORE_OFF_GENERIC_CLOCK_ASYNC_LOAD,     InfoC,      `true,    `false, "Restore deasserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s.\n"},
//'{LP_RESTORE_OFF_GENERIC_CLOCK,         InfoC,      `true,    `false, "Restore deasserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_RESTORE_OFF_GENERIC_ASYNC_LOAD,         InfoC,      `true,    `false, "Restore deasserted for retention strategy '%s' of power domain '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Async Load: %s.\n"},
//'{LP_RESTORE_RETPWRDN,            ErrorC,      `true,    `false, "Restore event triggered for retention strategy '%s' of power domain '%s' when retention power is OFF.\n"},
//'{LP_RESTORE_RETPWRDN_GENERIC_CLOCK_ASYNC_LOAD, ErrorC,      `true,    `false, "Restore event triggered for retention strategy '%s' of power domain '%s' when retention power is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s.\n"},
//'{LP_RESTORE_RETPWRDN_GENERIC_CLOCK,    ErrorC,      `true,    `false, "Restore event triggered for retention strategy '%s' of power domain '%s' when retention power is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_RESTORE_RETPWRDN_GENERIC_ASYNC_LOAD,    ErrorC,      `true,    `false, "Restore event triggered for retention strategy '%s' of power domain '%s' when retention power is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Async Load: %s.\n"},
//
//// @ Another set of save restore related messages
//'{LP_SAVE_INIT,                   InfoC,      `true,    `false, "Save signal '%s' for retention strategy '%s' of power domain '%s' started with a value '%s'. Save sense specified is '%s'.\n"},
//'{LP_SAVE_INIT_INVALID,                   WarningC,   `true,    `false, "Save signal '%s' for retention strategy '%s' of power domain '%s' started with an invalid value '%s'.\n"},
//'{LP_SAVE_CHANGE,                 InfoC,      `true,    `false, "Save signal '%s' for retention strategy '%s' of power domain '%s' changed from '%s' to '%s'. Save sense specified is '%s'.\n"},
//'{LP_SAVE_INVALID,                WarningC,   `true,    `false, "Save signal '%s' for retention strategy '%s' of power domain '%s' changed from '%s' to '%s'.\n"},
//'{LP_SAVE_PRIMPWR_OFF,            WarningC,   `true,    `false, "Save operation enabled for retention strategy '%s' of power domain '%s' while the primary power of domain is OFF. Save signal '%s' is at an active level '%s'.\n"},
//'{LP_SAVE_PRIMPWR_OFF_GENERIC_CLOCK_ASYNC_LOAD,    WarningC,   `true,    `false, "Save operation enabled for retention strategy '%s' of power domain '%s' while the primary power of domain is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s. Save signal '%s' is at an active level '%s'.\n"},
//'{LP_SAVE_PRIMPWR_OFF_GENERIC_CLOCK,    WarningC,   `true,    `false, "Save operation enabled for retention strategy '%s' of power domain '%s' while the primary power of domain is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s. Save signal '%s' is at an active level '%s'.\n"},
//'{LP_SAVE_PRIMPWR_OFF_GENERIC_ASYNC_LOAD,    WarningC,   `true,    `false, "Save operation enabled for retention strategy '%s' of power domain '%s' while the primary power of domain is OFF for flops in instance '%s' in process (File: %s, Line: %s). Generic Async Load: %s. Save signal '%s' is at an active level '%s'.\n"},
//'{LP_RESTORE_INIT,                InfoC,      `true,    `false, "Restore signal '%s' for retention strategy '%s' of power domain '%s' started with a value '%s'. Restore sense specified is '%s'.\n"},
//'{LP_RESTORE_INIT_INVALID,                WarningC,   `true,    `false, "Restore signal '%s' for retention strategy '%s' of power domain '%s' started with an invalid value '%s'.\n"},
//'{LP_RESTORE_CHANGE,                  InfoC,      `true,    `false, "Restore signal '%s' for retention strategy '%s' of power domain '%s' changed from '%s' to '%s'. Restore sense specified is '%s'.\n"},
//'{LP_RESTORE_INVALID,                 WarningC,   `true,    `false, "Restore signal '%s' for retention strategy '%s' of power domain '%s' changed from '%s' to '%s'.\n"},
//'{LP_RESTORE_PRIMPWR_OFF,                 WarningC,   `true,    `false, "Restore operation disabled. Primary power of power domain '%s' turned OFF while restore signal '%s' of retention strategy '%s' is at an active level '%s'.\n"},
//'{LP_RESTORE_PRIMPWR_OFF_GENERIC_CLOCK_ASYNC_LOAD,   WarningC,   `true,    `false, "Restore operation disabled. Primary power of power domain '%s' turned OFF while restore signal '%s' of retention strategy '%s' is at an active level '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s.\n"},
//'{LP_RESTORE_PRIMPWR_OFF_GENERIC_CLOCK,  WarningC,   `true,    `false, "Restore operation disabled. Primary power of power domain '%s' turned OFF while restore signal '%s' of retention strategy '%s' is at an active level '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_RESTORE_PRIMPWR_OFF_GENERIC_ASYNC_LOAD,  WarningC,   `true,    `false, "Restore operation disabled. Primary power of power domain '%s' turned OFF while restore signal '%s' of retention strategy '%s' is at an active level '%s' for flops in instance '%s' in process (File: %s, Line: %s). Generic Async Load: %s.\n"},
//'{LP_RESTORE_NOSAVE,                  ErrorC,     `true,    `false, "Restoring X on the registers of power domain '%s'. Restore operation is enabled without a save event, after retention power is turned ON. Retention Strategy : '%s', Restore Signal : '%s', Save Signal : '%s'.\n"},
//'{LP_RESTORE_NOSAVE_GENERIC_CLOCK_ASYNC_LOAD, ErrorC, `true,    `false, "Restoring X on the registers of power domain '%s' . Restore operation is enabled without a save event, after retention power is turned ON. Retention Strategy : '%s', Restore Signal : '%s', Save Signal : '%s', for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s, Generic Async Load: %s.\n"},
//'{LP_RESTORE_NOSAVE_GENERIC_CLOCK,    ErrorC,  `true,    `false, "Restoring X on the registers of power domain '%s'. Restore operation is enabled without a save event, after retention power is turned ON. Retention Strategy : '%s', Restore Signal : '%s', Save Signal : '%s', for flops in instance '%s' in process (File: %s, Line: %s). Generic Clock: %s.\n"},
//'{LP_RESTORE_NOSAVE_GENERIC_ASYNC_LOAD,    ErrorC,  `true,    `false, "Restoring X on the registers of power domain '%s'. Restore operation is enabled without a save event, after retention power is turned ON. Retention Strategy : '%s', Restore Signal : '%s', Save Signal : '%s', for flops in instance '%s' in process (File: %s, Line: %s). Generic Async Load: %s.\n"},
//
////Supply Set Related Messages
//'{LP_SS_INIT,                     InfoC,      `true,    `false, "Supply Set '%s' initialized to state '%s' with simstate '%s'.\n"},
//'{LP_SS_ILLEGAL,                  WarningC,   `true,    `false, "Supply Set '%s' initialized to illegal state '%s' with simstate '%s'.\n"},
//'{LP_SS_STATE_CHANGE,             InfoC,      `true,    `false, "Supply Set '%s' transitioned to state '%s' with simstate '%s'.\n"},
//'{LP_SS_STATE_CHANGE_ILLEGAL,     WarningC,   `true,    `false, "Supply Set '%s' transitioned to illegal state '%s' with simstate '%s'.\n"},
//'{LP_SS_EXPR_MISMATCH,            ErrorC,     `true,    `false, "Supply expression's value '%s' does not match with Logic expression value '%s' for state '%s' of Supply Set '%s'.\n"},
//'{LP_SET_SUPPLY_SET_STATE_CALL,   InfoC,      `true,    `false, "UPF Supply Set function call 'UPF::set_supply_set_state' for Supply Set '%s' and Power State '%s'.\n"},
//'{LP_POWER_STATE_NOT_FOUND,       WarningC,      `true,    `false, "Power State '%s' not found in 'UPF::set_supply_set_state' function call.\n"},
//'{LP_SUPPLY_SET_NOT_FOUND,        WarningC,      `true,    `false, "Supply Set '%s' not found in 'UPF::set_supply_set_state' function call.\n"},
//'{LP_SET_SS_STATE_MISMATCH_LOGIC_EXPR, ErrorC,    `true,    `false, "For Supply Set %s, 'UPF::set_supply_set_state' function being used to set state to '%s' for non matching Logic expression value '%s'.\n"},
//'{LP_SET_SS_STATE_MISMATCH_SUPPLY_EXPR, ErrorC,    `true,    `false, "For Supply Set %s, 'UPF::set_supply_set_state' function being used to set state to '%s' for non matching Supply expression value '%s'.\n"},
//
////Related to RS Mutex Assertions
//'{LP_ASSERT_R_MUTEX,              ErrorC,      `true,    `false, "'assert_r_mutex' defined for retention strategy '%s' of power domain '%s' failed. Restore signal '%s' ('%s') and signal '%s' ('%s') are not mutually exclusive.\n"},
//'{LP_ASSERT_S_MUTEX,              ErrorC,      `true,    `false, "'assert_s_mutex' defined for retention strategy '%s' of power domain '%s' failed. Save signal '%s' ('%s') and signal '%s' ('%s') are not mutually exclusive.\n"},
//'{LP_ASSERT_RS_MUTEX,             ErrorC,      `true,    `false, "'assert_rs_mutex' defined for retention strategy '%s' of power domain '%s' failed. Restore signal '%s' ('%s') and save signal '%s' ('%s') are not mutually exclusive.\n"},
//
////Isolation related messages
//'{LP_ISO_EN,                      InfoC,       `true,    `false, "Isolation enabled for isolation strategy '%s' of power domain '%s'.\n"},
//'{LP_ISO_EN_PWRDN,                InfoC,       `true,    `false, "Isolation enabled for isolation strategy '%s' when Power Domain '%s' is OFF.\n"},
//'{LP_ISO_DIS,                     InfoC,       `true,    `false, "Isolation disabled for isolation strategy '%s' of power domain '%s'.\n"},
//'{LP_ISO_DIS_PWRDN,               InfoC,       `true,    `false, "Isolation disabled for isolation strategy '%s' when Power Domain '%s' is OFF.\n"},
//'{LP_ISOEN_INIT_VALUE,             InfoC,   `true,    `false, "Isolation enable '%s' of isolation strategy '%s' of power domain '%s' started with value '%s'. Isolation sense specified is '%s'.\n"},
//'{LP_MAP_ISOEN_INIT_VALUE,             InfoC,   `true,    `false, "Isolation enable '%s' of mapped isolation strategy '%s' of power domain '%s' started with value '%s'.\n"},
//'{LP_ISO_INIT_OFF,              WarningC,      `true,    `false, "Isolation strategy '%s' of power domain '%s' started in CORRUPT state.\n"},
//'{LP_ISOEN_INIT_INVALID,          WarningC,   `true,    `false, "Isolation enable '%s' of isolation strategy '%s' of power domain '%s' started with an invalid value '%s'.\n"},
//'{LP_ISOEN_CHANGE,                InfoC,      `true,    `false, "Isolation enable '%s' of isolation strategy '%s' of power domain '%s' changed from '%s' to '%s'. Isolation sense specified is '%s'.\n"},
//'{LP_MAP_ISOEN_CHANGE,                InfoC,      `true,    `false, "Isolation enable '%s' of mapped isolation strategy '%s' of power domain '%s' changed from '%s' to '%s'.\n"},
//'{LP_ISOEN_INVALID,           ErrorC,     `true,    `false, "Isolation enable '%s' of isolation strategy '%s' of power domain '%s' changed to an invalid value '%s'.\n"},
//'{LP_ISOPN_INIT,          InfoC,      `true,    `false, "Isolation power net '%s' for isolation strategy '%s' of power domain '%s' started in state %s.\n"},
//'{LP_ISOPN_STATE,             InfoC,   `true,    `false, "State of isolation power net '%s' for isolation strategy '%s' of power domain '%s' changed from %s to %s.\n"},
//'{LP_ISOGN_INIT,          InfoC,      `true,    `false, "Isolation ground net '%s' for isolation strategy '%s' of power domain '%s' started in state %s.\n"},
//'{LP_ISOGN_STATE,             InfoC,   `true,    `false, "State of isolation ground net '%s' for isolation strategy '%s' of power domain '%s' changed from %s to %s.\n"},
//'{LP_ISOPN_OFF,           WarningC,   `true,    `false, "State of isolation power net '%s' for isolation strategy '%s' of power domain '%s' changed to %s.\n"},
//'{LP_ISOGN_OFF,           WarningC,   `true,    `false, "State of isolation ground net '%s' for isolation strategy '%s' of power domain '%s' changed to %s.\n"},
//'{LP_ISO_SEQFAIL1,        WarningC,   `true,    `false, "Isolation enable '%s' for isolation strategy '%s' is not active when the source power domain '%s' changed to %s state.\n"},
//'{LP_CPF_ISO_EN,                  InfoC,       `true,    `false, "Isolation enabled for isolation strategy '%s' .\n"},
//'{LP_CPF_ISO_DIS,                 InfoC,       `true,    `false, "Isolation disabled for isolation strategy '%s' .\n"},
//'{LP_CPF_ISO_SECONDARY_ON,                  InfoC,       `true,    `false, "Secondary Domain in 'On' state for isolation strategy '%s' .\n"},
//'{LP_CPF_ISO_SECONDARY_OFF,                  InfoC,       `true,    `false, "Secondary Domain in 'Off' state for isolation strategy '%s' .\n"},
//'{LP_CPF_SAVE_ON,                  InfoC,       `true,    `false, "Save asserted for retention strategy '%s'.\n"},
//'{LP_CPF_SAVE_OFF,                 InfoC,       `true,    `false, "Save deasserted for retention strategy '%s'.\n"},
//'{LP_CPF_RESTORE_ON,                  InfoC,       `true,    `false, "Restore asserted for retention strategy '%s'.\n"},
//'{LP_CPF_RESTORE_OFF,                 InfoC,       `true,    `false, "Restore deasserted for retention strategy '%s'.\n"},
//'{LP_CPF_SAVE_RESTORE,                 ErrorC,       `true,    `false, "Save and Restore asserted simultaneously for retention strategy '%s'.\n"},
//'{LP_DOMAIN_RAND_SEED,            InfoC,       `true,    `false, "Random corruption seed specified for domain '%s' is '%s'.\n"},
//'{LP_DESIGN_RAND_SEED,            InfoC,       `true,    `false, "Random corruption seed specified for design is: '%s'\n"},
//'{LP_AUTO_RAND_SEED,              InfoC,       `true,    `false, "Random corruption seed is not specified for design. Using automatic generated random corruption seed '%s'.\n"},
//'{LP_COA_CORRUPT_ALW,           WarningC,    `true,    `false, "LHS in always block corrupted due to activity on sensitivity list elements in simstate 'CORRUPT_ON_ACTIVITY'. Instance: %s, File: %s, Line: %s.\n"},
//'{LP_COA_CORRUPT_CA,                WarningC,    `true,    `false, "LHS of cont-assign corrupted due to activity on RHS in simstate 'CORRUPT_ON_ACTIVITY'. Instance: %s, File: %s, Line: %s.\n"},
//'{LP_COA_CORRUPT_GATE,          WarningC,    `true,    `false, "Output of primitive gate corrupted due to activity on inputs in simstate 'CORRUPT_ON_ACTIVITY'.Instance : '%s', File: '%s', Line : '%s'.\n"},
//'{LP_COA_CORRUPT_UDP,           WarningC,    `true,    `false, "Output of UDP corrupted due to activity on inputs in simstate 'CORRUPT_ON_ACTIVITY'. Instance: %s, File: %s, Line: %s.\n"},
//'{LP_COA_CORRUPT_SIG,             WarningC,    `true,    `false, "Signal %s corrupted due to activity.\n"},
//'{LP_COA_CORRUPT_VAR,             WarningC,    `true,    `false, "Variable %s corrupted due to activity.\n"},
//'{LP_CFG_FILE_ERR,                ErrorC,      `true,    `false, "Cannot open specified config file: %s, please check for the file existence and file permissions and rerun the simulation.\n"},
//'{LP_SUPPLY_PAD_NOT_FOUND,        WarningC,    `true,    `false, "Supply Pad '%s' not found in 'UPF::%s' function. File: %s, Line: %s.\n"},
//'{LP_SUPPLY_PAD_NOT_FOUND_UCLI,        WarningC,    `true,    `false, "Supply Pad '%s' not found in 'UPF::%s' function called from UCLI.\n"},
//'{LP_SUPPLY_PORT_DRIVEN,        WarningC,    `true,    `false, "Ignoring the 'UPF::%s' function on Supply Port '%s' which is already driven by a Supply Net '%s'. File: %s, Line: %s. UPF::supply_on/supply_off functions are allowed only on undriven Supply Port. Please remove 'connect_supply_net' to the Supply Net at higher scope.\n"},
//'{LP_SUPPLY_PORT_DRIVEN_UCLI,   WarningC,    `true,    `false, "Ignoring the 'UPF::%s' function on Supply Port '%s' which is already driven by a Supply Net '%s'.UPF::supply_on/supply_off functions are allowed only on undriven Supply Port. Please remove 'connect_supply_net' to the Supply Net at higher scope.\n"},
//'{LP_SUPPLY_PORT_OUTPUT,        WarningC,    `true,    `false, "Ignoring the 'UPF::%s' function on Supply Port '%s' with direction output. File: %s, Line: %s. UPF::supply_on/supply_off functions are allowed only on Supply Port with direction input. Please remove `-direction' or use `-direction in' with create_supply_port.\n"},
//'{LP_SUPPLY_PORT_OUTPUT_UCLI,        WarningC,    `true,    `false, "Ignoring the 'UPF::%s' function on Supply Port '%s' with direction output. UPF::supply_on/supply_off functions are allowed only on Supply Port with direction input. Please remove `-direction' or use `-direction in' with create_supply_port.\n"},
//'{LP_SUPPLY_PAD_CALL,           InfoC,       `true,    `false, "Supply Pad function 'UPF::%s' called for Supply Pad '%s'. Supply Pad value changed to '%s'. File: %s, Line: %s.\n"},
//'{LP_SUPPLY_PAD_CALL_UCLI,           InfoC,       `true,    `false, "Supply Pad function 'UPF::%s' called for Supply Pad '%s'from UCLI. Supply Pad value changed to '%s'.\n"},
//'{LP_SUPPLY_PAD_VOLTAGE,            WarningC,    `true,    `false, "Supply Pad function 'UPF::%s' called for Power Supply Pad '%s' with '0' voltage. Supply Pad value changed to '%s'. File: %s, Line: %s.\n"},
//'{LP_SUPPLY_PAD_VOLTAGE_UCLI,            WarningC,    `true,    `false, "Supply Pad function 'UPF::%s' called for Power Supply Pad '%s' with '0' voltage from UCLI. Supply Pad value changed to '%s'.\n"},
//'{LP_ROUT_INDEX_EXCEEDED,            ErrorC,    `true,    `false, "Rout table index exceeded while finding R Routine corresponding to named initial block '%s'. Rout index obtained is '%s' which should be lesser than total number of routines '%s' for the given ip '%s'.\n"},
//'{LP_MODE_STATE_CHANGE_ILLEGAL,      WarningC             ,      `true,    `false, "Design Power Mode State has changed to illegal state\n"},
//'{LP_MODE_STATE_CHANGE,       InfoC,    `true,    `false, "Design Power Mode State has changed to state '%s'"},
//'{LP_MODE_INIT_STATE,       InfoC,    `true,    `false, "Design Power Mode State has initialized to state '%s'"},
//'{LP_SHUTOFF_EXPR_MISMATCH,       ErrorC,     `true,    `false, "External Shutoff Expression of Power Domain '%s' is %s but existing %s of the domain is %s.\n"},
//'{LP_CLOCK_HIGH_RESTORE,      WarningC,  `true, `false, "Clock '%s' high during active restore of policy '%s' for flops in instance '%s' in process (File: %s, Line: %0d).\n"},
//'{LP_CLOCK_HIGH_SAVE,      WarningC,  `true, `false, "Clock '%s' high during active save of policy '%s' for flops in instance '%s' in process (File: %s, Line: %0d).\n"},
//'{LP_RESET_SAVE_RESTORE,      WarningC,  `true, `false, "Change on reset '%s' during active save/restore of retention strategy '%s' for flops in instance '%s' in process (File: %s, Line: %0d).\n"},
//'{LP_CLOCK_WIGGLE,      WarningC,  `true, `false, "Clock '%s' wiggling in instance '%s' during shutdown for the power domain '%s'.\n"},
//'{LP_RESET_WIGGLE,   WarningC,       `true,   `false, "Reset '%s' wiggling in instance '%s' during shutdown for the power domain '%s'.\n"},
//'{LP_PORT_STATE_CHANGE,               InfoC,      `true, `false, "Supply Source '%s' changed to '%s' state with root net '%s' at state '%s' and voltage %s V.\n"},
//'{LP_PORT_STATE_INIT,               InfoC,      `true, `false, "Supply Source '%s' initialized to '%s' state with root net '%s' at state '%s' and voltage %s V.\n"},
//
////NLP-XA
//'{LP_XA_UNDETER_OFF,               WarningC,      `true, `false, "Spice Supply Port '%s' updated to value '%s' after translating 'UNDETERMINED' to 'OFF'.\n"},
//
//'{LP_SUPPLY_OUT_OF_RANGE,    WarningC,      `true, `false, "Supply Net '%s' has voltage '%s' which is out of range. %s voltage for this supply net is '%s'.\n"},
//'{LP_SRC_OFF_CLAMP,    ErrorC,      `true, `false, "Isolation enable is not asserted when input to isolation cell '%s' is corrupted due to source domain/supply '%s' being turned off.\nIsolation Strategy : '%s', Isolation Enable : '%s', Reference Domain : '%s', Port : '%s'.\n"},
//'{LP_HDL_XMR_WRITE_BLOCKED,             WarningC,   `true, `false, "XMR write from scope '%s' to signal/variable '%s' is blocked as the simstate of the corresponding power domain '%s' is 'CORRUPT'. File : %s, Line : %s.\n"},
//'{LP_UCLI_SIGNAL_WRITE_BLOCKED,             WarningC,   `true, `false, "XMR write from scope '%s' to signal/variable '%s' is blocked as the simstate of the corresponding power domain '%s' is 'CORRUPT'. File : %s, Line : %s.\n"},
//'{LP_PLI_SIGNAL_WRITE_BLOCKED,             WarningC,   `true, `false, "XMR write from scope '%s' to signal/variable '%s' is blocked as the simstate of the corresponding power domain '%s' is 'CORRUPT'. File : %s, Line : %s.\n"},

//Following is special summary message with blank text. Text is generated later. Keep this at last
'{"LP_MSG_SUMMARY",                   InfoC,      `true,    `true, ""}};

