#!/bin/bash

WORKERS=20

for i in $(seq 1 $WORKERS); do
  psql "postgresql://lab:lab@postgres:5432/erp" <<EOF &
BEGIN;

-- LOCK FORTE, SEM SKIP, SEM FILTRO EFICIENTE
UPDATE pedidos
SET status = 'PROCESSANDO',
    updated_at = now()
WHERE tenant_id = 5
  AND status = 'PENDENTE';

-- SEGURA O LOCK
SELECT pg_sleep(10);

COMMIT;
EOF
done

wait
