# Perbaikan ekspor laporan distribusi HRD

## Masalah dan perbaikan

Route `export_hrd_lap_distribusi` menuju `hrd/C_Hrd/export_hrd_lap_distribusi`
dan menggunakan PHPExcel untuk menghasilkan `laporan_keluar_masuk_distribusi.xlsx`.
Pesan yang dilaporkan: `Creation of dynamic property PHPExcel_Calculation::$_debugLog is deprecated`.

Pada `application/third_party/PHPExcel/PHPExcel/Calculation.php`, properti
dideklarasikan sebagai `$debugLog`, sedangkan constructor, getter, dan seluruh
pemakaian logger menggunakan `$_debugLog`. Deklarasi disamakan menjadi
`private $_debugLog;` agar constructor mengisi properti yang sudah dideklarasikan.
Pengaturan pelaporan error tidak diubah.

Perubahan berada di library bersama sehingga berlaku juga untuk ekspor lain
yang menggunakan kelas kalkulasi PHPExcel ini. Route, sumber data, susunan kolom,
dan nama file unduhan tetap mengikuti implementasi sebelumnya.

## Perbaikan lanjutan: return type iterator

Log server berikutnya menunjukkan deprecation pada `current()`, `next()`, dan
`key()` milik `PHPExcel_WorksheetIterator` ketika `setTitle()` memanggil
`ReferenceHelper::updateNamedFormulas()`. Output error tersebut diikuti warning
`Cannot modify header information - headers already sent` saat mengirim unduhan.

Tambahkan atribut kompatibilitas `#[\ReturnTypeWillChange]` pada kelima metode
interface Iterator (`current`, `key`, `next`, `rewind`, `valid`) pada file berikut,
relatif terhadap `application/third_party/PHPExcel/PHPExcel/`:

- `WorksheetIterator.php`
- `Worksheet/RowIterator.php`
- `Worksheet/ColumnIterator.php`
- `Worksheet/RowCellIterator.php`
- `Worksheet/ColumnCellIterator.php`

Atribut merupakan penyesuaian sementara untuk tentative return type interface
internal pada PHP 8.1+, dengan signature lama tetap dipertahankan. PHP 7.4
membaca baris atribut tersebut sebagai komentar. Penyesuaian ini khusus metode
iterator; tidak menonaktifkan pelaporan deprecation aplikasi secara global dan
tidak menjamin seluruh library PHPExcel kompatibel dengan semua versi PHP baru.

## Perbaikan unduhan XLSX rusak

Screenshot Excel menunjukkan file tidak dikenali sebagai XLSX. Screenshot saja
tidak menunjukkan isi file unduhan yang rusak. Audit menemukan route masih
mengirim header sebelum writer selesai dan hanya membersihkan satu output buffer.

Pengujian ulang menggunakan runtime PHP 8.2.37 terpisah menemukan dua deprecation
tambahan saat class dimuat: parameter optional mendahului parameter wajib pada
`Worksheet::setConditionalStyles()` dan writer
`Excel2007/Chart::writePlotSeriesValues()`. Default parameter yang tidak dapat
digunakan tersebut dihapus tanpa mengubah urutan argumen atau pemanggilan yang ada.

Route sekarang membangun workbook melalui callback ke library baru
`application/libraries/Excel_download.php`. Library tersebut:

- Membuat XLSX ke file sementara dalam direktori temporary sistem.
- Memeriksa konsistensi ZIP dan keberadaan komponen workbook/worksheet.
- Membuka file sebelum header unduhan dikirim dan membersihkan seluruh output
  buffer agar HTML atau output lain tidak ikut terkirim.
- Mengirim byte file dengan Content-Type, Content-Disposition dan Content-Length
  yang sesuai, lalu menghapus file sementara.
- Menangkap warning/error selama pembuatan sebagai kegagalan ekspor, mencatatnya
  dengan prefix `export_hrd_lap_distribusi`, dan mengembalikan HTTP 500 tanpa
  attachment. Detail internal tidak ditampilkan kepada pengguna.

Library digunakan untuk route distribusi ini; route ekspor lain belum memakai
alur pengiriman yang baru. Tidak ada perubahan query database.

## Log khusus di application/logs

Kegagalan ekspor sekarang dicatat langsung ke file harian berikut, termasuk
ketika `log_threshold = 0`:

```text
application/logs/export_hrd_lap_distribusi-YYYY-MM-DD.php
```

Nama tanggal mengikuti timezone PHP server. Folder dibuat otomatis jika belum
ada dan PHP memiliki izin untuk membuatnya. File dibuat pada kegagalan pertama;
ekspor sukses tidak membuat log error. Kegagalan berikutnya pada hari yang sama
ditambahkan ke file yang sama dengan exclusive file lock.

Setiap entri berisi waktu beserta timezone, route, tahap yang gagal
(`build_workbook`, `write_xlsx`, `validate_xlsx`, atau `prepare_response`), versi
PHP, SAPI, tipe exception, severity jika tersedia, pesan asli, file, nomor baris,
dan stack trace tanpa argumen fungsi. Payload request dan session tidak ditambahkan.
Pesan exception dapat berisi informasi internal; periksa log melalui File Manager.
File memakai guard PHP seperti log CodeIgniter, dan folder `application` tetap
dilindungi `.htaccess` yang sudah ada.

Untuk menggunakan log:

1. Unggah versi terbaru `application/libraries/Excel_download.php` ke server yang
   sudah menggunakan perbaikan alur ekspor sebelumnya. Paket lengkap tetap
   menyertakan seluruh file perbaikan ekspor.
2. Pastikan `application/logs` writable oleh proses PHP. Jika folder belum ada,
   library mencoba membuatnya dengan mode `0750` (dipengaruhi umask server).
3. Klik **Export Data** sekali lagi untuk menghasilkan error terbaru.
4. Buka File Manager hosting, masuk ke
   `domains/karismaerp.com/public_html/pos-security/application/logs` atau folder
   `pos-security/application/logs` sesuai root File Manager.
5. Buka `export_hrd_lap_distribusi-YYYY-MM-DD.php` sesuai tanggal server dengan
   fitur **Edit/View**, lalu salin entri JSON terakhir untuk pemeriksaan.

Halaman error menyebut lokasi relatif file yang berhasil ditulis. Jika penulisan
gagal, halaman menyebut bahwa log khusus tidak dapat ditulis dan meminta pemeriksaan
izin folder. Fallback `error_log()` PHP/server tetap digunakan. Tidak ada
perubahan `log_threshold` global. File dipisah per hari, tanpa penghapusan otomatis;
arsipkan/hapus log lama melalui File Manager sesuai kebutuhan operasional.

## Deployment

Unggah semua file aplikasi berikut, dengan struktur folder yang sama pada server
`pos-security` (10 file, termasuk perbaikan sebelumnya):

- `application/controllers/hrd/C_Hrd.php`
- `application/libraries/Excel_download.php` (baru)
- `application/third_party/PHPExcel/PHPExcel/Calculation.php`
- `application/third_party/PHPExcel/PHPExcel/Worksheet.php`
- `application/third_party/PHPExcel/PHPExcel/WorksheetIterator.php`
- `application/third_party/PHPExcel/PHPExcel/Worksheet/RowIterator.php`
- `application/third_party/PHPExcel/PHPExcel/Worksheet/ColumnIterator.php`
- `application/third_party/PHPExcel/PHPExcel/Worksheet/RowCellIterator.php`
- `application/third_party/PHPExcel/PHPExcel/Worksheet/ColumnCellIterator.php`
- `application/third_party/PHPExcel/PHPExcel/Writer/Excel2007/Chart.php`

Ekstensi PHP `zip` harus aktif dan direktori temporary sistem harus writable.
Jika OPcache tidak memeriksa timestamp, reload PHP melalui panel hosting agar file
terbaru dimuat. Pengujian runtime tambahan dilakukan dengan PHP portable dari
[distribusi resmi PHP Windows](https://www.php.net/downloads.php?os=windows&version=8.2),
tanpa mengganti PHP XAMPP atau konfigurasi server aplikasi.

## Cara penggunaan dan verifikasi pengguna

1. Login menggunakan akun yang memiliki akses laporan HRD.
2. Buka halaman **Keluar Masuk Kendaraan**.
3. Klik **Export Data**, yang mengakses `export_hrd_lap_distribusi`.
4. Buka `laporan_keluar_masuk_distribusi.xlsx` dan periksa kolom A sampai M
   serta isi datanya. Unduh file baru setelah deployment; file lama yang rusak
   tidak berubah.
5. Jika muncul pesan gagal ekspor, baca file harian khusus di `application/logs`
   sesuai petunjuk **Log khusus di application/logs** di atas.

## Validasi teknis

- Regresi lulus pada PHP 7.4.33 dan PHP 8.2.37 dengan `E_ALL`.
- `tests/phpexcel_export_compatibility_test.php`: lima jenis iterator, key/value,
  akhir iterasi, rewind, sel yang ada saja, `setTitle()`, ZIP konsisten, semua
  XML/relationship valid, judul worksheet dan nilai M4 sesuai.
- `tests/hrd_distribution_export_http_test.php`: menjalankan HTTP server lokal
  sementara menggunakan fixture khusus, memanggil method controller yang asli
  dengan model/loader stub. Data kosong, data terisi, field null, dan output buffer
  bertingkat menghasilkan HTTP 200, signature ZIP pada byte pertama, MIME serta
  nama file tepat, Content-Length sesuai, XML valid dan data contoh sesuai.
- Warning model yang disimulasikan menghasilkan HTTP 500 tanpa header attachment
  dan detail warning tercatat di log. File dan server test sementara dibersihkan.
- Regresi log khusus pada PHP 7.4.33 dan 8.2.37 lulus: logging CodeIgniter dibuat
  nonaktif dalam fixture; folder/file harian dibuat otomatis, dua kegagalan
  ditambahkan tanpa mengulang guard PHP, detail error/stage/runtime/severity/file/
  line/trace sesuai, dan respons tidak membocorkan error internal. Simulasi lokasi
  log yang tidak bisa digunakan tetap menghasilkan HTTP 500 dan petunjuk izin
  folder, dengan fallback log PHP. Seluruh log fixture memakai folder temporary
  terpisah, bukan `application/logs` aplikasi nyata.
- Jalankan kedua script dengan executable PHP yang hendak diperiksa, misalnya
  `C:\xampp\php\php.exe tests/hrd_distribution_export_http_test.php`.
- Validasi belum menggunakan sesi HRD/database produksi atau membuka Microsoft
  Excel secara langsung. Pengujian format memakai ZIP dan parser XML, bukan reader
  legacy PHPExcel yang memiliki deprecation terpisah pada PHP 8.2.
- Uji tambahan menyimpan sel formula menemukan notice terpisah
  `Trying to access array offset on value of type null` pada
  `PHPExcel/Writer/Excel2007/Worksheet.php:1117`. Perhitungan formula sendiri lulus;
  uji tulis/baca akhir menggunakan nilai literal seperti data contoh laporan.
  Masalah writer formula tersebut belum diperbaiki dalam perubahan ini.

Dokumentasi database: [hrd-distribusi-export-database.md](hrd-distribusi-export-database.md).
