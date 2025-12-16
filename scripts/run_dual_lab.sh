#!/bin/bash

echo "⏳ Aguardando PostgreSQL..."
sleep 10

echo "🧱 Criando schema"
psql "postgresql://lab:lab@postgres:5432/erp" -f /scripts/00_schema.sql

echo "🌱 Seed de dados"
psql "postgresql://lab:lab@postgres:5432/erp" -f /scripts/01_seed.sql

echo "🔥 LAB RUIM — contenção e lock"
bash /scripts/ruim/worker_ruim.sh

sleep 5

echo "✅ LAB BOM — concorrência correta"
bash /scripts/bom/worker_bom.sh

echo "🏁 Dual lab finalizado"
