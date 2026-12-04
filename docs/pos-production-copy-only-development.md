# Persiapan migrasi POS copy-only

Artefak database/pos-production-copy-only-20261203/production-pos-copy-only.sql disiapkan untuk mempertahankan seluruh data/tabel ERP existing. Kode aplikasi dan konfigurasi database aktif tidak diubah. Generator membaca definisi tabel POS dan tabel SSO/log lokal, lalu menulis SQL berisi schema dan perintah SELECT dari database production tujuan. Tidak menyimpan isi data lokal, password plaintext atau kredensial koneksi ke file SQL.

Penggunaan alias hrdga_user tetap kompatibel dengan model yang sudah diuji sebelumnya. Berbeda dari varian arsip-only yang menggunakan alias ke akun sumber, paket lengkap ini membuat salinan akun fisik hrdga_users sehingga User Management POS tidak menulis ke tb_user ERP.

Paket ini menggunakan strategi COPY, bukan RENAME. Generator mengubah mapping rename terdahulu menjadi salinan ke struktur hrdga_* baru. Pemeriksaan konflik menolak namespace yang sudah ada; tidak memakai INSERT IGNORE/REPLACE yang dapat menyamarkan konflik. SQL lama tetap tersedia sebagai histori, tetapi tidak boleh dicampur dengan paket ini pada deployment yang sama.

Panduan DBA, scope, backup dan rollback dipisahkan di docs/pos-production-copy-only-database.md. Validasi paket kali ini statis; tidak ada eksekusi database lokal/production.
