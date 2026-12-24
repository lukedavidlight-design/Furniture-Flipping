-- Flip Ledger: database setup (tables + security rules, no data).
-- Run in the Supabase SQL Editor on a new project.

create table if not exists public.pieces (
  id         text primary key,
  user_id    uuid not null references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.supplies (
  id         text primary key,
  user_id    uuid not null references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

create index if not exists pieces_user_idx   on public.pieces (user_id);
create index if not exists supplies_user_idx on public.supplies (user_id);

-- Row Level Security: each user can only see and change their own rows.
alter table public.pieces   enable row level security;
alter table public.supplies enable row level security;

drop policy if exists "own pieces" on public.pieces;
create policy "own pieces" on public.pieces
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "own supplies" on public.supplies;
create policy "own supplies" on public.supplies
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
