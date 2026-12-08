-- Supabase（PostgreSQL）用のテーブル例
-- 管理ページの「人のCSV」「物のCSV」を Table Editor →「Import data from CSV」でそのまま取り込める列名にしてあります

-- 人の記録（observations_people_*.csv）
create table if not exists public.observations (
  id             uuid primary key,
  "user"         text not null,
  datetime_local timestamptz not null,
  epoch_ms       bigint not null,
  age            text not null,                 -- 複数選択は「|」区切り（例：-15|35-64）
  age_u15        smallint not null default 0,   -- 各年齢層を選んだら 1
  age_15_18      smallint not null default 0,
  age_19_22      smallint not null default 0,
  age_23_34      smallint not null default 0,
  age_35_64      smallint not null default 0,
  age_65p        smallint not null default 0,
  age_unknown    smallint not null default 0,   -- 年齢層「不明」
  "group"        text not null check ("group" in ('CP','FM','GG','BG','XG','MX','G','B')),
  group_label    text,
  gender         text,
  count_min      smallint not null check (count_min between 1 and 999),   -- 31 は「30+」
  count_max      smallint not null check (count_max between 1 and 999 and count_max >= count_min),
  count_over30   smallint not null default 0,   -- 30人を超えたら 1
  count_mode     text,                          -- tally = 大人数モードで数えた正確な人数
  note           text,
  who            text,
  place          text,
  motion         text,                          -- 複数は「|」区切り（例：standing|walking）
  motion_standing smallint not null default 0,
  motion_sitting  smallint not null default 0,
  motion_walking  smallint not null default 0,
  motion_running  smallint not null default 0,
  motion_cycling  smallint not null default 0,
  motion_other    smallint not null default 0,
  direction      text check (direction in ('to_station','from_station','crossing','mixed') or direction is null or direction = ''),
  action         text,
  feeling        text,
  memo           text,
  gpx_lat        double precision,
  gpx_lng        double precision,
  gpx_diff_sec   double precision,
  gpx_file       text,
  server_time    timestamptz
);
create index if not exists observations_time_idx  on public.observations (datetime_local);
create index if not exists observations_group_idx on public.observations ("group");

-- 物の記録（observations_objects_*.csv）
create table if not exists public.observation_objects (
  id             uuid primary key,
  "user"         text not null,
  datetime_local timestamptz not null,
  epoch_ms       bigint not null,
  object         text not null,
  qty            smallint not null check (qty between 1 and 31),   -- 31 は「30+」
  qty_over30     smallint not null default 0,
  place          text,
  state          text,
  feeling        text,
  memo           text,
  gpx_lat        double precision,
  gpx_lng        double precision,
  gpx_diff_sec   double precision,
  gpx_file       text,
  server_time    timestamptz
);
create index if not exists observation_objects_time_idx on public.observation_objects (datetime_local);
