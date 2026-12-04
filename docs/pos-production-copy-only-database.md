# Migrasi lengkap POS tanpa mengubah tabel/data production existing

## Paket terbaru

Gunakan **database/pos-production-copy-only-20261203/production-pos-copy-only.sql** untuk database u676129830_karismaerp. File ini menggantikan pilihan migrasi rename dan bootstrap arsip sebelumnya untuk kebutuhan instalasi POS lengkap yang tetap menjaga tabel ERP lama.

Tidak menjalankan ALTER/RENAME/UPDATE/DELETE/INSERT terhadap tabel production existing. tb_user hanya dibaca dan disalin ke tabel akun POS baru hrdga_users. tb_users dan tb_karyawan tidak digunakan sebagai sumber dan tidak diubah. Seluruh tb_* operasional tetap ada dengan data semula. Tabel operasional POS baru diisi dari tabel production pada saat import, bukan dari data pengembangan lokal.

Scope adalah modul aktif POS: akun, Logistik/truk/driver/helper/delivery/tracking/distribusi, tamu, karyawan keluar-masuk, issue, service/general checkup/checklist, ekspedisi, paket, Arsip Dokumen Digital dan dukungan audit/mapping SSO. Modul ERP lama Inventaris/KPI/Pelanggan/Request Design/Maintenance tidak diaktifkan oleh paket ini.

## Yang dibuat

- 23 tabel operasional hrdga_* dengan struktur POS, berisi salinan tabel tb_* production. Mapping ada di table-mapping.csv. Tabel baru memakai struktur/collation POS sehingga join Logistik kompatibel.
- hrdga_users berisi salinan tb_user (ID dan password hash dipertahankan); view hrdga_user mengarah ke salinan tersebut. Pemeliharaan akun POS setelah cutover mengubah salinan, bukan akun ERP sumber.
- hrdga_driver_pending dibuat kosong karena sumber tidak tersedia pada snapshot acuan.
- Empat tabel hrdga_docsdig_* dibuat; tabel dokumen/audit/read kosong. Grant arsip disiapkan pada tabel baru untuk admin/HRD2/GA1 existing yang username-nya unik/exact dan password tidak kosong. Tidak membuat akun baru atau mengganti password/role sumber.
- hrdga_sso_identity dan hrdga_login_log dibuat kosong dan terpisah dari identitas/audit Portal lama. Format struktur diambil dari schema sumber lokal, bukan datanya.

Total maksimum 31 tabel baru dan satu view. Account ID pada data ekspedisi tetap sesuai salinan tb_user. Foreign key arsip menunjuk tabel fisik hrdga_users.

## Pemeriksaan sebelum perubahan

Seluruh nama tabel/view tujuan harus belum ada. Jika satu pun sudah tersedia, skrip berhenti **sebelum CREATE pertama** agar tidak menimpa data. Jangan menghapus hrdga_* existing untuk memaksakan import. Jika sebelumnya telah mengaktifkan arsip/prefix, gunakan rekonsiliasi schema/data existing tersendiri; paket ini adalah instalasi namespace POS baru.

Sumber tb_user dan 23 tabel operasional wajib tersedia sebagai InnoDB. Kolom wajib/primary key sumber diperiksa. Data disalin melalui daftar kolom yang sama; kolom POS baru yang opsional/defaulted memakai default schema POS. Mode SQL strict diberlakukan selama import agar konversi data yang tidak valid gagal, bukan diam-diam dipotong. Jika struktur production berbeda, guard atau proses copy dapat berhenti dan perlu mapping yang ditinjau DBA.

## Langkah phpMyAdmin

1. Export penuh u676129830_karismaerp ke SQL sebagai backup. Simpan backup privat di luar public_html. Hentikan penulisan seluruh sumber akun/operasional selama import dan verifikasi, agar salinan dapat diperiksa konsisten.
2. Pilih database u676129830_karismaerp di phpMyAdmin. Pastikan tidak ada tabel/view tujuan hrdga_* dari paket ini. File menggunakan DELIMITER/procedure dan membutuhkan hak routine/execute/create/create view/references/select/insert; bila hosting membatasi, minta DBA menjalankan file utuh tanpa membuang guard.
3. Import production-pos-copy-only.sql, format SQL, Go. Jangan memakai file rename lama atau digdocs-production-install.sql sebagai tambahan.
4. Jika sukses, jalankan verify.sql. Jumlah baris 23 pasangan sumber/tujuan harus sama sebelum aplikasi menulis data baru; account_mismatches harus 0. Periksa grant arsip yang ditampilkan. Password/role akun hasil salin mengikuti production, tidak mengikuti akun uji lokal.
5. Atur koneksi aplikasi POS ke u676129830_karismaerp dengan dbprefix kosong. Schema lama tetap dipakai ERP lain. POS membaca/menulis hrdga_* saja; tidak ada sinkronisasi otomatis setelah copy. Hindari dua aplikasi menulis antrean operasional lama/baru tanpa keputusan cutover bisnis.
6. Siapkan upload/digdoc beserta .htaccess pelindung, konfigurasi SSO/callback dan grant arsip sesuai panduan masing-masing. Tabel arsip baru kosong; berkas fisik lama tanpa metadata belum akan muncul. Restore arsip membutuhkan mapping metadata/lampiran tersendiri, tidak disertakan dalam paket copy source operasional ini.
7. UAT login, role, Logistik, tamu, paket, ekspedisi, checkup/checklist, ekspor serta arsip sebelum membuka penulisan production.

DDL melakukan implicit commit. DML penyalinan memakai transaksi consistent snapshot; kegagalan akan membatalkan copy yang belum commit tetapi tabel baru yang sudah dibuat tetap ada. Jangan mengulang import buta pada kegagalan parsial. Tidak ada force-drop atau pembersihan otomatis terhadap objek existing.

## Rollback

rollback.sql hanya untuk instalasi paket ini yang selesai penuh dan tidak memiliki benturan nama. Hentikan akses POS dan backup keadaan terbaru. Skrip menghapus view kompatibilitas lalu mengarsipkan 31 tabel POS menjadi rb_pos_20261203_* melalui rename; seluruh data baru dipertahankan, tabel ERP sumber tidak disentuh. Paket rollback memerlukan hak ALTER/DROP untuk objek baru tersebut. Jangan menjalankan rollback pada tabel hrdga_* yang dibuat/dipakai instalasi lain.

Rollback tidak memindahkan transaksi POS baru kembali ke tabel tb_*; rekonsiliasi transaksi setelah cutover harus direncanakan sebelum kembali ke ERP lama. Kegagalan parsial ditangani berdasarkan tahap terakhir; jangan restore seluruh production secara buta karena transaksi modul lain bisa ikut hilang.

## Status validasi

Paket dibuat dari metadata lokal yang dibaca read-only; tidak ada data lokal yang ditanamkan dalam SQL. Generator tidak menjalankan SQL hasil. Pemeriksaan statis meninjau tujuan database, source/target mapping, kolom wajib dan larangan operasi tulis pada tabel existing. Paket lengkap copy-only belum dieksekusi pada lokal maupun production; uji migrasi rename dan uji aplikasi terdahulu bukan bukti eksekusi paket copy-only ini.
