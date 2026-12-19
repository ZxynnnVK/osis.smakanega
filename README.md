# Papan Aspirasi OSIS — SMKN 1 PUGAAN

Website papan kritik dan saran untuk OSISSMAKANEGA. Frontend di GitHub Pages, database di Supabase.

## Yang sudah disiapkan
- Project Supabase aktif di region Singapore.
- Tabel `public.aspirations` sudah dibuat dan diverifikasi.
- RLS aktif: siswa dapat mengirim dan melihat aspirasi yang masih menunggu; hanya akun dengan role admin yang dapat membaca arsip dan memberi tanggapan.
- `app.js` sudah terhubung ke Supabase menggunakan publishable key (aman untuk frontend publik).
- Workflow GitHub Actions untuk menerbitkan website sudah tersedia.

## Langkah terakhir yang perlu dilakukan pemilik akun

### 1. Buat akun pengurus
1. Buka Supabase Dashboard untuk project `osis-smakanega`.
2. Masuk ke **Authentication → Users → Add user**.
3. Buat user dengan email internal `osissmakanega@osis.local`, masukkan password yang baru dan tandai email sebagai confirmed jika diminta.
4. Jangan aktifkan public sign-ups.

### 2. Beri role admin
Setelah akun dibuat, buka **SQL Editor** lalu jalankan:

```sql
update auth.users
set raw_app_meta_data =
  coalesce(raw_app_meta_data, '{}'::jsonb) || '{"role":"admin"}'::jsonb
where email = 'osissmakanega@osis.local';
```

Keluar lalu login kembali agar token memuat role terbaru. Username di halaman login adalah `OSISSMAKANEGA`; password dibuat sendiri di dashboard Supabase dan dapat diubah dari panel pengurus.

### 3. Aktifkan GitHub Pages
1. Buka repository **Settings → Pages**.
2. Pada **Build and deployment → Source**, pilih **GitHub Actions**.
3. Simpan. Workflow akan menerbitkan website secara otomatis setelah Pages diaktifkan.

Website yang dituju: https://zxynnnvk.github.io/osis.smakanega/

## Keamanan
- Jangan memasukkan password, secret key, atau service_role key ke repository.
- Jangan aktifkan pendaftaran umum.
- Kebijakan Row Level Security ada di `supabase-schema.sql`.
- Nama dan kelas tampil di papan publik sesuai rancangan; jangan mengirim informasi pribadi yang sensitif.
