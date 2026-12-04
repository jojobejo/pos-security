<?php
// CLI-only: source reads and file output only. No migration is executed.
if(PHP_SAPI!=='cli')exit(1);
date_default_timezone_set('Asia/Bangkok');
define('BASEPATH',dirname(__DIR__).'/system/');define('ENVIRONMENT','production');
require dirname(__DIR__).'/application/config/database.php';
mysqli_report(MYSQLI_REPORT_ERROR|MYSQLI_REPORT_STRICT);
$c=$db['default'];$db=new mysqli($c['hostname'],$c['username'],$c['password'],$c['database']);$db->set_charset('utf8mb4');
$tables=['hrdga_docsdig_documents','hrdga_docsdig_access','hrdga_docsdig_audit','hrdga_docsdig_reminder_reads'];
$db->query('START TRANSACTION WITH CONSISTENT SNAPSHOT');$data=[];
foreach($tables as $table)$data[$table]=$db->query("SELECT * FROM `$table`")->fetch_all(MYSQLI_ASSOC);
$users=$db->query('SELECT id,username FROM hrdga_user')->fetch_all(MYSQLI_ASSOC);$db->rollback();
$needed=[];$required=[];
foreach($data['hrdga_docsdig_access'] as $row)$needed[$row['user_id']]=true;
foreach($data['hrdga_docsdig_audit'] as $row){$needed[$row['actor_id']]=true;$required[$row['actor_id']]=true;}
foreach($data['hrdga_docsdig_reminder_reads'] as $row){$needed[$row['user_id']]=true;$required[$row['user_id']]=true;}
$users=array_values(array_filter($users,function($row)use($needed){return isset($needed[$row['id']]);}));
if(count($users)!==count($needed))throw new RuntimeException('Source account reference unresolved');
$out=$argv[1]??('C:/xampp/var/pos-security-backups/digdocs-data-'.date('Ymd-His'));
if(is_dir($out))throw new RuntimeException('Output exists');mkdir($out,0700,true);
function literal($value){return $value===null?'NULL':($value===''?"''":'CONVERT(0x'.bin2hex((string)$value).' USING utf8mb4)');}
function inserts($table,$rows){$sql='';foreach($rows as $row)$sql.='INSERT INTO `'.$table.'` (`'.implode('`,`',array_keys($row)).'`) VALUES ('.implode(',',array_map('literal',array_values($row))).");\n";return $sql;}
$sql=<<<'SQL'
-- DIGITAL ARCHIVE DATA ONLY. No account/operational-table writes.
-- Import into an EMPTY archive dataset; existing archive grants are preserved.
-- Backup first. Upload files/ separately to upload/digdoc, preserving storage names.
USE `u676129830_karismaerp`;
SET NAMES utf8mb4;
DELIMITER $$
-- Remove only the installer routine left by an earlier failed attempt.
DROP PROCEDURE IF EXISTS digdocs_20261203_import_data$$
CREATE PROCEDURE digdocs_20261203_import_data()
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME IN ('hrdga_docsdig_documents','hrdga_docsdig_access','hrdga_docsdig_audit','hrdga_docsdig_reminder_reads') AND ENGINE='InnoDB')<>4 THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Install four InnoDB archive tables first';
END IF;
IF (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='hrdga_user')<>1 THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing account table/view hrdga_user required';
END IF;
IF EXISTS(SELECT 1 FROM hrdga_docsdig_documents) OR EXISTS(SELECT 1 FROM hrdga_docsdig_audit) OR EXISTS(SELECT 1 FROM hrdga_docsdig_reminder_reads) THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive dataset is not empty; do not overwrite/merge blindly';
END IF;
DROP TEMPORARY TABLE IF EXISTS tmp_dd_accounts,tmp_dd_documents,tmp_dd_access,tmp_dd_audit,tmp_dd_reads;
CREATE TEMPORARY TABLE tmp_dd_accounts(source_id INT PRIMARY KEY,username VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,required_for_history TINYINT NOT NULL);
CREATE TEMPORARY TABLE tmp_dd_documents LIKE hrdga_docsdig_documents;
CREATE TEMPORARY TABLE tmp_dd_access LIKE hrdga_docsdig_access;
CREATE TEMPORARY TABLE tmp_dd_audit LIKE hrdga_docsdig_audit;
CREATE TEMPORARY TABLE tmp_dd_reads LIKE hrdga_docsdig_reminder_reads;
SQL;
$mappedUsers=array_map(function($r)use($required){return ['source_id'=>$r['id'],'username'=>$r['username'],'required_for_history'=>isset($required[$r['id']])?1:0];},$users);
$sql.="\n".inserts('tmp_dd_accounts',$mappedUsers);
foreach(array_combine($tables,['tmp_dd_documents','tmp_dd_access','tmp_dd_audit','tmp_dd_reads']) as $source=>$temp)$sql.=inserts($temp,$data[$source]);
$sql.=<<<'SQL'
IF EXISTS(SELECT 1 FROM tmp_dd_accounts s WHERE (s.required_for_history=1 AND (SELECT COUNT(*) FROM hrdga_user u WHERE BINARY u.username=BINARY s.username)<>1) OR (SELECT COUNT(*) FROM hrdga_user u WHERE BINARY u.username=BINARY s.username)>1) THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Required history account missing or username duplicated; no account will be created';
END IF;
IF EXISTS(SELECT 1 FROM tmp_dd_access s JOIN tmp_dd_accounts m ON m.source_id=s.user_id JOIN hrdga_user u ON BINARY u.username=BINARY m.username WHERE BINARY s.username<>BINARY m.username OR u.password='') THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Grant username mismatch or destination password empty';
END IF;
IF EXISTS(SELECT 1 FROM tmp_dd_access s JOIN tmp_dd_accounts m ON m.source_id=s.user_id JOIN hrdga_user u ON BINARY u.username=BINARY m.username JOIN hrdga_docsdig_access a ON (a.user_id=u.id OR BINARY a.username=BINARY s.username) WHERE a.user_id<>u.id OR BINARY a.username<>BINARY s.username) THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing archive grant conflicts with production account; no overwrite performed';
END IF;
START TRANSACTION;
INSERT INTO hrdga_docsdig_documents SELECT * FROM tmp_dd_documents;
INSERT INTO hrdga_docsdig_access(username,user_id)
 SELECT s.username,u.id FROM tmp_dd_access s JOIN tmp_dd_accounts m ON m.source_id=s.user_id JOIN hrdga_user u ON BINARY u.username=BINARY m.username
 WHERE NOT EXISTS(SELECT 1 FROM hrdga_docsdig_access a WHERE a.user_id=u.id AND BINARY a.username=BINARY s.username);
INSERT INTO hrdga_docsdig_audit(id,document_id,actor_id,action,previous_expiry,new_expiry,created_at)
 SELECT s.id,s.document_id,u.id,s.action,s.previous_expiry,s.new_expiry,s.created_at FROM tmp_dd_audit s JOIN tmp_dd_accounts m ON m.source_id=s.actor_id JOIN hrdga_user u ON BINARY u.username=BINARY m.username;
INSERT INTO hrdga_docsdig_reminder_reads(document_id,user_id,occurrence)
 SELECT s.document_id,u.id,s.occurrence FROM tmp_dd_reads s JOIN tmp_dd_accounts m ON m.source_id=s.user_id JOIN hrdga_user u ON BINARY u.username=BINARY m.username;
IF (SELECT COUNT(*) FROM hrdga_docsdig_documents)<>(SELECT COUNT(*) FROM tmp_dd_documents) OR (SELECT COUNT(*) FROM hrdga_docsdig_audit)<>(SELECT COUNT(*) FROM tmp_dd_audit) OR (SELECT COUNT(*) FROM hrdga_docsdig_reminder_reads)<>(SELECT COUNT(*) FROM tmp_dd_reads) THEN
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Archive row-count mismatch; import rolled back';
END IF;
COMMIT;
SELECT 'Archive data imported; existing account and operational data unchanged' AS result;
SELECT (SELECT COUNT(*) FROM hrdga_docsdig_documents) AS documents,(SELECT COUNT(*) FROM hrdga_docsdig_audit) AS audit_rows,(SELECT COUNT(*) FROM hrdga_docsdig_reminder_reads) AS reminder_reads;
SELECT s.source_id,s.username,u.id AS production_account_id,
CASE WHEN u.id IS NULL THEN 'SKIPPED: optional grant account missing' ELSE 'MAPPED' END AS mapping_status
FROM tmp_dd_accounts s LEFT JOIN hrdga_user u ON BINARY u.username=BINARY s.username;
DROP TEMPORARY TABLE tmp_dd_accounts,tmp_dd_documents,tmp_dd_access,tmp_dd_audit,tmp_dd_reads;
END$$
CALL digdocs_20261203_import_data()$$
DROP PROCEDURE digdocs_20261203_import_data$$
DELIMITER ;
SQL;
$missing=[];$storage=getenv('DIGDOCS_STORAGE_DIR')?:(dirname(__DIR__).'/upload/digdoc');
foreach($data['hrdga_docsdig_documents'] as $row)if(!is_file($storage.'/'.$row['storage_name']))$missing[]=['id'=>$row['id'],'original_name'=>$row['original_name'],'storage_name'=>$row['storage_name']];
$report=['created_at'=>date(DATE_ATOM),'source_database'=>$c['database'],'target_database'=>'u676129830_karismaerp','counts'=>array_map('count',$data),'account_mapping'=>$mappedUsers,'missing_files'=>$missing];
file_put_contents($out.'/production-digdocs-data.sql',$sql."\n");
file_put_contents($out.'/report.json',json_encode($report,JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES));
file_put_contents($out.'/production-digdocs-data.sql.sha256',hash('sha256',$sql."\n")."  production-digdocs-data.sql\n");
echo json_encode(['file'=>$out.'/production-digdocs-data.sql','counts'=>$report['counts'],'missing_files'=>count($missing)],JSON_PRETTY_PRINT)."\n";
