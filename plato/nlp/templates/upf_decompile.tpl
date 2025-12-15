{{!All Sub sections use lower case names and variables are UPPER-CASE}}

{{#set_scope}}
set curr_scope [ set_scope {{SCOPE}} ]{{BI_NEWLINE}}
  {{>UPF}}
set_scope $curr_scope
{{BI_NEWLINE}}
{{BI_NEWLINE}}
{{/set_scope}}

{{#create_logic_port}}
create_logic_port {{NAME}} \
{{BI_NEWLINE}} -direction {{DIRECTION}}
{{BI_NEWLINE}}
{{/create_logic_port}}

{{#create_logic_net}}
create_logic_net {{NAME}}
{{BI_NEWLINE}}
{{/create_logic_net}}

{{#connect_logic_net}}
connect_logic_net {{NAME}} \{{BI_NEWLINE}}{{BI_SPACE}}
-ports {{>TCL_LIST}}
{{BI_NEWLINE}}
{{/connect_logic_net}}

{{#create_power_domain}}
create_power_domain {{NAME}}
{{#include_scope}} \{{BI_NEWLINE}} -include_scope{{/include_scope}}
{{#elements}} \{{BI_NEWLINE}} -elements {{{ELEMENTS}}}{{>TCL_LIST}}{{/elements}}
{{#exclude_elements}} \{{BI_NEWLINE}} -exclude_elements {{>TCL_LIST}}{{/exclude_elements}}
{{#simulation_only}} \{{BI_NEWLINE}} -simulation_only {{/simulation_only}}
{{BI_NEWLINE}}
{{/create_power_domain}}

{{#create_supply_net}}
create_supply_net {{NAME}}
{{#domain}} -domain {{DOMAIN}} {{/domain}}
{{#reuse}} -reuse {{/reuse}}
{{#resolve}} -resolve {{RESOLUTION}} {{/resolve}}
{{BI_NEWLINE}}
{{/create_supply_net}}

{{#create_supply_port}}
create_supply_port {{NAME}}
{{#domain}} -domain {{DOMAIN}} {{/domain}}
{{BI_SPACE}}-direction {{DIRECTION}}
{{BI_NEWLINE}}
{{/create_supply_port}}

{{#create_supply_set}}
create_supply_set {{NAME}}
{{BI_NEWLINE}}
{{/create_supply_set}}

{{#create_power_switch}}
create_power_switch {{NAME}}
{{#domain}} \{{BI_NEWLINE}} -domain {{DOMAIN}}{{/domain}}
{{#supply_set}} \{{BI_NEWLINE}} -supply_set {{SS}}{{/supply_set}}
{{#output_supply_port}} \{{BI_NEWLINE}} -output_supply_port { {{PORT}} {{NET}} }{{/output_supply_port}}
{{#input_supply_port}} \{{BI_NEWLINE}} -input_supply_port { {{PORT}} {{NET}} }{{/input_supply_port}}
{{#control_port}} \{{BI_NEWLINE}} -control_port { {{PORT}} {{NET}} }{{/control_port}}
{{#ack_port}} \{{BI_NEWLINE}} -ack_port { {{PORT}} {{NET}}{{#ack_expr}} {{{BOOL_EXPR}}}{{/ack_expr}} }{{/ack_port}}
{{#ack_delay}} \{{BI_NEWLINE}} -ack_delay { {{PORT}} {{DELAY}} }{{/ack_delay}}
{{#on_state}} \{{BI_NEWLINE}} -on_state { {{STATE}} {{INPUT_SUPPLY_PORT}} {{{BOOL_EXPR}}} }{{/on_state}}
{{#on_partial_state}} \{{BI_NEWLINE}} -on_partial_state { {{STATE}} {{INPUT_SUPPLY_PORT}} {{{BOOL_EXPR}}} }{{/on_partial_state}}
{{#off_state}} \{{BI_NEWLINE}} -off_state { {{STATE}} {{{BOOL_EXPR}}} }{{/off_state}}
{{#error_state}} \{{BI_NEWLINE}} -error_state { {{STATE}} {{{BOOL_EXPR}}} }{{/error_state}}
{{BI_NEWLINE}}
{{/create_power_switch}}

{{#set_design_attributes}}
set_design_attributes
{{#elements}} \{{BI_NEWLINE}} -elements {{>TCL_LIST}}{{/elements}}
{{#exclude_elements}} \{{BI_NEWLINE}} -exclude_elements{{>TCL_LIST}} {{/exclude_elements}}
{{#models}} \{{BI_NEWLINE}} -models {{>TCL_LIST}}{{/models}}
{{#is_macro_cell}} \{{BI_NEWLINE}} -is_macro_cell TRUE{{/is_macro_cell}}
{{#is_leaf_cell}} \{{BI_NEWLINE}} -is_leaf_cell TRUE{{/is_leaf_cell}}
{{#attribute}} \{{BI_NEWLINE}} -attribute {{NAME}} {{VALUE}}{{/attribute}}
{{#attribute21}} \{{BI_NEWLINE}} -attribute {{{NAME}} {{VALUE}}}{{/attribute21}}
{{BI_NEWLINE}}
{{/set_design_attributes}}

{{#set_port_attributes}}
set_port_attributes
{{#elements}} \{{BI_NEWLINE}} -elements {{>TCL_LIST}}{{/elements}}
{{#exclude_elements}} \{{BI_NEWLINE}} -exclude_elements{{>TCL_LIST}} {{/exclude_elements}}
{{#ports}} \{{BI_NEWLINE}} -ports {{>TCL_LIST}}{{/ports}}
{{#exclude_ports}} \{{BI_NEWLINE}} -exclude_ports {{>TCL_LIST}}{{/exclude_ports}}
{{#model}} \{{BI_NEWLINE}} -model {{MODEL}}{{/model}}
{{#applies_to}} \{{BI_NEWLINE}} -applies_to {{DIR}} {{/applies_to}}
{{#clamp_value}} \{{BI_NEWLINE}} -clamp_value {{VALUE}} {{/clamp_value}}
{{#sink_off_clamp}} \{{BI_NEWLINE}} -sink_off_clamp {{VALUE}} {{/sink_off_clamp}}
{{#source_off_clamp}} \{{BI_NEWLINE}} -source_off_clamp {{VALUE}} {{/source_off_clamp}}
{{#driver_supply}} \{{BI_NEWLINE}} -driver_supply {{NAME}} {{/driver_supply}}
{{#receiver_supply}} \{{BI_NEWLINE}} -receiver_supply {{NAME}} {{/receiver_supply}}
{{#pg_type}} \{{BI_NEWLINE}} -pg_type {{NAME}} {{/pg_type}}
{{#related_power_port}} \{{BI_NEWLINE}} -related_power_port {{NAME}} {{/related_power_port}}
{{#related_ground_port}} \{{BI_NEWLINE}} -related_ground_port {{NAME}} {{/related_ground_port}}
{{#related_bias_ports}} \{{BI_NEWLINE}} -related_bias_ports {{>TCL_LIST}}{{/related_bias_ports}}
{{#feedthrough}} \{{BI_NEWLINE}} -feedthrough{{/feedthrough}}
{{#unconnected}} \{{BI_NEWLINE}} -unconnected{{/unconnected}}
{{#unconnected}} \{{BI_NEWLINE}} -transitive TRUE{{/unconnected}}
{{#attribute}} \{{BI_NEWLINE}} -attribute {{NAME}} {{VALUE}}{{/attribute}}
{{BI_NEWLINE}}
{{/set_port_attributes}}

{{#set_related_supply_net}}
set_related_supply_net
{{#object_list}} -object_list {{>TCL_LIST}}{{/object_list}}
{{#power}} \{{BI_NEWLINE}} -power {{SUPPLY_NET}} {{/power}}
{{#ground}} \{{BI_NEWLINE}} -ground {{SUPPLY_NET}} {{/ground}}
{{BI_NEWLINE}}
{{/set_related_supply_net}}

{{#update_power_domain}}
create_power_domain {{NAME}} -update \{{BI_NEWLINE}}
{{#primary}} -supply { primary {{SUPPLY_SET_REF}} } {{/primary}}
{{#default_isolation}} -supply { default_isolation {{SUPPLY_SET_REF}} } {{/default_isolation}}
{{#default_retention}} -supply { default_retention {{SUPPLY_SET_REF}} } {{/default_retention}}
    {{#supply}} -supply { {{SUPPLY_SET_HANDLE}} {{SUPPLY_SET_REF}} }
    {{#supply_separator}} \{{BI_NEWLINE}}{{/supply_separator}}
    {{/supply}}
{{BI_NEWLINE}}
{{/update_power_domain}}

{{#set_domain_supply_net}}
set_domain_supply_net {{NAME}}
{{#primary_power_net}} -primary_power_net {{SUPPLY_NET}}{{/primary_power_net}}
{{#primary_ground_net}} -primary_ground_net {{SUPPLY_NET}}{{/primary_ground_net}}
{{BI_NEWLINE}}
{{/set_domain_supply_net}}

{{#set_isolation}}
set_isolation {{NAME}} -domain {{DOMAIN}}
{{#elements}} \{{BI_NEWLINE}} -elements {{>TCL_LIST}}{{/elements}}
{{#exclude_elements}} \{{BI_NEWLINE}} -exclude_elements {{>TCL_LIST}}{{/exclude_elements}}
{{#source}} \{{BI_NEWLINE}} -source {{SOURCE}} {{/source}}
{{#sink}} \{{BI_NEWLINE}} -sink {{SINK}} {{/sink}}
{{#diff_supply_only}} \{{BI_NEWLINE}} -diff_supply_only TRUE {{/diff_supply_only}}
{{#applies_to}} \{{BI_NEWLINE}} -applies_to {{DIR}} {{/applies_to}}
{{#applies_to_clamp}} \{{BI_NEWLINE}} -applies_to_clamp {{VALUE}} {{/applies_to_clamp}}
{{#applies_to_sink_off_clamp}} \{{BI_NEWLINE}} -applies_to_sink_off_clamp {{VALUE}} {{/applies_to_sink_off_clamp}}
{{#applies_to_source_off_clamp}} \{{BI_NEWLINE}} -applies_to_source_off_clamp {{VALUE}} {{/applies_to_source_off_clamp}}
{{#no_isolation}} \{{BI_NEWLINE}} -no_isolation {{/no_isolation}}
{{#isolation_supply_set}} \{{BI_NEWLINE}} -isolation_supply_set {{SUPPLY_SET}} {{/isolation_supply_set}}
{{#isolation_supply}} \{{BI_NEWLINE}} -isolation_supply {{SUPPLY_SET}} {{/isolation_supply}}
{{#isolation_signal}} \{{BI_NEWLINE}} -isolation_signal {{SIGNAL}} {{/isolation_signal}}
{{#isolation_sense}} \{{BI_NEWLINE}} -isolation_sense {{SENSE}} {{/isolation_sense}}
{{#location}} \{{BI_NEWLINE}} -location {{LOCATION}} {{/location}}
{{#clamp_value}} \{{BI_NEWLINE}} -clamp_value {{VALUE}} {{/clamp_value}}
{{#isolation_power_net}} \{{BI_NEWLINE}} -isolation_power_net {{NET}} {{/isolation_power_net}}
{{#isolation_ground_net}} \{{BI_NEWLINE}} -isolation_ground_net {{NET}} {{/isolation_ground_net}}
{{BI_NEWLINE}}
{{/set_isolation}}

{{#set_isolation_control}}
set_isolation_control {{NAME}} -domain {{DOMAIN}}
{{#isolation_signal}} \{{BI_NEWLINE}} -isolation_signal {{SIGNAL}} {{/isolation_signal}}
{{#isolation_sense}} \{{BI_NEWLINE}} -isolation_sense {{SENSE}} {{/isolation_sense}}
{{#location}} \{{BI_NEWLINE}} -location {{LOCATION}} {{/location}}
{{BI_NEWLINE}}
{{/set_isolation_control}}

{{#set_retention}}
set_retention {{NAME}} -domain {{DOMAIN}}
{{#elements}} \{{BI_NEWLINE}} -elements {{>TCL_LIST}}{{/elements}}
{{#exclude_elements}} \{{BI_NEWLINE}} -exclude_elements {{>TCL_LIST}}{{/exclude_elements}}
{{#no_retention}} \{{BI_NEWLINE}} -no_retention {{/no_retention}}
{{#use_retention_as_primary}} \{{BI_NEWLINE}} -use_retention_as_primary {{/use_retention_as_primary}}
{{#retention_power_net}} \{{BI_NEWLINE}} -retention_power_net {{NET}} {{/retention_power_net}}
{{#retention_ground_net}} \{{BI_NEWLINE}} -retention_ground_net {{NET}} {{/retention_ground_net}}
{{#retention_supply_set}} \{{BI_NEWLINE}} -retention_supply_set {{SUPPLY_SET}} {{/retention_supply_set}}
{{#retention_supply}} \{{BI_NEWLINE}} -retention_supply {{SUPPLY_SET}} {{/retention_supply}}
{{#save_signal}} \{{BI_NEWLINE}} -save_signal {{{SIGNAL}} {{SENSE}}}{{/save_signal}}
{{#restore_signal}} \{{BI_NEWLINE}} -restore_signal {{{SIGNAL}} {{SENSE}}}{{/restore_signal}}
{{#save_condition}} \{{BI_NEWLINE}} -save_condition {{{BOOL_EXPR}}}{{/save_condition}}
{{#restore_condition}} \{{BI_NEWLINE}} -restore_condition {{{BOOL_EXPR}}}{{/restore_condition}}
{{#retention_condition}} \{{BI_NEWLINE}} -retention_condition {{{BOOL_EXPR}}}{{/retention_condition}}
{{BI_NEWLINE}}
{{/set_retention}}

{{#set_retention_control}}
set_retention_control {{NAME}} -domain {{DOMAIN}}
{{#save_signal}} \{{BI_NEWLINE}} -save_signal {{{SIGNAL}} {{SENSE}}} {{/save_signal}}
{{#restore_signal}} \{{BI_NEWLINE}} -restore_signal {{{SIGNAL}} {{SENSE}}} {{/restore_signal}}
{{BI_NEWLINE}}
{{/set_retention_control}}

{{#set_level_shifter}}
set_level_shifter {{NAME}} -domain {{DOMAIN}}
{{#elements}} \{{BI_NEWLINE}} -elements {{>TCL_LIST}}{{/elements}}
{{#no_shift}} \{{BI_NEWLINE}} -no_shift {{/no_shift}}
{{#threshold}} \{{BI_NEWLINE}} -threshold {{THRESHOLD}} {{/threshold}}
{{#force_shift}} \{{BI_NEWLINE}} -force_shift {{/force_shift}}
{{#applies_to}} \{{BI_NEWLINE}} -applies_to {{DIR}} {{/applies_to}}
{{#rule}} \{{BI_NEWLINE}} -rule {{RULE}} {{/rule}}
{{#location}} \{{BI_NEWLINE}} -location {{LOCATION}} {{/location}}
{{#input_supply_set}} \{{BI_NEWLINE}} -input_supply_set {{SUPPLY_SET}} {{/input_supply_set}}
{{#input_supply}} \{{BI_NEWLINE}} -input_supply {{SUPPLY_SET}} {{/input_supply}}
{{#output_supply_set}} \{{BI_NEWLINE}} -output_supply_set {{SUPPLY_SET}} {{/output_supply_set}}
{{#output_supply}} \{{BI_NEWLINE}} -output_supply {{SUPPLY_SET}} {{/output_supply}}
{{#internal_supply_set}} \{{BI_NEWLINE}} -internal_supply_set {{SUPPLY_SET}} {{/internal_supply_set}}
{{BI_NEWLINE}}
{{/set_level_shifter}}

{{#update_supply_set}}
create_supply_set {{NAME}} -update
{{#function}} \{{BI_NEWLINE}} -function { {{NAME}} {{NET}} } {{/function}}
{{BI_NEWLINE}}
{{/update_supply_set}}

{{#connect_supply_set}}
connect_supply_set {{NAME}}
{{#connect}} \{{BI_NEWLINE}} -connect { {{NAME}} {{>TCL_LIST}}}{{/connect}}
{{#elements}} \{{BI_NEWLINE}} -elements {{>TCL_LIST}}{{/elements}}
{{#exclude_elements}} \{{BI_NEWLINE}} -exclude_elements {{>TCL_LIST}}{{/exclude_elements}}
{{#transitive}} \{{BI_NEWLINE}} -transitive TRUE {{/transitive}}
{{/connect_supply_set}}

{{#connect_supply_net}}
connect_supply_net {{NAME}}
{{#vct}} -vct {{VCT}} {{/vct}}
{{BI_SPACE}}\{{BI_NEWLINE}}{{BI_SPACE}}
-ports {{>TCL_LIST}}
{{BI_NEWLINE}}
{{/connect_supply_net}}

{{#associate_supply_set}}
associate_supply_set {{#supply_sets}}{{>TCL_LIST}}{{#supply_sets}}
{{BI_NEWLINE}}
{{/associate_supply_set}}

{{#add_port_state}}
add_port_state {{NAME}}
{{#state}}\{{BI_NEWLINE}} -state {{{NAME}} {{VALUE}}} {{/state}}
{{BI_NEWLINE}}
{{/add_port_state}}

{{#add_power_state}}
add_power_state {{NAME}}
{{#state}} \{{BI_NEWLINE}} -state {{NAME}} {
    {{#supply_expr}} \{{BI_NEWLINE}} -supply_expr {{{BOOL_EXPR}}}{{/supply_expr}}
    {{#logic_expr}} \{{BI_NEWLINE}} -logic_expr {{{BOOL_EXPR}}}{{/logic_expr}}
    {{#simstate}} \{{BI_NEWLINE}} -simstate {{NAME}}{{/simstate}}
    {{#illegal}} -illegal {{/illegal}}
}
{{/state}}
{{#complete}} -complete {{/complete}}
{{BI_NEWLINE}}
{{/add_power_state}}

{{#create_pst}}
create_pst {{NAME}} \{{BI_NEWLINE}}
{{BI_SPACE}}-supplies {{{BI_SPACE}}
    {{#supplies}}
    {{SUPPLY}}
    {{#supplies_separator}} {{/supplies_separator}}
    {{/supplies}} }
{{BI_NEWLINE}}
{{/create_pst}}

{{#add_pst_state}}
add_pst_state {{NAME}} -pst {{PST}} \
{{BI_NEWLINE}} -state { {{#state}}
                        {{STATE}}
                        {{#state_separator}} {{/state_separator}}
                      {{/state}} }
{{BI_NEWLINE}}
{{/add_pst_state}}

{{#describe_state_transition}}
describe_state_transition
{{/describe_state_transition}}

{{#map_isolation_cell}}
map_isolation_cell
{{/map_isolation_cell}}

{{#map_retention_cell}}
map_retention_cell
{{/map_retention_cell}}

{{#map_level_shifter_cell}}
map_level_shifter_cell
{{/map_level_shifter_cell}}

{{#map_power_switch}}
map_power_switch {{NAME}}
{{#lib_cells}} \{{BI_NEWLINE}} -lib_cells {{>TCL_LIST}} {{/lib_cells}}
{{#port_map}} \{{BI_NEWLINE}} -port_map {{>TCL_LIST}} {{/port_map}}
{{BI_NEWLINE}}
{{/map_power_switch}}

