{{!All Sub sections use lower case names and variables are UPPER-CASE}}

{{#hierarchical_flop_inference}}
{{#header}}
VCS Version: {{VCS_VERSION}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{BI_NEWLINE}}
{{/header}}
set sr_elements {
{{#powerdomain}}
{{#retention}}
{{#retainedflop}}
{{{BI_SPACE}}
{{FLOP_OUTPUT_PIN_NAME}}{{BI_SPACE}}
{{FLOP_BIT_RANGE}}{{BI_SPACE}}
{{FLOP_CLK}}{{BI_SPACE}}
{{FLOP_RESET}}{{BI_SPACE}}
{{RETENTION_SAVE_SIGNAL}}{{BI_SPACE}}
{{RETENTION_SAVE_SIGNAL_SENSTIVITY}}{{BI_SPACE}}
{{RETENTION_RESTORE_SIGNAL}}{{BI_SPACE}}
{{RETENTION_RESTORE_SIGNAL_SENSTIVITY}}{{BI_SPACE}}
{{PRIMARY_POWER}}{{BI_SPACE}}
{{PRIMARY_GROUND}}{{BI_SPACE}}
{{RETENTION_POWER}}{{BI_SPACE}}
{{RETENTION_GROUND}}{{BI_SPACE}}
}\
{{BI_NEWLINE}}
{{/retainedflop}}
{{/retention}}
{{/powerdomain}}
}
{{/hierarchical_flop_inference}}

{{#retention_policy_mapping}}
{{#header}}
VCS Version: {{VCS_VERSION}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{BI_NEWLINE}}
{{/header}}
{{#instance}}
{{BI_NEWLINE}}:::DB Inst : {{INSTANCE_PATH}}  Associated Policy : {{POLICY_NAME}}
{{/instance}}
{{/retention_policy_mapping}}
