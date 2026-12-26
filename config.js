/**
 * ============================================================
 * НАСТРОЙКИ «СМАРТ СЕРВИС» (config.js)
 * ============================================================
 * Впишите сюда ваши данные Supabase (Project URL и Publishable key),
 * чтобы заявки приходили прямо в скрытую Админ-панель внутри приложения.
 */

window.APP_CONFIG = {
  // --- 0. ПОДКЛЮЧЕНИЕ БАЗЫ SUPABASE (ЗАПОЛНИТЕ ЭТИ ДВЕ СТРОКИ) ---
  supabaseUrl: "https://ckisdxccbqzkayqldbba.supabase.co",
  supabaseAnonKey: "sb_publishable_72j5vBsqqHiCzQa2huyTnW_V18BMf8",

  // --- 1. БРЕНД И ВАЛЮТА ---
  shopName: "Смарт Сервис",
  shopTagline: "Аренда и ремонт электротранспорта",
  city: "Краснодар",
  currency: "₽",
  currencyPosition: "after",

  // --- 2. КОНТАКТЫ ---
  phoneDisplay: "+7 (989) 212-12-47",
  phoneRaw: "+79892121247",
  whatsappNumber: "79892121247",
  telegramTarget: "+79892121247",
  vkUrl: "",

  // --- 3. АДРЕС И ГРАФИК РАБОТЫ ---
  address: "г. Краснодар, ул. Краеведа Соловьёва, 6к4, 1 этаж",
  mapUrl: "https://yandex.ru/maps/?text=%D0%BA%D1%80%D0%B0%D1%81%D0%BD%D0%BE%D0%B4%D0%B0%D1%80%20%D1%83%D0%BB%20%D0%BA%D1%80%D0%B0%D0%B5%D0%B2%D0%B5%D0%B4%D0%B0%20%D1%81%D0%BE%D0%BB%D0%BE%D0%B2%D1%8C%D1%91%D0%B2%D0%B0%206%D0%BA4",
  workingHours: "Ежедневно с 10:00 до 18:00",

  // --- 4. СКИДКИ ЗА СРОК АРЕНДЫ (В НЕДЕЛЯХ) ---
  discounts: [
    { minWeeks: 4, percent: 10, label: "от 4 недель (-10%)" },
    { minWeeks: 2, percent: 5, label: "от 2 недель (-5%)" }
  ],

  // --- 5. ЧТО ВХОДИТ В СТОИМОСТЬ АРЕНДЫ БЕСПЛАТНО ---
  includedKit: [
    "Противоугонный замок",
    "Держатель телефона",
    "Крепление под термокороб",
    "Зарядное устройство"
  ],

  // --- 6. УСЛОВИЯ АРЕНДЫ ---
  rules: [
    "Аренда без залога — оформление по паспорту и договору.",
    "Минимальный срок аренды — 1 неделя (посуточно не сдаём).",
    "При аренде от 2 недель и дольше действует скидка.",
    "Замок, держатель телефона, багажник под термокороб и зарядка входят в стоимость.",
    "Техническое обслуживание и поддержка в мастерской на ул. Краеведа Соловьёва, 6к4."
  ],

  // --- 7. КАТАЛОГ ЭЛЕКТРОВЕЛОСИПЕДОВ (ЦЕНЫ ЗА 1 НЕДЕЛЮ, БЕЗ ЗАЛОГА) ---
  bikes: [
    {
      id: "maikaolin-h10",
      name: "Maikaolin H10",
      category: "60V / Дальний ход",
      priceCashWeek: 4200,
      priceCardWeek: 4500,
      available: true,
      silhouette: "monster",
      image: "",
      specs: ["АКБ 70Ah / 60V", "Без залога", "На полную смену", "Комплект включен"],
      description: "Мощный и выносливый электровелосипед с ёмкой батареей 70Ah / 60V. Отличный выбор для интенсивной работы."
    },
    {
      id: "minako-monster-pro",
      name: "Minako Monster Pro",
      category: "LiFePO4 / Надёжный",
      priceCashWeek: 3000,
      priceCardWeek: 3500,
      available: true,
      silhouette: "courier",
      image: "",
      specs: ["1 АКБ 21Ah", "Железо-фосфат", "Без залога", "Комплект включен"],
      description: "Проверенный временем курьерский электровелосипед с железо-фосфатным (LiFePO4) аккумулятором 21Ah."
    },
    {
      id: "minako-titan-2",
      name: "Minako Titan 2",
      category: "Флагман / Топ продаж",
      priceCashWeek: 3500,
      priceCardWeek: 4000,
      available: true,
      silhouette: "monster",
      image: "",
      specs: ["АКБ 20Ah / 60V", "Без залога", "Усиленная подвеска", "Комплект включен"],
      description: "Сбалансированная модель для курьеров: отличная амортизация, надёжная тормозная система и хороший запас хода."
    },
    {
      id: "ct-145",
      name: "CT 145",
      category: "Базовый / Лёгкий",
      priceCashWeek: 2500,
      priceCardWeek: 2800,
      available: true,
      silhouette: "courier",
      image: "",
      specs: ["АКБ 15Ah", "Без залога", "Манёвренный", "Комплект включен"],
      description: "Компактный и лёгкий электровелосипед для быстрой езды по городским пробкам."
    },
    {
      id: "wenbox-l3",
      name: "Wenbox L3",
      category: "Премиум / Для работы",
      priceCashWeek: 3700,
      priceCardWeek: 4200,
      available: true,
      silhouette: "monster",
      image: "",
      specs: ["АКБ 25Ah / 60V", "Без залога", "LED-фара", "Комплект включен"],
      description: "Усиленная рама, яркое головное освещение для ночных смен и повышенная влагозащита."
    },
    {
      id: "cyc-le",
      name: "CYC LE",
      category: "Спецзаказ / Большой ход",
      priceCashWeek: 4000,
      priceCardWeek: 4500,
      available: true,
      silhouette: "monster",
      image: "",
      specs: ["АКБ 24Ah", "Без залога", "Двухподвес", "Комплект включен"],
      description: "Комфортный двухподвес для длинных дистанций по любому дорожному покрытию."
    }
  ]
};
