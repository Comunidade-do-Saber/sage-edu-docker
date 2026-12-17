#!/bin/bash
set -e

export DB_HOST="${DB_HOST:-postgres}" DB_PORT="${DB_PORT:-5432}" 
TRYTON_EMAIL="${ADMIN_EMAIL}"
TRYTON_PASSWORD="${ADMIN_PASSWORD}"
DB_NAME="${DB_NAME:-sage_edu}"
CONF=/app/trytond.conf

echo "⏳ Waiting for PostgreSQL at $DB_HOST:$DB_PORT..."
while ! nc -z "$DB_HOST" "$DB_PORT"; do
  sleep 1
done

echo "⚙️ Generating trytond.conf..."
envsubst < /app/trytond.conf.template > "$CONF"
chmod 600 "$CONF"

echo "🔑 Setting up admin password file..."
export TRYTONPASSFILE=/tmp/.admin_passwd
printf '%s\n' "$TRYTON_PASSWORD" > "$TRYTONPASSFILE"

echo "🛠 Initializing/Upgrading database ($DB_NAME)..."
trytond-admin -c "$CONF" -d "$DB_NAME" --all --password \
  --email="$TRYTON_EMAIL" -v

echo "📚 Activating SAGE Edu modules..."
trytond-admin -c "$CONF" -d "$DB_NAME" -v --activate-dependencies \
  -u akademy_party akademy_company akademy_classe akademy_classe_evaluation \
     akademy_matriculation akademy_matriculation_confirmation

#trytond_import_countries -d 'postgresql://sage_edu:sage_edu@postgres:5432/sage_edu' -c trytond.conf
#trytond_import_currencies -d 'postgresql://sage_edu:sage_edu@postgres:5432/sage_edu' -c trytond.conf

MARKER="/app/data/.imported_$DB_NAME"
if [ ! -f "$MARKER" ]; then
  echo "🌍 Importing countries and currencies..."
  trytond_import_countries -c "$CONF" -d "$DB_NAME"
  trytond_import_currencies -c "$CONF" -d "$DB_NAME"
  touch "$MARKER"
fi

rm -f "$TRYTONPASSFILE"
unset TRYTONPASSFILE

echo "🚀 Starting Tryton Server..."
exec "$@"