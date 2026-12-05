# Menu Ganti Password

Tanggal: 5 Desember 2026.

## Tujuan dan penggunaan

Semua akun yang sudah login (level 1–5, seluruh departemen) dapat mengganti password akun sendiri melalui sidebar **Ganti Password**, tepat sebelum **Log Out**.

1. Buka **Ganti Password**.
2. Isi password saat ini, password baru, dan konfirmasinya.
3. Klik **Simpan Password**. Pesan sukses muncul jika penyimpanan berhasil.
4. Gunakan password baru pada login lokal berikutnya.

Password baru minimal 8 byte, maksimal 72 byte, berbeda dari password lama, dan harus sama dengan konfirmasi. Untuk karakter ASCII, byte sama dengan jumlah karakter. Password tidak ditampilkan kembali setelah pengiriman form. Akun SSO menggunakan password lokal POS untuk verifikasi; password Portal SSO tetap dikelola melalui Portal. Jika belum mengetahui password lokal, hubungi admin IT melalui User Management.

## Implementasi

- Route `ganti-password` dan `ganti-password/simpan` menuju controller `user/Password` dengan guard `MY_Controller` yang sudah ada.
- Menu diletakkan di luar kondisi departemen/level sehingga tersedia bagi semua akun login.
- Target perubahan selalu ID session; ID dari request tidak digunakan.
- Penyimpanan hanya menerima POST dengan token CSRF khusus session karena CSRF global aplikasi belum aktif.
- Verifikasi menggunakan `password_verify`, hash baru menggunakan `password_hash(PASSWORD_DEFAULT)`.
- Update mencocokkan hash lama agar tidak menimpa reset password yang terjadi bersamaan; hasil harus tepat satu baris.
- Session ID dan token form dirotasi setelah berhasil. Session aktif lainnya tidak otomatis dicabut.
- Halaman memakai `Cache-Control: no-store`.

## Validasi

Jalankan `C:\xampp\php\php.exe tests/password_change_test.php` untuk menguji password salah, konfirmasi berbeda, batas panjang, input tidak valid, CSRF, metode HTTP, ID session, hash, rotasi session, dan kegagalan penyimpanan dengan stub. Lint seluruh file PHP yang berubah. Pengujian ini tidak mengubah password akun nyata; pengujian browser dan penyimpanan database nyata belum dilakukan.

Dokumentasi database: `change-password-database.md`.
