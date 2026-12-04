# Audit kode sebelum penghapusan tabel POS lama

Paket manual terkonfirmasi tersedia di 04_drop_confirmed_after_verified_backup.sql, dibuat oleh generate-confirmed-drop.php tanpa koneksi database. Allowlist di-hardcode tepat 23 sumber dan tiga tabel protected ditolak generator. Backup diverifikasi ulang pada saat import, kemudian hanya nama sumber yang dihapus. File 02_drop_guarded.sql tetap mempertahankan blokir kode awal. Detail backup aktual, hasil percobaan browser dan eksekusi manual ada di docs/cleanup-confirmed-manual-database.md.

Audit schema eksplisit terbaru dibuat oleh generate-explicit-audit.php: 00_audit_production_explicit.sql dan 00b_runtime_usage_optional.sql. Generator menggunakan mapping CSV yang sama dan tidak terhubung database. File baseline hanya SELECT, tidak lagi memakai DATABASE() sebagai filter schema. Panduan hasil, lintas-schema, privilege dan batas runtime ada di docs/cleanup-explicit-schema-audit-database.md. Blokir deletion dan perlindungan tiga tabel tidak diubah.

3 Desember 2026. Tidak mengubah kode aplikasi lain atau mengeksekusi SQL. Audit menggunakan rg pada PHP/JS/Python di C:/xampp/htdocs, dengan pengecualian vendor/system/third_party/node_modules/assets/docs/database/db/tests/uploads/upload dan Git. Hasil awal disimpan privat di C:/xampp/var/pos-security-cleanup-audit/code-references.jsonl serta code-references.csv. Nama tabel berasal dari 23 mapping COPY operasional, bukan seluruh nama tb_*.

CSV yang disertakan paket disaring lagi untuk menampilkan contoh model/controller proyek lain, dengan pengecualian nama file backup. Semua 23 kandidat masih memiliki referensi. Ini analisis statis string, bukan bukti route production dijalankan; deployment dan pemakaian runtime belum diverifikasi. Tidak boleh menyimpulkan seluruh referensi aman dihapus hanya karena berada di salinan proyek.

Generator database/cleanup-old-pos-20261203/generate.php membuat audit metadata, backup, DROP bersyarat dengan allowlist kosong dan restore missing-only. Generator menolak tiga nama terlindungi. Parameter code_reference_blocked=1 mempertahankan hasil audit sebagai penghalang deletion, bukan meminta persetujuan umum untuk menimpa temuan. Tidak ada perubahan role/session atau module UI.

Panduan DBA dan batas backup/rollback dipisahkan di docs/cleanup-old-pos-database.md. Paket ini belum dapat menyatakan satu pun kandidat bebas konsumen production.

Perbaikan retry: helper pembungkus procedure memakai whitelist tiga routine milik paket dan menambahkan DROP PROCEDURE IF EXISTS sebelum CREATE/di akhir file. Scratch cleanup_pos_plan dan cleanup_restore_plan dihapus hanya sebagai TEMPORARY TABLE pada entry, exit dan handler. Tidak mengubah nilai selected_for_drop=0/code_reference_blocked=1 atau prosedur perbandingan/dependensi. File SQL diregenerasi dan diperiksa statis; tidak dieksekusi pada database lokal/production.
