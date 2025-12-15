static function lp_msg_intf lp_msg_intf::get_lp_msg_intf();
    if (intf == null) begin
        intf = new();
        intf.lp_msg_controller = new();
    end
    return intf;
endfunction

function lp_msg_severity_T lp_msg_intf::get_severity(input string sev);
    lp_msg_severity_T severity = InfoC;
    if (sev == "INFO") begin
        severity = InfoC;
    end
    else if (sev == "WARNING") begin
        severity = WarningC;
    end
    else if (sev == "ERROR") begin
        severity = ErrorC;
    end
    else if (sev == "FATAL") begin
        severity = FatalC;
    end
    else begin
        //TODO: bad argument error.
    end
    return severity;
endfunction

function void lp_msg_intf::set_lp_msg_severity(input string msgIds, input string sev);
    lp_msg_severity_T severity = get_severity(sev);
    string msg = "";
    for (int i=0; i < msgIds.len(); i++) begin
        if ((msgIds[i] != " ")) begin
            msg = {msgIds, msgIds[i]};
        end
        else begin
            if (!(msg == "")) begin
                lp_msg_controller.set_severity(msg, severity);
            end
        end
    end
    if (!(msg == "")) begin
        lp_msg_controller.set_severity(msg, severity);
    end
endfunction

function void lp_msg_intf::set_lp_msg_onoff(input string msgIds, input string value);
    bit enabled = 1'b1;
    string msg = "";
    if (value == "ON") begin
        enabled = 1'b1;
    end
    else if (value == "OFF") begin
        enabled = 1'b0;
    end
    else begin
        //TODO: bad argument error.
        return;
    end
    for (int i=0; i < msgIds.len() - 1; i++) begin
        if ((msgIds[i] != " ")) begin
            msg = {msgIds, msgIds[i]};
        end
        else begin
            if (!(msg == "")) begin
                lp_msg_controller.set_enabled(msg, enabled);
            end
        end
    end
    if (!(msg == "")) begin
        lp_msg_controller.set_enabled(msg, enabled);
    end
endfunction

function void lp_msg_intf::set_lp_msg_log_severity(input string sev);
    lp_msg_severity_T severity = get_severity(sev);
    lp_msg_controller.set_log_severity(severity);
endfunction

function void lp_msg_intf::lp_msg_register(input string msgId, input string severity, input string onOff, input string msgText);
endfunction

function void lp_msg_intf::lp_msg_print(input string msgId, input string text);
    lp_msg_controller.lp_msg_report(msgId, text);
endfunction

function string lp_msg_intf::lp_msg_get_format(input string msgId);
    if (lp_msg_controller.messages_.exists(msgId)) begin
        lp_msg_get_format = lp_msg_controller.messages_[msgId].msgFormat_;
    end
    else begin
        //TODO: bad argument error.
    end
endfunction

function bit lp_msg_intf::lp_msg_is_enabled(input string msgId);
    if (lp_msg_controller.messages_.exists(msgId)) begin
        return lp_msg_controller.messages_[msgId].isEnabled_;
    end
    else begin
        //TODO: bad argument error.
        return 1'b0;
    end
endfunction

