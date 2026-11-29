# JeansSync · Backend (API PHP)

API de la tienda JeansSync: catálogo, inventario, clientes, pedidos y panel de administración.
El frontend está en el repo `jeanssync_frontend`.

- **Stack:** PHP 8.2 + Apache (ver `Dockerfile`), MySQL 8 / MariaDB 11.
- **Endpoints:** `api/productos.php`, `api/auth.php`, `api/pedidos.php`, `api/admin.php`.
- **Estado:** `GET /` responde si la API y la base de datos están bien.

## Despliegue
1. Crea el servidor MySQL/MariaDB con la base `jeanssync` y un usuario propio.
2. Despliega este repo y define las variables de `.env.example`
   (`DB_*`, `APP_URL` = URL del frontend, `ADMIN_CLAVE`).
3. Instala las tablas una vez:
   - con consola: `php api/instalar.php`
   - sin consola: define `INSTALAR_CLAVE`, abre `/api/instalar.php?clave=...` y luego borra la variable.
4. En el frontend, apunta `API_URL` a la URL de este servidor.

Las fotos que sube el administrador se guardan en `assets/img/productos/` dentro del contenedor:
si el servidor se vuelve a crear desde cero se pierden (las del catálogo de fábrica son enlaces externos).

En XAMPP sigue funcionando sin variables (127.0.0.1, root sin clave).
