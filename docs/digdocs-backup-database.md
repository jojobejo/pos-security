# Metadata database pada paket backup lampiran

3 Desember 2026. Backup membaca kiucoid_hrdga sesuai konfigurasi aplikasi aktif, tanpa mengubah schema/data. Data lampiran tidak berasal dari kiucoid_kpi atau server production.

Snapshot mencakup hrdga_docsdig_documents, hrdga_docsdig_access, hrdga_docsdig_audit dan hrdga_docsdig_reminder_reads dalam transaksi consistent snapshot. Account map hanya memuat ID dan username dari hrdga_user untuk membantu rekonsiliasi identitas; tidak menyertakan password.

metadata/archive-data.sql di dalam ZIP adalah SQL INSERT data-only. File ini tidak memuat DROP/DELETE atau pemilihan database otomatis. Impor production hanya setelah mapping akun/dokumen benar dan schema baru tersedia. Jangan menganggap ID akun pada kiucoid_hrdga identik dengan akun hasil salin tb_user pada production. Account map tidak memberi otorisasi untuk membuat atau mengubah akun production.

Hasil backup: 186 dokumen dirujuk database, 185 berkas fisik tersedia, satu referensi berkas hilang. Tidak ada perubahan/penghapusan referensi hilang. Detail ID, nama asli dan storage_name yang hilang terdapat pada backup-report.json dalam paket privat. Tidak ada berkas pengganti yang dibuat.

Panduan restore dan konfigurasi storage dipisahkan di docs/digdocs-production-storage.md. Backup database penuh tetap diperlukan untuk pemulihan aplikasi secara keseluruhan; snapshot empat tabel arsip tidak menggantikannya.

Perubahan lokasi berikutnya ke upload/digdoc hanya menyalin berkas filesystem dan mengubah konfigurasi/storage guard. storage_name dan seluruh metadata database dipertahankan; tidak ada migrasi atau perubahan data database.

Uji HTTP lanjutan menggunakan metadata/transaksi pada codex_pos_hrdga_test_20261203_2 saja. Tiga dokumen uji PDF/PNG/TXT dihapus melalui endpoint aplikasi setelah pengujian; auditnya dipertahankan hanya pada fixture. Database aktif kiucoid_hrdga tetap memiliki 186 dokumen; tidak ada password, grant atau metadata arsip asli yang diubah. Jumlah berkas asli tetap 185 dan seluruh SHA256 cocok dengan manifest backup. Detail cakupan ada di docs/digdocs-upload-folder-test-development.md.
