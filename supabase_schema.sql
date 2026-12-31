-- ==========================================================
-- جداول تطبيق حسابات الكوخ (Supabase SQL Schema)
-- ==========================================================

create table if not exists public.income_records (
  id uuid default gen_random_uuid() primary key,
  amount_iqd numeric not null,
  amount_usd numeric,
  exchange_rate numeric,
  record_date date not null default current_date,
  notes text,
  photo_url text,
  created_at timestamptz default now()
);

create table if not exists public.miswak_records (
  id uuid default gen_random_uuid() primary key,
  amount_iqd numeric not null,
  amount_usd numeric,
  exchange_rate numeric,
  record_date date not null default current_date,
  notes text,
  photo_url text,
  created_at timestamptz default now()
);

create table if not exists public.expense_records (
  id uuid default gen_random_uuid() primary key,
  category text not null, -- landlord, diesel, national_electric, salaries, extra
  sub_label text, -- اسم المؤجر أو فترة الراتب (من يوم 1 إلى 15 / من يوم 15 إلى 1)
  amount_iqd numeric not null,
  amount_usd numeric,
  exchange_rate numeric,
  record_date date not null default current_date,
  notes text,
  photo_url text,
  created_at timestamptz default now()
);

create table if not exists public.debts (
  id uuid default gen_random_uuid() primary key,
  person_name text not null,
  amount_iqd numeric not null,
  amount_usd numeric,
  due_date date,
  is_paid boolean default false,
  priority_order integer default 0,
  notes text,
  photo_url text,
  created_at timestamptz default now()
);

create table if not exists public.app_settings (
  id integer primary key default 1,
  monthly_rent_iqd numeric default 0,
  dual_currency_enabled boolean default false,
  exchange_rate numeric default 168000,
  numeral_style text default 'en', -- 'ar', 'en', 'auto'
  updated_at timestamptz default now()
);

-- تفعيل الحماية (Row Level Security)
alter table public.income_records enable row level security;
alter table public.miswak_records enable row level security;
alter table public.expense_records enable row level security;
alter table public.debts enable row level security;
alter table public.app_settings enable row level security;
