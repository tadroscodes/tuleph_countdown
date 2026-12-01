-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run.
-- Replace the two emails below with yours and your girlfriend's (use the exact emails you sign in with, lowercase).

create table if not exists public.anniversaries (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) <= 80),
  date date not null,
  yearly boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.anniversaries enable row level security;

-- Only these two signed-in emails can read or change anything.
create policy "us two only"
on public.anniversaries
for all
to authenticated
using ( lower(auth.jwt() ->> 'email') in ('josephtadros22@gmail.com', 'nataliemansour95@gmail.com') )
with check ( lower(auth.jwt() ->> 'email') in ('josephtadros22@gmail.com', 'nataliemansour95@gmail.com') );

-- Turn on live updates so changes appear on both devices right away.
alter publication supabase_realtime add table public.anniversaries;
