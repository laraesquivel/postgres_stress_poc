#!/bin/bash

WORKERS=20

for i in $(seq 1 $WORKERS); do
  psql "postgresql://lab:lab@postgres:5432/erp" <<EOF &
BEGIN;

WITH next_pedido AS (
  SELECT tenant_id, pedido_id
  FROM pedidos
  WHERE tenant_id = 5
    AND status = 'PENDENTE'
  ORDER BY pedido_id
  FOR UPDATE SKIP LOCKED
)
UPDATE pedidos
SET status = 'PROCESSANDO',
    updated_at = now()
FROM next_pedido
WHERE pedidos.tenant_id = next_pedido.tenant_id
  AND pedidos.pedido_id = next_pedido.pedido_id;

COMMIT;
EOF
done

wait
