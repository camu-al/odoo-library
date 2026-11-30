#!/usr/bin/env bash
# Restaura una copia creada con scripts/backup.sh SUSTITUYENDO la base de datos y las portadas actuales.
# Uso (desde la raíz del proyecto):  bash scripts/restore.sh <carpeta_backup> [--yes]
set -euo pipefail
export MSYS_NO_PATHCONV=1

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
[ -f .env ] && set -a && . ./.env && set +a
DB_NAME="${DB_NAME:-libreria}"
B="${1:?Uso: restore.sh <carpeta_backup> [--yes]}"
B="$(cd "$B" && pwd)"

( cd "$B" && sha256sum -c SHA256SUMS )

if [ "${2:-}" != "--yes" ]; then
  printf "Esto SUSTITUYE la base '%s' y las portadas actuales por las del backup. ¿Continuar? [s/N] " "$DB_NAME"
  read -r r; [ "$r" = s ] || [ "$r" = S ] || { echo "Cancelado."; exit 1; }
fi

echo "==> Arrancando solo PostgreSQL y parando Odoo"
docker compose up -d db
docker compose stop odoo >/dev/null 2>&1 || true
until docker compose exec -T db pg_isready -U odoo -q; do sleep 1; done

echo "==> Restaurando base de datos"
docker compose exec -T db psql -U odoo -d postgres -q -c "DROP DATABASE IF EXISTS \"$DB_NAME\" WITH (FORCE)"
docker compose exec -T db psql -U odoo -d postgres -q -c "CREATE DATABASE \"$DB_NAME\" OWNER odoo"
docker compose exec -T db pg_restore -U odoo -d "$DB_NAME" --no-owner --exit-on-error < "$B/db.dump"

echo "==> Restaurando portadas"
docker compose run --rm --no-deps -T --user root --entrypoint sh odoo -c \
  "mkdir -p /var/lib/odoo/filestore && rm -rf \"/var/lib/odoo/filestore/$DB_NAME\" && tar -xzf - -C /var/lib/odoo/filestore && chown -R odoo:odoo /var/lib/odoo" < "$B/filestore.tar.gz"

echo "==> Arrancando la aplicación"
docker compose up -d
echo "==> Restauración completa."
