# Database ekspor laporan distribusi HRD

Perbaikan deklarasi logger PHPExcel tidak memerlukan perubahan schema, migrasi,
atau pembaruan data database.
Penyesuaian atribut kompatibilitas return type pada lima iterator PHPExcel
juga tidak memerlukan perubahan database.
Perubahan alur pengiriman XLSX melalui file temporary dan penyesuaian parameter
PHP 8.2 pada library tidak memerlukan perubahan database.
Log error ekspor harian di `application/logs` ditulis ke filesystem; tidak ada
tabel log baru, query tambahan, migrasi, maupun perubahan data database.

Controller tetap membaca data melalui `M_Hrd->get_all_laporan()->result()`.
Query dan pemetaan kolom laporan tidak diubah. Validasi dilakukan menggunakan
data contoh di memori; tidak ada eksekusi atau perubahan data database nyata.

Dokumentasi aplikasi dan penggunaan:
[hrd-distribusi-export-development.md](hrd-distribusi-export-development.md).
