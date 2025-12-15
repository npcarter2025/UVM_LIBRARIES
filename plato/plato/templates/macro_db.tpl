{{#MacroLibrary}}
{{BI_NEWLINE}}library(SNPS_MACRO_DB_LIB) {
{{BI_NEWLINE}}    /* operation conditions */
{{BI_NEWLINE}}    operating_conditions(XYZ) {
{{BI_NEWLINE}}    process : 1;
{{BI_NEWLINE}}    temperature : 125;
{{BI_NEWLINE}}    voltage : 0.8;
{{BI_NEWLINE}}    tree_type : balanced_tree
{{BI_NEWLINE}}    }
{{BI_NEWLINE}}    default_operating_conditions : XYZ;
{{BI_NEWLINE}}    voltage_map(VDD, 0.8);  /* primary power */
{{BI_NEWLINE}}    voltage_map(VSS, 0.0);   /* primary ground */
{{BI_NEWLINE}}    define ("port_state", "pg_pin", "string") ;
{{BI_NEWLINE}}    define ("port_state_file", "pg_pin", "string") ;
{{>MACRO_TYPE_TPL}}
{{BI_NEWLINE}}
{{#MacroModel}}
{{BI_NEWLINE}}    cell({{NAME}}) {
{{#pg_pins}}
{{>MACRO_PG_PIN_TPL}}
{{/pg_pins}}
{{#logic_pins}}
{{>MACRO_LOGIC_PIN_TPL}}
{{/logic_pins}}
{{BI_NEWLINE}}    }
{{/MacroModel}}
{{BI_NEWLINE}}}
{{/MacroLibrary}}

{{#MacroPgPin}}
{{BI_NEWLINE}}        pg_pin({{NAME}}) {
{{#DIR_Section}}
{{BI_NEWLINE}}            direction : {{DIR}};
{{/DIR_Section}}
{{#PG_TYPE_Section}}
{{#PG_TYPE_POWER_Section}}
{{BI_NEWLINE}}            voltage_name : VDD;
{{/PG_TYPE_POWER_Section}}
{{#PG_TYPE_GROUND_Section}}
{{BI_NEWLINE}}            voltage_name : VSS;
{{/PG_TYPE_GROUND_Section}}
{{BI_NEWLINE}}            pg_type : {{PG_TYPE}};
{{/PG_TYPE_Section}}
{{#PG_PORT_STATE_FILE_Section}}
{{BI_NEWLINE}}            port_state_file : "{{PG_PORT_STATE_FILE}}";
{{/PG_PORT_STATE_FILE_Section}}
{{>PG_PORT_STATES_TPL}}
{{BI_NEWLINE}}        }
{{/MacroPgPin}}

{{#pg_port_states}}
{{BI_NEWLINE}}            port_state : "{{#MacroPortState}}{{NAME}} {{LINE_NO}} {{PS_STATE}} {{VOLT_TYPE}} {{VOLT_MIN}} {{VOLT_NOM}} {{VOLT_MAX}}{{#MacroPortState_separator}},{{/MacroPortState_separator}}{{/MacroPortState}}";
{{/pg_port_states}}

{{#MacroLogicPin}}
{{>MACRO_SCALAR_PIN_TPL}}
{{>MACRO_BUS_PIN_TPL}}
{{/MacroLogicPin}}

{{#MacroScalarPin}}
{{BI_NEWLINE}}        pin({{NAME}}) {
{{#DIR_Section}}
{{BI_NEWLINE}}            direction : {{DIR}};
{{/DIR_Section}}
{{#RelatedPowerPin_Section}}
{{BI_NEWLINE}}            related_power_pin : {{RELATED_POWER_PIN}};
{{/RelatedPowerPin_Section}}
{{#RelatedGroundPin_Section}}
{{BI_NEWLINE}}            related_ground_pin : {{RELATED_GROUND_PIN}};
{{/RelatedGroundPin_Section}}
{{BI_NEWLINE}}        }
{{/MacroScalarPin}}

{{#MacroBusPin}}
{{BI_NEWLINE}}        bus({{NAME}}) {
{{BI_NEWLINE}}            bus_type : {{BUS_TYPE}};
{{#DIR_Section}}
{{BI_NEWLINE}}            direction : {{DIR}};
{{/DIR_Section}}
{{#RelatedPowerPin_Section}}
{{BI_NEWLINE}}            related_power_pin : {{RELATED_POWER_PIN}};
{{/RelatedPowerPin_Section}}
{{#RelatedGroundPin_Section}}
{{BI_NEWLINE}}            related_ground_pin : {{RELATED_GROUND_PIN}};
{{/RelatedGroundPin_Section}}
{{#bus_bits}}
{{>MACRO_LOGIC_PIN_TPL}}
{{/bus_bits}}
{{BI_NEWLINE}}        }
{{/MacroBusPin}}

{{#MacroType}}
{{BI_NEWLINE}}    type ({{NAME}}) {
{{BI_NEWLINE}}        base_type : array;
{{BI_NEWLINE}}        data_type : bit;
{{BI_NEWLINE}}        bit_width : {{BUS_WIDTH}};
{{BI_NEWLINE}}        bit_from : {{BUS_MSB}};
{{BI_NEWLINE}}        bit_to : {{BUS_LSB}};
{{#BUS_DOWNTO_Section}}
{{BI_NEWLINE}}        downto : true;
{{/BUS_DOWNTO_Section}}
{{BI_NEWLINE}}    }
{{/MacroType}}
