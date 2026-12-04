# Audit dependensi dengan schema production eksplisit

Gunakan database/cleanup-old-pos-20261203/00_audit_production_explicit.sql melalui tab SQL atau Import phpMyAdmin. Semua pencarian tabel sumber/tujuan mengacu literal ke u676129830_karismaerp; hasil tidak bergantung pada DATABASE() yang bisa berubah menjadi information_schema pada navigasi phpMyAdmin. SELECT DATABASE() pertama hanya untuk informasi konteks koneksi, bukan filter audit.

File hanya SELECT pada metadata, tanpa USE, procedure, temporary table, DDL atau perubahan data. Tiga tabel tb_user/tb_users/tb_karyawan bukan kandidat dan tidak dibaca datanya. FK/view/trigger yang bergantung pada kandidat dapat menampilkan nama tabel/modul lain sebagai bukti dependensi; itu bukan operasi perubahan pada objek tersebut.

## Hasil yang perlu diperiksa

1. SCHEMA_VISIBILITY harus SCHEMA_VISIBLE. Jika tidak, audit belum sah.
2. Daftar 23 kandidat menampilkan keberadaan tabel lama dan pengganti, tipe/engine serta estimasi jumlah baris. Perkiraan TABLE_ROWS tidak membuktikan kesamaan data.
3. FK masuk mencakup seluruh schema yang terlihat yang merujuk tabel production kandidat; FK keluar menunjukkan dependensi dari tabel kandidat.
4. Referensi view, trigger, routine dan event dicari pada schema yang dapat dilihat akun audit. Cocok nama lintas-schema dilabeli perlu review karena tabel bernama sama pada schema lain bisa menghasilkan temuan yang tidak terkait production target. Pencarian memakai batas identifier agar tb_tamu tidak dianggap sama dengan tb_tamu_lby.
5. Routine milik paket cleanup diberi label CLEANUP_PACKAGE_REFERENCE agar dapat dibedakan dari konsumen aplikasi; tidak disembunyikan dari hasil.
6. Definisi objek yang terlihat tetapi NULL/kosong ditampilkan sebagai gap audit. Objek yang sepenuhnya disembunyikan privilege tidak dapat dideteksi query ini; DBA dengan visibilitas seluruh schema tetap diperlukan.
7. Hasil akhir selalu NOT_APPROVED_FOR_DROP. Tidak ada pembukaan allowlist otomatis berdasarkan hasil kosong.

## Statistik runtime opsional

File 00b_runtime_usage_optional.sql memeriksa I/O tabel, digest SQL dan metadata lock dari performance_schema dengan filter schema production eksplisit. Jalankan hanya bila tabel-tabel tersebut tersedia dan akun memiliki SELECT. Jika salah satu tidak tersedia pada versi/hosting tersebut, jalankan hanya query yang didukung; jangan memberi kesimpulan tabel tidak dipakai berdasarkan error/hasil kosong. Paket ini tidak mengaktifkan instrumentation atau logging.

COUNT_READ/COUNT_WRITE atau COUNT_STAR yang positif membuktikan ada aktivitas pada jendela pengamatan, termasuk aktivitas audit/backup sendiri. Digest harus ditinjau untuk membedakan konsumen bisnis dari pemeriksaan manual. Nilai nol/NULL, tidak adanya lock, atau tidak adanya digest bukan bukti tidak digunakan: instrumentation bisa mati, direstart/reset, kapasitas digest terbatas, atau pekerjaan periodik belum berjalan. Statistik juga tidak selalu menangkap dependensi query dinamis atau SQL yang berjalan dengan default schema berbeda.

Audit database tidak memetakan aplikasi PHP/cron secara lengkap. Gabungkan hasil ini dengan dependency-audit.csv dan audit kode yang benar-benar terdeploy, jobs/background worker, integrasi serta observasi DBA selama siklus bisnis yang memadai. Seluruh 23 kandidat saat ini masih diblokir oleh referensi kode yang ditemukan; file DROP tetap dinonaktifkan.

Tidak ada query audit ini yang dijalankan pada lokal atau production saat pembuatan file. Pemeriksaan kali ini statis terhadap schema literal, kandidat, dan larangan mutasi.
