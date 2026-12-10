-- Replace placeholder with the teacher's UID from Authentication > Users.
begin;
create table public.class_admins(user_id uuid primary key references auth.users(id) on delete cascade);
create table public.decks(id uuid primary key default gen_random_uuid(), name text not null, created_at timestamptz default now());
create table public.words(id uuid primary key default gen_random_uuid(), deck_id uuid not null references public.decks(id) on delete cascade, hanzi text not null, meaning text not null, pinyin text not null default '', created_at timestamptz default now(), unique(deck_id,hanzi));
alter table public.class_admins enable row level security;
alter table public.decks enable row level security;
alter table public.words enable row level security;
revoke all on public.class_admins, public.decks, public.words from anon,authenticated;
grant select on public.class_admins to authenticated;
grant select on public.decks,public.words to anon,authenticated;
grant insert,update,delete on public.decks,public.words to authenticated;
create policy "own membership" on public.class_admins for select to authenticated using (user_id=(select auth.uid()));
create policy "read decks" on public.decks for select to anon,authenticated using(true);
create policy "read words" on public.words for select to anon,authenticated using(true);
create policy "admin decks" on public.decks for all to authenticated using(exists(select 1 from public.class_admins where user_id=(select auth.uid()))) with check(exists(select 1 from public.class_admins where user_id=(select auth.uid())));
create policy "admin words" on public.words for all to authenticated using(exists(select 1 from public.class_admins where user_id=(select auth.uid()))) with check(exists(select 1 from public.class_admins where user_id=(select auth.uid())));
insert into public.class_admins values ('REPLACE_WITH_ADMIN_UID'::uuid);
commit;
