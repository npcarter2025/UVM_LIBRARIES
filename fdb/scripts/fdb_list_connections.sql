-- SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work
-- of Synopsys, Inc., and is fully protected under copyright and trade
-- secret laws. You may not view, use, disclose, copy, or distribute
-- this file or any information contained herein except pursuant to a
-- valid written license from Synopsys.

\set ON_ERROR_STOP on

SELECT 
    application_name as "client",
    pid,
    usename as "user",
    client_hostname as "hostname",
    datname as "project",
    to_char(backend_start, 'YYYY-MM-DD HH24:MI:SS') AS "connection start",
    to_char(query_start, 'YYYY-MM-DD HH24:MI:SS') AS "query start",
    query
FROM pg_stat_activity
WHERE query NOT LIKE '%pg_stat_activity%'
AND backend_type = 'client backend';
