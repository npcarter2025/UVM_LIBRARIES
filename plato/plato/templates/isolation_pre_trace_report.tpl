{{!All Sub sections use lower case names and variables are UPPER-CASE}}

{{#upf_referenced_node}}
UpfReferencedNode : {{REF_NODE}}{{BI_NEWLINE}}
{{#isolation_policy}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
IsolationPolicy   : {{POLICY}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
IsDropped         : {{DROPPED}} {{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
{{DROP_REASON}}{{BI_NEWLINE}}
{{BI_NEWLINE}}
{{/isolation_policy}}
{{/upf_referenced_node}}
