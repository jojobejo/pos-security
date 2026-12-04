# Paket migrasi khusus Digital Dokumentasi

Untuk batasan terbaru (data di luar arsip tidak boleh diubah/ditambah), gunakan production/digdocs-only-no-account-copy.sql, yang dibuat oleh generate-digital-only.php tanpa koneksi database. Paket ini memilih akun existing dan hanya membuat view kompatibilitas bila belum ada, tanpa menyalin/menambah akun. File gabungan bootstrap akun sebelumnya tidak berlaku untuk batasan ini. Langkah operator ada di docs/digdocs-production-digital-only.md. Pemeriksaan statis menegaskan tidak ada operasi tulis pada tabel akun maupun operasional; SQL belum dieksekusi.

Paket SQL manual dipisahkan dari migrasi 23 tabel operasional. Generator database/digdocs-migration-20261203/generate.php mengambil DDL empat tabel arsip dari SQL migrasi prefix yang telah disiapkan, tanpa menjalankan perubahan database.

File production/digdocs-production-install.sql menggabungkan schema dan grant untuk satu import phpMyAdmin. Grant diletakkan dalam procedure yang sama setelah CREATE agar tidak dilanjutkan jika guard/DDL gagal. File gabungan merupakan artefak terpisah; generator saat ini hanya menghasilkan file tahapan dan tidak meregenerasi file gabungan. Tidak ada koneksi atau perubahan database yang dilakukan ketika menyiapkan file gabungan.

Pembaruan file gabungan: kini memeriksa tb_user, menyalinnya ke hrdga_users dan membuat view kompatibilitas hrdga_user sebelum schema arsip/grant. Tidak melakukan rename/update/delete pada tb_user atau tb_users. File tahapan/generator tetap mempunyai prasyarat akun existing; hanya artefak gabungan yang menyediakan bootstrap akun. Konflik tujuan ditolak sebelum perubahan agar tidak menimpa instalasi yang sudah ada. Tidak ada pengujian eksekusi database lokal untuk pembaruan file gabungan ini.

Struktur sesuai model M_Digdocs: dokumen dan versi, grant akun, audit perubahan/akses, serta penandaan pengingat per user dan occurrence. Audit tidak memakai FK ke dokumen agar riwayat tetap ada setelah dokumen dihapus. Grant tetap dibatasi kode ke admin/HRD2/GA1; akun lain tidak diberi akses oleh paket ini.

Tidak ada perubahan controller, model, koneksi database aktif atau lokasi storage pada pekerjaan pembuatan paket ini. Panduan eksekusi, akun prasyarat, pemulihan data dan rollback dipisahkan di docs/digdocs-standalone-migration-database.md.

Verifikasi: generator lulus lint; urutan CREATE, grant tiga akun fixture, verify dan rollback berhasil dieksekusi pada database terpisah codex_pos_digdocs_migration_test_20261203. Rollback mempertahankan empat tabel dengan nama arsip dan tiga akun fixture tetap ada. Tidak ada eksekusi pada kiucoid_kpi, kiucoid_hrdga atau production. Bukti hasil SQL di C:/xampp/var/pos-security-migration-validation/digdocs-standalone-results.txt.
