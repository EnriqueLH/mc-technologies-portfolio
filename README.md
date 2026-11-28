# M&C Technologies — Portafolio de 20 proyectos

Portafolio demostrativo de aplicaciones web independientes desarrolladas con PHP, MySQL, HTML, CSS y JavaScript. La identidad visual utiliza negro grafito, verde institucional y acentos naranja, con un lenguaje corporativo e internacional.

## Estructura
Cada carpeta `NN-nombre` contiene una aplicación independiente:
- `index.php`: interfaz y operaciones CRUD.
- `config.php`: conexión PDO (configura tus credenciales locales).
- `app-config.php`: metadatos y campos del módulo.
- `functions.php`: utilidades, sesión y token CSRF.
- `database.sql`: base de datos y tabla.
- `assets/styles.css`: estilos responsive e identidad M&C.
- `README.md`: instalación y alcance.

## Requisitos
- PHP 8.1 o superior con extensión `pdo_mysql`.
- MySQL 8 o superior.
- Git.

## Primer arranque
1. Entra a la carpeta del proyecto que quieras ejecutar.
2. Edita `config.php` y configura las credenciales locales de MySQL.
3. Ejecuta `database.sql` en MySQL Workbench.
4. Desde PowerShell, en la carpeta del proyecto, ejecuta `php -S localhost:8001`.
5. Abre `http://localhost:8001`.

Puedes usar puertos distintos para ejecutar varias aplicaciones a la vez.

## Proyectos incluidos
1. Sitio corporativo y captación de prospectos.
2. CRM de clientes.
3. Control de inventario.
4. Punto de venta.
5. Gestión de empleados.
6. Citas y reservaciones.
7. Mesa de ayuda y tickets.
8. Control de ventas.
9. Panel administrativo.
10. Control de facturación.
11. Catálogo de productos.
12. Tienda en línea.
13. Gestión escolar.
14. Control de asistencia.
15. Gestión de biblioteca.
16. Gestión de proyectos y tareas.
17. Plataforma de cursos.
18. Dashboard de indicadores.
19. Gestión de incidencias.
20. ERP empresarial.

## Seguridad y alcance
Estos proyectos son MVPs educativos/de portafolio, no sistemas listos para producción. Incluyen PDO con consultas preparadas, validación básica, escape HTML y token CSRF. Antes de desplegarlos públicamente, añade autenticación y autorización, gestión segura de secretos, HTTPS, logs, pruebas automatizadas, respaldos y revisión de seguridad.

**Importante:** no subas contraseñas reales ni archivos `.env` con secretos a GitHub.

© M&C Technologies.
