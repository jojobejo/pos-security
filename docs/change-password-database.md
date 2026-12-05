# Database Ganti Password

Tanggal: 5 Desember 2026.

Tidak ada perubahan skema, tabel baru, migrasi, maupun SQL massal. Modul menggunakan tabel `hrdga_user` yang sudah dipakai login lokal; kolom `id` untuk identitas dan `password` untuk hash (dump repository mendefinisikan `varchar(255)`).

Saat pengguna menyimpan, aplikasi membaca hash berdasarkan ID session, memverifikasi password saat ini, lalu memperbarui hanya kolom `password` untuk ID tersebut dengan syarat hash lama masih sama. Update harus memengaruhi tepat satu baris. Query dibangun menggunakan Query Builder.

Password plaintext tidak disimpan dalam database, log, flash message, atau dokumentasi. Tidak ada perubahan akun Portal SSO, role, username, atau akun pengguna lain. Tidak ada eksekusi perubahan password terhadap database nyata selama pengembangan dan uji stub.
