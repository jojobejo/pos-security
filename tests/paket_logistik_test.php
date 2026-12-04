<?php
define('BASEPATH', __DIR__);
class CI_Controller {}
class MY_Controller extends CI_Controller {}
class CI_Model {}
class SessionStub {
    public $username;
    function userdata($key) { return $key === 'username' ? $this->username : 'LOGISTIK'; }
}
class InputStub { function post($key) { return null; } }
class OutputStub {
    public $status;
    function set_status_header($status) { $this->status=$status; return $this; }
    function set_content_type($type) { return $this; }
    function set_output($data) { return $this; }
}
class DbStub {
    public $condition;
    function escape($value) { return "'".$value."'"; }
    function where($condition, $value=null, $escape=null) { $this->condition=$condition; }
}
function check($condition,$message) { if(!$condition) throw new RuntimeException($message); echo "PASS $message\n"; }
require __DIR__.'/../application/controllers/hrd/C_Hrd.php';
require __DIR__.'/../application/models/M_Hrd.php';
$controller=(new ReflectionClass('C_Hrd'))->newInstanceWithoutConstructor();
$controller->session=new SessionStub;
$controller->input=new InputStub;
$controller->output=new OutputStub;
$policy=new ReflectionMethod('C_Hrd','paket_pos_confirmation_only'); $policy->setAccessible(true);
$model=new M_Hrd; $model->db=new DbStub;
$scope=new ReflectionMethod('M_Hrd','apply_pos_paket_owner_scope'); $scope->setAccessible(true);
foreach(['yunika','alif'] as $user) {
    $controller->session->username=$user;
    check($policy->invoke($controller), "$user confirmation-only UI");
    foreach(['tambah_penerimaan_paket','edit_penerimaan_paket','hapus_penerimaan_paket','get_paket_by_id'] as $method) {
        $controller->output->status=null;
        ob_start(); $controller->$method(1); ob_end_clean();
        check($controller->output->status===403, "$user denied $method");
    }
    $scope->invoke($model,$user);
    check(strpos($model->db->condition,"'LOGISTIK'")!==false
        && strpos($model->db->condition,"'ALIF KURNIAWAN'")!==false
        && strpos($model->db->condition,"'YUNIKA'")!==false
        && strpos($model->db->condition,"'IKA'")===false, "$user logistics queue scope");
}
$scope->invoke($model,'MIA');
check($model->db->condition==="UPPER(TRIM(kd_penerima)) IN ('MIA')",'other recipient scope preserved');
