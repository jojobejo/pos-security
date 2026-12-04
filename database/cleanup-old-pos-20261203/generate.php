<?php
// File generation only: does not connect to or mutate any database.
if(PHP_SAPI!=='cli')exit(1);
$csv=fopen(__DIR__.'/dependency-audit.csv','r');$head=fgetcsv($csv);$plan=[];
while($row=fgetcsv($csv))$plan[]=array_combine($head,$row);
$schema='u676129830_karismaerp';
function existsTable($table){return "(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$table' AND TABLE_TYPE='BASE TABLE')";}
function guard($condition,$message){return "IF $condition THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='$message'; END IF;\n";}
function procedure($name,$body){
 global $schema;
 // Remove only this package's routine and session-local scratch tables.
 // Never remove backups, source tables, or dependency/approval guards.
 if(!in_array($name,['pos_cleanup_20261203_backup','pos_cleanup_20261203_drop','pos_cleanup_20261203_restore'],true))throw new RuntimeException('Unexpected cleanup routine');
 $temporary="DROP TEMPORARY TABLE IF EXISTS cleanup_pos_plan,cleanup_restore_plan;";
 return "USE `$schema`;\n-- Retry-safe routine replacement; does not drop any data table.\nDROP PROCEDURE IF EXISTS `$name`;\nDELIMITER \$\$\nCREATE PROCEDURE `$name`()\nBEGIN\nDECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; $temporary RESIGNAL; END;\n$temporary\n$body\n$temporary\nEND\$\$\nCALL `$name`()\$\$\nDROP PROCEDURE IF EXISTS `$name`\$\$\nDELIMITER ;\n";
}
$setup="CREATE TEMPORARY TABLE cleanup_pos_plan(old_name VARCHAR(64) PRIMARY KEY,new_name VARCHAR(64),backup_name VARCHAR(64),selected_for_drop TINYINT NOT NULL,code_reference_blocked TINYINT NOT NULL);\nINSERT INTO cleanup_pos_plan VALUES\n";
$values=[];$audit="-- Metadata inspection only. TABLE_ROWS is approximate, not proof of equality/usage.\nUSE `$schema`;\n";
$backupGuard='';$create='';$copy='';$dropGuard='';$restoreGuard='';$restore='';
$allow=[];
foreach($plan as $row){
 $old=$row['source'];$new=$row['target'];
 if(in_array($old,['tb_user','tb_users','tb_karyawan'],true))throw new RuntimeException('Protected table in plan');
 $allow[]="'$old'";$bkp='bkp_pos_cleanup_20261203_'.substr($old,3);
 $values[]="('$old','$new','$bkp',0,1)";
 $audit.="SELECT '$old' AS source_table,'$new' AS replacement_table,'BLOCKED: code references require production review' AS code_audit_status;\nSELECT TABLE_NAME,TABLE_TYPE,ENGINE,TABLE_ROWS FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME IN ('$old','$new','$bkp');\n";
 $audit.="SELECT 'FOREIGN_KEY' AS dependency,TABLE_SCHEMA,TABLE_NAME,CONSTRAINT_NAME FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$old' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='$old');\n";
 $audit.="SELECT 'VIEW' AS dependency,TABLE_NAME FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND LOCATE('$old',LOWER(VIEW_DEFINITION))>0;\nSELECT 'TRIGGER' AS dependency,TRIGGER_NAME FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND (EVENT_OBJECT_TABLE='$old' OR LOCATE('$old',LOWER(ACTION_STATEMENT))>0);\nSELECT 'ROUTINE' AS dependency,ROUTINE_NAME FROM information_schema.ROUTINES WHERE ROUTINE_SCHEMA=DATABASE() AND LOCATE('$old',LOWER(ROUTINE_DEFINITION))>0;\nSELECT 'EVENT' AS dependency,EVENT_NAME FROM information_schema.EVENTS WHERE EVENT_SCHEMA=DATABASE() AND LOCATE('$old',LOWER(EVENT_DEFINITION))>0;\n";
 $backupGuard.=guard(existsTable($old).'<>1','Source missing '.$old);
 $backupGuard.=guard("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$bkp')<>0",'Backup exists; do not overwrite');
 $backupGuard.=guard("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$old' AND ENGINE='InnoDB')<>1",'InnoDB required for snapshot');
 $backupGuard.=guard("(SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$old' AND EXTRA LIKE '%GENERATED%')>0",'Generated columns require explicit backup mapping');
 $create.="CREATE TABLE `$bkp` LIKE `$old`;\n";$copy.="INSERT INTO `$bkp` SELECT * FROM `$old`;\n";
 $dropGuard.="IF EXISTS(SELECT 1 FROM cleanup_pos_plan WHERE old_name='$old' AND selected_for_drop=1) THEN\n";
 foreach([$old,$new,$bkp] as $table)$dropGuard.=guard(existsTable($table).'<>1','Source/replacement/backup missing');
 // Full byte comparisons via indexed primary-key join; do not rely on row counts alone.
 $dropGuard.=guard("(SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$old' AND CONSTRAINT_NAME='PRIMARY')=0",'Primary key required for exact comparison');
 foreach([$new,$bkp] as $other){
  $dropGuard.=guard("(SELECT COUNT(*) FROM information_schema.COLUMNS s LEFT JOIN information_schema.COLUMNS t ON t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='$other' AND t.COLUMN_NAME=s.COLUMN_NAME WHERE s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='$old' AND t.COLUMN_NAME IS NULL)>0",'Source column missing from target/backup');
  $dropGuard.="SELECT GROUP_CONCAT(CONCAT('t.`',REPLACE(COLUMN_NAME,'`','``'),'` = s.`',REPLACE(COLUMN_NAME,'`','``'),'`') ORDER BY ORDINAL_POSITION SEPARATOR ' AND ') INTO @cleanup_pk FROM information_schema.KEY_COLUMN_USAGE WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$old' AND CONSTRAINT_NAME='PRIMARY';\n";
  $dropGuard.="SELECT GROUP_CONCAT(CONCAT('(BINARY t.`',REPLACE(COLUMN_NAME,'`','``'),'` <=> BINARY s.`',REPLACE(COLUMN_NAME,'`','``'),'`)') ORDER BY ORDINAL_POSITION SEPARATOR ' AND ') INTO @cleanup_cols FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$old';\n";
  $dropGuard.="SET @cleanup_sql=CONCAT('SELECT COUNT(*) INTO @cleanup_diff FROM `$old` s WHERE NOT EXISTS (SELECT 1 FROM `$other` t WHERE ',@cleanup_pk,' AND ',@cleanup_cols,')');\nPREPARE cleanup_stmt FROM @cleanup_sql; EXECUTE cleanup_stmt; DEALLOCATE PREPARE cleanup_stmt;\n";
  $dropGuard.=guard('@cleanup_diff<>0','Source rows differ from replacement/backup; reconcile first');
 }
 $dropGuard.="END IF;\n";
 // Restore missing tables only, never overwrite an existing source table.
 $restoreGuard.="IF ".existsTable($old)."=0 AND ".existsTable($bkp)."=1 THEN\n";
 $restoreGuard.=guard("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$old')>0",'Source name occupied by non-table object');
 $restoreGuard.="END IF;\n";
 $restore.="IF (SELECT restore_it FROM cleanup_restore_plan WHERE old_name='$old')=1 THEN CREATE TABLE `$old` LIKE `$bkp`; END IF;\n";
}
$setup.=implode(",\n",$values).";\n";
$protected="'tb_user','tb_users','tb_karyawan'";
$body="SET SESSION group_concat_max_len=65535;\n".$setup;
$body.=guard('(SELECT COUNT(*) FROM cleanup_pos_plan WHERE selected_for_drop=1)=0','No approved tables: all 23 have code-reference blockers; audit production first');
$body.=guard("EXISTS(SELECT 1 FROM cleanup_pos_plan WHERE selected_for_drop=1 AND (code_reference_blocked<>0 OR old_name IN ($protected) OR old_name NOT IN (".implode(',',$allow).")))",'Blocked/protected/non-whitelisted table selected');
$body.=guard("EXISTS(SELECT 1 FROM cleanup_pos_plan p JOIN information_schema.KEY_COLUMN_USAGE k ON ((k.TABLE_SCHEMA=DATABASE() AND k.TABLE_NAME=p.old_name AND k.REFERENCED_TABLE_NAME IS NOT NULL) OR (k.REFERENCED_TABLE_SCHEMA=DATABASE() AND k.REFERENCED_TABLE_NAME=p.old_name)) WHERE p.selected_for_drop=1)",'Foreign-key dependency found; do not drop');
$body.=guard("EXISTS(SELECT 1 FROM cleanup_pos_plan p JOIN information_schema.TRIGGERS t ON t.TRIGGER_SCHEMA=DATABASE() AND (t.EVENT_OBJECT_TABLE=p.old_name OR LOCATE(p.old_name,LOWER(t.ACTION_STATEMENT))>0) WHERE p.selected_for_drop=1)",'Trigger dependency found; do not drop');
$body.=guard("EXISTS(SELECT 1 FROM cleanup_pos_plan p JOIN information_schema.VIEWS v ON v.TABLE_SCHEMA=DATABASE() AND LOCATE(p.old_name,LOWER(v.VIEW_DEFINITION))>0 WHERE p.selected_for_drop=1)",'View dependency found; do not drop');
$body.=guard("EXISTS(SELECT 1 FROM cleanup_pos_plan p JOIN information_schema.ROUTINES r ON r.ROUTINE_SCHEMA=DATABASE() AND r.ROUTINE_NAME NOT LIKE 'pos_cleanup_20261203_%' AND LOCATE(p.old_name,LOWER(r.ROUTINE_DEFINITION))>0 WHERE p.selected_for_drop=1)",'Routine dependency found; do not drop');
$body.=guard("EXISTS(SELECT 1 FROM cleanup_pos_plan p JOIN information_schema.EVENTS e ON e.EVENT_SCHEMA=DATABASE() AND LOCATE(p.old_name,LOWER(e.EVENT_DEFINITION))>0 WHERE p.selected_for_drop=1)",'Scheduled event dependency found; do not drop');
$body.=guard("EXISTS(SELECT 1 FROM information_schema.ROUTINES WHERE ROUTINE_SCHEMA=DATABASE() AND ROUTINE_DEFINITION IS NULL) OR EXISTS(SELECT 1 FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND VIEW_DEFINITION IS NULL)",'Dependency definitions unavailable; DBA visibility required');
$body.=$dropGuard;
$body.="SELECT GROUP_CONCAT(CONCAT('`',old_name,'`') ORDER BY old_name SEPARATOR ',') INTO @cleanup_drop_list FROM cleanup_pos_plan WHERE selected_for_drop=1;\nSET @cleanup_sql=CONCAT('DROP TABLE ',@cleanup_drop_list);\nPREPARE cleanup_stmt FROM @cleanup_sql; EXECUTE cleanup_stmt; DEALLOCATE PREPARE cleanup_stmt;\nDROP TEMPORARY TABLE cleanup_pos_plan;\n";
file_put_contents(__DIR__.'/00_audit_production.sql',$audit."SELECT ROUTINE_NAME FROM information_schema.ROUTINES WHERE ROUTINE_SCHEMA=DATABASE() AND ROUTINE_DEFINITION IS NULL;\n");
file_put_contents(__DIR__.'/01_backup.sql',procedure('pos_cleanup_20261203_backup',$backupGuard.$create."START TRANSACTION WITH CONSISTENT SNAPSHOT;\n".$copy."COMMIT;\nSELECT 'Backup copies created; source tables unchanged' AS result;\n"));
file_put_contents(__DIR__.'/02_drop_guarded.sql',"-- DISABLED BY DEFAULT: all candidates are blocked by code references.\n-- selected_for_drop=0,code_reference_blocked=1. Do not change without audited production release.\n-- Maintenance, verified off-server dump and same-session locks are required. DDL is irreversible.\n".procedure('pos_cleanup_20261203_drop',$body));
$restoreBody=$restoreGuard."CREATE TEMPORARY TABLE cleanup_restore_plan(old_name VARCHAR(64) PRIMARY KEY,restore_it TINYINT);\n";
foreach($plan as $row){$old=$row['source'];$bkp='bkp_pos_cleanup_20261203_'.substr($old,3);$restoreBody.="INSERT INTO cleanup_restore_plan VALUES('$old',IF(".existsTable($old).'=0 AND '.existsTable($bkp)."=1,1,0));\n";}
$restoreBody.=$restore."START TRANSACTION;\n";
foreach($plan as $row){$old=$row['source'];$bkp='bkp_pos_cleanup_20261203_'.substr($old,3);$restoreBody.="IF (SELECT restore_it FROM cleanup_restore_plan WHERE old_name='$old')=1 THEN INSERT INTO `$old` SELECT * FROM `$bkp`; END IF;\n";}
$restoreBody.="COMMIT;\nSELECT old_name,IF(restore_it=1,'RESTORED_FROM_BACKUP','SKIPPED_EXISTING_OR_NO_BACKUP') AS result FROM cleanup_restore_plan;\nDROP TEMPORARY TABLE cleanup_restore_plan;\n";
file_put_contents(__DIR__.'/03_rollback_restore_missing.sql',procedure('pos_cleanup_20261203_restore',$restoreBody));
echo 'Generated '.count($plan)." candidate audit/backup/guarded-drop/rollback files; 0 approved for deletion. No database connection.\n";
