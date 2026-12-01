-- DSP Movies schema. Run in Supabase SQL Editor.
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 email text, role text not null default 'user' check(role in ('user','admin')),
 created_at timestamptz not null default now()
);
create table if not exists public.media (
 id uuid primary key default gen_random_uuid(), title text not null,
 category text not null check(category in ('movie','series','anime','music')),
 description text not null default '', poster_url text, video_url text,
 release_year integer, is_published boolean not null default false,
 created_at timestamptz not null default now()
);
create table if not exists public.favorites (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 media_id uuid not null references public.media(id) on delete cascade,
 created_at timestamptz not null default now(), unique(user_id,media_id)
);
create index if not exists media_category_idx on public.media(category);
create index if not exists media_published_idx on public.media(is_published);
create index if not exists favorites_user_idx on public.favorites(user_id);

create or replace function public.handle_new_user()
returns trigger language plpgsql security invoker set search_path = ''
as $$
begin
 insert into public.profiles(id,email) values(new.id,new.email);
 return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();

alter table public.profiles enable row level security;
alter table public.media enable row level security;
alter table public.favorites enable row level security;

create policy "read own profile" on public.profiles for select to authenticated using((select auth.uid())=id);
create policy "update own profile fields" on public.profiles for update to authenticated using((select auth.uid())=id) with check((select auth.uid())=id);
create policy "read published media" on public.media for select to anon,authenticated using(is_published=true);
create policy "admins manage media" on public.media for all to authenticated
using(exists(select 1 from public.profiles p where p.id=(select auth.uid()) and p.role='admin'))
with check(exists(select 1 from public.profiles p where p.id=(select auth.uid()) and p.role='admin'));
create policy "read own favorites" on public.favorites for select to authenticated using((select auth.uid())=user_id);
create policy "insert own favorites" on public.favorites for insert to authenticated with check((select auth.uid())=user_id);
create policy "delete own favorites" on public.favorites for delete to authenticated using((select auth.uid())=user_id);

grant select on public.media to anon,authenticated;
grant select,insert,update,delete on public.media to authenticated;
grant select,insert,delete on public.favorites to authenticated;
grant select,update on public.profiles to authenticated;

-- Run manually as project owner after registering:
-- update public.profiles set role='admin' where email='YOUR_EMAIL@example.com';
