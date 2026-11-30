# Libreria: biblioteca personal de mangas y libros (Odoo 18)

Módulo de Odoo 18 para catalogar mangas y libros: portadas, géneros, autores, favoritos y seguimiento de lectura. La interfaz está en español. Se instala con Docker en un solo comando y funciona en Windows, macOS y Linux.

## Capturas

Capturas con datos ficticios y portadas generadas para la demostración.

**Galería de mangas**, con filtros por favorito, tipo, lectura, estado y género:

![Galería de mangas](assets/screenshots/galeria.png)

**Ficha de un manga** (escritorio y móvil):

![Ficha de un manga en escritorio](assets/screenshots/ficha.png)

<img src="assets/screenshots/ficha-movil.png" alt="Ficha de un manga en móvil" width="260">

## Características

- Catálogo de **mangas** (manga, manhua y manhwa) y de **libros**, con portada, géneros y autores.
- Favoritos, estado de lectura y de publicación, y contador de capítulos.
- Vistas de galería, lista, gráfico y tabla dinámica, con filtros laterales.
- Interfaz adaptable a escritorio y móvil, en español.
- Instalación con un solo comando mediante Docker; scripts de backup y recuperación incluidos.

## Requisitos

- [Docker](https://docs.docker.com/get-docker/) con Docker Compose v2 (Docker Desktop en Windows y macOS).
- Para los scripts de backup en Windows: Git Bash o WSL.

## Instalación

```bash
git clone <url-del-repositorio> libreria
cd libreria
cp .env.example .env
```

Edita `.env` y cambia las tres contraseñas (`DB_PASSWORD`, `ADMIN_PASSWORD`, `MASTER_PASSWORD`). Después:

```bash
docker compose up -d
```

La primera vez descarga las imágenes, crea la base de datos e instala el módulo automáticamente (1 o 2 minutos). Cuando termine, abre <http://localhost:8069> y entra con:

- Usuario: `admin`
- Contraseña: la que pusiste en `ADMIN_PASSWORD`

Verás la aplicación **Biblioteca** en el menú principal.

## Uso

1. Abre **Biblioteca**. En **Catálogo** están **Mangas**, **Libros** y **Autores**; los géneros están en **Configuración**.
2. Pulsa **Nuevo**, escribe el título, añade la portada, géneros y autores, y guarda.
3. Marca como favorito y registra el estado de lectura desde el formulario o la vista de galería.

Arrancar y parar:

```bash
docker compose up -d     # arrancar
docker compose stop      # parar sin borrar nada
docker compose logs -f odoo
```

Odoo solo escucha en `127.0.0.1` (tu propio equipo). Para cambiar el puerto, define `ODOO_PORT` en `.env`.

> **Nunca ejecutes `docker compose down -v`**: borra los volúmenes con tus datos. `docker compose down` sin `-v` es seguro.

## Backup

Con la aplicación en marcha:

```bash
bash scripts/backup.sh
```

Crea `backups/libreria_<fecha>/` con `db.dump` (base de datos), `filestore.tar.gz` (portadas) y `SHA256SUMS`. Copia esa carpeta fuera de tu equipo (disco externo o nube privada). Contiene tus datos: no la subas a ningún repositorio público.

## Recuperación

En el mismo equipo o en uno nuevo (con el proyecto clonado y `.env` configurado):

```bash
docker compose up -d                     # solo la primera vez en un equipo nuevo
bash scripts/restore.sh backups/libreria_<fecha>
```

El script comprueba las sumas SHA-256, pide confirmación y **sustituye** la base de datos y las portadas actuales por las del backup. Después arranca la aplicación.

## Actualizar el módulo

Tras descargar una versión nueva del código:

```bash
git pull
docker compose stop odoo
docker compose run --rm --no-deps --entrypoint odoo odoo -d libreria -u Libreria --stop-after-init
docker compose up -d
```

(Cambia `libreria` si definiste `DB_NAME`.) Haz un backup antes.

## Variables de `.env`

| Variable | Obligatoria | Descripción |
|---|---|---|
| `DB_PASSWORD` | sí | Contraseña de PostgreSQL |
| `ADMIN_PASSWORD` | sí | Contraseña del usuario `admin` de Odoo |
| `MASTER_PASSWORD` | sí | Contraseña maestra de Odoo (gestión de bases de datos) |
| `ODOO_PORT` | no | Puerto local (por defecto 8069) |
| `DB_NAME` | no | Nombre de la base de datos (por defecto `libreria`) |
| `ODOO_LANG` | no | Idioma (por defecto `es_ES`) |

`ADMIN_PASSWORD` solo se aplica en la primera instalación; después se cambia desde Odoo (menú de usuario, Preferencias).

## Estructura

| Ruta | Contenido |
|---|---|
| `addons/Libreria/` | Módulo de Odoo |
| `docker-compose.yml` | PostgreSQL 15, Odoo 18 y la tarea de instalación inicial |
| `docker/init.sh` | Crea la base e instala el módulo si hace falta |
| `scripts/` | `backup.sh` y `restore.sh` |
| `.env.example` | Plantilla de configuración |

## Licencia

[LGPL-3.0](LICENSE).
