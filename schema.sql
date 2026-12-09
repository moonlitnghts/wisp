-- Run this once in Supabase: SQL Editor > New query > paste > Run.

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text not null check (char_length(username) between 2 and 40),
  bio text not null default '' check (char_length(bio) <= 280),
  created_at timestamptz not null default now()
);
create unique index profiles_username_lower on public.profiles (lower(username));

create table public.poems (
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references public.profiles(id) on delete cascade,
  title text not null default 'Untitled' check (char_length(title) <= 80),
  body text not null check (char_length(body) between 1 and 4000),
  prompt text not null default '' check (char_length(prompt) <= 300),
  created_at timestamptz not null default now()
);
create index poems_created_idx on public.poems (created_at desc);
create index poems_author_idx on public.poems (author_id);

alter table public.profiles enable row level security;
alter table public.poems enable row level security;

-- Anyone can read. Only the signed-in owner can write their own rows.
create policy "profiles are public" on public.profiles for select using (true);
create policy "insert own profile" on public.profiles for insert with check (auth.uid() = id);
create policy "update own profile" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);

create policy "poems are public" on public.poems for select using (true);
create policy "insert own poems" on public.poems for insert with check (auth.uid() = author_id);
create policy "update own poems" on public.poems for update using (auth.uid() = author_id) with check (auth.uid() = author_id);
create policy "delete own poems" on public.poems for delete using (auth.uid() = author_id);

-- ---------------------------------------------------------------
-- Following. If you already ran the section above, run only this part.
-- ---------------------------------------------------------------
create table public.follows (
  follower_id uuid not null references public.profiles(id) on delete cascade,
  following_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (follower_id, following_id),
  check (follower_id <> following_id)
);
create index follows_following_idx on public.follows (following_id);

alter table public.follows enable row level security;

create policy "follows are public" on public.follows for select using (true);
create policy "follow as yourself" on public.follows for insert with check (auth.uid() = follower_id);
create policy "unfollow as yourself" on public.follows for delete using (auth.uid() = follower_id);
