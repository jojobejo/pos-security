<?php
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }

error_reporting(E_ALL);
set_error_handler(function ($severity, $message, $file, $line) {
    if (error_reporting() & $severity) {
        throw new ErrorException($message, 0, $severity, $file, $line);
    }
    return false;
});
function requireExportHttp($condition, $message)
{
    if (!$condition) { throw new RuntimeException($message); }
}
$socket = stream_socket_server('tcp://127.0.0.1:0', $errno, $errstr);
requireExportHttp($socket !== false, 'Cannot reserve local test port');
$address = stream_socket_get_name($socket, false);
fclose($socket);
$log = tempnam(sys_get_temp_dir(), 'hrd_http_log_');
$download = tempnam(sys_get_temp_dir(), 'hrd_http_xlsx_');
$dedicatedDirectory = $log . '_dedicated';
mkdir($dedicatedDirectory, 0750);
file_put_contents($dedicatedDirectory . '/blocked', 'Simulate unavailable log directory');
$dedicatedLog = $dedicatedDirectory . '/logs/export_hrd_lap_distribusi-' . date('Y-m-d') . '.php';
$command = array(PHP_BINARY);
if (php_ini_loaded_file()) { $command[] = '-c'; $command[] = php_ini_loaded_file(); }
$command = array_merge($command, array('-S', $address, __DIR__ . '/fixtures/hrd_distribution_export.php'));
$environment = getenv();
$environment['HRD_EXPORT_TEST_LOG_DIR'] = $dedicatedDirectory;
$process = proc_open($command, array(0 => array('pipe', 'r'), 1 => array('file', $log, 'a'), 2 => array('file', $log, 'a')), $pipes, dirname(__DIR__), $environment);
requireExportHttp(is_resource($process), 'Cannot start local HTTP test server');
fclose($pipes[0]);
try {
    $ready = false;
    for ($attempt = 0; $attempt < 50; $attempt++) {
        $connection = @stream_socket_client('tcp://' . $address, $errno, $errstr, 0.1);
        if ($connection) { fclose($connection); $ready = true; break; }
        usleep(100000);
    }
    requireExportHttp($ready, 'Local HTTP test server did not start');
    foreach (array('empty', 'data', 'output', 'warning', 'warning_again', 'log_failure') as $case) {
        $body = file_get_contents('http://' . $address . '/?case=' . $case, false,
            stream_context_create(array('http' => array('ignore_errors' => true, 'timeout' => 20))));
        $headers = implode("\n", $http_response_header);
        if (in_array($case, array('warning', 'warning_again', 'log_failure'), true)) {
            requireExportHttp(strpos($headers, '500') !== false, 'Warning must produce HTTP 500');
            requireExportHttp(stripos($headers, 'Content-Disposition:') === false, 'Failed export must not be an attachment');
            requireExportHttp(strpos($body, 'Ekspor laporan distribusi gagal') !== false, 'Expected user error message');
            requireExportHttp(strpos($body, 'Fixture export warning') === false, 'Internal error must stay in log');
            if ($case === 'log_failure') {
                requireExportHttp(strpos($body, 'Periksa izin tulis folder application/logs') !== false, 'Unavailable log directory must be explained');
            } else {
                requireExportHttp(strpos($body, 'application/logs/export_hrd_lap_distribusi-') !== false, 'Failure must identify dedicated log location');
            }
            continue;
        }
        requireExportHttp(strpos($headers, '200 OK') !== false, $case . ': expected HTTP 200; ' . $body);
        requireExportHttp(stripos($headers, 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet') !== false, 'Expected XLSX MIME');
        requireExportHttp(strpos($headers, 'filename="laporan_keluar_masuk_distribusi.xlsx"') !== false, 'Expected attachment name');
        requireExportHttp(stripos($headers, 'Content-Length: ' . strlen($body)) !== false, 'Content-Length must match bytes');
        requireExportHttp(substr($body, 0, 4) === "PK\x03\x04", 'ZIP signature must start at byte zero');
        file_put_contents($download, $body);
        $zip = new ZipArchive();
        requireExportHttp($zip->open($download, ZipArchive::CHECKCONS) === true, 'Invalid ZIP response');
        for ($index = 0; $index < $zip->numFiles; $index++) {
            $name = $zip->getNameIndex($index);
            if (substr($name, -4) === '.xml' || substr($name, -5) === '.rels') {
                requireExportHttp(simplexml_load_string($zip->getFromName($name)) !== false, 'Invalid XML: ' . $name);
            }
        }
        $strings = $zip->getFromName('xl/sharedStrings.xml');
        requireExportHttp(strpos($strings, 'KETERANGAN') !== false, 'Report must contain column M');
        if ($case !== 'empty') {
            requireExportHttp(strpos($strings, 'B 1234 TEST') !== false, 'Report must contain source data');
            requireExportHttp(strpos($strings, 'Gudang &amp; Kantor') !== false, 'Data must be XML escaped');
        }
        $zip->close();
        requireExportHttp(!file_exists($dedicatedLog), 'Successful export must not create an error log');
    }
    $dedicatedContent = file_get_contents($dedicatedLog);
    requireExportHttp(substr_count($dedicatedContent, '<?php') === 1, 'Log protection header must occur once');
    $entries = explode("\n\n", trim(substr($dedicatedContent, strpos($dedicatedContent, '?>') + 2)));
    requireExportHttp(count($entries) === 2, 'Repeated failures must append two entries');
    foreach ($entries as $entry) {
        $details = json_decode($entry, true);
        requireExportHttp(is_array($details), 'Log entry must contain valid JSON');
        requireExportHttp($details['message'] === 'Fixture export warning', 'Dedicated log must contain original error');
        requireExportHttp($details['stage'] === 'build_workbook', 'Log must identify failing stage');
        requireExportHttp($details['php_version'] === PHP_VERSION, 'Log must identify runtime');
        requireExportHttp($details['severity'] === E_USER_WARNING, 'Log must identify severity');
        requireExportHttp(strpos($details['file'], 'hrd_distribution_export.php') !== false && $details['line'] > 0, 'Log must identify source file and line');
        requireExportHttp(!empty($details['trace']) && !isset($details['trace'][0]['args']), 'Trace must omit arguments');
    }
    requireExportHttp(strpos(file_get_contents($log), 'Fixture export warning') !== false, 'Failure must be logged');
    echo 'PASS: controller HTTP/XLSX, daily dedicated log creation/append with global logging disabled, diagnostics, unwritable log fallback; PHP ' . PHP_VERSION . PHP_EOL;
} finally {
    proc_terminate($process);
    proc_close($process);
    unlink($log);
    unlink($download);
    if (file_exists($dedicatedLog)) { unlink($dedicatedLog); }
    if (is_dir($dedicatedDirectory . '/logs')) { rmdir($dedicatedDirectory . '/logs'); }
    unlink($dedicatedDirectory . '/blocked');
    rmdir($dedicatedDirectory);
}
