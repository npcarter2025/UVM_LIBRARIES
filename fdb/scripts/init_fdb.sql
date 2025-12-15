-- SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work
-- of Synopsys, Inc., and is fully protected under copyright and trade
-- secret laws. You may not view, use, disclose, copy, or distribute
-- this file or any information contained herein except pursuant to a
-- valid written license from Synopsys.

-- Naming convention:
--
-- If a table's primary key is a GUID, use two letter abbreviation of
-- table name plus _guid. Example: TABLE test_cases, PRIMARY KEY tc_guid
--
-- If a table is using a SERIAL as PRIMARY KEY (not a GUID), then use
-- the table's name in singular, plus _id. Example: TABLE timing_infos
-- PRIMARY KEY timing_info_id.

-- when a column is a reference to a reference: specify the column name (PG bug)
-- like in : tc_guid BIGINT NOT NULL REFERENCES strobe_activity (tc_guid) ON DELETE CASCADE ON UPDATE CASCADE,


CREATE TABLE fdb_settings (
    key TEXT PRIMARY KEY,
    value TEXT
);

-- 'version' must be incremented for every incompatible DB schema
-- change not handled in the FDB client code.
INSERT INTO fdb_settings (key, value) 
    
    -->>> DON'T <<< split or change this line except to change version number
    -- The line is parsed by the update script
    VALUES('version', '15'),
    
    -- sub-version of version, not 0
    ('subversion', '12'),
    
    -- step of sub-version, not 0
    -- steps are not matched when the DB is opened
    -- only new resources are allowed in a new step (no mods, no removed resources)
    ('step', '2'),
    
    -- location hash system version: 0 means must update to the current
    -- 1 : current hash value version
    ('location_hash_version','1');
    
    -- written by the API
    -- ('cluster_path','abs cluster path')

SET enable_partition_pruning = on;

-- keep in sync with enum Tool::Type in global.hh:
CREATE TYPE fusa_tool AS ENUM (
       'NO_TOOL',
       'CERTITUDE',
       'ZOIX',
       'FCC',
       'ZEBU',
       'FTA',
       'VERDI',
       'VCS',
       'REPORT',
       'GLOBAL',			-- Used internally for tagging promoted statuses.
       'VC_FSM',                        -- Never stored in FDB, but defined for consistency.
       'USER_CREATED_RESULT',           -- Used for tagging results imported using FCC.
       'DYNAMIC_TESTABILITY',
       'ACSIM',
       'VC_FCM',
       'VCF'
);

-- keep in sync with enum FaultClass in fault.hh:
CREATE TYPE fault_class AS ENUM (
    'NO_CLASS',
    'ASSIGN',
    'ARRAY',
    'PORT',
    'PRIMITIVE',
    'VARIABLE',
    'WIRE',
    'FLOP');

-- Keep in sync with enum Fault::Type from include/fault.hh:
CREATE TYPE fault_type AS ENUM (
    'NO_TYPE',
    'ZERO',
    'ONE',
    'TOGGLE',
    'SLOW_TO_RISE',
    'SLOW_TO_FALL',
    'WIRE',
    'WIRED_AND',
    'WIRED_OR',
    'X_DOMINANT',
    'Y_DOMINANT',
    'MULTIPOINT');


-- Keep in sync with enum TimeUnit::Type in include/global.hh (implementation in ClientApiImpl.cc):
CREATE TYPE time_unit AS ENUM ('s', 'ms', 'us', 'ns', 'ps', 'fs');

-- PLEASE ADJUST related indexes if ranges are modified

CREATE SEQUENCE fault_guid_seq  MINVALUE          4294967296 MAXVALUE 1152921504606846975 ;-- 0000 0001 0000 0000 : 0FFF FFFF FFFF FFFF
-- Fault Test Results
CREATE SEQUENCE tr_guid_seq     MINVALUE 1152921504606846976 MAXVALUE 2305843009213693951 ;-- 1000 0000 0000 0000 : 1FFF FFFF FFFF FFFF
-- EventT 
CREATE SEQUENCE event_guid_seq  MINVALUE 2305843009213693952 MAXVALUE 3458764513820540927 ;-- 2000 0000 0000 0000 : 2FFF FFFF FFFF FFFF
--CREATE SEQUENCE db_guid_seq     MINVALUE 4683743612465315840 MAXVALUE 4755801206503243775 ;-- 4100 0000 0000 0000 : 41FF FFFF FFFF FFFF
CREATE SEQUENCE fc_guid_seq     MINVALUE 4755801206503243776 MAXVALUE 4827858800541171711 ;-- 4200 0000 0000 0000 : 42FF FFFF FFFF FFFF
CREATE SEQUENCE fm_guid_seq     MINVALUE 4827858800541171712 MAXVALUE 4899916394579099647 ;-- 4300 0000 0000 0000 : 43FF FFFF FFFF FFFF
CREATE SEQUENCE sm_guid_seq     MINVALUE 4899916394579099648 MAXVALUE 4971973988617027583 ;-- 4400 0000 0000 0000 : 44FF FFFF FFFF FFFF
CREATE SEQUENCE op_guid_seq     MINVALUE 4971973988617027584 MAXVALUE 5044031582654955519 ;-- 4500 0000 0000 0000 : 45FF FFFF FFFF FFFF
CREATE SEQUENCE dp_guid_seq     MINVALUE 5044031582654955520 MAXVALUE 5116089176692883455 ;-- 4600 0000 0000 0000 : 46FF FFFF FFFF FFFF
-- TestcaseT 
CREATE SEQUENCE test_cases_seq  MINVALUE 5116089176692883456 MAXVALUE 5188146770730811391 ;-- 4700 0000 0000 0000 : 47FF FFFF FFFF FFFF
-- HierarchyScopeT
CREATE SEQUENCE hs_guid_seq     MINVALUE 5188146770730811392 MAXVALUE 5260204364768739327 ;-- 4800 0000 0000 0000 : 48FF FFFF FFFF FFFF
-- HierarchyInstanceT
CREATE SEQUENCE hi_guid_seq     MINVALUE 5260204364768739328 MAXVALUE 5332261958806667263 ;-- 4900 0000 0000 0000 : 49FF FFFF FFFF FFFF
-- HierarchyFileT
CREATE SEQUENCE hf_guid_seq     MINVALUE 5332261958806667264 MAXVALUE 5404319552844595199 ;-- 4A00 0000 0000 0000 : 4AFF FFFF FFFF FFFF
-- StrobeActivityT
CREATE SEQUENCE sa_guid_seq     MINVALUE 5404319552844595200 MAXVALUE 5476377146882523135 ;-- 4B00 0000 0000 0000 : 4BFF FFFF FFFF FFFF
-- StrobeListT
CREATE SEQUENCE sl_guid_seq     MINVALUE 5476377146882523136 MAXVALUE 5548434740920451071 ;-- 4C00 0000 0000 0000 : 4CFF FFFF FFFF FFFF
-- GenericStrobeT
-- added in version 15.11.2
CREATE SEQUENCE gs_guid_seq     MINVALUE 5548434740920451072 MAXVALUE 5620492334958379007 ;-- 4D00 0000 0000 0000 : 4DFF FFFF FFFF FFFF
-- TaskT 
CREATE SEQUENCE task_guid_seq   MINVALUE 5764607523034234880 MAXVALUE 6917529027641081855 ;-- 5000 0000 0000 0000 : 5FFF FFFF FFFF FFFF




-- All objects that have GUIDs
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
    'StrobeActivity',
    'Task',
    'Event',
    'StrobeList',
    'GenericStrobe'
);


--------- Object catalog ----------


-- added in version 12
-- contains catalog of all objects that have GUID
-- Note: there are DELETE RULEs on this table
CREATE TABLE objects_with_guid (
    -- duplicates <object type>_guid fields of object tables
    -- need PRIMARY KEY to ensure only one unique GUID and for REFERENCEs to obj_guid
    obj_guid BIGINT NOT NULL PRIMARY KEY,
    obj_type guid_object_types NOT NULL,
    -- index for searches per obj Type
    UNIQUE(obj_type, obj_guid)
);

-- Every GUID has a rule to DELETE from objects_with_guid

-- CREATE RULE documentation:
-- Note that an INSERT containing an ON CONFLICT clause cannot be used on tables that have either INSERT or UPDATE rules.
-- Consider using an updatable view instead
-- HOWEVER the doc also states:
-- The (updatable) VIEW MUST HAVE EXACTLY ONE entry in its FROM list, which must be a table or another updatable view.

-- Conclusion: don't make INSERT/UPDATE rules


--------- Attributes ----------


-- Attributes per GUID 
-- must use partial indexes for every range of GUIDs (per object type)
CREATE TABLE guid_attributes (
    -- modified in version 12
    ref_guid BIGINT NOT NULL REFERENCES objects_with_guid (obj_guid) ON DELETE CASCADE,
    attr_key TEXT NOT NULL,
    attr_value TEXT
);

-- added in version 10
-- to allow index-only scans: define (ref_guid, attr_key), not (attr_key, ref_guid)
-- CREATE SEQUENCE test_cases_seq  MINVALUE 5116089176692883456 MAXVALUE 5188146770730811391 ;-- 4700 0000 0000 0000 : 47FF FFFF FFFF FFFF
CREATE UNIQUE INDEX test_case_attr_index ON guid_attributes (ref_guid, attr_key) WHERE 
    ref_guid >= 5116089176692883456 AND ref_guid <= 5188146770730811391; 
-- added in version 9
-- CREATE SEQUENCE task_guid_seq   MINVALUE 5764607523034234880 MAXVALUE 6917529027641081855 ;-- 5000 0000 0000 0000 : 5FFF FFFF FFFF FFFF
CREATE UNIQUE INDEX task_attr_index ON guid_attributes (ref_guid, attr_key) WHERE 
    ref_guid >= 5764607523034234880 AND ref_guid <= 6917529027641081855; 
-- added in version 12
-- CREATE SEQUENCE event_guid_seq  MINVALUE 2305843009213693952 MAXVALUE 3458764513820540927 ;-- 2000 0000 0000 0000 : 2FFF FFFF FFFF FFFF
CREATE UNIQUE INDEX event_attr_index ON guid_attributes (ref_guid, attr_key) WHERE 
    ref_guid >= 2305843009213693952 AND ref_guid <= 3458764513820540927; 
-- added in version 14
-- CREATE SEQUENCE event_guid_seq  MINVALUE 4755801206503243776 MAXVALUE 5116089176692883455 ;-- 4200 0000 0000 0000 : 46FF FFFF FFFF FFFF
CREATE UNIQUE INDEX fc_fm_sm_op_dp_attr_index ON guid_attributes (ref_guid, attr_key) WHERE 
    ref_guid >= 4755801206503243776 AND ref_guid <= 5116089176692883455; 


--------- Fault Campaigns ----------


CREATE TABLE fault_campaign_names (
       name_id SERIAL PRIMARY KEY,
       name TEXT UNIQUE NOT NULL,
       last_version INTEGER DEFAULT 1
);


CREATE TABLE fault_campaigns (
    fc_guid BIGINT PRIMARY KEY,
    name_id INTEGER REFERENCES fault_campaign_names ON DELETE CASCADE,
    dut_instance_path TEXT NOT NULL,	
    version INTEGER NOT NULL CHECK (version > 0),
    fault_id_counter BIGINT,						-- FaultCampaignImpl.hh: FaultIdT faultIdCounterCarrier_;
    default_status VARCHAR(2),
    creation_tool fusa_tool NOT NULL,
    num_potential_faults BIGINT,                                     -- Used for storing total number of faults without sampling
    creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW()),
    -- can be NULL
    -- must be : dut_design_location_id INTEGER REFERENCES design_locations (design_location_id),
    -- is altered later after the table design_locations is created
    dut_design_location_id INTEGER,
    
    -- absolute path, daidir the FC was built from
    daidir TEXT,

    -- added v15.11
    -- <length>:GUID:GUID:..:GUID:<length>:GUID:GUID:..:GUID
    -- every list <GUID combined FM>:<GUID FM>:<GUID FM>:...
    -- can be NULL
    combined_fms TEXT,

    UNIQUE(name_id, version)
);

-- added in version 12
-- delete from GUID catalog when a FC is deleted
CREATE RULE delete_fc_from_catalog AS ON DELETE TO fault_campaigns DO
    DELETE FROM objects_with_guid WHERE obj_type = 'FaultCampaign' AND obj_guid = OLD.fc_guid;


-- modified in version 6
CREATE VIEW fault_campaigns_view AS
SELECT name_id, name, version, fc_guid
FROM fault_campaigns LEFT OUTER JOIN fault_campaign_names
USING (name_id)
ORDER BY name, version DESC; -- sort out by name (to have stable lists)

-- added in version 11
CREATE TABLE fault_campaign_sff_files (
    fc_guid BIGINT NOT NULL PRIMARY KEY REFERENCES fault_campaigns ON DELETE CASCADE,
    sff_file TEXT
);


CREATE TABLE fault_inject_conditions (
       fault_inject_condition_id SERIAL PRIMARY KEY,
       name TEXT,		-- name can be empty if expression is defined in timing statement
       expression TEXT
);

-- Defines a clock as defined by Timing() block in SFF and CycleInfo in ClientAPI and FCC
CREATE TABLE cycle_infos (
       cycle_info_id SERIAL PRIMARY KEY,
       name TEXT NOT NULL,
       cycle_time_value FLOAT8 NOT NULL CHECK (cycle_time_value > 0),
       cycle_time_unit time_unit NOT NULL,
       cycle_offset_value FLOAT8,
       cycle_offset_unit time_unit,
       fault_inject_condition_id INTEGER REFERENCES fault_inject_conditions
);

CREATE TABLE fc_to_ci_relation (
       fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE, -- which campaign uses this cycle info
       cycle_info_id INTEGER NOT NULL REFERENCES cycle_infos
);
CREATE INDEX index_fc_to_ci_relation_fc_guid ON fc_to_ci_relation (fc_guid);

-- Defines the timing info for a fault
CREATE TABLE timing_infos (
       timing_info_id BIGSERIAL PRIMARY KEY,
       cycle_info_id INTEGER REFERENCES cycle_infos (cycle_info_id), -- For TimingInfoCycle and TimingInfoRange
       cycle_number INTEGER,	                     -- For TimingInfoCycle. Also stores range_start for TimingInfoRange.
       range_end INTEGER,	                     -- For TimingInfoRange.
       range_hold bool,		                     -- For TimingInfoRange.
       simulation_time_value FLOAT8,                 -- For TimingInfoAbsolute
       simulation_time_unit time_unit                -- For TimingInfoAbsolute
);


--------- Design Locations ----------

CREATE TYPE language_type AS ENUM (
       'NO_LANGUAGE',
       'VERILOG',
       'VHDL'
);

-- added in version 13
CREATE TABLE files (
    file_id BIGINT PRIMARY KEY DEFAULT nextval('hf_guid_seq'),
    file_path TEXT NOT NULL,
    hash_value BIGINT NOT NULL
);
CREATE INDEX index_files_hash_value ON files (hash_value);
-- delete from GUID catalog when a file is deleted
CREATE RULE delete_file_from_catalog AS ON DELETE TO files DO
    DELETE FROM objects_with_guid WHERE obj_type = 'HierarchyFile' AND obj_guid = OLD.file_id;

-- added in version 13
CREATE TABLE hierarchy_scopes (
    hier_scope_guid BIGINT PRIMARY KEY DEFAULT nextval('hs_guid_seq'),
    name TEXT NOT NULL,		-- module name of this hierarchy scope
    -- can be NULL
    library_name TEXT,		-- library name of this hierarchy scope
    -- can be NULL
    language language_type,
    hash_value BIGINT NOT NULL DEFAULT (0)
);
CREATE INDEX index_hierarchy_scopes_hash_value ON hierarchy_scopes (hash_value);
-- delete from GUID catalog when a Scope is deleted
CREATE RULE delete_scope_from_catalog AS ON DELETE TO hierarchy_scopes DO
    DELETE FROM objects_with_guid WHERE obj_type = 'HierarchyScope' AND obj_guid = OLD.hier_scope_guid;

-- added in version 13
CREATE TABLE hierarchy_instances (
    -- was hierarchy_instance_id
    hier_inst_guid BIGINT PRIMARY KEY DEFAULT nextval('hi_guid_seq'),
    instance_name TEXT NOT NULL,
    -- NULL if no scope
    hier_scope_guid BIGINT REFERENCES hierarchy_scopes,
    -- NULL if no parent
    parent_id BIGINT REFERENCES hierarchy_instances (hier_inst_guid),
    -- hierarchy_items are not stored, only their hash values
    hier_item_hash_value BIGINT NOT NULL DEFAULT (0)
);
-- hier_item_hash_value first to search on hier_item_hash_value alone
CREATE INDEX index_hierarchy_instances_hier_item_hash_value ON hierarchy_instances (hier_item_hash_value, parent_id);
-- delete from GUID catalog when an Instance is deleted
CREATE RULE delete_instance_from_catalog AS ON DELETE TO hierarchy_instances DO
    DELETE FROM objects_with_guid WHERE obj_type = 'HierarchyInstance' AND obj_guid = OLD.hier_inst_guid;


CREATE SEQUENCE design_location_id_seq AS INTEGER START 1;

-- modified in version 13
CREATE TABLE design_locations (
    -- modified in version 13
    -- design locations have no GUID
    design_location_id INTEGER PRIMARY KEY DEFAULT nextval('design_location_id_seq'),
    -- added in version 13
    -- the leaf of the instance path
    hier_inst_guid BIGINT NOT NULL REFERENCES hierarchy_instances (hier_inst_guid),
    -- can be NULL
    object_name TEXT,
    -- renamed in version 13
    -- NULL if no file
    file_id BIGINT REFERENCES files,
    -- is 0 if no line
    line_number INTEGER NOT NULL,
    -- renamed in version 13
    -- DUT, a level inside the hierarchy of hier_inst_guid
    -- NULL means original DUT was empty (or this is the DUT)
    dut_instance_id BIGINT REFERENCES hierarchy_instances (hier_inst_guid),
    -- added in version 13
    hash_value BIGINT NOT NULL DEFAULT (0)
);
CREATE INDEX index_design_locations_hash_value ON design_locations (hash_value);
CREATE INDEX index_design_locations_hier_inst_guid ON design_locations (hier_inst_guid);

-- added in version 6, can be NULL
ALTER TABLE fault_campaigns ADD FOREIGN KEY (dut_design_location_id) REFERENCES design_locations (design_location_id);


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


--------- Fault Definitions ----------


CREATE TABLE fault_definitions (
    fd_guid BIGINT NOT NULL, -- primary key (NOT NULL)
    fid BIGINT NOT NULL,
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE, -- which campaign this belongs to
    design_location_id INTEGER,  -- If NULL, it's a master fault (of sub-faults)
    bridge_net2location INTEGER, -- Second location for bridge faults
    type fault_type NOT NULL DEFAULT('NO_TYPE'),
    class fault_class NOT NULL DEFAULT('NO_CLASS'),
    sub_fault_index INTEGER NOT NULL,	    -- -1: mono-point fault, 0: master fault (of sub-faults), >0 sub-fault index
    prime_fault_index BIGINT NOT NULL,                 -- if 0, no prime fault for this fault, i.e. this is a prime fault
    initial_status VARCHAR(2),
    timing_info_id BIGINT, -- If NULL, no timing info
    fm_assignment_id INTEGER NOT NULL, -- 0 is the Empty assignment (not stored)
    -- added in v15.7
    collapsed_list_id INTEGER NOT NULL, -- 0 if no collapsed list
    -- added in v15.12
    -- n1:<length>:<linenum>:<name>:n2:<length>:<linenum>:<name>
    location_extension TEXT, -- can be NULL (multipoint)
    -- added in v15.1
    PRIMARY KEY (fc_guid, fd_guid), -- fc_guid must be PRIMARY because partitioned
    UNIQUE (fc_guid, fid, sub_fault_index)
) 
-- added in v15.1
PARTITION BY LIST (fc_guid);

-- default partition to support old-style projects without user groups
--CREATE TABLE fault_definitions_default PARTITION OF fault_definitions DEFAULT;

CREATE INDEX index_fault_definitions_fm_assignment_id ON fault_definitions (fm_assignment_id);
-- added in version 15
CREATE INDEX index_fault_definitions_prime_fault_index ON fault_definitions (prime_fault_index);


-- added in v15.7
-- one row per fault
CREATE TABLE collapsed_lists (
    -- partitioned by FC
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
    collapsed_list_id INTEGER NOT NULL, -- primary key (NOT NULL)
    -- <prime fid>:<fid>:<fid>
    fids TEXT NOT NULL,
    PRIMARY KEY (fc_guid, collapsed_list_id) -- fc_guid must be PRIMARY because partitioned
)
PARTITION BY LIST (fc_guid);


-- removed in version 15.1 because of partitions
-- delete from GUID catalog when a fault is deleted
--CREATE RULE delete_fault_from_catalog AS ON DELETE TO fault_definitions DO
--    DELETE FROM objects_with_guid WHERE obj_type = 'StuckFaultDefinition' AND obj_guid = OLD.fd_guid;

CREATE TABLE fault_statuses (
       fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
       status VARCHAR(2) NOT NULL, -- The last defined status
       initial_status VARCHAR(2),  -- The first defined status
       description TEXT NOT NULL,
       initial_description TEXT,
       is_built_in BOOL NOT NULL DEFAULT (true), -- When false, it's a user-defined status
       weight FLOAT8 DEFAULT (0.0),
       fault_status_id SERIAL NOT NULL,
       PRIMARY KEY (fc_guid, status)
);

CREATE TABLE fault_status_groups (
       fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
       group_name VARCHAR(2) NOT NULL, -- The last defined group name
       initial_group_name VARCHAR(2),  -- The first defined group name
       description TEXT NOT NULL,
       initial_description TEXT,
       is_built_in BOOL NOT NULL DEFAULT (true),
       fault_status_group_id SERIAL NOT NULL,
       PRIMARY KEY (fc_guid, group_name)
);

CREATE TABLE fault_status_group_members (
       fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
       group_name VARCHAR(2) NOT NULL,
       status VARCHAR(2) NOT NULL,
       fault_status_group_member_id SERIAL NOT NULL,
       FOREIGN KEY (fc_guid, group_name) REFERENCES fault_status_groups(fc_guid, group_name),
       FOREIGN KEY (fc_guid, status) REFERENCES fault_statuses(fc_guid, status)
);

CREATE TABLE selected_statuses (
       fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
       status VARCHAR(2) NOT NULL,
       selected_status_id SERIAL NOT NULL,
       FOREIGN KEY (fc_guid, status) REFERENCES fault_statuses(fc_guid, status)
);

CREATE TABLE promotion_table (
       fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
       old_status VARCHAR(2) NOT NULL,
       current_status VARCHAR(2) NOT NULL,
       new_status VARCHAR(2) NOT NULL,
       is_built_in BOOL DEFAULT (false),
       promotion_table_id SERIAL NOT NULL,
       PRIMARY KEY (fc_guid, old_status, current_status)
);

CREATE TABLE coverage_equations (
       fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
       name TEXT NOT NULL,
       equation TEXT,
       coverage_equation_id SERIAL NOT NULL,
       PRIMARY KEY (fc_guid, name)
);


-------------  Hierarchy --------------


-- added in v15.12
CREATE TABLE design_hierarchy (
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE, -- which campaign this belongs to
    scope_location_id INTEGER NOT NULL,
    nb_faults BIGINT,
    nb_strobes INTEGER,
    PRIMARY KEY (fc_guid, scope_location_id) -- fc_guid must be PRIMARY because partitioned
) 
PARTITION BY LIST (fc_guid);


-------------  Failure Modes --------------


CREATE TABLE failure_mode_names (
       name_id SERIAL PRIMARY KEY,
       name TEXT NOT NULL UNIQUE,
       last_version INTEGER DEFAULT 1
);

CREATE TABLE failure_modes (
       fm_guid BIGINT NOT NULL PRIMARY KEY,
       name_id INTEGER NOT NULL REFERENCES failure_mode_names,
       version INTEGER NOT NULL CHECK (version > 0),                  -- The version of default FM is the same as its FC's.
       creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW()),
       -- added in version 11
       -- is not NULL for DEFAULT FMs (belonging to FCs)
       fc_guid BIGINT REFERENCES fault_campaigns ON DELETE CASCADE,
       UNIQUE (name_id, version)
);


-- added in version 12
-- delete from GUID catalog when a FM is deleted
CREATE RULE delete_fm_from_catalog AS ON DELETE TO failure_modes DO
    DELETE FROM objects_with_guid WHERE obj_type = 'FailureMode' AND obj_guid = OLD.fm_guid;


-- modified in version 6
CREATE VIEW failure_modes_view AS
SELECT fm_guid, name_id, name, version
FROM failure_modes LEFT OUTER JOIN failure_mode_names
USING (name_id)
ORDER BY name, version DESC; -- sort out by name not name_id


-- Many to many relationship between FMs and Faults
CREATE TABLE fd_to_fm_assignments (
-- If a fault definition has multiple failure-modes, this table has
-- multiple entries with the same fm_assignment_id but different fm_guids:
    fm_assignment_id INTEGER NOT NULL, -- starts at 1, 0 means an Empty assignment
    fm_guid BIGINT NOT NULL REFERENCES failure_modes ON DELETE CASCADE,
    UNIQUE (fm_assignment_id, fm_guid)
);

-- Many to many relationship between FC and FM (including DEFAULT FMs)
CREATE TABLE fc_to_fm_relation (
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
    fm_guid BIGINT NOT NULL REFERENCES failure_modes ON DELETE CASCADE,
    num_potential_faults BIGINT,                                     -- Used to storing total number of faults without sampling
    PRIMARY KEY (fc_guid, fm_guid)
);

-- number of faults per fm_assignment_id per FC
CREATE TABLE fm_assignments_fault_count (
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
    fm_assignment_id INTEGER NOT NULL,
    fault_count BIGINT NOT NULL, -- only monopoint and main of multi-point faults
    fault_object_count BIGINT NOT NULL, -- all fault objects: include sub-faults
    UNIQUE(fc_guid, fm_assignment_id)
);

------------- Safety Mechanisms --------------


CREATE TABLE safety_mechanism_names (
       name_id SERIAL PRIMARY KEY,
       name TEXT NOT NULL UNIQUE,
       last_version INTEGER DEFAULT 1
);

CREATE TABLE safety_mechanisms (
       sm_guid BIGINT NOT NULL PRIMARY KEY,
       name_id INTEGER REFERENCES safety_mechanism_names,  -- If NULL, it is a default SM of some FM (ref in fm_to_sm_relation table)
       version INTEGER NOT NULL CHECK (version > 0),       -- The version of default SM (i.e. OPs directly inside FM or unnamed SM)
                                                           -- is the same as its FM's.
       creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW()),
       -- added in version 11
       -- is not NULL for nameless SMs (belonging to FMs)
       fm_guid BIGINT REFERENCES failure_modes (fm_guid) ON DELETE CASCADE, 
       UNIQUE (name_id, version)
);

-- added in version 12
-- delete from GUID catalog when a SM is deleted
CREATE RULE delete_sm_from_catalog AS ON DELETE TO safety_mechanisms DO
    DELETE FROM objects_with_guid WHERE obj_type = 'SafetyMechanism' AND obj_guid = OLD.sm_guid;

-- Many to many relationship between FM (all FMs) and SM (including unnamed SMs)
CREATE TABLE fm_to_sm_relation (
       fm_guid BIGINT NOT NULL REFERENCES failure_modes ON DELETE CASCADE,
       sm_guid BIGINT NOT NULL REFERENCES safety_mechanisms ON DELETE CASCADE,
       PRIMARY KEY (fm_guid, sm_guid)
);

-- Many to many relationship between FC and named SM (unused SMs defined through the FC)
CREATE TABLE fc_to_sm_relation (
       fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
       sm_guid BIGINT NOT NULL REFERENCES safety_mechanisms ON DELETE CASCADE,
       PRIMARY KEY (fc_guid, sm_guid)
);

-- modified in version 6
CREATE VIEW safety_mechanisms_view AS
SELECT sm_guid, name_id, name, version
FROM safety_mechanisms LEFT OUTER JOIN safety_mechanism_names
USING (name_id)
ORDER BY name, version DESC;


---------------- Observation Points ----------------


-- modified in version 12
-- Observation points are always added to a FM (i.e. never inside an FC)
CREATE TABLE observation_points (
       op_guid BIGINT NOT NULL PRIMARY KEY,
       design_location_id INTEGER NOT NULL REFERENCES design_locations
);

-- added in version 12
-- delete from GUID catalog when a OP is deleted
CREATE RULE delete_op_from_catalog AS ON DELETE TO observation_points DO
    DELETE FROM objects_with_guid WHERE obj_type = 'ObservationPoint' AND obj_guid = OLD.op_guid;

-- Many to many relationship between FM and OP
CREATE TABLE fm_to_op_relation (
       fm_guid BIGINT NOT NULL REFERENCES failure_modes ON DELETE CASCADE,
       op_guid BIGINT NOT NULL REFERENCES observation_points ON DELETE CASCADE,
       PRIMARY KEY (fm_guid, op_guid)
);


------------------ Detection Points ----------------

-- modified in version 12
-- Detection points are always added to a SM (i.e. never inside an FC)
CREATE TABLE detection_points (
       dp_guid BIGINT NOT NULL PRIMARY KEY,
       design_location_id INTEGER NOT NULL REFERENCES design_locations
);

-- added in version 12
-- delete from GUID catalog when a DP is deleted
CREATE RULE delete_dp_from_catalog AS ON DELETE TO detection_points DO
    DELETE FROM objects_with_guid WHERE obj_type = 'DetectionPoint' AND obj_guid = OLD.dp_guid;

-- Many to many relationship between SM and DP
CREATE TABLE sm_to_dp_relation (
       sm_guid BIGINT NOT NULL REFERENCES safety_mechanisms ON DELETE CASCADE,
       dp_guid BIGINT NOT NULL REFERENCES detection_points ON DELETE CASCADE,
       PRIMARY KEY (sm_guid, dp_guid)
);


---------------- Generic Strobe Points ----------------

-- added in version 15.11.2
CREATE TABLE generic_strobes (
       gs_guid BIGINT NOT NULL PRIMARY KEY,
       design_location_id INTEGER NOT NULL REFERENCES design_locations
);

-- added in version 15.11.2
-- delete from GUID catalog when a GS is deleted
CREATE RULE delete_gs_from_catalog AS ON DELETE TO generic_strobes DO
    DELETE FROM objects_with_guid WHERE obj_type = 'GenericStrobe' AND obj_guid = OLD.gs_guid;

-- Many to many relationship between FM and GS
CREATE TABLE fm_to_gs_relation (
       fm_guid BIGINT NOT NULL REFERENCES failure_modes ON DELETE CASCADE,
       gs_guid BIGINT NOT NULL REFERENCES generic_strobes ON DELETE CASCADE,
       PRIMARY KEY (fm_guid, gs_guid)
);


----------   Testcases  -------------

-- modified in version 12
CREATE TABLE test_cases (
    tc_guid BIGINT NOT NULL PRIMARY KEY DEFAULT nextval('test_cases_seq'),
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
    name TEXT NOT NULL,
    -- renamed in version 6
    command TEXT,
    -- added in version 6
    description TEXT,
    arguments TEXT,
    prescript TEXT,
    postscript TEXT,
    host_group TEXT,
    max_faults_per_task BIGINT,-- holds NbOfFaultsT
    cpu_time_timeout BIGINT,   -- holds uint32 values
    wall_clock_timeout BIGINT, -- holds uint32 values
    -- added in version 11
    -- DUT can be NULL
    dut_path TEXT,
    UNIQUE (fc_guid, name)
);


-- added in version 12
-- delete from GUID catalog when a testcase is deleted
CREATE RULE delete_test_from_catalog AS ON DELETE TO test_cases DO
    DELETE FROM objects_with_guid WHERE obj_type = 'Testcase' AND obj_guid = OLD.tc_guid;


-- added in v15.8
CREATE TABLE test_case_default_status (
    tc_guid BIGINT PRIMARY KEY REFERENCES test_cases ON DELETE CASCADE,
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
    default_status VARCHAR(2) -- can be NULL
);

CREATE INDEX index_test_case_default_status_fc_guid_tc_guid ON test_case_default_status (fc_guid, tc_guid);

------------   StrobeList ----------


-- added in version 15.4
CREATE TABLE strobe_lists (
    sl_guid BIGINT NOT NULL PRIMARY KEY DEFAULT nextval('sl_guid_seq'),
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
    user_id INTEGER NOT NULL, -- can be 0 for system-created lists
    strobes VARCHAR, -- can be NULL, a ':' separated list of GUIDs of Obs/Det points
    UNIQUE (fc_guid, user_id)
);

-- delete from GUID catalog when a list is deleted
CREATE RULE delete_sl_from_catalog AS ON DELETE TO strobe_lists DO
    DELETE FROM objects_with_guid WHERE obj_type = 'StrobeList' AND obj_guid = OLD.sl_guid;



------------ StrobeActivity ----------


-- added in version 15.4
CREATE TABLE strobe_activities (
    sa_guid BIGINT NOT NULL PRIMARY KEY DEFAULT nextval('sa_guid_seq'),
    tc_guid BIGINT NOT NULL REFERENCES test_cases ON DELETE CASCADE,
    sl_guids VARCHAR,  -- can be NULL, a ',' separated list of GUIDs of strobe_lists(sl_guid)
    UNIQUE (tc_guid)
);

-- delete from GUID catalog when an activity is deleted
CREATE RULE delete_sa_from_catalog AS ON DELETE TO strobe_activities DO
    DELETE FROM objects_with_guid WHERE obj_type = 'StrobeActivity' AND obj_guid = OLD.sa_guid;


--------- Task ----------


-- Keep in sync with enum Task::State in include/task.hh:
-- added in version 8
CREATE TYPE task_state AS ENUM (
    -- don't include INVALID
    'NEW',
    'ACTIVE',
    'SUCCESS',
    'DELAYED',
    'CANCELED',
    'TIMEOUT',
    'MEMOUT',
    'FAILED'
);

-- added in version 12
CREATE TABLE tasks (
    task_guid BIGINT NOT NULL PRIMARY KEY DEFAULT nextval('task_guid_seq'),
    -- fc_guid can be NULL
    -- NO "ON DELETE CASCADE" !!!  This way the DB prevents us from deleting a FC if tasks exist
    fc_guid BIGINT REFERENCES fault_campaigns, 
    -- tc_guid can be NULL
    -- NO "ON DELETE CASCADE" !!!  This way the DB prevents us from deleting a Testcase if tasks exist
    tc_guid BIGINT REFERENCES test_cases,
    state task_state NOT NULL DEFAULT ('NEW'),
    command TEXT,
    prescript TEXT,
    postscript TEXT,
    work_dir TEXT, -- absolute path
    log_file TEXT  -- relative to work_dir or absolute
);

-- added in version 12
-- delete from GUID catalog when a task is deleted
CREATE RULE delete_task_from_catalog AS ON DELETE TO tasks DO
    DELETE FROM objects_with_guid WHERE obj_type = 'Task' AND obj_guid = OLD.task_guid;


-- added in version 8
-- list of 0 or more FMs per Task
CREATE TABLE task_to_fm_relation (
    task_guid BIGINT NOT NULL REFERENCES tasks (task_guid) ON DELETE CASCADE,
    -- NO "ON DELETE CASCADE" !!!  This way the DB prevents us from deleting a FM if task exist
    fm_guid BIGINT NOT NULL REFERENCES failure_modes (fm_guid),
    UNIQUE(task_guid, fm_guid)
);

-- added in version 8
-- list of 0 or more stand-alone Faults per Task
CREATE TABLE task_faults (
    task_guid BIGINT NOT NULL REFERENCES tasks (task_guid) ON DELETE CASCADE,
    -- no references to FC faults
    fid BIGINT NOT NULL CHECK (fid > 0),
    UNIQUE(task_guid, fid)
);

-- added in version 8
-- list of 0 or more fault ranges per Task
CREATE TABLE task_fault_ranges (
    task_guid BIGINT NOT NULL REFERENCES tasks (task_guid) ON DELETE CASCADE,
    -- no references to FC faults
    first_fid BIGINT NOT NULL CHECK (first_fid > 0),
    last_fid BIGINT NOT NULL CHECK (last_fid > 0),
    CHECK (first_fid <= last_fid),
    UNIQUE(task_guid, first_fid, last_fid)
);


--------- Events ----------


-- added in version 12
CREATE TYPE event_types AS ENUM(
    'USER', -- user defined
    'CREATED'
);

-- added in version 12
CREATE TABLE events (
    event_guid BIGINT NOT NULL PRIMARY KEY DEFAULT nextval('event_guid_seq'),
    type event_types NOT NULL,
    -- same name can be used any number of times
    name TEXT NOT NULL,
    tool fusa_tool NOT NULL,
    user_name TEXT NOT NULL,
    creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW())
);
-- added in version 12
CREATE INDEX index_events_type_name ON events (type, name);
CREATE INDEX index_events_timestamp ON events (creation_time);

-- added in version 12
-- delete from GUID catalog when an event is deleted
CREATE RULE delete_event_from_catalog AS ON DELETE TO events DO
    DELETE FROM objects_with_guid WHERE obj_type = 'Event' AND obj_guid = OLD.event_guid;

-- added in version 12
-- which object events are attached to
-- many to many relation (an event can be attached to many objects)
CREATE TABLE event_to_obj_relation (
    -- no need for index, is covered by the PRIMARY KEY() constraint below
    event_guid BIGINT NOT NULL REFERENCES events ON DELETE CASCADE,
    obj_guid BIGINT NOT NULL REFERENCES objects_with_guid ON DELETE CASCADE,
    -- this index supports an index-only scan on event_guid, so we don't need an index on event_guid
    PRIMARY KEY(event_guid, obj_guid)
);


--------- Result Context ----------


CREATE SEQUENCE result_contexts_id_seq AS INTEGER START 1;


-- added in v15.2
CREATE TABLE result_contexts (

    result_context_id INTEGER PRIMARY KEY DEFAULT nextval('result_contexts_id_seq'),

    -- the FC is not mandatory here, but it allows searching for existing results by FC
    fc_guid BIGINT NOT NULL REFERENCES fault_campaigns ON DELETE CASCADE,
    -- no REFERENCE, can be 0 (NULL entries are not equal to each other)
    fm_guid BIGINT NOT NULL,
    -- no REFERENCE, can be 0 (NULL entries are not equal to each other)
    tc_guid BIGINT NOT NULL,
    -- can be GLOBAL
    tool fusa_tool NOT NULL,
    
    -- start with FC,TC to search by TC
    UNIQUE (fc_guid, tc_guid, fm_guid, tool)
);

CREATE INDEX result_contexts_fm_guid_index ON result_contexts (fc_guid, fm_guid);

--------- Fault Test Results ----------


CREATE TYPE test_result AS ENUM ( -- keep in synch with Testcase::TestResult::Type in test.hh
       -- don't include INVALID
       'NOT_EXECUTED',
       'PASSED',
       'TEST_FAILED',
       'TEST_ERROR',
       'PROMOTION_ERROR',   -- Test passed, but there was an error updating promoted status
       'INVALID_FAULT_ID',  -- Test passed, but the fault could not be found in the database
                            -- Promoted status not modified (since it does not exist).
       'INCONSISTENT_RESULT'-- Test passed, but the result is inconsistent, e.g. fid points to a collapsed fault
                            -- AND the status is different from the test result for its latest prime fault
                            -- Note: To see which result is inconsistent, readFaultTestResults() API is preferred since
                            -- reading tool/global collapsed result might not be inconsistent due to promotion.
);

-- modified in version 15.6
CREATE TABLE test_results (
    tr_id BIGINT NOT NULL DEFAULT nextval('tr_guid_seq'),

    -- no REFERENCE partitions ensure this
    fc_guid BIGINT NOT NULL,

    -- no REFERENCES result_contexts(result_context_id)
    result_context_id INTEGER NOT NULL,

    fid BIGINT NOT NULL,
    status VARCHAR(2) NOT NULL,

    -- up to 126 byte strings are small on disk
    -- <start_time> <start_unit>:<end_time> <end_unit>
    activation_time VARCHAR(126), -- can be NULL

    result test_result NOT NULL DEFAULT ('NOT_EXECUTED'), -- did the test run/pass/fail/error ?

    -- added in v15.5
    has_extension boolean DEFAULT FALSE, -- has an entry in test_results_extension

    creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW()),
    -- added in v15.1
    PRIMARY KEY (fc_guid, tr_id) -- fc_guid must be PRIMARY because partitioned
)
-- added in v15.1
PARTITION BY LIST (fc_guid);

-- default partition to support old-style projects without user groups
--CREATE TABLE test_results_default PARTITION OF test_results DEFAULT;

CREATE UNIQUE INDEX test_results_uniqueness_index ON test_results (fc_guid, result_context_id, fid);


-- added in v15.5
CREATE TABLE test_results_extension (
    fc_guid BIGINT, -- NOT NULL because PRIMARY KEY
 
    -- no REFERENCES to test_results : too slow on writing
    tr_id BIGINT, -- NOT NULL because PRIMARY KEY
    
    -- a generic field to store various data
    -- values separated with '|'
    -- blocking_reasons:  br:<length>:< <length>:<value>:<length>:<value>:... >
    -- controllability_reasons :  cr:<length>:< <length>:<value>:<length>:<value>:... >
    -- obs:<length>:<GUID>:...:<GUID>:t:<obs_time> <obs_unit>
    -- det:<length>:<GUID>:...:t:<det_time> <det_unit>
    -- err:<length>:<error message>
    -- can be NULL
    text_ext TEXT,                                                                    

    -- <length>:<key>:<length>:<value>|<length>:<key>:|<length><key>:<length><value>
    -- can be NULL
    attributes TEXT,

    PRIMARY KEY (fc_guid, tr_id) -- fc_guid must be PRIMARY because partitioned
)
PARTITION BY LIST (fc_guid);


CREATE VIEW debug_test_results_view AS
SELECT tr_id,
  fid,
  (SELECT tool FROM result_contexts AS rc WHERE rc.result_context_id = result_context_id) AS "tool",
  (SELECT name FROM fault_campaign_names
    WHERE name_id = (SELECT name_id FROM fault_campaigns AS fcs
      WHERE fcs.fc_guid = fc_guid)) AS "Campaign",
  (SELECT name FROM failure_mode_names
    WHERE name_id = (SELECT name_id FROM failure_modes AS fms
      WHERE fms.fm_guid = (SELECT fm_guid FROM result_contexts AS rc 
        WHERE rc.result_context_id = result_context_id))) AS "Failure Mode",
  (SELECT name from test_cases WHERE test_cases.tc_guid = (SELECT tc_guid FROM result_contexts AS rc 
    WHERE rc.result_context_id = result_context_id)) AS "Test",
  status,
  to_char(creation_time, 'YYYY-MM-DD HH24:MI:SS') AS "Created"
  FROM test_results AS tr
  ORDER BY fid, tool, tr_id;


-- prime_fault_index can be NULL if the fault does not exist !!!
CREATE VIEW test_results_view AS
SELECT test_results.*, fault_definitions.prime_fault_index, true AS user_created
FROM test_results LEFT JOIN fault_definitions
-- modified in version 13
USING (fid, fc_guid)
-- return results for inexisting faults and prime fault results only
WHERE fault_definitions.fd_guid IS NULL OR fault_definitions.sub_fault_index < 1;

-- create all possible collapsed results for existing prime results
CREATE VIEW collapsed_results AS
SELECT tr_id, test_results.fc_guid, result_context_id, fault_definitions.fid, status,
  activation_time, 
  result, has_extension, creation_time, prime_fault_index
FROM fault_definitions INNER JOIN test_results 
ON fault_definitions.prime_fault_index = test_results.fid AND fault_definitions.fc_guid = test_results.fc_guid;

CREATE VIEW exclusive_collapsed_results AS
SELECT b.*, false AS user_created
FROM test_results AS a RIGHT JOIN collapsed_results AS b 
-- modified in version 13
USING(result_context_id, fid)
WHERE a.tr_id IS NULL;

-- both real results + virtual collapsed results
CREATE VIEW all_test_results_view AS
SELECT * FROM test_results_view
UNION ALL
SELECT * FROM exclusive_collapsed_results;

CREATE OR REPLACE FUNCTION delete_from_test_results_view()
    RETURNS TRIGGER AS
$BODY$ BEGIN
       DELETE FROM test_results WHERE test_results.tr_id = OLD.tr_id;
       RETURN OLD;
END; $BODY$ LANGUAGE plpgsql;

CREATE TRIGGER delete_test_results INSTEAD OF DELETE ON test_results_view FOR EACH ROW EXECUTE PROCEDURE delete_from_test_results_view(); -- INSTEAD OF only allows row level trigger. When we use BEFORE/AFTER, we cannot return number of modified rows (since we have to return NULL).


--------- Promoted Fault Test Results ----------


-- added in version 15.7
-- per FM promotion over all available raw results
CREATE TABLE promoted_test_results (
    -- no REFERENCES result_contexts(result_context_id)
    -- PARTITION key, partitions ensure proper usage
    result_context_id INTEGER NOT NULL,

    fid BIGINT NOT NULL,

    -- current status
    -- "  " (invalid status) if error during simulation or promotion
    status VARCHAR(2) NOT NULL,

    -- filled for all faults, is 0 or > 0
    -- is 0 for:
    --   primes without collapsed or whose collapsed are not in this FM
    --   collapsed whose primes are not in this FM
    collapsed_list_id INTEGER NOT NULL,

    -- is FALSE for collapsed even if its prime is not in the FM
    is_prime BOOL NOT NULL,

    -- contains control data
    -- Formats:
    --   <init status> : init status of the fault (prime) or collapsed with a copy of its prime init status
    --   <init status>:r<winning_rid> : a valid status without history
    --   <init status>:r<winning_rid>:<status> r<tr_guid> t<tc_guid>:<status> r<tr_guid> t<tc_guid>:...
    -- <winning_rid> can be 0
    history TEXT NOT NULL,

    -- promoted_test_results_control.version_counter when the raw was last evaluated
    -- 0 if status == history AND there are no tests with default statuses in the FC
    -- -1 : out of date
    version_counter INTEGER NOT NULL,

    PRIMARY KEY (result_context_id, fid) -- result_context_id must be PRIMARY because partitioned
)
PARTITION BY LIST (result_context_id);

CREATE INDEX promoted_test_results_collapsed_list_id_index ON promoted_test_results (collapsed_list_id, is_prime);
CREATE INDEX promoted_test_results_status_index ON promoted_test_results (status);
CREATE INDEX promoted_test_results_version_counter_index ON promoted_test_results (version_counter);


CREATE TABLE promoted_test_results_control (

    result_context_id INTEGER PRIMARY KEY, -- NOT NULL

    -- is the promoted_test_results(result_context_id) partition up to date
    up_to_date BOOLEAN NOT NULL,

    -- GUIDs of testcases of promoted results
    -- <guid>:<guid>:...
    -- can be NULL: means init status (no tests promoted)
    testcases TEXT, 
    
    -- GUIDs of erased testcases (among those listed in 'testcases')
    -- <guid>:<guid>:...
    -- can be NULL: no erased tests (results are valid)
    erased_testcases TEXT,

    -- incremented at every partition change or if must be re-evaluated
    -- value: -3..xx
    -- -3 : empty : promoted_test_results partition is empty
    -- -2 : out of sync : promoted_test_results is NOT initialized but there were raw results for it
    -- -1 : out of sync : promoted_test_results is initialized, there were raw results for it but the table did not get these results
    --  0 : initialized, FC does not have tests (and thus results)
    --  1.. : valid version numbers
    version_counter INTEGER NOT NULL
);

--------- Result Summary ----------

CREATE SEQUENCE results_summaries_id_seq AS INTEGER START 1;


-- added in v15.2
CREATE TABLE results_summaries (

    -- result summaries have no GUID
    summary_id INTEGER NOT NULL DEFAULT nextval('results_summaries_id_seq'), -- NOT NULL because PRIMARY KEY

    -- no REFERENCE, partitions ensure this
    fc_guid BIGINT NOT NULL,

    design_location_id INTEGER NOT NULL REFERENCES design_locations(design_location_id),

    result_context_id INTEGER NOT NULL REFERENCES result_contexts(result_context_id) ON DELETE CASCADE,

    -- concatenated list of 2 letter statuses, up to 1000 statuses * 2 = 2000
    statuses VARCHAR(2700) NOT NULL,
    -- a ':' separated list of hex values, up to 1000 counters * (16 + 1) = 17000
    counters VARCHAR(23000) NOT NULL,

    creation_time TIMESTAMPTZ NOT NULL DEFAULT (NOW()),

    -- fc_guid must be PRIMARY because partitioned
    PRIMARY KEY (fc_guid, summary_id),

    UNIQUE(fc_guid, design_location_id, result_context_id)
)
PARTITION BY LIST (fc_guid);

CREATE INDEX results_summaries_result_context_id_index ON results_summaries (fc_guid, result_context_id);

