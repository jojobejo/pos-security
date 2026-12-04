# Database integrasi SSO POS Security

Tanggal: 3 Desember 2026.

**Tidak ada perubahan schema atau data database dalam implementasi ini.** application/config/database.php tidak diubah. Login lokal dan SSO membaca akun yang sama dari hrdga_user dalam database POS yang sudah dikonfigurasi, bukan tb_user/database HRD.

SSO mencari tepat satu username lokal yang sama persis dengan client_account_username yang divalidasi dari Portal. Akun hilang, duplikat, nonaktif (bila ada kolom status/user_status) atau role tidak valid ditolak. ID, username, departemen dan level akun lokal dipakai dalam sesi sehingga referensi penerima paket, ekspedisi dan grant arsip tetap memakai ID POS.

Adapter sumber memiliki penyimpanan identitas/audit opsional. Pada versi POS, nama referensinya disesuaikan ke hrdga_sso_identity dan hrdga_login_log. Jika tabel tersebut tidak ada, mapping diselesaikan langsung dari klaim Portal dan hrdga_user; sinkronisasi/audit database dilewati tanpa membuat tabel. Tidak ada tb_sso_identity/tb_login_log ERP yang ditambahkan. Konfirmasi login-event ke Portal tetap diwajibkan sebelum sesi SSO aktif.

Jika kelak penyimpanan audit lokal dibutuhkan, rancang migrasi terpisah berdasarkan kontrak kolom di M_Auth, termasuk indeks unik identitas dan mapping akun. Jangan membuat tabel parsial berdasarkan nama saja; tabel opsional yang sudah ada harus kompatibel dengan implementasi. Tidak ada migrasi opsional yang dijalankan pada pekerjaan ini.

Seluruh tabel hrdga_docsdig_*, grant arsip, lampiran privat, tabel operasional dan kode model bisnis dipertahankan. Tidak ada query inspeksi/ubah database aktif, impor dump, perubahan password, atau pemberian grant dilakukan selama implementasi.

Uji konfigurasi lanjutan 3 Desember 2026 hanya membuat file privat di luar web root dan mengakses endpoint SSO/sesi. Database POS dan registrasi database Portal tidak diubah. Portal menolak callback lokal sebelum login, sehingga belum ada bukti keberhasilan token exchange atau pembentukan sesi SSO akun POS.
