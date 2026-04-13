create extension if not exists "uuid-ossp";

create table if not exists profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  phone text,
  email text not null,
  role text not null check (role in ('customer', 'business_owner', 'driver', 'admin')),
  created_at timestamptz default now()
);

create table if not exists businesses (
  id uuid primary key default uuid_generate_v4(),
  owner_id uuid not null references profiles(id) on delete cascade,
  business_name text not null,
  business_type text,
  address text,
  description text,
  created_at timestamptz default now()
);
alter table businesses add column if not exists description text;

create table if not exists driver_applications (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references profiles(id) on delete cascade,
  full_name text not null,
  phone text not null,
  vehicle_type text not null,
  plate_number text not null,
  license_number text,
  additional_notes text,
  status text not null default 'pending' check (status in ('pending', 'approved', 'rejected')),
  created_at timestamptz default now()
);

create index if not exists idx_driver_applications_user_id on driver_applications(user_id);
create index if not exists idx_driver_applications_status on driver_applications(status);

create table if not exists products (
  id uuid primary key default uuid_generate_v4(),
  owner_id uuid not null references profiles(id) on delete cascade,
  business_id uuid references businesses(id) on delete set null,
  category text not null check (category in ('food', 'hardware')),
  name text not null,
  description text,
  price numeric(10, 2) not null default 0,
  image_url text,
  is_available boolean not null default true,
  created_at timestamptz default now()
);

create table if not exists bookings (
  id uuid primary key default uuid_generate_v4(),
  customer_id uuid not null references profiles(id) on delete cascade,
  business_owner_id uuid references profiles(id) on delete set null,
  booking_type text not null check (booking_type in ('ride', 'delivery')),
  service_type text not null check (service_type in ('ride', 'food_delivery', 'hardware_delivery', 'custom_delivery')),
  pickup_address text not null,
  dropoff_address text not null,
  pickup_lat double precision not null,
  pickup_lng double precision not null,
  dropoff_lat double precision not null,
  dropoff_lng double precision not null,
  estimated_fare numeric(10, 2) not null default 0,
  estimated_distance_km numeric(10, 2) not null default 0,
  driver_id uuid references profiles(id) on delete set null,
  status text not null default 'pending' check (status in ('pending', 'accepted', 'in_progress', 'completed', 'cancelled')),
  created_at timestamptz default now()
);

create table if not exists booking_messages (
  id uuid primary key default uuid_generate_v4(),
  booking_id uuid not null references bookings(id) on delete cascade,
  sender_id uuid not null references profiles(id) on delete cascade,
  message text not null,
  created_at timestamptz default now()
);

create table if not exists driver_locations (
  driver_id uuid primary key references profiles(id) on delete cascade,
  lat double precision not null,
  lng double precision not null,
  updated_at timestamptz default now()
);

create table if not exists notifications (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references profiles(id) on delete cascade,
  title text not null,
  body text not null,
  type text,
  is_read boolean default false,
  created_at timestamptz default now()
);

create or replace function accept_booking_if_pending(booking_id_input uuid, driver_id_input uuid)
returns boolean
language plpgsql
as $$
declare
  rows_affected integer;
begin
  update bookings
  set driver_id = driver_id_input,
      status = 'accepted'
  where id = booking_id_input
    and status = 'pending';

  get diagnostics rows_affected = row_count;
  return rows_affected = 1;
end;
$$;
