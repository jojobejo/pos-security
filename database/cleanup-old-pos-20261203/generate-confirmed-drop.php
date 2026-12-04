<?php
// Generates a manually imported SQL artifact only. No database connection.
if(PHP_SAPI!=='cli')exit(1);
$csv=fopen(__DIR__.'/dependency-audit.csv','r');$head=fgetcsv($csv);$plan=[];
while($row=fgetcsv($csv))$plan[]=array_combine($head,$row);
if(count($plan)!==23)throw new RuntimeException('Expected exactly 23 candidates');
$schema='u676129830_karismaerp';$protected=['tb_user','tb_users','tb_karyawan'];$seen=[];
function failIf($condition,$message){return "IF $condition THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='$message'; END IF;\n";}
function existsBase($table){return "(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA='u676129830_karismaerp' AND TABLE_NAME='$table' AND TABLE_TYPE='BASE TABLE')";}
$guards='';$compare='';$drops=[];$literals=[];
foreach($plan as $r){
 $old=$r['source'];$new=$r['target'];$backup='bkp_pos_cleanup_20261203_'.substr($old,3);
 if(!preg_match('/^tb_[a-z0-9_]+$/D',$old)||in_array($old,$protected,true)||isset($seen[$old]))throw new RuntimeException('Unsafe drop scope');
 $seen[$old]=true;$drops[]="`$schema`.`$old`";$literals[]="'$old'";
 $guards.=failIf(existsBase($backup).'<>1','Missing backup '.$old);
 $guards.=failIf(existsBase($new).'<>1','Replacement table missing '.$new);
 $guards.=failIf("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME='$old' AND TABLE_TYPE<>'BASE TABLE')>0",'Source name is not a base table');
 $guards.=failIf("EXISTS(SELECT 1 FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA='$schema' AND TABLE_NAME='$old' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA='$schema' AND REFERENCED_TABLE_NAME='$old'))",'Foreign key dependency detected; stop');
 $guards.=failIf("EXISTS(SELECT 1 FROM information_schema.TRIGGERS WHERE EVENT_OBJECT_SCHEMA='$schema' AND EVENT_OBJECT_TABLE='$old')",'Source trigger needs separate verified backup/review');
 $compare.="-- Verify $old against its preserved production backup, not against evolving POS data.\nIF ".existsBase($old)."=1 THEN\n";
 $compare.=failIf("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME IN ('$old','$backup') AND ENGINE='InnoDB')<>2",'Source and backup must use InnoDB');
 $compare.=failIf("(SELECT COUNT(*) FROM `$schema`.`$old`)<>(SELECT COUNT(*) FROM `$schema`.`$backup`)",'Backup count differs '.$old);
 $compare.=failIf("(SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME='$old')<>(SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME='$backup')",'Backup column count differs '.$old);
 $compare.=failIf("EXISTS(SELECT 1 FROM information_schema.COLUMNS s LEFT JOIN information_schema.COLUMNS b ON b.TABLE_SCHEMA='$schema' AND b.TABLE_NAME='$backup' AND b.COLUMN_NAME=s.COLUMN_NAME WHERE s.TABLE_SCHEMA='$schema' AND s.TABLE_NAME='$old' AND (b.COLUMN_NAME IS NULL OR b.COLUMN_TYPE<>s.COLUMN_TYPE OR NOT(b.COLLATION_NAME<=>s.COLLATION_NAME)))",'Backup column definition differs '.$old);
 $compare.=failIf("(SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME='$old' AND CONSTRAINT_NAME='PRIMARY')=0",'Primary key required for verification');
 $compare.="SELECT GROUP_CONCAT(CONCAT('b.`',REPLACE(COLUMN_NAME,'`','``'),'` = s.`',REPLACE(COLUMN_NAME,'`','``'),'`') ORDER BY ORDINAL_POSITION SEPARATOR ' AND ') INTO @pos_drop_pk FROM information_schema.KEY_COLUMN_USAGE WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME='$old' AND CONSTRAINT_NAME='PRIMARY';\n";
 $compare.="SELECT GROUP_CONCAT(CONCAT('(BINARY b.`',REPLACE(COLUMN_NAME,'`','``'),'` <=> BINARY s.`',REPLACE(COLUMN_NAME,'`','``'),'`)') ORDER BY ORDINAL_POSITION SEPARATOR ' AND ') INTO @pos_drop_columns FROM information_schema.COLUMNS WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME='$old';\n";
 $compare.="SET @pos_drop_sql=CONCAT('SELECT COUNT(*) INTO @pos_drop_difference FROM `$schema`.`$old` s WHERE NOT EXISTS (SELECT 1 FROM `$schema`.`$backup` b WHERE ',@pos_drop_pk,' AND ',@pos_drop_columns,')');\nPREPARE pos_drop_stmt FROM @pos_drop_sql; EXECUTE pos_drop_stmt; DEALLOCATE PREPARE pos_drop_stmt;\n";
 $compare.=failIf('@pos_drop_difference<>0','Backup data differs '.$old.'; refresh backup first');
 $compare.="END IF;\n";
}
$list=implode(',',$literals);
$sql=<<<'SQL'
-- CONFIRMED MANUAL CLEANUP: EXACTLY 23 OLD POS TABLES.
-- The user has accepted the previously reported risk to legacy module references.
-- STOP ALL WRITES/CONSUMERS OF THE OLD TABLES BEFORE IMPORT AND KEEP THEM STOPPED.
-- Keep the verified off-server dump AND bkp_pos_cleanup_20261203_* backups.
-- This script DOES execute DROP TABLE after checking current backup data.
-- It does not drop/modify tb_user, tb_users, tb_karyawan, backups or hrdga_*.
-- Run the ENTIRE file in phpMyAdmin. DDL is not transactional.
USE `u676129830_karismaerp`;
DROP PROCEDURE IF EXISTS `pos_cleanup_20261203_confirmed_drop`;
DELIMITER $$
CREATE PROCEDURE `pos_cleanup_20261203_confirmed_drop`()
BEGIN
DECLARE old_group_concat BIGINT;
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
 SET SESSION group_concat_max_len=old_group_concat;
 RESIGNAL;
END;
SET old_group_concat=@@SESSION.group_concat_max_len;
SET SESSION group_concat_max_len=65535;
SQL;
$sql.="\n".$guards.$compare;
$sql.="-- This is the ONLY permanent-table deletion statement; the scope is fixed.\nDROP TABLE IF EXISTS\n".implode(",\n",$drops).";\nSET SESSION group_concat_max_len=old_group_concat;\n";
$sql.="SELECT COUNT(*) AS old_tables_remaining FROM information_schema.TABLES WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME IN ($list);\n";
$sql.="SELECT TABLE_NAME,TABLE_TYPE FROM information_schema.TABLES WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME IN ('tb_user','tb_users','tb_karyawan') ORDER BY TABLE_NAME;\n";
$sql.="SELECT COUNT(*) AS preserved_backup_tables FROM information_schema.TABLES WHERE TABLE_SCHEMA='$schema' AND TABLE_NAME IN (".implode(',',array_map(function($r){return "'bkp_pos_cleanup_20261203_".substr($r['source'],3)."'";},$plan)).");\nEND\$\$\nCALL `pos_cleanup_20261203_confirmed_drop`()\$\$\nDROP PROCEDURE IF EXISTS `pos_cleanup_20261203_confirmed_drop`\$\$\nDELIMITER ;\n";
file_put_contents(__DIR__.'/04_drop_confirmed_after_verified_backup.sql',$sql);
echo "Created manual confirmed cleanup SQL for 23 tables; not executed.\n";
