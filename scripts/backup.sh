#!/usr/bin/env bash
# Copia de seguridad de la biblioteca: base de datos PostgreSQL + portadas (filestore).
# Uso (desde la raíz del proyecto, con la pila en marcha):  bash scripts/backup.sh [carpeta_destino]
# Resultado: <destino>/libreria_AAAAMMDD_HHMMSS/{db.dump, filestore.tar.gz, SHA256SUMS}
set -euo pipefail
export MSYS_NO_PATHCONV=1   # Git Bash en Windows: no reescribir rutas /var/... de Docker

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
[ -f .env ] && set -a && . ./.env && set +a
DB_NAME="${DB_NAME:-libreria}"
DEST="${1:-$ROOT/backups}/libreria_$(date +%Y%m%d_%H%M%S)"

docker compose exec -T db true 2>/dev/null || { echo "ERROR: la pila no está en marcha (docker compose up -d)"; exit 1; }
mkdir -p "$DEST"

echo "==> Base de datos"
docker compose exec -T db pg_dump -U odoo -Fc "$DB_NAME" > "$DEST/db.dump"

echo "==> Portadas y adjuntos"
docker compose exec -T odoo tar -C /var/lib/odoo/filestore -czf - "$DB_NAME" > "$DEST/filestore.tar.gz"

( cd "$DEST" && sha256sum db.dump filestore.tar.gz > SHA256SUMS && sha256sum -c SHA256SUMS && gzip -t filestore.tar.gz )
[ -s "$DEST/db.dump" ] || { echo "ERROR: dump vacío"; exit 1; }
echo "==> Copia lista en: $DEST"
echo "    Guarda también una copia fuera de este equipo. El backup contiene tus datos: no lo subas a un repositorio."
