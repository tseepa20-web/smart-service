-- ============================================================
-- НАСТРОЙКА SUPABASE ДЛЯ «СМАРТ СЕРВИС» v9
-- Выполните целиком в Supabase -> SQL Editor -> New query -> Run
-- Безопасно обновляет существующие таблицы без потери данных
-- ============================================================

-- 1. Таблица клиентов
create table if not exists public.clients (
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  phone text unique not null,
  name text not null,
  pin text not null
);

-- 2. Таблица заявок + поля v8/v9
create table if not exists public.orders (
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  type text not null,
  title text not null,
  customer_name text not null,
  customer_phone text not null,
  details text,
  total_price numeric default 0,
  status text default 'Новая',
  photos jsonb default '[]'::jsonb,
  master_comment text default '',
  final_price numeric default 0,
  desired_date text default '',
  deposit_note text default '',
  unit_code text default ''
);

alter table public.orders add column if not exists photos jsonb default '[]'::jsonb;
alter table public.orders add column if not exists master_comment text default '';
alter table public.orders add column if not exists final_price numeric default 0;
alter table public.orders add column if not exists desired_date text default '';
alter table public.orders add column if not exists deposit_note text default '';
alter table public.orders add column if not exists unit_code text default '';

-- 3. Таблица моделей велосипедов (каталог)
create table if not exists public.bikes (
  id text primary key,
  name text not null,
  category text default '',
  price_cash_week numeric default 0,
  price_card_week numeric default 0,
  stock_count integer default 1,
  available boolean default true,
  silhouette text default 'monster',
  image_url text default '',
  specs jsonb default '[]'::jsonb,
  description text default '',
  sort_order integer default 0
);

-- 4. Таблица пронумерованных единиц парка (бортовые номера #01, #02...)
create table if not exists public.bike_units (
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  bike_id text not null references public.bikes(id) on delete cascade,
  unit_number text not null,
  serial_or_frame text default '',
  battery_status text default 'В норме',
  unit_status text default 'Свободен',
  notes text default ''
);

-- 5. Таблица истории ТО и расходов по конкретному велосипеду
create table if not exists public.bike_maintenance (
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  bike_id text not null references public.bikes(id) on delete cascade,
  unit_id bigint references public.bike_units(id) on delete set null,
  unit_number text default '',
  service_date text not null,
  work_type text not null,
  cost numeric default 0,
  notes text default ''
);

-- 6. Базовые права для публичного ключа (anon / authenticated)
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.clients, public.orders, public.bikes, public.bike_units, public.bike_maintenance to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;

-- 7. Политики RLS
alter table public.clients enable row level security;
alter table public.orders enable row level security;
alter table public.bikes enable row level security;
alter table public.bike_units enable row level security;
alter table public.bike_maintenance enable row level security;

drop policy if exists "Public full clients" on public.clients;
create policy "Public full clients" on public.clients for all to anon, authenticated using (true) with check (true);

drop policy if exists "Public full orders" on public.orders;
create policy "Public full orders" on public.orders for all to anon, authenticated using (true) with check (true);

drop policy if exists "Public full bikes" on public.bikes;
create policy "Public full bikes" on public.bikes for all to anon, authenticated using (true) with check (true);

drop policy if exists "Public full bike_units" on public.bike_units;
create policy "Public full bike_units" on public.bike_units for all to anon, authenticated using (true) with check (true);

drop policy if exists "Public full bike_maintenance" on public.bike_maintenance;
create policy "Public full bike_maintenance" on public.bike_maintenance for all to anon, authenticated using (true) with check (true);

-- 8. Стартовые модели (если ещё не добавлены)
insert into public.bikes (id, name, category, price_cash_week, price_card_week, stock_count, available, silhouette, image_url, specs, description, sort_order)
values
  ('maikaolin-h10', 'Maikaolin H10', '60V / Дальний ход', 4200, 4500, 2, true, 'monster', '', '["АКБ 70Ah / 60V", "Без залога", "На полную смену", "Комплект включен"]'::jsonb, 'Мощный и выносливый электровелосипед с ёмкой батареей 70Ah / 60V. Отличный выбор для интенсивной работы.', 1),
  ('minako-monster-pro', 'Minako Monster Pro', 'LiFePO4 / Надёжный', 3000, 3500, 3, true, 'courier', '', '["1 АКБ 21Ah", "Железо-фосфат", "Без залога", "Комплект включен"]'::jsonb, 'Проверенный временем курьерский электровелосипед с железо-фосфатным (LiFePO4) аккумулятором 21Ah.', 2),
  ('minako-titan-2', 'Minako Titan 2', 'Флагман / Топ продаж', 3500, 4000, 2, true, 'monster', '', '["АКБ 20Ah / 60V", "Без залога", "Усиленная подвеска", "Комплект включен"]'::jsonb, 'Сбалансированная модель для курьеров: отличная амортизация, надёжная тормозная система и хороший запас хода.', 3),
  ('ct-145', 'CT 145', 'Базовый / Лёгкий', 2500, 2800, 2, true, 'courier', '', '["АКБ 15Ah", "Без залога", "Манёвренный", "Комплект включен"]'::jsonb, 'Компактный и лёгкий электровелосипед для быстрой езды по городским пробкам.', 4),
  ('wenbox-l3', 'Wenbox L3', 'Премиум / Для работы', 3700, 4200, 1, true, 'monster', '', '["АКБ 25Ah / 60V", "Без залога", "LED-фара", "Комплект включен"]'::jsonb, 'Усиленная рама, яркое головное освещение для ночных смен и повышенная влагозащита.', 5),
  ('cyc-le', 'CYC LE', 'Спецзаказ / Большой ход', 4000, 4500, 1, true, 'monster', '', '["АКБ 24Ah", "Без залога", "Двухподвес", "Комплект включен"]'::jsonb, 'Комфортный двухподвес для длинных дистанций по любому дорожному покрытию.', 6)
on conflict (id) do nothing;
