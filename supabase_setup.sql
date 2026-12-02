-- FieldPulse CRM — Shared Cloud Database Setup for Supabase
-- Run this once in Supabase SQL Editor:
-- https://supabase.com/dashboard/project/sbjdpqnqqtkrktwpphoc/sql/new

-- 1. App settings (admin password)
create table if not exists public.crm_settings (
  key text primary key,
  value text not null,
  updated_at timestamptz default now()
);

-- 2. Staff accounts
create table if not exists public.crm_staff (
  id text primary key,
  name text not null,
  password text not null,
  team text not null,
  created_at timestamptz default now()
);

-- 3. Customers list
create table if not exists public.crm_customers (
  id text primary key,
  name text not null,
  grade text not null,
  team text not null,
  created_at timestamptz default now()
);

-- 4. Visits & Reporter Log
create table if not exists public.crm_visits (
  id text primary key,
  staff_id text not null,
  customer_id text not null,
  location text default '',
  date text default '',
  time text default '',
  contact_person text default '',
  designation text default '',
  phone text default '',
  purpose text default '',
  product_displayed text default '',
  result text default '',
  sale_selection text default '',
  follow_up_date text default '',
  payment_date text default '',
  status text not null default 'saved',
  created_at timestamptz default now()
);

-- 5. Solved notifications
create table if not exists public.crm_solved_notifications (
  id text primary key,
  created_at timestamptz default now()
);

-- Indexes for faster queries
create index if not exists idx_crm_visits_staff_status on public.crm_visits (staff_id, status);
create index if not exists idx_crm_visits_created_at on public.crm_visits (created_at desc);

-- Enable Row Level Security & allow app access via publishable / anon key
alter table public.crm_settings enable row level security;
alter table public.crm_staff enable row level security;
alter table public.crm_customers enable row level security;
alter table public.crm_visits enable row level security;
alter table public.crm_solved_notifications enable row level security;

drop policy if exists "allow_all_crm_settings" on public.crm_settings;
create policy "allow_all_crm_settings" on public.crm_settings for all to anon, authenticated using (true) with check (true);

drop policy if exists "allow_all_crm_staff" on public.crm_staff;
create policy "allow_all_crm_staff" on public.crm_staff for all to anon, authenticated using (true) with check (true);

drop policy if exists "allow_all_crm_customers" on public.crm_customers;
create policy "allow_all_crm_customers" on public.crm_customers for all to anon, authenticated using (true) with check (true);

drop policy if exists "allow_all_crm_visits" on public.crm_visits;
create policy "allow_all_crm_visits" on public.crm_visits for all to anon, authenticated using (true) with check (true);

drop policy if exists "allow_all_crm_solved_notifications" on public.crm_solved_notifications;
create policy "allow_all_crm_solved_notifications" on public.crm_solved_notifications for all to anon, authenticated using (true) with check (true);
