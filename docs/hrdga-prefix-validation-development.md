# Validasi aplikasi terhadap migrasi prefix baru

3 Desember 2026. Target kode pos-security. Tidak mengubah koneksi database aplikasi aktif atau menjalankan migrasi pada kiucoid_kpi/production.

## Hasil dan perbaikan

Migrasi akun fisik hrdga_users dengan view kompatibilitas hrdga_user bekerja untuk login, User Management, pemilihan penerima ekspedisi dan pemeriksaan grant arsip. Tidak perlu mengganti seluruh nama akun dalam kode menjadi plural; SQL migrasi wajib menyertakan view tersebut. tb_user dan tb_users sumber dipertahankan.

Temuan uji yang sudah diperbaiki:

1. Tracking Driver dan Data Logistik Distribusi gagal karena collation sumber berbeda. Generator dan kedua paket SQL diperbarui untuk normalisasi enam tabel Logistik ke utf8mb4_general_ci.
2. Hapus issue memanggil M_Inventaris yang tidak dimuat. Controller sekarang memanggil M_Hrd->hapuslapissue, sesuai model/tabel hrdga_issue.
3. Empat akses karakter dengan kurung kurawal di PHPExcel Calculation/Functions.php memunculkan deprecation PHP 7.4 yang mencemari XLSX. Diganti ke kurung siku; ekspor Tracking/Issue menghasilkan workbook ZIP yang memiliki xl/workbook.xml.

## Cakupan uji

Seluruh 60 pemeriksaan pada tests/validate_migrated_http.php lulus melalui HTTP ke salinan aplikasi privat di loopback, memakai hasil migrasi, bukan mock database.

| Area | Bukti |
|---|---|
| Login dan akun | Login lokal melalui view; update profil benar-benar mengubah hrdga_users |
| Dashboard dan Logistik | Halaman operasional truk, delivery order, distribusi sementara, tracking, laporan distribusi tanpa error PHP/SQL |
| HRD | Halaman tamu/input tamu, karyawan K-M, issue, karyawan, ekspedisi dan paket terbuka; endpoint server-side terkait mengembalikan JSON |
| Truk dan checklist | Halaman service/general checkup/checklist dan laporan terbuka; daftar checklist, kategori serta master checkup mengembalikan JSON |
| Issue | Input, edit, hapus tersimpan pada database fixture |
| Paket | Input oleh admin tersimpan; Yunika dapat konfirmasi antrean Logistik; Yunika dan Alif ditolak input/edit/hapus |
| Ekspedisi | Input memilih ID akun dari view; Yunika dapat konfirmasi dan riwayat penerimaan tersimpan |
| Arsip digital | Grant GA1/admin bekerja; unggah TXT, metadata, unduh autentik, perpanjangan, hapus dan audit benar-benar diuji; Yunika/Alif ditolak |
| Ekspor | Tracking Driver dan Issue menghasilkan XLSX yang valid sebagai ZIP/workbook |

Tes offline tests/sso_session_test.php dan tests/paket_logistik_test.php juga lulus, meliputi PKCE/state/klaim/pemetaan akun, redirect serta penolakan endpoint paket. Lint controller/library yang berubah lulus.

## Isolasi dan reproduksi

Fixture pertama codex_pos_hrdga_test_20261203_1 digunakan untuk menemukan kegagalan dan menguji rollback. Nama 23 tabel berhasil dikembalikan; enam tabel baru dipertahankan dengan prefix rb_20261203_. Fixture kedua codex_pos_hrdga_test_20261203_2 dibuat dari sumber yang sama dan menjalankan paket final dari awal. SQL yang digunakan dan output validasi berada di C:/xampp/var/pos-security-migration-validation. Salinan aplikasi, cookie uji dan storage lampiran juga terpisah dari aplikasi asli.

tests/prepare_hrdga_migration_fixture.php hanya menerima nama database berawalan codex_pos_hrdga_test_ dan tidak menimpa database yang sudah ada. tests/validate_migrated_http.php juga dibatasi nama fixture dan CLI; script ini membuat/mengubah akun serta transaksi contoh **hanya untuk fixture**. Menjalankan test memerlukan salinan aplikasi privat yang diarahkan ke fixture yang sama, server HTTP loopback port 8097, serta penyimpanan arsip privat terpisah. Jangan menjalankan fixture melalui database bisnis. Akun/password fixture tidak disalin ke paket SQL production.

## Batas kesimpulan dan rilis

Lulusnya uji membuktikan kompatibilitas jalur yang disebutkan di atas pada MariaDB 10.4.27/PHP 7.4.33. Tidak menyatakan seluruh kombinasi input, semua ekspor besar atau semua format preview lampiran telah diuji. Belum diuji simpan delivery order, unggah foto checklist/general checkup, semua alur edit/hapus laporan, dan login SSO Portal end-to-end. Modul ERP lama Inventaris/KPI/Pelanggan/Request Design/Maintenance tetap di luar rute POS; migrasi ini tidak mengaktifkannya.

Sebelum cutover, tetap lakukan UAT data bisnis, verifikasi versi PHP production (library PHPExcel lama belum dinyatakan kompatibel PHP 8.x), registrasi callback/secret Portal, file lampiran dan grant arsip, serta role akun Yunika/Alif pada tb_user sumber. Fixture sengaja menyiapkan akun/role/grant untuk tes; migrasi production hanya menyalin akun yang ada dan membuat tabel arsip kosong, tidak otomatis membuat role/grant baru. Database aktif lokal tetap kiucoid_hrdga sampai operator mengubah konfigurasi saat cutover sesuai panduan database.
