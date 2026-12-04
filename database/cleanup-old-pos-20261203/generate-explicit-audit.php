<?php
// Generates read-only SQL only; no database connection.
if(PHP_SAPI!=='cli')exit(1);
$handle=fopen(__DIR__.'/dependency-audit.csv','r');$header=fgetcsv($handle);$rows=[];
while($row=fgetcsv($handle))$rows[]=array_combine($header,$row);
$selects=[];
foreach($rows as $r){
 if(in_array($r['source'],['tb_user','tb_users','tb_karyawan'],true))throw new RuntimeException('Protected candidate');
 if(!preg_match('/^tb_[a-z0-9_]+$/D',$r['source'])||!preg_match('/^hrdga_[a-z0-9_]+$/D',$r['target']))throw new RuntimeException('Invalid mapping');
 $selects[]="SELECT '{$r['source']}' AS old_name,'{$r['target']}' AS new_name";
}
$plan="(\n".implode("\nUNION ALL\n",$selects)."\n) p";
$boundary="CONCAT('(^|[^[:alnum:]_])',p.old_name,'([^[:alnum:]_]|$)')";
$head="-- READ-ONLY AUDIT. No USE/DATABASE() dependency; every target schema is explicit.\n-- No account tables are audit candidates. No DROP/ALTER/INSERT/UPDATE/DELETE is executed.\n-- Empty results NEVER prove that application code/cron does not use a table.\n";
$sql=$head.<<<'SQL'
SELECT 'u676129830_karismaerp' AS audited_schema,DATABASE() AS connection_default_schema,
 CURRENT_USER() AS metadata_reader,VERSION() AS server_version,UTC_TIMESTAMP() AS audit_utc;
-- This result must show SCHEMA_VISIBLE. Otherwise stop: missing privileges/schema.
SELECT 'SCHEMA_VISIBILITY' AS check_name,
 CASE WHEN COUNT(*)=1 THEN 'SCHEMA_VISIBLE' ELSE 'NOT_VISIBLE_OR_MISSING: STOP' END AS result
 FROM information_schema.SCHEMATA WHERE SCHEMA_NAME='u676129830_karismaerp';
SQL;
$sql.="\n-- 1. Old/replacement existence. Row counts below are estimates only.\nSELECT p.old_name,p.new_name,
CASE WHEN s.TABLE_NAME IS NULL THEN 'OLD_NOT_VISIBLE_OR_MISSING' ELSE 'OLD_EXISTS' END AS old_status,
CASE WHEN t.TABLE_NAME IS NULL THEN 'REPLACEMENT_NOT_VISIBLE_OR_MISSING' ELSE 'REPLACEMENT_EXISTS' END AS replacement_status,
s.TABLE_TYPE AS old_type,s.ENGINE AS old_engine,s.TABLE_ROWS AS approximate_old_rows,t.TABLE_ROWS AS approximate_new_rows
FROM $plan LEFT JOIN information_schema.TABLES s ON s.TABLE_SCHEMA='u676129830_karismaerp' AND s.TABLE_NAME=p.old_name
LEFT JOIN information_schema.TABLES t ON t.TABLE_SCHEMA='u676129830_karismaerp' AND t.TABLE_NAME=p.new_name ORDER BY p.old_name;\n";
$sql.="-- 2. Incoming foreign keys, including all accessible schemas.\nSELECT p.old_name,k.TABLE_SCHEMA AS consumer_schema,k.TABLE_NAME AS consumer_table,k.CONSTRAINT_NAME,k.COLUMN_NAME,k.REFERENCED_TABLE_SCHEMA,k.REFERENCED_TABLE_NAME,k.REFERENCED_COLUMN_NAME
FROM $plan JOIN information_schema.KEY_COLUMN_USAGE k ON k.REFERENCED_TABLE_SCHEMA='u676129830_karismaerp' AND k.REFERENCED_TABLE_NAME=p.old_name ORDER BY p.old_name,k.TABLE_SCHEMA,k.TABLE_NAME,k.ORDINAL_POSITION;\n";
$sql.="-- 3. Outgoing foreign keys from candidate tables.\nSELECT p.old_name,k.CONSTRAINT_NAME,k.COLUMN_NAME,k.REFERENCED_TABLE_SCHEMA,k.REFERENCED_TABLE_NAME,k.REFERENCED_COLUMN_NAME
FROM $plan JOIN information_schema.KEY_COLUMN_USAGE k ON k.TABLE_SCHEMA='u676129830_karismaerp' AND k.TABLE_NAME=p.old_name AND k.REFERENCED_TABLE_NAME IS NOT NULL ORDER BY p.old_name,k.CONSTRAINT_NAME,k.ORDINAL_POSITION;\n";
$sql.="-- 4. View text references. Cross-schema name matches need manual qualification review.\nSELECT p.old_name,v.TABLE_SCHEMA AS consumer_schema,v.TABLE_NAME AS consumer_view,
CASE WHEN v.TABLE_SCHEMA='u676129830_karismaerp' THEN 'TARGET_SCHEMA_TEXT_REFERENCE' ELSE 'POSSIBLE_CROSS_SCHEMA_REFERENCE: REVIEW' END AS finding
FROM $plan JOIN information_schema.VIEWS v ON LOWER(v.VIEW_DEFINITION) REGEXP $boundary ORDER BY p.old_name,v.TABLE_SCHEMA,v.TABLE_NAME;\n";
$sql.="-- 5. Triggers attached to candidates or referring to their names.\nSELECT p.old_name,t.TRIGGER_SCHEMA AS consumer_schema,t.TRIGGER_NAME,t.EVENT_OBJECT_SCHEMA,t.EVENT_OBJECT_TABLE,t.ACTION_TIMING,t.EVENT_MANIPULATION,
CASE WHEN t.EVENT_OBJECT_SCHEMA='u676129830_karismaerp' AND t.EVENT_OBJECT_TABLE=p.old_name THEN 'ATTACHED_TO_OLD_TABLE' ELSE 'TEXT_REFERENCE: CHECK SCHEMA' END AS finding
FROM $plan JOIN information_schema.TRIGGERS t ON (t.EVENT_OBJECT_SCHEMA='u676129830_karismaerp' AND t.EVENT_OBJECT_TABLE=p.old_name) OR LOWER(t.ACTION_STATEMENT) REGEXP $boundary ORDER BY p.old_name,t.TRIGGER_SCHEMA,t.TRIGGER_NAME;\n";
$sql.="-- 6. Stored routine references across accessible schemas. Installer scaffolding is labelled, not silently removed.\nSELECT p.old_name,r.ROUTINE_SCHEMA AS consumer_schema,r.ROUTINE_NAME,r.ROUTINE_TYPE,
CASE WHEN r.ROUTINE_SCHEMA='u676129830_karismaerp' AND r.ROUTINE_NAME LIKE 'pos_cleanup_20261203_%' THEN 'CLEANUP_PACKAGE_REFERENCE' ELSE 'POSSIBLE_CONSUMER: REVIEW' END AS finding
FROM $plan JOIN information_schema.ROUTINES r ON LOWER(r.ROUTINE_DEFINITION) REGEXP $boundary ORDER BY p.old_name,r.ROUTINE_SCHEMA,r.ROUTINE_NAME;\n";
$sql.="-- 7. Scheduled events, including disabled events which may be re-enabled.\nSELECT p.old_name,e.EVENT_SCHEMA AS consumer_schema,e.EVENT_NAME,e.STATUS,e.EVENT_TYPE,e.LAST_EXECUTED
FROM $plan JOIN information_schema.EVENTS e ON LOWER(e.EVENT_DEFINITION) REGEXP $boundary ORDER BY p.old_name,e.EVENT_SCHEMA,e.EVENT_NAME;\n";
$sql.=<<<'SQL'
-- 8. Visible but unreadable definitions: any returned row is an audit coverage gap.
-- Objects completely hidden by privileges will NOT be listed; DBA review remains required.
SELECT 'VIEW' AS object_type,TABLE_SCHEMA AS object_schema,TABLE_NAME AS object_name
FROM information_schema.VIEWS WHERE TABLE_SCHEMA='u676129830_karismaerp' AND (VIEW_DEFINITION IS NULL OR VIEW_DEFINITION='')
UNION ALL SELECT ROUTINE_TYPE,ROUTINE_SCHEMA,ROUTINE_NAME FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA='u676129830_karismaerp' AND (ROUTINE_DEFINITION IS NULL OR ROUTINE_DEFINITION='')
UNION ALL SELECT 'TRIGGER',TRIGGER_SCHEMA,TRIGGER_NAME FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA='u676129830_karismaerp' AND (ACTION_STATEMENT IS NULL OR ACTION_STATEMENT='')
UNION ALL SELECT 'EVENT',EVENT_SCHEMA,EVENT_NAME FROM information_schema.EVENTS
WHERE EVENT_SCHEMA='u676129830_karismaerp' AND (EVENT_DEFINITION IS NULL OR EVENT_DEFINITION='');
-- 9. Optional runtime-audit availability. Absence is NOT evidence of no usage.
SELECT TABLE_SCHEMA,TABLE_NAME FROM information_schema.TABLES
WHERE TABLE_SCHEMA='performance_schema' AND TABLE_NAME IN
('table_io_waits_summary_by_table','events_statements_summary_by_digest','metadata_locks') ORDER BY TABLE_NAME;
SELECT 'NOT_APPROVED_FOR_DROP' AS cleanup_decision,
 'Review dependencies, metadata permissions, deployed apps, external integrations and scheduled jobs before deletion' AS next_step;
SQL;
file_put_contents(__DIR__.'/00_audit_production_explicit.sql',$sql."\n");
$runtime=$head."-- OPTIONAL: run only if the listed performance_schema tables are available and readable.\n-- Counters may be reset/disabled or cover only a short window. Zero is not proof of disuse.\n";
$runtime.="SELECT p.old_name,s.COUNT_READ,s.COUNT_WRITE,s.COUNT_FETCH,s.COUNT_INSERT,s.COUNT_UPDATE,s.COUNT_DELETE
FROM $plan LEFT JOIN performance_schema.table_io_waits_summary_by_table s ON s.OBJECT_SCHEMA='u676129830_karismaerp' AND s.OBJECT_NAME=p.old_name ORDER BY p.old_name;\n";
$runtime.="SELECT p.old_name,d.SCHEMA_NAME,d.DIGEST,d.DIGEST_TEXT,d.COUNT_STAR,d.FIRST_SEEN,d.LAST_SEEN
FROM $plan JOIN performance_schema.events_statements_summary_by_digest d ON LOWER(d.DIGEST_TEXT) REGEXP $boundary
WHERE d.SCHEMA_NAME='u676129830_karismaerp' OR (d.SCHEMA_NAME IS NULL AND LOCATE('u676129830_karismaerp',LOWER(d.DIGEST_TEXT))>0)
ORDER BY p.old_name,d.LAST_SEEN DESC;\n";
$runtime.="SELECT p.old_name,m.OBJECT_SCHEMA,m.OBJECT_NAME,m.LOCK_TYPE,m.LOCK_DURATION,m.LOCK_STATUS,m.OWNER_THREAD_ID
FROM $plan JOIN performance_schema.metadata_locks m ON m.OBJECT_SCHEMA='u676129830_karismaerp' AND m.OBJECT_NAME=p.old_name ORDER BY p.old_name;\n";
file_put_contents(__DIR__.'/00b_runtime_usage_optional.sql',$runtime);
echo "Generated explicit-schema read-only audit and optional runtime usage SQL for ".count($rows)." candidates. No database connection.\n";
