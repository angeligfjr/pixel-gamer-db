# Pixel Gamer & Tech - Base de Datos

Repositorio del componente de base de datos relacional en **PostgreSQL 17** para la tienda **Pixel Gamer & Tech**.

## Estructura
- `init.sql`: Creación de tablas (`categorias`, `productos`, `clientes`, `pedidos`) e inserción de datos iniciales.
- `backup.sh`: Script automatizado con `pg_dump` para generar copias de seguridad diarias mediante `cron`.
