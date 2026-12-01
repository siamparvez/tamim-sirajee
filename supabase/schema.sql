-- Tamim Sirajee article CMS
create extension if not exists pgcrypto;

create table if not exists public.articles (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title text not null,
  category text not null default 'প্রবন্ধ' check (category in ('প্রবন্ধ','গল্প','কবিতা')),
  author text not null default 'তামিম শিরাজী',
  published_at date not null default current_date,
  excerpt text not null default '',
  cover_url text not null default '',
  content text not null default '',
  published boolean not null default false,
  featured boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.articles enable row level security;

drop policy if exists "Public can read published articles" on public.articles;
create policy "Public can read published articles"
on public.articles for select
using (published = true);

drop policy if exists "Authenticated editors can manage articles" on public.articles;
create policy "Authenticated editors can manage articles"
on public.articles for all
to authenticated
using (true)
with check (true);

insert into storage.buckets (id, name, public)
values ('article-covers', 'article-covers', true)
on conflict (id) do update set public = true;

drop policy if exists "Public can view article covers" on storage.objects;
create policy "Public can view article covers"
on storage.objects for select
using (bucket_id = 'article-covers');

drop policy if exists "Editors can upload article covers" on storage.objects;
create policy "Editors can upload article covers"
on storage.objects for insert
to authenticated
with check (bucket_id = 'article-covers');

drop policy if exists "Editors can update article covers" on storage.objects;
create policy "Editors can update article covers"
on storage.objects for update
to authenticated
using (bucket_id = 'article-covers')
with check (bucket_id = 'article-covers');

drop policy if exists "Editors can delete article covers" on storage.objects;
create policy "Editors can delete article covers"
on storage.objects for delete
to authenticated
using (bucket_id = 'article-covers');
