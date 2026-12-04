<?php
if(PHP_SAPI!=='cli')exit(1);
$source=file_get_contents(__DIR__.'/../migration-hrdga-20261203/local/02_migrate.sql');
$tables=['hrdga_docsdig_documents','hrdga_docsdig_access','hrdga_docsdig_audit','hrdga_docsdig_reminder_reads'];
$ddl='';
foreach($tables as $table){
 if(!preg_match('/CREATE TABLE `'.preg_quote($table,'/').'` \(.*?\) ENGINE=.*?;/s',$source,$m))throw new RuntimeException('DDL missing '.$table);
 $ddl.=$m[0]."\n";
}
function assertion($condition,$message){return "IF $condition THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='$message'; END IF;\n";}
foreach(['local'=>'kiucoid_kpi','production'=>'u676129830_karismaerp'] as $target=>$database){
 $dir=__DIR__.'/'.$target;if(!is_dir($dir))mkdir($dir,0777,true);
 $guard=assertion("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users' AND TABLE_TYPE='BASE TABLE' AND ENGINE='InnoDB')<>1",'Run account prefix migration first: hrdga_users required');
 $guard.=assertion("(SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users' AND COLUMN_NAME='id' AND DATA_TYPE='int' AND COLUMN_TYPE NOT LIKE '%unsigned%')<>1",'Account id must be signed INT');
 $guard.=assertion("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user')<>1",'Application compatibility table/view hrdga_user required');
 foreach($tables as $table)$guard.=assertion("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$table')<>0",'Archive table already exists; verify schema instead of overwrite');
 $header="-- Manual import; no --force. Backup first. DDL implicitly commits.\nUSE `$database`;\n";
 $migration=$header."DELIMITER \$\$\nCREATE PROCEDURE digdocs_20261203_create()\nBEGIN\n$guard$ddl\nEND\$\$\nCALL digdocs_20261203_create()\$\$\nDROP PROCEDURE digdocs_20261203_create\$\$\nDELIMITER ;\n";
 file_put_contents($dir.'/01_create.sql',$migration);
 $grant=$header."-- Exact existing accounts only; no password or role changes. Review before execution.\nSTART TRANSACTION;\nINSERT INTO hrdga_docsdig_access (username,user_id)\nSELECT u.username,u.id FROM hrdga_user u\nWHERE BINARY u.username IN ('admin','HRD2','GA1') AND u.password<>''\nAND (SELECT COUNT(*) FROM hrdga_user x WHERE BINARY x.username=BINARY u.username)=1\nAND NOT EXISTS (SELECT 1 FROM hrdga_docsdig_access a WHERE a.user_id=u.id OR BINARY a.username=BINARY u.username);\nCOMMIT;\nSELECT u.id,u.username,CASE WHEN a.user_id=u.id THEN 'GRANTED' ELSE 'NOT_GRANTED' END AS archive_access\nFROM hrdga_user u LEFT JOIN hrdga_docsdig_access a ON a.user_id=u.id AND BINARY a.username=BINARY u.username\nWHERE BINARY u.username IN ('admin','HRD2','GA1');\n";
 file_put_contents($dir.'/02_grant_existing_accounts.sql',$grant);
 $verify=$header."SELECT TABLE_NAME,TABLE_TYPE,ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME LIKE 'hrdga_docsdig%';\n";
 foreach($tables as $table)$verify.="SELECT '$table' AS table_name,COUNT(*) AS rows_count FROM `$table`;\nSHOW CREATE TABLE `$table`;\n";
 $verify.="SELECT a.username,a.user_id,u.username AS actual_account FROM hrdga_docsdig_access a LEFT JOIN hrdga_user u ON u.id=a.user_id;\n";
 file_put_contents($dir.'/03_verify.sql',$verify);
 $rollback='';$renames=[];
 foreach($tables as $table){$retained='rb_digdocs_20261203_'.substr($table,14);
  $rollback.=assertion("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$table' AND TABLE_TYPE='BASE TABLE')<>1",'Expected archive table missing; inspect partial migration');
  $rollback.=assertion("(SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$retained')<>0",'Rollback archive name occupied');
  $renames[]="`$table` TO `$retained`";
 }
 $rollback.="RENAME TABLE\n".implode(",\n",$renames).";\n";
 file_put_contents($dir.'/90_rollback.sql',$header."DELIMITER \$\$\nCREATE PROCEDURE digdocs_20261203_rollback()\nBEGIN\n$rollback\nEND\$\$\nCALL digdocs_20261203_rollback()\$\$\nDROP PROCEDURE digdocs_20261203_rollback\$\$\nDELIMITER ;\n");
}
echo "Standalone archive SQL generated; no database changes.\n";
