-- Basic schema for MurMax rideshare
create table if not exists public.profiles (
  id uuid primary key default gen_random_uuid(),
  role text check (role in ('driver','shipper','leasing')) not null,
  name text not null,
  email text not null unique,
  detail text,
  created_at timestamptz default now()
);

create table if not exists public.loads (
  id uuid primary key default gen_random_uuid(),
  shipper_id uuid references public.profiles(id) on delete set null,
  origin text,
  destination text,
  rpm numeric,
  budget numeric,
  status text default 'open',
  created_at timestamptz default now()
);

create table if not exists public.bids (
  id uuid primary key default gen_random_uuid(),
  load_id uuid references public.loads(id) on delete cascade,
  driver_id uuid references public.profiles(id) on delete set null,
  amount numeric,
  note text,
  created_at timestamptz default now()
);
