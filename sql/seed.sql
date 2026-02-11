-- 02_seed.sql

INSERT INTO tc.dim_hub (hub_name, city, state) VALUES
('CD Recife', 'Recife', 'PE'),
('Hub Olinda', 'Olinda', 'PE'),
('CD Salvador', 'Salvador', 'BA'),
('CD Fortaleza', 'Fortaleza', 'CE');

INSERT INTO tc.dim_carrier (carrier_name) VALUES
('ML Log'), ('Parceiro X'), ('Parceiro Y');

INSERT INTO tc.dim_customer (customer_name, city, state) VALUES
('Cliente A', 'Recife', 'PE'),
('Cliente B', 'Jaboatão', 'PE'),
('Cliente C', 'Salvador', 'BA'),
('Cliente D', 'Fortaleza', 'CE');

INSERT INTO tc.fact_order
(customer_id, carrier_id, origin_hub_id, dest_hub_id, order_created_at, promised_at, delivered_at, status, total_value)
VALUES
(1, 1, 1, 2, NOW() - INTERVAL '5 days', NOW() - INTERVAL '2 days', NOW() - INTERVAL '2 days' + INTERVAL '2 hours', 'DELIVERED', 159.90),
(2, 1, 1, 2, NOW() - INTERVAL '4 days', NOW() - INTERVAL '1 days', NULL, 'IN_TRANSIT', 89.50),
(3, 2, 3, 1, NOW() - INTERVAL '7 days', NOW() - INTERVAL '3 days', NOW() - INTERVAL '3 days' - INTERVAL '6 hours', 'DELIVERED', 320.00),
(4, 3, 4, 1, NOW() - INTERVAL '3 days', NOW() + INTERVAL '1 day', NULL, 'IN_TRANSIT', 210.10),
(1, 2, 1, 3, NOW() - INTERVAL '10 days', NOW() - INTERVAL '6 days', NOW() - INTERVAL '4 days', 'DELIVERED', 45.00),
(2, 3, 1, 4, NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 day', NULL, 'IN_TRANSIT', 999.99);

INSERT INTO tc.fact_event (order_id, event_time, event_type, hub_id, notes) VALUES
(1, NOW() - INTERVAL '5 days', 'PICKED_UP', 1, NULL),
(1, NOW() - INTERVAL '4 days', 'ARRIVED_HUB', 2, NULL),
(1, NOW() - INTERVAL '2 days' + INTERVAL '2 hours', 'DELIVERED', 2, 'Entregue ao destinatário'),

(2, NOW() - INTERVAL '4 days', 'PICKED_UP', 1, NULL),
(2, NOW() - INTERVAL '3 days', 'ARRIVED_HUB', 2, NULL),
(2, NOW() - INTERVAL '1 days', 'EXCEPTION', 2, 'Atraso por chuva'),

(3, NOW() - INTERVAL '7 days', 'PICKED_UP', 3, NULL),
(3, NOW() - INTERVAL '4 days', 'DEPARTED_HUB', 3, NULL),
(3, NOW() - INTERVAL '3 days' - INTERVAL '6 hours', 'DELIVERED', 1, NULL),

(4, NOW() - INTERVAL '3 days', 'PICKED_UP', 4, NULL),
(4, NOW() - INTERVAL '2 days', 'ARRIVED_HUB', 1, NULL),

(6, NOW() - INTERVAL '2 days', 'PICKED_UP', 1, NULL),
(6, NOW() - INTERVAL '1 days', 'ARRIVED_HUB', 4, NULL);