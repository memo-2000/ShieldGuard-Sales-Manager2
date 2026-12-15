-- ShieldGuard: secure single-owner starter policies for Supabase
-- Run AFTER enabling Supabase Auth and creating the tables from supabase-schema.sql.
-- Replace OWNER_EMAIL with the email address used for the owner's Supabase login.

alter table public.customers enable row level security;
alter table public.sales enable row level security;
alter table public.collections enable row level security;

-- Add owner_id columns so each row belongs to the authenticated owner.
alter table public.customers add column if not exists owner_id uuid references auth.users(id) default auth.uid();
alter table public.sales add column if not exists owner_id uuid references auth.users(id) default auth.uid();
alter table public.collections add column if not exists owner_id uuid references auth.users(id) default auth.uid();

-- Restrict all current and future rows to the signed-in owner.
drop policy if exists "owner manages customers" on public.customers;
create policy "owner manages customers" on public.customers
for all to authenticated using (owner_id = auth.uid()) with check (owner_id = auth.uid());

drop policy if exists "owner manages sales" on public.sales;
create policy "owner manages sales" on public.sales
for all to authenticated using (owner_id = auth.uid()) with check (owner_id = auth.uid());

drop policy if exists "owner manages collections" on public.collections;
create policy "owner manages collections" on public.collections
for all to authenticated using (owner_id = auth.uid()) with check (owner_id = auth.uid());

-- IMPORTANT:
-- Do not expose the Supabase service_role/secret key in browser code.
-- Use the project's publishable/anon key only, with authenticated users and RLS.
