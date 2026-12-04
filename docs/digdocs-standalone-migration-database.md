# Migrasi database khusus Arsip Dokumen Digital

Paket database/digdocs-migration-20261203 menyediakan SQL terpisah untuk kiucoid_kpi (local/) dan u676129830_karismaerp (production/). Tidak mengeksekusi perubahan pada kedua database tersebut.

## Satu file untuk phpMyAdmin production

Gunakan `database/digdocs-migration-20261203/production/digdocs-production-install.sql` sebagai alternatif langkah CREATE + grant terpisah. File ini hanya memilih database u676129830_karismaerp. Di phpMyAdmin, pilih database tersebut, buka Import, pilih file dan format SQL, lalu jalankan import utuh. Backup terlebih dahulu. Jangan menjalankan lagi 01_create.sql/02_grant_existing_accounts.sql setelah file gabungan berhasil.

File gabungan terbaru juga membuat **tabel baru hrdga_users dari tb_user** menggunakan CREATE TABLE LIKE dan INSERT SELECT, lalu membuat view hrdga_user. ID, password hash, departemen dan role disalin sebagaimana sumber. tb_user dan tb_users tidak diubah. Hentikan penulisan akun selama snapshot/cutover. Tidak perlu menjalankan migrasi akun terlebih dahulu untuk file gabungan ini.

Seluruh prasyarat dan konflik nama diperiksa sebelum CREATE pertama. File menolak jika hrdga_users, hrdga_user atau salah satu tabel arsip sudah ada; jangan menghapus data existing untuk memaksakan import. Untuk instalasi yang sudah mempunyai akun baru, gunakan tahapan schema/grant terpisah sesuai prasyaratnya.

Selanjutnya file membuat empat tabel arsip dan memberi grant akun hasil salin admin/HRD2/GA1 yang memenuhi syarat dalam satu pemanggilan procedure. Jika guard/CREATE gagal, grant tidak diteruskan. Handler melakukan rollback DML yang masih aktif, tetapi tidak membatalkan DDL yang sudah commit. Hasil SELECT menampilkan jumlah akun sumber/salinan/view dan status grant akun yang ditemukan. Memerlukan hak routine/execute dan CREATE VIEW. Tidak membuat identitas login baru di luar salinan akun sumber, tidak mereset password, dan tidak mengimpor data lampiran.

90_rollback.sql yang tersedia sebelumnya hanya mengarsipkan empat tabel arsip, bukan membalik pembuatan tabel/view akun dalam file gabungan. Tabel akun hasil salin dan view sengaja dipertahankan agar perubahan akun setelah cutover tidak hilang. Untuk membalik seluruh cutover akun, backup dan rekonsiliasi perubahan akun dahulu bersama DBA; jangan menghapus hrdga_users/view ketika masih dipakai modul lain.

File gabungan diperiksa secara statis (database tujuan tunggal, urutan salinan akun/view/empat tabel/grant dan pasangan delimiter; tidak ada operasi tulis pada tb_user/tb_users). Tidak diimpor pada database lokal sesuai permintaan. Pengujian terdahulu atas komponen CREATE/grant/rollback dilakukan pada fixture terpisah; bukan bukti import file gabungan di phpMyAdmin production.

## Urutan eksekusi

1. Backup database target terlebih dahulu menggunakan backup-database.ps1 pada paket migrasi prefix; backup lampiran terpisah melalui backup-digdocs-files.php. Hentikan penulisan arsip selama deployment.
2. Pastikan tabel fisik hrdga_users sudah tersedia dari salinan tb_user, dengan ID signed INT dan engine InnoDB. Nama kompatibilitas hrdga_user harus tersedia karena kode aplikasi masih menggunakannya. Migrasi akun/prefix adalah prasyarat, bukan dijalankan ulang oleh paket ini. tb_user dan tb_users tidak disentuh.
3. Import 01_create.sql pada target yang benar. Skrip membuat empat tabel hrdga_docsdig_documents, hrdga_docsdig_access, hrdga_docsdig_audit dan hrdga_docsdig_reminder_reads beserta indeks dan FK. Tabel dokumen dibuat sebelum tabel reminder. FK akun merujuk hrdga_users, bukan view.
4. Review lalu import 02_grant_existing_accounts.sql untuk memberi grant pada akun admin, HRD2 dan GA1 yang sudah ada, username cocok persis/unik dan password terisi. Tidak membuat akun, mereset password, mengubah departemen atau memperluas role. Akun hilang/kosong/duplikat tidak diberi grant. Konflik grant tidak ditimpa. Cek hasil SELECT; ketiadaan baris akun berarti akun belum tersedia.
5. Jalankan 03_verify.sql, pastikan struktur dan mapping akun benar, lalu uji melalui aplikasi.

Jika migrasi prefix lengkap sebelumnya sudah membuat empat tabel arsip, **jangan jalankan 01_create lagi**. Guard akan menolak agar data lama tidak ditimpa. Jalankan verifikasi struktur dan, bila memang dibutuhkan, script grant terpisah. Database aktif kiucoid_hrdga sudah mempunyai empat tabel tersebut sehingga tidak memerlukan CREATE ulang.

File menggunakan DELIMITER/procedure dan perlu diimpor utuh melalui mysql CLI atau fasilitas import SQL yang mendukungnya. Jangan pakai --force. Perlu hak CREATE ROUTINE/EXECUTE/ALTER ROUTINE/CREATE/REFERENCES/SELECT/INSERT/ALTER. DDL melakukan implicit commit; bila gagal sebagian, berhenti dan periksa objek yang sudah terbentuk sebelum mencoba lagi.

## Data dan lampiran

Migrasi membuat tabel kosong, bukan menyalin 186 metadata dokumen atau berkas fisik. Untuk pemulihan metadata gunakan snapshot pada paket backup hanya setelah ID akun/dokumen dipetakan dengan benar; jangan import data-only langsung ke tabel yang sudah berisi data. Lampiran diletakkan di upload/digdoc dan file .htaccess pelindung wajib ikut dipasang. DIGDOCS_STORAGE_DIR boleh tidak diisi untuk default baru tersebut. Panduan lengkap: docs/digdocs-production-storage.md.

## Rollback

Hentikan akses arsip, backup keadaan terbaru lalu import 90_rollback.sql. Keempat tabel diganti nama ke rb_digdocs_20261203_*; data, grant, audit dan FK antararsip dipertahankan. Tabel akun dan berkas fisik tidak dihapus. Modul arsip tidak boleh dipakai sampai schema dikembalikan. Ini rollback aktivasi schema, bukan penghapusan data permanen.

Jika rollback archive sudah ada atau tabel awal tidak lengkap, script menolak dan perlu penanganan manual terhadap tahap yang gagal. Reapply setelah rollback juga memerlukan review nama constraint yang masih dipakai tabel arsip rollback. Untuk membalik hanya grant pada schema lama, gunakan snapshot grant sebelum perubahan; jangan rollback empat tabel yang bukan dibuat oleh migrasi ini.
