DROP TABLE IF EXISTS pedidos CASCADE;

CREATE TABLE pedidos (
  tenant_id   INT           NOT NULL,
  pedido_id   BIGSERIAL     NOT NULL,
  status      TEXT          NOT NULL,
  valor       NUMERIC(12,2) NOT NULL,
  updated_at  TIMESTAMP     NOT NULL DEFAULT now(),
  CONSTRAINT pk_pedidos PRIMARY KEY (tenant_id, pedido_id)
);
