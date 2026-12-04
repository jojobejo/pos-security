# Ekspor data migrasi Arsip Dokumen Digital

database/export-digdocs-production-data.php adalah generator CLI yang hanya membaca snapshot metadata dan ID/username akun terkait, lalu menulis SQL serta report/checksum di luar document root. Tidak mengubah kode aplikasi atau konfigurasi aktif. Nilai string diekspor sebagai literal hex UTF-8 agar nama/deskripsi yang mengandung kutip tidak memecahkan SQL.

Import mempertahankan ID dokumen/audit saat dataset tujuan kosong, memetakan ID akun berdasarkan username exact, dan menambahkan grant hanya bila belum ada pasangan yang sama. Konflik atau akun tidak cocok menyebabkan penolakan, bukan INSERT IGNORE/REPLACE. Panduan database dan file lampiran dipisahkan di docs/digdocs-production-data-database.md.
