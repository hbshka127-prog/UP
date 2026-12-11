CREATE ROLE worker_role WITH LOGIN PASSWORD 'worker_pass_2026';
GRANT USAGE ON SCHEMA service_center TO worker_role;
GRANT SELECT ON ALL TABLES IN SCHEMA service_center TO worker_role;
GRANT INSERT, UPDATE ON service_center.repair_orders TO worker_role;
GRANT INSERT, UPDATE ON service_center.order_services TO worker_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA service_center TO worker_role;

CREATE ROLE viewer_role WITH LOGIN PASSWORD 'viewer_pass_2026';
GRANT USAGE ON SCHEMA service_center TO viewer_role;
GRANT SELECT ON ALL TABLES IN SCHEMA service_center TO viewer_role;

REVOKE ALL ON SCHEMA service_center FROM PUBLIC;
