# SSO Portal dan validasi sesi POS Security

Tanggal: 3 Desember 2026.

## Implementasi

Adapter Authorization Code + PKCE S256 diadaptasi dari pos-security-hrd: Portal_sso, konfigurasi portal_sso, controller Auth dan pemetaan akun M_Auth. State/verifier tersimpan dalam sesi dengan masa berlaku 120 detik. Callback mengonsumsi transaksi sekali pakai, memvalidasi state, menukar code melalui HTTPS, mencocokkan app_code/subject/akun kerja, dan mengonfirmasi login-event ke Portal sebelum membentuk sesi lokal. Session ID dirotasi pada login/logout. Secret bawaan sumber tidak disalin.

Identitas dan role lokal tetap berasal dari hrdga_user. Tidak ada pembuatan akun otomatis atau penyalinan role Portal. Grant Arsip Dokumen Digital tetap diperiksa oleh M_Digdocs; keberhasilan SSO tidak memberi akses arsip secara otomatis. Token CSRF arsip dibersihkan saat pergantian identitas. Redirect GA1/HRD2/ALIF/yunika dan departemen POS dipertahankan; aturan paket/ekspedisi, transaksi order, sidebar, model bisnis dan penyimpanan arsip tidak diganti dengan versi HRD.

MY_Controller dan Pos_session memeriksa status is_login, ID positif, username terisi dan akses_lv 1–5. Seluruh controller modul, termasuk salinan controller backup yang masih bisa dialamatkan langsung, memakai basis ini. Auth tetap publik. Validasi sesi tidak menggantikan pemeriksaan role/grant per modul. Request HTML tanpa sesi diarahkan ke Auth; AJAX/Accept application/json menerima 401 JSON dengan Cache-Control no-store. API sesi memakai pemeriksaan yang sama dan tidak mengekspos secret/verifier/password.

## Konfigurasi dan penggunaan

1. Di environment proses Apache/PHP POS, isi PORTAL_BASE_URL, PORTAL_CLIENT_ID, PORTAL_CLIENT_SECRET, PORTAL_CALLBACK_URL. Alternatif nama KARISMAERP_SSO_* tercantum dalam application/config/portal_sso.php. PORTAL_LAUNCH_URL opsional sebagai referensi konfigurasi.
2. Gunakan URL Portal dan callback HTTPS. Daftarkan URL callback POS yang sama persis di Portal; jangan memakai callback HRD untuk instalasi POS yang berbeda. Client default pos_security hanya boleh dipakai jika registrasi Portal mengizinkan deployment tersebut. Secret disimpan di environment, bukan repository/browser.
3. Aktifkan ekstensi PHP cURL dan CA tepercaya; PORTAL_CA_BUNDLE opsional menunjuk file CA. Jangan menonaktifkan validasi TLS. Server perlu mengakses /api/sso/token dan /api/sso/login-event pada Portal.
4. Administrator Portal menetapkan client_account_username ke username POS yang sama persis, termasuk kapitalisasi. Akun harus unik, ID positif, level 1–5 dan aktif jika kolom status/user_status tersedia.
5. Mulai dari /sso/login atau tombol Masuk melalui Portal KARISMA ERP di halaman login. Tombol muncul ketika konfigurasi dasar lengkap. Login lokal tetap tersedia. SSO yang belum dikonfigurasi gagal dengan pesan ke halaman login dan tidak membuat sesi.
6. Setelah login, gunakan modul sesuai hak akun lokal. GA1 departemen HRD&GA menuju /digdocs; HRD2 departemen HRD&GA menuju paket. Logout mengakhiri sesi POS, tidak mengakhiri sesi Portal.

Endpoint tambahan: /sso/callback, /auth/sso/start, /auth/sso/callback, /auth/logout, /api/session. Login lokal /process hanya menerima POST.

## Verifikasi

- PHP 7.4.33: lint seluruh PHP yang berubah dan file baru lulus; git diff --check lulus.
- Jalankan `C:/xampp/php/php.exe tests/sso_session_test.php`: pengujian offline PKCE, kerahasiaan URL authorize, state salah/kedaluwarsa/hilang, klaim client/subject/assignment, validasi sesi, pemetaan akun POS exact-case/duplikat/nonaktif, dan redirect GA1/HRD2/yunika/admin lulus.
- Apache lokal: /api/session tanpa sesi mengembalikan 401; AJAX laporan tamu tanpa sesi mengembalikan 401 JSON.
- Source database.php, M_Digdocs, M_Hrd dan M_Logistik tetap identik dengan baseline Git; controller bisnis hanya mengganti kelas induk.

Belum dilakukan login Portal sungguhan karena konfigurasi secret/callback POS belum disiapkan di task ini. UAT login lokal dengan kredensial nyata, SSO end-to-end, CRUD arsip, paket, ekspedisi dan ekspor setelah autentikasi masih diperlukan sebelum rilis. Tes offline bukan bukti konektivitas atau persetujuan assignment Portal.

## Rollback

Kembalikan hanya perubahan SSO/sesi dari patch ini, termasuk Auth, M_Auth, routes, login view dan kelas induk controller; hapus file baru MY_Controller, Pos_session, Portal_sso dan config portal_sso setelah tidak dipakai. Pertahankan perubahan pengguna lain. Tidak ada migrasi database yang perlu dibalik. Sesi yang sudah aktif sebaiknya diakhiri saat deployment/rollback agar identitas dimuat ulang.

## Konfigurasi lokal dan uji Portal 3 Desember 2026

Konfigurasi deployment privat dibuat di `C:/xampp/var/pos-security-sso/config.php`, di luar document root, dengan ACL pengguna Windows saat ini, SYSTEM dan Administrators. Secret diambil dari konfigurasi HRD tanpa menuliskannya ke repository. File ini memuat launch `https://localhost/pos-security/sso/login` dan callback `https://localhost/pos-security/sso/callback`. Environment nonkosong tetap diprioritaskan; path privat dapat ditentukan melalui POS_SECURITY_SSO_CONFIG_FILE. Konfigurasi privat hanya mengisi nilai kosong. Pada server lain siapkan file privat atau environment sendiri, jangan mengandalkan file lokal ini ikut deployment Git.

Hasil pengujian langsung:

- GET HTTPS lokal /sso/login menghasilkan 307 ke Portal dengan client_id pos_security, callback lokal, state dan challenge S256. Secret/verifier tidak dikirim pada URL authorize.
- Portal authorize dengan callback lokal menghasilkan HTTP 400 dan `invalid_request`.
- Permintaan kontrol dengan parameter yang sama dan callback HRD `https://hrd.karismaerp.com/sso/callback` menghasilkan 307 ke halaman Auth Portal. Perbedaan respons menunjukkan callback lokal belum diterima registrasi klien tersebut; kredensial secret belum tervalidasi karena proses belum mencapai pertukaran token.
- Callback lokal dengan state salah ditolak (redirect login); /api/session tetap 401 authenticated=false. Pengujian offline regresi tetap lulus.
- cURL Windows ke localhost memerlukan `--ssl-revoke-best-effort` karena sertifikat lokal tidak menyediakan pemeriksaan revokasi; verifikasi trust/hostname tidak dinonaktifkan. Opsi ini hanya digunakan klien uji lokal, bukan adapter PHP yang menghubungi Portal.

Status: login SSO end-to-end belum berhasil, terhalang registrasi callback sebelum autentikasi Portal. Registrasi Portal tidak diubah. Jangan mengganti callback klien HRD aktif tanpa rencana perpindahan. Untuk uji lokal yang terisolasi, administrator Portal perlu menyediakan klien tersendiri beserta secret dan assignment akun POS, atau mengonfirmasi perpindahan registrasi klien yang ada. Setelah callback diterima, login interaktif Portal diperlukan untuk memverifikasi pertukaran token, konfirmasi login-event, sesi akun POS, serta akses arsip sesuai grant.
