`include "lp_msg_defines.svh"
`include "lp_msg_controller.sv"

class lp_msg_intf;

    local static lp_msg_intf intf;
    local lp_msg_control lp_msg_controller;
    local function new();
    endfunction

    extern static function lp_msg_intf get_lp_msg_intf();
    extern local function lp_msg_severity_T get_severity(input string sev);
    extern function void set_lp_msg_severity(input string msgIds, input string sev);
    extern function void set_lp_msg_onoff(input string msgIds, input string value);
    extern function void set_lp_msg_log_severity(input string sev);
    extern function void lp_msg_register(input string msgId, input string severity, input string onOff, input string msgText);
    extern function void lp_msg_print(input string msgId, input string text);
    extern function string lp_msg_get_format(input string msgId);
    extern function bit lp_msg_is_enabled(input string msgId);

endclass : lp_msg_intf
