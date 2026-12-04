# Uji browser production HRD2

3 Desember 2026. Target https://hrd.karismaerp.com. Pengujian sesuai permintaan pengguna memakai login existing; password tidak dicatat dalam dokumentasi.

Hasil observasi browser Chrome:

- Login HRD2 berhasil dan diarahkan ke paket POS.
- Menu Arsip Dokumen Digital tersedia; daftar dokumen dan pengingat dapat dibaca.
- Detail dokumen KIR K-25, ID 29, berhasil dibuka.
- Klik Unduh lampiran menuju /digdocs/download/29 menghasilkan halaman Error: Penyimpanan privat arsip belum tersedia.
- Tombol Pratinjau ada dalam DOM tetapi hidden. Endpoint data-src yang terlihat di DOM adalah /digdocs/preview/29. Navigasi ke endpoint tersebut menghasilkan pesan penyimpanan yang sama.
- Script halaman merujuk assets/digdocs/archive.js dan archive-preview.mjs. Keberadaan referensi tidak membuktikan file berhasil dijalankan; status penyajian/MIME module masih perlu diperiksa bila tombol tetap tersembunyi setelah storage diperbaiki.
- Logout berhasil kembali ke halaman Auth. Tidak melakukan edit, upload, hapus atau perubahan akun. Akses preview/download yang gagal pada pemeriksaan storage tidak membuktikan lampiran hilang; proses berhenti sebelum berkas dibuka.

Kesimpulan: autentikasi dan akses metadata arsip bekerja, penyimpanan lampiran production belum lolos guard aplikasi. Penyebab pastinya belum dapat ditentukan dari UI: periksa realpath folder, environment DIGDOCS_STORAGE_DIR, file .htaccess, kode Digdocs_storage terbaru, permission direktori 0700 pada Linux serta owner proses PHP. Jangan mengubah grant/database untuk memperbaiki error storage. Kode/konfigurasi server production tidak diubah pada pengujian ini.

## Uji ulang setelah perubahan permission dan konfigurasi

Pengguna mengirim bukti permission upload/digdoc dan upload = 0700 serta menyatakan konfigurasi sudah diperbarui. Login HRD2, daftar arsip dan detail ID 29 tetap berhasil. Klik download kini menghasilkan ERR_BLOCKED_BY_CLIENT pada Chrome; percobaan menggunakan event download melaporkan download dibatalkan. Navigasi ke endpoint preview yang diamati dari data-src halaman juga ditolak dengan net::ERR_BLOCKED_BY_CLIENT. Tombol Pratinjau masih hidden dalam DOM; log console yang tersedia kosong. Tidak mematikan ekstensi/proteksi browser atau mencoba bypass pemblokiran.

Hasil ini berbeda dari halaman error penyimpanan pada uji sebelumnya, tetapi tidak membuktikan storage sudah benar atau isi lampiran berhasil diterima: respons lampiran tidak dapat diverifikasi karena pemblokiran client. Diperlukan pengujian browser pengguna/profile tanpa pemblokiran yang dikonfigurasi pengguna, serta pemeriksaan Network untuk mengetahui apakah endpoint mengembalikan PDF atau error. Logout berhasil. Tidak ada dokumen, akun, permission ataupun konfigurasi production yang diubah oleh agent.
