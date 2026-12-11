UPDATE service_center.repair_orders SET status = 'completed', completion_date = NULL WHERE id = 1;
INSERT INTO service_center.services (name, price) VALUES ('Ошибка', -100);
