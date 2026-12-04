<?php
// Isolated DB/accounts; actual application upload/digdoc folder. No real account changes.
if(PHP_SAPI!=='cli')exit(1);
$database=$argv[1]??'';
if(!preg_match('/^codex_pos_hrdga_test_[0-9_]+$/D',$database))throw new RuntimeException('Fixture database required');
mysqli_report(MYSQLI_REPORT_ERROR|MYSQLI_REPORT_STRICT);
$db=new mysqli('localhost','root','',$database);$db->set_charset('utf8mb4');
$storage=dirname(__DIR__).'/upload/digdoc';$baseline=glob($storage.'/*');
$password='FixtureOnly-2026!';$base='http://127.0.0.1:8097/';$cookies=[];$documents=[];$checks=0;$failures=[];
function check($ok,$message){global $checks,$failures;$checks++;if(!$ok)$failures[]=$message;echo($ok?'PASS ':'FAIL ').$message."\n";}
function request($user,$path,$fields=null,$multipart=false,$baseOverride=null){
 global $cookies,$base;
 if(!isset($cookies[$user]))$cookies[$user]=tempnam(sys_get_temp_dir(),'digdocs-access-');
 $headers=[];$ch=curl_init(($baseOverride??$base).$path);
 curl_setopt_array($ch,[CURLOPT_RETURNTRANSFER=>true,CURLOPT_COOKIEFILE=>$cookies[$user],CURLOPT_COOKIEJAR=>$cookies[$user],
 CURLOPT_TIMEOUT=>30,CURLOPT_HTTPHEADER=>['Accept: application/json'],
 CURLOPT_HEADERFUNCTION=>function($ch,$line)use(&$headers){$headers[]=trim($line);return strlen($line);}]);
 if($fields!==null){curl_setopt($ch,CURLOPT_POST,true);curl_setopt($ch,CURLOPT_POSTFIELDS,$multipart?$fields:http_build_query($fields));}
 $body=curl_exec($ch);$status=curl_getinfo($ch,CURLINFO_HTTP_CODE);curl_close($ch);return[$status,$body,$headers];
}
function token($user,$path){$r=request($user,$path);preg_match('/name="digdocs_csrf" value="([^"]+)"/',$r[1],$m);return $m[1]??'';}
foreach(['admin','HRD2','GA1','yunika','alif'] as $user){
 $r=request($user,'process',['user_isi'=>$user,'pass_isi'=>$password]);
 check(in_array($r[0],[302,303,307]),"login fixture $user");
}
// Small deterministic, valid PDF without external tools/libraries.
$pdf="%PDF-1.4\n";$offsets=[0];
$objects=['<< /Type /Catalog /Pages 2 0 R >>','<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
 '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 300 200] /Contents 4 0 R /Resources << /Font << /F1 5 0 R >> >> >>'];
$stream="BT /F1 16 Tf 20 100 Td (Archive storage test) Tj ET";
$objects[]='<< /Length '.strlen($stream)." >>\nstream\n$stream\nendstream";
$objects[]='<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>';
foreach($objects as $i=>$object){$offsets[]=strlen($pdf);$pdf.=($i+1)." 0 obj\n$object\nendobj\n";}
$xref=strlen($pdf);$pdf.="xref\n0 6\n0000000000 65535 f \n";
foreach(array_slice($offsets,1) as $offset)$pdf.=sprintf("%010d 00000 n \n",$offset);
$pdf.="trailer\n<< /Size 6 /Root 1 0 R >>\nstartxref\n$xref\n%%EOF\n";
$payloads=['txt'=>['text/plain','Archive storage test - text'],
 'png'=>['image/png',base64_decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+a5eUAAAAASUVORK5CYII=')],
 'pdf'=>['application/pdf',$pdf]];
try{
 foreach($payloads as $ext=>$payload){
  $temp=tempnam(sys_get_temp_dir(),'archive-payload-');file_put_contents($temp,$payload[1]);
  $csrf=token('GA1','digdocs/add');$title='STORAGE_FOLDER_TEST_'.bin2hex(random_bytes(6));
  $fields=['digdocs_csrf'=>$csrf,'title'=>$title,'category'=>'TEST','document_number'=>'TEST','description'=>'Disposable storage validation',
   'issued_on'=>'','expires_on'=>'','recurrence'=>'none','reminder_days'=>'30','reminder_frequency'=>'daily',
   'attachment'=>new CURLFile($temp,$payload[0],'test.'.$ext)];
  $r=request('GA1','digdocs/save',$fields,true);unlink($temp);
  $stmt=$db->prepare('SELECT * FROM hrdga_docsdig_documents WHERE title=?');$stmt->bind_param('s',$title);$stmt->execute();$doc=$stmt->get_result()->fetch_assoc();
  check(in_array($r[0],[302,303,307])&&$doc,"upload $ext");if(!$doc)continue;
  $id=(int)$doc['id'];$documents[$id]=$doc;
  check(is_file($storage.'/'.$doc['storage_name']) && hash_file('sha256',$storage.'/'.$doc['storage_name'])===hash('sha256',$payload[1]),"$ext physically stored in upload/digdoc");
  foreach(['admin','HRD2','GA1'] as $user){
   $r=request($user,'digdocs/preview/'.$id);
   $preview=$ext==='txt'?(json_decode($r[1],true)['text']??null):$r[1];
   check($r[0]===200&&$preview===$payload[1],"$user preview $ext content");
   check((bool)preg_grep('/^Cache-Control:.*no-store/i',$r[2]),"$user preview $ext no-store");
   $r=request($user,'digdocs/download/'.$id);
   check($r[0]===200&&hash('sha256',$r[1])===hash('sha256',$payload[1]),"$user download $ext checksum");
  }
  foreach(['anonymous','yunika','alif'] as $user){
   foreach(['preview','download','detail'] as $action){$r=request($user,'digdocs/'.$action.'/'.$id);check($r[0]===($user==='anonymous'?401:403),"$user denied $action $ext");}
   $r=request($user,'digdocs/delete/'.$id,['version'=>1,'digdocs_csrf'=>$csrf]);check($r[0]===($user==='anonymous'?401:403),"$user denied delete $ext");
   $r=request($user,'digdocs/save',['title'=>'Unauthorized','digdocs_csrf'=>$csrf]);check($r[0]===($user==='anonymous'?401:403),"$user denied upload $ext");
  }
  // A logged-in permitted user cannot delete without the CSRF token.
  $r=request('GA1','digdocs/delete/'.$id,['version'=>1,'digdocs_csrf'=>'wrong']);check($r[0]===403,'invalid CSRF delete rejected '.$ext);
  check(is_file($storage.'/'.$doc['storage_name']),'unauthorized attempts leave attachment intact '.$ext);
 }
}finally{
 foreach($documents as $id=>$doc){
  $csrf=token('admin','digdocs/detail/'.$id);
  $r=request('admin','digdocs/delete/'.$id,['version'=>$doc['version'],'digdocs_csrf'=>$csrf]);
  check(in_array($r[0],[302,303,307]),'permitted delete '.$id);
  check((int)$db->query("SELECT COUNT(*) FROM hrdga_docsdig_documents WHERE id=$id")->fetch_row()[0]===0,'deleted metadata '.$id);
  check(!file_exists($storage.'/'.$doc['storage_name']),'deleted physical file '.$id);
  $r=request('admin','digdocs/download/'.$id);check($r[0]===404,'deleted download unavailable '.$id);
  $r=request('admin','digdocs/preview/'.$id);check($r[0]===404,'deleted preview unavailable '.$id);
  check((int)$db->query("SELECT COUNT(*) FROM hrdga_docsdig_audit WHERE document_id=$id AND action='deleted'")->fetch_row()[0]===1,'deletion audit retained '.$id);
 }
 foreach($cookies as $user=>$path){request($user,'logout');if(is_file($path))unlink($path);}
 check(glob($storage.'/*')===$baseline,'storage restored to original file list');
}
echo "Checks: $checks; failures: ".count($failures)."\n";exit($failures?1:0);
