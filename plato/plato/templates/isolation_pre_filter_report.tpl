{{!All Sub sections use lower case names and variables are UPPER-CASE}}

{{#power_domain}}
PowerDomain  : {{POWER_DOMAIN}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
IsolationPolicy       : {{POLICY}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
PortBasedElements     : {{#port_based_node}}{{BI_SPACE}}{{PORT_BASED_NODE}}{{BI_SPACE}}
{{/port_based_node}}
{{BI_NEWLINE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
InstanceBasedElements : {{#instance_based_node}}{{BI_SPACE}}{{INSTANCE_BASED_NODE}}{{BI_SPACE}}
{{/instance_based_node}}
{{BI_NEWLINE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
DomainBasedElements   : {{#domain_based_node}}{{BI_SPACE}}{{DOMAIN_BASED_NODE}}{{BI_SPACE}}
{{/domain_based_node}}
{{BI_NEWLINE}}
{{/power_domain}}
{{BI_NEWLINE}}
