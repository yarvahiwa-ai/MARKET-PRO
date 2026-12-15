-- MARKET PRO: Supabase SQL
-- لە Supabase > SQL Editor ئەم کۆدە جێبەجێ بکە.
create table if not exists public.market_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.market_data enable row level security;
drop policy if exists "Users can read own market data" on public.market_data;
create policy "Users can read own market data"
on public.market_data for select to authenticated
using (auth.uid() = user_id);
drop policy if exists "Users can insert own market data" on public.market_data;
create policy "Users can insert own market data"
on public.market_data for insert to authenticated
with check (auth.uid() = user_id);
drop policy if exists "Users can update own market data" on public.market_data;
create policy "Users can update own market data"
on public.market_data for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
