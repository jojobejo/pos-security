# Akses Logistik Yunika dan Alif pada POS Security

3 Desember 2026. Mengikuti akses Logistik yang diterapkan di pos-security-hrd.

Auth mengarahkan Yunika/Alif dengan departemen LOGISTIK dan akses_lv 1 ke hrd_lap_expedisi setelah login lokal atau SSO. Sidebar Alif melewati cabang khusus paket bila rolenya LOGISTIK level 1. Menu yang tersedia: Truck Oprational, Deleveri Order, Data Logistik Distribusi, Driver Tracking, Laporan Distribusi, Konfirmasi Berkas Expedisi dan Log Out.

Gunakan username yunika dengan password yang sudah ada, atau alif dengan password awal yang diberikan pengguna. Logout/login kembali untuk sesi lama. Ekspedisi tetap dibatasi berdasarkan penerima berkas akun masing-masing; tidak ada pemindahan berkas Yunika ke Alif. Tidak ada perluasan hak Arsip Dokumen Digital.

Verifikasi: lint Auth/sidebar dan tes offline SSO/sesi lulus, termasuk redirect GA1, HRD2, Yunika, Alif dan admin. Login Alif nyata di HTTPS lokal berhasil menuju ekspedisi; keenam halaman menu mengembalikan HTTP 200 dan seluruh label menu ditemukan. Akses arsip Alif menghasilkan 403. Tidak menguji login Yunika dengan password nyata, login Portal end-to-end, atau melakukan transaksi konfirmasi berkas.

Backup kode sebelum perubahan: C:/xampp/var/pos-security-logistik-20261203-112701/Auth.php dan sidebar.php. Rollback hanya perubahan terkait pada Auth/sidebar dan kasus tes Alif; pertahankan pengembangan SSO lain yang sudah ada.

## Penambahan Penerimaan Paket

Menu Penerimaan Paket ditambahkan pada cabang LOGISTIK level 1 khusus username Yunika dan Alif, menuju /hrd_lap_paket_pos. Menu Logistik lainnya dan halaman awal ekspedisi dipertahankan. Gunakan menu ini untuk membuka modul paket yang sudah tersedia. Alif tetap menggunakan mode konfirmasi sesuai aturan sebelumnya; Yunika mengikuti aturan akun penerima yang sudah ada. Data paket tetap dibatasi ke pemilik akun (termasuk alias lama Alif), bukan seluruh paket. Tidak ada perubahan controller/model atau pemberian akses arsip.

## Pembatasan konfirmasi dan antrean Logistik (pembaruan)

Ketentuan pada bagian ini menggantikan cakupan paket per akun di atas: Yunika dan Alif sama-sama hanya dapat melakukan konfirmasi penerimaan. UI memakai mode konfirmasi; endpoint tambah, edit, hapus dan pengambilan data edit menolak akun mode konfirmasi dengan HTTP 403. Pemeriksaan memakai kebijakan yang sama dengan tampilan, termasuk akun departemen lain yang sebelumnya sudah ditampilkan dalam mode konfirmasi.

Kedua akun melihat antrean bersama dengan kd_penerima LOGISTIK, LOGISTIC, ALIF, ALIF KURNIAWAN atau YUNIKA (normalisasi huruf besar dan spasi). Ini meliputi label departemen dan nama penerima historis yang terkait Logistik; paket departemen lain tidak disertakan. Filter yang sama dipakai untuk daftar, jumlah baris, pembacaan dan update konfirmasi. Tidak ada pemindahan atau pengubahan data paket lama.

Verifikasi: tests/paket_logistik_test.php lulus untuk Yunika/Alif (mode konfirmasi, empat endpoint dilarang, cakupan Logistik), dan cakupan penerima lain dipertahankan. Uji login Alif nyata: POST tambah/edit/hapus mengembalikan 403, daftar server-side menampilkan satu paket Logistik yang tersedia. Lint controller/model lulus. Login nyata Yunika serta penyimpanan konfirmasi pada data bisnis belum diuji; tidak ada status paket yang diubah selama tes.
