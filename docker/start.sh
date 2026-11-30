#!/bin/sh
# Genera la configuración de Odoo a partir de variables de entorno y arranca el servidor.
# (Odoo no admite la contraseña maestra por línea de comandos; así tampoco aparece en `ps`.)
set -eu
cat > /tmp/odoo.conf <<CONF
[options]
addons_path = /mnt/extra-addons
data_dir = /var/lib/odoo
admin_passwd = ${MASTER_PASSWORD}
db_name = ${DB_NAME}
dbfilter = ^${DB_NAME}\$
list_db = False
CONF
exec /entrypoint.sh odoo -c /tmp/odoo.conf "$@"
