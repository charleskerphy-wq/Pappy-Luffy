-- Optional Supabase/PostgreSQL schema for future editable notices and guide content.
create table if not exists public.class_notices (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  body text not null,
  category text not null default 'general',
  published boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.guide_updates (
  id uuid primary key default gen_random_uuid(),
  section_slug text not null,
  title text not null,
  content text not null,
  updated_at timestamptz not null default now()
);

alter table public.class_notices enable row level security;
alter table public.guide_updates enable row level security;

-- Public visitors can read published notices and guide updates.
create policy "Anyone can read published notices" on public.class_notices
  for select using (published = true);
create policy "Anyone can read guide updates" on public.guide_updates
  for select using (true);

-- No public write policies are created. Add authenticated admin policies only
-- after an authorised class-admin workflow and identity verification exist.
