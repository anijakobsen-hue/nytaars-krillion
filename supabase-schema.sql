-- Nytårs-Krillion 2026 – Supabase schema
-- Kør hele scriptet i Supabase: SQL Editor -> New query -> Run.
create extension if not exists pgcrypto;

create table if not exists public.games (
  id uuid primary key default gen_random_uuid(),
  room_code text not null unique,
  host_pin text not null,
  status text not null default 'lobby' check (status in ('lobby','question','revealed','finished')),
  current_q integer not null default -1,
  questions jsonb not null default '[]'::jsonb,
  ends_at timestamptz,
  created_at timestamptz not null default now()
);
create table if not exists public.players (
  id uuid primary key default gen_random_uuid(),
  game_id uuid not null references public.games(id) on delete cascade,
  name text not null,
  score integer not null default 0,
  created_at timestamptz not null default now(),
  unique(game_id,name)
);
create table if not exists public.answers (
  id uuid primary key default gen_random_uuid(),
  game_id uuid not null references public.games(id) on delete cascade,
  player_id uuid not null references public.players(id) on delete cascade,
  question_index integer not null,
  answer text not null,
  created_at timestamptz not null default now(),
  unique(player_id,question_index)
);

alter table public.games enable row level security;
alter table public.players enable row level security;
alter table public.answers enable row level security;

-- Enkel opsætning til et privat selskabsspil uden personfølsomme oplysninger.
-- Adgang begrænses praktisk via tilfældig spilkode; policies er åbne for anon.
drop policy if exists "public games read" on public.games;
create policy "public games read" on public.games for select to anon, authenticated using (true);
drop policy if exists "public games create" on public.games;
create policy "public games create" on public.games for insert to anon, authenticated with check (true);
drop policy if exists "public games update" on public.games;
create policy "public games update" on public.games for update to anon, authenticated using (true) with check (true);

drop policy if exists "public players read" on public.players;
create policy "public players read" on public.players for select to anon, authenticated using (true);
drop policy if exists "public players join" on public.players;
create policy "public players join" on public.players for insert to anon, authenticated with check (true);
drop policy if exists "public players score update" on public.players;
create policy "public players score update" on public.players for update to anon, authenticated using (true) with check (true);

drop policy if exists "public answers read" on public.answers;
create policy "public answers read" on public.answers for select to anon, authenticated using (true);
drop policy if exists "public answers submit" on public.answers;
create policy "public answers submit" on public.answers for insert to anon, authenticated with check (true);

-- Slå realtime til for de tre tabeller.
do $$ begin
  alter publication supabase_realtime add table public.games;
exception when duplicate_object then null;
when undefined_object then null;
end $$;
do $$ begin
  alter publication supabase_realtime add table public.players;
exception when duplicate_object then null;
when undefined_object then null;
end $$;
do $$ begin
  alter publication supabase_realtime add table public.answers;
exception when duplicate_object then null;
when undefined_object then null;
end $$;
