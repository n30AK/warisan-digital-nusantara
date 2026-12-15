# Warisan Digital Nusantara

Situs informasi Akvisio untuk dokumentasi karya budaya, analisis berbantuan AI,
dan sertifikat digital. **Bukan klaim afiliasi NVIDIA atau peluncuran blockchain.**

## Terbitkan tanpa terminal

1. Di repository `n30AK/warisan-digital-nusantara`, unggah file **index.html di dalam folder website/** ke root repository lewat **Add file → Upload files**. Simpan commit ke `main`.
2. Buka **Settings → Pages**. Pilih **Deploy from a branch → main → /(root)**, lalu Save.
3. Tunggu proses deployment sukses. URL yang diharapkan:
   https://n30ak.github.io/warisan-digital-nusantara/

Jalur di atas hanya perlu satu file HTML dan tidak memerlukan token di chat.

## Alternatif: Git + Actions

Push seluruh paket ini ke branch `main` repository tersebut. Pilih **Settings → Pages → GitHub Actions**.
Workflow `.github/workflows/pages.yml` menerbitkan hanya `website/`.
Jangan gunakan kedua metode sekaligus; pilih salah satu.

## Isi paket

- `website/index.html`: halaman mandiri, CSS/SVG tertanam, tanpa API key.
- `.github/workflows/pages.yml`: deployment GitHub Pages.
- `database/`: schema awal dan pemeriksa koneksi Neon, belum terhubung ke aplikasi.

Backend FastAPI dan secret tidak disertakan. GitHub Pages tidak menjalankan Python,
tidak menghubungkan PostgreSQL secara aman dari browser, dan bukan hosting backend.

## Keamanan

Jangan unggah `.env`, API key, private key wallet, key penandatangan VC, atau data karya privat.
Simpan DATABASE_URL hanya di secret/environment backend. Jangan kirim password melalui chat.
