#!/bin/sh
# Inicialización idempotente: crea la base de datos e instala el módulo Libreria la primera vez.
# En arranques posteriores no toca los datos (solo comprueba que el módulo está instalado).
set -eu

DB="${DB_NAME:-libreria}"

installed=$(python3 - <<PY
import os, psycopg2
try:
    c = psycopg2.connect(host=os.environ["HOST"], user=os.environ["USER"], password=os.environ["PASSWORD"], dbname="$DB")
    cur = c.cursor()
    cur.execute("select state from ir_module_module where name='Libreria'")
    r = cur.fetchone()
    print("yes" if r and r[0] == "installed" else "no")
except Exception:
    print("no")
PY
)

if [ "$installed" = "yes" ]; then
  echo "[init] Libreria ya instalado en '$DB'. Nada que hacer."
  exit 0
fi

echo "[init] Instalando Libreria en '$DB' (sin datos de demostración)..."
odoo --addons-path=/mnt/extra-addons -d "$DB" -i Libreria --without-demo=all --load-language="${ODOO_LANG:-es_ES}" \
     --db_host="$HOST" --db_user="$USER" --db_password="$PASSWORD" --stop-after-init

echo "[init] Configurando usuario admin..."
odoo shell --addons-path=/mnt/extra-addons -d "$DB" --db_host="$HOST" --db_user="$USER" --db_password="$PASSWORD" --no-http <<PY
admin = env.ref("base.user_admin")
admin.write({"password": "${ADMIN_PASSWORD}", "lang": "${ODOO_LANG:-es_ES}", "login": "admin"})
env.cr.commit()
print("[init] admin configurado")
PY
echo "[init] Listo."
