-- Bookcase initial schema. Add and test ownership-scoped RLS policies before production use.
create extension if not exists pgcrypto;
create table public.parent_accounts (id uuid primary key references auth.users(id) on delete cascade, display_name text, created_at timestamptz not null default now());
create table public.child_profiles (id uuid primary key default gen_random_uuid(), parent_id uuid not null references public.parent_accounts(id) on delete cascade, nickname text not null, age_band text not null default '6-8', created_at timestamptz not null default now());
create table public.books (id uuid primary key default gen_random_uuid(), slug text unique not null, title_en text not null, title_zh text not null, category text not null, level text not null check(level in ('启蒙','入门')), published boolean not null default false, created_at timestamptz not null default now());
create table public.book_pages (id uuid primary key default gen_random_uuid(), book_id uuid not null references public.books(id) on delete cascade, page_number smallint not null check(page_number>0), image_url text, english_text text not null, chinese_text text not null, audio_url text, unique(book_id,page_number));
create table public.child_book_progress (child_id uuid not null references public.child_profiles(id) on delete cascade, book_id uuid not null references public.books(id) on delete cascade, current_page smallint not null default 1, completed boolean not null default false, last_read_at timestamptz not null default now(), primary key(child_id,book_id));
alter table public.parent_accounts enable row level security;
alter table public.child_profiles enable row level security;
alter table public.books enable row level security;
alter table public.book_pages enable row level security;
alter table public.child_book_progress enable row level security;
create policy "published books are readable" on public.books for select using(published=true);
create policy "published pages are readable" on public.book_pages for select using(exists(select 1 from public.books b where b.id=book_id and b.published=true));
-- Do not expose child profile/progress data until guardian ownership policies are implemented and tested.
