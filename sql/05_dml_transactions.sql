-- sql/05_dml_transactions.sql

-- Действие 1
BEGIN;

INSERT INTO service_center.clients (name, phone) 
VALUES ('Клиент Тестовый', '+79997776655') RETURNING id; 

INSERT INTO service_center.devices (client_id, name, device_type) 
VALUES (21, 'Ноутбук Тестовый', 'Ноутбук') RETURNING id;

INSERT INTO service_center.repair_orders (device_id, employee_id, name, status) 
VALUES (31, 2, 'Ремонт Тестовый', 'accepted') RETURNING id;

INSERT INTO service_center.order_services (order_id, service_id, quantity, unit_price) 
VALUES (51, 2, 1, 600.00);

COMMIT;

-- Действие 2
BEGIN;

UPDATE service_center.repair_orders 
SET status = 'completed', 
    completion_date = CURRENT_DATE 
WHERE id = 51;

COMMIT;

-- Действие 3
BEGIN;

DELETE FROM service_center.repair_orders WHERE id = 51;

SELECT * FROM service_center.repair_orders WHERE id = 51;

ROLLBACK;

SELECT * FROM service_center.repair_orders WHERE id = 51;

-- Действие 4
BEGIN;

UPDATE service_center.repair_orders 
SET status = 'completed', 
    completion_date = NULL 
WHERE id = 1;

ROLLBACK;
