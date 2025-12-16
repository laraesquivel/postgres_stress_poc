INSERT INTO pedidos (tenant_id, status, valor)
SELECT
  (random() * 10)::int,
  'PENDENTE',
  random() * 1000
FROM generate_series(1, 1000000);
