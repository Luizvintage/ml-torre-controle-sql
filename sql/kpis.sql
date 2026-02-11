-- 03_kpis.sql
-- KPIs da Torre de Controle Logística

-- 1) OTIF - On Time In Full (% de pedidos entregues no prazo)
SELECT
  ROUND(
    100.0 * SUM(CASE
      WHEN status = 'DELIVERED' AND delivered_at <= promised_at THEN 1
      ELSE 0
    END)
    / NULLIF(SUM(CASE WHEN status = 'DELIVERED' THEN 1 ELSE 0 END), 0),
  2) AS otif_percent
FROM tc.fact_order;

-- 2) Backlog de pedidos (não entregues)
SELECT
  status,
  COUNT(*) AS total_orders
FROM tc.fact_order
WHERE status IN ('CREATED', 'IN_TRANSIT')
GROUP BY status
ORDER BY total_orders DESC;

-- 3) Pedidos atrasados em aberto
SELECT
  order_id,
  promised_at,
  NOW() AS current_time,
  (NOW() - promised_at) AS delay_time
FROM tc.fact_order
WHERE status IN ('CREATED', 'IN_TRANSIT')
  AND NOW() > promised_at
ORDER BY delay_time DESC;

-- 4) SLA médio por transportadora (em horas)
SELECT
  c.carrier_name,
  ROUND(
    AVG(EXTRACT(EPOCH FROM (delivered_at - order_created_at)) / 3600),
    2
  ) AS avg_delivery_hours,
  COUNT(*) AS delivered_orders
FROM tc.fact_order o
JOIN tc.dim_carrier c ON c.carrier_id = o.carrier_id
WHERE status = 'DELIVERED'
GROUP BY c.carrier_name
ORDER BY avg_delivery_hours;
a
-- 5) Quantidade de exceções por hub
SELECT
  h.hub_name,
  COUNT(*) AS total_exceptions
FROM tc.fact_event e
LEFT JOIN tc.dim_hub h ON h.hub_id = e.hub_id
WHERE e.event_type = 'EXCEPTION'
GROUP BY h.hub_name
ORDER BY total_exceptions DESC;