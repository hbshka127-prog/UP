BEGIN;

--  1
INSERT INTO service_center.employees (name, position, phone, email)
VALUES 
('Кузнецов Олег', 'Ведущий инженер', '+79102223344', 'kuznetsov@sc.ru'),
('Фёдорова Мария', 'Инженер', '+79102223355', 'fedorova@sc.ru'),
('Григорьев Павел', 'Инженер', '+79102223366', 'grigoriev@sc.ru'),
('Николаева Ольга', 'Администратор', '+79102223377', 'nikolaeva@sc.ru'),
('Морозов Дмитрий', 'Стажёр', '+79102223388', 'morozov@sc.ru');

--  2
INSERT INTO service_center.clients (name, phone, email, address)
SELECT 
    'Заказчик ' || i, 
    '+7888' || LPAD(i::text, 7, '0'), 
    'zakazchik' || i || '@yandex.ru',
    'г. Санкт-Петербург, ул. Примерная, д. ' || i
FROM generate_series(1, 20) AS i;

--  3
INSERT INTO service_center.devices (client_id, name, device_type, brand, model, serial_number)
SELECT 
    (i % 20) + 1,
    'Аппарат ' || i,
    CASE WHEN i % 3 = 0 THEN 'Ноутбук' WHEN i % 3 = 1 THEN 'Смартфон' ELSE 'Планшет' END,
    CASE WHEN i % 2 = 0 THEN 'Huawei' ELSE 'Xiaomi' END,
    'Model-' || i,
    'SN-' || LPAD(i::text, 5, '0')
FROM generate_series(1, 30) AS i;

--  4
INSERT INTO service_center.services (name, description, price)
VALUES 
('Диагностика', 'Выявление неисправности', 600.00),
('Замена экрана смартфона', 'Установка нового дисплея', 5500.00),
('Чистка от пыли', 'Профилактическая чистка ноутбука', 1700.00),
('Замена аккумулятора', 'Установка новой батареи', 2700.00),
('Переустановка ОС', 'Установка Windows/Linux', 1200.00),
('Восстановление данных', 'Извлечение данных с носителя', 3200.00),
('Замена разъема питания', 'Ремонт гнезда зарядки', 2200.00),
('Ремонт материнской платы', 'Пайка компонентов', 4800.00),
('Настройка Wi-Fi', 'Конфигурация сети', 900.00),
('Замена клавиатуры', 'Установка новой клавиатуры', 3700.00);

--  5
INSERT INTO service_center.repair_orders (device_id, employee_id, name, received_at, planned_date, completion_date, status, description)
SELECT 
    (i % 30) + 1,
    (i % 5) + 1,
    'Ремонт техники',
    CURRENT_DATE - (i % 30),
    CURRENT_DATE - (i % 30) + 3,
    CASE WHEN i % 3 = 0 THEN CURRENT_DATE - (i % 30) + 2 ELSE NULL END,
    CASE 
        WHEN i % 3 = 0 THEN 'completed' 
        WHEN i % 4 = 0 THEN 'cancelled'
        WHEN i % 2 = 0 THEN 'in_progress'
        ELSE 'accepted' 
    END,
    'Описание поломки для заказа ' || i
FROM generate_series(1, 50) AS i;

--  6
INSERT INTO service_center.order_services (order_id, service_id, quantity, unit_price)
SELECT 
    (i / 2) + 1,
    (i % 10) + 1,
    (i % 2) + 1,
    (SELECT price FROM service_center.services WHERE id = ((i % 10) + 1))
FROM generate_series(1, 100) AS i;

COMMIT;
