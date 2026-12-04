# Akun Logistik POS Security

3 Desember 2026. Tidak ada perubahan schema maupun data pada pekerjaan penerapan folder POS ini.

POS Security dan POS Security HRD saat ini sama-sama memakai database lokal kiucoid_hrdga, tabel hrdga_user. Akun Yunika ID 63 dan Alif ID 157 sudah tersedia sebagai LOGISTIK level 1 dari pekerjaan sebelumnya, sehingga tidak dibuat duplikat atau direset passwordnya.

Konfigurasi koneksi dan kode model tidak diubah. Uji login Alif memakai password yang diminta sebelumnya. Password disimpan dalam bentuk hash; dokumentasi tidak mencantumkan password plaintext. Tidak ada perubahan grant arsip, penerima berkas, riwayat ekspedisi atau transaksi bisnis.

Penambahan menu Penerimaan Paket untuk kedua akun hanya mengubah sidebar. Tidak ada perubahan schema/data, role akun atau cakupan penerima pada hrdga_terima_paket.

Pembaruan pembatasan konfirmasi: query pada hrdga_terima_paket kini memakai antrean Logistik bersama bagi Yunika/Alif, dengan label LOGISTIK, LOGISTIC, ALIF, ALIF KURNIAWAN dan YUNIKA. Pemeriksaan agregat read-only menemukan satu paket berlabel ALIF KURNIAWAN saat pengujian. Schema, role akun dan data paket tetap tidak berubah; perubahan hanya kebijakan controller dan filter model. Tidak ada migrasi database yang diperlukan.
