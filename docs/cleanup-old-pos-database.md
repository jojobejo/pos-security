# Audit dan cleanup tabel POS lama di production

Target: u676129830_karismaerp. Disiapkan 3 Desember 2026. Tidak mengeksekusi SQL pada database lokal/production.

## Keputusan saat ini: belum ada tabel yang disetujui untuk dihapus

Audit literal nama 23 tabel sumber pada kode C:/xampp/htdocs menemukan referensi pada proyek selain pos-security. Setelah penyaringan file backup/test, seluruh kandidat masih mempunyai referensi pada model/controller proyek lain. Contoh: model HRD/Logistik di portal, karismaerp dan karismaerp-portal-online masih memakai tabel tamu, ekspedisi, distribusi serta driver/helper/plat; model ipkp juga merujuk checklist/checkup/riwayat penerimaan.

Referensi lokal tidak membuktikan deployment production masih aktif, tetapi cukup untuk **menolak asumsi bahwa tabel tidak digunakan**. Belum ada inspeksi kode production lengkap, cron, integrasi eksternal atau histori query production. Karena itu 0 dari 23 kandidat approved; jangan menjalankan DROP massal berdasarkan keberhasilan migrasi prefix saja.

tb_user, tb_users dan tb_karyawan **tidak menjadi kandidat** dalam file audit/backup/restore/drop paket ini. Seluruh hrdga_* juga tidak menjadi target penghapusan.

## File yang disediakan

Folder database/cleanup-old-pos-20261203:

| File | Fungsi |
|---|---|
| dependency-audit.csv | Per tabel: nama lama/pengganti, proyek perujuk dan contoh file/baris |
| 00_audit_production.sql | Inspeksi metadata sumber/tujuan/backup, FK dua arah, view, trigger, routine, event; tidak mengubah tabel permanen |
| 01_backup.sql | Menyalin struktur/data 23 tabel lama ke bkp_pos_cleanup_20261203_*; tidak mengganti sumber |
| 02_drop_guarded.sql | Penghapusan bersyarat; default semua selected_for_drop=0 dan code_reference_blocked=1 sehingga berhenti tanpa DROP |
| 03_rollback_restore_missing.sql | Membuat kembali hanya tabel lama yang sudah tidak ada dari backup; melewati tabel existing, tidak overwrite |

## Urutan yang aman

1. Sekarang jalankan **00_audit_production.sql saja** melalui phpMyAdmin pada database target. TABLE_ROWS hanya estimasi, bukan bukti salinan lengkap. Simpan hasil dependensi.
2. Cocokkan dependency-audit.csv dengan kode yang benar-benar terdeploy pada semua aplikasi yang memakai database ini. Periksa route aktif, query dinamis, stored SQL, cron/CLI, worker, integrasi laporan dan sistem luar server. Referensi yang masih dipakai harus dialihkan/dipensiunkan lewat release tersendiri dan diuji.
3. Observasi pemakaian tabel melalui logging/monitoring DBA selama siklus operasional yang mencakup pekerjaan berkala. Tidak adanya query pada observasi singkat bukan bukti tidak digunakan. Jangan mengaktifkan general log tanpa mengelola dampak performa/kerahasiaannya.
4. Hanya setelah bukti penggunaan dan dependensi bersih, tetapkan allowlist tabel tertentu. Regenerasi paket berdasarkan audit terbaru; jangan sekadar mengganti angka blokir agar script lolos. Tidak ada tabel yang memenuhi langkah ini pada pekerjaan sekarang.
5. Sebelum cleanup yang telah disetujui, hentikan seluruh penulisan/konsumen terkait. Ambil dump penuh privat dengan schema/data/trigger/routine/event dari panel hosting atau database/migration-hrdga-20261203/backup-database.ps1 -Target production -Server HOST -DatabaseUser USER. Verifikasi hasil dump dapat direstore pada staging terpisah. Backup bukan sekadar file SQL yang belum dijalankan.
6. Jalankan 01_backup.sql hanya dalam maintenance dan setelah dump penuh. Memerlukan 23 tabel sumber InnoDB dan nama backup kosong; jika backup telah ada, script menolak, tidak menimpanya. Backup SQL menggunakan CREATE TABLE LIKE (tidak menyalin trigger/routine/FK), sehingga dump penuh tetap wajib. DDL implicit commit; kegagalan dapat meninggalkan backup parsial yang tidak boleh dipakai tanpa verifikasi.
7. Versi DROP yang nantinya memiliki allowlist wajib menjalani review final. Guard memeriksa backup/target tersedia, PK/kolom sumber, perbandingan seluruh nilai baris berdasarkan PK terhadap backup dan hrdga_*, serta dependensi database. Source yang berbeda dari replacement atau backup akan ditolak; jangan menonaktifkan pemeriksaan untuk memaksa hapus. Bandingkan jumlah/checksum dan hasil UAT melalui DBA juga.

Tidak ada audit SQL yang dapat membuktikan tidak ada konsumen kode eksternal; guard metadata tidak menggantikan langkah 2–3. Pemeriksaannya konservatif dan dapat menemukan referensi komentar/literal sehingga membutuhkan review manual. Hak metadata yang terbatas dapat menyembunyikan definisi/dependensi; jalankan sebagai DBA yang dapat melihat seluruh schema dan review dependensi cross-schema.

## Perilaku file DROP saat ini

02_drop_guarded.sql sengaja menghasilkan SIGNAL #1644 `No approved tables: all 23 have code-reference blockers; audit production first`. Ini hasil yang diharapkan, bukan kegagalan migrasi. Tidak perlu diimpor sekarang.

File backup, DROP bersyarat dan restore telah diperbarui agar bisa diimpor ulang setelah kegagalan tanpa error #1304 procedure already exists: masing-masing menjalankan DROP PROCEDURE IF EXISTS hanya untuk nama routine paketnya sendiri sebelum CREATE. Temporary staging dibersihkan pada awal/akhir dan handler error, tanpa menyentuh tabel permanen. Guard pemakaian kode/dependensi dan perlindungan tiga tabel tetap berlaku. Gunakan ulang file versi terbaru, bukan salinan yang sudah terunggah sebelumnya.

Retry-safe tidak berarti semua tahap boleh dijalankan berulang tanpa pemeriksaan: backup existing tetap ditolak agar tidak tertimpa; DROP tetap ditolak karena 0 approved; restore tetap melewati sumber existing. Setelah import terhenti pada SIGNAL, routine mungkin tetap ada karena client berhenti sebelum perintah penutup, tetapi import berikutnya akan membersihkan routine tersebut secara otomatis.

DROP TABLE tidak transactional dan tidak dapat dibatalkan dengan ROLLBACK biasa. Script tidak menggunakan foreign_key_checks=0. Ada celah waktu antara pemeriksaan dan DDL jika aplikasi masih menulis; maintenance/isolasi oleh DBA wajib. Jangan menjalankannya ketika pemakaian sumber belum dihentikan.

## Rollback dari backup

Setelah cleanup yang benar-benar disetujui/dijalankan, jika harus kembali, hentikan konsumen lalu gunakan 03_rollback_restore_missing.sql. Script hanya memulihkan kandidat yang nama tabelnya tidak ada dan backup-nya ada. Jika nama dipakai view, script menolak; tabel existing tidak dikosongkan atau ditimpa. Tiga tabel terlindungi dan tabel hrdga_* tidak disentuh.

Restore menyalin struktur indeks/kolom dan data backup. Trigger/FK/routine harus direstore dari dump penuh dan diverifikasi DBA bila ada (guard DROP saat ini menolak trigger/FK/dependensi terdeteksi). Data yang berubah pada hrdga_* setelah backup tidak otomatis disalin balik ke tabel lama. Rekonsiliasi diperlukan sebelum membuka proses lama kembali. Untuk restore gagal sebagian, jangan mengulang buta; periksa tiap tabel/backup dan tahap terakhir.

## Validasi artefak

Generator hanya membaca CSV audit dan menulis file, tanpa koneksi database. Pemeriksaan statis memastikan 23 kandidat, 0 approved, tidak ada tiga tabel terlindungi pada operasi sumber/backup/restore, dan target schema hanya production. SQL backup/drop/rollback belum dieksekusi pada database lokal ataupun production.
