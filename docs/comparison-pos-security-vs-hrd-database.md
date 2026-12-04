# Perbandingan database POS Security dan POS Security HRD

Tanggal: 3 Desember 2026. Pemeriksaan konfigurasi dan referensi SQL dalam kode, tanpa koneksi database aktif. Tidak ada perubahan schema maupun data.

| Area | pos-security | pos-security-hrd |
|---|---|---|
| Database aktif menurut config/database.php | kiucoid_hrdga | u676129830_karismaerp |
| Driver | mysqli | mysqli |
| Akun | hrdga_user | tb_user |
| Data operasional | Umumnya hrdga_* | Umumnya tb_* |
| Arsip | hrdga_docsdig_documents/access/audit/reminder_reads dirujuk kode arsip | Implementasi arsip tidak ditemukan |
| Identitas/audit SSO | Tidak ditemukan implementasinya | tb_sso_identity dan tb_login_log; kode memeriksa ketersediaan tabel |
| Dump lokal db/ | kiucoid_hrdga.sql | db_karisma1.sql, db_karisma2.sql, db_karisma22082023.sql, db_karisma31102024.sql, kiucoid_karismaerp_local06012026.sql |

Contoh pemetaan: hrdga_tamu → tb_tamu; hrdga_karyawan_keluarmasuk → tb_karyawan_keluarmasuk; hrdga_expedisi → tb_expedisi; hrdga_terima_paket → tb_terima_paket; hrdga_checklist_kendaraan/detail → tb_checklist_kendaraan/detail; hrdga_checkup_mekanik* → tb_checkup_mekanik*; hrdga_op_driver → tb_op_driver; hrdga_driver_pending → tb_driver_pending. Ini contoh referensi kode, bukan mapping migrasi lengkap.

Dokumentasi POS yang sudah ada menyebut database kiucoid_pos_security serta skrip database/sql. Pada snapshot folder saat pemeriksaan, konfigurasi aktif justru kiucoid_hrdga dan folder database tidak berisi file. Karena itu jangan memakai dokumentasi lama sebagai bukti database yang sedang dipakai.

Perbedaan status paket perlu validasi tipe kolom: edit paket POS menulis 0, HRD menulis BELUM DITERIMA. Jangan menganggap penggantian prefix tabel cukup untuk migrasi. Identitas akun juga memengaruhi grant arsip, penerima paket, riwayat ekspedisi, dan mapping SSO.

Dump historis tidak membuktikan schema/data server saat ini. Sebelum penyatuan, ambil metadata schema aktual secara read-only, cocokkan kolom/indeks/relasi dan nilai status, lalu susun backup, mapping ID, migrasi, dan rollback terpisah. Tidak ada impor atau klaim UAT database dalam laporan ini.
