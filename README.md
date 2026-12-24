# MyWork

Workspace harian dengan login. Halamannya di GitHub Pages, datanya di Supabase.

## Setup
1. Di Supabase, buka SQL Editor lalu jalankan `supabase/setup.sql`.
2. Di Authentication > Users, buat satu akun dengan email `username@mywork.local` (contoh: `aida@mywork.local`). Lalu matikan pendaftaran akun baru di pengaturan Authentication.
3. Alamat project dan publishable key sudah terisi di `index.html` (`var CLOUD=`). Jangan pernah memakai secret key.
4. Di GitHub, buka Settings > Pages, pilih branch `main` dan folder `/ (root)`.

Data pribadi tidak disimpan di repository ini. Setiap akun hanya bisa membuka datanya sendiri.
