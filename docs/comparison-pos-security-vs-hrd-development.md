# Perbandingan aplikasi POS Security dan POS Security HRD

Tanggal pemeriksaan: 3 Desember 2026. Sumber: kode lokal `C:/xampp/htdocs/pos-security` dan `C:/xampp/htdocs/pos-security-hrd`.

## Kesimpulan

Kedua proyek berbasis CodeIgniter dan memiliki mayoritas modul operasional yang sama. POS Security menambahkan arsip digital, akses admin operasional, dan pemisahan tabel POS. POS Security HRD menambahkan SSO Portal KARISMA ERP, pemeriksaan sesi di constructor sejumlah controller, serta mempertahankan rute modul ERP lama. Tidak ada satu versi yang merupakan superset lengkap versi lainnya.

## Matriks modul dan fitur

| Area | pos-security | pos-security-hrd |
|---|---|---|
| Login lokal | Ada; password_verify | Ada; password_verify |
| SSO Portal | Tidak ditemukan implementasinya | Ada: login, callback, pemetaan akun lokal, audit autentikasi, API sesi |
| Arsip Dokumen Digital | Ada: tambah/edit/hapus, impor, preview, unduh, pengingat, perpanjangan, audit | Controller, model, konfigurasi, dan view arsip tidak ada |
| Dashboard | Ada | Ada; tambahan validasi sesi di constructor |
| Distribusi, tamu, karyawan keluar-masuk, issue, data karyawan | Ada | Ada |
| Ekspedisi dan riwayat penerimaan berkas | Ada; admin IT level 1 juga memiliki tindakan operasional | Ada; input/edit/hapus HRD4, konfirmasi Logistik |
| Penerimaan paket POS | Ada; ADMIN termasuk akun dengan cakupan semua penerima | Ada; cakupan semua penerima HRD2/HRD4, ADMIN tidak dikecualikan |
| Alias penerima paket | ALIF / ALIF KURNIAWAN | Tambahan SUKMA / IKA dan SUPRI / SUPRIYANTO |
| Mode konfirmasi paket | Termasuk HRD2 dengan departemen persis HRD&GA | Tidak memiliki kondisi tambahan HRD2 tersebut |
| Menu khusus penerima | ALIF, MARISA | ALIF, MARISA, SUPRI |
| Truk, driver, helper, delivery order, tracking, distribusi sementara | Ada | Ada |
| Penyimpanan delivery order | Header dan detail dibungkus transaksi database | Tidak ada pembungkus transaksi tersebut di addorderdeliv |
| Service truk, general checkup, master kategori/detail, foto, checklist kendaraan | Ada | Ada |
| User Management | Ada; controller Admin identik | Ada; model mengarah ke tabel akun berbeda |
| Inventaris | File lama masih ada; rute inventaris dialihkan ke module_unavailable | Rute CRUD dan perubahan pemilik tersedia; menu IT tersedia |
| KPI | File lama masih ada; rute dashboardkpi dkk tidak didefinisikan | Rute dashboardkpi, dashboardkpiwhat, add_kpi_baru, detail_kpi tersedia |
| Kepuasan pelanggan / review rating | File lama masih ada; alias route dihapus | kepuasan_pelanggan, nilai_ipkp, ratingreview tersedia |
| Request Design | File lama masih ada; rute requestdesign dialihkan | Rute requestdesign tersedia |
| Maintenance / Ticketing | Controller lama masih ada; maintenance dialihkan | Controller memiliki validasi sesi; menu Ticketing menunjuk faktur_pending, tetapi route/controller faktur_pending tidak ditemukan pada inventaris pemeriksaan |

Ketersediaan di atas berarti ditemukan implementasi/rute, bukan jaminan berhasil dipakai. Pada POS Security pemblokiran route memakai pola `inventaris|kpi|pelanggan|requestdesign|maintenance`; pola ini tidak membuktikan seluruh URL controller langsung atau alias lama terblokir. Jangan menyimpulkan isolasi keamanan hanya dari menu/rute.

## Perbedaan perilaku penting

- POS Security HRD menambahkan validasi sesi (status login, ID, username, level 1–5) pada Dashboard, HRD, Logistik dan sejumlah controller lama. Dashboard/HRD/Logistik mengembalikan 401 JSON bagi permintaan AJAX/JSON tanpa sesi. POS Security tidak memiliki guard constructor yang sama; perlu audit endpoint tersendiri sebelum menyatakan tingkat keamanan keseluruhan.
- Pada POS Security, edit paket mereset status ke `0` dan mengosongkan `keterangan_2`; HRD menulis status `BELUM DITERIMA` dan tidak mengosongkan kolom tersebut. Cocokkan dengan tipe kolom dan kode pembaca sebelum menyatukan versi.
- HRD menampilkan tombol Hapus Data Tamu dan route `truncate_all_data_tamu`, tetapi method dengan nama tersebut tidak ditemukan pada controller aktif. Ada method lain `truncate_laporan_loby()` yang memanggil `truncate_lap_tamu()`; model aktif tidak memiliki method itu. Fitur ini belum dapat dinyatakan berfungsi.
- Beberapa perbedaan file Logistik/User Management hanya whitespace/line ending; bukan fitur baru. POS Security juga menambahkan pengaturan temporary directory pada ekspor PHPExcel.
- Cookie secure HRD mengikuti deteksi HTTPS; POS Security menetapkan FALSE. CSRF global keduanya FALSE; evaluasi perlindungan per modul secara terpisah.

## Cara mengakses fitur pembeda

- Arsip POS Security: buka `/digdocs` menggunakan akun yang lolos grant pada M_Digdocs. Menu ditampilkan untuk HRD2, GA1, admin, tetapi tampilan menu bukan bukti izin endpoint. Ikuti `docs/digdocs.md` dan konfigurasi penyimpanan privat; tidak ada modul baru dibuat dalam pemeriksaan ini.
- SSO HRD: tersedia `/sso/login`, `/sso/callback`, alias `/auth/sso/start`, `/auth/sso/callback`, serta `/api/session`. Keberhasilan bergantung konfigurasi Portal, mapping akun lokal, dan konektivitas. Belum diuji login Portal.
- Modul ERP HRD: `/inventaris`, `/dashboardkpi`, `/kepuasan_pelanggan`, `/ratingreview`, `/requestdesign`; akses dan dependensi database perlu diuji memakai akun sesuai peran.

## Bukti dan batas pemeriksaan

Perbandingan SHA256 application: 949 file POS Security versus 938 HRD; 13 hanya di POS Security, 2 hanya di HRD, 32 berbeda byte. File hanya POS mencakup models.zip; arsip backup bukan modul aktif. Diff lanjutan mengabaikan whitespace untuk membedakan perubahan perilaku.

Bukti utama: application/config/routes.php; controllers/Auth.php, Dashboard.php, hrd/C_Hrd.php, logistik/C_Logistik.php; models/M_Auth.php, M_Hrd.php, M_User.php; views/partial/main/sidebar.php dan views/content/hrd/getpostpaket.php pada kedua proyek. Arsip hanya POS: config/digdocs.php, controllers/digdocs/C_Digdocs.php, models/M_Digdocs.php, libraries/Digdocs_*, views/content/digdocs, assets/digdocs. SSO hanya HRD: config/portal_sso.php dan libraries/Portal_sso.php.

Pemeriksaan statis; tidak menjalankan aplikasi, SSO, CRUD, ekspor, atau query database aktif. Tidak mengubah kode aplikasi/schema/data. Folder vendor/system, berkas unggahan, dan isi ZIP tidak digunakan untuk menyimpulkan fitur bisnis.

## Rekomendasi

Jika targetnya POS mandiri, gunakan batas modul POS Security sebagai acuan, lalu evaluasi penggabungan SSO, guard sesi, dan alias penerima dari HRD secara selektif. Pertahankan arsip digital, transaksi order, dan hak admin yang memang disetujui bisnis. Jangan salin seluruh folder HRD: nama tabel dan aturan peran berbeda. UAT minimum mencakup login lokal/SSO, HRD2/HRD4/admin/Logistik/penerima paket, reset status paket, transaksi order gagal, konfirmasi ekspedisi, dan akses langsung endpoint tanpa sesi.
