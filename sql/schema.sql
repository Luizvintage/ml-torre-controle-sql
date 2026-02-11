-- 01_schema.sql
-- Projeto: Torre de Controle (logística / tracking)
-- Banco: PostgreSQL

DROP SCHEMA IF EXISTS tc CASCADE;
CREATE SCHEMA tc;

-- Dimensões
CREATE TABLE tc.dim_hub (
  hub_id        SERIAL PRIMARY KEY,
  hub_name      TEXT NOT NULL,
  city          TEXT NOT NULL,
  state         TEXT NOT NULL
);

CREATE TABLE tc.dim_carrier (
  carrier_id    SERIAL PRIMARY KEY,
  carrier_name  TEXT NOT NULL
);

CREATE TABLE tc.dim_customer (
  customer_id   SERIAL PRIMARY KEY,
  customer_name TEXT NOT NULL,
  city          TEXT NOT NULL,
  state         TEXT NOT NULL
);

-- Fato: pedidos (promessa vs entrega)
CREATE TABLE tc.fact_order (
  order_id         BIGSERIAL PRIMARY KEY,
  customer_id      INT NOT NULL REFERENCES tc.dim_customer(customer_id),
  carrier_id       INT NOT NULL REFERENCES tc.dim_carrier(carrier_id),
  origin_hub_id    INT NOT NULL REFERENCES tc.dim_hub(hub_id),
  dest_hub_id      INT NOT NULL REFERENCES tc.dim_hub(hub_id),
  order_created_at TIMESTAMP NOT NULL,
  promised_at      TIMESTAMP NOT NULL,
  delivered_at     TIMESTAMP NULL,
  status           TEXT NOT NULL CHECK (status IN ('CREATED','IN_TRANSIT','DELIVERED','CANCELLED')),
  total_value      NUMERIC(12,2) NOT NULL CHECK (total_value >= 0)
);

-- Fato: eventos operacionais (tracking / torre de controle)
CREATE TABLE tc.fact_event (
  event_id     BIGSERIAL PRIMARY KEY,
  order_id     BIGINT NOT NULL REFERENCES tc.fact_order(order_id),
  event_time   TIMESTAMP NOT NULL,
  event_type   TEXT NOT NULL CHECK (event_type IN (
    'PICKED_UP','ARRIVED_HUB','DEPARTED_HUB','OUT_FOR_DELIVERY','DELIVERED','EXCEPTION'
  )),
  hub_id       INT NULL REFERENCES tc.dim_hub(hub_id),
  notes        TEXT NULL
);