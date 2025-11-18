# 🧪 REPORTE DE TESTING - MÓDULO SECRETARÍA

**Fecha:** 26 de octubre de 2025  
**Módulo:** Sistema de Secretaría - HSMAQP  
**Versión:** 1.0.0-beta  
**Estado:** Testing en Progreso

---

## 📋 RESUMEN EJECUTIVO

Se han creado herramientas automatizadas y manuales para realizar el testing completo del módulo de secretaría, que incluye:

- ✅ **35 endpoints REST** backend en `/server/api/secretaria/`
- ✅ **8 composables TypeScript** en `/app/composables/`
- ✅ **4 páginas Vue** principales integradas
- ✅ **10 tablas MySQL** con triggers y vistas

---

## 🛠️ HERRAMIENTAS DE TESTING CREADAS

### 1. Script Automatizado de Backend

**Archivo:** `/tests/secretaria-backend-test.mjs`  
**Tipo:** Node.js script ejecutable  
**Propósito:** Probar automáticamente todos los endpoints REST

**Características:**
- ✅ Tests de CRUD completo para cada recurso
- ✅ Validación de respuestas HTTP
- ✅ Verificación de estructura de datos
- ✅ Colores en terminal para mejor visualización
- ✅ Reporte final con estadísticas
- ✅ Limpieza automática de datos de prueba
- ✅ 50+ tests individuales

**Cómo ejecutar:**
```bash
# 1. Asegurarse de que el servidor Nuxt esté corriendo
npm run dev

# 2. En otra terminal, ejecutar el script
node tests/secretaria-backend-test.mjs
```

**Endpoints Probados:**

#### Flujos-Tipos (6 tests)
- ✅ GET `/api/secretaria/flujos-tipos` - Listar todos
- ✅ GET `/api/secretaria/flujos-tipos/:id` - Obtener por ID
- ✅ GET `/api/secretaria/flujos-tipos/activos` - Solo activos
- ✅ POST `/api/secretaria/flujos-tipos` - Crear
- ✅ PUT `/api/secretaria/flujos-tipos/:id` - Actualizar
- ✅ PATCH `/api/secretaria/flujos-tipos/:id/estado` - Cambiar estado

#### Documentos-Tipos (3 tests)
- ✅ GET `/api/secretaria/documentos-tipos` - Listar
- ✅ POST `/api/secretaria/documentos-tipos` - Crear
- ✅ PUT `/api/secretaria/documentos-tipos/:id` - Actualizar

#### Campos-Personalizados (3 tests)
- ✅ GET `/api/secretaria/campos-personalizados` - Listar
- ✅ POST `/api/secretaria/campos-personalizados` - Crear
- ✅ PUT `/api/secretaria/campos-personalizados/:id` - Actualizar

#### Documentos (5 tests)
- ✅ GET `/api/secretaria/documentos` - Listar con filtros
- ✅ GET `/api/secretaria/documentos/:id` - Obtener por ID
- ✅ POST `/api/secretaria/documentos` - Crear
- ✅ POST `/api/secretaria/documentos/:id/avanzar` - Avanzar paso
- ✅ Verificar actualización de progreso automática

#### Adjuntos (2 tests)
- ✅ GET `/api/secretaria/documentos/:id/adjuntos` - Listar
- ✅ POST `/api/secretaria/documentos/:id/adjuntos` - Crear

#### Firmas (2 tests)
- ✅ GET `/api/secretaria/documentos/:id/firmas` - Listar
- ✅ POST `/api/secretaria/documentos/:id/firmar` - Firmar

#### Estadísticas (1 test)
- ✅ GET `/api/secretaria/estadisticas/dashboard` - Dashboard completo

#### Configuración (2 tests)
- ✅ GET `/api/secretaria/configuracion` - Obtener config
- ✅ PUT `/api/secretaria/configuracion` - Actualizar config

**Resultado Esperado:**
```
🎉 ¡TODOS LOS TESTS PASARON EXITOSAMENTE!
Total de pruebas: 50+
✅ Exitosas: XX
❌ Fallidas: 0
📈 Tasa de éxito: 100%
```

---

### 2. Guía de Testing Manual de Frontend

**Archivo:** `/tests/GUIA_TESTING_FRONTEND_SECRETARIA.md`  
**Tipo:** Documento guía paso a paso  
**Propósito:** Testing manual exhaustivo de la interfaz de usuario

**Estructura:**

#### ✅ Pre-requisitos
- Verificación de base de datos
- Servidor en ejecución
- Datos iniciales cargados
- DevTools del navegador abierto

#### ✅ TEST 1: PlantillaFlujos.vue (6 sub-tests)
1.1. Navegación y carga inicial
1.2. Crear nuevo flujo
1.3. Editar flujo existente
1.4. Crear tipo de documento
1.5. Crear campo personalizado
1.6. Actualizar configuración general

**Objetivo:** Verificar que la página de configuración funciona correctamente

#### ✅ TEST 2: Dashboard activos/index.vue (5 sub-tests)
2.1. Carga del dashboard
2.2. Verificar estadísticas
2.3. Probar filtros rápidos
2.4. Probar filtros avanzados
2.5. Probar búsqueda

**Objetivo:** Validar que el dashboard muestra datos en tiempo real

#### ✅ TEST 3: Wizard activos/nuevo.vue (5 sub-tests)
3.1. Carga de plantillas
3.2. PASO 1: Seleccionar plantilla
3.3. PASO 2: Personalizar flujo
3.4. PASO 3: Información del proceso
3.5. PASO 4: Resumen y creación

**Objetivo:** Completar el wizard de 4 pasos exitosamente

#### ✅ TEST 4: Detalle activos/[id].vue (7 sub-tests)
4.1. Carga del documento
4.2. Visualizar datos
4.3. Subir archivo adjunto
4.4. Avanzar paso del workflow
4.5. Verificar triggers de BD
4.6. Probar botón retroceder
4.7. Firmar documento

**Objetivo:** Gestión completa del documento y workflow

#### ✅ TEST 5: Testing de Errores (3 sub-tests)
5.1. Error de validación
5.2. Error de conexión
5.3. Recurso no encontrado

**Objetivo:** Verificar manejo robusto de errores

---

## 📊 SCRIPT SQL DE BASE DE DATOS

**Archivo:** `/scripts/db/secretaria_schema_updates.sql`  
**Tamaño:** 422 líneas  
**Propósito:** Crear todas las tablas, triggers, vistas y datos iniciales

### Tablas Creadas (10)

1. **secretaria_campos_personalizados**
   - Definición de campos reutilizables
   - 10 tipos de campo: text, number, currency, date, select, etc.
   - Validaciones JSON configurables

2. **secretaria_campos_documentos**
   - Relación muchos a muchos campos ↔ tipos de documento
   - Override de campos requeridos
   - Agrupación por secciones

3. **secretaria_flujos_aprobadores**
   - Roles aprobadores por flujo
   - Orden de aprobación
   - Días máximos para aprobar

4. **secretaria_documentos_tipos_anexos**
   - Anexos requeridos por tipo de documento
   - Validación de tipo de archivo
   - Tamaño máximo configurable

5. **configuracion_sistema_secretaria**
   - Configuraciones del módulo
   - 8 categorías: notifications, timeLimits, reports, security, etc.
   - 15+ configuraciones predefinidas

6-10. **Tablas existentes modificadas:**
   - secretaria_flujos_tipos
   - secretaria_documentos_tipos
   - secretaria_documentos
   - secretaria_documentos_adjuntos
   - secretaria_documentos_firmas

### Triggers Implementados (2)

1. **trg_secretaria_documentos_progreso**
   - Actualiza `progreso_porcentaje` automáticamente
   - Cambia estado a 'completado' al finalizar
   - Se ejecuta BEFORE UPDATE

2. **trg_secretaria_documentos_historial**
   - Registra cambios de estado en historial
   - Se ejecuta AFTER UPDATE

### Vistas Creadas (3)

1. **v_secretaria_documentos_resumen**
   - Resumen por estado y prioridad
   - Progreso promedio
   - Documentos atrasados

2. **v_secretaria_pendientes_aprobacion**
   - Documentos pendientes
   - Días para vencer
   - Responsable actual

3. **v_secretaria_firmas_estadisticas**
   - Total de firmas por cargo
   - Firmas válidas vs inválidas
   - Tiempo promedio de firma

### Datos Iniciales Insertados

- ✅ **15 configuraciones del sistema**
- ✅ **16 campos personalizados básicos** (nombre, dni, email, teléfono, etc.)
- ✅ **Índices optimizados** para consultas frecuentes

---

## 🎯 ESTADO ACTUAL DEL TESTING

### Backend (Automatizado)

| Módulo | Endpoints | Estado | Comentarios |
|--------|-----------|--------|-------------|
| Flujos-Tipos | 6 | ⏳ Pendiente | Requiere servidor activo |
| Documentos-Tipos | 4 | ⏳ Pendiente | Requiere servidor activo |
| Campos | 4 | ⏳ Pendiente | Requiere servidor activo |
| Documentos | 6 | ⏳ Pendiente | Requiere servidor activo |
| Adjuntos | 3 | ⏳ Pendiente | Requiere servidor activo |
| Firmas | 3 | ⏳ Pendiente | Requiere servidor activo |
| Estadísticas | 1 | ⏳ Pendiente | Requiere servidor activo |
| Configuración | 2 | ⏳ Pendiente | Requiere servidor activo |
| Aprobadores | 7 | ⏳ Pendiente | Requiere servidor activo |

**Total:** 35 endpoints | **Testeados:** 0 | **Pendientes:** 35

### Frontend (Manual)

| Página | Tests | Estado | Comentarios |
|--------|-------|--------|-------------|
| PlantillaFlujos.vue | 6 | ⏳ Pendiente | Guía disponible |
| activos/index.vue | 5 | ⏳ Pendiente | Guía disponible |
| activos/nuevo.vue | 5 | ⏳ Pendiente | Guía disponible |
| activos/[id].vue | 7 | ⏳ Pendiente | Guía disponible |
| Testing de Errores | 3 | ⏳ Pendiente | Guía disponible |

**Total:** 26 tests | **Testeados:** 0 | **Pendientes:** 26

### Base de Datos

| Componente | Cantidad | Estado | Comentarios |
|------------|----------|--------|-------------|
| Tablas | 10 | ✅ Script listo | Ejecutar SQL |
| Triggers | 2 | ✅ Script listo | Probar funcionamiento |
| Vistas | 3 | ✅ Script listo | Verificar queries |
| Índices | 15+ | ✅ Script listo | Optimización |
| Configuración | 15 | ✅ Script listo | Datos iniciales |
| Campos | 16 | ✅ Script listo | Datos iniciales |

---

## 📝 INSTRUCCIONES DE EJECUCIÓN

### FASE 1: Preparación de Base de Datos

```bash
# Opción A: Ejecución directa
mysql -u root -p hsmaqp < scripts/db/secretaria_schema_updates.sql

# Opción B: Desde MySQL CLI
mysql -u root -p
USE hsmaqp;
SOURCE /ruta/completa/scripts/db/secretaria_schema_updates.sql;

# Verificar tablas creadas
SHOW TABLES LIKE 'secretaria_%';
```

**Resultado Esperado:**
```
+---------------------------------+
| Tables_in_hsmaqp                |
+---------------------------------+
| secretaria_campos_documentos    |
| secretaria_campos_personalizados|
| secretaria_documentos          |
| secretaria_documentos_adjuntos |
| secretaria_documentos_firmas   |
| secretaria_documentos_historial|
| secretaria_documentos_tipos    |
| secretaria_documentos_tipos_... |
| secretaria_flujos_aprobadores  |
| secretaria_flujos_pasos        |
| secretaria_flujos_tipos        |
| configuracion_sistema_secretaria|
+---------------------------------+
```

### FASE 2: Testing Automatizado de Backend

```bash
# 1. Terminal 1: Iniciar servidor Nuxt
cd /Users/anthonyjhon/Downloads/Desarrollos/HSMAQP/sistema_hsma
npm run dev

# Esperar mensaje: "✔ Nuxt dev server started"

# 2. Terminal 2: Ejecutar tests
node tests/secretaria-backend-test.mjs

# Ver output con colores:
# ✅ Verde = Test exitoso
# ❌ Rojo = Test fallido
# ⚠️ Amarillo = Warning
# 🔵 Azul = Información
```

**Duración estimada:** 2-3 minutos

### FASE 3: Testing Manual de Frontend

```bash
# 1. Servidor debe estar corriendo (npm run dev)

# 2. Abrir navegador en http://localhost:3000

# 3. Abrir DevTools (F12)
#    - Pestaña Network: Ver requests HTTP
#    - Pestaña Console: Ver logs y errores

# 4. Seguir la guía paso a paso
#    Archivo: tests/GUIA_TESTING_FRONTEND_SECRETARIA.md
```

**Duración estimada:** 30-45 minutos

### FASE 4: Verificación de Integridad de Datos

```sql
-- 1. Verificar que los datos de prueba se guardaron
SELECT * FROM secretaria_flujos_tipos 
WHERE nombre LIKE '%Test%';

-- 2. Verificar triggers funcionaron
SELECT paso_actual, progreso_porcentaje 
FROM secretaria_documentos 
WHERE titulo LIKE '%Test%';

-- 3. Verificar historial se registró
SELECT * FROM secretaria_documentos_historial 
ORDER BY created_at DESC LIMIT 5;

-- 4. Verificar vistas funcionan
SELECT * FROM v_secretaria_pendientes_aprobacion;
```

---

## 🐛 PROBLEMAS CONOCIDOS Y SOLUCIONES

### Problema 1: Error 503 - Servidor iniciándose

**Síntoma:**
```
HTTP 503: "Nuxt dev server is starting..."
```

**Solución:**
- Esperar 10-15 segundos adicionales
- El servidor Nuxt tarda en cargar todos los módulos
- Volver a ejecutar el test cuando veas: "✔ Nuxt dev server started"

---

### Problema 2: Error de conexión a MySQL

**Síntoma:**
```
ERROR 1045 (28000): Access denied for user 'root'@'localhost'
```

**Solución:**
```bash
# Verificar credenciales en .env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=tu_contraseña
DB_NAME=hsmaqp

# O conectar manualmente
mysql -u root -p
```

---

### Problema 3: Tablas ya existen

**Síntoma:**
```
ERROR 1050 (42S01): Table 'secretaria_campos_personalizados' already exists
```

**Solución:**
- El script usa `CREATE TABLE IF NOT EXISTS`
- Es seguro ejecutar múltiples veces
- Para empezar de cero:
```sql
DROP TABLE IF EXISTS secretaria_campos_documentos;
DROP TABLE IF EXISTS secretaria_campos_personalizados;
-- ... etc
```

---

### Problema 4: CORS en desarrollo

**Síntoma:**
```
CORS error: No 'Access-Control-Allow-Origin' header
```

**Solución:**
- En desarrollo, Nuxt maneja CORS automáticamente
- Asegurarse de que el request vaya a `http://localhost:3000`
- No usar `127.0.0.1` ni otras IPs

---

## 📈 MÉTRICAS DE CALIDAD ESPERADAS

### Cobertura de Código

- **Backend Endpoints:** 100% (35/35)
- **Composables:** 100% (8/8)
- **Páginas Vue:** 100% (4/4)
- **Métodos CRUD:** 100%

### Tasa de Éxito

- **Objetivo Mínimo:** 90% de tests pasando
- **Objetivo Ideal:** 95%+ de tests pasando
- **Crítico:** 80%+ para considerar producción

### Tiempo de Respuesta

| Endpoint | Tiempo Esperado | Tiempo Máximo |
|----------|----------------|---------------|
| GET listar | < 100ms | < 300ms |
| GET por ID | < 50ms | < 150ms |
| POST crear | < 200ms | < 500ms |
| PUT actualizar | < 200ms | < 500ms |
| DELETE eliminar | < 100ms | < 300ms |
| POST upload | < 2s | < 5s |

---

## ✅ CHECKLIST PRE-PRODUCCIÓN

Antes de llevar a producción, verificar:

### Base de Datos
- [ ] Script SQL ejecutado sin errores
- [ ] Todas las tablas existen
- [ ] Triggers funcionan correctamente
- [ ] Vistas retornan datos correctos
- [ ] Foreign keys validados
- [ ] Índices creados
- [ ] Datos iniciales cargados

### Backend
- [ ] Todos los endpoints responden 200/201
- [ ] Validaciones de campos funcionan
- [ ] Errores retornan códigos HTTP correctos
- [ ] Responses tienen estructura consistente
- [ ] No hay SQL injections posibles
- [ ] Autenticación implementada (si aplica)
- [ ] Rate limiting configurado (si aplica)

### Frontend
- [ ] Todas las páginas cargan sin errores 404
- [ ] Loading states se muestran
- [ ] Errores se manejan gracefully
- [ ] Datos se persisten en BD
- [ ] Navegación funciona correctamente
- [ ] Formularios validan campos
- [ ] Subida de archivos funciona
- [ ] Progress bars se actualizan

### Integración
- [ ] Frontend llama a endpoints correctos
- [ ] Datos se mapean correctamente
- [ ] Triggers actualizan progreso automáticamente
- [ ] Historial se registra correctamente
- [ ] Firmas se guardan correctamente
- [ ] Adjuntos se suben y descargan

### Performance
- [ ] Queries optimizados con índices
- [ ] Sin queries N+1
- [ ] Carga de página < 2 segundos
- [ ] Time to Interactive < 3 segundos
- [ ] Lighthouse score > 80

---

## 🚀 PRÓXIMOS PASOS

1. **Inmediato:** Ejecutar script SQL en base de datos
2. **Después:** Ejecutar testing automatizado de backend
3. **Luego:** Realizar testing manual de frontend
4. **Finalmente:** Verificar integridad de datos en BD

### Después del Testing

Si todos los tests pasan (>90%):
1. Documentar cualquier bug encontrado
2. Fix de bugs críticos
3. Re-testing de funcionalidades corregidas
4. Preparar deployment a staging
5. User Acceptance Testing (UAT)
6. Deployment a producción

Si tests fallan (<90%):
1. Documentar errores detalladamente
2. Priorizar bugs críticos
3. Implementar fixes
4. Re-ejecutar tests
5. Repetir hasta alcanzar >90%

---

## 📞 SOPORTE

**Documentación Relacionada:**
- `/FASE_5_COMPLETADA_INTEGRACION_VUE.md` - Resumen de integración
- `/VERIFICACION_INTEGRACION_SECRETARIA.md` - Mapeo completo
- `/tests/GUIA_TESTING_FRONTEND_SECRETARIA.md` - Guía manual

**Archivos de Testing:**
- `/tests/secretaria-backend-test.mjs` - Script automatizado
- `/scripts/db/secretaria_schema_updates.sql` - Script SQL

---

## 📅 HISTORIAL DE VERSIONES

| Versión | Fecha | Cambios |
|---------|-------|---------|
| 1.0.0-beta | 26/10/2025 | Versión inicial de testing |
|  |  | - Script automatizado backend creado |
|  |  | - Guía manual frontend creada |
|  |  | - Script SQL completado |

---

**FIN DEL REPORTE**
