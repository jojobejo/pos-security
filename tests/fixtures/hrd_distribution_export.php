<?php

// Router fixture for the local regression server only; never bootstrap production.
if (PHP_SAPI !== 'cli-server') {
    http_response_code(404);
    exit;
}
error_reporting(E_ALL);
ini_set('display_errors', '1');
define('BASEPATH', dirname(__DIR__, 2) . '/system/');
define('APPPATH', dirname(__DIR__, 2) . '/application/');

// Simulate production log_threshold = 0.
function log_message($level, $message) {}
function show_error($message, $status = 500)
{
    http_response_code($status);
    header('Content-Type: text/plain; charset=UTF-8');
    echo $message;
    exit;
}
class MY_Controller
{
    public $load;
    public $M_Hrd;
    public $excel_download;
}
require APPPATH . 'libraries/Excel_download.php';
class ExportFixtureDownload extends Excel_download
{
    protected function getLogDirectory()
    {
        return getenv('HRD_EXPORT_TEST_LOG_DIR')
            . (isset($_GET['case']) && $_GET['case'] === 'log_failure' ? '/blocked' : '/logs');
    }
}
class ExportFixtureLoader
{
    private $controller;
    public function __construct($controller) { $this->controller = $controller; }
    public function library($name)
    {
        require_once APPPATH . 'libraries/' . $name . '.php';
        $this->controller->excel_download = new ExportFixtureDownload();
    }
}
class ExportFixtureModel
{
    public function get_all_laporan()
    {
        if (isset($_GET['case']) && in_array($_GET['case'], array('warning', 'warning_again', 'log_failure'), true)) {
            trigger_error('Fixture export warning', E_USER_WARNING);
        }
        return $this;
    }
    public function result()
    {
        if (isset($_GET['case']) && $_GET['case'] === 'empty') {
            return array();
        }
        return array((object) array(
            'tglkeluar' => '2026-12-22', 'tglmasuk' => null, 'nopol' => 'B 1234 TEST',
            'nolambung' => '001', 'namadriver' => 'Driver Uji', 'namahelper' => null,
            'tujuan' => 'Gudang & Kantor', 'jamkeluar' => '08:00', 'kmkeluar' => 123,
            'jammasuk' => null, 'kmmasuk' => null, 'keterangan' => 'Uji ekspor'
        ));
    }
}
require APPPATH . 'controllers/hrd/C_Hrd.php';
$controller = (new ReflectionClass('C_Hrd'))->newInstanceWithoutConstructor();
$controller->load = new ExportFixtureLoader($controller);
$controller->M_Hrd = new ExportFixtureModel();
if (isset($_GET['case']) && $_GET['case'] === 'output') {
    ob_start();
    echo '<html>Previous output must not enter XLSX</html>';
    ob_start();
    echo 'Nested output must not enter XLSX';
}
$controller->export_hrd_lap_distribusi();
