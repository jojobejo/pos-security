# Uji arsip digital menggunakan upload/digdoc

3 Desember 2026. Test script: tests/digdocs_upload_folder_http_test.php. Hasil: **108 pemeriksaan lulus, 0 gagal**.

Salinan kode aplikasi terbaru dijalankan melalui PHP 7.4.33 di HTTP loopback port 8097, dengan database fixture codex_pos_hrdga_test_20261203_2 dan akun fixture yang sudah memiliki role/grant sesuai kebijakan. FCPATH dan document root fixture diarahkan ke folder proyek asli, sehingga storage yang benar-benar digunakan adalah C:/xampp/htdocs/pos-security/upload/digdoc, bukan storage privat pengujian sebelumnya. Koneksi dan password/grant akun aplikasi aktif tidak diubah.

## Hasil fitur

- Upload PDF satu halaman, PNG kecil, dan TXT menghasilkan metadata serta berkas fisik hash tanpa ekstensi pada upload/digdoc. Isi berkas dibandingkan dengan payload uji.
- Admin, HRD2 dan GA1 dengan grant dapat membuka endpoint preview serta download. Preview TXT menghasilkan JSON teks yang benar; preview PDF/PNG mengirim konten yang sama dengan payload. Respons preview memakai no-store. Download dibandingkan menggunakan SHA256.
- Yunika dan Alif tanpa grant mendapat 403 pada detail, preview, download, upload dan delete; pengguna anonim dengan Accept application/json mendapat 401. Percobaan tersebut tidak menghapus lampiran.
- Delete tanpa CSRF yang benar ditolak 403. Delete sah oleh admin menghapus metadata dan berkas fisik; preview/download berikutnya menjadi 404. Audit penghapusan tetap tersimpan.
- Setelah cleanup, daftar berkas storage kembali ke keadaan semula. SHA256 seluruh 185 lampiran asli cocok dengan manifest backup sebelum pengujian.
- Pengujian Apache aplikasi aktif: URL berkas langsung dan folder upload/digdoc menghasilkan 403; login Alif asli berhasil tetapi akses modul arsip tetap 403. Sesi pengujian diakhiri dan server loopback dihentikan.

## Batas bukti

Ini pengujian HTTP nyata beserta efek filesystem/database, bukan mock. Jalur akses yang membutuhkan grant diuji pada akun/database fixture, bukan memakai kredensial HRD2/GA1/admin asli. Tidak mereset password atau memberikan grant pada akun asli. Preview diuji melalui respons endpoint; rendering modal/kanvas PDF secara visual di browser belum diverifikasi dalam pengujian ini. Format Office dan semua variasi browser belum dicakup.

Output pengujian berada di C:/xampp/var/pos-security-migration-validation/upload-folder-test-results.txt. Satu lampiran lama yang sebelumnya hilang tetap belum tersedia; hasil ini tidak menyatakan berkas tersebut pulih.
