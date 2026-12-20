-- JBKL1: give the "jb" login commissioner rights on JBKL1 only (not JBKL2 or the planner).
-- Run once in Supabase > SQL Editor, after creating the user jb@drsctracker.com.
create policy "jb can save jbkl1 league data" on public.league_data
  for all to authenticated
  using (id = 'jbkl1' and (auth.jwt() ->> 'email') = 'jb@drsctracker.com')
  with check (id = 'jbkl1' and (auth.jwt() ->> 'email') = 'jb@drsctracker.com');
create policy "jb can remove jbkl1 trade requests" on public.trade_requests_jbkl1
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'jb@drsctracker.com');
