{{!All Sub sections use lower case names and variables are UPPER-CASE}}

{{#supply_source}}
SupplySource : {{SUPPLY_SOURCE}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
Id               : {{ID}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
Resolution       : {{RESOLUTION}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
Ground           : {{IS_GROUND}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
RootSupplies     :{{#root_supplies}}{{BI_SPACE}}{{ROOT_SUPPLY}}({{ROOT_SUPPLY_TYPE}}:{{ROOT_ID}}{{#rtlpg}}:{{RTLPG_NAME}}{{/rtlpg}}){{/root_supplies}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
ConnectedNets    :{{#nets}}{{BI_SPACE}}{{NET}}{{/nets}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
ConnectedPorts   :{{#ports}}{{BI_SPACE}}{{PORT}}{{/ports}}{{BI_NEWLINE}}
{{#states}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
States           :{{#state}}{{BI_SPACE}}{{STATE}}{{/state}}{{BI_NEWLINE}}
{{/states}}
{{#default_state}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
Default State    :{{BI_SPACE}}{{DEF_STATE}}{{BI_NEWLINE}}
{{/default_state}}
{{#correlated_group_id}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
Correlated Group :{{BI_SPACE}}{{CORR_ID}}{{BI_NEWLINE}}
{{/correlated_group_id}}
-----------------------------------------------------------------{{BI_NEWLINE}}
{{/supply_source}}


{{#datamodel}}
{{/datamodel}}

{{#class_count}}
{{BI_NEWLINE}}{{DATAMODEL}}::{{CLASS_NAME}}, {{NO_OF_OBJECTS}}, {{SIZE_OF_CLASS}}, {{TOTAL_SIZE}}
{{/class_count}}

