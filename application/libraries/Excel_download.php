<?php
defined('BASEPATH') or exit('No direct script access allowed');

/** Build and validate the workbook before starting an XLSX response. */
class Excel_download
{
    public function send($buildWorkbook)
    {
        $file = null;
        $stream = null;
        $stage = 'build_workbook';
        ob_start();
        set_error_handler(function ($severity, $message, $source, $line) {
            if (!(error_reporting() & $severity)) {
                return false;
            }
            throw new ErrorException($message, 0, $severity, $source, $line);
        });

        try {
            $workbook = call_user_func($buildWorkbook);
            $stage = 'write_xlsx';
            $file = tempnam(sys_get_temp_dir(), 'hrd_dist_');
            if ($file === false) {
                throw new RuntimeException('Cannot create temporary export file');
            }
            $writer = PHPExcel_IOFactory::createWriter($workbook, 'Excel2007');
            $writer->save($file);

            $stage = 'validate_xlsx';
            $zip = new ZipArchive();
            if ($zip->open($file, ZipArchive::CHECKCONS) !== true) {
                throw new RuntimeException('Export is not a valid XLSX archive');
            }
            $valid = $zip->locateName('[Content_Types].xml') !== false
                && $zip->locateName('xl/workbook.xml') !== false
                && $zip->locateName('xl/worksheets/sheet1.xml') !== false;
            $zip->close();
            if (!$valid) {
                throw new RuntimeException('Export archive has no workbook/worksheet');
            }
            $stage = 'prepare_response';
            $stream = fopen($file, 'rb');
            if ($stream === false) {
                throw new RuntimeException('Cannot read generated export file');
            }
            $stat = fstat($stream);
            if ($stat === false || $stat['size'] === 0) {
                throw new RuntimeException('Generated export file is empty');
            }
            if (headers_sent()) {
                throw new RuntimeException('Response output was already sent before export');
            }
            while (ob_get_level() > 0) {
                if (!ob_end_clean()) {
                    throw new RuntimeException('Cannot clear response output buffer');
                }
            }
        } catch (Throwable $error) {
            restore_error_handler();
            if (is_resource($stream)) {
                fclose($stream);
            }
            if (is_string($file) && is_file($file)) {
                unlink($file);
            }
            while (ob_get_level() > 0 && @ob_end_clean()) {
                // Discard PHP/HTML output; failed exports must not be XLSX downloads.
            }
            $message = 'export_hrd_lap_distribusi: ' . (string) $error;
            $logged = $this->writeExportLog($error, $stage);
            log_message('error', $message);
            // Keep diagnostics available when CodeIgniter log_threshold is zero.
            error_log($message);
            $logHint = $logged
                ? 'Detail tersimpan di application/logs/export_hrd_lap_distribusi-' . date('Y-m-d') . '.php.'
                : 'Log khusus tidak dapat ditulis. Periksa izin tulis folder application/logs.';
            show_error('Ekspor laporan distribusi gagal. ' . $logHint, 500);
            return;
        }

        restore_error_handler();
        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment; filename="laporan_keluar_masuk_distribusi.xlsx"');
        header('Content-Length: ' . $stat['size']);
        header('Cache-Control: private, no-store, max-age=0');
        header('X-Content-Type-Options: nosniff');
        try {
            fpassthru($stream);
        } finally {
            fclose($stream);
            unlink($file);
        }
        exit;
    }

    protected function getLogDirectory()
    {
        return APPPATH . 'logs';
    }

    /** Write diagnostics independently of CodeIgniter log_threshold. */
    protected function writeExportLog(Throwable $error, $stage)
    {
        $handle = null;
        try {
            $directory = $this->getLogDirectory();
            if (!is_dir($directory) && !@mkdir($directory, 0750, true) && !is_dir($directory)) {
                return false;
            }
            $trace = array();
            foreach ($error->getTrace() as $frame) {
                // Omit function arguments, session values and request payloads.
                $trace[] = array(
                    'file' => isset($frame['file']) ? $frame['file'] : null,
                    'line' => isset($frame['line']) ? $frame['line'] : null,
                    'call' => (isset($frame['class']) ? $frame['class'] : '')
                        . (isset($frame['type']) ? $frame['type'] : '')
                        . (isset($frame['function']) ? $frame['function'] : '')
                );
            }
            $entry = json_encode(array(
                'time' => date('c'),
                'route' => 'export_hrd_lap_distribusi',
                'stage' => $stage,
                'php_version' => PHP_VERSION,
                'sapi' => PHP_SAPI,
                'exception' => get_class($error),
                'severity' => $error instanceof ErrorException ? $error->getSeverity() : null,
                'message' => $error->getMessage(),
                'file' => $error->getFile(),
                'line' => $error->getLine(),
                'trace' => $trace
            ), JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE);
            if ($entry === false) {
                return false;
            }
            $handle = @fopen($directory . '/export_hrd_lap_distribusi-' . date('Y-m-d') . '.php', 'ab');
            if ($handle === false || !@flock($handle, LOCK_EX)) {
                return false;
            }
            $stat = @fstat($handle);
            if ($stat === false) {
                return false;
            }
            $content = ($stat['size'] === 0
                ? "<?php defined('BASEPATH') OR exit('No direct script access allowed'); ?>\n\n" : '')
                . $entry . "\n\n";
            for ($written = 0, $length = strlen($content); $written < $length; $written += $bytes) {
                $bytes = @fwrite($handle, substr($content, $written));
                if ($bytes === false || $bytes === 0) {
                    return false;
                }
            }
            return @fflush($handle);
        } catch (Throwable $loggingError) {
            return false;
        } finally {
            if (is_resource($handle)) {
                @flock($handle, LOCK_UN);
                @fclose($handle);
            }
        }
    }
}
