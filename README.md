
# 📚 Odoo Library – Biblioteca Personal de Mangas y Libros

![Estado](https://img.shields.io/badge/Estado-Completado-success)
![Categoría](https://img.shields.io/badge/Categoría-Gestión_de_Biblioteca-purple)
![Odoo](https://img.shields.io/badge/Odoo-18-714B67?logo=odoo&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-4169E1?logo=postgresql&logoColor=white)
![Licencia](https://img.shields.io/badge/Licencia-LGPL--3.0-blue)

**Odoo Library** es una aplicación de gestión de bibliotecas personales desarrollada como un módulo para **Odoo 18 Community**, orientada a organizar colecciones de mangas, manhuas, manhwas y libros.

Permite catalogar obras, gestionar géneros, consultar portadas, marcar favoritos y registrar el progreso de lectura desde una interfaz moderna, minimalista y adaptable a dispositivos móviles.

El proyecto utiliza **Docker y PostgreSQL** para facilitar su instalación, persistencia de datos y recuperación mediante copias de seguridad.

---

## 🎯 Propósito del Proyecto

El objetivo de Odoo Library es proporcionar una herramienta sencilla para administrar una colección personal de lectura, combinando la gestión de datos de Odoo con una experiencia visual más cómoda e intuitiva.

El desarrollo se centra en tres aspectos:

- **Organización:** centralizar mangas y libros con sus portadas, géneros e información.
- **Seguimiento de lectura:** consultar y actualizar capítulos, favoritos y estados de lectura.
- **Instalación y mantenimiento:** utilizar Docker Compose para facilitar la puesta en marcha, las copias de seguridad y la recuperación.

## ✨ Funcionalidades Principales

### 📖 Catálogo de Mangas y Libros

- Gestión de mangas, manhuas, manhwas y libros.
- Galería visual con portadas.
- Fichas individuales con información detallada.
- Clasificación por géneros.
- Gestión de autores y géneros.
- Búsqueda, filtros y agrupaciones.

### ⭐ Favoritos y Seguimiento de Lectura

- Marcado de obras favoritas.
- Estados de lectura según el tipo de obra.
- Estado de publicación de mangas.
- Contador de capítulos con botones **− / +** y guardado automático.
- Edición manual de la información.

### 🎨 Experiencia de Usuario

- Interfaz en español.
- Diseño minimalista con portadas protagonistas.
- Vistas de galería, lista, gráfico y tabla dinámica.
- Formularios adaptados a escritorio y móvil.
- Etiquetas visuales para estados y géneros.
- Navegación integrada en Odoo.

### 💾 Persistencia y Recuperación

- Base de datos PostgreSQL.
- Almacenamiento persistente de portadas.
- Instalación automatizada con Docker Compose.
- Scripts para generar y restaurar copias de seguridad.
- Verificación de integridad mediante SHA-256.

---

## 📸 Galería de la Aplicación

Las siguientes capturas muestran la aplicación con **datos ficticios y portadas de demostración**, sin información personal.

### Galería de mangas

Exploración visual de la colección, con filtros por tipo, género, favoritos y estados.

![Galería de mangas](assets/screenshots/galeria.png)

### Ficha individual

Consulta de información, géneros, favoritos y seguimiento de capítulos.

![Ficha de manga en escritorio](assets/screenshots/ficha.png)

### Versión móvil

La ficha adapta su distribución a pantallas pequeñas.

<p align="center">
  <img src="assets/screenshots/ficha-movil.png" alt="Ficha de manga en móvil" width="260">
</p>

---

## 📐 Arquitectura del Sistema

Odoo Library utiliza una arquitectura basada en contenedores, con separación entre la aplicación, la base de datos y el almacenamiento persistente.

```mermaid
flowchart TD
    A["Usuario / Navegador"] --> B["Odoo 18 Community"]
    B --> C["Módulo Libreria"]
    C --> D["Modelos, vistas y lógica"]
    D --> E[("PostgreSQL 15")]
    B --> F[("Filestore / Portadas")]
    G["Docker Compose"] -.-> B
    G -.-> E
    H["Scripts de backup"] -.-> E
    H -.-> F
```

**Componentes principales:**

- **Odoo 18:** aplicación web y framework de desarrollo.
- **Módulo Libreria:** modelos, formularios, galerías, vistas y funcionalidades personalizadas.
- **PostgreSQL 15:** almacenamiento de los registros y relaciones.
- **Filestore de Odoo:** almacenamiento de archivos e imágenes.
- **Docker Compose:** ejecución y configuración de los servicios.
- **Scripts de backup:** protección y recuperación de los datos.

Esta estructura permite instalar la biblioteca en diferentes equipos sin depender de una configuración local específica.

## 💻 Implementación Técnica

### 🗄️ Modelos y Gestión de Datos

- Modelos personalizados de Odoo para mangas, libros, autores y géneros.
- Campos relacionales para clasificar y organizar obras.
- Formularios y vistas XML adaptados a cada tipo de contenido.
- Permisos de acceso para usuarios internos.
- Persistencia mediante PostgreSQL y el filestore de Odoo.

### 🎨 Interfaz y Personalización

- Vistas Kanban personalizadas para las galerías.
- Estilos SCSS para tarjetas, portadas y formularios.
- Plantillas XML integradas en Odoo.
- Componente JavaScript personalizado para incrementar o reducir capítulos.
- Diseño responsive para escritorio y dispositivos móviles.

### 🐳 Despliegue y Mantenimiento

- Servicios de Odoo y PostgreSQL mediante Docker Compose.
- Configuración mediante variables de entorno.
- Inicialización de la base de datos e instalación automática del módulo.
- Volúmenes persistentes para conservar los datos.
- Copias de seguridad y restauración mediante scripts.

---

## 🛠️ Stack Tecnológico

| Categoría | Herramientas / Tecnologías |
|---|---|
| **Framework** | Odoo 18 Community |
| **Backend** | Python, ORM de Odoo |
| **Base de datos** | PostgreSQL 15 |
| **Frontend** | XML, JavaScript, SCSS |
| **Contenedores** | Docker, Docker Compose |
| **Interfaz** | Vistas Kanban, formulario, lista, gráfico y pivote |
| **Automatización** | Shell scripts |
| **Control de versiones** | Git, GitHub |
| **Licencia** | LGPL-3.0 |

---

## 🚀 Instalación

### Requisitos

- [Docker](https://docs.docker.com/get-docker/) con Docker Compose v2.
- Docker Desktop para Windows o macOS, o Docker Engine con Compose en Linux.
- Para ejecutar los scripts de backup en Windows: Git Bash o WSL.

### 1. Clonar el repositorio

```bash
git clone https://github.com/camu-al/odoo-library.git
cd odoo-library
```

### 2. Configurar las variables de entorno

```bash
cp .env.example .env
```

Abre `.env` y configura contraseñas seguras para:

- `DB_PASSWORD`: contraseña de PostgreSQL.
- `ADMIN_PASSWORD`: contraseña inicial del administrador de Odoo.
- `MASTER_PASSWORD`: contraseña maestra de gestión de bases de datos.

**Importante:** no subas `.env` a GitHub ni utilices las contraseñas de ejemplo en una instalación real.

### 3. Iniciar la aplicación

```bash
docker compose up -d
```

En el primer arranque, Docker descarga las imágenes necesarias, crea la base de datos e instala automáticamente el módulo **Libreria**, sin datos de demostración.

Cuando finalice la inicialización, abre:

**http://localhost:8069**

Credenciales iniciales:

- **Usuario:** `admin`
- **Contraseña:** la definida en `ADMIN_PASSWORD`.

Una vez dentro, encontrarás la aplicación **Biblioteca** en el menú principal.

---

## 📖 Uso de la Aplicación

1. Accede a **Biblioteca**.
2. En **Catálogo**, selecciona **Mangas**, **Libros** o **Autores**.
3. Pulsa **Nuevo** para registrar una obra.
4. Añade título, portada y los campos disponibles.
5. Organiza los géneros desde **Configuración**.
6. Utiliza los filtros, favoritos y estados para gestionar tu colección.

En las fichas de manga también puedes utilizar los botones **− / +** para cambiar los capítulos sin escribir manualmente el número.

### Comandos útiles

```bash
# Iniciar la aplicación
docker compose up -d

# Detener los servicios sin borrar los datos
docker compose stop

# Consultar los registros de Odoo
docker compose logs -f odoo
```

Por defecto, Odoo solo escucha en `127.0.0.1`, por lo que se accede desde el propio ordenador.

Puedes cambiar el puerto con `ODOO_PORT` en `.env`.

> ⚠️ **No ejecutes `docker compose down -v`** si quieres conservar tu biblioteca. Esa opción elimina los volúmenes del proyecto, incluidos los datos persistentes.

---

## 💾 Copias de Seguridad

Para generar una copia de seguridad:

```bash
bash scripts/backup.sh
```

El script crea una carpeta similar a:

```text
backups/libreria_<fecha>/
├── db.dump
├── filestore.tar.gz
└── SHA256SUMS
```

La copia incluye:

- **Base de datos:** mangas, libros, géneros y relaciones.
- **Filestore:** portadas y archivos almacenados por Odoo.
- **Checksums:** verificación de integridad mediante SHA-256.

Se recomienda conservar otra copia en un disco externo o almacenamiento privado.

> 🔒 Los backups pueden contener datos personales y credenciales protegidas mediante hashes. No los publiques en GitHub.

## ♻️ Recuperación

Para recuperar una copia en una instalación existente o en otro equipo, primero clona el proyecto y configura `.env`.

En un equipo nuevo, inicializa los servicios:

```bash
docker compose up -d
```

Después ejecuta:

```bash
bash scripts/restore.sh backups/libreria_<fecha>
```

El script verifica las sumas SHA-256, solicita confirmación y **sustituye los datos actuales** por los del backup.

> ⚠️ La restauración reemplaza la base de datos y las portadas existentes. Conserva una copia de los datos actuales antes de ejecutarla.

---

## 🔄 Actualización del Módulo

Después de descargar una versión nueva:

```bash
git pull
docker compose stop odoo

docker compose run --rm --no-deps --entrypoint odoo odoo \
  -d libreria -u Libreria --stop-after-init

docker compose up -d
```

Si has configurado otro nombre de base de datos mediante `DB_NAME`, sustituye `libreria` por ese valor.

**Realiza siempre un backup antes de actualizar el módulo.**

---

## ⚙️ Variables de Entorno

| Variable | Obligatoria | Descripción |
|---|---|---|
| `DB_PASSWORD` | Sí | Contraseña de PostgreSQL |
| `ADMIN_PASSWORD` | Sí | Contraseña inicial del administrador |
| `MASTER_PASSWORD` | Sí | Contraseña maestra de Odoo |
| `ODOO_PORT` | No | Puerto de Odoo, por defecto `8069` |
| `DB_NAME` | No | Base de datos, por defecto `libreria` |
| `ODOO_LANG` | No | Idioma, por defecto `es_ES` |

`ADMIN_PASSWORD` se utiliza durante la instalación inicial. Posteriormente, la contraseña del usuario puede cambiarse desde Odoo.

---

## 📂 Estructura del Proyecto

```text
odoo-library/
├── addons/
│   └── Libreria/              # Módulo personalizado de Odoo
├── assets/
│   └── screenshots/           # Capturas de demostración
├── docker/
│   ├── init.sh                # Inicialización del módulo
│   └── start.sh               # Arranque
├── scripts/
│   ├── backup.sh              # Copias de seguridad
│   └── restore.sh             # Restauración
├── docker-compose.yml         # Servicios Docker
├── .env.example               # Plantilla de configuración
├── .gitignore
├── LICENSE
└── README.md
```

---

## 📄 Licencia

Este proyecto se distribuye bajo la licencia **[GNU Lesser General Public License v3.0](LICENSE)** (LGPL-3.0).

## 👤 Autor y Contacto

**Desarrollado por camu.dev.**

<div align="left">
  <a href="https://github.com/camu-al">
    <img src="https://img.shields.io/badge/GitHub-camu--al-181717?logo=github&logoColor=white" height="32" alt="GitHub">
  </a>
  <a href="https://www.linkedin.com/in/camu-al/">
    <img src="https://img.shields.io/badge/LinkedIn-Perfil-0A66C2?logo=linkedin&logoColor=white" height="32" alt="LinkedIn">
  </a>
  <a href="mailto:camudeveloper@gmail.com">
    <img src="https://img.shields.io/badge/Email-Contacto-D14836?logo=gmail&logoColor=white" height="32" alt="Email">
  </a>
</div>
