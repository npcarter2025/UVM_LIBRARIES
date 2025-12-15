typedef enum {
    InfoC,
    WarningC,
    ErrorC,
    FatalC
} lp_msg_severity_T;

typedef struct {
    string                  id_;
    lp_msg_severity_T       severity_;
    bit                     isEnabled_;
    bit                     isInternal_;
    string                  msgFormat_;
} lp_msg_table_T[];

typedef enum {
    DefaultC,
    CustomC,
    DefaultCustomC
} lp_msg_log_mode_T;

typedef struct {
    lp_msg_severity_T       severity_;
    bit                     isEnabled_;
    bit                     isInternal_;
    string                  msgFormat_;
} lp_msg_T[string];

`define true 1'b1
`define false 1'b0

`include "lp_msg_table.svh"
