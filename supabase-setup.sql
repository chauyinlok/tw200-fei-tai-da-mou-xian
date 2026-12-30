create table if not exists public.tw200_scores (
  id uuid primary key default gen_random_uuid(),
  player_name text not null check (char_length(player_name) between 1 and 16),
  bike text not null check (bike in ('tw200','tw225')),
  track int not null check (track between 1 and 50),
  time_ms int not null check (time_ms between 20000 and 600000),
  score int not null check (score between 0 and 1000000),
  created_at timestamptz not null default now()
);
alter table public.tw200_scores enable row level security;
create policy "anon read scores" on public.tw200_scores for select to anon using (true);
create policy "anon insert scores" on public.tw200_scores for insert to anon with check (true);

create table if not exists public.feita_telemetry (
  id uuid primary key default gen_random_uuid(),
  device_id text not null,
  version text not null,
  bike text, track int, difficulty text,
  finished boolean not null default false,
  time_ms int, score int, flips int, crashes int,
  nitro_used int, nitro_left int,
  retry boolean not null default false,
  viewport text, user_agent text,
  created_at timestamptz not null default now()
);
alter table public.feita_telemetry enable row level security;
create policy "anon insert telemetry" on public.feita_telemetry for insert to anon with check (true);
