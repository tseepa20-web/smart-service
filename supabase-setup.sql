-- =====================================================================
-- НАСТРОЙКА БАЗЫ ДАННЫХ «СМАРТ СЕРВИС» В SUPABASE
-- Скопируйте весь этот код, вставьте в Supabase -> SQL Editor -> Run
-- =====================================================================

-- 1. Таблица заявок клиентов (аренда и ремонт)
CREATE TABLE IF NOT EXISTS public.orders (
  id BIGSERIAL PRIMARY KEY,
  order_code TEXT NOT NULL,
  order_type TEXT NOT NULL DEFAULT 'Аренда',
  title TEXT NOT NULL,
  details TEXT NOT NULL,
  total_text TEXT NOT NULL,
  client_name TEXT NOT NULL,
  client_contact TEXT NOT NULL,
  comment TEXT DEFAULT '',
  status TEXT NOT NULL DEFAULT 'new', -- new | progress | done | cancelled
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Таблица живого наличия электровелосипедов (управляется из Админки)
CREATE TABLE IF NOT EXISTS public.bike_status (
  bike_id TEXT PRIMARY KEY,
  available BOOLEAN NOT NULL DEFAULT TRUE,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Начальные статусы для ваших 4 моделей
INSERT INTO public.bike_status (bike_id, available) VALUES
  ('maikaolin-h10', TRUE),
  ('minako-monster-pro', TRUE),
  ('minako-titan-2', TRUE),
  ('wenbox-u5', TRUE)
ON CONFLICT (bike_id) DO NOTHING;

-- 3. Включаем защиту строк (Row Level Security)
ALTER TABLE public.orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bike_status ENABLE ROW LEVEL SECURITY;

-- Заявки: клиенты (anon) могут ТОЛЬКО отправлять (INSERT), но не читать чужие
DROP POLICY IF EXISTS "Клиенты могут отправлять заявки" ON public.orders;
CREATE POLICY "Клиенты могут отправлять заявки"
  ON public.orders FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

-- Заявки: админ (authenticated) видит, обновляет и удаляет любые заявки
DROP POLICY IF EXISTS "Админ управляет заявками" ON public.orders;
CREATE POLICY "Админ управляет заявками"
  ON public.orders FOR ALL
  TO authenticated
  USING (true)
  WITH CHECK (true);

-- Наличие байков: все (anon и authenticated) видят актуальное наличие
DROP POLICY IF EXISTS "Все видят наличие байков" ON public.bike_status;
CREATE POLICY "Все видят наличие байков"
  ON public.bike_status FOR SELECT
  TO anon, authenticated
  USING (true);

-- Наличие байков: менять статус может только админ (authenticated)
DROP POLICY IF EXISTS "Админ меняет наличие байков" ON public.bike_status;
CREATE POLICY "Админ меняет наличие байков"
  ON public.bike_status FOR ALL
  TO authenticated
  USING (true)
  WITH CHECK (true);
