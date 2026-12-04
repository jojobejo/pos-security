<?php
if(PHP_SAPI!=='cli')exit(1);
define('BASEPATH',__DIR__);
define('FCPATH',dirname(__DIR__).DIRECTORY_SEPARATOR);
$_SERVER['DOCUMENT_ROOT']='C:/xampp/htdocs';
class StorageConfigStub {
 public $path;
 function load($name){}
 function item($name){return $this->path;}
}
$ci=(object)['config'=>new StorageConfigStub];
function &get_instance(){global $ci;return $ci;}
require FCPATH.'application/libraries/Digdocs_storage.php';
$ci->config->path=FCPATH.'upload/digdoc';
$storage=new Digdocs_storage;
$files=glob(FCPATH.'upload/digdoc/*');$verified=false;
foreach($files as $file){if(preg_match('/^[a-f0-9]{64}$/D',basename($file))){$handle=$storage->open(basename($file));if(!$handle)throw new RuntimeException('Cannot read archive');fclose($handle);$verified=true;break;}}
if(!$verified)throw new RuntimeException('No attachments found');
echo "PASS protected application storage can read attachment\n";
$ci->config->path=FCPATH.'uploads';
try{new Digdocs_storage;throw new LogicException('Unprotected public path accepted');}
catch(RuntimeException $e){echo "PASS other public storage paths rejected\n";}
try{$storage->open('../index.php');throw new LogicException('Traversal accepted');}
catch(RuntimeException $e){echo "PASS traversal rejected\n";}
