<?php
defined('BASEPATH') or exit('No direct script access allowed');

/** Build and validate the workbook before starting an XLSX response. */
class Excel_download
{
    public function send($buildWorkbook)
    {
        $file = null;
        $stream = null;
        ob_start();
        set_error_handler(function ($severity, $message, $source, $line) {
            if (!(error_reporting() & $severity)) {
                return false;
            }
            throw new ErrorException($message, 0, $severity, $source, $line);
        });

        try {
            $workbook = call_user_func($buildWorkbook);
            $file = tempnam(sys_get_temp_dir(), 'hrd_dist_');
            if ($file === false) {
                throw new RuntimeException('Cannot create temporary export file');
            }
            $writer = PHPExcel_IOFactory::createWriter($workbook, 'Excel2007');
            $writer->save($file);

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
            log_message('error', $message);
            // Keep diagnostics available when CodeIgniter log_threshold is zero.
            error_log($message);
            show_error('Ekspor laporan distribusi gagal. Silakan hubungi IT untuk memeriksa log aplikasi.', 500);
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
}
