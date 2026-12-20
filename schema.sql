-- Run once in Supabase: SQL Editor > New query > paste > Run
create table if not exists public.app_state (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb  not null default '{}'::jsonb,
  receipts   jsonb,
  client_ts  bigint not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

-- Each signed-in user can only touch their own row.
create policy "own row select" on public.app_state for select to authenticated using (auth.uid() = user_id);
create policy "own row insert" on public.app_state for insert to authenticated with check (auth.uid() = user_id);
create policy "own row update" on public.app_state for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own row delete" on public.app_state for delete to authenticated using (auth.uid() = user_id);
