-- Setup database MyWork. Jalankan sekali di Supabase: SQL Editor > New query > Run.
-- Aman dijalankan ulang: tidak ada data yang dihapus.

create table if not exists public.mywork_data (
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  key        text        not null check (length(key) <= 64),
  value      text        not null,
  version    bigint      not null default 1,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

-- Setiap akun hanya bisa membaca dan mengubah datanya sendiri
alter table public.mywork_data enable row level security;
revoke all on public.mywork_data from anon;
grant select, insert, update, delete on public.mywork_data to authenticated;

drop policy if exists "mywork own data" on public.mywork_data;
create policy "mywork own data" on public.mywork_data
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

-- Tempat file (gambar, PDF, Excel). Privat, maksimal 50 MB per file.
insert into storage.buckets (id, name, public, file_size_limit)
values ('mywork-files', 'mywork-files', false, 52428800)
on conflict (id) do nothing;

drop policy if exists "mywork own files" on storage.objects;
create policy "mywork own files" on storage.objects
  for all to authenticated
  using (bucket_id = 'mywork-files' and (storage.foldername(name))[1] = (select auth.uid())::text)
  with check (bucket_id = 'mywork-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
