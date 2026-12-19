# Papan Aspirasi OSIS — SMKN 1 PUGAAN
Website GitHub Pages dengan database Supabase.

## Setup wajib sebelum digunakan
1. Buat project di https://supabase.com/dashboard.
2. Buka SQL Editor dan jalankan seluruh isi `supabase-schema.sql`.
3. Di Authentication > Providers, pastikan Email aktif. Matikan public sign-ups.
4. Buat akun pengurus di Authentication > Users dengan email internal `osissmakanega@osis.local`. Masukkan password awal secara privat di dashboard Supabase; jangan simpan password di GitHub.
5. Salin Project URL dan anon/public key dari Project Settings > API.
6. Edit `app.js`: ganti `ISI_SUPABASE_PROJECT_URL` dan `ISI_SUPABASE_ANON_PUBLIC_KEY`. Jangan pernah memasukkan service_role key ke file website.
7. Di repository Settings > Pages, pilih Deploy from a branch, branch main dan folder /(root), lalu Save.

Website: https://zxynnnvk.github.io/osis.smakanega/

Username login: `OSISSMAKANEGA` (login dipetakan ke email internal huruf kecil di atas). Setelah login, pengurus dapat mengganti password dari panel website.

## Keamanan
- Jangan unggah password atau service_role key ke GitHub.
- Buat akun pengurus secara manual; jangan aktifkan pendaftaran umum.
- Kebijakan Row Level Security ada di `supabase-schema.sql`.
- Nama dan kelas terlihat di papan publik sesuai rancangan. Hindari mengirim data pribadi sensitif.