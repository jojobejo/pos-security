<?php
define('BASEPATH', __DIR__);
class MY_Controller {}
class SessionStub {
    public $data = ['id' => 17, 'password_csrf' => 'valid-token'];
    public $flash = [];
    public $rotated = false;
    function userdata($key) { return $this->data[$key] ?? null; }
    function set_flashdata($key, $value) { $this->flash[$key] = $value; }
    function unset_userdata($key) { unset($this->data[$key]); }
    function sess_regenerate($destroy) { $this->rotated = $destroy; }
}
class InputStub {
    public $method = 'POST';
    public $data = [];
    function method($upper) { return $this->method; }
    function post($key) { return $this->data[$key] ?? null; }
}
class UserStub {
    public $hash;
    public $writes = [];
    public $success = true;
    function get_password_account($id) { return (object) ['password' => $this->hash]; }
    function change_own_password($id, $previous, $hash) {
        $this->writes[] = [$id, $previous, $hash];
        return $this->success;
    }
}
function redirect($path) {}
function show_error($message, $status) { throw new RuntimeException((string) $status); }
function check($ok, $message) { if (!$ok) throw new Exception($message); echo "PASS $message\n"; }
require __DIR__.'/../application/controllers/user/Password.php';
function fixture($changes = []) {
    $c = (new ReflectionClass('Password'))->newInstanceWithoutConstructor();
    $c->session = new SessionStub;
    $c->input = new InputStub;
    $c->M_User = new UserStub;
    $c->M_User->hash = password_hash('old-secret', PASSWORD_DEFAULT);
    $c->input->data = array_merge(['password_csrf' => 'valid-token', 'current_password' => 'old-secret',
        'new_password' => 'new-secret-123', 'confirm_password' => 'new-secret-123', 'id' => 999], $changes);
    return $c;
}
foreach ([['current_password' => 'wrong'], ['new_password' => 'short'], ['confirm_password' => 'mismatch'],
    ['new_password' => 'old-secret', 'confirm_password' => 'old-secret'], ['new_password' => []],
    ['new_password' => str_repeat('a', 73)], ['new_password' => "abc\0defgh"]] as $input) {
    $c = fixture($input); $c->update();
    check(!$c->M_User->writes && isset($c->session->flash['gagal']), 'invalid password rejected');
}
foreach (['GET', 'POST'] as $method) {
    $c = fixture(['password_csrf' => 'invalid']); $c->input->method = $method;
    try { $c->update(); throw new Exception('request accepted'); }
    catch (RuntimeException $e) { check($e->getMessage() === ($method === 'GET' ? '405' : '403') && !$c->M_User->writes, 'method/token rejected'); }
}
$c = fixture(); $c->update();
check($c->M_User->writes[0][0] === 17, 'target uses session identity despite posted id');
check(password_verify('new-secret-123', $c->M_User->writes[0][2]), 'new password stored as valid hash');
check($c->session->rotated && !isset($c->session->data['password_csrf']) && isset($c->session->flash['success']), 'success rotates session and token');
$c = fixture(); $c->M_User->success = false; $c->update();
check(isset($c->session->flash['gagal']) && !$c->session->rotated, 'failed database update reported');
