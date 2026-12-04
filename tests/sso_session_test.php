<?php
// Offline regression checks; no database or Portal requests.
define('BASEPATH', __DIR__);
define('APPPATH', dirname(__DIR__) . '/application/');
class FakeConfig {
    function load($name, $section) {}
    function item($key, $section) { return []; }
}
class FakeSession {
    public $data = [];
    function userdata($key) { return $this->data[$key] ?? null; }
    function unset_userdata($keys) { foreach ((array) $keys as $key) unset($this->data[$key]); }
}
$ci = (object) ['config' => new FakeConfig, 'session' => new FakeSession];
function &get_instance() { global $ci; return $ci; }
function check($condition, $label) {
    if (!$condition) throw new RuntimeException($label);
    echo "PASS $label\n";
}
require APPPATH . 'libraries/Portal_sso.php';
require APPPATH . 'libraries/Pos_session.php';
$sso = new Portal_sso(['portal_base_url' => 'https://portal.example', 'client_id' => 'pos_security',
    'client_secret' => 'test-only', 'redirect_uri' => 'https://pos.example/sso/callback']);
check($sso->isConfigured(), 'HTTPS configuration accepted');
$tx = $sso->createAuthorizationRequest(1000);
parse_str(parse_url($tx['authorize_url'], PHP_URL_QUERY), $query);
check($query['code_challenge'] === $sso->base64UrlEncode(hash('sha256', $tx['code_verifier'], true)), 'PKCE S256 challenge');
check(!isset($query['client_secret']) && !isset($query['code_verifier']), 'authorize URL contains no secret/verifier');
check($sso->validateCallbackTransaction($tx, $tx['state'], 1001)['valid'], 'valid state accepted');
check(!$sso->validateCallbackTransaction($tx, 'wrong', 1001)['valid'], 'wrong state rejected');
check(!$sso->validateCallbackTransaction($tx, $tx['state'], 1121)['valid'], 'expired state rejected');
check(!$sso->validateCallbackTransaction(null, $tx['state'], 1001)['valid'], 'missing/consumed transaction rejected');
$payload = ['success' => true, 'data' => ['app_code' => 'pos_security', 'state' => $tx['state'],
    'client_account_username' => 'GA1', 'user' => ['sub' => 'tb_users:7', 'auth_source' => 'tb_users',
    'user_id' => 7, 'username' => 'portal-user', 'name' => 'Portal User']]];
check($sso->validateTokenClaims($payload, $tx['state'])['valid'], 'consistent Portal claims accepted');
$bad = $payload; $bad['data']['app_code'] = 'other';
check(!$sso->validateTokenClaims($bad, $tx['state'])['valid'], 'wrong client rejected');
$bad = $payload; $bad['data']['user']['user_id'] = 8;
check(!$sso->validateTokenClaims($bad, $tx['state'])['valid'], 'inconsistent subject rejected');
$bad = $payload; unset($bad['data']['client_account_username']);
check(!$sso->validateTokenClaims($bad, $tx['state'])['valid'], 'unassigned local account rejected');
$guard = new Pos_session;
check(!$guard->is_authenticated(), 'anonymous session rejected');
$ci->session->data = ['status' => 'is_login', 'id' => 1, 'username' => 'GA1', 'akses_lv' => '2'];
check($guard->is_authenticated(), 'valid POS session accepted');
foreach (['id' => 0, 'username' => ' ', 'akses_lv' => '9', 'status' => 'expired'] as $key => $value) {
    $old = $ci->session->data[$key]; $ci->session->data[$key] = $value;
    check(!$guard->is_authenticated(), 'invalid session ' . $key . ' rejected');
    $ci->session->data[$key] = $old;
}
class CI_Model {}
require APPPATH . 'models/M_Auth.php';
class TestAuthModel extends M_Auth {
    public $accounts = [];
    function cek_password($name) { return $this->accounts; }
    function sync_sso_identity_link($provider, $source, $sub, $table, $id, $username) {
        check($table === 'hrdga_user', 'SSO maps to POS account table'); return true;
    }
}
$model = new TestAuthModel;
$claims = $sso->validateTokenClaims($payload, $tx['state'])['claims'];
$account = (object) ['id' => 1, 'username' => 'GA1', 'akses_lv' => 2];
$model->accounts = [$account];
check($model->resolve_sso_local_account('https://portal.example', $claims)['ok'], 'existing POS account accepted');
$model->accounts = [(object) ['id' => 1, 'username' => 'ga1', 'akses_lv' => 2]];
check(!$model->resolve_sso_local_account('https://portal.example', $claims)['ok'], 'case-mismatched account rejected');
$model->accounts = [$account, clone $account];
check(!$model->resolve_sso_local_account('https://portal.example', $claims)['ok'], 'duplicate account rejected');
$model->accounts = [(object) ['id' => 1, 'username' => 'GA1', 'akses_lv' => 2, 'status' => 0]];
check(!$model->resolve_sso_local_account('https://portal.example', $claims)['ok'], 'inactive account rejected');
class CI_Controller {}
$redirect = null;
function redirect($path) { global $redirect; $redirect = $path; }
require APPPATH . 'controllers/Auth.php';
$auth = (new ReflectionClass('Auth'))->newInstanceWithoutConstructor();
$method = new ReflectionMethod('Auth', 'redirect_authenticated_user'); $method->setAccessible(true);
foreach ([['GA1', 'HRD&GA', 'digdocs'], ['HRD2', 'HRD&GA', 'hrd_lap_paket_pos'],
    ['yunika', 'LOGISTIK', 'hrd_lap_expedisi'], ['alif', 'LOGISTIK', 'hrd_lap_expedisi'],
    ['admin', 'IT', 'dashboard']] as $row) {
    $method->invoke($auth, (object) ['username' => $row[0], 'departemen' => $row[1], 'akses_lv' => 1]);
    check($redirect === $row[2], 'preserved landing page ' . $row[0]);
}
echo "All offline checks passed.\n";
