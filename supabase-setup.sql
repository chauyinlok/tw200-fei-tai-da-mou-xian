-- 肥胎大冒險 — Supabase 雲端排行榜 + 自動回傳 telemetry 建表 SQL
-- 用法：Supabase Dashboard → SQL Editor 貼上執行一次。
-- Project URL 同 publishable key 已填入 index.html 嘅 SUPABASE_URL / SUPABASE_ANON_KEY。
-- 絕對唔好將 secret / service_role key 放入遊戲（會繞過 RLS）。
-- 注意：新版 Supabase 用 SQL 建表後要另外 GRANT，唔係 anon 會 permission denied。

create table if not exists public.tw200_scores (
  id          uuid primary key default gen_random_uuid(),
  player_name text not null check (char_length(player_name) between 1 and 16),
  bike        text not null check (bike in ('tw200','tw225')),
  track       int  not null check (track between 1 and 50),
  time_ms     int  not null check (time_ms between 20000 and 600000),
  score       int  not null check (score between 0 and 1000000),
  created_at  timestamptz not null default now()
);
alter table public.tw200_scores enable row level security;
drop policy if exists "anon read scores" on public.tw200_scores;
create policy "anon read scores"
  on public.tw200_scores for select to anon using (true);
drop policy if exists "anon insert scores" on public.tw200_scores;
create policy "anon insert scores"
  on public.tw200_scores for insert to anon with check (true);
-- anon 只可以讀同新增；冇 update/delete policy，即係改唔到、刪唔到紀錄。
grant select, insert on public.tw200_scores to anon;
create index if not exists tw200_scores_rank_idx
  on public.tw200_scores (score desc, time_ms asc);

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
drop policy if exists "anon insert telemetry" on public.feita_telemetry;
create policy "anon insert telemetry"
  on public.feita_telemetry for insert to anon with check (true);
-- telemetry 只准 anon 新增，唔准讀（數據只喺 Dashboard 睇）。
grant insert on public.feita_telemetry to anon;
