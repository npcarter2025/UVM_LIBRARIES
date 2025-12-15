
{{#upf_query_data}}
namespace eval snps_upf_query {

{{#ret_id_array}}
{{BI_NEWLINE}} array set ret_id_array [ list \
{{#ret_id_entry}}
{{BI_NEWLINE}} {{ID}} ret{{ID}}_value_array \          
{{/ret_id_entry}}
{{BI_NEWLINE}} ]
{{/ret_id_array}}

{{#ret_id_data}}
{{BI_NEWLINE}} array set ret{{ID}}_value_array [ list \
{{BI_NEWLINE}} {retention_name} {{{RETNAME}}} \
{{BI_NEWLINE}} {domain} {{{FULLPDNAME}}} \
{{BI_NEWLINE}} {primary_power_net} {{{PRIMARY_POWER_NET}}} \
{{BI_NEWLINE}} {primary_ground_net} {{{PRIMARY_GROUND_NET}}} \
{{BI_NEWLINE}} {retention_power_net} {{{RETENTION_POWER_NET}}} \
{{BI_NEWLINE}} {retention_ground_net} {{{RETENTION_GROUND_NET}}} \
{{#elements}}
{{BI_NEWLINE}} {elements} {{>TCLLIST}} \
{{/elements}}
{{BI_NEWLINE}} {exclude_elements} {} \ 
{{#eff_elements}}
{{BI_NEWLINE}} {effective_elements} {{>TCLLIST}} \
{{/eff_elements}}
{{BI_NEWLINE}} {retention_supply_set} {{{RETSUPPLY}}} \
{{BI_NEWLINE}} {save_condition} {@{{FULLPDNAME}}.retention.{{RETNAME}}.save_condition} \
{{BI_NEWLINE}} {restore_condition} {@{{FULLPDNAME}}.retention.{{RETNAME}}.restore_condition} \
{{BI_NEWLINE}} {retention_condition} {@{{FULLPDNAME}}.retention.{{RETNAME}}.retention_condition} \
{{BI_NEWLINE}} {output_related_supply_set} {} \ 
{{BI_NEWLINE}} {save_signal} {{{#save_sig}}{{{SAVE_SIGNAL}}} {{{SAVE_SENSE}}}{{/save_sig}}} \
{{BI_NEWLINE}} {restore_signal} {{{#restore_sig}}{{{RESTORE_SIGNAL}}} {{{RESTORE_SENSE}}}{{/restore_sig}}} \
{{BI_NEWLINE}} {use_retention_as_primary} {} \ 
{{BI_NEWLINE}} {parameters} {} \ 
{{BI_NEWLINE}} {no_retention} {{{NO_RETENTION}}} \ 
{{BI_NEWLINE}} ]
{{/ret_id_data}}
{{BI_NEWLINE}} }
{{/upf_query_data}}

{{#upf_iso_query_data}}
namespace eval snps_upf_query {
{{#iso_id_array}}
{{BI_NEWLINE}} array set iso_id_array [ list \
{{#iso_id_entry}}
{{BI_NEWLINE}} {{ID}} iso{{ID}}_value_array \          
{{/iso_id_entry}}
{{BI_NEWLINE}} ]
{{/iso_id_array}}

{{#iso_id_data}}
{{BI_NEWLINE}} array set iso{{ID}}_value_array [ list \
{{BI_NEWLINE}} {isolation_name} {{{ISONAME}}} \
{{BI_NEWLINE}} {domain} {{{FULLPDNAME}}} \
{{BI_NEWLINE}} {primary_power_net} {{{PRIMARY_POWER_NET}}} \
{{BI_NEWLINE}} {primary_ground_net} {{{PRIMARY_GROUND_NET}}} \
{{BI_NEWLINE}} {isolation_power_net} {{{ISOLATION_POWER_NET}}} \
{{BI_NEWLINE}} {isolation_ground_net} {{{ISOLATION_GROUND_NET}}} \
{{BI_NEWLINE}} {no_isolation} {{{NO_ISOLATION}}} \
{{BI_NEWLINE}} {isolation_signal} {{{ISOLATION_SIGNAL}}} \
{{BI_NEWLINE}} {isolation_sense} {@{{FULLPDNAME}}.isolation.{{ISONAME}}.isolation_sense} \
{{#elements}}
{{BI_NEWLINE}} {elements} {{>TCLLIST}} \
{{/elements}}
{{#eff_elements}}
{{BI_NEWLINE}} {effective_elements} {{>TCLLIST}} \
{{/eff_elements}}
{{BI_NEWLINE}} {isolation_supply_set} {} \ 
{{BI_NEWLINE}} {source_off_clamp} {} \ 
{{BI_NEWLINE}} {sink_off_clamp} {} \ 
{{BI_NEWLINE}} {force_isolation} {} \ 
{{BI_NEWLINE}} {location} {{{LOCATION}}} \ 
{{BI_NEWLINE}} {clamp_value} {{{CLAMP_VALUE}}} \ 
{{BI_NEWLINE}} ]
{{/iso_id_data}}

{{BI_NEWLINE}} }
{{/upf_iso_query_data}}

{{#LIST}}
{{{#list_member}}{{>LISTELEMENT}} {{/list_member}}}
{{/LIST}}

{{#SCALAR}}
{{{ELEMENT}}}
{{/SCALAR}}

