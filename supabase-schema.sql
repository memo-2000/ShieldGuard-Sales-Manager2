-- ShieldGuard initial Supabase schema (run in Supabase SQL Editor)
create extension if not exists pgcrypto;
create table if not exists public.customers (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text,
  created_at timestamptz not null default now()
);
create table if not exists public.sales (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid references public.customers(id),
  customer_name text not null,
  customer_phone text,
  product text not null check (product in ('Safelite أزرق - حشرات طائرة','Safelite برتقالي - حشرات زاحفة','طعوم قوارض','كراسات لاصقة','جل صراصير','جل أبراص')),
  quantity numeric(12,2) not null check (quantity > 0),
  unit_price numeric(12,2) not null check (unit_price >= 0),
  discount numeric(12,2) not null default 0 check (discount >= 0),
  total numeric(12,2) not null check (total >= 0),
  sale_type text not null check (sale_type in ('cash','credit')),
  paid numeric(12,2) not null default 0 check (paid >= 0 and paid <= total),
  sale_date date not null default current_date,
  due_date date,
  created_at timestamptz not null default now()
);
create table if not exists public.collections (
  id uuid primary key default gen_random_uuid(),
  sale_id uuid not null references public.sales(id),
  amount numeric(12,2) not null check (amount > 0),
  collection_date date not null default current_date,
  created_at timestamptz not null default now()
);
-- IMPORTANT: Before production, enable Supabase Auth and Row Level Security.
-- Do not expose the service_role key in browser code. Use only the anon/publishable key
-- with correctly configured RLS policies for the authenticated owner.
