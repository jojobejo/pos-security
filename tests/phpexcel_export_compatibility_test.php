<?php

// Run with the same PHP version as the web server; no database/session required.
error_reporting(E_ALL);
set_error_handler(function ($severity, $message, $file, $line) {
    throw new ErrorException($message, 0, $severity, $file, $line);
});

require dirname(__DIR__) . '/application/third_party/PHPExcel/PHPExcel.php';

function assertExportSame($expected, $actual, $message)
{
    if ($expected !== $actual) {
        throw new RuntimeException($message);
    }
}

function assertExportIterator($iterator, $keys, $valueClass)
{
    $actual = array();
    foreach ($iterator as $key => $value) {
        $actual[] = $key;
        if (!($value instanceof $valueClass)) {
            throw new RuntimeException('Unexpected iterator value: ' . get_class($iterator));
        }
    }
    assertExportSame($keys, $actual, 'Unexpected iterator keys: ' . get_class($iterator));
    assertExportSame(false, $iterator->valid(), 'Iterator must be exhausted');
    $iterator->rewind();
    assertExportSame(true, $iterator->valid(), 'Iterator must rewind');
    assertExportSame($keys[0], $iterator->key(), 'Iterator must return to first key');
}

$excel = new PHPExcel();
$sheet = $excel->getActiveSheet();
$sheet->setCellValue('A1', 'Rekap Laporan Keluar Masuk Distribusi');
$sheet->mergeCells('A1:M1');
$sheet->setCellValue('A3', 'NO');
$sheet->setCellValue('M3', 'KETERANGAN');
$sheet->setCellValue('A4', 1);
$sheet->setCellValue('M4', 'Uji ekspor');
// setTitle triggers the worksheet iterator used by the failing HRD export.
$sheet->setTitle('Laporan Keluar Masuk Distribusi');
$excel->createSheet()->setTitle('Tambahan');

assertExportIterator($excel->getWorksheetIterator(), array(0, 1), 'PHPExcel_Worksheet');
assertExportIterator($sheet->getRowIterator(3, 4), array(3, 4), 'PHPExcel_Worksheet_Row');
assertExportIterator($sheet->getColumnIterator('L', 'M'), array('L', 'M'), 'PHPExcel_Worksheet_Column');
$row = new PHPExcel_Worksheet_Row($sheet, 4);
assertExportIterator($row->getCellIterator('L', 'M'), array('L', 'M'), 'PHPExcel_Cell');
$column = new PHPExcel_Worksheet_Column($sheet, 'M');
assertExportIterator($column->getCellIterator(3, 4), array(3, 4), 'PHPExcel_Cell');
$sparse = $row->getCellIterator('A', 'M');
$sparse->setIterateOnlyExistingCells(true);
assertExportIterator($sparse, array('A', 'L', 'M'), 'PHPExcel_Cell');

$file = tempnam(sys_get_temp_dir(), 'pos_export_');
if ($file === false) {
    throw new RuntimeException('Cannot create temporary XLSX');
}
try {
    PHPExcel_IOFactory::createWriter($excel, 'Excel2007')->save($file);
    $zip = new ZipArchive();
    assertExportSame(true, $zip->open($file, ZipArchive::CHECKCONS), 'XLSX ZIP must be valid');
    for ($index = 0; $index < $zip->numFiles; $index++) {
        $name = $zip->getNameIndex($index);
        if (substr($name, -4) === '.xml' || substr($name, -5) === '.rels') {
            if (simplexml_load_string($zip->getFromName($name)) === false) {
                throw new RuntimeException('Invalid XML: ' . $name);
            }
        }
    }
    $bookXml = simplexml_load_string($zip->getFromName('xl/workbook.xml'));
    assertExportSame(2, count($bookXml->sheets->sheet), 'Worksheet count must survive export');
    assertExportSame('Laporan Keluar Masuk Distribusi', (string) $bookXml->sheets->sheet[0]['name'], 'Title must survive export');
    $strings = simplexml_load_string($zip->getFromName('xl/sharedStrings.xml'));
    $sheetXml = simplexml_load_string($zip->getFromName('xl/worksheets/sheet1.xml'));
    $sheetXml->registerXPathNamespace('s', 'http://schemas.openxmlformats.org/spreadsheetml/2006/main');
    $cells = $sheetXml->xpath('//s:c[@r="M4"]');
    assertExportSame('Uji ekspor', (string) $strings->si[(int) $cells[0]->v]->t, 'Cell data must survive export');
    $zip->close();
} finally {
    unlink($file);
}

echo 'PASS: five iterator classes, rewind, sparse cells, setTitle, XLSX ZIP/XML and cell data; PHP ' . PHP_VERSION . PHP_EOL;
