/* SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work
 * of Synopsys, Inc., and is fully protected under copyright and trade
 * secret laws. You may not view, use, disclose, copy, or distribute
 * this file or any information contained herein except pursuant to a
 * valid written license from Synopsys.
*/

/*
------ !!!!!!!!    IMPORTANT , READ FIRST    !!!!!!!! ------

This is not an SQL script, it's a collection of SQL sub-scripts.
The FDB update is performed version per version, with a bash script calling every required update step.

Delimiters are used to extract relevant parts of the file to create SQL scripts.
Sections (sub-scripts) are delimited by "-- BEGIN / END " patterns.
There are the following sections:
- a COMMON section that is extracted and prepends any sub-script
- BEGIN oldVersion ... sections, one per FDB version that's to be updated to the next version
- BEGIN NO MATCH section: extracted if the proper oldVersion section was not defined

*/


-- BEGIN COMMON PART

\set ON_ERROR_STOP on
-- Set a variable with global scope so that it can be used inside DO statements
SET vars.oldVersion to :'oldVersion'; -- To have a scope, '.' is necessary with the name

-- END COMMON PART


-- BEGIN oldVersion = 1
    -- Delete promoted_statuses table and all its usages
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 2',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    DROP TRIGGER IF EXISTS delete_promoted_statuses on promoted_statuses_view;
    DROP FUNCTION IF EXISTS delete_from_promoted_statuses_view();
    DROP VIEW IF EXISTS all_promoted_statuses_view;
    DROP VIEW IF EXISTS exclusive_collapsed_statuses;
    DROP VIEW IF EXISTS collapsed_statuses;
    DROP VIEW IF EXISTS promoted_statuses_view;
    DROP TABLE IF EXISTS promoted_statuses;
    UPDATE fdb_settings SET value = '2' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 1

-- BEGIN oldVersion = 2
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 3',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    CREATE TABLE fc_to_ci_relation (
        fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
        cycle_info_id INTEGER NOT NULL REFERENCES cycle_infos
    );
    ALTER TABLE IF EXISTS cycle_infos DROP CONSTRAINT IF EXISTS cycle_infos_fc_guid_name_key;
    ALTER TABLE IF EXISTS cycle_infos DROP COLUMN IF EXISTS fc_guid;
    ALTER TABLE IF EXISTS fault_campaigns ADD COLUMN IF NOT EXISTS creation_tool fusa_tool NOT NULL DEFAULT 'FCC';
    ALTER TABLE IF EXISTS fault_campaigns ALTER COLUMN creation_tool DROP DEFAULT;
    UPDATE fdb_settings SET value = '3' WHERE key = 'version';
    COMMIT;
    -- ALTER TYPE can not be inside a transaction !!!!!
    ALTER TYPE fusa_tool ADD VALUE 'USER_CREATED_RESULT';
    ALTER TYPE fusa_tool ADD VALUE 'VC_FSM';
-- END oldVersion = 2

-- BEGIN oldVersion = 3
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 4',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    ALTER TABLE IF EXISTS fault_statuses ADD COLUMN IF NOT EXISTS fault_status_id SERIAL NOT NULL;
    ALTER TABLE IF EXISTS fault_status_groups ADD COLUMN IF NOT EXISTS fault_status_group_id SERIAL NOT NULL;
    ALTER TABLE IF EXISTS fault_status_group_members ADD COLUMN IF NOT EXISTS fault_status_group_member_id SERIAL NOT NULL;
    ALTER TABLE IF EXISTS selected_statuses ADD COLUMN IF NOT EXISTS selected_status_id SERIAL NOT NULL;
    ALTER TABLE IF EXISTS promotion_table ADD COLUMN IF NOT EXISTS promotion_table_id SERIAL NOT NULL;
    ALTER TABLE IF EXISTS coverage_equations ADD COLUMN IF NOT EXISTS coverage_equation_id SERIAL NOT NULL;
    ALTER TABLE IF EXISTS fault_campaigns ADD COLUMN IF NOT EXISTS num_potential_faults BIGINT;
    ALTER TABLE IF EXISTS fc_to_fm_relation ADD COLUMN IF NOT EXISTS num_potential_faults BIGINT;
    ALTER TABLE IF EXISTS design_locations DROP COLUMN IF EXISTS instance_path;
    -- hierarchically build up hierarchy paths: 
    CREATE VIEW hierarchy_nodes_view AS
    WITH RECURSIVE path_rec AS (
    SELECT design_node_id, hierarchy_item_id, parent_id,
            instance_name AS hierarchy_path
        FROM design_nodes NATURAL JOIN hierarchy_items
        WHERE parent_id IS NULL
    UNION
        SELECT
        n.design_node_id, n.hierarchy_item_id, n.parent_id,
        t.hierarchy_path || '.' || n.instance_name AS hierarchy_path
    FROM
    (design_nodes NATURAL JOIN hierarchy_items) AS n
    INNER JOIN path_rec t ON t.design_node_id = n.parent_id
    ) SELECT * FROM path_rec;
    -- define instance path as concatenation of hierarchy path and object name:
    CREATE VIEW design_locations_view AS
    SELECT
        design_location_id,
        object_name,
        design_node_id,
        dut_node_id,
        hierarchy_path || '.' || object_name AS "instance_path",
        source_file_path_id,
        line_number
        FROM design_locations JOIN hierarchy_nodes_view USING (design_node_id)
    ORDER BY design_location_id;
    UPDATE fdb_settings SET value = '4' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 3

-- BEGIN oldVersion = 4
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 5',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    -- alter the VIEW: delete and re-create
    DROP VIEW IF EXISTS fault_campaigns_view;
    CREATE VIEW fault_campaigns_view AS
        SELECT name_id, name, version, fc_guid
            FROM fault_campaigns FULL OUTER JOIN fault_campaign_names
            USING (name_id)
            ORDER BY name, version;
    UPDATE fdb_settings SET value = '5' WHERE key = 'version';
    COMMIT;
    -- ALTER TYPE can not be inside a transaction !!!!!
    ALTER TYPE fault_type ADD VALUE 'MULTIPOINT';
-- END oldVersion = 4


-- BEGIN oldVersion = 5
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 6',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    ALTER TABLE IF EXISTS fault_campaigns ADD COLUMN IF NOT EXISTS dut_design_location_id INTEGER REFERENCES design_locations (design_location_id);
    CREATE TABLE IF NOT EXISTS dynamic_testabilities (
       tc_guid BIGINT NOT NULL REFERENCES test_cases ON DELETE CASCADE,
       creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW()),
       PRIMARY KEY (tc_guid)
    );
    CREATE TABLE IF NOT EXISTS testability_to_strobe_relation (
       tc_guid BIGINT NOT NULL REFERENCES dynamic_testabilities ON DELETE CASCADE,
       design_location_id INTEGER NOT NULL REFERENCES design_locations,
       PRIMARY KEY (tc_guid, design_location_id)
    );
    
    -- merge between old updates from 5 and the missed 6
    
    DROP TABLE guid_attributes; -- never used so far
    CREATE TABLE IF NOT EXISTS guid_attributes (
        ref_guid BIGINT NOT NULL, 
        attr_key TEXT NOT NULL,
        attr_value TEXT,
        PRIMARY KEY (ref_guid, attr_key));
    -- modify sorting
    CREATE OR REPLACE VIEW fault_campaigns_view AS
        SELECT name_id, name, version, fc_guid
        FROM fault_campaigns FULL OUTER JOIN fault_campaign_names
        USING (name_id)
        ORDER BY name, version DESC;
    -- modify sorting
    CREATE OR REPLACE VIEW failure_modes_view AS
        SELECT fm_guid, name_id, name, version
        FROM failure_modes FULL OUTER JOIN failure_mode_names
        USING (name_id)
        ORDER BY name, version DESC;
    -- modify sorting
    CREATE OR REPLACE VIEW safety_mechanisms_view AS
        SELECT sm_guid, name_id, name, version
        FROM safety_mechanisms FULL OUTER JOIN safety_mechanism_names
        USING (name_id)
        ORDER BY name, version DESC;
    ALTER TABLE IF EXISTS test_cases RENAME COLUMN execution_command TO command;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS description TEXT;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS arguments TEXT;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS prescript TEXT;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS postscript TEXT;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS host_group TEXT;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS max_faults_per_task BIGINT;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS cpu_time_timeout BIGINT;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS wall_clock_timeout BIGINT;
    UPDATE fdb_settings SET value = '6' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 5


-- BEGIN oldVersion = 6
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 7',  current_setting('vars.oldVersion');
    END $$;

    BEGIN;
    CREATE SEQUENCE IF NOT EXISTS fault_guid_seq  MINVALUE          4294967296 MAXVALUE 2305843009213693951 ;-- 0000 0001 0000 0000 : 1FFF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS fc_guid_seq     MINVALUE 4755801206503243776 MAXVALUE 4827858800541171711 ;-- 4200 0000 0000 0000 : 42FF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS fm_guid_seq     MINVALUE 4827858800541171712 MAXVALUE 4899916394579099647 ;-- 4300 0000 0000 0000 : 43FF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS sm_guid_seq     MINVALUE 4899916394579099648 MAXVALUE 4971973988617027583 ;-- 4400 0000 0000 0000 : 44FF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS op_guid_seq     MINVALUE 4971973988617027584 MAXVALUE 5044031582654955519 ;-- 4500 0000 0000 0000 : 45FF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS dp_guid_seq     MINVALUE 5044031582654955520 MAXVALUE 5116089176692883455 ;-- 4600 0000 0000 0000 : 46FF FFFF FFFF FFFF
    ALTER  SEQUENCE test_cases_seq                MINVALUE 5116089176692883456 MAXVALUE 5188146770730811391 ;-- 4700 0000 0000 0000 : 47FF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS hs_guid_seq     MINVALUE 5188146770730811392 MAXVALUE 5260204364768739327 ;-- 4800 0000 0000 0000 : 48FF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS hi_guid_seq     MINVALUE 5260204364768739328 MAXVALUE 5332261958806667263 ;-- 4900 0000 0000 0000 : 49FF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS hf_guid_seq     MINVALUE 5332261958806667264 MAXVALUE 5404319552844595199 ;-- 4A00 0000 0000 0000 : 4AFF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS dt_guid_seq     MINVALUE 5404319552844595200 MAXVALUE 5764607523034234879 ;-- 4B00 0000 0000 0000 : 4FFF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS task_guid_seq   MINVALUE 5764607523034234880 MAXVALUE 6917529027641081855 ;-- 5000 0000 0000 0000 : 5FFF FFFF FFFF FFFF
    COMMIT;

    SELECT setval('fault_guid_seq', (SELECT current_counter_value FROM guid_counters WHERE object_type = 'FaultDefinitionT'));
    SELECT setval('fc_guid_seq', (SELECT current_counter_value FROM guid_counters WHERE object_type = 'FaultCampaignT'));
    SELECT setval('fm_guid_seq', (SELECT current_counter_value FROM guid_counters WHERE object_type = 'FailureModeT'));
    SELECT setval('sm_guid_seq', (SELECT current_counter_value FROM guid_counters WHERE object_type = 'SafetyMechanismT'));
    SELECT setval('op_guid_seq', (SELECT current_counter_value FROM guid_counters WHERE object_type = 'ObservationPointT'));
    SELECT setval('dp_guid_seq', (SELECT current_counter_value FROM guid_counters WHERE object_type = 'DetectionPointT'));

    BEGIN;
    DROP TABLE IF EXISTS guid_counters;
    DROP TYPE IF EXISTS versioned_object_type;
    DROP TABLE IF EXISTS testability_to_strobe_relation;
    DROP TABLE IF EXISTS dynamic_testabilities;
    CREATE TABLE IF NOT EXISTS dynamic_testabilities (
        dt_guid BIGINT NOT NULL PRIMARY KEY DEFAULT nextval('dt_guid_seq'),
        tc_guid BIGINT NOT NULL REFERENCES test_cases ON DELETE CASCADE,
        creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW()),
        UNIQUE (tc_guid)
    );
    CREATE TABLE IF NOT EXISTS testability_to_strobe_relation (
        tc_guid BIGINT NOT NULL REFERENCES dynamic_testabilities (tc_guid) ON DELETE CASCADE,
        design_location_id INTEGER NOT NULL REFERENCES design_locations,
        PRIMARY KEY (tc_guid, design_location_id)
    );
    UPDATE fdb_settings SET value = '7' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 6


-- BEGIN oldVersion = 7
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 8',  current_setting('vars.oldVersion');
    END $$;

    BEGIN;
    ALTER TABLE IF EXISTS test_results ALTER COLUMN tc_guid SET NOT NULL;
    CREATE TYPE task_state AS ENUM (
        'NEW',
        'ACTIVE',
        'SUCCESS',
        'DELAYED',
        'CANCELED',
        'TIMEOUT',
        'MEMOUT',
        'FAILED'
    );
    CREATE TABLE IF NOT EXISTS tasks (
        task_guid BIGINT NOT NULL PRIMARY KEY DEFAULT nextval('task_guid_seq'),
        fc_guid BIGINT REFERENCES fault_campaigns, 
        tc_guid BIGINT REFERENCES test_cases,
        state task_state NOT NULL DEFAULT ('NEW'),
        command TEXT,
        prescript TEXT,
        postscript TEXT,
        work_dir TEXT, -- absolute path
        log_file TEXT, -- relative to work_dir or absolute
        creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW())
    );
    CREATE TABLE IF NOT EXISTS task_to_fm_relation (
        task_guid BIGINT NOT NULL REFERENCES tasks (task_guid) ON DELETE CASCADE,
        fm_guid BIGINT NOT NULL REFERENCES failure_modes (fm_guid),
        UNIQUE(task_guid, fm_guid)
    );
    CREATE TABLE IF NOT EXISTS task_faults (
        task_guid BIGINT NOT NULL REFERENCES tasks (task_guid) ON DELETE CASCADE,
        -- no references to FC faults
        fid BIGINT NOT NULL CHECK (fid > 0),
        UNIQUE(task_guid, fid)
    );
    CREATE TABLE IF NOT EXISTS task_fault_ranges (
        task_guid BIGINT NOT NULL REFERENCES tasks (task_guid) ON DELETE CASCADE,
        -- no references to FC faults
        first_fid BIGINT NOT NULL CHECK (first_fid > 0),
        last_fid BIGINT NOT NULL CHECK (last_fid > 0),
        CHECK (first_fid <= last_fid),
        UNIQUE(task_guid, first_fid, last_fid)
    );
    UPDATE fdb_settings SET value = '8' WHERE key = 'version';
    COMMIT;
    -- ALTER TYPE can not be inside a transaction !!!!!
    ALTER TYPE fusa_tool ADD VALUE 'ACSIM';
-- END oldVersion = 7

-- BEGIN oldVersion = 8
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 9',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    DROP TABLE IF EXISTS guid_attributes; -- never used so far
    CREATE TABLE IF NOT EXISTS guid_attributes (
        ref_guid BIGINT NOT NULL, 
        attr_key TEXT NOT NULL,
        attr_value TEXT);
    CREATE UNIQUE INDEX IF NOT EXISTS task_attr_index ON guid_attributes (ref_guid, attr_key) WHERE ref_guid >= 5764607523034234880 AND ref_guid <= 6917529027641081855; 
    CREATE OR REPLACE RULE delete_task_attr AS ON DELETE TO tasks DO
        DELETE FROM guid_attributes WHERE ref_guid = OLD.task_guid;
    UPDATE fdb_settings SET value = '9' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 8


-- BEGIN oldVersion = 9
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 10',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    CREATE UNIQUE INDEX IF NOT EXISTS test_case_attr_index ON guid_attributes (ref_guid, attr_key) WHERE ref_guid >= 5116089176692883456 AND ref_guid <= 5188146770730811391; 
    CREATE OR REPLACE RULE delete_test_case_attr AS ON DELETE TO test_cases DO
        DELETE FROM guid_attributes WHERE ref_guid = OLD.tc_guid;
    UPDATE fdb_settings SET value = '10' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 9


-- BEGIN oldVersion = 10
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 11',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    ALTER TABLE IF EXISTS failure_modes ADD COLUMN IF NOT EXISTS fc_guid BIGINT REFERENCES fault_campaigns ON DELETE CASCADE;
    ALTER TABLE IF EXISTS safety_mechanisms ADD COLUMN IF NOT EXISTS fm_guid BIGINT REFERENCES failure_modes (fm_guid) ON DELETE CASCADE;
    ALTER TABLE IF EXISTS test_cases ADD COLUMN IF NOT EXISTS dut_path TEXT;
    ALTER TABLE IF EXISTS fault_campaigns ADD COLUMN IF NOT EXISTS daidir TEXT;
    CREATE TABLE IF NOT EXISTS fault_campaign_sff_files (
        fc_guid BIGINT NOT NULL PRIMARY KEY REFERENCES fault_campaigns ON DELETE CASCADE,
        sff_file TEXT);
    UPDATE fdb_settings SET value = '11' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 10


-- BEGIN oldVersion = 11
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 12',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    ALTER SEQUENCE IF EXISTS fault_guid_seq  MAXVALUE 1152921504606846975 ;-- 0000 0001 0000 0000 : 0FFF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS tr_guid_seq  MINVALUE 1152921504606846976 MAXVALUE 2305843009213693951 ;-- 1000 0000 0000 0000 : 1FFF FFFF FFFF FFFF
    CREATE SEQUENCE IF NOT EXISTS event_guid_seq  MINVALUE 2305843009213693952 MAXVALUE 3458764513820540927 ;-- 2000 0000 0000 0000 : 2FFF FFFF FFFF FFFF
    CREATE TYPE guid_object_types AS ENUM(
        'MultipointFaultDefinition',
        'StuckFaultDefinition',
        'TransientFaultDefinition',
        'TransitionFaultDefinition',
        'BridgeFaultDefinition',
        'FaultCampaign',
        'FailureMode',
        'SafetyMechanism',
        'ObservationPoint',
        'DetectionPoint',
        'FaultTestResult',
        'Testcase',
        'HierarchyScope',
        'HierarchyInstance',
        'HierarchyFile',
        'DynamicTestability',
        'Task',
        'Event'
    );
    CREATE TABLE IF NOT EXISTS objects_with_guid (
        obj_guid BIGINT NOT NULL PRIMARY KEY,
        obj_type guid_object_types NOT NULL,
        UNIQUE(obj_type, obj_guid)
    );
    CREATE UNIQUE INDEX IF NOT EXISTS event_attr_index ON guid_attributes (ref_guid, attr_key) WHERE 
        ref_guid >= 2305843009213693952 AND ref_guid <= 3458764513820540927; 

    CREATE OR REPLACE RULE delete_fc_from_catalog AS ON DELETE TO fault_campaigns DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.fc_guid;
    CREATE OR REPLACE RULE delete_fault_from_catalog AS ON DELETE TO fault_definitions DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.fd_guid;
    CREATE OR REPLACE RULE delete_fm_from_catalog AS ON DELETE TO failure_modes DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.fm_guid;
    CREATE OR REPLACE RULE delete_sm_from_catalog AS ON DELETE TO safety_mechanisms DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.sm_guid;
    CREATE OR REPLACE RULE delete_op_from_catalog AS ON DELETE TO observation_points DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.op_guid;
    CREATE OR REPLACE RULE delete_dp_from_catalog AS ON DELETE TO detection_points DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.dp_guid;
    --DROP RULE IF EXISTS delete_test_case_attr ON test_cases;
    DROP RULE delete_test_case_attr ON test_cases;
    CREATE OR REPLACE RULE delete_test_from_catalog AS ON DELETE TO test_cases DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.tc_guid;
    CREATE OR REPLACE RULE delete_dt_from_catalog AS ON DELETE TO dynamic_testabilities DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.dt_guid;
    -- DROP RULE IF EXISTS delete_task_attr ON tasks;
    DROP RULE delete_task_attr ON tasks;
    CREATE OR REPLACE RULE delete_task_from_catalog AS ON DELETE TO tasks DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.task_guid;
    -- drop not used time stamps
    ALTER TABLE IF EXISTS observation_points DROP COLUMN IF EXISTS creation_time;
    ALTER TABLE IF EXISTS detection_points DROP COLUMN IF EXISTS creation_time;
    ALTER TABLE IF EXISTS test_cases DROP COLUMN IF EXISTS creation_time;
    ALTER TABLE IF EXISTS dynamic_testabilities DROP COLUMN IF EXISTS creation_time;
    ALTER TABLE IF EXISTS tasks DROP COLUMN IF EXISTS creation_time;
    -- events
    CREATE TYPE event_types AS ENUM(
        'USER', -- user defined
        'CREATED'
    );
    CREATE TABLE IF NOT EXISTS events (
        event_guid BIGINT NOT NULL PRIMARY KEY DEFAULT nextval('event_guid_seq'),
        type event_types NOT NULL,
        name TEXT NOT NULL,
        tool fusa_tool NOT NULL,
        user_name TEXT NOT NULL,
        creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW())
    );
    CREATE INDEX IF NOT EXISTS index_events_type_name ON events (type, name);
    CREATE INDEX IF NOT EXISTS index_events_timestamp ON events (creation_time);
    CREATE RULE delete_event_from_catalog AS ON DELETE TO events DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.event_guid;
    CREATE TABLE IF NOT EXISTS event_to_obj_relation (
        event_guid BIGINT NOT NULL REFERENCES events ON DELETE CASCADE,
        obj_guid BIGINT NOT NULL REFERENCES objects_with_guid ON DELETE CASCADE,
        PRIMARY KEY(event_guid, obj_guid)
    );
    ALTER TABLE IF EXISTS test_results ALTER COLUMN tr_id SET DEFAULT nextval('tr_guid_seq');
    -- copy all catalog objects to objects_with_guid
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        fc_guid, 'FaultCampaign'::guid_object_types FROM fault_campaigns;
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        fm_guid, 'FailureMode'::guid_object_types FROM failure_modes;
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        sm_guid, 'SafetyMechanism'::guid_object_types FROM safety_mechanisms;
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        op_guid, 'ObservationPoint'::guid_object_types FROM observation_points;
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        dp_guid, 'DetectionPoint'::guid_object_types FROM detection_points;
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        tc_guid, 'Testcase'::guid_object_types FROM test_cases;
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        dt_guid, 'DynamicTestability'::guid_object_types FROM dynamic_testabilities;
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        task_guid, 'Task'::guid_object_types FROM tasks;
    INSERT INTO objects_with_guid (obj_guid, obj_type) SELECT 
        event_guid, 'Event'::guid_object_types FROM events;
    -- print total number of objects per type
    -- SELECT obj_type, count(*) FROM objects_with_guid GROUP BY obj_type;

    -- must be done after the objects_with_guid TABLE was filled
    ALTER TABLE IF EXISTS guid_attributes ADD CONSTRAINT guid_attributes_ref_guid_fkey 
        FOREIGN KEY (ref_guid) REFERENCES objects_with_guid (obj_guid) ON DELETE CASCADE;

    UPDATE fdb_settings SET value = '12' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 11

-- BEGIN oldVersion = 12 --------------------------------------------------
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 13',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    UPDATE fdb_settings SET value = '0' WHERE key = 'location_hash_version';
    
    -- files
    
    CREATE TABLE IF NOT EXISTS files (
        file_id BIGINT PRIMARY KEY DEFAULT nextval('hf_guid_seq'),
        file_path TEXT NOT NULL,
        hash_value BIGINT NOT NULL DEFAULT (0),

        --- temporary column
        source_file_path_id INTEGER
    );
    DELETE FROM files;
    -- copy from old table
    INSERT INTO files (source_file_path_id, file_path) SELECT source_file_path_id, file_path FROM source_file_paths
        WHERE file_path <> '';
    -- create indexes and rules
    -- delete from GUID catalog when a file is deleted
    CREATE RULE delete_file_from_catalog AS ON DELETE TO files DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.file_id;
    -- tmp index
    CREATE UNIQUE INDEX IF NOT EXISTS files_source_file_path_id_index ON files (source_file_path_id);

    -- scopes

    CREATE TABLE IF NOT EXISTS hierarchy_scopes (
        hier_scope_guid BIGINT PRIMARY KEY DEFAULT nextval('hs_guid_seq'),
        name TEXT NOT NULL,		-- module name of this hierarchy scope
        -- can be NULL
        library_name TEXT,		-- library name of this hierarchy scope
        -- can be NULL
        language language_type,
        hash_value BIGINT NOT NULL DEFAULT (0)
    );
    -- delete from GUID catalog when a Scope is deleted
    CREATE RULE delete_scope_from_catalog AS ON DELETE TO hierarchy_scopes DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.hier_scope_guid;
    -- modify the old table hierarchy_items
    ALTER TABLE IF EXISTS hierarchy_items ADD COLUMN IF NOT EXISTS hier_scope_guid BIGINT;
    CREATE INDEX IF NOT EXISTS index_hierarchy_items_hier_scope_guid ON hierarchy_items (hier_scope_guid);
    -- build the table of unique scopes
    INSERT INTO hierarchy_scopes (name, library_name, language)
        SELECT DISTINCT ON (scope_name, COALESCE(scope_library_name, '   '), COALESCE(language, 'NO_LANGUAGE')) 
            scope_name, scope_library_name, language FROM hierarchy_items WHERE scope_name <> '';
    -- back annotate hierarchy_items with assigned scope GUIDs
    UPDATE hierarchy_items SET hier_scope_guid = t1.guid FROM
        (SELECT hs.hier_scope_guid AS guid, hi.hierarchy_item_id AS id
            FROM hierarchy_scopes AS hs INNER JOIN hierarchy_items AS hi
            ON hs.name = hi.scope_name AND COALESCE(hs.library_name, '   ') = COALESCE(hi.scope_library_name, '   ') AND
                COALESCE(hs.language, 'NO_LANGUAGE') = COALESCE(hi.language, 'NO_LANGUAGE')
        ) AS t1
    WHERE hierarchy_items.hierarchy_item_id = t1.id;

    -- instances
    
    CREATE TABLE hierarchy_instances (
        hier_inst_guid BIGINT PRIMARY KEY DEFAULT nextval('hi_guid_seq'),
        instance_name TEXT NOT NULL,
        -- NULL if no scope
        hier_scope_guid BIGINT REFERENCES hierarchy_scopes,
        -- NULL if no parent
        parent_id BIGINT REFERENCES hierarchy_instances (hier_inst_guid),
        hier_item_hash_value BIGINT NOT NULL DEFAULT (0),

        -- tmp column
        hierarchy_item_id INTEGER
    );
    -- hier_item_hash_value first to search on hier_item_hash_value alone
    CREATE INDEX index_hierarchy_instances_hier_item_hash_value ON hierarchy_instances (hier_item_hash_value, parent_id);
    -- delete from GUID catalog when an Instance is deleted
    CREATE RULE delete_instance_from_catalog AS ON DELETE TO hierarchy_instances DO
        DELETE FROM objects_with_guid WHERE obj_guid = OLD.hier_inst_guid;

    -- copy from the old hierarchy_items table (without parent information)
    INSERT INTO hierarchy_instances (instance_name, hier_scope_guid, hierarchy_item_id) 
        SELECT instance_name, hier_scope_guid, hierarchy_item_id FROM hierarchy_items;
    -- tmp index
    CREATE UNIQUE INDEX IF NOT EXISTS hierarchy_instances_hierarchy_item_id_index ON hierarchy_instances (hierarchy_item_id);
    -- assign hierarchy_instances.parent_id
    UPDATE hierarchy_instances SET parent_id = t1.guid FROM
        (SELECT dn.design_node_id AS id, dn.parent_id, hi.hier_inst_guid AS guid
            FROM design_nodes AS dn INNER JOIN hierarchy_instances AS hi
            ON dn.parent_id = hi.hierarchy_item_id
        ) AS t1
    WHERE hierarchy_instances.hierarchy_item_id = t1.id;

    -- locations

    -- create a tmp target table (old and new tables have same names)

    CREATE SEQUENCE design_location_id_seq AS INTEGER START 1;

    CREATE TABLE tmp_design_locations (
        -- design locations have no GUID
        design_location_id INTEGER PRIMARY KEY DEFAULT nextval('design_location_id_seq'),
        -- the leaf of the instance path
        hier_inst_guid BIGINT NOT NULL REFERENCES hierarchy_instances (hier_inst_guid),
        -- can be NULL
        object_name TEXT,
        -- NULL if no file
        file_id BIGINT REFERENCES files,
        -- is 0 if no line
        line_number INTEGER NOT NULL,
        dut_instance_id BIGINT REFERENCES hierarchy_instances (hier_inst_guid),
        hash_value BIGINT NOT NULL DEFAULT (0),

        -- tmp column
        old_design_location_id INTEGER
    );

    INSERT INTO tmp_design_locations (hier_inst_guid, object_name, file_id, line_number, dut_instance_id, old_design_location_id)
        WITH t1 AS (
            SELECT hi.hier_inst_guid AS guid, NULLIF(object_name, '') AS name, files.file_id AS file, line_number AS line, 
                dut_node_id, dl.design_location_id AS old_id
                FROM design_locations AS dl 
                LEFT JOIN design_nodes AS dn USING (design_node_id)
                LEFT JOIN hierarchy_instances AS hi ON dn.hierarchy_item_id = hi.hierarchy_item_id
                LEFT JOIN files ON files.source_file_path_id = dl.source_file_path_id
        )
        SELECT guid, name, file, line, hi.hier_inst_guid, old_id FROM t1
            -- DUT
            LEFT JOIN design_nodes AS dn ON t1.dut_node_id = dn.design_node_id
            LEFT JOIN hierarchy_instances AS hi ON dn.hierarchy_item_id = hi.hierarchy_item_id;

    CREATE INDEX index_design_locations_hier_inst_guid ON tmp_design_locations (hier_inst_guid);

    --- adjust all refs to design_locations to make them point to tmp_design_locations

    ALTER TABLE IF EXISTS fault_campaigns   ADD COLUMN IF NOT EXISTS hash_value BIGINT NOT NULL DEFAULT (0);
    ALTER TABLE IF EXISTS failure_modes     ADD COLUMN IF NOT EXISTS hash_value BIGINT NOT NULL DEFAULT (0);
    ALTER TABLE IF EXISTS safety_mechanisms ADD COLUMN IF NOT EXISTS hash_value BIGINT NOT NULL DEFAULT (0);
    ALTER TABLE IF EXISTS fault_definitions DROP COLUMN IF EXISTS hash;
    ALTER TABLE IF EXISTS fault_definitions ADD COLUMN IF NOT EXISTS hash_value BIGINT NOT NULL DEFAULT (0);
    CREATE INDEX IF NOT EXISTS index_fault_definitions_fm_assignment_id ON fault_definitions (fm_assignment_id);

    -- adjust fault_campaigns.dut_design_location_id
    ALTER TABLE IF EXISTS fault_campaigns ADD COLUMN IF NOT EXISTS 
        tmp_dut_design_location_id INTEGER REFERENCES tmp_design_locations (design_location_id);
    UPDATE fault_campaigns AS dest SET tmp_dut_design_location_id = src.design_location_id
        FROM tmp_design_locations AS src WHERE dest.dut_design_location_id IS NOT NULL
        AND dest.dut_design_location_id = src.old_design_location_id;
    ALTER TABLE IF EXISTS fault_campaigns DROP COLUMN IF EXISTS dut_design_location_id;
    ALTER TABLE IF EXISTS fault_campaigns RENAME COLUMN tmp_dut_design_location_id TO dut_design_location_id;


    -- adjust fault_definitions.design_location_id
    ALTER TABLE IF EXISTS fault_definitions ADD COLUMN IF NOT EXISTS 
        tmp_design_location_id INTEGER REFERENCES tmp_design_locations (design_location_id);
    UPDATE fault_definitions AS dest SET tmp_design_location_id = src.design_location_id
        FROM tmp_design_locations AS src WHERE dest.design_location_id IS NOT NULL
        AND dest.design_location_id = src.old_design_location_id;
    ALTER TABLE IF EXISTS fault_definitions DROP COLUMN IF EXISTS design_location_id;
    ALTER TABLE IF EXISTS fault_definitions RENAME COLUMN tmp_design_location_id TO design_location_id;


    -- adjust fault_definitions.bridge_net2location
    ALTER TABLE IF EXISTS fault_definitions ADD COLUMN IF NOT EXISTS 
        tmp_bridge_net2location INTEGER REFERENCES tmp_design_locations (design_location_id);
    UPDATE fault_definitions AS dest SET tmp_bridge_net2location = src.design_location_id
        FROM tmp_design_locations AS src WHERE dest.bridge_net2location IS NOT NULL
        AND dest.bridge_net2location = src.old_design_location_id;
    ALTER TABLE IF EXISTS fault_definitions DROP COLUMN IF EXISTS bridge_net2location;
    ALTER TABLE IF EXISTS fault_definitions RENAME COLUMN tmp_bridge_net2location TO bridge_net2location;
    
    -- adjust observation_points.design_location_id
    ALTER TABLE IF EXISTS observation_points ADD COLUMN IF NOT EXISTS 
        tmp_design_location_id INTEGER REFERENCES tmp_design_locations (design_location_id);
    UPDATE observation_points AS dest SET tmp_design_location_id = src.design_location_id
        FROM tmp_design_locations AS src WHERE dest.design_location_id IS NOT NULL
        AND dest.design_location_id = src.old_design_location_id;
    ALTER TABLE IF EXISTS observation_points DROP COLUMN IF EXISTS design_location_id;
    ALTER TABLE IF EXISTS observation_points RENAME COLUMN tmp_design_location_id TO design_location_id;
    ALTER TABLE IF EXISTS observation_points ALTER COLUMN design_location_id SET NOT NULL;

    -- adjust detection_points.design_location_id
    ALTER TABLE IF EXISTS detection_points ADD COLUMN IF NOT EXISTS 
        tmp_design_location_id INTEGER REFERENCES tmp_design_locations (design_location_id);
    UPDATE detection_points AS dest SET tmp_design_location_id = src.design_location_id
        FROM tmp_design_locations AS src WHERE dest.design_location_id IS NOT NULL
        AND dest.design_location_id = src.old_design_location_id;
    ALTER TABLE IF EXISTS detection_points DROP COLUMN IF EXISTS design_location_id;
    ALTER TABLE IF EXISTS detection_points RENAME COLUMN tmp_design_location_id TO design_location_id;
    ALTER TABLE IF EXISTS detection_points ALTER COLUMN design_location_id SET NOT NULL;

    -- adjust testability_to_strobe_relation.design_location_id
    -- use a tmp table because INDEX
    CREATE TABLE new_testability_to_strobe_relation (
        -- second level reference, specify column name (to avoid the PG bug)
        tc_guid BIGINT NOT NULL REFERENCES dynamic_testabilities (tc_guid) ON DELETE CASCADE,
        design_location_id INTEGER NOT NULL REFERENCES tmp_design_locations,
        PRIMARY KEY (tc_guid, design_location_id)
    );
    INSERT INTO new_testability_to_strobe_relation (tc_guid, design_location_id) 
        SELECT t.tc_guid, dl.design_location_id FROM testability_to_strobe_relation AS t
            INNER JOIN tmp_design_locations AS dl
            ON t.design_location_id = dl.old_design_location_id;
    DROP TABLE IF EXISTS testability_to_strobe_relation;
    ALTER TABLE new_testability_to_strobe_relation RENAME TO testability_to_strobe_relation;

    -- remove the old and tmp stuff: order matters !!!

    DROP VIEW IF EXISTS design_locations_view;
    DROP VIEW IF EXISTS hierarchy_nodes_view;

    -- remove tmp column
    ALTER TABLE IF EXISTS tmp_design_locations DROP COLUMN IF EXISTS old_design_location_id;
    -- replace design_locations with tmp_design_locations
    DROP TABLE IF EXISTS design_locations;
    ALTER TABLE tmp_design_locations RENAME TO design_locations;

    DROP INDEX IF EXISTS files_source_file_path_id_index;
    ALTER TABLE IF EXISTS files DROP COLUMN IF EXISTS source_file_path_id;
    
    DROP INDEX IF EXISTS hierarchy_instances_hierarchy_item_id_index;
    ALTER TABLE IF EXISTS hierarchy_instances DROP COLUMN IF EXISTS hierarchy_item_id;

    DROP INDEX IF EXISTS index_hierarchy_items_hier_scope_guid;

    -- erase old tables
    DROP TABLE IF EXISTS source_file_paths;
    DROP TABLE IF EXISTS design_nodes;
    DROP TABLE IF EXISTS hierarchy_items;

    -- create indexes on hashes
    CREATE INDEX IF NOT EXISTS index_files_hash_value ON files (hash_value);
    CREATE INDEX IF NOT EXISTS index_hierarchy_scopes_hash_value ON hierarchy_scopes (hash_value);
    CREATE INDEX IF NOT EXISTS index_design_locations_hash_value ON design_locations (hash_value);

    -- inst_path will contain GUID of all HierarchyInstanceImpl
    CREATE VIEW hierarchy_instances_path_view AS
    WITH RECURSIVE inst_path AS ( 
        -- select top instances of locations
        SELECT 
            hier_inst_guid, 
            parent_id, 
            instance_name AS hierarchy_path,
            (SELECT name FROM hierarchy_scopes WHERE hierarchy_scopes.hier_scope_guid = hierarchy_instances.hier_scope_guid) AS "scope"
        FROM hierarchy_instances
        WHERE parent_id IS NULL
    UNION
        -- recursively select children instances of instances
        SELECT c.hier_inst_guid, c.parent_id,
            p.hierarchy_path || '.' || c.instance_name AS hierarchy_path,
            (SELECT name FROM hierarchy_scopes WHERE hierarchy_scopes.hier_scope_guid = c.hier_scope_guid) AS "scope"
            FROM hierarchy_instances AS c INNER JOIN inst_path AS p
            ON p.hier_inst_guid = c.parent_id 
    ) 
    SELECT * FROM inst_path;

    -- define instance path as concatenation of hierarchy path and object name:
    CREATE VIEW design_locations_view AS
    SELECT
        design_location_id,
        dut_instance_id AS "dut_node_id",
        CASE WHEN object_name IS NULL 
            THEN hierarchy_path
            ELSE hierarchy_path || '.' || object_name
        END AS "instance_path",
        scope,
        file_id AS "source_file_path_id",
        line_number
    FROM design_locations LEFT JOIN hierarchy_instances_path_view 
        USING (hier_inst_guid)
    ORDER BY design_location_id;


    CREATE VIEW design_locations_full_view AS
    SELECT
        design_location_id,
        CASE WHEN object_name IS NULL 
            THEN hierarchy_path
            ELSE hierarchy_path || '.' || object_name
        END AS "instance_path",
        (SELECT file_path FROM files WHERE files.file_id = a.file_id) AS "filename",
        line_number,
        (SELECT hierarchy_path FROM hierarchy_instances_path_view WHERE
            a.dut_instance_id = hierarchy_instances_path_view.hier_inst_guid) AS "DUT",
        (SELECT scope FROM hierarchy_instances_path_view WHERE
            a.dut_instance_id = hierarchy_instances_path_view.hier_inst_guid)
    FROM design_locations AS a LEFT JOIN hierarchy_instances_path_view AS b 
        USING (hier_inst_guid)
    ORDER BY design_location_id;

    CREATE INDEX IF NOT EXISTS index_fc_to_ci_relation_fc_guid ON fc_to_ci_relation (fc_guid);

    -- fix the VIEWs: erase and re-create
    DROP VIEW IF EXISTS all_test_results_view;
    DROP VIEW IF EXISTS exclusive_collapsed_results;
    DROP VIEW IF EXISTS collapsed_results;
    DROP VIEW IF EXISTS test_results_view;
    CREATE VIEW test_results_view AS
        SELECT test_results.*, fault_definitions.prime_fault_index, true AS user_created
        FROM test_results LEFT JOIN fault_definitions
        USING (fid, fc_guid)
        WHERE fault_definitions.fd_guid IS NULL OR fault_definitions.sub_fault_index < 1;
    CREATE VIEW collapsed_results AS
        SELECT tr_id, tool, test_results.fc_guid, fm_guid, tc_guid, fault_definitions.fid, status,
        start_time_value, end_time_value, obs_event_time_value, det_event_time_value,
        start_time_unit, end_time_unit, obs_event_time_unit, det_event_time_unit,
        result, error_message, creation_time, prime_fault_index
        FROM fault_definitions INNER JOIN test_results 
        ON fault_definitions.prime_fault_index = test_results.fid AND fault_definitions.fc_guid = test_results.fc_guid;
    CREATE VIEW exclusive_collapsed_results AS
        SELECT b.*, false AS user_created
        FROM test_results AS a RIGHT JOIN collapsed_results AS b 
        USING(fc_guid, fid, tool, fm_guid, tc_guid)
        WHERE a.tr_id IS NULL;
    CREATE VIEW all_test_results_view AS
        SELECT * FROM test_results_view
        UNION ALL
        SELECT * FROM exclusive_collapsed_results;

    UPDATE fdb_settings SET value = '13' WHERE key = 'version';
    INSERT INTO fdb_settings (key, value) VALUES ('location_hash_version','0');
    COMMIT;
-- END oldVersion = 12

-- BEGIN oldVersion = 13
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 14',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    CREATE UNIQUE INDEX fc_fm_sm_op_dp_attr_index ON guid_attributes (ref_guid, attr_key) WHERE ref_guid >= 4755801206503243776 AND ref_guid <= 5116089176692883455;
    UPDATE fdb_settings SET value = '14' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 13


-- BEGIN oldVersion = 14
    DO $$ BEGIN
        RAISE NOTICE 'Updating FDB version from % to 15',  current_setting('vars.oldVersion');
    END $$;
    BEGIN;
    -- rename the index
    DROP INDEX IF EXISTS unique_indices;
    CREATE UNIQUE INDEX test_results_uniqueness_index ON test_results (tool, fc_guid, fm_guid, tc_guid, fid);
 
    CREATE INDEX index_fault_definitions_prime_fault_index ON fault_definitions (prime_fault_index);
    
    DO $$                                                 
    BEGIN
        IF EXISTS (SELECT rolcreatedb FROM pg_catalog.pg_roles WHERE rolname = 'testdb_result_write') THEN
            ALTER DEFAULT PRIVILEGES GRANT ALL PRIVILEGES ON SEQUENCES TO "testdb_result_write";
            GRANT ALL PRIVILEGES ON SEQUENCE "tr_guid_seq" TO "testdb_result_write";
        END IF;
    END
    $$;

    UPDATE fdb_settings SET value = '15' WHERE key = 'version';
    COMMIT;
-- END oldVersion = 14





--pg_dump -d <DB name> -h <host> -p <PORT> --file=<dump file> --clean --create --format=custom --no-owner --quote-all-identifiers  
--pg_restore -d <DB name> -h <host> -p <PORT> --exit-on-error --no-owner <dump file> 

-- THIS branch is for non existing future version numbers

-- BEGIN NO MATCH
DO $$
BEGIN
    RAISE NOTICE 'Nothing to update from version %', current_setting('vars.oldVersion');

END
$$;
-- END NO MATCH

