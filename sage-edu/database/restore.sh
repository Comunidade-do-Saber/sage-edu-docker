#!/bin/bash
# Corre só quando o volume do PostgreSQL está vazio (primeira criação)
set -e
BACKUP=/docker-entrypoint-initdb.d/sage_edu_v2

if [ ! -f "$BACKUP" ]; then
  echo "ℹ️ No backup, skipping the restore."
  exit 0
fi

echo "♻️ Restoring $BACKUP to $POSTGRES_DB..."
if head -c5 "$BACKUP" | grep -q PGDMP; then
  pg_restore -U "$POSTGRES_USER" -d "$POSTGRES_DB" --no-owner --no-privileges "$BACKUP"
else
  grep -v -E '^(ALTER .* OWNER TO|GRANT |REVOKE )' "$BACKUP" | \
    psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -v ON_ERROR_STOP=1
fi
echo "✅ Restoration complete."
