# Penghapusan manual 23 tabel lama setelah backup terverifikasi

Gunakan `database/cleanup-old-pos-20261203/04_drop_confirmed_after_verified_backup.sql`. Ini file terpisah dari 02_drop_guarded.sql yang tetap diblokir berdasarkan audit kode. Pengguna telah mengonfirmasi penghapusan 23 tabel lama meskipun ada referensi kode legacy; file baru tidak mengklaim modul lain bebas risiko.

## Backup yang sudah diverifikasi

Dump production asli tersimpan di `C:/xampp/var/pos-security-cleanup-confirmed-20261203/production-old-23-backup.sql` dan salinan unduhan `C:/Users/bram/Downloads/pos-old-23-before-cleanup.sql`, ukuran 14.040.078 byte. SHA256:

```text
24142E563F3C7E5683069F19F5FE5D5C2B177E9E702C60C9E02A756B2A470309
```

Dump berisi struktur/data tepat 23 tabel kandidat. Checksum EXTENDED seluruh 23 sumber cocok dengan backup production bkp_pos_cleanup_20261203_* saat pemeriksaan browser. Uji restore lokal berhasil pada database uji terpisah dengan penyesuaian empat baris DDL collation karena MariaDB lokal 10.4 tidak mengenali UCA1400 dari production 11.8. Dump asli tidak diubah; versi collation yang disesuaikan hanya untuk tes lokal. Jumlah baris 23 tabel hasil restore cocok dengan sumber production.

Percobaan browser sebelumnya tidak menghasilkan penghapusan terverifikasi; pemeriksaan terakhir masih menemukan 23 sumber. Query DROP baru ini belum dijalankan oleh agent. Tiga tabel akun/karyawan terlindungi dan 31 tabel fisik hrdga_* memiliki checksum sebelum/sesudah percobaan yang sama.

## Cara menjalankan sendiri

1. Simpan salinan dump asli dan checksum di tempat privat. Hentikan seluruh aplikasi/cron/worker yang masih mengakses atau menulis 23 tabel lama. Jangan hanya menghentikan POS bila aplikasi lain masih menulis tabel lama.
2. Pilih database `u676129830_karismaerp` di phpMyAdmin → Import → pilih `04_drop_confirmed_after_verified_backup.sql` → format SQL → Go. Jalankan file utuh; jangan copy bagian DROP saja.
3. Skrip memeriksa semua backup dan replacement hrdga_* tersedia, menolak FK/trigger yang ditemukan pada sumber, lalu membandingkan jumlah baris, struktur kolom, PK dan seluruh nilai data source dengan backup. Jika backup stale atau berbeda, proses berhenti sebelum DROP. Backup tidak diperbarui/ditimpa otomatis.
4. Jika pemeriksaan lulus, satu perintah DROP TABLE IF EXISTS menghapus hanya 23 nama sumber yang di-hardcode dan sepenuhnya qualified ke schema production. Tidak ada DROP untuk tb_user/tb_users/tb_karyawan, bkp_* atau hrdga_*.
5. Hasil akhir harus menunjukkan old_tables_remaining=0, preserved_backup_tables=23 dan tiga nama tabel terlindungi tetap tersedia. Lakukan smoke test aplikasi POS; uji modul legacy sesuai risiko yang telah diterima.

File memerlukan hak routine/execute/SELECT/DROP. Procedure milik file diganti dengan DROP PROCEDURE IF EXISTS agar tidak terkena #1304 saat retry. Tabel sumber yang sudah hilang dilewati; backup dan replacement tetap wajib ada. Jika muncul error lain atau operasi DROP gagal sebagian, periksa hasil metadata sebelum mengulang. Jangan menonaktifkan foreign_key_checks untuk memaksa jalan.

Perbandingan backup memerlukan waktu pada tabel besar. Maintenance wajib karena tidak ada penguncian otomatis yang menahan penulis lain dari selesainya verifikasi sampai DDL; jika ada penulisan bersamaan setelah pemeriksaan, backup dapat tertinggal. DDL tidak dapat dibatalkan dengan ROLLBACK transaksi biasa. File tidak mengganti nama tabel atau memindahkan baris ke hrdga_*.

## Pemulihan

Gunakan `03_rollback_restore_missing.sql` dari paket cleanup untuk memulihkan hanya tabel lama yang hilang dari backup server. Tabel existing tidak ditimpa; protected tables dan hrdga_* tidak disentuh. Alternatifnya import dump asli hanya pada database production yang benar setelah memastikan 23 nama tersebut kosong/belum ada; jangan memakai dump versi compatibility lokal di production. Jika ada transaksi POS baru setelah cutover, rekonsiliasi dengan backup sebelum membuka aplikasi lama.

Versi SQL manual ini diperiksa secara statis dan tidak dieksekusi saat pembuatan. Jangan menyimpulkan tabel sudah terhapus hanya karena file berhasil dibuat.
