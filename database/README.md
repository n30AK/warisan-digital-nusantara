# Neon PostgreSQL — persiapan integrasi

Target dari pemilik: project `twilight-math-17715458`, branch `br-wild-river-bieh0a85`.
Tautan console bukan connection string; akses database belum diuji.

1. Buka project/branch yang dipilih di Neon, lalu **SQL Editor**.
2. Pastikan database/branch benar. Jalankan `001_initial.sql`. Ini menambah schema `wdn`, tidak menghapus tabel.
3. Di **Connect**, pilih connection string PostgreSQL (pooled untuk aplikasi bila tersedia), dengan `sslmode=require` atau lebih ketat.
4. Simpan URL sebagai secret `DATABASE_URL` di environment backend, BUKAN GitHub Pages, file HTML, repository, atau chat.
5. Instal `psycopg[binary]` di backend dan jalankan `python database/check_connection.py`.

## Batas kesiapan

Ini fondasi schema dan pemeriksa koneksi, **bukan migrasi backend yang sudah aktif**.
Aplikasi masih menggunakan file lokal. Setelah akses aman tersedia, integrasi baca/tulis,
migrasi data lama, pemulihan gambar, dan uji restart harus diselesaikan dan diuji.
Foto tidak disimpan otomatis di Neon oleh skrip ini: gunakan object storage atau IPFS ter-pin.
Private key penandatangan juga memerlukan secret storage dan backup tersendiri.
Persetujuan publikasi dan pelatihan AI terpisah; default keduanya false.
