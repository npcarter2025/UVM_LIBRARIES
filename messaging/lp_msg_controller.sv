class lp_msg_control;

    static lp_msg_T                 messages_;
    static lp_msg_severity_T        log_severity_;
    static lp_msg_log_mode_T        log_mode_;
    static string                   log_file_;
    static integer                  log_file_fd_;

    function new();
        log_severity_ = InfoC;
        log_mode_ = DefaultC;
        log_file_ = "vcs_lpmsg.log";
        register_messages(lp_msg_table);
        set_log_file_fd();
    endfunction

    function void register_messages(lp_msg_table_T msg_table);
        foreach(msg_table[i]) begin
            if (!messages_.exists(msg_table[i].id_)) begin
                messages_[msg_table[i].id_].severity_ = msg_table[i].severity_;
                messages_[msg_table[i].id_].isEnabled_ = msg_table[i].isEnabled_;
                messages_[msg_table[i].id_].isInternal_ = msg_table[i].isInternal_;
                messages_[msg_table[i].id_].msgFormat_ = msg_table[i].msgFormat_;
            end
            else begin
                //TODO: Already Exists msg
            end
        end
    endfunction

    function void set_log_file_fd;
        integer fd = 0;

        if (log_mode_ == DefaultC) begin
            log_file_fd_ = (fd | 1);
        end
        else if (log_mode_ == CustomC) begin
            fd = $fopen(log_file_);
            log_file_fd_ = fd;
        end
        else if (log_mode_ == DefaultCustomC) begin
            fd = $fopen(log_file_);
            log_file_fd_ = (fd | 1);
        end
    endfunction

    function void set_log_severity(lp_msg_severity_T severity);
        log_severity_ = severity;
        case (log_severity_)
            WarningC: begin
                foreach(messages_[i]) begin
                    if(messages_[i].severity_ == InfoC)
                        messages_[i].isEnabled_ = 1'b0;
                end
            end
            ErrorC: begin
                foreach(messages_[i]) begin
                    if((messages_[i].severity_ == InfoC) || (messages_[i].severity_ == WarningC))
                        messages_[i].isEnabled_ = 1'b0;
                end
            end
            FatalC: begin
                foreach(messages_[i]) begin
                    if(messages_[i].severity_ != FatalC)
                        messages_[i].isEnabled_ = 1'b0;
                end
            end
        endcase
    endfunction

    function void set_severity(string msgId, lp_msg_severity_T severity);
        if (messages_.exists(msgId)) begin
            messages_[msgId].severity_ = severity;
            //TODO: sev change msg
        end
        else begin
            //TODO: invalid id msg
        end
    endfunction

    function void set_enabled(string msgId, bit enabled);
        if (messages_.exists(msgId)) begin
            messages_[msgId].isEnabled_ = enabled;
            //TODO: sev change msg
        end
        else begin
            //TODO: invalid id msg
        end
    endfunction

    function void set_log_mode(lp_msg_log_mode_T logMode);
        log_mode_ = logMode;
    endfunction

    function void set_log_file(string logFile);
        log_file_ = logFile;
    endfunction

    function string get_severity_string(lp_msg_severity_T sev);
        case (sev)
            InfoC: begin
                return "INFO";
            end
            WarningC: begin
                return "WARNING";
            end
            ErrorC: begin
                return "ERROR";
            end
            FatalC: begin
                return "FATAL";
            end
        endcase
    endfunction

    task lp_msg_report(string msgId, string msg);
        if (messages_.exists(msgId)) begin
            $fdisplay(log_file_fd_, "[%0t] [%s] [%s] %s\n", $time, get_severity_string(messages_[msgId].severity_), msgId, msg); 
        end
        else begin
            //TODO: bad argument error.
        end
    endtask

endclass
