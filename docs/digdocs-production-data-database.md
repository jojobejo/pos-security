# Import data Arsip Dokumen Digital ke production

Gunakan production-digdocs-data.sql yang diekspor ke folder privat C:/xampp/var/pos-security-backups/digdocs-data-<waktu>/. File berisi metadata/nama dokumen dan audit, sehingga jangan ditempatkan pada public_html atau repository publik. Tidak mengandung isi lampiran, password atau data modul operasional.

Sumber: kiucoid_hrdga yang sedang dikonfigurasi pada aplikasi lokal. Target SQL: u676129830_karismaerp. Ekspor tidak mengubah database lokal. Ekspor berisi 186 dokumen, 239 audit, 3 grant dan 0 penandaan pengingat pada saat dibuat. Identitas admin/HRD2/GA1 dipetakan ke ID production melalui username yang cocok persis dan unik; tidak menyalin/mereset akun. Audit lama untuk dokumen yang sudah dihapus tetap dipertahankan sesuai model aplikasi.

## Langkah phpMyAdmin

1. Backup database production dan storage terlebih dahulu. Hentikan penulisan arsip selama import/verifikasi.
2. Pastikan empat tabel hrdga_docsdig_* sudah dibuat oleh migrasi struktur dan hrdga_user menunjuk akun POS yang benar. File data tidak membuat schema permanen.
3. Dokumen, audit dan reminder_reads tujuan harus kosong. Grant arsip boleh sudah ada jika pasangan username/ID-nya cocok. Jika sudah ada dokumen/audit di production, script menolak; jangan mengosongkannya untuk memaksa import. Diperlukan rencana merge tersendiri.
4. Pilih u676129830_karismaerp → Import → production-digdocs-data.sql → SQL → Go. Memerlukan hak routine/execute, temporary table, SELECT/INSERT. Jalankan utuh; jangan lanjut setelah error. Tidak ada operasi tulis pada tb_user/tb_users/tb_karyawan atau tabel operasional.
5. Periksa hasil: documents=186, audit_rows=239, reminder_reads=0 serta mapping username ke ID production. Akun yang dipakai audit/reminder wajib tersedia tepat satu; username duplikat atau grant bertentangan membuat import berhenti. Akun yang hanya dipakai grant tetapi tidak tersedia dilewati tanpa dibuatkan akun baru. Contoh hasil pemeriksaan production: admin ID 1, HRD2 ID 31, GA1 tidak ada. GA1 tidak dipakai sebagai pelaku audit/reminder pada snapshot ini sehingga grant-nya aman dilewati. Tidak ada pemindahan histori GA1 ke akun lain.
6. Salin 185 berkas hash dari backup/storage ke upload/digdoc production dan pastikan .htaccess/aturan web memblokir URL langsung. Nama storage harus tetap sama. Login akun yang berhak lalu uji daftar, preview dan download beberapa format.

Satu dokumen sumber memiliki lampiran yang sudah hilang: lihat report.json. Metadata dokumen tersebut tetap diekspor agar riwayat tidak dibuang; lampirannya belum dapat diunduh sampai dipulihkan/diunggah ulang oleh pengguna berwenang. Jangan membuat berkas kosong pengganti.

Data permanen diimpor dalam satu transaksi InnoDB dengan handler ROLLBACK pada error. Staging memakai temporary tables pada koneksi import saja. Jika gagal, periksa pesan error, koneksi serta hasil verifikasi sebelum mencoba lagi. Jika sukses lalu perlu rollback, hentikan penulisan dan gunakan backup empat tabel arsip yang diambil sebelum import; jangan restore seluruh database ERP secara buta karena transaksi modul lain bisa hilang.

File ekspor diperiksa statis; belum dieksekusi pada database production. Tidak ada perubahan database lokal untuk menyiapkan file ini.

Untuk mengulang setelah error #1644 sebelumnya, gunakan ekspor versi terbaru. Script membersihkan procedure installer dan temporary staging miliknya sendiri sebelum menjalankan pemeriksaan; tidak menghapus tabel/data permanen. Pastikan dataset arsip tujuan masih kosong. Error validasi awal sebelumnya terjadi sebelum INSERT data permanen, tetapi tetap periksa bila ada percobaan import lain.
