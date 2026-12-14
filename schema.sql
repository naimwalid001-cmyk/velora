-- Velora: Supabase tables (already created in your project)
create table if not exists public.velora_medicines (
  id bigint generated always as identity primary key,
  name text not null, generic text not null, form text not null, category text not null,
  quantity int not null default 0 check (quantity >= 0),
  price_bdt int not null check (price_bdt >= 0),
  updated_at timestamptz not null default now()
);
create table if not exists public.velora_enquiries (
  id bigint generated always as identity primary key,
  name text not null, email text not null, message text not null,
  created_at timestamptz not null default now()
);
alter table public.velora_medicines enable row level security;
alter table public.velora_enquiries enable row level security;
create policy "Anyone can read medicines" on public.velora_medicines for select to anon, authenticated using (true);
create policy "Anyone can send an enquiry" on public.velora_enquiries for insert to anon, authenticated
  with check (char_length(name) between 1 and 120 and char_length(message) between 1 and 2000);
