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

package svt_ocp_monitor;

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
typedef class svt_watchdog ;
typedef class svt_mem_word ;
typedef class svt_mem ;
typedef class svt_ocp_core_configuration ;
typedef class svt_ocp_system_configuration ;
typedef class svt_transaction ;
typedef class svt_ocp_dataflow_transaction ;
typedef class svt_ocp_dataflow_transaction_channel ;
typedef class svt_ocp_sideband_transaction ;
typedef class svt_ocp_sideband_transaction_channel ;
typedef class svt_ocp_test_transaction ;
typedef class svt_ocp_test_transaction_channel ;
typedef class svt_ocp_monitor ;
typedef class svt_ocp_monitor_callbacks ;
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

class svt_ocp_monitor  extends svt_xactor ;
     typedef enum{
          DATAFLOW_ACTIVITY_CHAN,
          SIDEBAND_ACTIVITY_CHAN,
          TEST_ACTIVITY_CHAN,
          INVALID_CHAN
     } chan_id_enum;
     typedef enum{
          DATAFLOW_TOGGLE_COV,
          SIDEBAND_TOGGLE_COV,
          TEST_TOGGLE_COV
     } optional_callback_enum;
     svt_ocp_dataflow_transaction_channel  m_o_dataflow_activity_chan ;
     svt_ocp_sideband_transaction_channel  m_o_sideband_activity_chan ;
     svt_ocp_test_transaction_channel  m_o_test_activity_chan ;
     integer  DATAFLOW_ACTIVITY_CHAN_FACT ;
     integer  SIDEBAND_ACTIVITY_CHAN_FACT ;
     integer  TEST_ACTIVITY_CHAN_FACT ;
     svt_ocp_dataflow_transaction  m_o_dataflow_activity_chan_fact ;
     svt_ocp_sideband_transaction  m_o_sideband_activity_chan_fact ;
     svt_ocp_test_transaction  m_o_test_activity_chan_fact ;
     svt_ocp_system_configuration  m_o_cfg ;
     svt_ocp_core_configuration  m_o_mstr_cfg_snapshot ;
     svt_ocp_core_configuration  m_o_slv_cfg_snapshot ;
     svt_ocp_core_configuration  m_o_effective_cfg ;
     svt_ocp_dataflow_transaction  m_ov_active_dataflow_xacts ;
     svt_ocp_dataflow_transaction  m_o_active_request_dataflow_xact ;
     svt_ocp_dataflow_transaction  m_o_active_datahandshake_dataflow_xact ;
     svt_ocp_dataflow_transaction  m_o_active_response_dataflow_xact ;
     svt_ocp_sideband_transaction  m_ov_active_sideband_xacts ;
     svt_ocp_test_transaction  m_ov_active_test_xacts ;
     integer  m_n_active_reset_type ;
     bit  m_b_active_dataflow_xacts_exist ;
     bit  m_b_active_sideband_xacts_exist ;
     bit  m_b_active_test_xacts_exist ;
     bit  m_b_stopped ;
     bit [(256-1):0] m_bv_threadbusy_pipelined_request_mask ;
     bit [(256-1):0] m_bv_threadbusy_pipelined_datahandshake_mask ;
     bit [(256-1):0] m_bv_threadbusy_pipelined_response_mask ;
     integer  m_n_dataflow_count ;
     integer  m_n_sideband_count ;
     integer  m_n_test_count ;
     integer  m_n_contiguous_request_idles ;
     integer  m_n_contiguous_datahandshake_idles ;
     integer  m_n_contiguous_response_idles ;
     bit [31:0] m_bv_end_last_request_phase ;
     bit [31:0] m_bv_end_last_datahandshake_phase ;
     bit [31:0] m_bv_end_last_response_phase ;
     bit [31:0] m_bv_start_curr_request_phase ;
     bit [31:0] m_bv_start_curr_datahandshake_phase ;
     bit [31:0] m_bv_start_curr_response_phase ;
     bit [31:0] m_bv_start_curr_reset ;
     bit [31:0] m_bvv_mthreadbusy_backpressure [256] ;
     bit [31:0] m_bvv_sdatathreadbusy_backpressure [256] ;
     bit [31:0] m_bvv_sthreadbusy_backpressure [256] ;
     integer  m_n_addr_wdth ;
     integer  m_n_addrspace_wdth ;
     integer  m_n_atomiclength_wdth ;
     integer  m_n_data_wdth ;
     integer  m_n_enable_wdth ;
     integer  m_n_burstlength_wdth ;
     integer  m_n_blockheight_wdth ;
     integer  m_n_blockstride_wdth ;
     integer  m_n_connid_wdth ;
     integer  m_n_mdatainfo_wdth ;
     integer  m_n_reqinfo_wdth ;
     integer  m_n_sdatainfo_wdth ;
     integer  m_n_respinfo_wdth ;
     integer  m_n_mflag_wdth ;
     integer  m_n_sflag_wdth ;
     integer  m_n_control_wdth ;
     integer  m_n_status_wdth ;
     integer  m_n_scanctrl_wdth ;
     integer  m_n_scanport_wdth ;
     integer  m_n_tagid_wdth ;
     integer  m_n_threadid_wdth ;
     bit  m_b_control_initiated ;
     integer  NOTIFY_DATAFLOW_TRANSACTION ;
     integer  NOTIFY_SIDEBAND_TRANSACTION ;
     integer  NOTIFY_TEST_TRANSACTION ;
     integer  NOTIFY_DATAFLOW_TRANSACTION_FINISHED ;
     integer  NOTIFY_DATAFLOW_ACTIVITY_BEGIN ;
     integer  NOTIFY_DATAFLOW_ACTIVITY_END ;
     integer  NOTIFY_REQUEST_PHASE_BEGIN ;
     integer  NOTIFY_REQUEST_PHASE_END ;
     integer  NOTIFY_DATAHANDSHAKE_PHASE_BEGIN ;
     integer  NOTIFY_DATAHANDSHAKE_PHASE_END ;
     integer  NOTIFY_RESPONSE_PHASE_BEGIN ;
     integer  NOTIFY_RESPONSE_PHASE_END ;
     integer  NOTIFY_REQUEST_ROW_FINISHED ;
     integer  NOTIFY_DATAHANDSHAKE_ROW_FINISHED ;
     integer  NOTIFY_RESPONSE_ROW_FINISHED ;
     integer  NOTIFY_SIDEBAND_RESET_MSTR_TO_SLV ;
     integer  NOTIFY_SIDEBAND_ERROR_MSTR_TO_SLV ;
     integer  NOTIFY_SIDEBAND_FLAG_MSTR_TO_SLV ;
     integer  NOTIFY_SIDEBAND_CONTROL_MSTR_TO_SLV ;
     integer  NOTIFY_SIDEBAND_STATUS_MSTR_TO_SLV ;
     integer  NOTIFY_SIDEBAND_RESET_SLV_TO_MSTR ;
     integer  NOTIFY_SIDEBAND_ERROR_SLV_TO_MSTR ;
     integer  NOTIFY_SIDEBAND_INTERRUPT_SLV_TO_MSTR ;
     integer  NOTIFY_SIDEBAND_FLAG_SLV_TO_MSTR ;
     integer  NOTIFY_SIDEBAND_CONTROL_SLV_TO_MSTR ;
     integer  NOTIFY_SIDEBAND_STATUS_SLV_TO_MSTR ;
     integer  SEMAPHORE_DATAFLOW_QUEUE ;
     integer  SEMAPHORE_SIDEBAND_QUEUE ;
     integer  SEMAPHORE_TEST_QUEUE ;
     integer  CHECK_REQUEST_ACCEPT_TIMEOUT ;
     integer  CHECK_DATAHANDSHAKE_ACCEPT_TIMEOUT ;
     integer  CHECK_RESPONSE_ACCEPT_TIMEOUT ;
     integer  CHECK_DATAFLOW_TRANSACTION_ACTIVITY_TIMEOUT ;
     integer  CHECK_DATAFLOW_BUS_ACTIVITY_TIMEOUT ;
     integer  CHECK_REQUEST_DURING_RESET ;
     integer  CHECK_DATAHANDSHAKE_DURING_RESET ;
     integer  CHECK_RESPONSE_DURING_RESET ;
     integer  CHECK_NONZERO_BURSTLENGTH ;
     integer  CHECK_NONZERO_BLOCKHEIGHT ;
     integer  CHECK_VALID_BURSTLENGTH ;
     integer  CHECK_VALID_BLOCKHEIGHT ;
     integer  CHECK_VALID_REQLAST ;
     integer  CHECK_VALID_REQROWLAST ;
     integer  CHECK_DATAHANDSHAKE_HAS_ASSOCIATED_REQUEST ;
     integer  CHECK_PHASE_ORDER_FOR_OVERLAPPING_ADDRESS_OK ;
     integer  CHECK_DATAHANDSHAKE_ACCEPT_OK ;
     integer  CHECK_DATAHANDSHAKE_REQDATA_TOGETHER_ACCEPT_OK ;
     integer  CHECK_VALID_DATALAST ;
     integer  CHECK_VALID_DATAROWLAST ;
     integer  CHECK_RESPONSE_HAS_ASSOCIATED_REQUEST ;
     integer  CHECK_RESPONSE_ACCEPT_OK ;
     integer  CHECK_VALID_RESPLAST ;
     integer  CHECK_VALID_RESPROWLAST ;
     integer  CHECK_SIGNAL_VALID_MCMD_WHEN_RESET_INACTIVE ;
     integer  CHECK_SIGNAL_VALID_MDATAVALID_WHEN_RESET_INACTIVE ;
     integer  CHECK_SIGNAL_VALID_SRESP_WHEN_RESET_INACTIVE ;
     integer  CHECK_SIGNAL_VALID_STHREADBUSY_WHEN_RESET_INACTIVE ;
     integer  CHECK_SIGNAL_VALID_MTHREADBUSY_WHEN_RESET_INACTIVE ;
     integer  CHECK_SIGNAL_VALID_SDATATHREADBUSY_WHEN_RESET_INACTIVE ;
     integer  CHECK_REQUEST_VALID ;
     integer  CHECK_DATAHANDSHAKE_VALID ;
     integer  CHECK_RESPONSE_VALID ;
     integer  CHECK_INTERRUPTED_REQUEST ;
     integer  CHECK_INTERRUPTED_DATAHANDSHAKE ;
     integer  CHECK_INTERRUPTED_RESPONSE ;
     integer  CHECK_REQUEST_EXACT_STHREADBUSY ;
     integer  CHECK_REQUEST_PIPELINED_STHREADBUSY ;
     integer  CHECK_DATAHS_EXACT_SDATATHREADBUSY ;
     integer  CHECK_DATAHS_PIPELINED_SDATATHREADBUSY ;
     integer  CHECK_RESPONSE_EXACT_MTHREADBUSY ;
     integer  CHECK_RESPONSE_PIPELINED_MTHREADBUSY ;
     svt_watchdog  m_o_request_accept_watchdog ;
     svt_watchdog  m_o_datahandshake_accept_watchdog ;
     svt_watchdog  m_o_response_accept_watchdog ;
     svt_watchdog  m_ov_dataflow_transaction_activity_watchdogs ;
     svt_ocp_dataflow_transaction  m_ov_watched_dataflow_transaction_activity [*] ;
     svt_watchdog  m_o_dataflow_bus_activity_watchdog ;
     integer  m_n_wd_started_msg_filter ;
     integer  m_n_wd_reset_msg_filter ;
     integer  m_n_wd_rng_msg_filter ;
     integer  m_n_wd_rng_warning_filter ;
     bit [(32-1):0] m_bv_last_mflag_val ;
     bit [(32-1):0] m_bv_last_sflag_val ;
     bit [(32-1):0] m_bv_last_control_val ;
     bit [(32-1):0] m_bv_last_status_val ;
     bit  m_b_df_toggle_cov_required ;
     bit  m_b_sb_toggle_cov_required ;
     bit  m_b_tst_toggle_cov_required ;
     integer  mcd_cb_id_dataflow_activity_chan_cov ;
     integer  mcd_cb_id_sideband_activity_chan_cov ;
     integer  mcd_cb_id_test_activity_chan_cov ;
     integer  mcd_cb_id_request_detected ;
     integer  mcd_cb_id_post_dataflow_request_accept ;
     integer  mcd_cb_id_datahandshake_detected ;
     integer  mcd_cb_id_post_dataflow_datahandshake_accept ;
     integer  mcd_cb_id_response_detected ;
     integer  mcd_cb_id_post_dataflow_response_accept ;
     integer  mcd_cb_id_pre_dataflow_activity_chan_put ;
     integer  mcd_cb_id_pre_sideband_activity_chan_put ;
     integer  mcd_cb_id_pre_test_activity_chan_put ;
     integer  mcd_cb_id_report_cov ;
     integer  mcd_cb_id_optional_callback_required ;
     integer  mcd_cb_id_cfg_cov ;
     integer  mcd_ch_id_dataflow_activity_chan ;
     integer  mcd_ch_id_sideband_activity_chan ;
     integer  mcd_ch_id_test_activity_chan ;
     bit  mcd_dataflow_activity_chan_flushed ;
     bit  mcd_sideband_activity_chan_flushed ;
     bit  mcd_test_activity_chan_flushed ;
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
     virtual protected task dataflow_activity_chan_cov_cb_exec ();
endtask 
     virtual protected task sideband_activity_chan_cov_cb_exec ();
endtask 
     virtual protected task test_activity_chan_cov_cb_exec ();
endtask 
     virtual protected task request_detected_cb_exec ();
endtask 
     virtual protected task post_dataflow_request_accept_cb_exec ();
endtask 
     virtual protected task datahandshake_detected_cb_exec ();
endtask 
     virtual protected task post_dataflow_datahandshake_accept_cb_exec ();
endtask 
     virtual protected task response_detected_cb_exec ();
endtask 
     virtual protected task post_dataflow_response_accept_cb_exec ();
endtask 
     virtual protected task pre_dataflow_activity_chan_put_cb_exec ();
endtask 
     virtual protected task pre_sideband_activity_chan_put_cb_exec ();
endtask 
     virtual protected task pre_test_activity_chan_put_cb_exec ();
endtask 
     virtual protected task optional_callback_required_cb_exec ();
endtask 
     virtual protected task cfg_cov_cb_exec ();
endtask 
     virtual function integer get_dataflow_count ();
endfunction 
     virtual function integer get_sideband_count ();
endfunction 
     virtual function integer get_test_count ();
endfunction 
     virtual function bit is_cov_complete ();
endfunction 
     local task filter_annoying_watchdog_messages ();
endtask 
     local function observe_dataflow_transaction_t ();
endfunction 
     local function observe_sideband_transaction_t ();
endfunction 
     local function observe_test_transaction_t ();
endfunction 
     local task do_protocol_reset ();
endtask 
     local task do_shared_reset ();
endtask 
     local function observe_transaction_t ();
endfunction 
     local function bit do_pre_chan_put ();
endfunction 
     local task do_chan_cov ();
endtask 
     local task do_chan_sneak ();
endtask 
     local task abort_active_dataflow_xact ();
endtask 
     local task abort_active_sideband_xact ();
endtask 
     local task abort_active_test_xact ();
endtask 
     local function remove_active_dataflow_xact ();
endfunction 
     local task calc_wdths ();
endtask 
     local task sample_dataflow_signals_t ();
endtask 
     local task sample_mstr_sideband_signals_t ();
endtask 
     local task sample_slv_sideband_signals_t ();
endtask 
     local task sample_test_signals_t ();
endtask 
     local task sample_signals_for_toggle_t ();
endtask 
     local task process_threadbusy ();
endtask 
     local task process_dataflow_request ();
endtask 
     local task process_dataflow_datahandshake ();
endtask 
     local task process_dataflow_response ();
endtask 
     local task track_dataflow_transaction_activity ();
endtask 
     local task start_dataflow_transaction_activity_timers ();
endtask 
     local task check_x_z_reset_inactive_t ();
endtask 
     local task check_x_z_request_valid_t ();
endtask 
     local task check_x_z_datahs_valid_t ();
endtask 
     local task check_x_z_response_valid_t ();
endtask 
     local function integer get_dataflow_transaction_activity_timer ();
endfunction 
     local function create_mon_cfg ();
endfunction 
     local task log_mcd_versions ();
endtask 
     local task log_mcd_ports ();
endtask 
     local task log_mcd_channels ();
endtask 
 endclass 

class svt_ocp_monitor_callbacks  extends svt_xactor_callbacks ;
     typedef enum{
          USE_MASTER_CFG,
          USE_SLAVE_CFG,
          USE_COMBINATION
     } toggle_cov_cfg_enum;
     task new ();
endtask 
     virtual task update_cfg ();
endtask 
     virtual task pre_dataflow_activity_chan_put ();
endtask 
     virtual task dataflow_activity_chan_cov ();
endtask 
     virtual task pre_sideband_activity_chan_put ();
endtask 
     virtual task sideband_activity_chan_cov ();
endtask 
     virtual task pre_test_activity_chan_put ();
endtask 
     virtual task test_activity_chan_cov ();
endtask 
     virtual task request_detected ();
endtask 
     virtual task post_dataflow_request_accept ();
endtask 
     virtual task datahandshake_detected ();
endtask 
     virtual task post_dataflow_datahandshake_accept ();
endtask 
     virtual task response_detected ();
endtask 
     virtual task post_dataflow_response_accept ();
endtask 
     virtual task report_cov ();
endtask 
     virtual task optional_callback_required ();
endtask 
     virtual task dataflow_toggle_cov ();
endtask 
     virtual task sideband_toggle_cov ();
endtask 
     virtual task test_toggle_cov ();
endtask 
     virtual task cfg_cov ();
endtask 
 endclass 

endpackage
