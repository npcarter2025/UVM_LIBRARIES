{{!All Sub sections use lower case names and variables are UPPER-CASE}}

{{!isolation_unassociated_nodes report}}
######## isolation unassociated nodes report ###########
{{BI_NEWLINE}}
{{#isolation_unassociated_nodes_report}}
{{#unassociated_iso_port}}
set ISO_SIGNET_PORT({{PORT_COUNTER}}) { {{PORT_NAME}} 
{{#reject_reason}}
{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}} -policy {{POLICY_NAME}} -domain {{DOMAIN_NAME}} -reject_reason "{{REJECTIONREASON}}"
{{/reject_reason}}
{{#lower_boundary_reject_reason}}
{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}} -policy {{POLICY_NAME}} -domain {{DOMAIN_NAME}} -boundary lower -reject_reason "{{REJECTIONREASON}}"
{{/lower_boundary_reject_reason}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}} }
{{/unassociated_iso_port}}
{{BI_NEWLINE}}
{{/isolation_unassociated_nodes_report}}
{{BI_NEWLINE}}
{{BI_NEWLINE}}
######## repeater unassociated nodes report ###########
{{BI_NEWLINE}}
{{#repeater_unassociated_nodes_report}}
{{#unassociated_rptr_port}}
set RPTR_SIGNET_PORT({{PORT_COUNTER}}) { {{PORT_NAME}} 
{{#reject_reason}}
{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}} -policy {{POLICY_NAME}} -domain {{DOMAIN_NAME}} -reject_reason "{{REJECTIONREASON}}"
{{/reject_reason}}
{{#lower_boundary_reject_reason}}
{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}} -policy {{POLICY_NAME}} -domain {{DOMAIN_NAME}} -boundary lower -reject_reason "{{REJECTIONREASON}}"
{{/lower_boundary_reject_reason}}
{{BI_SPACE}}{{BI_SPACE}} }
{{/unassociated_rptr_port}}
{{BI_NEWLINE}}
{{/repeater_unassociated_nodes_report}}
