-- Starter database schema for the production multi-device store.
-- Run only after creating your own Supabase project and reviewing access policies.
create extension if not exists pgcrypto;
create table if not exists public.products (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 category text not null,
 description text default '',
 price numeric(12,2) not null default 0 check(price >= 0),
 stock integer not null default 0 check(stock >= 0),
 image_url text,
 active boolean not null default true,
 created_at timestamptz not null default now()
);
create table if not exists public.orders (
 id uuid primary key default gen_random_uuid(),
 order_number bigint generated always as identity,
 customer_name text not null,
 customer_phone text not null,
 delivery_location text,
 payment_preference text,
 notes text,
 status text not null default 'Pending' check(status in ('Pending','Confirmed','Packed','Dispatched','Delivered','Cancelled')),
 total numeric(12,2) not null default 0,
 created_at timestamptz not null default now()
);
create table if not exists public.order_items (
 id uuid primary key default gen_random_uuid(),
 order_id uuid not null references public.orders(id) on delete cascade,
 product_id uuid references public.products(id) on delete set null,
 product_name text not null,
 quantity integer not null check(quantity > 0),
 unit_price numeric(12,2) not null check(unit_price >= 0)
);
-- Do not enable public write access to admin tables. Configure authenticated roles,
-- Row Level Security policies, and server-side order validation before launch.
