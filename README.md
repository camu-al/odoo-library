
# 📚 Odoo Library – Biblioteca de mangas y libros

![Estado](https://img.shields.io/badge/Estado-Completado-success)
![Odoo](https://img.shields.io/badge/Odoo-18-714B67?logo=odoo&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-4169E1?logo=postgresql&logoColor=white)
![Licencia](https://img.shields.io/badge/Licencia-LGPL--3.0-blue)

**Odoo Library** es un módulo de **Odoo 18 Community** para organizar colecciones personales de manga, manhua, manhwa y libros. Combina una galería visual de portadas con filtros, favoritos y seguimiento de lectura en una interfaz en español, adaptable a móvil y escritorio.

Se instala con **Docker Compose** y utiliza **PostgreSQL** para conservar la colección.

## ✨ Características

- **Catálogo visual:** portadas, fichas, géneros, autores y búsqueda por filtros.
- **Seguimiento de lectura:** favoritos, estados y capítulos; botones **− / +** para actualizar el contador de mangas sin guardar manualmente.
- **Vistas de Odoo:** galería, lista, gráfico y tabla dinámica.
- **Diseño responsive:** interfaz personalizada con XML, SCSS y JavaScript.
- **Datos persistentes:** copias de seguridad y restauración de la base de datos y las portadas.


## 📸 Capturas de la aplicación

Capturas de la interfaz real con datos ficticios y portadas generadas para la demostración.

### 🟪 Mangas, manhwas y manhuas

<p align="center">
  <a href="assets/screenshots/galeria-mangas.png">
    <img src="assets/screenshots/galeria-mangas.png" alt="Galería de mangas" width="48%" />
  </a>
  <a href="assets/screenshots/ficha-manga.png">
    <img src="assets/screenshots/ficha-manga.png" alt="Ficha de manga" width="48%" />
  </a>
</p>

<p align="center">
  <sub><b>Izquierda:</b> galería con filtros por favorito, tipo, lectura, estado y género.  
  <b>Derecha:</b> ficha individual con portada, tipo, géneros y progreso de lectura.</sub>
</p>

---

### 📚 Libros

<p align="center">
  <a href="assets/screenshots/galeria-libros.png">
    <img src="assets/screenshots/galeria-libros.png" alt="Galería de libros" width="48%" />
  </a>
  <a href="assets/screenshots/ficha-libro.png">
    <img src="assets/screenshots/ficha-libro.png" alt="Ficha de libro" width="48%" />
  </a>
</p>

<p align="center">
  <sub><b>Izquierda:</b> galería de libros con filtros y portadas.  
  <b>Derecha:</b> ficha individual con autor/a, páginas, géneros y estado de lectura.</sub>
</p>

---

### 🗂️ Organización

<p align="center">
  <a href="assets/screenshots/autores.png">
    <img src="assets/screenshots/autores.png" alt="Gestión de autores" width="48%" />
  </a>
  <a href="assets/screenshots/generos.png">
    <img src="assets/screenshots/generos.png" alt="Gestión de géneros" width="48%" />
  </a>
</p>

<p align="center">
  <sub><b>Izquierda:</b> gestión de autores.  
  <b>Derecha:</b> listas de géneros para mangas y libros.</sub>
</p>

---

### 📱 Vista móvil

<p align="center">
  <a href="assets/screenshots/vista-movil.png">
    <img src="assets/screenshots/vista-movil.png" alt="Vista móvil de Odoo Library" width="360" />
  </a>
</p>

<p align="center">
  <sub>Versión móvil de la galería y la ficha individual.</sub>
</p>

### 🗂️ Organización

<p align="center">
  <a href="assets/screenshots/autores.png">
    <img src="assets/screenshots/autores.png" alt="Gestión de autores" width="48%" />
  </a>
  <a href="assets/screenshots/generos.png">
    <img src="assets/screenshots/generos.png" alt="Gestión de géneros" width="48%" />
  </a>
</p>

<p align="center">
  <sub><b>Izquierda:</b> gestión de autores.  
  <b>Derecha:</b> listas de géneros para mangas y libros.</sub>
</p>

---

### 📱 Vista móvil

<p align="center">
  <a href="assets/screenshots/vista-movil.png">
    <img src="assets/screenshots/vista-movil.png" alt="Vista móvil de Odoo Library" width="360" />
  </a>
</p>

<p align="center">
  <sub>Versión móvil de la galería y la ficha individual.</sub>
</p>

## 🛠️ Tecnologías

| Área | Tecnologías |
|---|---|
| Aplicación y backend | Odoo 18 Community, Python y ORM de Odoo |
| Datos | PostgreSQL 15 y filestore de Odoo |
| Interfaz | XML, JavaScript y SCSS |
| Despliegue | Docker y Docker Compose |
| Mantenimiento | Shell, backups con SHA-256 |

## 🚀 Instalación

**Requisitos:** [Docker](https://docs.docker.com/get-docker/) y Docker Compose v2. En Windows y macOS puedes utilizar Docker Desktop.

1. Clona el repositorio y crea tu configuración:

   ```bash
   git clone https://github.com/camu-al/odoo-library.git
   cd odoo-library
   cp .env.example .env
   ```

2. Edita `.env` y establece contraseñas seguras para `DB_PASSWORD`, `ADMIN_PASSWORD` y `MASTER_PASSWORD`.

3. Inicia los servicios:

   ```bash
   docker compose up -d
   ```

En el primer arranque se crea la base de datos y se instala el módulo sin datos de demostración. Cuando termine, abre **http://localhost:8069** e inicia sesión con el usuario `admin` y la contraseña definida en `ADMIN_PASSWORD`.

> **Privacidad:** no publiques tu archivo `.env` ni uses contraseñas de ejemplo. Por defecto, Odoo escucha solo en `127.0.0.1`; puedes cambiar el puerto con `ODOO_PORT`.

## 📖 Uso

En **Biblioteca → Catálogo** encontrarás **Mangas**, **Libros** y **Autores**. Desde **Configuración** puedes gestionar los géneros. Crea una obra con **Nuevo**, añade su portada y utiliza las fichas o los filtros para consultar y actualizar tu colección.

Comandos útiles:

```bash
docker compose up -d           # Iniciar
docker compose stop            # Detener sin borrar datos
docker compose logs -f odoo    # Consultar registros
```

> ⚠️ **No ejecutes `docker compose down -v`:** elimina los volúmenes del proyecto, incluidos los datos persistentes. `docker compose down` sin `-v` conserva los volúmenes.

## 💾 Backup y recuperación

En Windows, los scripts requieren **Git Bash o WSL**.

**Crear un backup:**

```bash
bash scripts/backup.sh
```

Se genera una carpeta `backups/libreria_<fecha>/` con `db.dump`, `filestore.tar.gz` y `SHA256SUMS`. Guarda una copia fuera de tu ordenador: contiene los datos de tu biblioteca y **no debe subirse a un repositorio público**.

**Restaurar un backup:** con el proyecto clonado y `.env` configurado, inicia los servicios si estás en un equipo nuevo y ejecuta:

```bash
docker compose up -d
bash scripts/restore.sh backups/libreria_<fecha>
```

El script verifica los SHA-256 y pide confirmación. **La restauración sustituye la base de datos y las portadas existentes**: guarda primero una copia del estado actual.

## 🔄 Actualizaciones

Haz un backup antes de actualizar el módulo. Después de descargar el código nuevo:

```bash
git pull
docker compose stop odoo
docker compose run --rm --no-deps --entrypoint odoo odoo \
  -d libreria -u Libreria --stop-after-init
docker compose up -d
```

Si configuraste otro nombre de base de datos en `DB_NAME`, sustituye `libreria` por ese valor.

### Variables de configuración

| Variable | Uso |
|---|---|
| `DB_PASSWORD` | Contraseña de PostgreSQL (obligatoria) |
| `ADMIN_PASSWORD` | Contraseña inicial de `admin` (obligatoria) |
| `MASTER_PASSWORD` | Contraseña maestra de Odoo (obligatoria) |
| `ODOO_PORT` | Puerto local; por defecto `8069` |
| `DB_NAME` | Nombre de la base; por defecto `libreria` |
| `ODOO_LANG` | Idioma; por defecto `es_ES` |

`ADMIN_PASSWORD` solo se utiliza en la instalación inicial. Después puedes cambiar la contraseña desde Odoo.

## 📄 Licencia y contacto

Distribuido bajo **[LGPL-3.0](LICENSE)**. Desarrollado por **camu.dev**.

<div align="left">
  <a href="https://github.com/camu-al"><img src="https://img.shields.io/badge/GitHub-camu--al-181717?logo=github&logoColor=white" height="32" alt="GitHub"></a>
  <a href="https://www.linkedin.com/in/camu-al/"><img src="https://img.shields.io/badge/LinkedIn-Perfil-0A66C2?logo=linkedin&logoColor=white" height="32" alt="LinkedIn"></a>
  <a href="mailto:camudeveloper@gmail.com"><img src="https://img.shields.io/badge/Email-Contacto-D14836?logo=gmail&logoColor=white" height="32" alt="Email"></a>
</div>
