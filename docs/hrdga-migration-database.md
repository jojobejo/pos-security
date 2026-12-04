# SQL migrasi prefix HRD GA

Disiapkan 3 Desember 2026. **Database target kiucoid_kpi dan production tidak diubah.** Migrasi dan rollback telah dieksekusi hanya pada database fixture terpisah untuk validasi.

## Paket yang dijalankan

Folder: `database/migration-hrdga-20261203/`.

| Target | Database | File utama | Rollback |
|---|---|---|---|
| Lokal | kiucoid_kpi | local/migrate.sql | local/90_rollback.sql |
| Production | u676129830_karismaerp | production/migrate.sql | production/90_rollback.sql |

File utama menggabungkan 00_precheck, 01_backup, 02_migrate dan 03_verify. Jalankan **file utama saja**, atau empat tahap terpisah secara berurutan; jangan keduanya. File memakai DELIMITER dan stored procedure sehingga harus diimpor sebagai skrip utuh melalui mysql CLI atau fasilitas Import SQL yang mendukung delimiter. Ini SQL manual, bukan kelas migration CodeIgniter. Hak CREATE ROUTINE, ALTER ROUTINE, EXECUTE, CREATE VIEW, CREATE, INSERT, ALTER, DROP dan SELECT dibutuhkan. Pada hosting tanpa hak routine, minta DBA menjalankannya; jangan menghapus guard agar lolos.

## Ruang lingkup

- 23 tabel operasional tb_* diganti nama menjadi hrdga_* dalam satu RENAME TABLE; mapping lengkap ada di table-mapping.csv. Data dan ID tetap berada pada tabel yang sama.
- tb_user **disalin** dengan CREATE TABLE LIKE dan INSERT SELECT menjadi tabel baru **hrdga_users**, termasuk ID/password hash. tb_user tetap ada.
- tb_users **tidak diganti nama, tidak disalin, dan tidak diubah**. Skrip verifikasi hanya menghitung barisnya.
- View hrdga_user mengarah ke hrdga_users untuk kompatibilitas kode aplikasi saat ini. View sederhana ini dapat dipakai query builder untuk operasi akun; foreign key arsip diarahkan ke tabel fisik hrdga_users, bukan view.
- Lima tabel baru kosong: hrdga_driver_pending dan empat hrdga_docsdig_*. Struktur diambil melalui SHOW CREATE TABLE dari schema POS lokal kiucoid_hrdga. Tidak ada dokumen, lampiran, akun GA1 atau grant arsip yang diimpor otomatis. Pengaktifan arsip membutuhkan grant dan penyimpanan privat sesuai panduan digdocs.
- Kolom no_urut_hr_i INT NOT NULL DEFAULT 0 ditambahkan pada tabel driver bila belum ada, berdasarkan perbandingan schema sumber lokal terhadap POS.
- Collation enam tabel Logistik (op_plat, op_driver, op_helper, order_tracking_driver, det_tracking_driver, tmp_lap_distribusi) disamakan ke utf8mb4_general_ci. Tanpa ini, sumber yang mencampur general_ci/unicode_ci menyebabkan error JOIN 1267 pada Tracking Driver dan Data Logistik Distribusi. Gunakan paket SQL terbaru yang sudah memuat perbaikan ini.
- Tabel ERP lain, termasuk KPI, Portal, tb_login_log dan tb_sso_identity, tidak dipindahkan. Mapping/audit SSO lokal tetap opsional pada aplikasi. Scope ini bukan penggantian semua tabel yang memiliki awalan tb_.

## Backup sebelum menjalankan

Hentikan semua penulisan aplikasi terkait selama backup, migrasi, verifikasi dan keputusan cutover. Aplikasi lain yang memakai 23 nama tabel lama perlu penyesuaian sebelum dibuka kembali. Jangan menjalankan migrasi ketika proses ERP/cron masih menulis tabel tersebut.

Jalankan backup penuh ke folder di luar document root terlebih dahulu:

```powershell
& C:/xampp/htdocs/pos-security/database/migration-hrdga-20261203/backup-database.ps1 -Target local
# Production: isi host dan username dari hosting, jangan menuliskan password pada command.
& C:/xampp/htdocs/pos-security/database/migration-hrdga-20261203/backup-database.ps1 -Target production -Server HOST_DATABASE -DatabaseUser USER_DATABASE
```

Script meminta password secara interaktif dan menampilkan SHA256 hasil dump. Backup penuh mengandung kredensial hash/data pribadi, simpan secara privat. Untuk production yang tidak dapat diakses dari PC, gunakan backup penuh panel hosting dengan schema, data, view, trigger, routine dan event; verifikasi dump dapat dipulihkan pada lingkungan terpisah.

Tahap SQL 01 juga membuat salinan struktur/data 24 tabel sumber dengan prefix bkp_hrdga_20261203_, dalam database target yang sama. Nama backup/target yang sudah ada menyebabkan guard berhenti; tidak ditimpa. Salinan tabel bukan pengganti dump penuh karena CREATE TABLE LIKE tidak mencadangkan semua dependensi. Guard menolak trigger/FK pada tabel sumber untuk memaksa review bila production berbeda dari snapshot lokal.

## Eksekusi manual

```powershell
# Jalankan hanya setelah backup penuh dan penghentian penulisan.
Get-Content -Raw C:/xampp/htdocs/pos-security/database/migration-hrdga-20261203/local/migrate.sql | & C:/xampp/mysql/bin/mysql.exe -u root -p --default-character-set=utf8mb4
# Untuk production gunakan production/migrate.sql serta host/user hosting yang benar.
```

Jangan gunakan --force. Jika ada error, berhenti dan periksa tabel/procedure yang sudah terbentuk. DDL melakukan implicit commit; migrasi keseluruhan tidak atomik. Handler hanya me-rollback transaksi DML yang masih aktif. Jangan mengulang seluruh file secara buta atau menghapus backup/procedure untuk melewati kegagalan.

Tahap verify harus menunjukkan jumlah baris tabel hasil rename sama dengan backup, jumlah akun baru sama dengan tb_user dan mismatched_account_rows = 0. Perbandingan dilakukan sebelum aplikasi menulis data baru. Periksa juga tb_users tetap ada. SQL tidak menyalin role/password akun dari database pengembangan ke production; akun hasil salin mengikuti tb_user target masing-masing.

Konfigurasi database aplikasi **tidak diubah oleh SQL**. Saat cutover pilih kiucoid_kpi untuk uji lokal atau u676129830_karismaerp untuk hosting, dengan dbprefix kosong karena kode memakai nama lengkap. Koneksi lokal yang sekarang menuju kiucoid_hrdga tetap dipertahankan pada pekerjaan ini.

## Rollback

Untuk migrasi yang selesai penuh, hentikan penulisan lalu jalankan 90_rollback.sql pada target yang sama. Skrip memeriksa konflik nama, menghapus view kompatibilitas dan mengembalikan 23 nama tabel ke tb_*. Tabel akun baru dan lima tabel baru dipertahankan dengan nama rb_20261203_hrdga_* agar data setelah cutover tidak dibuang. Backup bkp_* dan tb_user/tb_users tetap dipertahankan. Kolom driver yang ditambahkan tetap ada setelah rename balik; rollback ini memulihkan nama/routing tabel, bukan schema byte-identik.

Normalisasi collation juga tetap ada setelah rollback nama tabel. Untuk mengembalikan struktur/collation persis sumber, gunakan dump backup penuh dengan rekonsiliasi data baru.

Perubahan akun setelah cutover berada pada tabel arsip rollback hrdga_users, tidak otomatis tersinkron ke tb_user. Rekonsiliasi akun tersebut sebelum membuka aplikasi lama. Untuk pemulihan persis baseline gunakan dump penuh di lingkungan terpisah dahulu dan rencanakan rekonsiliasi transaksi terbaru; jangan menimpa seluruh ERP secara buta.

Jika migrasi gagal sebagian, guard rollback penuh akan menolak kondisi yang belum lengkap. Periksa tahap terakhir dan metadata; lanjutkan pemulihan terarah dari backup bersama DBA. Jangan menonaktifkan foreign_key_checks untuk memaksakan skrip berjalan.

## Batas validasi

Generator hanya membaca metadata/database lokal dan menulis file. Pemeriksaan memastikan 23 sumber tersedia, tidak ada target hrdga_* maupun backup bkp_hrdga_* pada kiucoid_kpi, dan skrip tidak memuat operasi tulis pada tb_users. Struktur production belum diperiksa langsung.

Validasi lanjutan: migrasi awal dan rollback berhasil pada codex_pos_hrdga_test_20261203_1. Paket migrasi final dengan normalisasi collation dijalankan dari awal pada codex_pos_hrdga_test_20261203_2. Jumlah baris 23 tabel sesuai backup; 153 akun disalin dan pemeriksaan perbedaan akun sebelum fixture menghasilkan 0. tb_users memiliki 175 baris dan checksum sumber/fixture sama (630073522). Sebanyak 60 pemeriksaan HTTP/JSON/transaksi lulus pada aplikasi salinan privat yang memakai database kedua. Lihat docs/hrdga-prefix-validation-development.md untuk cakupan dan batasnya.

Pengujian ini memakai MariaDB 10.4.27 dan PHP 7.4.33 lokal. Compatibility production (termasuk versi PHP, grants DB, struktur terbaru dan konfigurasi SSO/TLS/storage) tetap perlu diverifikasi pada staging production.
