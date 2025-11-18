# 🎯 GUÍA RÁPIDA DE TESTING - MÓDULO SECRETARÍA

**Fecha:** 26 de octubre de 2025  
**Sistema:** HSMAQP - Sistema de Secretaría  
**Estado:** Testing en Progreso ⏳

---

## 📋 RESUMEN DEL PROCESO

Se ha completado la integración completa del módulo de secretaría (Fases 1-5) y ahora estamos en **Fase 6: Testing**. Este documento es una guía rápida para ejecutar todos los tests.

---

## ✅ HERRAMIENTAS CREADAS

| Herramienta | Ubicación | Descripción |
|-------------|-----------|-------------|
| **Script SQL** | `/scripts/db/secretaria_schema_updates.sql` | 10 tablas + triggers + vistas |
| **Test Backend** | `/tests/secretaria-backend-test.mjs` | Testing automatizado de 35 endpoints |
| **Script Runner** | `/tests/run-backend-tests.sh` | Ejecuta tests con NVM automáticamente |
| **Guía Frontend** | `/tests/GUIA_TESTING_FRONTEND_SECRETARIA.md` | Testing manual paso a paso |
| **Reporte** | `/REPORTE_TESTING_SECRETARIA.md` | Documentación completa |

---

## 🚀 PASO 1: EJECUTAR SCRIPT SQL

```bash
# Opción A: Desde terminal
mysql -u root -p hsmaqp < scripts/db/secretaria_schema_updates.sql

# Opción B: Desde MySQL CLI
mysql -u root -p
USE hsmaqp;
SOURCE /ruta/completa/scripts/db/secretaria_schema_updates.sql;
```

**¿Qué hace?**
- ✅ Crea 10 tablas nuevas
- ✅ Inserta 15 configuraciones del sistema
- ✅ Inserta 16 campos personalizados
- ✅ Crea 2 triggers automáticos
- ✅ Crea 3 vistas para reportes
- ✅ Añade índices optimizados

**Verificación:**
```sql
-- Ver tablas creadas
SHOW TABLES LIKE 'secretaria_%';

-- Ver datos iniciales
SELECT COUNT(*) FROM configuracion_sistema_secretaria;
-- Debe retornar 15

SELECT COUNT(*) FROM secretaria_campos_personalizados;
-- Debe retornar 16
```

---

## 🚀 PASO 2: INICIAR SERVIDOR NUXT

```bash
# Terminal 1: Iniciar servidor
source "$HOME/.nvm/nvm.sh"
nvm use default
cd /Users/anthonyjhon/Downloads/Desarrollos/HSMAQP/sistema_hsma
npm run dev
```

**Esperar a ver:**
```
✔ Local:    http://localhost:3000/
✔ Network:  http://192.168.43.125:3000/
```

**⚠️ IMPORTANTE:** Dejar esta terminal abierta con el servidor corriendo.

---

## 🚀 PASO 3: TESTING AUTOMATIZADO DE BACKEND

### Opción A: Script Automático (Recomendado) ✨

```bash
# Terminal 2: Ejecutar tests
cd /Users/anthonyjhon/Downloads/Desarrollos/HSMAQP/sistema_hsma
bash tests/run-backend-tests.sh
```

**Este script hace todo automático:**
1. ✅ Carga NVM
2. ✅ Configura Node.js
3. ✅ Espera a que el servidor esté listo (hasta 30 intentos)
4. ✅ Ejecuta todos los tests
5. ✅ Muestra reporte final con colores

### Opción B: Manual

```bash
# Terminal 2: Ejecutar tests manualmente
source "$HOME/.nvm/nvm.sh"
nvm use default
cd /Users/anthonyjhon/Downloads/Desarrollos/HSMAQP/sistema_hsma
node tests/secretaria-backend-test.mjs
```

### ¿Qué prueba?

**35 Endpoints REST organizados en 8 módulos:**

1. **Flujos-Tipos** (6 tests)
   - ✅ GET /api/secretaria/flujos-tipos
   - ✅ POST /api/secretaria/flujos-tipos
   - ✅ PUT /api/secretaria/flujos-tipos/:id
   - ✅ DELETE /api/secretaria/flujos-tipos/:id
   - ✅ PATCH /api/secretaria/flujos-tipos/:id/estado
   - ✅ GET /api/secretaria/flujos-tipos/activos

2. **Documentos-Tipos** (3 tests)
   - ✅ GET, POST, PUT

3. **Campos-Personalizados** (3 tests)
   - ✅ GET, POST, PUT

4. **Documentos** (5 tests)
   - ✅ GET con filtros
   - ✅ POST crear documento
   - ✅ POST avanzar paso
   - ✅ Verificar progreso automático

5. **Adjuntos** (2 tests)
   - ✅ GET, POST

6. **Firmas** (2 tests)
   - ✅ GET, POST firmar

7. **Estadísticas** (1 test)
   - ✅ GET dashboard completo

8. **Configuración** (2 tests)
   - ✅ GET, PUT

### Resultado Esperado:

```
================================================================================
  REPORTE FINAL DE TESTING
================================================================================

📊 Resultados Globales:
   Total de pruebas: 50+
   ✅ Exitosas: XX
   ❌ Fallidas: 0
   📈 Tasa de éxito: 100%

🎉 ¡TODOS LOS TESTS PASARON EXITOSAMENTE!
================================================================================
```

---

## 🚀 PASO 4: TESTING MANUAL DE FRONTEND

Abrir la guía completa:
```bash
open tests/GUIA_TESTING_FRONTEND_SECRETARIA.md
```

### Resumen Rápido:

#### 4.1 - PlantillaFlujos.vue (6 tests)
```
1. Navegar a http://localhost:3000/secretaria/PlantillaFlujos
2. Crear nuevo flujo "Test Flujo Manual"
3. Editar flujo
4. Crear tipo de documento
5. Crear campo personalizado
6. Actualizar configuración general
```

#### 4.2 - Dashboard activos/index.vue (5 tests)
```
1. Navegar a http://localhost:3000/secretaria/activos
2. Verificar estadísticas
3. Probar filtros rápidos
4. Probar filtros avanzados
5. Probar búsqueda
```

#### 4.3 - Wizard activos/nuevo.vue (5 tests)
```
1. Navegar a http://localhost:3000/secretaria/activos/nuevo
2. Seleccionar plantilla (Paso 1)
3. Personalizar flujo (Paso 2)
4. Llenar información (Paso 3)
5. Crear proceso (Paso 4)
```

#### 4.4 - Detalle activos/[id].vue (7 tests)
```
1. Ver detalle del documento creado
2. Verificar datos del formulario
3. Subir archivo adjunto (ver progress bar)
4. Avanzar paso del workflow
5. Verificar progreso se actualiza
6. Firmar documento (canvas)
7. Verificar historial
```

**Duración Total:** ~30-45 minutos

---

## 🚀 PASO 5: VERIFICACIÓN EN BASE DE DATOS

```sql
-- 1. Verificar que el flujo de prueba se creó
SELECT * FROM secretaria_flujos_tipos 
WHERE nombre LIKE '%Test%';

-- 2. Verificar documento creado
SELECT 
  d.id,
  d.codigo,
  d.titulo,
  d.estado,
  d.paso_actual,
  d.progreso_porcentaje,
  ft.nombre as flujo_nombre
FROM secretaria_documentos d
LEFT JOIN secretaria_flujos_tipos ft ON d.flujo_tipo_id = ft.id
WHERE d.titulo LIKE '%Test%';

-- 3. Verificar que el trigger actualizó el progreso
SELECT paso_actual, progreso_porcentaje 
FROM secretaria_documentos 
WHERE titulo LIKE '%Test%';
-- progreso_porcentaje = (paso_actual / total_pasos) * 100

-- 4. Verificar adjuntos
SELECT * FROM secretaria_documentos_adjuntos 
WHERE documento_id IN (
  SELECT id FROM secretaria_documentos WHERE titulo LIKE '%Test%'
);

-- 5. Verificar firmas
SELECT * FROM secretaria_documentos_firmas 
WHERE documento_id IN (
  SELECT id FROM secretaria_documentos WHERE titulo LIKE '%Test%'
);

-- 6. Verificar historial
SELECT * FROM secretaria_documentos_historial 
WHERE documento_id IN (
  SELECT id FROM secretaria_documentos WHERE titulo LIKE '%Test%'
)
ORDER BY created_at DESC;

-- 7. Verificar que las vistas funcionan
SELECT * FROM v_secretaria_pendientes_aprobacion LIMIT 5;
SELECT * FROM v_secretaria_documentos_resumen LIMIT 5;
SELECT * FROM v_secretaria_firmas_estadisticas LIMIT 5;
```

---

## 📊 CHECKLIST COMPLETO

### Pre-requisitos
- [x] Script SQL ejecutado
- [x] Servidor Nuxt iniciado (npm run dev)
- [x] NVM configurado
- [x] Node.js funcionando

### Backend
- [ ] Tests de Flujos-Tipos (6/6)
- [ ] Tests de Documentos-Tipos (3/3)
- [ ] Tests de Campos (3/3)
- [ ] Tests de Documentos (5/5)
- [ ] Tests de Adjuntos (2/2)
- [ ] Tests de Firmas (2/2)
- [ ] Tests de Estadísticas (1/1)
- [ ] Tests de Configuración (2/2)

### Frontend
- [ ] PlantillaFlujos.vue (6/6 tests)
- [ ] Dashboard activos/index.vue (5/5 tests)
- [ ] Wizard activos/nuevo.vue (5/5 tests)
- [ ] Detalle activos/[id].vue (7/7 tests)

### Base de Datos
- [ ] Tablas creadas correctamente (10 tablas)
- [ ] Triggers funcionando (2 triggers)
- [ ] Vistas ejecutables (3 vistas)
- [ ] Foreign keys válidos
- [ ] Datos iniciales cargados

---

## 🐛 SOLUCIÓN DE PROBLEMAS

### Problema: "NVM no encontrado"

```bash
# Solución: Cargar NVM manualmente
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use default
```

### Problema: "Servidor no disponible"

```bash
# Verificar que el servidor está corriendo
curl http://localhost:3000

# Si no responde, reiniciar servidor
# Ctrl+C en la terminal del servidor
npm run dev
```

### Problema: "Error de conexión MySQL"

```bash
# Verificar conexión
mysql -u root -p -e "SHOW DATABASES;"

# Verificar que la base hsmaqp existe
mysql -u root -p -e "USE hsmaqp; SHOW TABLES;"
```

### Problema: "Tests fallan con error 404"

**Causa:** Los endpoints backend no existen.

**Solución:**
```bash
# Verificar que los archivos existen
ls -la server/api/secretaria/flujos-tipos/

# Si no existen, los endpoints no se crearon en fases anteriores
# Necesitarás crearlos primero
```

---

## 📈 MÉTRICAS DE ÉXITO

Para considerar el testing **EXITOSO**, debe cumplir:

- ✅ **Backend:** Mínimo 90% de tests pasando (≥45/50 tests)
- ✅ **Frontend:** Todos los flujos principales funcionan
- ✅ **Base de Datos:** Triggers actualizan progreso automáticamente
- ✅ **Integración:** Datos del frontend se guardan en BD correctamente

---

## 📝 DESPUÉS DEL TESTING

Si los tests pasan (>90%):
1. ✅ Marcar Fase 6 como completada
2. 📋 Documentar cualquier bug menor encontrado
3. 🚀 Preparar deployment a staging
4. 👥 Realizar User Acceptance Testing (UAT)
5. 🎉 Deployment a producción

Si los tests fallan (<90%):
1. ❌ Documentar errores detalladamente
2. 🔧 Priorizar bugs críticos
3. 💻 Implementar fixes
4. 🔄 Re-ejecutar tests
5. 🔁 Repetir hasta alcanzar >90%

---

## 📚 DOCUMENTACIÓN ADICIONAL

- **Reporte Completo:** `/REPORTE_TESTING_SECRETARIA.md`
- **Guía Frontend:** `/tests/GUIA_TESTING_FRONTEND_SECRETARIA.md`
- **Script SQL:** `/scripts/db/secretaria_schema_updates.sql`
- **Fase 5 Completada:** `/FASE_5_COMPLETADA_INTEGRACION_VUE.md`

---

## 🎓 COMANDOS RÁPIDOS

```bash
# Ejecutar todo el testing (automático)
bash tests/run-backend-tests.sh

# Ver logs del servidor
# (en la terminal donde corre npm run dev)

# Ejecutar queries SQL de verificación
mysql -u root -p hsmaqp < verificacion.sql

# Ver tablas creadas
mysql -u root -p hsmaqp -e "SHOW TABLES LIKE 'secretaria_%';"

# Contar configuraciones iniciales
mysql -u root -p hsmaqp -e "SELECT COUNT(*) FROM configuracion_sistema_secretaria;"
```

---

## ✨ ESTADO ACTUAL

**Fecha:** 26 de octubre de 2025  
**Hora:** 7:53 PM  

- ✅ Script SQL preparado
- ✅ Tests backend creados
- ✅ Script runner con NVM creado
- ✅ Servidor Nuxt corriendo en http://localhost:3000
- ⏳ Testing backend ejecutándose...
- ⏳ Testing frontend pendiente
- ⏳ Verificación BD pendiente

---

**FIN DE LA GUÍA RÁPIDA**

---

## 💡 TIP FINAL

Para ver el progreso en tiempo real:

**Terminal 1:** Servidor Nuxt (ver requests entrantes)  
**Terminal 2:** Testing backend (ver tests ejecutándose)  
**Navegador:** DevTools Network (ver requests del frontend)  
**MySQL Workbench:** Ver datos insertándose en tiempo real

🎯 ¡Buena suerte con el testing!
