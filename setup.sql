create table public.admins(user_id uuid primary key references auth.users on delete cascade);
alter table public.admins enable row level security;

create function public.is_admin() returns boolean language sql security definer set search_path=public
as $$ select exists(select 1 from admins where user_id=auth.uid()) $$;

create table public.products(
  id bigint generated always as identity primary key,
  title text not null, price text not null, description text, condition text,
  image_path text, sold boolean not null default false,
  created_at timestamptz not null default now());

create table public.messages(
  id bigint generated always as identity primary key,
  thread uuid not null, name text check(char_length(name)<=60),
  body text not null check(char_length(body) between 1 and 1000),
  from_owner boolean not null default false,
  created_at timestamptz not null default now());

alter table public.products enable row level security;
alter table public.messages enable row level security;

grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;
grant select, insert, delete on public.messages to authenticated;

create policy "read products" on public.products for select using (true);
create policy "owner products" on public.products for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

create policy "read own chat" on public.messages for select to authenticated
  using (thread=auth.uid() or public.is_admin());
create policy "write" on public.messages for insert to authenticated
  with check ((thread=auth.uid() and not from_owner) or (public.is_admin() and from_owner));
create policy "owner delete" on public.messages for delete to authenticated using (public.is_admin());

insert into storage.buckets(id,name,public) values('photos','photos',true);
create policy "owner photos" on storage.objects for all to authenticated
  using (bucket_id='photos' and public.is_admin())
  with check (bucket_id='photos' and public.is_admin());
