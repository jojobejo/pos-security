<?php
// CLI-only read-only source backup. Never publishes attachments under web root.
if(PHP_SAPI!=='cli')exit(1);
date_default_timezone_set('Asia/Bangkok');
define('BASEPATH',dirname(__DIR__).'/system/'); define('ENVIRONMENT','production');
require dirname(__DIR__).'/application/config/database.php';
$source=getenv('DIGDOCS_STORAGE_DIR')?:(dirname(__DIR__).'/upload/digdoc');
$out=$argv[1]??('C:/xampp/var/pos-security-backups/digdocs-'.date('Ymd-His'));
if(is_dir($out))throw new RuntimeException('Output already exists');
if(!is_dir($source))throw new RuntimeException('Source storage missing');
mkdir($out,0700,true);
$c=$db['default'];mysqli_report(MYSQLI_REPORT_ERROR|MYSQLI_REPORT_STRICT);
$conn=new mysqli($c['hostname'],$c['username'],$c['password'],$c['database']);$conn->set_charset('utf8mb4');
$tables=['hrdga_docsdig_documents','hrdga_docsdig_access','hrdga_docsdig_audit','hrdga_docsdig_reminder_reads'];
function snapshot($db,$tables){$data=[];foreach($tables as $t)$data[$t]=$db->query("SELECT * FROM `$t` ORDER BY ".($t==='hrdga_docsdig_access'?'username':($t==='hrdga_docsdig_reminder_reads'?'document_id,user_id,occurrence':'id')))->fetch_all(MYSQLI_ASSOC);return $data;}
$conn->query('START TRANSACTION WITH CONSISTENT SNAPSHOT');
$data=snapshot($conn,$tables);
$accounts=$conn->query('SELECT id,username FROM hrdga_user ORDER BY id')->fetch_all(MYSQLI_ASSOC);
$conn->rollback();
$sql="-- Archive data snapshot only. No DROP/DELETE. Schema from migration must exist.\n-- STOP: reconcile document IDs AND account IDs using account-id-map.json before import.\nSET NAMES utf8mb4;\nSTART TRANSACTION;\n";
foreach($data as $table=>$rows)foreach($rows as $row){
 $values=[];foreach($row as $v)$values[]=$v===null?'NULL':"'".$conn->real_escape_string($v)."'";
 $sql.="INSERT INTO `$table` (`".implode('`,`',array_keys($row)).'`) VALUES ('.implode(',',$values).");\n";
}
$sql.="COMMIT;\n";
$manifest=[];$missing=[];$unreferenced=[];$seen=[];$total=0;
$zip=new ZipArchive;$zipPath=$out.'/digdocs-backup.zip';
if($zip->open($zipPath,ZipArchive::CREATE|ZipArchive::EXCL)!==true)throw new RuntimeException('Cannot open archive');
foreach($data['hrdga_docsdig_documents'] as $document){
 $key=$document['storage_name'];if(!preg_match('/^[a-f0-9]{64}$/D',$key))throw new RuntimeException('Invalid storage key');
 $path=$source.'/'.$key;$seen[$key]=true;
 if(!is_file($path)||is_link($path)){$missing[]=['document_id'=>$document['id'],'original_name'=>$document['original_name'],'storage_name'=>$key];continue;}
 $manifest[$key]=['size'=>filesize($path),'sha256'=>hash_file('sha256',$path),'referenced'=>true];
 $total+=$manifest[$key]['size'];if(!$zip->addFile($path,'files/'.$key))throw new RuntimeException('Cannot add attachment');
}
foreach(new DirectoryIterator($source) as $file){
 if($file->isDot())continue;
 $key=$file->getFilename();
 if($key==='.htaccess')continue;
 if(!$file->isFile()||$file->isLink()||!preg_match('/^[a-f0-9]{64}$/D',$key))throw new RuntimeException('Unexpected storage entry; inspect source');
 if(isset($seen[$key]))continue;
 $unreferenced[]=$key;$manifest[$key]=['size'=>$file->getSize(),'sha256'=>hash_file('sha256',$file->getPathname()),'referenced'=>false];
 $total+=$file->getSize();$zip->addFile($file->getPathname(),'files/'.$key);
}
ksort($manifest);
$report=['created_at'=>date(DATE_ATOM),'source_database'=>$c['database'],'source_directory'=>$source,
 'database_documents'=>count($data['hrdga_docsdig_documents']),'files'=>count($manifest),'bytes'=>$total,
 'missing_files'=>$missing,'unreferenced_files'=>$unreferenced,
 'status'=>$missing?'INCOMPLETE_SOURCE_MISSING_FILES':'COMPLETE'];
$json=JSON_PRETTY_PRINT|JSON_UNESCAPED_SLASHES|JSON_UNESCAPED_UNICODE;
$assets=['manifest.json'=>json_encode($manifest,$json),'backup-report.json'=>json_encode($report,$json),
 'metadata/archive-snapshot.json'=>json_encode($data,$json),'metadata/account-id-map.json'=>json_encode($accounts,$json),
 'metadata/archive-data.sql'=>$sql];
$guide=dirname(__DIR__).'/docs/digdocs-production-storage.md';
if(is_file($guide))$assets['PRODUCTION-GUIDE.md']=file_get_contents($guide);
$dbGuide=dirname(__DIR__).'/docs/digdocs-backup-database.md';
if(is_file($dbGuide))$assets['DATABASE-RESTORE-NOTES.md']=file_get_contents($dbGuide);
foreach($assets as $name=>$content)$zip->addFromString($name,$content);
if(!$zip->close())throw new RuntimeException('Cannot finalize ZIP');
$verify=new ZipArchive;if($verify->open($zipPath)!==true)throw new RuntimeException('Cannot reopen ZIP');
foreach($manifest as $key=>$expected){
 $stream=$verify->getStream('files/'.$key);if(!$stream)throw new RuntimeException('ZIP attachment missing');
 $ctx=hash_init('sha256');$bytes=hash_update_stream($ctx,$stream);fclose($stream);
 if($bytes!==$expected['size']||hash_final($ctx)!==$expected['sha256'])throw new RuntimeException('ZIP attachment mismatch');
 if(hash_file('sha256',$source.'/'.$key)!==$expected['sha256'])throw new RuntimeException('Source file changed during backup');
}
$verify->close();
if(json_encode(snapshot($conn,$tables))!==json_encode($data))throw new RuntimeException('Metadata changed during backup; repeat in maintenance');
foreach(['manifest.json','backup-report.json'] as $name)file_put_contents($out.'/'.$name,$assets[$name]);
file_put_contents($out.'/digdocs-backup.zip.sha256',hash_file('sha256',$zipPath)."  digdocs-backup.zip\n");
echo json_encode(['path'=>$zipPath,'status'=>$report['status'],'files'=>count($manifest),'missing'=>count($missing),'bytes'=>$total],$json)."\n";
