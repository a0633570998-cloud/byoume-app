-- Byoume initial database schema. Review and deploy only after configuring RLS.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text unique,
  display_name text not null default 'Byoume User',
  bio text default '',
  avatar_url text,
  is_creator_verified boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references public.profiles(id) on delete cascade,
  body text not null default '',
  media_urls text[] not null default '{}',
  post_type text not null default 'normal',
  visibility text not null default 'public',
  created_at timestamptz not null default now(),
  constraint posts_type_check check (post_type in ('normal','review','poll','creator_message')),
  constraint posts_visibility_check check (visibility in ('public','followers','private'))
);

create table if not exists public.comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  author_id uuid not null references public.profiles(id) on delete cascade,
  body text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.post_likes (
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);

create table if not exists public.follows (
  follower_id uuid not null references public.profiles(id) on delete cascade,
  followed_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (follower_id, followed_id),
  constraint no_self_follow check (follower_id <> followed_id)
);

create table if not exists public.works (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  work_type text not null,
  creators text[] not null default '{}',
  studios text[] not null default '{}',
  release_year int,
  genres text[] not null default '{}',
  official_links jsonb not null default '[]',
  created_at timestamptz not null default now()
);

create table if not exists public.encouragement_messages (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid references public.profiles(id) on delete set null,
  creator_id uuid not null references public.profiles(id) on delete cascade,
  work_id uuid references public.works(id) on delete set null,
  message text not null,
  is_anonymous boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.boards (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.profiles(id) on delete cascade,
  title text not null,
  is_private boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.game_results (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  game_code text not null,
  score int not null default 0,
  metadata jsonb not null default '{}',
  created_at timestamptz not null default now()
);

create table if not exists public.reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid not null references public.profiles(id) on delete cascade,
  target_type text not null,
  target_id uuid not null,
  reason text not null,
  status text not null default 'pending',
  created_at timestamptz not null default now()
);

-- IMPORTANT:
-- Enable RLS on every user-data table before production.
-- Add policies for ownership, public visibility, moderation, and creator access.
-- Do not ship with service_role keys in the Android app.
