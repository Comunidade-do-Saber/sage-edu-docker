#!/bin/bash
set -e
CONF=/tmp/trytond.conf

echo "⏳ Waiting for PostgreSQL at $DB_HOST:$DB_PORT..."
while ! nc -z "$DB_HOST" "$DB_PORT"; do
  sleep 1
done

echo "⚙️ Generating trytond.conf..."
envsubst < /app/trytond.conf.template > "$CONF"
chmod 600 "$CONF"

echo "🚀 Starting Tryton Server..."
exec "$@"