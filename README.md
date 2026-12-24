# MyWork

Workspace harian dengan login. Halamannya di GitHub Pages, datanya di Supabase.

## Setup
1. Di Supabase, buka SQL Editor lalu jalankan `supabase/setup.sql`.
2. Di Authentication > Users, buat satu akun. Lalu matikan pendaftaran akun baru di pengaturan Authentication.
3. Di `index.html`, cari `var CLOUD=` dan isi Project URL serta publishable key. Jangan pernah memakai secret key.
4. Di GitHub, buka Settings > Pages, pilih branch `main` dan folder `/ (root)`.

Data pribadi tidak disimpan di repository ini. Setiap akun hanya bisa membuka datanya sendiri.
