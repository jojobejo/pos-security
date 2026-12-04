# Persiapan artefak migrasi HRD GA

3 Desember 2026. Permintaan ini menghasilkan SQL manual tanpa menjalankan perubahan database atau mengubah kode aplikasi/config koneksi.

Generator CLI database/migration-hrdga-20261203/generate.php membaca schema sumber lokal kiucoid_kpi dan definisi lima tabel POS dari kiucoid_hrdga, lalu membuat paket SQL lokal dan production beserta mapping CSV. Jalankan ulang generator hanya bila perlu meregenerasi file setelah review; generator tidak mengeksekusi SQL hasilnya.

Nama akun fisik mengikuti permintaan hrdga_users. View kompatibilitas hrdga_user mempertahankan nama yang digunakan kode login, User Management dan grant arsip saat ini. Foreign key tabel arsip baru merujuk hrdga_users. Tidak ada penggantian string protokol SSO tb_users/tb_karyawan atau perubahan izin akun.

Panduan backup, prasyarat maintenance, eksekusi dan rollback ada di docs/hrdga-migration-database.md. Jangan menyamakan pembuatan file dengan keberhasilan migrasi/UAT. Backup data aktual dibuat oleh operator saat menjalankan backup-database.ps1/SQL backup; file repository tidak menyimpan dump data atau password.
