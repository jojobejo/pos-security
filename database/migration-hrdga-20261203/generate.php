<?php
// Read-only generator. No DDL/DML is executed against any database.
if (PHP_SAPI !== 'cli') exit(1);
$db = new mysqli('localhost', 'root', '', 'kiucoid_kpi');
$db->set_charset('utf8mb4');
$suffixes = ['checklist_kendaraan','checklist_kendaraan_detail','checkup_mekanik',
 'checkup_mekanik_detail','checkup_mekanik_kategori','checkup_mekanik_kategori_detail',
 'checkup_mekanik_kategori_foto','det_tracking_driver','expedisi','expedisi_penerimaan_riwayat',
 'gbrupload_cheklist','issue','karyawan_keluarmasuk','lap_distribusi','op_driver','op_helper',
 'op_plat','order_tracking_driver','service_truk','tamu','tamu_lby','terima_paket','tmp_lap_distribusi'];
$new = ['driver_pending','docsdig_access','docsdig_audit','docsdig_documents','docsdig_reminder_reads'];
$tag='bkp_hrdga_20261203_';
$backups=array_merge(array_map(function($s){return 'tb_'.$s;},$suffixes),['tb_user']);
function assertion($condition,$message) {
 return "IF $condition THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '$message'; END IF;\n";
}
function existsTable($name) {
 return "(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$name')";
}
function wrapSql($schema,$name,$body) {
 return "-- Generated for $schema. Stop application writes; execute without --force.\nUSE `$schema`;\nDELIMITER \$\$\nCREATE PROCEDURE `$name`()\nBEGIN\nDECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;\n$body\nEND\$\$\nCALL `$name`()\$\$\nDROP PROCEDURE `$name`\$\$\nDELIMITER ;\n";
}
$ddl=[];
foreach($new as $s) {
 $table='hrdga_'.$s;
 $result=$db->query('SHOW CREATE TABLE `kiucoid_hrdga`.`'.$table.'`');
 if(!$result) throw new RuntimeException('Missing reference schema '.$table);
 $row=$result->fetch_row();
 $ddl[$table]=str_replace('REFERENCES `hrdga_user`', 'REFERENCES `hrdga_users`',
     preg_replace('/ AUTO_INCREMENT=\d+/', '', $row[1]));
}
foreach(['local'=>'kiucoid_kpi','production'=>'u676129830_karismaerp'] as $env=>$schema) {
 $out=__DIR__.'/'.$env; if(!is_dir($out)) mkdir($out,0777,true);
 $pre="SELECT DATABASE() AS target_database, VERSION() AS server_version;\n";
 $backup=''; $migration=''; $rename=[]; $rollback=''; $reverse=[];
 foreach($backups as $source) {
  $backup.=assertion(existsTable($source).' <> 1',"Missing source $source");
  $backup.=assertion(existsTable($tag.$source).' <> 0',"Backup exists $source; stop and inspect");
  $backup.=assertion("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$source' AND ENGINE='InnoDB') <> 1",'Source must use InnoDB: '.$source);
  $backup.=assertion("(SELECT COUNT(*) FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=DATABASE() AND EVENT_OBJECT_TABLE='$source') > 0",'Trigger requires manual review: '.$source);
  $backup.=assertion("(SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE WHERE (TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$source' AND REFERENCED_TABLE_NAME IS NOT NULL) OR (REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME='$source')) > 0",'Foreign key requires manual review: '.$source);
  $migration.=assertion(existsTable($tag.$source).' <> 1',"Missing backup $source");
  $migration.=assertion("(SELECT COUNT(*) FROM `$source`) <> (SELECT COUNT(*) FROM `{$tag}{$source}`)","Source count changed $source; stop writes and rebuild backup");
  $pre.="SELECT '$source' AS source_table, COUNT(*) AS source_rows FROM `$source`;\n";
 }
 foreach(array_merge(array_map(function($s){return 'hrdga_'.$s;},array_merge($suffixes,$new)),['hrdga_users','hrdga_user']) as $target) {
  $backup.=assertion(existsTable($target).' <> 0',"Target exists $target; do not overwrite");
  $migration.=assertion(existsTable($target).' <> 0',"Target exists $target; do not overwrite");
 }
 // All guards precede the first CREATE/INSERT.
 foreach($backups as $source) $backup.="CREATE TABLE `{$tag}{$source}` LIKE `$source`;\n";
 $backup.="START TRANSACTION WITH CONSISTENT SNAPSHOT;\n";
 foreach($backups as $source) $backup.="INSERT INTO `{$tag}{$source}` SELECT * FROM `$source`;\n";
 $backup.="COMMIT;\n";
 $migration.="CREATE TABLE `hrdga_users` LIKE `tb_user`;\nINSERT INTO `hrdga_users` SELECT * FROM `tb_user`;\n";
 foreach($suffixes as $s) {
  $rename[]="`tb_$s` TO `hrdga_$s`";
  $reverse[]="`hrdga_$s` TO `tb_$s`";
  $rollback.=assertion(existsTable('tb_'.$s).' <> 0',"Original name occupied tb_$s");
  $rollback.=assertion(existsTable('hrdga_'.$s).' <> 1',"Missing migrated table hrdga_$s");
 }
 $migration.="RENAME TABLE\n".implode(",\n",$rename).";\n";
 // Source tables mix general_ci/unicode_ci; JOINs on logistics codes otherwise fail.
 foreach(['op_plat','op_driver','op_helper','order_tracking_driver','det_tracking_driver','tmp_lap_distribusi'] as $s) {
  $migration.="ALTER TABLE `hrdga_$s` CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;\n";
 }
 $migration.="IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_op_driver' AND COLUMN_NAME='no_urut_hr_i') = 0 THEN ALTER TABLE hrdga_op_driver ADD COLUMN no_urut_hr_i INT(12) NOT NULL DEFAULT 0; END IF;\n";
 foreach($ddl as $sql) $migration.=$sql.";\n";
 $migration.="CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW `hrdga_user` AS SELECT * FROM `hrdga_users`;\n";
 foreach(array_merge(['hrdga_users'],$newNames=array_keys($ddl)) as $table) {
  $retained='rb_20261203_'.$table;
  $rollback.=assertion(existsTable($table).' <> 1',"Missing $table; inspect partial migration");
  $rollback.=assertion(existsTable($retained).' <> 0',"Rollback archive already exists $retained");
  $reverse[]="`$table` TO `$retained`";
 }
 $rollback.=assertion("(SELECT COUNT(*) FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user') <> 1",'Expected compatibility view missing; stop');
 $rollback.="DROP VIEW `hrdga_user`;\nRENAME TABLE\n".implode(",\n",$reverse).";\n";
 $verify="USE `$schema`;\n";
 foreach($suffixes as $s) $verify.="SELECT 'hrdga_$s' AS table_name, (SELECT COUNT(*) FROM `hrdga_$s`) AS migrated_rows, (SELECT COUNT(*) FROM `{$tag}tb_$s`) AS backup_rows;\n";
 $verify.="SELECT (SELECT COUNT(*) FROM tb_user) AS source_users, (SELECT COUNT(*) FROM hrdga_users) AS copied_users, (SELECT COUNT(*) FROM hrdga_user) AS compatibility_view_users;\n";
 $verify.="SELECT COUNT(*) AS mismatched_account_rows FROM tb_user s LEFT JOIN hrdga_users d ON d.id=s.id WHERE d.id IS NULL OR NOT(d.username <=> s.username) OR NOT(d.password <=> s.password) OR NOT(d.akses_lv <=> s.akses_lv) OR NOT(d.departemen <=> s.departemen);\nSELECT COUNT(*) AS tb_users_untouched_rows FROM tb_users;\n";
 file_put_contents($out.'/00_precheck.sql',"USE `$schema`;\n".$pre);
 file_put_contents($out.'/01_backup.sql',wrapSql($schema,'hrdga_20261203_backup',$backup));
 file_put_contents($out.'/02_migrate.sql',wrapSql($schema,'hrdga_20261203_migrate',$migration));
 file_put_contents($out.'/03_verify.sql',$verify);
 file_put_contents($out.'/90_rollback.sql',wrapSql($schema,'hrdga_20261203_rollback',$rollback));
 file_put_contents($out.'/migrate.sql',file_get_contents($out.'/00_precheck.sql')."\n".file_get_contents($out.'/01_backup.sql')."\n".file_get_contents($out.'/02_migrate.sql')."\n".file_get_contents($out.'/03_verify.sql'));
}
file_put_contents(__DIR__.'/table-mapping.csv',"source,target,action\n".implode("\n",array_map(function($s){return 'tb_'.$s.',hrdga_'.$s.',RENAME';},$suffixes))."\ntb_user,hrdga_users,COPY\n,hrdga_user,COMPATIBILITY_VIEW\n".implode("\n",array_map(function($s){return ',hrdga_'.$s.',CREATE_EMPTY';},$new))."\ntb_users,tb_users,UNCHANGED\n");
echo "Generated local/production SQL only; no database changes executed.\n";
