{{!All Sub sections use lower case names and variables are UPPER-CASE}}
{{#flop_inference}}
{{#header}}
VCS Version: {{VCS_VERSION}}{{BI_NEWLINE}}
{{BI_NEWLINE}}
{{BI_NEWLINE}}
RETENTION POLICY/MODULE MAPPING WHERE A POLICY IS BEING APPLIED{{BI_NEWLINE}}
{{/header}}
==================================================================={{BI_NEWLINE}}
{{#retention}}
{{#module}}
{{#process}}
{{#moduleheader}}
Retention Policy: {{RETENTION}}, Module : {{MODULE}} {{BI_NEWLINE}}
==================================================================={{BI_NEWLINE}}
{{/moduleheader}}
Inferred sequential process: module: {{MODULE}} file:{{FILE}} line: {{LINE}}{{BI_NEWLINE}}
{{#clock}}
Clock(s):{{CLOCK}}{{BI_NEWLINE}}
{{/clock}}
{{#async_ctrls}}
Async Controls:{{>TCL_LIST}}{{BI_NEWLINE}}
{{/async_ctrls}}
{{#flop}}
Retention policy:{{RETENTION}}{{BI_NEWLINE}}
Inferred FF:{{FLOP}}{{BI_NEWLINE}}
Shadow FF:{{SHADOW}}{{BI_NEWLINE}}
{{/flop}}
--------------------------------------------------------------------{{BI_NEWLINE}}
{{/process}}
{{/module}}
{{/retention}}
{{/flop_inference}}
