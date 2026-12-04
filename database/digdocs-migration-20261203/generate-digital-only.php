<?php
// Generates SQL files only; no database connection or SQL execution.
if(PHP_SAPI!=='cli')exit(1);
$dir=__DIR__.'/production';
$source=file_get_contents($dir.'/01_create.sql');
$tables=['hrdga_docsdig_documents','hrdga_docsdig_access','hrdga_docsdig_audit','hrdga_docsdig_reminder_reads'];
$guard='';$ddl='';
foreach($tables as $table){
 $guard.="IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='$table')<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive tables already exist; inspect before importing'; END IF;\n";
 if(!preg_match('/CREATE TABLE `'.preg_quote($table,'/').'` \(.*?\) ENGINE=.*?;/s',$source,$m))throw new RuntimeException('Missing DDL');
 $statement=rtrim($m[0],';');
 if(strpos($statement,'REFERENCES `hrdga_users`')!==false){
  $statement=str_replace('REFERENCES `hrdga_users`','REFERENCES `__ACCOUNT__`',$statement);
  $ddl.="SET @digdocs_ddl=REPLACE('".str_replace("'","''",$statement)."','__ACCOUNT__',account_table);\nPREPARE digdocs_stmt FROM @digdocs_ddl; EXECUTE digdocs_stmt; DEALLOCATE PREPARE digdocs_stmt;\n";
 }else{$ddl.=$statement.";\n";}
}
$sql=<<<'SQL'
-- DIGITAL DOCUMENTATION ONLY. Target production, no account copy/reset.
-- Do NOT use digdocs-production-install.sql for a digital-only deployment.
-- Backup before import. Source account/operational data is read-only.
USE `u676129830_karismaerp`;
DELIMITER $$
CREATE PROCEDURE digdocs_20261203_only_install()
BEGIN
DECLARE account_table VARCHAR(64);
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
-- Prefer the existing account table used by this application.
IF EXISTS(SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user' AND TABLE_TYPE='BASE TABLE') THEN
    SET account_table='hrdga_user';
ELSEIF EXISTS(SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_users' AND TABLE_TYPE='BASE TABLE') THEN
    SET account_table='hrdga_users';
ELSEIF EXISTS(SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='tb_user' AND TABLE_TYPE='BASE TABLE') THEN
    SET account_table='tb_user';
ELSE
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='No existing POS account table found; no accounts will be created';
END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=account_table AND ENGINE='InnoDB')<>1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing account table must use InnoDB; no conversion performed';
END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=account_table AND COLUMN_NAME='id' AND DATA_TYPE='int' AND COLUMN_TYPE NOT LIKE '%unsigned%' AND COLUMN_KEY='PRI')<>1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing account id must be signed INT primary key';
END IF;
IF (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=account_table AND COLUMN_NAME IN ('username','password','akses_lv','departemen','nama_user','kode_user'))<>6 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing POS account fields are incompatible; no account changes performed';
END IF;
__GUARDS__
-- Check an existing compatibility view before making any changes.
IF EXISTS(SELECT 1 FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user') THEN
    SET @digdocs_mismatch=0;
    SET @digdocs_ddl=CONCAT('SELECT COUNT(*) INTO @digdocs_mismatch FROM hrdga_user v LEFT JOIN `',account_table,'` a ON a.id=v.id AND BINARY a.username=BINARY v.username AND BINARY a.password=BINARY v.password WHERE a.id IS NULL');
    PREPARE digdocs_stmt FROM @digdocs_ddl; EXECUTE digdocs_stmt; DEALLOCATE PREPARE digdocs_stmt;
    IF @digdocs_mismatch<>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing account view differs; reconcile manually without data changes'; END IF;
END IF;
-- Only a read/write alias is created if absent: no account rows are copied.
IF NOT EXISTS(SELECT 1 FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user') THEN
    SET @digdocs_ddl=CONCAT('CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW hrdga_user AS SELECT * FROM `',account_table,'`');
    PREPARE digdocs_stmt FROM @digdocs_ddl; EXECUTE digdocs_stmt; DEALLOCATE PREPARE digdocs_stmt;
END IF;
__DDL__
START TRANSACTION;
-- Write grants only to the new DIGITAL ARCHIVE access table.
INSERT INTO hrdga_docsdig_access(username,user_id)
SELECT u.username,u.id FROM hrdga_user u
WHERE BINARY u.username IN ('admin','HRD2','GA1') AND u.password<>''
AND (SELECT COUNT(*) FROM hrdga_user x WHERE BINARY x.username=BINARY u.username)=1;
COMMIT;
SELECT account_table AS existing_account_table, 'No account or operational data copied/changed' AS scope;
SELECT desired.username,a.user_id,
CASE WHEN a.user_id IS NOT NULL THEN 'GRANTED' ELSE 'NOT_GRANTED: account missing/duplicate/empty password' END AS archive_access
FROM (SELECT 'admin' AS username UNION ALL SELECT 'HRD2' UNION ALL SELECT 'GA1') desired
LEFT JOIN hrdga_docsdig_access a ON BINARY a.username=BINARY desired.username;
END$$
CALL digdocs_20261203_only_install()$$
DROP PROCEDURE digdocs_20261203_only_install$$
DELIMITER ;
SQL;
$sql=str_replace(['__GUARDS__','__DDL__'],[$guard,$ddl],$sql);
file_put_contents($dir.'/digdocs-only-no-account-copy.sql',$sql."\n");
file_put_contents($dir.'/00_inspect_digital_only.sql',"-- Read-only inspection before deciding whether migration is needed.\nUSE `u676129830_karismaerp`;\nSELECT TABLE_NAME,TABLE_TYPE,ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME IN ('tb_user','tb_users','hrdga_user','hrdga_users','hrdga_docsdig_documents','hrdga_docsdig_access','hrdga_docsdig_audit','hrdga_docsdig_reminder_reads');\n");
echo "Digital-only SQL prepared; no database connection or changes.\n";
