-- JB Keeper League 1 draft tracker.
-- League data reuses the league_data table from JBKL2 (row id 'jbkl1'), so nothing new is needed for it.
-- Run this once in Supabase > SQL Editor to add JBKL1's own trade request table.
create table if not exists public.trade_requests_jbkl1 (
  id bigint generated always as identity primary key,
  year text not null,
  data jsonb not null,
  created_at timestamptz default now()
);
alter table public.trade_requests_jbkl1 enable row level security;
create policy "anyone can read jbkl1 trade requests" on public.trade_requests_jbkl1
  for select using (true);
create policy "anyone can propose a jbkl1 trade" on public.trade_requests_jbkl1
  for insert to anon, authenticated with check (year in ('2027','2028') and pg_column_size(data) < 4000);
create policy "commissioner can remove jbkl1 trade requests" on public.trade_requests_jbkl1
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'mwebber@drsctracker.com');
grant select, insert on public.trade_requests_jbkl1 to anon;
grant select, insert, delete on public.trade_requests_jbkl1 to authenticated;
