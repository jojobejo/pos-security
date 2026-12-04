<?php
// Writes fixture records ONLY into the explicit isolated database below.
if (PHP_SAPI !== 'cli') exit(1);
$database=$argv[1]??'';
if(!preg_match('/^codex_pos_hrdga_test_[0-9_]+$/D',$database)) throw new RuntimeException('Test database required');
mysqli_report(MYSQLI_REPORT_ERROR|MYSQLI_REPORT_STRICT);
$db=new mysqli('localhost','root','',$database); $db->set_charset('utf8mb4');
$base='http://127.0.0.1:8097/'; $checks=0; $failures=[];
function verify($ok,$message) {global $checks,$failures; $checks++; if(!$ok)$failures[]=$message; echo ($ok?'PASS ':'FAIL ').$message."\n";}
function httpCall($path,$post=null) {
 global $base,$cookie;
 $ch=curl_init($base.$path);
 curl_setopt_array($ch,[CURLOPT_RETURNTRANSFER=>true,CURLOPT_COOKIEFILE=>$cookie,CURLOPT_COOKIEJAR=>$cookie,CURLOPT_TIMEOUT=>60]);
 if($post!==null) {curl_setopt($ch,CURLOPT_POST,true);curl_setopt($ch,CURLOPT_POSTFIELDS,http_build_query($post));}
 $body=curl_exec($ch); $code=curl_getinfo($ch,CURLINFO_HTTP_CODE); curl_close($ch);
 return [$code,$body];
}
$template=$db->query('SELECT * FROM hrdga_users LIMIT 1')->fetch_assoc();
$password='FixtureOnly-2026!';
foreach(['admin'=>['IT',1],'HRD2'=>['HRD&GA',2],'HRD4'=>['HRD GA',2],'GA1'=>['HRD&GA',2],
 'yunika'=>['LOGISTIK',1],'alif'=>['LOGISTIK',1]] as $name=>$role) {
 $escaped=$db->real_escape_string($name);
 $row=$db->query("SELECT * FROM hrdga_users WHERE BINARY username='$escaped' LIMIT 1")->fetch_assoc();
 $fields=['username'=>$name,'nama_user'=>$name,'departemen'=>$role[0],'akses_lv'=>$role[1],'password'=>password_hash($password,PASSWORD_DEFAULT)];
 if($row) {
  $pairs=[]; foreach($fields as $key=>$val)$pairs[]="`$key`='".$db->real_escape_string((string)$val)."'";
  $db->query('UPDATE hrdga_user SET '.implode(',',$pairs).' WHERE id='.(int)$row['id']);
  $id=(int)$row['id'];
 } else {
  $data=array_merge($template,$fields); unset($data['id']);
  $values=array_map(function($v)use($db){return $v===null?'NULL':"'".$db->real_escape_string((string)$v)."'";},array_values($data));
  $db->query('INSERT INTO hrdga_user (`'.implode('`,`',array_keys($data)).'`) VALUES ('.implode(',',$values).')');
  $id=$db->insert_id;
 }
 if(in_array($name,['admin','HRD2','GA1'],true)) $db->query("INSERT INTO hrdga_docsdig_access(username,user_id) VALUES ('$escaped',$id) ON DUPLICATE KEY UPDATE user_id=VALUES(user_id)");
}
// Credentials and records above are deliberately isolated fixtures.
$cookie=tempnam(sys_get_temp_dir(),'pos-fixture-');
$r=httpCall('process',['user_isi'=>'admin','pass_isi'=>$password]); verify(in_array($r[0],[302,303,307]),'login through hrdga_user compatibility view');
$pages=['dashboard','truckoprational','deliveriorder','tmp_logistik_distribusi','tracking_driver','hrd_lap_distribusi',
 'hrd_lap_tamu','hrd_add_tamu','hrd_data_truk','hrd_truck_cek','hrd_chelklist_kendaraan','all_laporan_chelist_kendaraan',
 'hrd_lap_Karyawan_KM','hrd_lap_expedisi','hrd_lap_paket_pos','hrd_lap_issue','hrd_all_karyawan','userAdmin','digdocs','digdocs/add','digdocs/notifications'];
foreach($pages as $path) {
 $r=httpCall($path); file_put_contents(sys_get_temp_dir().'/pos-fixture-'.str_replace('/','_',$path).'.html',$r[1]);
 verify($r[0]===200 && !preg_match('/A Database Error Occurred|Fatal error|Severity:|Uncaught /',$r[1]),'page '.$path.' HTTP '.$r[0]);
}
foreach(['get_server_lap_dis','lap_tamu_serverside','lap_karykm_serverside','lap_expedisi_serverside',
 'lap_penerimaan_pos_serverside','ajax_checklist_kendaraan','ajax_truck_checkup_list','ajax_truck_master_checklist','ajax_mekanik_kategori_list'] as $path) {
 $r=httpCall($path,['draw'=>1,'start'=>0,'length'=>10,'search'=>['value'=>'']]);
 verify($r[0]===200 && is_array(json_decode($r[1],true)),'JSON '.$path.' HTTP '.$r[0]);
 if(!is_array(json_decode($r[1],true))) file_put_contents(sys_get_temp_dir().'/pos-fixture-'.str_replace('/','_',$path).'.html',$r[1]);
}
// User management must be able to update through the view.
$id=(int)$db->query("SELECT id FROM hrdga_users WHERE username='alif'")->fetch_row()[0];
$r=httpCall('updateUser/'.$id,['username'=>'alif','nama_user'=>'Alif Fixture','password'=>'']);
verify(in_array($r[0],[302,303,307]) && $db->query("SELECT nama_user FROM hrdga_users WHERE id=$id")->fetch_row()[0]==='Alif Fixture','User Management updates physical hrdga_users via view');
httpCall('logout');
foreach(['yunika','alif'] as $name) {
 httpCall('process',['user_isi'=>$name,'pass_isi'=>$password]);
 $r=httpCall('hrd_lap_paket_pos'); verify($r[0]===200,'package page '.$name);
 foreach(['tambah_penerimaan_paket','edit_penerimaan_paket','hapus_penerimaan_paket'] as $path) {
  $r=httpCall($path,[]); verify($r[0]===403,"$name denied $path");
 }
 $r=httpCall('digdocs');verify($r[0]===403,"$name denied archive");
 httpCall('logout');
}
httpCall('process',['user_isi'=>'GA1','pass_isi'=>$password]);
$r=httpCall('digdocs'); verify($r[0]===200,'archive grant joins compatibility view');
// Actual upload/download/renew/delete and audit on isolated storage/database.
$r=httpCall('digdocs/add');
preg_match('/name="digdocs_csrf" value="([^"]+)"/',$r[1],$token);
$text=tempnam(sys_get_temp_dir(),'pos-archive-'); file_put_contents($text,'Migrated schema attachment test');
$ch=curl_init($base.'digdocs/save');
curl_setopt_array($ch,[CURLOPT_RETURNTRANSFER=>true,CURLOPT_COOKIEFILE=>$cookie,CURLOPT_COOKIEJAR=>$cookie,
 CURLOPT_POST=>true,CURLOPT_POSTFIELDS=>['digdocs_csrf'=>$token[1]??'', 'title'=>'CODEX MIGRATION TEST',
 'category'=>'TEST','document_number'=>'TEST','description'=>'Isolated test', 'issued_on'=>'2026-12-01',
 'expires_on'=>'2026-12-10','recurrence'=>'monthly','reminder_days'=>'30','reminder_frequency'=>'daily',
 'attachment'=>new CURLFile($text,'text/plain','migration-test.txt')]]);
$body=curl_exec($ch);$code=curl_getinfo($ch,CURLINFO_HTTP_CODE);curl_close($ch);unlink($text);
$doc=$db->query("SELECT * FROM hrdga_docsdig_documents WHERE title='CODEX MIGRATION TEST' ORDER BY id DESC LIMIT 1")->fetch_assoc();
verify(in_array($code,[302,303,307]) && $doc,'archive upload writes metadata and audit');
if($doc) {
 $id=(int)$doc['id'];
 $r=httpCall('digdocs/download/'.$id);verify($r[0]===200 && $r[1]==='Migrated schema attachment test','archive authenticated download');
 $r=httpCall('digdocs/detail/'.$id);preg_match('/name="digdocs_csrf" value="([^"]+)"/',$r[1],$token);
 httpCall('digdocs/renew/'.$id,['digdocs_csrf'=>$token[1]??'','version'=>$doc['version'],'next_expiry'=>'2027-01-10']);
 $doc=$db->query("SELECT * FROM hrdga_docsdig_documents WHERE id=$id")->fetch_assoc();
 verify($doc['expires_on']==='2027-01-10','archive renewal saved');
 $r=httpCall('digdocs/detail/'.$id);preg_match('/name="digdocs_csrf" value="([^"]+)"/',$r[1],$token);
 httpCall('digdocs/delete/'.$id,['digdocs_csrf'=>$token[1]??'','version'=>$doc['version']]);
 verify((int)$db->query("SELECT COUNT(*) FROM hrdga_docsdig_documents WHERE id=$id")->fetch_row()[0]===0,'archive delete saved');
 verify((int)$db->query("SELECT COUNT(*) FROM hrdga_docsdig_audit WHERE document_id=$id")->fetch_row()[0]>=3,'archive audit retained');
}
httpCall('logout');
httpCall('process',['user_isi'=>'admin','pass_isi'=>$password]);
// Create package via real endpoint, then confirm through shared logistics queue.
$r=httpCall('tambah_penerimaan_paket',['tanggal'=>'2026-12-03','kd_penerima'=>'LOGISTIK',
 'keterangan_1'=>'CODEX MIGRATION PACKAGE','tanggal_terima_1'=>'2026-12-03','tanggal_terima_2'=>'',
 'jam_terima_1'=>'12:00','jam_terima_2'=>'','inputer'=>'admin']);
$package=$db->query("SELECT id FROM hrdga_terima_paket WHERE keterangan_1='CODEX MIGRATION PACKAGE' ORDER BY id DESC LIMIT 1")->fetch_row();
verify($r[0]===200 && $package,'package input saved on migrated table');
$yunika=(int)$db->query("SELECT id FROM hrdga_users WHERE username='yunika'")->fetch_row()[0];
$r=httpCall('tambah_lap_expedisi',['tanggal'=>'2026-12-03','jammasuk'=>'12:00','jamkeluar'=>'',
 'nopol'=>'TEST','namadriver'=>'TEST','notlpndriver'=>'0','perusahaanpengirim'=>'TEST','namabarang'=>'TEST',
 'jumlahbarang'=>'1','keterangan'=>'CODEX MIGRATION EXPEDISI','inputer'=>'admin','penerima_berkas_id'=>$yunika]);
$exp=$db->query("SELECT id FROM hrdga_expedisi WHERE keterangan='CODEX MIGRATION EXPEDISI' ORDER BY id DESC LIMIT 1")->fetch_row();
verify(in_array($r[0],[302,303,307]) && $exp,'expedition input resolves migrated account view');
foreach(['export_excel','export_laporan_issue'] as $path) {
 $r=httpCall($path); file_put_contents(sys_get_temp_dir().'/pos-fixture-'.$path.'.bin',$r[1]);
 verify($r[0]===200 && substr($r[1],0,2)==='PK','XLSX export '.$path.' HTTP '.$r[0]);
 $zip=new ZipArchive; $opened=$zip->open(sys_get_temp_dir().'/pos-fixture-'.$path.'.bin');
 verify($opened===true && $zip->locateName('xl/workbook.xml')!==false,'valid XLSX workbook '.$path);
 if($opened===true)$zip->close();
}
$r=httpCall('tambah_lap_issue',['tanggal'=>'2026-12-03','issue'=>'CODEX MIGRATION ISSUE','lokasi'=>'TEST','nama'=>'TEST']);
$issue=$db->query("SELECT id FROM hrdga_issue WHERE issue='CODEX MIGRATION ISSUE' ORDER BY id DESC LIMIT 1")->fetch_row();
verify(in_array($r[0],[302,303,307]) && $issue,'issue input saved');
if($issue) {
 $r=httpCall('edit_lap_issue',['id'=>$issue[0],'tanggal'=>'2026-12-03','issue'=>'CODEX MIGRATION ISSUE EDIT','lokasi'=>'TEST','nama'=>'TEST']);
 verify($db->query('SELECT issue FROM hrdga_issue WHERE id='.(int)$issue[0])->fetch_row()[0]==='CODEX MIGRATION ISSUE EDIT','issue edit saved');
 $r=httpCall('hapus_lap_issue',['id_isi'=>$issue[0]]);
 verify(in_array($r[0],[302,303,307]) && (int)$db->query('SELECT COUNT(*) FROM hrdga_issue WHERE id='.(int)$issue[0])->fetch_row()[0]===0,'issue delete uses correct HRD model');
}
httpCall('logout');httpCall('process',['user_isi'=>'yunika','pass_isi'=>$password]);
if($package) {
 $r=httpCall('konfirmasi_penerimaan_paket',['id'=>$package[0],'tanggal_terima_2'=>'2026-12-03','jam_terima_2'=>'12:30']);
 verify((int)$db->query('SELECT status FROM hrdga_terima_paket WHERE id='.(int)$package[0])->fetch_row()[0]===1,'Yunika confirms logistics package');
}
if($exp) {
 $r=httpCall('konfirmasi_penerimaan_expedisi',['expedisi_id'=>$exp[0],'id'=>$exp[0],'catatan'=>'fixture']);
 verify($db->query('SELECT status_berkas FROM hrdga_expedisi WHERE id='.(int)$exp[0])->fetch_row()[0]==='SUDAH_DITERIMA','Yunika confirms expedition');
 verify((int)$db->query('SELECT COUNT(*) FROM hrdga_expedisi_penerimaan_riwayat WHERE expedisi_id='.(int)$exp[0])->fetch_row()[0]===1,'expedition history saved');
}
httpCall('logout'); unlink($cookie);
echo "Checks: $checks; failures: ".count($failures)."\n";
exit($failures?1:0);
