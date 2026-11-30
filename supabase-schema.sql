-- Minnisbankinn: töflur, aðgangsreglur og myndageymsla
create table if not exists public.notes (
  id text not null,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  data jsonb not null,
  updated bigint not null default 0,
  primary key (user_id, id)
);
alter table public.notes enable row level security;
drop policy if exists "eigin_midar" on public.notes;
create policy "eigin_midar" on public.notes for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

create table if not exists public.vaults (
  id text not null,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  blob jsonb not null,
  updated bigint not null default 0,
  primary key (user_id, id)
);
alter table public.vaults enable row level security;
drop policy if exists "eigin_holf" on public.vaults;
create policy "eigin_holf" on public.vaults for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

revoke all on public.notes, public.vaults from anon;
grant select, insert, update, delete on public.notes, public.vaults to authenticated;

insert into storage.buckets (id, name, public) values ('myndir', 'myndir', false)
  on conflict (id) do nothing;
drop policy if exists "myndir_lesa" on storage.objects;
drop policy if exists "myndir_skrifa" on storage.objects;
drop policy if exists "myndir_uppfaera" on storage.objects;
drop policy if exists "myndir_eyda" on storage.objects;
create policy "myndir_lesa" on storage.objects for select to authenticated
  using (bucket_id = 'myndir' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "myndir_skrifa" on storage.objects for insert to authenticated
  with check (bucket_id = 'myndir' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "myndir_uppfaera" on storage.objects for update to authenticated
  using (bucket_id = 'myndir' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "myndir_eyda" on storage.objects for delete to authenticated
  using (bucket_id = 'myndir' and (storage.foldername(name))[1] = auth.uid()::text);
