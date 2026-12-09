-- نظام البيت — جداول قاعدة البيانات (Supabase / Postgres)
-- شغّل الملف ده في SQL Editor بتاع مشروع Supabase الخاص بنظام البيت

create table if not exists public.home_entries (
  id uuid primary key default gen_random_uuid(),
  type text not null check (type in ('in','out')),
  amount numeric not null default 0,
  category text,
  note text,
  entry_date date not null default current_date,
  created_at timestamptz not null default now(),
  created_by uuid
);

create table if not exists public.home_items (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text,
  qty numeric not null default 0,
  unit text,
  min_qty numeric,
  note text,
  in_cart boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.home_notes (
  id uuid primary key default gen_random_uuid(),
  month text not null,
  category text,
  amount numeric,
  note text not null,
  created_at timestamptz not null default now(),
  created_by uuid
);

create table if not exists public.home_categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  created_at timestamptz not null default now()
);

create table if not exists public.home_savings (
  id uuid primary key default gen_random_uuid(),
  type text not null check (type in ('in','out')),
  amount numeric not null default 0,
  note text,
  entry_date date not null default current_date,
  created_at timestamptz not null default now(),
  created_by uuid
);

create table if not exists public.home_plan (
  id uuid primary key default gen_random_uuid(),
  month text not null,
  kind text not null check (kind in ('in','out')),
  label text not null,
  amount numeric not null default 0,
  linked_id uuid,
  created_at timestamptz not null default now(),
  created_by uuid
);

create table if not exists public.home_assets (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  qty numeric not null default 0,
  unit text,
  value numeric,
  note text,
  created_at timestamptz not null default now(),
  created_by uuid
);

create table if not exists public.home_settings (
  key text primary key,
  value text,
  updated_at timestamptz not null default now()
);

create table if not exists public.home_events (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  event_date date not null,
  repeat text not null default 'none' check (repeat in ('none','monthly','yearly')),
  alert_days int not null default 0,
  created_at timestamptz not null default now()
);

alter table public.home_entries enable row level security;
alter table public.home_items   enable row level security;
alter table public.home_events  enable row level security;
alter table public.home_notes   enable row level security;
alter table public.home_categories enable row level security;
alter table public.home_savings  enable row level security;
alter table public.home_plan     enable row level security;
alter table public.home_assets   enable row level security;
alter table public.home_settings enable row level security;

-- بيانات البيت مشتركة: أي مستخدم مسجّل دخول يقدر يشوف ويعدّل كل حاجة
-- صلاحيات الجداول لدور المستخدم المسجّل (من غيرها الـAPI يرفض بـ permission denied)
grant select, insert, update, delete on public.home_entries, public.home_items, public.home_events, public.home_notes, public.home_categories, public.home_savings, public.home_plan, public.home_assets, public.home_settings to authenticated;

drop policy if exists "home shared access" on public.home_entries;
create policy "home shared access" on public.home_entries
  for all to authenticated using (true) with check (true);

drop policy if exists "home shared access" on public.home_items;
create policy "home shared access" on public.home_items
  for all to authenticated using (true) with check (true);

drop policy if exists "home shared access" on public.home_events;
create policy "home shared access" on public.home_events
  for all to authenticated using (true) with check (true);

drop policy if exists "home shared access" on public.home_notes;
create policy "home shared access" on public.home_notes
  for all to authenticated using (true) with check (true);

drop policy if exists "home shared access" on public.home_categories;
create policy "home shared access" on public.home_categories
  for all to authenticated using (true) with check (true);

drop policy if exists "home shared access" on public.home_savings;
create policy "home shared access" on public.home_savings
  for all to authenticated using (true) with check (true);

drop policy if exists "home shared access" on public.home_plan;
create policy "home shared access" on public.home_plan
  for all to authenticated using (true) with check (true);

drop policy if exists "home shared access" on public.home_assets;
create policy "home shared access" on public.home_assets
  for all to authenticated using (true) with check (true);

drop policy if exists "home shared access" on public.home_settings;
create policy "home shared access" on public.home_settings
  for all to authenticated using (true) with check (true);
