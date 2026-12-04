# Backup dan penempatan lampiran Arsip Dokumen Digital

## Konfigurasi terbaru sesuai permintaan pengguna

Storage aktif sekarang menggunakan `<folder-aplikasi>/upload/digdoc/`, bukan lokasi privat eksternal sebagai default. Pada lokal: C:/xampp/htdocs/pos-security/upload/digdoc. Sebanyak 185 berkas disalin dan SHA256 sumber/tujuan cocok. Satu lampiran yang sudah hilang pada sumber tetap belum tersedia; lihat backup-report.json. Sumber lama dan paket backup tidak dihapus.

Apache: wajib ikut deploy upload/digdoc/.htaccess yang menolak seluruh akses langsung (termasuk directory listing); endpoint PHP arsip tetap dapat membaca berkas melalui filesystem. Pengujian Apache lokal menghasilkan 403 untuk URL file dan folder. Jangan hapus file pelindung ini. Git mengecualikan lampiran biner namun tetap menyertakan .htaccess, sehingga berkas hash perlu ikut ditransfer secara terpisah.

Pada production, boleh membiarkan DIGDOCS_STORAGE_DIR tidak diisi agar default FCPATH/upload/digdoc digunakan. Jika perlu nilai eksplisit, gunakan path absolut folder aplikasi, misalnya `/home/ACCOUNT/domains/DOMAIN/public_html/upload/digdoc`. Ganti seluruh contoh path privat pada bagian konfigurasi di bawah dengan path ini jika mengikuti penempatan dalam aplikasi. Environment lama yang masih menunjuk folder eksternal harus dihapus atau disesuaikan agar tidak mengalahkan default baru. .env biasa tidak otomatis dibaca.

Nginx tidak membaca .htaccess. Sebelum deployment, administrator wajib memasang aturan penolakan yang sesuai prefix URL aplikasi, contoh untuk aplikasi di root domain:

```nginx
location ^~ /upload/digdoc/ { deny all; }
```

Jika aplikasi dipasang pada subpath, gunakan subpath tersebut dalam location. Reload konfigurasi dan buktikan URL folder maupun berkas menghasilkan 403 sebelum mengaktifkan arsip. Pengecekan keberadaan .htaccess oleh PHP tidak membuktikan konfigurasi server efektif; pengujian HTTP tetap wajib. Bagian panduan di bawah tentang lokasi di luar document root tetap berlaku hanya bila memilih storage eksternal melalui environment, bukan default terbaru.

## Isi paket dan pemeriksaan kelengkapan

Paket ZIP bersifat privat. files/ berisi nama storage asli tanpa ekstensi; jangan mengganti namanya. manifest.json mencatat ukuran dan SHA256 setiap berkas. backup-report.json menunjukkan jumlah dokumen, berkas hilang dan berkas yang tidak dirujuk database. metadata/ memuat snapshot empat tabel arsip, SQL data-only, dan peta ID akun tanpa password. Berkas .sha256 di samping ZIP dipakai untuk memeriksa integritas transfer.

Jika status INCOMPLETE_SOURCE_MISSING_FILES, backup tidak lengkap terhadap database. Periksa daftar missing_files dan pulihkan lampiran dari backup lain atau unggah ulang melalui akun yang berwenang; jangan membuat berkas kosong pengganti. Paket tetap berisi semua berkas yang tersedia. Jangan menyimpulkan semua dokumen sudah dapat diunduh sebelum daftar hilang terselesaikan.

## 1. Persiapan dan backup

Hentikan sementara penulisan arsip selama snapshot/cutover. Backup database dan folder lampiran sebagai satu pasangan. Sebelum restore, backup database/folder production yang sudah ada. Jangan menaruh ZIP, metadata, dump atau folder hasil ekstraksi di public_html/htdocs. Paket tidak dienkripsi; transfer melalui SFTP/SSH atau saluran privat.

Verifikasi SHA256 ZIP terhadap file .sha256. Windows: `Get-FileHash -Algorithm SHA256 -LiteralPath PATH_ZIP`. Linux: `sha256sum -c digdocs-backup.zip.sha256`.

## 2. Lokasi production

Contoh shared hosting: aplikasi berada di `/home/ACCOUNT/domains/DOMAIN/public_html`, lampiran ditempatkan di `/home/ACCOUNT/private/pos-security-digdocs`. Contoh VPS: `/srv/private/pos-security-digdocs`. Ganti ACCOUNT/DOMAIN dengan nilai server sesungguhnya. Path harus absolut, direktori sudah dibuat, dapat dibaca/ditulis PHP, dan setelah symlink diurai tetap di luar document root/proyek. Jangan membuat alias web/symlink publik ke folder ini.

Ekstrak ZIP ke direktori staging privat. Verifikasi seluruh files/<storage_name> dengan manifest sebelum menyalin isinya ke folder storage final. Folder final berisi berkas hash langsung, bukan subfolder files/. Jangan menimpa storage production yang sudah berisi data tanpa memeriksa benturan nama dan kesamaan checksum.

Linux: pemilik folder harus pengguna proses PHP-FPM/Apache yang sebenarnya. Gunakan mode 0700 untuk direktori dan 0600 untuk berkas. Contoh VPS (ganti PHP_USER/PHP_GROUP):

```sh
install -d -m 0700 -o PHP_USER -g PHP_GROUP /srv/private/pos-security-digdocs
# Salin berkas hash yang sudah diverifikasi dari staging, lalu atur owner dan mode 0600.
```

Windows: gunakan folder di luar htdocs dan batasi ACL NTFS ke akun Apache/PHP, SYSTEM serta Administrators; ZIP tidak mempertahankan ACL sumber. Jangan mengandalkan mode Unix untuk Windows.

## 3. Konfigurasi DIGDOCS_STORAGE_DIR

VPS dengan PHP-FPM: di pool aplikasi, administrator menambahkan konfigurasi berikut, kemudian reload PHP-FPM. Jangan ubah clear_env secara global hanya untuk variabel ini.

```ini
env[DIGDOCS_STORAGE_DIR] = /srv/private/pos-security-digdocs
```

Apache mod_php: pada VirtualHost/directory aplikasi yang benar:

```apache
SetEnv DIGDOCS_STORAGE_DIR "/home/ACCOUNT/private/pos-security-digdocs"
```

Pada shared hosting, gunakan pengaturan environment PHP di panel hosting jika tersedia. SetEnv di .htaccess hanya dapat dipakai bila mod_env dan AllowOverride hosting mendukung serta nilainya diteruskan ke PHP; verifikasi, jangan diasumsikan. Bila panel tidak menyediakan environment, minta hosting mengatur variabel pada pool PHP aplikasi. application/config/digdocs.php membaca getenv('DIGDOCS_STORAGE_DIR'); konfigurasi .env biasa tidak otomatis dibaca aplikasi ini.

Konfigurasi efektif harus tersedia pada proses PHP web, bukan hanya terminal SSH. Periksa melalui request aplikasi sebagai pengguna berwenang; jangan membuat phpinfo/debug endpoint publik. Restart/reload service bila konfigurasi server memerlukannya. Kode bawaan menolak storage di dalam document root.

## 4. Restore metadata dengan aman

SQL migrasi prefix membuat tabel arsip kosong; file backup ini membawa data arsip dari database sumber yang tercatat pada report. Source hrdga_users/tb_user mungkin memiliki ID/nama akun berbeda dari database development. Cocokkan metadata/account-id-map.json dengan akun production sebelum mengimpor grant user_id, actor_id dan reminder user_id. Pastikan ID dokumen juga tidak bertabrakan dengan arsip production yang sudah ada.

metadata/archive-data.sql adalah data-only tanpa USE/DROP/DELETE; pilih database production yang benar (`u676129830_karismaerp`) secara eksplisit. Impor hanya ke schema yang sesuai dan setelah mapping ID diverifikasi. Gunakan SQL migration yang foreign key-nya menuju tabel fisik hrdga_users; view kompatibilitas hrdga_user tetap diperlukan kode aplikasi. Jangan menonaktifkan foreign key untuk melewati mapping salah. SQL tidak otomatis membuat akun atau memberi akses ke pengguna baru.

Jika production sudah memiliki arsip, lakukan rencana merge/mapping ID tersendiri; jangan mengimpor data-only langsung ke tabel berisi data. Paket backup ini bukan instruksi untuk menimpa atau mengosongkan production.

## 5. Uji sebelum membuka akses

Masuk dengan akun yang memiliki grant arsip (HRD2/GA1/admin sesuai data sah). Uji daftar/detail, unduh beberapa lampiran dengan tipe berbeda, preview, unggah dokumen uji, penggantian lampiran, pengingat/perpanjangan dan hapus dokumen uji. Cocokkan checksum unduhan dengan manifest. Pastikan pengguna tanpa grant menerima 403. Verifikasi storage baru dapat ditulis oleh PHP web dan tidak dapat disajikan langsung lewat URL. Akun lama perlu login ulang bila identitasnya berubah.

PHP membutuhkan fileinfo/mbstring serta zip/dom untuk Office, dan konfigurasi upload/post_max_size yang memadai sesuai docs/digdocs.md. Paket hanya menyalin lampiran, tidak menjamin ekstensi PHP, grant database, TLS atau kemampuan preview production sudah siap.

## 6. Rollback dan penyimpanan backup

Jika validasi gagal, hentikan penulisan, kembalikan environment ke storage lama, reload PHP dan pulihkan metadata/storage lama sebagai pasangan. Perubahan setelah cutover harus direkonsiliasi dahulu; jangan memulihkan database lama sambil memakai folder baru yang tidak cocok. Pertahankan paket dan manifest secara privat sesuai kebijakan retensi organisasi.

## Pembuatan ulang lokal

Jalankan CLI `C:/xampp/php/php.exe database/backup-digdocs-files.php` dari proyek. Script membaca database yang dikonfigurasi dan storage dari DIGDOCS_STORAGE_DIR atau default lokal; output berada di C:/xampp/var/pos-security-backups. Script memeriksa hash ZIP dan perubahan metadata/berkas sumber sebelum melaporkan hasil. Jangan memakai hasil proses gagal sebagai backup final.
