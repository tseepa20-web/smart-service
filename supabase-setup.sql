-- Выполните этот SQL в Supabase -> SQL Editor, чтобы заявки сохранялись в базу
create table if not exists public.orders (
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  type text not null,
  title text not null,
  customer_name text not null,
  customer_phone text not null,
  details text,
  total_price numeric default 0,
  status text default 'Новая'
);

alter table public.orders enable row level security;

drop policy if exists "Allow public insert orders" on public.orders;
create policy "Allow public insert orders"
  on public.orders for insert
  to anon, authenticated
  with check (true);

drop policy if exists "Allow public select orders" on public.orders;
create policy "Allow public select orders"
  on public.orders for select
  to anon, authenticated
  using (true);
