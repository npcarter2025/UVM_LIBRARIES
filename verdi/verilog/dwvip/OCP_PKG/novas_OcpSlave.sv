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

package svt_ocp_slave;

`ifdef __NOVASZZNV__
`ifdef __NOVASZZNVCUNIT__
import $unit::*;
`else
import $root::*;
`endif
`endif

typedef enum{
     SVT_DATA_BOOL_FALSE=0,
     SVT_DATA_BOOL_TRUE=1
} svt_data_bool_enum;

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
typedef class svt_data ;
typedef class svt_data_channel ;
typedef class svt_config ;
typedef class svt_err_check_stats ;
typedef class svt_err_check ;
typedef class svt_xactor ;
typedef class svt_xactor_temp_data ;
typedef class svt_xactor_cmd_callback ;
typedef class svt_xactor_all_busy_notification ;
typedef class svt_xactor_any_busy_notification ;
typedef class svt_xactor_callbacks ;
typedef class svt_delay ;
typedef class svt_watchdog ;
typedef class svt_mem_word ;
typedef class svt_mem ;
typedef class svt_ocp_system_configuration ;
typedef class svt_ocp_core_configuration ;
typedef class svt_transaction ;
typedef class svt_ocp_dataflow_transaction ;
typedef class svt_ocp_dataflow_transaction_channel ;
typedef class svt_exception ;
typedef class svt_exception_list ;
typedef class svt_ocp_dataflow_transaction_exception ;
typedef class svt_ocp_dataflow_transaction_exception_list ;
typedef class svt_ocp_slave_transaction_exception ;
typedef class svt_ocp_slave_transaction_exception_list ;
typedef class svt_ocp_slave_transaction ;
typedef class svt_ocp_slave_transaction_channel ;
typedef class svt_ocp_sideband_transaction ;
typedef class svt_ocp_sideband_transaction_channel ;
typedef class svt_ocp_test_transaction ;
typedef class svt_ocp_test_transaction_channel ;
typedef class svt_ocp_slave ;
typedef class svt_ocp_slave_callbacks ;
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

class svt_data  extends vmm_data ;
     typedef enum{
          DEEP=0,
          SHALLOW=1,
          NULL=2
     } recursive_op_enum;
     typedef enum{
          RELEVANT,
          COMPLETE=9
     } kind_enum;
     static vmm_log  m_o_notify_log ;
     vmm_log  log ;
     static integer  m_n_display_kind ;
     static integer  m_n_max_array_elem_display ;
     static recursive_op_enum  log_opts ;
     integer  m_n_factory_id ;
     string  m_s_suite_name ;
     integer  SEMAPHORE_CMD_EDIT ;
     bit  m_b_cmd_edit_enabled ;
     bit  m_b_cmd_applied ;
     bit  m_b_cmd_handle_locked ;
     bit  m_b_cmd_edit_semaphore ;
     task new ();
endtask 
     virtual function string get_class_name ();
endfunction 
     virtual function string get_suite_name ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit is_valid ();
endfunction 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
     function integer log_base_2 ();
endfunction 
     function integer power_of_2 ();
endfunction 
     function bit cmd_edit_enabled ();
endfunction 
     virtual task cmd_edit_begin ();
endtask 
     function bit cmd_edit_end ();
endfunction 
     task lockout_cmd_edit ();
endtask 
     task allow_cmd_edit ();
endtask 
     function bit cmd_applied ();
endfunction 
     task set_cmd_applied ();
endtask 
     function bit cmd_handle_locked ();
endfunction 
     task set_cmd_handle_locked ();
endtask 
     local task get_cmd_edit_semaphore ();
endtask 
     local task put_cmd_edit_semaphore ();
endtask 
     virtual function bit load_from_string ();
endfunction 
     virtual task save ();
endtask 
     task mcd_log_object ();
endtask 
 endclass 

class svt_data_channel  extends vmm_channel_class ;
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

class svt_config  extends svt_data ;
     bit  m_b_no_dut ;
     string  inst ;
     task new ();
endtask 
     virtual function string get_class_name ();
endfunction 
     virtual function string psdisplay ();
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
     virtual function bit is_valid ();
endfunction 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
 endclass 

class svt_err_check_stats  extends svt_data ;
     typedef enum{
          IGNORE,
          WARNING,
          ERROR,
          EXPECTED
     } default_fail_effect_enum;
     static vmm_log  m_o_log ;
     default_fail_effect_enum  m_en_default_fail_effect ;
     integer  m_n_filter_after_count ;
     integer  m_n_exec_count ;
     integer  m_n_pass_count ;
     integer  m_n_fail_ignore_count ;
     integer  m_n_fail_warn_count ;
     integer  m_n_fail_err_count ;
     integer  m_n_fail_expected_count ;
     integer  m_n_check_id ;
     string  m_s_description ;
     string  m_s_reference ;
     task new ();
endtask 
     virtual function string get_class_name ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function copy ();
endfunction 
     function integer get_check_id ();
endfunction 
     function string get_description ();
endfunction 
     function string get_reference ();
endfunction 
     function string get_check_info ();
endfunction 
 endclass 

class svt_err_check  ;
     typedef enum{
          IGNORE,
          WARNING,
          ERROR,
          EXPECTED,
          DEFAULT
     } fail_effect_enum;
     vmm_log  m_o_log ;
     svt_err_check_stats  m_o_checks ;
     integer  m_n_checks_semaphore ;
     integer  m_n_filter_all_after_count ;
     function integer register ();
endfunction 
     task execute ();
endtask 
     function integer check_id ();
endfunction 
     task pass ();
endtask 
     task fail ();
endtask 
     function integer filter_error ();
endfunction 
     task unfilter_error ();
endtask 
     task filter_after_n_fails ();
endtask 
     task report ();
endtask 
 endclass 

class svt_xactor  extends vmm_xactor ;
     typedef enum{
          ACTIVE,
          PASSIVE
     } xactor_mode_enum;
     bit  BYPASS_RVM_NOTIFY_SET_EVENT_CALLS ;
     xactor_mode_enum  m_en_xactor_mode ;
     svt_err_check  m_o_check ;
     integer  NOTIFY_ALL_BUSY ;
     integer  NOTIFY_ANY_BUSY ;
     string  m_s_suite_name ;
     bit  m_b_is_started ;
     bit  m_b_is_reset ;
     string  m_sv_tracked_busy_status [*] ;
     svt_xactor_cmd_callback  registered_cmd_callbacks [string] ;
     bit  active_cmd_callbacks [string] ;
     integer  notify_id_by_data_handle [integer] ;
     integer  callback_notify_id_pool [integer] ;
     vmm_log  data_log ;
     bit  mcd_logging_on ;
     bit  mcd_logging_threads ;
     bit  mcd_logging_input_objects_only ;
     integer  mcd_log_file ;
     bit [63:0] m_lastTime64 ;
     integer  mcd_port_number ;
     integer  mcd_cb_number ;
     integer  mcd_task_number ;
     string  mcd_in_port_numbers ;
     string  mcd_in_port_values ;
     string  mcd_out_port_numbers ;
     string  mcd_out_port_values ;
     integer  mcd_id_constructor ;
     integer  mcd_id_start_xactor ;
     integer  mcd_id_stop_xactor ;
     integer  mcd_id_reset_xactor ;
     integer  mcd_id_reconfigure ;
     integer  mcd_id_get_xactor_cfg ;
     string  tracked_for_xactor_busy [*] ;
     svt_xactor_all_busy_notification  all_busy_notification ;
     svt_xactor_any_busy_notification  any_busy_notification ;
     svt_xactor_any_busy_notification  xactor_busy_any_busy_notification ;
     static integer  m_n_next_fact_id ;
     svt_xactor_temp_data  m_temp_data [*] ;
     integer  m_next_handle ;
     task new ();
endtask 
     virtual protected task main_t ();
endtask 
     virtual function string get_suite_name ();
endfunction 
     virtual function integer allocate_factory_id ();
endfunction 
     virtual task replace_factory ();
endtask 
     protected function integer register_busy_status_id ();
endfunction 
     virtual task update_out_or_activity_chan_busy_status ();
endtask 
     virtual function bit report_busy_status ();
endfunction 
     virtual task reconfigure ();
endtask 
     virtual task get_xactor_config ();
endtask 
     virtual protected task change_static_config ();
endtask 
     virtual protected task change_dynamic_config ();
endtask 
     virtual task change_xactor_config ();
endtask 
     virtual protected task get_static_config ();
endtask 
     virtual protected task get_dynamic_config ();
endtask 
     virtual protected function bit is_valid_cfg_type ();
endfunction 
     virtual protected function bit is_valid_xact_type ();
endfunction 
     virtual protected function bit is_valid_chan ();
endfunction 
     virtual protected function bit is_valid_fact ();
endfunction 
     virtual protected function next_svt_transaction_t ();
endfunction 
     virtual task reset_xactor ();
endtask 
     virtual task log_get_name ();
endtask 
     virtual task log_get_instance ();
endtask 
     virtual task log_enable_types ();
endtask 
     virtual task log_disable_types ();
endtask 
     virtual task log_set_verbosity ();
endtask 
     virtual task log_get_verbosity ();
endtask 
     virtual task log_modify ();
endtask 
     virtual task log_unmodify ();
endtask 
     virtual task log_stop_after_n_errors ();
endtask 
     virtual task log_get_message_count ();
endtask 
     virtual task log_report ();
endtask 
     virtual task log_msg_val ();
endtask 
     virtual task get_cfg ();
endtask 
     virtual task load_cfg ();
endtask 
     virtual task save_cfg ();
endtask 
     virtual task new_data ();
endtask 
     virtual task apply_data ();
endtask 
     virtual task notify_wait_for_t ();
endtask 
     virtual task hdl_callback_wait_for_t ();
endtask 
     virtual task hdl_callback_proceed ();
endtask 
     virtual function reg is_hdl_callback_active ();
endfunction 
     virtual function reg is_hdl_callback_registered ();
endfunction 
     virtual task get_data_prop ();
endtask 
     virtual task set_data_prop ();
endtask 
     virtual task copy_data ();
endtask 
     virtual task display_data ();
endtask 
     virtual function reg delete_temp_data ();
endfunction 
     virtual protected function integer put_temp_data ();
endfunction 
     virtual protected function get_temp_data ();
endfunction 
     virtual protected task register_cmd_callback ();
endtask 
     virtual protected task cmd_callback_trigger ();
endtask 
     protected task log_mcd_time ();
endtask 
     protected function bit mcd_log_on ();
endfunction 
     protected task mcd_buffer_in_change ();
endtask 
     protected task mcd_buffer_out_change ();
endtask 
     local function string cleanString ();
endfunction 
     local task open_mcd_log ();
endtask 
     protected task start_mcd_logging ();
endtask 
     virtual protected function bit is_called_from_hdl ();
endfunction 
     virtual protected task log_mcd_versions ();
endtask 
     virtual protected task log_mcd_ports ();
endtask 
 endclass 

class svt_xactor_temp_data  ;
     svt_data  m_data ;
     reg  m_is_root ;
     integer  m_sub_handles ;
 endclass 

class svt_xactor_cmd_callback  ;
     string  name ;
     integer  active_callback_notify_ids [integer] ;
     task new ();
endtask 
 endclass 

class svt_xactor_all_busy_notification  extends vmm_notify_event ;
     vmm_notify  notify ;
     string  tracked_busy_status [*] ;
     event  m_ON ;
     event  m_OFF ;
     static vmm_log  log ;
     task new ();
endtask 
     task add_notification ();
endtask 
     virtual function indicate_t ();
endfunction 
     virtual task reset_t ();
endtask 
 endclass 

class svt_xactor_any_busy_notification  extends vmm_notify_event ;
     vmm_notify  notify ;
     string  tracked_busy_status [*] ;
     event  m_ON ;
     event  m_OFF ;
     static vmm_log  log ;
     task new ();
endtask 
     task add_notification ();
endtask 
     virtual function indicate_t ();
endfunction 
     virtual task reset_t ();
endtask 
 endclass 

class svt_xactor_callbacks  extends vmm_xactor_callbacks ;
     string  m_s_suite_name ;
     task new ();
endtask 
     virtual function string get_suite_name ();
endfunction 
 endclass 

class svt_delay  ;
     rand integer  m_n_delay_val ;
     integer  m_n_min_delay ;
     integer  m_n_max_delay ;
     task new ();
endtask 
 endclass 

class svt_watchdog  extends vmm_watchdog ;
     task new ();
endtask 
 endclass 

class svt_mem_word  ;
     bit [16-1:0] m_bv_addrspace ;
     bit [64-1:0] m_bv_addr ;
     bit [1024-1:0] m_bv_data ;
     bit  m_b_locked ;
     task new ();
endtask 
     virtual function bit read ();
endfunction 
     virtual function bit write ();
endfunction 
     virtual function bit is_locked ();
endfunction 
     virtual function bit get_addr ();
endfunction 
     virtual function string get_word_content_str ();
endfunction 
 endclass 

class svt_mem  extends svt_data ;
     typedef enum{
          UNKNOWNS,
          ZEROES,
          ONES,
          ADDRESS,
          VALUE,
          INCR,
          DECR,
          USER_PATTERN,
          RANDOM
     } meminit_enum;
     bit [(16-1):0] m_bv_addr_region ;
     bit [(64-1):0] m_bv_min_addr ;
     bit [(64-1):0] m_bv_max_addr ;
     meminit_enum  m_en_meminit ;
     bit [(1024-1):0] m_bv_meminit_value ;
     bit [(64-1):0] m_bv_meminit_address_offset ;
     integer  m_n_data_wdth ;
     bit [(1024-1):0] m_bv_user_pattern ;
     integer  m_n_addr_wdth ;
     integer  m_n_log_base_2_data_wdth_bytes ;
     svt_mem_word  m_ov_mem_words [*] ;
     static vmm_log  m_o_shared_log ;
     task new ();
endtask 
     task set_meminit ();
endtask 
     virtual function bit read ();
endfunction 
     virtual function bit write ();
endfunction 
     virtual function bit save_mem ();
endfunction 
     virtual function bit load_mem ();
endfunction 
     virtual function bit clear ();
endfunction 
     function bit is_in_bounds ();
endfunction 
     function bit is_locked ();
endfunction 
     virtual function bit get_aligned_addr ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function string get_class_name ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function copy ();
endfunction 
     virtual protected task copy_data ();
endtask 
     local function bit check_data ();
endfunction 
 endclass 

class svt_ocp_system_configuration  extends svt_config ;
     static vmm_log  m_o_shared_log ;
     bit  m_b_matching_core_configs ;
     bit  m_b_guaranteed_interoperability ;
     bit  m_b_matching_flow_control ;
     integer  m_n_max_concurrent_transfers ;
     integer  m_n_request_accept_timeout ;
     integer  m_n_datahandshake_accept_timeout ;
     integer  m_n_response_accept_timeout ;
     integer  m_n_dataflow_transaction_activity_timeout ;
     integer  m_n_dataflow_bus_activity_timeout ;
     integer  m_n_sb_reset_limit ;
     integer  m_n_sb_error_limit ;
     integer  m_n_sb_interrupt_limit ;
     integer  m_n_sb_flag_limit ;
     integer  m_n_sb_control_limit ;
     integer  m_n_sb_status_limit ;
     string  m_s_core_name ;
     bit [15:0] m_bv_vendor_code ;
     bit [11:0] m_bv_core_code ;
     bit [3:0] m_bv_revision_code ;
     string  m_s_description ;
     rand svt_ocp_core_configuration  m_o_mstr_cfg ;
     rand svt_ocp_core_configuration  m_o_slv_cfg ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     virtual function integer static_rand_mode ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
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
     virtual task copy_static_data ();
endtask 
     virtual task copy_dynamic_data ();
endtask 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     task maximize_footprint ();
endtask 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
     virtual function reg save_core_rtl_file ();
endfunction 
     virtual function reg load_core_rtl_file ();
endfunction 
     virtual function reg save_core_rtl_version ();
endfunction 
     virtual function reg is_valid_core_rtl_version ();
endfunction 
     virtual function reg save_module ();
endfunction 
     virtual function reg load_module ();
endfunction 
 endclass 

class svt_ocp_core_configuration  extends svt_config ;
     typedef enum{
          NEUTRAL=2'b00,
          LITTLE=2'b01,
          BIG=2'b10,
          BOTH=2'b11
     } endian_enum;
     typedef enum{
          NONE=0,
          FIFO=1,
          DATA=2,
          RESP=3
     } flow_ctrl_enum;
     typedef enum{
          UNLIMITED,
          OCP20,
          OCP21,
          OCP22
     } max_ocp_version_enum;
     typedef enum{
          ACCELERATED,
          OPTIMISTIC,
          PESSIMISTIC
     } delay_type_enum;
     static vmm_log  m_o_shared_log ;
     svt_ocp_system_configuration  m_o_sys_cfg ;
     bit  m_b_use_debug_interface ;
     integer  m_n_init_reset_assert_cycles ;
     integer  m_n_log_base_2_max_data_wdth ;
     integer  m_n_async_reset_delay_limit ;
     flow_ctrl_enum  m_en_req_flow_ctrl ;
     flow_ctrl_enum  m_en_dhs_flow_ctrl ;
     flow_ctrl_enum  m_en_resp_flow_ctrl ;
     integer  m_n_req_flow_ctrl_cost ;
     integer  m_n_req_flow_ctrl_max ;
     integer  m_n_req_flow_ctrl_min ;
     integer  m_n_dhs_flow_ctrl_cost ;
     integer  m_n_dhs_flow_ctrl_max ;
     integer  m_n_dhs_flow_ctrl_min ;
     integer  m_n_resp_flow_ctrl_cost ;
     integer  m_n_resp_flow_ctrl_max ;
     integer  m_n_resp_flow_ctrl_min ;
     delay_type_enum  m_en_req_actual_start ;
     delay_type_enum  m_en_dhs_actual_start ;
     delay_type_enum  m_en_resp_actual_start ;
     delay_type_enum  m_en_dhs_delay_start ;
     delay_type_enum  m_en_resp_delay_start ;
     svt_data_bool_enum  m_en_default_tie_offs ;
     max_ocp_version_enum  m_en_max_rand_ocp_ver ;
     string  m_s_interface_name ;
     string  m_s_bundle_name ;
     integer  m_n_interface_revision ;
     rand bit  m_b_all_primary_props ;
     rand bit  m_b_all_tie_off_props ;
     rand svt_data_bool_enum  m_en_acts_as_system ;
     rand integer  m_n_log_base_2_power_of_2_data_wdth ;
     rand integer  m_n_log_base_2_tag_interleave_size ;
     rand integer  m_n_log_base_2_aligned_mburstlength_tie_off ;
     rand integer  m_n_data_wdth_tie_off ;
     rand integer  m_n_log_base_2_aligned_byteen_wdth_tie_off ;
     rand integer  m_n_aligned_byteen_rand_bit_tie_off ;
     rand bit  enableclk ;
     bit  connection ;
     rand bit  broadcast_enable ;
     rand bit  read_enable ;
     rand bit  readex_enable ;
     rand bit  rdlwrc_enable ;
     rand bit  write_enable ;
     rand bit  writenonpost_enable ;
     rand bit  burstseq_dflt1_enable ;
     rand bit  burstseq_dflt2_enable ;
     rand bit  burstseq_incr_enable ;
     rand bit  burstseq_strm_enable ;
     rand bit  burstseq_unkn_enable ;
     rand bit  burstseq_wrap_enable ;
     rand bit  burstseq_xor_enable ;
     rand bit  burstseq_blck_enable ;
     rand bit  force_aligned ;
     rand bit  burst_aligned ;
     rand bit  mthreadbusy_exact ;
     rand bit  sthreadbusy_exact ;
     rand bit  sdatathreadbusy_exact ;
     rand bit  mthreadbusy_pipelined ;
     rand bit  sthreadbusy_pipelined ;
     rand bit  sdatathreadbusy_pipelined ;
     rand endian_enum  endian ;
     rand integer  tag_interleave_size ;
     rand bit  datahandshake ;
     rand bit  reqdata_together ;
     rand bit  writeresp_enable ;
     rand bit  addr ;
     rand integer  addr_wdth ;
     rand bit  mdata ;
     rand integer  data_wdth ;
     rand bit  respaccept ;
     rand bit  cmdaccept ;
     rand bit  sdata ;
     rand bit  dataaccept ;
     rand bit  resp ;
     rand bit  addrspace ;
     rand integer  addrspace_wdth ;
     rand bit  byteen ;
     rand bit  mdatabyteen ;
     rand bit  mdatainfo ;
     rand integer  mdatainfo_wdth ;
     rand integer  mdatainfobyte_wdth ;
     rand bit  reqinfo ;
     rand integer  reqinfo_wdth ;
     rand bit  sdatainfo ;
     rand integer  sdatainfo_wdth ;
     rand integer  sdatainfobyte_wdth ;
     rand bit  respinfo ;
     rand integer  respinfo_wdth ;
     rand bit  atomiclength ;
     rand integer  atomiclength_wdth ;
     rand bit  burstlength ;
     rand integer  burstlength_wdth ;
     rand bit  blockheight ;
     rand integer  blockheight_wdth ;
     rand bit  blockstride ;
     rand integer  blockstride_wdth ;
     rand bit  burstprecise ;
     rand bit  burstseq ;
     rand bit  burstsinglereq ;
     rand bit  datalast ;
     rand bit  reqlast ;
     rand bit  resplast ;
     rand bit  datarowlast ;
     rand bit  reqrowlast ;
     rand bit  resprowlast ;
     rand integer  tags ;
     rand bit  taginorder ;
     rand integer  threads ;
     rand bit  connid ;
     rand integer  connid_wdth ;
     rand bit  mthreadbusy ;
     rand bit  sdatathreadbusy ;
     rand bit  sthreadbusy ;
     rand bit  merror ;
     rand bit  mflag ;
     rand integer  mflag_wdth ;
     rand bit  mreset ;
     rand bit  serror ;
     rand bit  sflag ;
     rand integer  sflag_wdth ;
     rand bit  interrupt ;
     rand bit  sreset ;
     rand bit  control ;
     rand integer  control_wdth ;
     rand bit  controlbusy ;
     rand bit  controlwr ;
     rand bit  status ;
     rand integer  status_wdth ;
     rand bit  statusbusy ;
     rand bit  statusrd ;
     rand bit  scanport ;
     rand integer  scanctrl_wdth ;
     rand integer  scanport_wdth ;
     rand bit  clkctrl_enable ;
     rand bit  jtag_enable ;
     rand bit  jtagtrst_enable ;
     rand bit [64-1:0] m_bv_maddr_tie_off ;
     rand bit [256-1:0] m_bv_mdata_tie_off ;
     rand bit [256-1:0] m_bv_sdata_tie_off ;
     rand bit [4-1:0] m_bv_maddrspace_tie_off ;
     rand bit [(256/8)-1:0] m_bv_mbyteen_tie_off ;
     rand bit [(256/8)-1:0] m_bv_mdatabyteen_tie_off ;
     rand bit [(((8*256)/8)+64)-1:0] m_bv_mdatainfo_tie_off ;
     rand bit [32-1:0] m_bv_mreqinfo_tie_off ;
     rand bit [(((8*256)/8)+64)-1:0] m_bv_sdatainfo_tie_off ;
     rand bit [32-1:0] m_bv_srespinfo_tie_off ;
     rand bit [8-1:0] m_bv_matomiclength_tie_off ;
     rand bit [12-1:0] m_bv_mburstlength_tie_off ;
     rand bit [8-1:0] m_bv_mblockheight_tie_off ;
     rand bit [64-1:0] m_bv_mblockstride_tie_off ;
     rand bit  m_b_mburstprecise_tie_off ;
     rand bit [3-1:0] m_bv_mburstseq_tie_off ;
     rand bit  m_b_mburstsinglereq_tie_off ;
     rand bit [10-1:0] m_bv_tagid_tie_off ;
     rand bit  m_b_taginorder_tie_off ;
     rand bit [32-1:0] m_bv_mconnid_tie_off ;
     rand bit [8-1:0] m_bv_threadid_tie_off ;
     rand bit  m_b_merror_tie_off ;
     rand bit [32-1:0] m_bv_mflag_tie_off ;
     rand bit  m_b_serror_tie_off ;
     rand bit [32-1:0] m_bv_sflag_tie_off ;
     rand bit [32-1:0] m_bv_control_tie_off ;
     rand bit [32-1:0] m_bv_status_tie_off ;
     bit  m_b_enable_mem ;
     bit  m_b_automatic_mem_access ;
     rand bit [256-1:0] m_bv_meminit_value ;
     rand bit [256-1:0] m_bv_meminit_address_offset ;
     integer  NON_POWER_OF_2_DATA_wt ;
     integer  ONE_BIT_DATA_wt ;
     integer  POWER_OF_2_MULTIBIT_DATA_wt ;
     integer  MAX_DATA_WDTH_wt ;
     integer  SMALL_TAG_INTERLEAVE_SIZE_wt ;
     integer  LARGE_TAG_INTERLEAVE_SIZE_wt ;
     integer  DEFAULT_TIE_OFF_wt ;
     integer  NON_DEFAULT_TIE_OFF_wt ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     virtual function integer static_rand_mode ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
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
     virtual task copy_static_data ();
endtask 
     virtual task copy_dynamic_data ();
endtask 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     function integer safe_set_ocp_version ();
endfunction 
     task maximize_footprint ();
endtask 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
     virtual function reg save_core_rtl_file ();
endfunction 
     virtual function reg load_core_rtl_file ();
endfunction 
     virtual function reg save_interface ();
endfunction 
     virtual function reg load_interface ();
endfunction 
     virtual function reg load_param ();
endfunction 
     virtual function reg load_tokens ();
endfunction 
     virtual task skip_block ();
endtask 
     virtual function bit require_nonposted_write_resp ();
endfunction 
 endclass 

class svt_transaction  extends svt_data ;
     typedef enum{
          INITIAL=0,
          ACTIVE=1,
          PARTIAL_ACCEPT=2,
          ACCEPT=3,
          DISABLED=4,
          CANCELLED=5,
          ABORTED=6
     } status_enum;
     static recursive_op_enum  exception_list_opts ;
     static recursive_op_enum  protocol_xacts_opts ;
     bit [63:0] start_time ;
     bit [63:0] end_time ;
     task new ();
endtask 
     virtual function string psdisplay ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function bit is_valid ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function string psdisplay_meta_info ();
endfunction 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
 endclass 

class svt_ocp_dataflow_transaction  extends svt_transaction ;
     typedef enum{
          WR=3'b001,
          RD=3'b010,
          RDEX=3'b011,
          RDL=3'b100,
          WRNP=3'b101,
          WRC=3'b110,
          BCST=3'b111
     } cmd_enum;
     typedef enum{
          RESP_DVA=2'b01,
          RESP_FAIL=2'b10,
          RESP_ERR=2'b11
     } resp_enum;
     typedef enum{
          INCR=3'b000,
          DFLT1=3'b001,
          WRAP=3'b010,
          DFLT2=3'b011,
          XOR=3'b100,
          STRM=3'b101,
          UNKN=3'b110,
          BLCK=3'b111
     } burstseq_enum;
     typedef enum{
          READ,
          WRITE
     } direction_enum;
     typedef enum{
          SRSD,
          SRMD,
          MRMD
     } format_enum;
     typedef enum{
          REQUEST,
          REQUEST_RESPONSE,
          REQUEST_DATAHANDSHAKE,
          REQUEST_DATAHANDSHAKE_RESPONSE,
          REQUEST_MULTIPLE_RESPONSE,
          REQUEST_MULTIPLE_DATAHANDSHAKE,
          REQUEST_MULTIPLE_DATAHANDSHAKE_RESPONSE,
          UNDETERMINED
     } structure_enum;
     static vmm_log  m_o_shared_log ;
     svt_ocp_core_configuration  m_o_cfg ;
     integer  m_n_next_request ;
     integer  m_n_next_datahandshake ;
     integer  m_n_next_response ;
     status_enum  m_en_request_status ;
     status_enum  m_en_datahandshake_status ;
     status_enum  m_en_response_status ;
     rand integer  m_n_mburstlength ;
     rand integer  m_n_phase_1_mburstlength ;
     rand integer  m_n_mblockheight ;
     rand integer  m_n_phase_1_mblockheight ;
     rand burstseq_enum  m_en_mburstseq ;
     rand bit [64-1:0] m_bvv_maddr [*] ;
     rand cmd_enum  m_en_mcmd ;
     rand bit [256-1:0] m_bvv_data [*] ;
     rand resp_enum  m_env_sresp [*] ;
     rand bit [4-1:0] m_bv_maddrspace ;
     rand bit [(256/8)-1:0] m_bvv_mbyteen [*] ;
     rand bit [(256/8)-1:0] m_bvv_mdatabyteen [*] ;
     rand bit [(((8*256)/8)+64)-1:0] m_bvv_mdatainfo [*] ;
     rand bit [32-1:0] m_bv_mreqinfo ;
     rand bit [(((8*256)/8)+64)-1:0] m_bvv_sdatainfo [*] ;
     rand bit [32-1:0] m_bvv_srespinfo [*] ;
     rand integer  m_n_matomiclength ;
     rand bit  m_b_mburstprecise ;
     rand bit  m_b_mburstsinglereq ;
     rand bit [64-1:0] m_bv_mblockstride ;
     rand bit [10-1:0] m_bv_tagid ;
     rand bit  m_b_taginorder ;
     rand bit [32-1:0] m_bv_mconnid ;
     rand bit [8-1:0] m_bv_threadid ;
     rand integer  m_n_num_req_intrlv_blks ;
     rand integer  m_nv_req_intrlv_blks [*] ;
     rand svt_data_bool_enum  m_en_start_new_req_intrlv ;
     rand integer  m_n_num_datahs_intrlv_blks ;
     rand integer  m_nv_datahs_intrlv_blks [*] ;
     rand svt_data_bool_enum  m_en_start_new_datahs_intrlv ;
     rand integer  m_n_num_resp_intrlv_blks ;
     rand integer  m_nv_resp_intrlv_blks [*] ;
     rand svt_data_bool_enum  m_en_start_new_resp_intrlv ;
     rand integer  m_nv_next_mcmd_delay [*] ;
     rand integer  m_nv_next_mdatavalid_delay [*] ;
     rand integer  m_nv_next_sresp_delay [*] ;
     rand integer  m_nv_scmdaccept_delay [*] ;
     rand integer  m_nv_sdataaccept_delay [*] ;
     rand integer  m_nv_mrespaccept_delay [*] ;
     bit [31:0] m_bv_start_cycle ;
     bit [31:0] m_bv_end_cycle ;
     bit [31:0] m_bvv_request_start_cycles [*] ;
     bit [31:0] m_bvv_datahandshake_start_cycles [*] ;
     bit [31:0] m_bvv_response_start_cycles [*] ;
     bit [31:0] m_bvv_request_end_cycles [*] ;
     bit [31:0] m_bvv_datahandshake_end_cycles [*] ;
     bit [31:0] m_bvv_response_end_cycles [*] ;
     bit [31:0] m_bvv_sthreadbusy_backpressure [*] ;
     bit [31:0] m_bvv_sdatathreadbusy_backpressure [*] ;
     bit [31:0] m_bvv_mthreadbusy_backpressure [*] ;
     integer  SHORT_DELAY_wt ;
     integer  LONG_DELAY_wt ;
     integer  NEG_INTRLV_BLK_wt ;
     integer  ZERO_INTRLV_BLK_wt ;
     integer  POS_INTRLV_BLK_wt ;
     bit  sresp_read ;
     bit  srespinfo_read ;
     integer  last_sdata_get ;
     integer  last_sdatainfo_get ;
     integer  last_maddr_set ;
     integer  last_mdata_set ;
     integer  last_mdatainfo_set ;
     integer  NOTIFY_REQDATA_TOGETHER_RDY ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     virtual function integer class_rand_mode ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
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
     virtual task safe_set_mburstlength ();
endtask 
     virtual task safe_set_burst_dimensions ();
endtask 
     virtual function string psdisplay_meta_info ();
endfunction 
     virtual function string psdisplay_short ();
endfunction 
     virtual function void get_direction ();
endfunction 
     virtual function void get_format ();
endfunction 
     virtual function void get_structure ();
endfunction 
     virtual function bit get_burst_phase_addr ();
endfunction 
     virtual function integer get_transaction_length ();
endfunction 
     virtual task get_row_offset ();
endtask 
     virtual task get_request_row_offset ();
endtask 
     virtual task get_datahandshake_row_offset ();
endtask 
     virtual task get_response_row_offset ();
endtask 
     function void get_default_burstseq ();
endfunction 
     function void get_effective_burstseq ();
endfunction 
     function bit check_array_index ();
endfunction 
     function bit get_maddr_value ();
endfunction 
     function void get_mcmd_value ();
endfunction 
     function bit get_mdata_value ();
endfunction 
     function bit get_mdatavalid_value ();
endfunction 
     function bit get_mrespaccept_value ();
endfunction 
     function bit get_scmdaccept_value ();
endfunction 
     function bit get_sdata_value ();
endfunction 
     function bit get_sdataaccept_value ();
endfunction 
     function void get_sresp_value ();
endfunction 
     function bit get_maddrspace_value ();
endfunction 
     function bit get_mbyteen_value ();
endfunction 
     function bit get_mdatabyteen_value ();
endfunction 
     function bit get_mdatainfo_value ();
endfunction 
     function bit get_mreqinfo_value ();
endfunction 
     function bit get_sdatainfo_value ();
endfunction 
     function bit get_srespinfo_value ();
endfunction 
     function integer get_matomiclength_value ();
endfunction 
     function integer get_mblockheight_value ();
endfunction 
     function bit get_mblockstride_value ();
endfunction 
     function integer get_mburstlength_value ();
endfunction 
     function bit get_mburstprecise_value ();
endfunction 
     function void get_mburstseq_value ();
endfunction 
     function bit get_mburstsinglereq_value ();
endfunction 
     function bit get_mdatalast_value ();
endfunction 
     function bit get_mdatarowlast_value ();
endfunction 
     function bit get_mreqlast_value ();
endfunction 
     function bit get_mreqrowlast_value ();
endfunction 
     function bit get_sresplast_value ();
endfunction 
     function bit get_sresprowlast_value ();
endfunction 
     function bit get_tagid_value ();
endfunction 
     function bit get_taginorder_value ();
endfunction 
     function bit get_mconnid_value ();
endfunction 
     function bit get_threadid_value ();
endfunction 
     virtual function bit require_resp ();
endfunction 
     virtual function bit addresses_overlap ();
endfunction 
     virtual function integer get_number_of_requests ();
endfunction 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
 endclass 

class svt_ocp_dataflow_transaction_channel  extends vmm_channel_class ;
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

class svt_exception  extends svt_data ;
     bit [63:0] m_bv_start_time ;
     task new ();
endtask 
     virtual task inject_error_into_xact ();
endtask 
     virtual function integer collision ();
endfunction 
     virtual function string get_class_name ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     function bit is_valid ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit get_prop_val ();
endfunction 
     virtual function bit set_prop_val ();
endfunction 
 endclass 

class svt_exception_list  extends svt_data ;
     svt_exception  m_o_exception_factory ;
     integer  m_n_max_num_exceptions ;
     bit  m_b_data_injected ;
     rand integer  m_n_num_exceptions ;
     svt_exception  m_o_exception_list [*] ;
     task new ();
endtask 
     virtual task remove_collisions ();
endtask 
     virtual task inject_exceptions ();
endtask 
     task post_randomize ();
endtask 
     virtual function string get_class_name ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function bit compare ();
endfunction 
     virtual function copy ();
endfunction 
     virtual function integer byte_size ();
endfunction 
     virtual function integer byte_pack ();
endfunction 
     virtual function integer byte_unpack ();
endfunction 
     virtual function bit get_prop_val ();
endfunction 
     virtual function bit set_prop_val ();
endfunction 
 endclass 

class svt_ocp_dataflow_transaction_exception  extends svt_exception ;
     typedef enum{
          PHASE_CONTROL_ERROR,
          PHASE_CONTENT_ERROR,
          TRANSFER_CONTROL_ERROR,
          TRANSACTION_CONTENT_ERROR,
          USER_DEFINED_ERROR
     } error_type_enum;
     typedef enum{
          REQUEST_PHASE,
          DATAHANDSHAKE_PHASE,
          RESPONSE_PHASE
     } phase_enum;
     typedef enum{
          PHASE_CONTENT_NO_ERROR,
          PHASE_CONTENT_INJECT_X_ERROR,
          PHASE_CONTENT_NOT_STABLE_ERROR,
          PHASE_CONTENT_SINGLE_BIT_ERROR,
          PHASE_CONTENT_DOUBLE_BIT_ERROR,
          PHASE_CONTENT_USER_DEFINED_ERROR
     } phase_content_error_enum;
     typedef enum{
          TRANSFER_CONTROL_NO_ERROR,
          TRANSFER_CONTROL_PHASE_ORDER_ERROR,
          TRANSFER_CONTROL_BURST_LENGTH_ERROR,
          TRANSFER_CONTROL_LAST_FLAG_ERROR,
          TRANSFER_CONTROL_THREAD_ERROR,
          TRANSFER_CONTROL_TAG_ERROR,
          TRANSFER_CONTROL_USER_DEFINED_ERROR
     } transfer_control_error_enum;
     typedef enum{
          TRANSACTION_CONTENT_NO_ERROR,
          TRANSACTION_CONTENT_ALIGNMENT_ERROR,
          TRANSACTION_CONTENT_USER_DEFINED_ERROR
     } transaction_content_error_enum;
     typedef enum{
          NoSignal,
          MAddr,
          MCmd,
          MData,
          MDataValid,
          MRespAccept,
          SCmdAccept,
          SData,
          SDataAccept,
          SResp,
          MAddrSpace,
          MByteEn,
          MDataByteEn,
          MDataInfo,
          MReqInfo,
          SDataInfo,
          SRespInfo,
          MAtomicLength,
          MBurstLength,
          MBlockHeight,
          MBlockStride,
          MBurstPrecise,
          MBurstSeq,
          MBurstSingleReq,
          MDataLast,
          MReqLast,
          SRespLast,
          MDataRowLast,
          MReqRowLast,
          SRespRowLast,
          MDataTagID,
          MTagID,
          MTagInOrder,
          STagID,
          STagInOrder,
          MConnID,
          MDataThreadID,
          MThreadID,
          SThreadID
     } affected_signal_enum;
     static vmm_log  m_o_shared_log ;
     svt_ocp_core_configuration  m_o_cfg ;
     svt_ocp_dataflow_transaction  m_o_dataflow ;
     integer  m_n_error_driven_cycle ;
     integer  PHASE_CONTROL_ERROR_wt ;
     integer  PHASE_CONTENT_ERROR_wt ;
     integer  TRANSFER_CONTROL_ERROR_wt ;
     integer  TRANSACTION_CONTENT_ERROR_wt ;
     integer  USER_DEFINED_ERROR_wt ;
     rand error_type_enum  m_en_kind ;
     rand phase_enum  m_en_phase ;
     rand integer  m_n_phase_num ;
     rand phase_content_error_enum  m_en_phase_content_error ;
     rand transfer_control_error_enum  m_en_transfer_control_error ;
     rand transaction_content_error_enum  m_en_transaction_content_error ;
     rand affected_signal_enum  m_en_affected_signal ;
     rand integer  m_n_affected_bit ;
     rand bit [(512-1):0] m_bv_error_val ;
     rand bit [(512-1):0] m_bv_error_mask ;
     integer  m_n_log_base_2_threads ;
     integer  m_n_log_base_2_tags ;
     bit  m_b_has_request_content ;
     bit  m_b_has_datahandshake_content ;
     bit  m_b_has_response_content ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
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
     virtual task error_driven ();
endtask 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
 endclass 

class svt_ocp_dataflow_transaction_exception_list  extends svt_exception_list ;
     static vmm_log  m_o_shared_log ;
     integer  EXCEPTION_LIST_EMPTY ;
     integer  EXCEPTION_LIST_SINGLE ;
     integer  EXCEPTION_LIST_SHORT ;
     integer  EXCEPTION_LIST_EMPTY_wt ;
     integer  EXCEPTION_LIST_SINGLE_wt ;
     integer  EXCEPTION_LIST_SHORT_wt ;
     integer  EXCEPTION_LIST_LONG_wt ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
endfunction 
     virtual function allocate ();
endfunction 
     virtual function bit has_request_phase_control_error ();
endfunction 
     virtual function bit has_datahandshake_phase_control_error ();
endfunction 
     virtual function bit has_response_phase_control_error ();
endfunction 
     virtual function bit has_mreqlast_error ();
endfunction 
     virtual function bit has_mdatalast_error ();
endfunction 
     virtual function bit has_mreqrowlast_error ();
endfunction 
     virtual function bit has_mdatarowlast_error ();
endfunction 
     virtual function bit has_sresplast_error ();
endfunction 
     virtual function bit has_sresprowlast_error ();
endfunction 
     virtual function bit has_datahandshake_phase_order_error ();
endfunction 
     virtual function bit has_response_phase_order_error ();
endfunction 
     virtual function bit has_request_phase_thread_error ();
endfunction 
     virtual function bit has_datahandshake_phase_thread_error ();
endfunction 
     virtual function bit has_response_phase_thread_error ();
endfunction 
     virtual function bit has_request_phase_tag_error ();
endfunction 
     virtual function bit has_datahandshake_phase_tag_error ();
endfunction 
     virtual function bit has_response_phase_tag_error ();
endfunction 
     virtual function bit has_request_inject_x_error ();
endfunction 
     virtual function bit has_datahandshake_inject_x_error ();
endfunction 
     virtual function bit has_response_inject_x_error ();
endfunction 
     virtual function bit has_request_not_stable_error ();
endfunction 
     virtual function bit has_datahandshake_not_stable_error ();
endfunction 
     virtual function bit has_response_not_stable_error ();
endfunction 
     virtual function get_exception ();
endfunction 
     virtual function bit has_driven_exception ();
endfunction 
 endclass 

class svt_ocp_slave_transaction_exception  extends svt_ocp_dataflow_transaction_exception ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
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
 endclass 

class svt_ocp_slave_transaction_exception_list  extends svt_ocp_dataflow_transaction_exception_list ;
     static vmm_log  m_o_shared_log ;
     task new ();
endtask 
     virtual function get_slave_transaction_exception ();
endfunction 
     virtual function get_slave_transaction_factory ();
endfunction 
     virtual function string get_class_name ();
endfunction 
     virtual function allocate ();
endfunction 
 endclass 

class svt_ocp_slave_transaction  extends svt_ocp_dataflow_transaction ;
     static vmm_log  m_o_shared_log ;
     svt_ocp_slave_transaction_exception_list  m_o_exception_list ;
     integer  m_n_pre_rand_data_rand_mode ;
     task new ();
endtask 
     task pre_randomize ();
endtask 
     task post_randomize ();
endtask 
     virtual function integer class_rand_mode ();
endfunction 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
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
     virtual function string psdisplay_meta_info ();
endfunction 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
 endclass 

class svt_ocp_slave_transaction_channel  extends vmm_channel_class ;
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

class svt_ocp_sideband_transaction  extends svt_transaction ;
     typedef enum{
          RESET,
          ERROR,
          INTERRUPT,
          FLAG,
          CONTROL,
          STATUS
     } sideband_kind_enum;
     static vmm_log  m_o_shared_log ;
     svt_ocp_core_configuration  m_o_cfg ;
     svt_data_bool_enum  m_en_system_transmit ;
     svt_data_bool_enum  m_en_master_transmit ;
     bit [31:0] m_bv_start_cycle ;
     bit [31:0] m_bv_end_cycle ;
     rand svt_data_bool_enum  m_en_start_new_sequence ;
     rand sideband_kind_enum  m_en_kind ;
     rand integer  m_n_assert_cycles ;
     rand integer  m_n_expire_cycles ;
     rand integer  m_n_async_reset_delay ;
     rand integer  m_n_next_sb_delay ;
     rand bit [32-1:0] m_bv_mflag ;
     rand bit [32-1:0] m_bv_sflag ;
     rand bit [32-1:0] m_bv_control ;
     rand bit [32-1:0] m_bv_status ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
endfunction 
     virtual function string psdisplay ();
endfunction 
     virtual function string psdisplay_short ();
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
     function bit get_merror_value ();
endfunction 
     function bit get_mflag_value ();
endfunction 
     function bit get_serror_value ();
endfunction 
     function bit get_sflag_value ();
endfunction 
     function bit get_control_value ();
endfunction 
     function bit get_status_value ();
endfunction 
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
 endclass 

class svt_ocp_sideband_transaction_channel  extends vmm_channel_class ;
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

class svt_ocp_test_transaction  extends svt_transaction ;
     static vmm_log  m_o_shared_log ;
     svt_ocp_core_configuration  m_o_cfg ;
     svt_data_bool_enum  m_en_system_transmit ;
     svt_data_bool_enum  m_en_master_transmit ;
     bit [31:0] m_bv_start_cycle ;
     bit [31:0] m_bv_end_cycle ;
     rand svt_data_bool_enum  m_en_scan ;
     rand bit [8-1:0] m_bv_scanctrl ;
     rand bit [32-1:0] m_bv_scanin ;
     rand bit [32-1:0] m_bv_scanout ;
     rand svt_data_bool_enum  m_en_clock_control ;
     rand bit  m_b_testclk ;
     rand svt_data_bool_enum  m_en_debug_test ;
     rand bit  m_b_tdi ;
     rand bit  m_b_tdo ;
     rand bit  m_b_tms ;
     rand svt_data_bool_enum  m_en_debug_test_reset ;
     rand bit  m_b_trst_n ;
     task new ();
endtask 
     virtual function integer reasonable_constraint_mode ();
endfunction 
     virtual function string get_class_name ();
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
     virtual function reg get_prop_val ();
endfunction 
     virtual function reg set_prop_val ();
endfunction 
 endclass 

class svt_ocp_test_transaction_channel  extends vmm_channel_class ;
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

class svt_ocp_slave  extends svt_xactor ;
     typedef enum{
          DATAFLOW_IN_CHAN,
          DATAFLOW_OUT_CHAN,
          SIDEBAND_IN_CHAN,
          SIDEBAND_OUT_CHAN,
          TEST_IN_CHAN,
          TEST_OUT_CHAN,
          INVALID_CHAN
     } chan_id_enum;
     typedef enum{
          M_OFF=2'b00,
          M_WAIT=2'b01,
          M_DISC=2'b10,
          M_CON=2'b11
     } mstr_connection_state_enum;
     typedef enum{
          S_DISC=1'b0,
          S_CON=1'b1
     } slv_connection_state_enum;
     typedef enum{
          S_DRAINED=1'b0,
          S_LOADED=1'b1
     } slv_data_state_enum;
     svt_ocp_slave_transaction_channel  m_o_dataflow_in_chan ;
     svt_ocp_slave_transaction_channel  m_o_dataflow_out_chan ;
     svt_ocp_sideband_transaction_channel  m_o_sideband_in_chan ;
     svt_ocp_sideband_transaction_channel  m_o_sideband_out_chan ;
     svt_ocp_test_transaction_channel  m_o_test_in_chan ;
     svt_ocp_test_transaction_channel  m_o_test_out_chan ;
     svt_mem  mem [1<<4] ;
     integer  DATAFLOW_RESPONSE_FACT ;
     integer  DATAFLOW_EXCEPTION_LIST_FACT ;
     integer  DATAFLOW_EXCEPTION_FACT ;
     integer  DATAFLOW_OUT_CHAN_FACT ;
     integer  SIDEBAND_OUT_CHAN_FACT ;
     integer  TEST_OUT_CHAN_FACT ;
     integer  NOTIFY_REQUEST_ROW_FINISHED ;
     integer  NOTIFY_DATAHANDSHAKE_ROW_FINISHED ;
     integer  NOTIFY_RESPONSE_ROW_FINISHED ;
     integer  NOTIFY_RESPONSE_REQUESTED ;
     integer  NOTIFY_RESPONSE_RECEIVED ;
     integer  NOTIFY_COMMAND_ACCEPTED ;
     integer  NOTIFY_DATA_ACCEPTED ;
     integer  NOTIFY_DATAFLOW_TRANSACTION_FINISHED ;
     integer  NOTIFY_REQUEST_PHASE_BEGIN ;
     integer  NOTIFY_REQUEST_PHASE_END ;
     integer  NOTIFY_DATAHANDSHAKE_PHASE_BEGIN ;
     integer  NOTIFY_DATAHANDSHAKE_PHASE_END ;
     integer  NOTIFY_RESPONSE_PHASE_BEGIN ;
     integer  NOTIFY_RESPONSE_PHASE_END ;
     integer  NOTIFY_DATAHANDSHAKE_DETECTED ;
     integer  NOTIFY_NEW_DATAFLOW_TRANSACTION ;
     integer  NOTIFY_NEW_SIDEBAND_TRANSACTION_AVAILABLE ;
     integer  NOTIFY_AVAILABLE_SIDEBANDS_SENDING ;
     integer  NOTIFY_SIDEBAND_RESET_SENT ;
     integer  NOTIFY_SIDEBAND_ERROR_SENT ;
     integer  NOTIFY_SIDEBAND_INTERRUPT_SENT ;
     integer  NOTIFY_SIDEBAND_FLAG_SENT ;
     integer  NOTIFY_SIDEBAND_CONTROL_SENT ;
     integer  NOTIFY_SIDEBAND_STATUS_SENT ;
     integer  NOTIFY_SIDEBAND_RESET_RCVD ;
     integer  NOTIFY_SIDEBAND_ERROR_RCVD ;
     integer  NOTIFY_SIDEBAND_FLAG_RCVD ;
     integer  NOTIFY_SIDEBAND_CONTROL_RCVD ;
     integer  NOTIFY_SIDEBAND_STATUS_RCVD ;
     integer  NOTIFY_M_OFF ;
     integer  NOTIFY_M_WAIT ;
     integer  NOTIFY_M_DISC ;
     integer  NOTIFY_M_CON ;
     integer  NOTIFY_S_CON ;
     integer  NOTIFY_S_DISC ;
     integer  NOTIFY_S_DRAINED ;
     integer  NOTIFY_S_LOADED ;
     integer  NOTIFY_SIDEBAND_RESET_BUSY ;
     integer  NOTIFY_SIDEBAND_ERROR_BUSY ;
     integer  NOTIFY_SIDEBAND_INTERRUPT_BUSY ;
     integer  NOTIFY_SIDEBAND_FLAG_BUSY ;
     integer  NOTIFY_SIDEBAND_CONTROL_BUSY ;
     integer  NOTIFY_SIDEBAND_STATUS_BUSY ;
     integer  NOTIFY_NEXT_RESP_OWNER ;
     integer  NOTIFY_CMDACCEPT_ASSERTED ;
     integer  NOTIFY_DATAACCEPT_ASSERTED ;
     integer  NOTIFY_RESET_LOCKOUT ;
     integer  NOTIFY_DATA_READY_BEGIN ;
     integer  NOTIFY_DATA_READY_END ;
     svt_ocp_core_configuration  m_o_cfg ;
     svt_ocp_core_configuration  m_o_cfg_snapshot ;
     mstr_connection_state_enum  m_en_mstr_connection_state ;
     slv_connection_state_enum  m_en_slv_connection_state ;
     slv_connection_state_enum  m_en_slv_desired_connection_state ;
     slv_data_state_enum  m_en_slv_data_state ;
     bit  m_b_m_wait_on_exit_m_off ;
     bit [2:0] m_bv_last_driven_sconnect ;
     svt_ocp_slave_transaction  m_o_dataflow_resp_fact ;
     svt_ocp_slave_transaction  m_o_dataflow_out_chan_fact ;
     svt_ocp_sideband_transaction  m_o_sideband_out_chan_fact ;
     svt_ocp_test_transaction  m_o_test_out_chan_fact ;
     svt_ocp_slave_transaction_exception_list  m_o_dataflow_exception_list_fact ;
     svt_delay  m_o_delay_fact ;
     integer  m_n_new_datahandshake_thread ;
     integer  m_n_new_datahandshake_tag ;
     integer  m_n_dataflow_resp_source_count ;
     integer  m_n_sideband_source_count ;
     integer  m_n_test_source_count ;
     integer  m_n_dataflow_resp_req_sink_count ;
     integer  m_n_sideband_sink_count ;
     integer  m_n_test_sink_count ;
     svt_ocp_slave_transaction  m_ov_dataflow_transactions ;
     svt_ocp_slave_transaction  m_o_pending_req_flow_ctrl_xact ;
     svt_ocp_slave_transaction  m_o_pending_dhs_flow_ctrl_xact ;
     svt_ocp_slave_transaction  m_o_resp_owner ;
     integer  m_n_requests_outstanding ;
     integer  m_n_half_clock_period ;
     integer  SEMAPHORE_DATAFLOW_QUEUE ;
     integer  SEMAPHORE_REQUEST_PHASE ;
     integer  SEMAPHORE_DATAHANDSHAKE_PHASE ;
     integer  SEMAPHORE_RESPONSE_PHASE ;
     integer  SEMAPHORE_SIDEBAND_QUEUE ;
     integer  SEMAPHORE_EXTERNAL_RESPONDER ;
     integer  CHECK_DATAFLOW_TRANSACTION_ACTIVITY_TIMEOUT ;
     integer  CHECK_RESPONSE_ACCEPT_TIMEOUT ;
     integer  CHECK_MATCHING_TRANSACTION_FOR_DATAHANDSHAKE ;
     integer  CHECK_SIDEBAND_EXPIRATION ;
     integer  CHECK_REQ_LAST_LENGTH_MATCH ;
     integer  CHECK_DHS_LAST_LENGTH_MATCH ;
     bit [(3-1):0] m_bv_last_mcmd_val ;
     bit  m_b_last_mdatavalid_val ;
     bit [(32-1):0] m_bv_last_control_val ;
     bit [(32-1):0] m_bv_last_status_val ;
     bit  m_b_last_controlbusy_val ;
     bit [(32-1):0] m_bv_last_mflag_val ;
     svt_ocp_sideband_transaction  m_ov_sideband_tx_queue ;
     svt_ocp_sideband_transaction  m_o_next_sideband_to_queue ;
     svt_ocp_sideband_transaction  m_o_sideband_reset_tx ;
     svt_ocp_sideband_transaction  m_o_sideband_error_tx ;
     svt_ocp_sideband_transaction  m_o_sideband_interrupt_tx ;
     svt_ocp_sideband_transaction  m_o_sideband_flag_tx ;
     svt_ocp_sideband_transaction  m_o_sideband_control_tx ;
     svt_ocp_sideband_transaction  m_o_sideband_status_tx ;
     svt_watchdog  m_o_datahandshake_phase_watchdogs ;
     integer  m_n_datahandshake_phase_watchdog_ctr ;
     svt_watchdog  m_o_response_phase_watchdog ;
     integer  m_n_wd_started_msg_filter ;
     integer  m_n_wd_reset_msg_filter ;
     integer  m_n_wd_rng_msg_filter ;
     integer  m_n_wd_rng_warning_filter ;
     integer  m_n_active_reset_type ;
     integer  m_n_log_base_2_threads ;
     integer  m_n_log_base_2_tags ;
     bit  m_b_driving_reset ;
     bit  m_b_master_reset_1 ;
     bit  m_b_master_reset_2 ;
     bit  m_b_receiving_reset ;
     bit [(256-1):0] m_bv_threadbusy_exact_response_mask ;
     bit [2:0] m_bv_sresp_reg ;
     bit [32-1:0] m_bv_srespinfo_reg ;
     bit [256-1:0] m_bv_sdata_reg ;
     bit [(((8*256)/8)+64)-1:0] m_bv_sdatainfo_reg ;
     bit  m_b_default_scmdaccept ;
     bit  m_b_aged_default_scmdaccept ;
     bit  m_b_is_scmdaccept_forced ;
     bit  m_b_aged_is_scmdaccept_forced ;
     bit  m_b_scmdaccept_forced_val ;
     bit  m_b_aged_scmdaccept_forced_val ;
     bit  m_b_scmdaccept_force_pending ;
     bit  m_b_scmdaccept_reg ;
     bit  m_b_default_sdataaccept ;
     bit  m_b_aged_default_sdataaccept ;
     bit  m_b_is_sdataaccept_forced ;
     bit  m_b_aged_is_sdataaccept_forced ;
     bit  m_b_sdataaccept_forced_val ;
     bit  m_b_aged_sdataaccept_forced_val ;
     bit  m_b_sdataaccept_force_pending ;
     bit  m_b_sdataaccept_reg ;
     integer  m_n_response_thread_reg ;
     integer  m_n_req_per_thread_usage_level [256] ;
     integer  m_n_req_total_usage_level ;
     integer  m_n_dhs_per_thread_usage_level [256] ;
     integer  m_n_dhs_total_usage_level ;
     bit [(256-1):0] m_bv_sthreadbusy ;
     bit [(256-1):0] m_bv_sdatathreadbusy ;
     bit  s_wait_for_process_dataflow_t ;
     integer  mcd_id_drive_outputs_hi_z ;
     integer  mcd_id_dataflow_transaction_change ;
     integer  mcd_id_drive_control_busy ;
     integer  mcd_id_drive_sthreadbusy ;
     integer  mcd_id_drive_sdatathreadbusy ;
     integer  mcd_id_drive_scmdaccept ;
     integer  mcd_id_force_scmdaccept ;
     integer  mcd_id_release_scmdaccept ;
     integer  mcd_id_drive_sdataaccept ;
     integer  mcd_id_force_sdataaccept ;
     integer  mcd_id_release_sdataaccept ;
     integer  mcd_id_report_queued_data ;
     integer  mcd_id_get_requests_outstanding ;
     integer  mcd_id_get_datahandshakes_outstanding ;
     integer  mcd_id_flush_unstarted_xact ;
     bit [(1-1):0] mcd_log_out_SCmdAccept ;
     bit [(256-1):0] mcd_log_out_SData ;
     bit [(1-1):0] mcd_log_out_SDataAccept ;
     bit [(2-1):0] mcd_log_out_SResp ;
     bit [(320-1):0] mcd_log_out_SDataInfo ;
     bit [(32-1):0] mcd_log_out_SRespInfo ;
     bit [(1-1):0] mcd_log_out_SRespLast ;
     bit [(1-1):0] mcd_log_out_SRespRowLast ;
     bit [(10-1):0] mcd_log_out_STagID ;
     bit [(1-1):0] mcd_log_out_STagInOrder ;
     bit [(256-1):0] mcd_log_out_SDataThreadBusy ;
     bit [(256-1):0] mcd_log_out_SThreadBusy ;
     bit [(8-1):0] mcd_log_out_SThreadID ;
     bit [(3-1):0] mcd_log_out_SConnect ;
     bit [(1-1):0] mcd_log_out_SError ;
     bit [(32-1):0] mcd_log_out_SFlag ;
     bit [(1-1):0] mcd_log_out_SInterrupt ;
     bit [(1-1):0] mcd_log_out_SReset_n ;
     bit [(32-1):0] mcd_log_out_Control ;
     bit [(1-1):0] mcd_log_out_ControlBusy ;
     bit [(1-1):0] mcd_log_out_ControlWr ;
     bit [(32-1):0] mcd_log_out_Status ;
     bit [(1-1):0] mcd_log_out_StatusBusy ;
     bit [(1-1):0] mcd_log_out_StatusRd ;
     bit [(8-1):0] mcd_log_out_Scanctrl ;
     bit [(8-1):0] mcd_log_out_Scanin ;
     bit [(8-1):0] mcd_log_out_Scanout ;
     bit [(1-1):0] mcd_log_out_ClkByp ;
     bit [(1-1):0] mcd_log_out_TestClk ;
     bit [(1-1):0] mcd_log_out_TCK ;
     bit [(1-1):0] mcd_log_out_TDI ;
     bit [(1-1):0] mcd_log_out_TDO ;
     bit [(1-1):0] mcd_log_out_TMS ;
     bit [(1-1):0] mcd_log_out_TRST_N ;
     bit [(32-1):0] mcd_log_out_RequestTransaction ;
     bit [(32-1):0] mcd_log_out_RequestPhase ;
     bit [(32-1):0] mcd_log_out_DatahandshakeTransaction ;
     bit [(32-1):0] mcd_log_out_DatahandshakePhase ;
     bit [(32-1):0] mcd_log_out_ResponseTransaction ;
     bit [(32-1):0] mcd_log_out_ResponsePhase ;
     integer  mcd_cb_id_request_detected ;
     integer  mcd_cb_id_post_dataflow_request_accept ;
     integer  mcd_cb_id_datahandshake_detected ;
     integer  mcd_cb_id_post_dataflow_datahandshake_accept ;
     integer  mcd_cb_id_post_dataflow_response_accept ;
     integer  mcd_cb_id_dataflow_transaction_ended ;
     integer  mcd_cb_id_request_error_driven ;
     integer  mcd_cb_id_datahandshake_error_driven ;
     integer  mcd_cb_id_response_error_driven ;
     integer  mcd_cb_id_invalid_dataflow ;
     integer  mcd_cb_id_post_dataflow_get_mem_data ;
     integer  mcd_cb_id_post_dataflow_in_chan_get ;
     integer  mcd_cb_id_post_dataflow_response_gen ;
     integer  mcd_cb_id_dataflow_in_chan_cov ;
     integer  mcd_cb_id_post_sideband_in_chan_get ;
     integer  mcd_cb_id_sideband_in_chan_cov ;
     integer  mcd_cb_id_post_test_in_chan_get ;
     integer  mcd_cb_id_test_in_chan_cov ;
     integer  mcd_cb_id_pre_dataflow_out_chan_put ;
     integer  mcd_cb_id_dataflow_out_chan_cov ;
     integer  mcd_cb_id_pre_observe_datahandshake ;
     integer  mcd_cb_id_pre_mrespaccept_handshake ;
     integer  mcd_cb_id_sideband_sent ;
     integer  mcd_cb_id_pre_sideband_out_chan_put ;
     integer  mcd_cb_id_sideband_out_chan_cov ;
     integer  mcd_cb_id_test_sent ;
     integer  mcd_cb_id_pre_test_out_chan_put ;
     integer  mcd_cb_id_test_out_chan_cov ;
     integer  mcd_cb_id_pre_dataflow_response ;
     integer  mcd_ch_id_sideband_out_chan ;
     integer  mcd_ch_id_test_out_chan ;
     bit  mcd_sideband_out_chan_flushed ;
     bit  mcd_test_out_chan_flushed ;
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
     virtual protected task change_static_config ();
endtask 
     virtual protected task change_dynamic_config ();
endtask 
     virtual protected task get_static_config ();
endtask 
     virtual protected task get_dynamic_config ();
endtask 
     virtual protected task produce_to_output_channel_t ();
endtask 
     virtual protected task consume_from_input_channel_t ();
endtask 
     virtual task replace_factory ();
endtask 
     virtual protected function bit is_valid_cfg_type ();
endfunction 
     virtual protected function bit is_valid_xact_type ();
endfunction 
     virtual protected function bit is_valid_chan ();
endfunction 
     virtual protected function bit is_valid_fact ();
endfunction 
     virtual protected task dataflow_out_chan_cov_cb_exec ();
endtask 
     virtual protected task sideband_out_chan_cov_cb_exec ();
endtask 
     virtual protected task test_out_chan_cov_cb_exec ();
endtask 
     virtual protected task request_detected_cb_exec ();
endtask 
     virtual protected task post_dataflow_request_accept_cb_exec ();
endtask 
     virtual protected task datahandshake_detected_cb_exec ();
endtask 
     virtual protected task post_dataflow_datahandshake_accept_cb_exec ();
endtask 
     virtual protected task post_dataflow_response_accept_cb_exec ();
endtask 
     virtual protected task dataflow_transaction_ended_cb_exec ();
endtask 
     virtual protected task pre_dataflow_response_cb_exec ();
endtask 
     virtual protected task request_error_driven_cb_exec ();
endtask 
     virtual protected task datahandshake_error_driven_cb_exec ();
endtask 
     virtual protected task response_error_driven_cb_exec ();
endtask 
     virtual protected task invalid_dataflow_cb_exec ();
endtask 
     virtual protected task post_dataflow_get_mem_data_cb_exec ();
endtask 
     virtual protected task post_dataflow_in_chan_get_cb_exec ();
endtask 
     virtual protected task post_dataflow_response_gen_cb_exec ();
endtask 
     virtual protected task dataflow_in_chan_cov_cb_exec ();
endtask 
     virtual protected task post_sideband_in_chan_get_cb_exec ();
endtask 
     virtual protected task sideband_in_chan_cov_cb_exec ();
endtask 
     virtual protected task post_test_in_chan_get_cb_exec ();
endtask 
     virtual protected task test_in_chan_cov_cb_exec ();
endtask 
     virtual protected task pre_dataflow_out_chan_put_cb_exec ();
endtask 
     virtual protected task pre_observe_datahandshake_cb_exec ();
endtask 
     virtual protected task pre_mrespaccept_handshake_cb_exec ();
endtask 
     virtual protected task sideband_sent_cb_exec ();
endtask 
     virtual protected task pre_sideband_out_chan_put_cb_exec ();
endtask 
     virtual protected task test_sent_cb_exec ();
endtask 
     virtual protected task pre_test_out_chan_put_cb_exec ();
endtask 
     virtual protected task sync_port_with_xact ();
endtask 
     virtual function integer get_dataflow_resp_source_count ();
endfunction 
     virtual function integer get_dataflow_resp_req_sink_count ();
endfunction 
     virtual function integer get_sideband_source_count ();
endfunction 
     virtual function integer get_sideband_sink_count ();
endfunction 
     virtual function integer get_test_source_count ();
endfunction 
     virtual function integer get_test_sink_count ();
endfunction 
     virtual task dataflow_transaction_change ();
endtask 
     virtual task drive_outputs_hi_z ();
endtask 
     virtual task drive_control_busy ();
endtask 
     virtual task drive_sthreadbusy ();
endtask 
     virtual task drive_sdatathreadbusy ();
endtask 
     virtual task drive_scmdaccept ();
endtask 
     virtual task force_scmdaccept ();
endtask 
     virtual task release_scmdaccept ();
endtask 
     virtual task drive_sdataaccept ();
endtask 
     virtual task force_sdataaccept ();
endtask 
     virtual task release_sdataaccept ();
endtask 
     virtual function integer report_queued_data ();
endfunction 
     virtual function integer get_requests_outstanding ();
endfunction 
     virtual function integer get_datahandshakes_outstanding ();
endfunction 
     virtual task flush_unstarted_xact ();
endtask 
     local task drive_sthreadbusy_internal ();
endtask 
     protected task initialize_mem ();
endtask 
     local task drive_sdatathreadbusy_internal ();
endtask 
     local task drive_scmdaccept_internal ();
endtask 
     local task force_scmdaccept_internal ();
endtask 
     local task release_scmdaccept_internal ();
endtask 
     local task drive_sdataaccept_internal ();
endtask 
     local task force_sdataaccept_internal ();
endtask 
     local task release_sdataaccept_internal ();
endtask 
     local task mthreadbusy_exact_detect_t ();
endtask 
     local task mcmd_detect_t ();
endtask 
     local task mdatavalid_detect_t ();
endtask 
     local task do_protocol_reset ();
endtask 
     local task do_shared_reset ();
endtask 
     local task sresp_output_driver_t ();
endtask 
     local task srespinfo_output_driver_t ();
endtask 
     local task sdata_output_driver_t ();
endtask 
     local task sdatainfo_output_driver_t ();
endtask 
     local task scmdaccept_output_driver_t ();
endtask 
     local task sdataaccept_output_driver_t ();
endtask 
     local task wait_for_dhs_signal_t ();
endtask 
     local task calculate_half_clock_t ();
endtask 
     local task write_mem_data ();
endtask 
     local task get_mem_data ();
endtask 
     task connect ();
endtask 
     task disconnect ();
endtask 
     task request_m_wait ();
endtask 
     local task sconnect_output_driver_t ();
endtask 
     local task mconnect_input_sampler_t ();
endtask 
     local task ocp_disconnect_protocol_t ();
endtask 
     local function respond ();
endfunction 
     local task set_response_properties ();
endtask 
     local task process_dataflow_response_t ();
endtask 
     local task process_sideband_t ();
endtask 
     local task process_test_t ();
endtask 
     local task source_dataflow_resp_t ();
endtask 
     local task sink_dataflow_datahandshakes_t ();
endtask 
     local task receive_datahandshakes_t ();
endtask 
     local task accept_request_t ();
endtask 
     local task accept_datahandshake_t ();
endtask 
     local function integer resp_interleave_beats_to_send ();
endfunction 
     local task wait_for_resp_thread_not_busy_t ();
endtask 
     local task send_responses_t ();
endtask 
     local function bit response_phase_t ();
endfunction 
     local task source_sideband_t ();
endtask 
     local task send_sideband_t ();
endtask 
     local task deassert_sideband ();
endtask 
     local task remove_from_sb_tx_queue ();
endtask 
     local task deassert_all_non_reset_sideband ();
endtask 
     local task source_test_t ();
endtask 
     local task add_to_active ();
endtask 
     local task abort_active_dataflow_xact ();
endtask 
     local task remove_from_active ();
endtask 
     local function capture_request_phase_t ();
endfunction 
     local task sink_sideband_t ();
endtask 
     local task sink_sideband_reset_t ();
endtask 
     local task sink_sideband_error_t ();
endtask 
     local task sink_sideband_flag_t ();
endtask 
     local task sink_sideband_control_t ();
endtask 
     local task sink_sideband_status_t ();
endtask 
     local function sink_test_t ();
endfunction 
     local function bit is_valid_response ();
endfunction 
     local function bit has_external_responder ();
endfunction 
     local task initialize_output_sigs ();
endtask 
     local task default_response_phase_outputs ();
endtask 
     local function integer check_for_burst_continuation ();
endfunction 
     local task lock_resp_pipe_t ();
endtask 
     local task unlock_resp_pipe ();
endtask 
     local function integer effective_tag ();
endfunction 
     local function get_datahandshake_phase_watchdog ();
endfunction 
     local task return_datahandshake_phase_watchdog ();
endtask 
     local task filter_annoying_watchdog_messages ();
endtask 
     local task release_flow_control_force ();
endtask 
     local task apply_req_flow_control_t ();
endtask 
     local task apply_dhs_flow_control_t ();
endtask 
     local function integer get_incomplete_resp_xact_index ();
endfunction 
     local task process_resp_type_req_flow_control_costs ();
endtask 
     local function bit active_req_dhs_match ();
endfunction 
     local task assert_req_flow_control_signals ();
endtask 
     local task process_resp_type_dhs_flow_control_costs ();
endtask 
     local task assert_dhs_flow_control_signals ();
endtask 
     local task log_mcd_versions ();
endtask 
     local task log_mcd_ports ();
endtask 
     local task log_mcd_channels ();
endtask 
 endclass 

class svt_ocp_slave_callbacks  extends svt_xactor_callbacks ;
     task new ();
endtask 
     virtual task request_detected ();
endtask 
     virtual task post_dataflow_request_accept ();
endtask 
     virtual task datahandshake_detected ();
endtask 
     virtual task post_dataflow_datahandshake_accept ();
endtask 
     virtual task pre_dataflow_response ();
endtask 
     virtual task post_dataflow_response_accept ();
endtask 
     virtual task dataflow_transaction_ended ();
endtask 
     virtual task request_error_driven ();
endtask 
     virtual task datahandshake_error_driven ();
endtask 
     virtual task response_error_driven ();
endtask 
     virtual task invalid_dataflow ();
endtask 
     virtual task post_dataflow_get_mem_data ();
endtask 
     virtual task post_dataflow_in_chan_get ();
endtask 
     virtual task post_dataflow_response_gen ();
endtask 
     virtual task dataflow_in_chan_cov ();
endtask 
     virtual task post_sideband_in_chan_get ();
endtask 
     virtual task sideband_in_chan_cov ();
endtask 
     virtual task post_test_in_chan_get ();
endtask 
     virtual task test_in_chan_cov ();
endtask 
     virtual task pre_dataflow_out_chan_put ();
endtask 
     virtual task dataflow_out_chan_cov ();
endtask 
     virtual task pre_observe_datahandshake ();
endtask 
     virtual task pre_mrespaccept_handshake ();
endtask 
     virtual task sideband_sent ();
endtask 
     virtual task pre_sideband_out_chan_put ();
endtask 
     virtual task sideband_out_chan_cov ();
endtask 
     virtual task test_sent ();
endtask 
     virtual task pre_test_out_chan_put ();
endtask 
     virtual task test_out_chan_cov ();
endtask 
 endclass 

endpackage
