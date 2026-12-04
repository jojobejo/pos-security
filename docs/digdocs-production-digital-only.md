# Production: hanya aktivasi Arsip Dokumen Digital

## File yang dipakai

**Gunakan database/digdocs-migration-20261203/production/digdocs-only-no-account-copy.sql. Jangan gunakan digdocs-production-install.sql atau migrasi prefix lengkap** untuk batasan ini: file lama menyalin akun dan/atau mengubah tabel operasional.

Target hanya u676129830_karismaerp. File baru menambahkan empat tabel arsip dan grant di hrdga_docsdig_access. Tidak membuat hrdga_users, menyalin akun, mengubah password/role/departemen, atau melakukan INSERT/UPDATE/DELETE/ALTER/RENAME pada tb_user/tb_users maupun tabel operasional. Akun GA1/HRD2 yang tidak ada tidak akan dibuat otomatis.

## Langkah phpMyAdmin

1. Masuk ke phpMyAdmin hosting, pilih u676129830_karismaerp. Lakukan Export SQL database terlebih dahulu dan simpan privat. Backup folder upload/digdoc juga diperlukan bila sebelumnya sudah ada arsip.
2. Import atau jalankan 00_inspect_digital_only.sql. Ini read-only. Jika empat hrdga_docsdig_* sudah ada, **berhenti**, jangan jalankan CREATE ulang atau menghapus tabel. Periksa struktur/grant yang ada melalui 03_verify.sql; migrasi ini tidak menimpa data lama.
3. Jika belum ada tabel arsip, buka Import, pilih digdocs-only-no-account-copy.sql, format SQL, lalu Go. File berisi DELIMITER/procedure dan harus dijalankan utuh. Membutuhkan hak routine/execute, CREATE/CREATE VIEW/REFERENCES/SELECT/INSERT; bila ditolak hak hosting, minta DBA menjalankan file tersebut tanpa membuang guard.
4. Hasil akhir menampilkan tabel akun existing yang dipakai dan status admin/HRD2/GA1. GRANTED berarti grant arsip tercatat. NOT_GRANTED berarti akun tidak ditemukan, duplikat atau password kosong; tidak ada akun baru yang ditambahkan.
5. Jalankan 03_verify.sql untuk memeriksa tabel dan grant arsip. Login ulang menggunakan akun existing yang diberi grant; uji unggah dokumen dummy, preview, download dan hapus. Pastikan Alif/Yunika tetap tidak dapat mengakses arsip.

DDL memiliki implicit commit. Jika import gagal sebagian, jangan lanjut manual atau import berulang tanpa memeriksa objek yang sudah terbentuk. Script menolak jika salah satu tabel arsip sudah ada.

## Pemakaian akun tanpa penyalinan

Urutan pemilihan tabel fisik existing: hrdga_user jika berupa tabel, kemudian hrdga_users, lalu tb_user. Engine dan tipe ID diverifikasi agar FK arsip dapat dibuat tanpa mengubah struktur akun. tb_users bukan sumber akun POS dan tidak disentuh.

Jika hrdga_user belum ada, dibuat **view alias ke tabel akun existing**, bukan tabel berisi salinan akun. Ini hanya objek kompatibilitas untuk kode saat ini; tidak menambah baris akun. View existing tidak diganti; bila mapping identitasnya tidak cocok dengan tabel fisik pilihan, migrasi ditolak. Foreign key arsip menunjuk tabel fisik existing, bukan view.

View MERGE dapat ditulis oleh kode User Management. Migrasi ini sendiri tidak mengubah akun, tetapi bila alias mengarah ke tb_user, perubahan profil/akun melalui aplikasi setelah deployment akan memengaruhi tb_user tersebut. Untuk mempertahankan data nonarsip, jangan melakukan input/edit/hapus akun atau transaksi modul lain selama aktivasi/UAT. Jangan beralih ke migrasi copy-akun untuk mengatasi perbedaan ini tanpa keputusan terpisah.

## Penempatan berkas dan konfigurasi

Pastikan berkas hash lampiran ditempatkan langsung dalam `<aplikasi>/upload/digdoc/`, beserta .htaccess pelindung. Default sistem sudah mengarah ke lokasi tersebut. Hapus/sesuaikan DIGDOCS_STORAGE_DIR server jika masih menunjuk lokasi lama. Apache harus menghasilkan 403 ketika URL berkas dibuka langsung; pada Nginx pasang location deny sesuai panduan storage.

File ini membuat tabel arsip kosong, bukan mengimpor data lampiran lama. Jika hanya membutuhkan penggunaan baru, tidak perlu import metadata backup. Untuk memulihkan dokumen lama, mapping ID akun/dokumen harus diverifikasi terlebih dahulu sesuai panduan backup. Jangan menyalin akun untuk memaksakan ID cocok. Satu berkas lama yang hilang pada sumber tetap belum pulih.

## Batas dan rollback

Pekerjaan ini hanya membuat file dan memeriksa statisnya; tidak menjalankan SQL pada database lokal atau production. Struktur/grants hosting belum diverifikasi langsung. File yang sudah diupload sebelumnya tidak otomatis berubah saat file lokal diperbarui: unggah versi SQL baru ini atau pilih file lokal langsung pada Import phpMyAdmin.

90_rollback.sql dapat mengarsipkan empat tabel arsip setelah instalasi selesai, tanpa menghapus data atau mengubah akun. View kompatibilitas dibiarkan agar tidak merusak modul yang memakainya. Untuk kegagalan parsial, periksa tahap terakhir bersama DBA; jangan menghapus akun/operasional. Jangan restore seluruh database production untuk kesalahan arsip tanpa mempertimbangkan transaksi modul lain yang terjadi sesudah backup.
