# Data Paket POS untuk akun supri

Tanggal: 4 Desember 2026

## Perubahan aplikasi

Filter pemilik paket pada `application/models/M_Hrd.php` menambahkan alias
`SUPRIYANTO` untuk username `supri`. Route `hrd_lap_paket_pos` beserta
endpoint tabelnya menampilkan penerima `SUPRI` dan `SUPRIYANTO`, dengan
normalisasi huruf besar/kecil dan spasi di awal/akhir.

Filter yang sama digunakan untuk jumlah data, detail, perubahan, penghapusan,
dan konfirmasi; hak aksi tetap mengikuti pembatasan controller yang sudah ada.
Akun lain tetap mengikuti filter sebelumnya.

## Cara penggunaan

1. Login dengan akun `supri`.
2. Buka route `hrd_lap_paket_pos` (Laporan Penerimaan Paket).
3. Data penerima `SUPRI` dan `SUPRIYANTO` tersedia dalam tabel. Pencarian
   dan konfirmasi mengikuti alur modul yang sudah ada.

## Database

Tidak ada perubahan struktur maupun isi database. Tidak diperlukan migrasi SQL.

## Validasi

- PHP lint pada model berhasil.
- Uji browser dengan sesi akun `supri` belum dilakukan.
