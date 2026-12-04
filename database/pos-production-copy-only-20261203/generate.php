<?php
// Read-only metadata generator. Never executes generated installation SQL.
if(PHP_SAPI!=='cli')exit(1);
mysqli_report(MYSQLI_REPORT_ERROR|MYSQLI_REPORT_STRICT);
$db=new mysqli('localhost','root','','kiucoid_hrdga');$db->set_charset('utf8mb4');
$mapping=fopen(__DIR__.'/../migration-hrdga-20261203/table-mapping.csv','r');fgetcsv($mapping);
$map=[];while($row=fgetcsv($mapping))if($row[2]==='RENAME')$map[$row[1]]=$row[0];
$new=['hrdga_driver_pending','hrdga_docsdig_documents','hrdga_docsdig_access','hrdga_docsdig_audit','hrdga_docsdig_reminder_reads'];
$tables=array_merge(array_keys($map),$new,['hrdga_sso_identity','hrdga_login_log']);
function guard($condition,$message){return "IF $condition THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='$message'; END IF;\n";}
function existsSql($table){return "(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$table')";}
$checks=guard("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND ENGINE='InnoDB' AND TABLE_TYPE='BASE TABLE')<>1",'Source tb_user must be InnoDB table');
$checks.=guard("(SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND COLUMN_NAME='id' AND DATA_TYPE='int' AND COLUMN_TYPE NOT LIKE '%unsigned%' AND COLUMN_KEY='PRI')<>1",'Source tb_user.id must be signed INT primary key');
$checks.=guard("(SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND COLUMN_NAME IN ('username','password','akses_lv','departemen','nama_user','kode_user'))<>6",'Source account fields incompatible');
$checks.=guard("(SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND EXTRA LIKE '%GENERATED%')<>0",'Generated account columns require manual mapping');
foreach(array_merge($tables,['hrdga_users','hrdga_user']) as $table)$checks.=guard(existsSql($table).'<>0','Destination exists: '.$table.'; no existing data will be modified');
$ddl="CREATE TABLE hrdga_users LIKE tb_user;\n";$copies='';$csv="source,target,action\ntb_user,hrdga_users,COPY\n";
foreach($tables as $table){
 if(in_array($table,['hrdga_sso_identity','hrdga_login_log'],true)){
  $legacy=$table==='hrdga_sso_identity'?'tb_sso_identity':'tb_login_log';
  $row=$db->query("SHOW CREATE TABLE kiucoid_kpi.`$legacy`")->fetch_row();
  $statement=str_replace('CREATE TABLE `'.$legacy.'`','CREATE TABLE `'.$table.'`',$row[1]);
  // These logs/maps start independently; never copy Portal identity or audit data.
  if(strpos($statement,'FOREIGN KEY')!==false)throw new RuntimeException('SSO source FK requires explicit mapping');
 }else{$statement=$db->query("SHOW CREATE TABLE `$table`")->fetch_row()[1];}
 $statement=preg_replace('/ AUTO_INCREMENT=\d+/','',$statement);
 $statement=str_replace('REFERENCES `hrdga_user`','REFERENCES `hrdga_users`',$statement);
 $ddl.=$statement.";\n";
 if(isset($map[$table])){
  $source=$map[$table];$columns=$db->query("SHOW FULL COLUMNS FROM `$table`")->fetch_all(MYSQLI_ASSOC);
  $required=[];
  foreach($columns as $col)if($col['Key']==='PRI'||($col['Null']==='NO'&&$col['Default']===null&&strpos($col['Extra'],'auto_increment')===false))$required[]=$col['Field'];
  $checks.=guard("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$source' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1",'Missing/incompatible source '.$source);
  if($required){$list="'".implode("','",$required)."'";$count=count($required);
   $checks.=guard("(SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$source' AND COLUMN_NAME IN ($list))<>$count",'Required columns missing in '.$source);}
  // Copy explicit intersection; new optional/defaulted fields retain target defaults.
  $copies.="SELECT GROUP_CONCAT(CONCAT('`',REPLACE(t.COLUMN_NAME,'`','``'),'`') ORDER BY t.ORDINAL_POSITION SEPARATOR ',') INTO @pos_columns FROM information_schema.COLUMNS t JOIN information_schema.COLUMNS s ON s.TABLE_SCHEMA=DATABASE() AND s.TABLE_NAME='$source' AND s.COLUMN_NAME=t.COLUMN_NAME WHERE t.TABLE_SCHEMA=DATABASE() AND t.TABLE_NAME='$table';\n";
  $copies.="SET @pos_sql=CONCAT('INSERT INTO `$table` (',@pos_columns,') SELECT ',@pos_columns,' FROM `$source`');\nPREPARE pos_stmt FROM @pos_sql; EXECUTE pos_stmt; DEALLOCATE PREPARE pos_stmt;\n";
  $copies.=guard("(SELECT COUNT(*) FROM `$table`)<>(SELECT COUNT(*) FROM `$source`)",'Copied row count mismatch '.$source);
  $csv.="$source,$table,COPY\n";
 }else{$csv.=",$table,CREATE_EMPTY\n";}
}
$prefix=<<<'SQL'
-- POS SECURITY: COPY ONLY, no RENAME/ALTER/UPDATE/DELETE on production existing tables.
-- Data comes from production source tables, never from local development rows.
-- Maintenance + full backup required. Import whole file through phpMyAdmin.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE pos_20261203_copy_install()
BEGIN
DECLARE old_sql_mode TEXT;
DECLARE old_group_concat BIGINT;
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
 ROLLBACK;
 SET SESSION sql_mode=old_sql_mode;
 SET SESSION group_concat_max_len=old_group_concat;
 RESIGNAL;
END;
SET old_sql_mode=@@SESSION.sql_mode;
SET old_group_concat=@@SESSION.group_concat_max_len;
SET SESSION sql_mode=CONCAT_WS(',',NULLIF(@@SESSION.sql_mode,''),'STRICT_ALL_TABLES');
SET SESSION group_concat_max_len=65535;
SQL;
$body=$prefix."\n".$checks.$ddl;
$body.="CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW hrdga_user AS SELECT * FROM hrdga_users;\nSTART TRANSACTION WITH CONSISTENT SNAPSHOT;\nINSERT INTO hrdga_users SELECT * FROM tb_user;\n".$copies;
$body.="INSERT INTO hrdga_docsdig_access(username,user_id) SELECT u.username,u.id FROM hrdga_users u WHERE BINARY u.username IN ('admin','HRD2','GA1') AND u.password<>'' AND (SELECT COUNT(*) FROM hrdga_users x WHERE BINARY x.username=BINARY u.username)=1;\nCOMMIT;\nSET SESSION sql_mode=old_sql_mode;\nSET SESSION group_concat_max_len=old_group_concat;\nSELECT 'INSTALLED: source tables untouched; only new POS tables populated' AS result;\nSELECT (SELECT COUNT(*) FROM tb_user) AS source_accounts,(SELECT COUNT(*) FROM hrdga_users) AS pos_accounts;\nSELECT username,user_id FROM hrdga_docsdig_access;\nEND$$\nCALL pos_20261203_copy_install()$$\nDROP PROCEDURE pos_20261203_copy_install$$\nDELIMITER ;\n";
file_put_contents(__DIR__.'/production-pos-copy-only.sql',$body);
file_put_contents(__DIR__.'/table-mapping.csv',$csv."hrdga_users,hrdga_user,VIEW\ntb_users,tb_users,UNCHANGED\ntb_karyawan,tb_karyawan,UNCHANGED\n");
$verify="USE `u676129830_karismaerp`;\n";
foreach($map as $target=>$source)$verify.="SELECT '$source' AS source_table,'$target' AS target_table,(SELECT COUNT(*) FROM `$source`) AS source_rows,(SELECT COUNT(*) FROM `$target`) AS copied_rows;\n";
$verify.="SELECT COUNT(*) AS account_mismatches FROM tb_user s LEFT JOIN hrdga_users d ON d.id=s.id WHERE d.id IS NULL OR NOT(d.username<=>s.username) OR NOT(d.password<=>s.password) OR NOT(d.departemen<=>s.departemen) OR NOT(d.akses_lv<=>s.akses_lv);\nSELECT username,user_id FROM hrdga_docsdig_access;\n";
file_put_contents(__DIR__.'/verify.sql',$verify);
$rollback='';$renames=[];
foreach(array_merge(['hrdga_users'],$tables) as $table){$name='rb_pos_20261203_'.substr($table,6);
 $rollback.=guard(existsSql($table).'<>1','Expected POS table missing; inspect partial installation');
 $rollback.=guard(existsSql($name).'<>0','Rollback archive name already exists');
 $renames[]="`$table` TO `$name`";
}
$rollback.=guard("(SELECT COUNT(*) FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user')<>1",'Expected compatibility view missing');
file_put_contents(__DIR__.'/rollback.sql',"USE `u676129830_karismaerp`;\nDELIMITER \$\$\nCREATE PROCEDURE pos_20261203_copy_rollback()\nBEGIN\n$rollback\nDROP VIEW hrdga_user;\nRENAME TABLE\n".implode(",\n",$renames).";\nEND\$\$\nCALL pos_20261203_copy_rollback()\$\$\nDROP PROCEDURE pos_20261203_copy_rollback\$\$\nDELIMITER ;\n");
echo "Generated full copy-only production SQL; no existing database changed.\n";
