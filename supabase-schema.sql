create table if not exists public.aspirations (
  id bigint generated always as identity primary key,
  student_name text not null check (char_length(student_name) between 1 and 70),
  student_class text not null check (char_length(student_class) between 1 and 30),
  category text not null check (category in ('kritik','saran')),
  message text not null check (char_length(message) between 1 and 1000),
  status text not null default 'pending' check (status in ('pending','answered')),
  response text,
  created_at timestamptz not null default now(),
  answered_at timestamptz
);
alter table public.aspirations enable row level security;
grant select, insert on public.aspirations to anon;
grant select, insert, update on public.aspirations to authenticated;
drop policy if exists "public can submit" on public.aspirations;
create policy "public can submit" on public.aspirations for insert to anon, authenticated
with check (status = 'pending' and response is null and answered_at is null);
drop policy if exists "public can read pending" on public.aspirations;
create policy "public can read pending" on public.aspirations for select to anon
using (status = 'pending');
drop policy if exists "admins can read all" on public.aspirations;
create policy "admins can read all" on public.aspirations for select to authenticated
using ((select auth.jwt()->'app_metadata'->>'role') = 'admin');
drop policy if exists "admins can update" on public.aspirations;
create policy "admins can update" on public.aspirations for update to authenticated
using ((select auth.jwt()->'app_metadata'->>'role') = 'admin')
with check ((select auth.jwt()->'app_metadata'->>'role') = 'admin');
create index if not exists aspirations_status_category_created_idx
on public.aspirations (status, category, created_at desc);
