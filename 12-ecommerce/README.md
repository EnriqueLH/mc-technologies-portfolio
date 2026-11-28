# Tienda en línea

Administración básica de pedidos de comercio electrónico.

## Tecnologías
- PHP 8.5+
- MySQL 8+
- HTML5 y CSS3
- PDO para acceso a datos

## Funcionalidades incluidas
- Alta, consulta, edición y eliminación de registros (CRUD).
- Búsqueda en los campos del módulo.
- Validación de campos obligatorios y correo electrónico.
- Consultas preparadas con PDO.
- Protección CSRF en operaciones POST.
- Escape de salida HTML para reducir riesgos XSS.
- Interfaz responsive.

## Instalación local
1. Instala e inicia MySQL.
2. Abre `config.php` y configura `DB_USER` y `DB_PASS`.
3. Ejecuta `database.sql` desde MySQL Workbench o la consola.
4. Desde esta carpeta ejecuta:
   ```powershell
   php -S localhost:8001
   ```
5. Abre `http://localhost:8001`.

## Notas
Este proyecto es un MVP educativo para portafolio. Antes de usarlo en producción se debe añadir autenticación y autorización, registro de auditoría, paginación, pruebas automatizadas, gestión segura de secretos y revisión de reglas de negocio.
