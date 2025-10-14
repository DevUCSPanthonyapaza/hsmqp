# 📦 Backup de Base de Datos - Anthony

## 📋 Información del Backup

**Archivo**: `hsmaqp_anthony.sql`  
**Fecha**: 14 de octubre de 2025  
**Base de datos**: `hsmaqp`  
**Servidor**: MySQL 9.4.0  
**Desarrollador**: Anthony Jhon

---

## 📊 Contenido del Backup

Este archivo contiene:

✅ **Estructura completa de la base de datos**
- Todas las tablas con sus definiciones
- Índices y claves primarias
- Claves foráneas y relaciones
- Triggers, stored procedures y events

✅ **Datos completos**
- Todos los registros de todas las tablas
- 44 statements INSERT incluidos
- Datos de hermanos/colegiados
- Categorías, instrumentos y configuraciones
- Estados y relaciones

---

## 🔧 Cómo Restaurar el Backup

### Opción 1: Desde Terminal (recomendado)

```bash
# Crear base de datos (si no existe)
mysql -h localhost -u hsmaqp -p -e "CREATE DATABASE IF NOT EXISTS hsmaqp CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"

# Restaurar el backup
mysql -h localhost -u hsmaqp -p hsmaqp < scripts/db_anthony/hsmaqp_anthony.sql
```

### Opción 2: Desde MySQL Workbench

1. Abrir MySQL Workbench
2. Conectar al servidor
3. File > Run SQL Script
4. Seleccionar `hsmaqp_anthony.sql`
5. Ejecutar

### Opción 3: Desde phpMyAdmin

1. Acceder a phpMyAdmin
2. Seleccionar base de datos `hsmaqp`
3. Click en pestaña "Importar"
4. Seleccionar archivo `hsmaqp_anthony.sql`
5. Click en "Continuar"

---

## ⚠️ Consideraciones Importantes

### Antes de Restaurar:

1. **Hacer backup de la BD actual** (si existe):
   ```bash
   mysqldump -h localhost -u hsmaqp -p hsmaqp > backup_antes_de_restaurar.sql
   ```

2. **Verificar conexión**:
   ```bash
   mysql -h localhost -u hsmaqp -p -e "SELECT VERSION();"
   ```

3. **Verificar espacio en disco**:
   - El archivo SQL pesa: ~214 KB
   - La BD restaurada ocupará más espacio (con índices)

### Después de Restaurar:

1. **Verificar tablas**:
   ```sql
   USE hsmaqp;
   SHOW TABLES;
   SELECT COUNT(*) FROM colegiado_auth;
   ```

2. **Verificar integridad**:
   ```sql
   CHECK TABLE colegiado_auth;
   CHECK TABLE colegiado_data;
   ```

3. **Optimizar tablas** (opcional):
   ```sql
   OPTIMIZE TABLE colegiado_auth;
   OPTIMIZE TABLE colegiado_data;
   ```

---

## 📁 Estructura de Tablas Incluidas

### Tablas Principales:

- `colegiado_auth` - Autenticación de hermanos
- `colegiado_data` - Datos personales
- `colegiado_residencia` - Información de residencia
- `colegiado_trabajo` - Información laboral
- `colegiado_estado` - Estados de hermanos
- `colegiado_colegiacion` - Datos de colegiación
- `colegiado_familia` - Familiares y contactos
- `colegiado_estudios` - Estudios realizados
- `colegiado_deportes` - Deportes practicados
- `colegiado_asignaciones` - Asignaciones (categorías/cuadrillas/instrumentos)
- `colegiado_categorias` - Categorías de hermanos
- `colegiado_cuadrillas` - Cuadrillas
- `colegiado_instrumentos` - Instrumentos musicales

### Tablas de Sistema:

- `audit_logs` - Logs de auditoría
- `roles` - Roles de usuario
- `permissions` - Permisos
- Y más...

---

## 🔐 Credenciales (Desarrollo)

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=hsmaqp
DB_PASSWORD=[ver .env]
DB_NAME=hsmaqp
```

**Nota**: En producción, usar credenciales diferentes y más seguras.

---

## 📝 Notas Adicionales

### Características del Backup:

- ✅ `--single-transaction`: Backup consistente sin bloquear tablas
- ✅ `--routines`: Incluye stored procedures y functions
- ✅ `--triggers`: Incluye triggers
- ✅ `--events`: Incluye eventos programados
- ✅ `--add-drop-table`: Incluye DROP TABLE antes de CREATE
- ✅ `--complete-insert`: INSERT con nombres de columnas explícitos

### Compatibilidad:

- **MySQL**: 5.7+, 8.0+, 9.0+
- **MariaDB**: 10.3+
- **Codificación**: UTF-8 (utf8mb4)
- **Collation**: utf8mb4_general_ci

---

## 🚀 Uso en Diferentes Entornos

### Desarrollo Local:
```bash
mysql -h localhost -u root -p hsmaqp < hsmaqp_anthony.sql
```

### Servidor de Staging:
```bash
mysql -h staging.hsmaqp.com -u hsmaqp -p hsmaqp < hsmaqp_anthony.sql
```

### Servidor de Producción:
```bash
# ⚠️ CUIDADO: Hacer backup primero
mysqldump -h production.hsmaqp.com -u hsmaqp -p hsmaqp > backup_production_$(date +%Y%m%d_%H%M%S).sql
mysql -h production.hsmaqp.com -u hsmaqp -p hsmaqp < hsmaqp_anthony.sql
```

---

## 📞 Contacto

**Desarrollador**: Anthony Jhon  
**Fecha de creación**: 14 de octubre de 2025  
**Rama Git**: feature/modulo-hermanos  
**Commit**: Ver historial de git

Para preguntas o soporte, contactar al desarrollador.

---

## 📜 Historial de Cambios

### v1.0 - 14/10/2025
- ✅ Backup inicial completo
- ✅ Incluye toda la estructura y datos
- ✅ Módulo de hermanos implementado
- ✅ Sistema de fotochecks y QR

---

**⚠️ IMPORTANTE**: Este archivo contiene datos sensibles. No compartir públicamente ni subirlo a repositorios públicos sin antes sanitizar los datos personales.
