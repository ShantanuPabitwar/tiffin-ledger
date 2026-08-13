-- Run this whole file in Supabase: Project → SQL Editor → New query → paste → Run

create table if not exists tiffin_entries (
  date date primary key,
  morning_a int not null default 0,
  morning_b int not null default 0,
  evening_a int not null default 0,
  evening_b int not null default 0,
  updated_at timestamptz not null default now()
);

create table if not exists tiffin_settings (
  id int primary key default 1,
  name_a text not null default 'Me',
  name_b text not null default 'Roommate',
  price_morning int not null default 60,
  price_evening int not null default 80
);

insert into tiffin_settings (id) values (1)
  on conflict (id) do nothing;

-- Row Level Security: required for the app to read/write using the public anon key.
-- These policies allow full access to anyone with your project's URL + anon key,
-- which is fine for a private two-person ledger but means don't publish those
-- values anywhere public beyond your deployed app.

alter table tiffin_entries enable row level security;
alter table tiffin_settings enable row level security;

create policy "allow all on entries" on tiffin_entries
  for all using (true) with check (true);

create policy "allow all on settings" on tiffin_settings
  for all using (true) with check (true);

-- Enable realtime so both people see each other's changes live
alter publication supabase_realtime add table tiffin_entries;
alter publication supabase_realtime add table tiffin_settings;


create table if not exists tiffin_settlements (
  id bigint generated always as identity primary key,
  settled_at timestamptz not null default now()
);
 
alter table tiffin_settlements enable row level security;
 
create policy "allow all on settlements" on tiffin_settlements
  for all using (true) with check (true);
 
alter publication supabase_realtime add table tiffin_settlements;