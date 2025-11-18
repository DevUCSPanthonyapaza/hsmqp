# Backup Base de Datos HSMAQP - Versión 6

📅 **Fecha de exportación:** 18 de noviembre de 2025

## Archivos generados

### 1. `hsmaqp_completo_20251118_174322.sql` (534 KB)
- **Contenido:** Base de datos completa (estructura + datos)
- **Incluye:** 
  - Todas las tablas con datos
  - Triggers
  - Stored procedures y functions
  - Events
- **Uso:** Restauración completa del sistema

### 2. `hsmaqp_estructura_20251118_174336.sql` (152 KB)
- **Contenido:** Solo estructura de la base de datos (sin datos)
- **Incluye:**
  - Definición de todas las tablas
  - Triggers
  - Stored procedures y functions
- **Uso:** Crear base de datos vacía o comparar estructuras

## ⚠️ Notas importantes

- **Vistas excluidas:** Algunas vistas con problemas de permisos fueron omitidas:
  - `v_eventos_proximos`
  - `v_hermanos_estadisticas`
  - Otras vistas con referencias inválidas

- **Base de datos:** hsmaqp
- **Usuario:** hsmaqp
- **Servidor:** MySQL 9.4.0

## 🔄 Cómo restaurar

### Restauración completa:
```bash
mysql -u hsmaqp -p hsmaqp < hsmaqp_completo_20251118_174322.sql
```

### Solo estructura:
```bash
mysql -u hsmaqp -p hsmaqp < hsmaqp_estructura_20251118_174336.sql
```

### Crear nueva base de datos y restaurar:
```bash
mysql -u hsmaqp -p -e "CREATE DATABASE hsmaqp_nueva CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u hsmaqp -p hsmaqp_nueva < hsmaqp_completo_20251118_174322.sql
```

## 📊 Módulos incluidos

- ✅ Sistema de Usuarios y Autenticación
- ✅ Módulo de Hermanos
- ✅ Módulo de Eventos
- ✅ Módulo de Ingresos (Ventas)
- ✅ Módulo de Egresos
- ✅ Módulo de Inventarios
- ✅ Módulo de Secretaría (completo con 10 tablas)
- ✅ Tablas de configuración y catálogos
- ✅ Logs y auditoría

## 🔒 Seguridad

⚠️ Este archivo contiene datos sensibles. Mantener seguro y no compartir públicamente.

## Comando de exportación usado

```bash
# Backup completo
mysqldump -u hsmaqp -p'***' --single-transaction --routines --triggers \
  --add-drop-table --skip-lock-tables --events hsmaqp > hsmaqp_completo_*.sql

# Solo estructura
mysqldump -u hsmaqp -p'***' --no-data --routines --triggers \
  --skip-lock-tables hsmaqp > hsmaqp_estructura_*.sql
```
