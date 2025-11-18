# 🧪 GUÍA DE TESTING MANUAL DEL FRONTEND - MÓDULO SECRETARÍA

**Fecha:** 26 de octubre de 2025  
**Módulo:** Sistema de Secretaría - HSMAQP  
**Propósito:** Testing manual de las 4 páginas Vue integradas

---

## 📋 PRE-REQUISITOS

Antes de comenzar el testing, asegúrate de:

1. ✅ **Base de datos configurada:**
   ```bash
   mysql -u root -p hsmaqp < scripts/db/secretaria_schema_updates.sql
   ```

2. ✅ **Servidor en ejecución:**
   ```bash
   npm run dev
   # Servidor debe estar en http://localhost:3000
   ```

3. ✅ **Datos iniciales cargados:**
   - Campos personalizados (nombre_completo, dni, email, etc.)
   - Configuración del sistema
   - Al menos 1 usuario en la tabla `users`

4. ✅ **Navegador con DevTools:**
   - Abrir Chrome/Firefox DevTools (F12)
   - Pestaña Network para ver requests
   - Pestaña Console para ver logs

---

## 🎯 TEST 1: PLANTILLA FLUJOS - /secretaria/PlantillaFlujos

### Objetivo
Verificar que la página de configuración carga y permite gestionar flujos, documentos tipos y campos personalizados.

### Pasos de Testing

#### 1.1 - Navegación y Carga Inicial

**Acción:**
1. Navegar a `http://localhost:3000/secretaria/PlantillaFlujos`
2. Observar el spinner de carga
3. Esperar a que carguen los datos

**Resultado Esperado:**
- ✅ Página carga sin errores 404
- ✅ Se muestra spinner mientras carga
- ✅ Después de cargar, se muestran 4 pestañas: "Tipos de Flujo", "Tipos de Documento", "Campos Personalizados", "Configuración General"
- ✅ En DevTools Network, ver requests:
  - `GET /api/secretaria/flujos-tipos` (200 OK)
  - `GET /api/secretaria/documentos-tipos` (200 OK)
  - `GET /api/secretaria/campos-personalizados` (200 OK)
  - `GET /api/secretaria/configuracion` (200 OK)

**Verificar en Console:**
- ❌ No debe haber errores rojos
- ⚠️ Warnings son aceptables

---

#### 1.2 - Crear Nuevo Flujo

**Acción:**
1. Click en pestaña "Tipos de Flujo"
2. Click en botón "+ Nuevo Flujo"
3. Rellenar formulario:
   - **Nombre:** "Test Flujo Manual"
   - **Descripción:** "Flujo creado durante testing manual"
   - **Icono:** Seleccionar emoji 🧪
   - **Activo:** Marcar checkbox
4. Click en "Agregar Paso":
   - **Paso 1:** "Solicitud Inicial" - Rol: "Solicitante"
   - **Paso 2:** "Revisión Administrativa" - Rol: "Administrador"
   - **Paso 3:** "Aprobación Final" - Rol: "Tesorero"
5. Click en "Guardar Flujo"

**Resultado Esperado:**
- ✅ Modal se cierra
- ✅ Aparece alerta de éxito: "✅ Flujo guardado exitosamente"
- ✅ El nuevo flujo aparece en la lista
- ✅ En DevTools Network:
  - `POST /api/secretaria/flujos-tipos` (201 Created)
  - Response contiene `{ id: "...", nombre: "Test Flujo Manual", ... }`
- ✅ Se recarga la lista automáticamente

**Verificar en Base de Datos:**
```sql
SELECT * FROM secretaria_flujos_tipos 
WHERE nombre = 'Test Flujo Manual';
-- Debe existir 1 registro
```

---

#### 1.3 - Editar Flujo

**Acción:**
1. Click en botón "Editar" (✏️) del flujo recién creado
2. Cambiar nombre a: "Test Flujo Manual Editado"
3. Cambiar estado a "Inactivo" (desmarcar checkbox)
4. Click en "Guardar Flujo"

**Resultado Esperado:**
- ✅ Modal se cierra
- ✅ Alerta de éxito
- ✅ Nombre actualizado en la lista
- ✅ Badge cambia de "Activo" (verde) a "Inactivo" (gris)
- ✅ En DevTools Network:
  - `PUT /api/secretaria/flujos-tipos/{id}` (200 OK)

---

#### 1.4 - Crear Tipo de Documento

**Acción:**
1. Click en pestaña "Tipos de Documento"
2. Click en "+ Nuevo Documento"
3. Rellenar formulario:
   - **Flujo Asociado:** Seleccionar "Test Flujo Manual Editado"
   - **Código:** "DOC_TEST_001"
   - **Nombre:** "Documento de Prueba"
   - **Icono:** 📄
   - **Descripción:** "Tipo de documento para testing"
   - **Requiere Aprobación:** Marcar checkbox
4. En sección "Campos Requeridos", seleccionar:
   - ✅ nombre_completo
   - ✅ dni
   - ✅ email
5. Click en "Guardar Documento"

**Resultado Esperado:**
- ✅ Modal se cierra
- ✅ Alerta de éxito
- ✅ Nuevo tipo de documento aparece en la lista
- ✅ En DevTools Network:
  - `POST /api/secretaria/documentos-tipos` (201 Created)

---

#### 1.5 - Crear Campo Personalizado

**Acción:**
1. Click en pestaña "Campos Personalizados"
2. Click en "+ Nuevo Campo"
3. Rellenar formulario:
   - **Código:** "test_observaciones"
   - **Nombre:** "observaciones_test"
   - **Label:** "Observaciones de Prueba"
   - **Tipo:** Seleccionar "textarea"
   - **Requerido:** Marcar checkbox
   - **Placeholder:** "Ingrese sus observaciones"
   - **Descripción:** "Campo de texto largo para observaciones"
   - **Orden:** 100
4. Click en "Guardar Campo"

**Resultado Esperado:**
- ✅ Modal se cierra
- ✅ Alerta de éxito
- ✅ Nuevo campo aparece en la lista
- ✅ En DevTools Network:
  - `POST /api/secretaria/campos-personalizados` (201 Created)

---

#### 1.6 - Actualizar Configuración General

**Acción:**
1. Click en pestaña "Configuración General"
2. En sección "Notificaciones":
   - Marcar "Enviar notificaciones por email"
   - Marcar "Enviar recordatorios"
3. En sección "Límites de Tiempo":
   - Cambiar "Tiempo máximo por paso" a 5 días
4. En sección "Seguridad":
   - Cambiar "Tamaño máximo de archivo" a 5120 KB
5. Click en "Guardar Todos los Cambios"

**Resultado Esperado:**
- ✅ Alerta de éxito
- ✅ En DevTools Network:
  - `PUT /api/secretaria/configuracion` (200 OK)

**Verificar en Base de Datos:**
```sql
SELECT * FROM configuracion_sistema_secretaria 
WHERE clave = 'timeLimits.maxStepTime';
-- valor debe ser '5'
```

---

## 🎯 TEST 2: DASHBOARD - /secretaria/activos

### Objetivo
Verificar que el dashboard muestra estadísticas en tiempo real y los filtros funcionan.

### Pasos de Testing

#### 2.1 - Carga del Dashboard

**Acción:**
1. Navegar a `http://localhost:3000/secretaria/activos`
2. Observar la carga de datos

**Resultado Esperado:**
- ✅ Spinner de carga inicial
- ✅ 4 tarjetas de estadísticas en la parte superior:
  - Total de Procesos
  - En Proceso
  - Pendientes
  - Completados
- ✅ Tabla con lista de procesos
- ✅ En DevTools Network:
  - `GET /api/secretaria/documentos` (200 OK)
  - `GET /api/secretaria/estadisticas/dashboard` (200 OK)

---

#### 2.2 - Verificar Estadísticas

**Acción:**
1. Observar los números en las tarjetas superiores
2. Comparar con la tabla de procesos

**Resultado Esperado:**
- ✅ El número "Total de Procesos" coincide con el total de filas en la tabla
- ✅ Los badges de estado (En Proceso, Pendiente, etc.) suman correctamente
- ✅ Los gráficos (si existen) muestran datos coherentes

---

#### 2.3 - Probar Filtros Rápidos

**Acción:**
1. Click en botón "Todos"
2. Observar la tabla
3. Click en botón "En Proceso"
4. Observar cambios en la tabla
5. Click en "Pendientes"
6. Click en "Completados"

**Resultado Esperado:**
- ✅ Al cambiar filtro, la tabla se actualiza
- ✅ En DevTools Network, ver nuevos requests:
  - `GET /api/secretaria/documentos?estado=en_proceso`
  - `GET /api/secretaria/documentos?estado=pendiente`
- ✅ Solo se muestran procesos del estado seleccionado
- ✅ El contador de resultados es correcto

---

#### 2.4 - Probar Filtros Avanzados

**Acción:**
1. Click en "Filtros Avanzados"
2. Rellenar:
   - **Estado:** Seleccionar "En Proceso"
   - **Prioridad:** Seleccionar "Alta"
   - **Fecha desde:** Seleccionar fecha de hace 1 mes
   - **Fecha hasta:** Seleccionar fecha de hoy
3. Click en "Aplicar Filtros"

**Resultado Esperado:**
- ✅ Tabla se actualiza con procesos filtrados
- ✅ En DevTools Network:
  - `GET /api/secretaria/documentos?estado=en_proceso&prioridad=alta&fecha_desde=...`
- ✅ Resultados coinciden con los filtros aplicados

---

#### 2.5 - Probar Búsqueda

**Acción:**
1. En el campo de búsqueda, escribir: "Test"
2. Observar resultados

**Resultado Esperado:**
- ✅ Tabla filtra en tiempo real
- ✅ Solo muestra procesos con "Test" en el título o código
- ✅ Búsqueda es case-insensitive

---

## 🎯 TEST 3: WIZARD DE CREACIÓN - /secretaria/activos/nuevo

### Objetivo
Completar el wizard de 4 pasos y crear un nuevo documento/proceso.

### Pasos de Testing

#### 3.1 - Carga de Plantillas

**Acción:**
1. Navegar a `http://localhost:3000/secretaria/activos/nuevo`
2. Observar la carga de plantillas

**Resultado Esperado:**
- ✅ Spinner de carga
- ✅ Se muestran tarjetas de plantillas de flujo
- ✅ Aparece el flujo "Test Flujo Manual Editado" creado anteriormente
- ✅ Existe opción "Proceso Personalizado" al final
- ✅ En DevTools Network:
  - `GET /api/secretaria/flujos-tipos/activos` (200 OK)

---

#### 3.2 - PASO 1: Seleccionar Plantilla

**Acción:**
1. Click en la tarjeta "Test Flujo Manual Editado"
2. Observar que se marca como seleccionada
3. Click en botón "Siguiente"

**Resultado Esperado:**
- ✅ Tarjeta se marca con borde de color
- ✅ Botón "Siguiente" se habilita
- ✅ Avanza al Paso 2

---

#### 3.3 - PASO 2: Personalizar Flujo

**Acción:**
1. Verificar que se muestran los 3 pasos del flujo:
   - Solicitud Inicial
   - Revisión Administrativa
   - Aprobación Final
2. Dejar los pasos como están (o editarlos si se desea)
3. Click en "Siguiente"

**Resultado Esperado:**
- ✅ Se muestran los pasos correctamente
- ✅ Los pasos son editables
- ✅ Avanza al Paso 3

---

#### 3.4 - PASO 3: Información del Proceso

**Acción:**
1. Rellenar formulario:
   - **Nombre del Proceso:** "Solicitud de Compra Test"
   - **Descripción:** "Proceso creado durante testing manual del frontend"
   - **Prioridad:** Seleccionar "Alta"
   - **Fecha Requerida:** Seleccionar fecha de dentro de 7 días
2. En sección "Datos Específicos":
   - **Nombre Completo:** "Juan Pérez Testing"
   - **DNI:** "12345678"
   - **Email:** "juan.perez@test.com"
3. En "Observaciones":
   - "Este es un proceso de prueba para validar la integración"
4. Click en "Siguiente"

**Resultado Esperado:**
- ✅ Todos los campos se validan correctamente
- ✅ Si falta un campo requerido, muestra error
- ✅ Avanza al Paso 4

---

#### 3.5 - PASO 4: Resumen y Creación

**Acción:**
1. Revisar el resumen mostrado
2. Verificar que todos los datos son correctos:
   - Nombre del proceso
   - Descripción
   - Prioridad
   - Pasos del flujo
   - Datos del formulario
3. Click en "Crear Proceso"

**Resultado Esperado:**
- ✅ Muestra confirmación: "¿Deseas crear este proceso?"
- ✅ Al confirmar, muestra loading
- ✅ En DevTools Network:
  - `POST /api/secretaria/documentos` (201 Created)
  - Response: `{ id: "...", codigo: "PROC-2024-...", ... }`
- ✅ Redirecciona a `/secretaria/activos/{id}` (página de detalle)
- ✅ Muestra alerta de éxito

**Verificar en Base de Datos:**
```sql
SELECT * FROM secretaria_documentos 
WHERE titulo = 'Solicitud de Compra Test';
-- Debe existir 1 registro con estado='borrador', paso_actual=1
```

---

## 🎯 TEST 4: DETALLE DE DOCUMENTO - /secretaria/activos/[id]

### Objetivo
Verificar que se puede ver el detalle, subir archivos y avanzar pasos del workflow.

### Pasos de Testing

#### 4.1 - Carga del Documento

**Acción:**
1. Estar en la página de detalle (redireccionado del wizard)
2. Observar la carga de datos

**Resultado Esperado:**
- ✅ Spinner de carga inicial
- ✅ Se muestra el header con:
  - Código del proceso (ej: PROC-2024-001)
  - Título: "Solicitud de Compra Test"
  - Badge de estado: "Borrador"
  - Badge de prioridad: "Alta" (rojo)
- ✅ Progreso del workflow: Paso 1 de 3 (33%)
- ✅ Barra de progreso muestra 33%
- ✅ En DevTools Network:
  - `GET /api/secretaria/documentos/{id}` (200 OK)
  - `GET /api/secretaria/documentos/{id}/adjuntos` (200 OK)
  - `GET /api/secretaria/documentos/{id}/firmas` (200 OK)

---

#### 4.2 - Visualizar Datos del Documento

**Acción:**
1. Scroll down para ver todas las secciones
2. Verificar secciones:
   - Información General
   - Datos del Formulario
   - Documentos Adjuntos
   - Aprobadores
   - Historial de Actividades

**Resultado Esperado:**
- ✅ Datos del formulario muestran:
  - Nombre Completo: Juan Pérez Testing
  - DNI: 12345678
  - Email: juan.perez@test.com
- ✅ Lista de aprobadores muestra los 3 pasos con roles
- ✅ Historial muestra: "Proceso creado" con timestamp

---

#### 4.3 - Subir Archivo Adjunto

**Acción:**
1. Scroll a sección "Documentos Adjuntos"
2. Click en botón "+ Subir Documento"
3. Rellenar modal:
   - **Tipo:** Seleccionar "Comprobante"
   - **Nombre:** "Comprobante de Pago Test"
   - **Archivo:** Seleccionar un archivo PDF o imagen
4. Click en "Subir"

**Resultado Esperado:**
- ✅ Aparece barra de progreso: 0% → 100%
- ✅ Durante la subida, el botón muestra "Subiendo..." y está deshabilitado
- ✅ En DevTools Network:
  - `POST /api/secretaria/documentos/{id}/adjuntos` (201 Created)
  - Request es multipart/form-data con el archivo
- ✅ Modal se cierra
- ✅ Alerta de éxito
- ✅ El nuevo adjunto aparece en la lista con:
  - Nombre del archivo
  - Tipo: Comprobante
  - Tamaño del archivo
  - Botón de descarga
  - Botón de eliminar

**Verificar en Base de Datos:**
```sql
SELECT * FROM secretaria_documentos_adjuntos 
WHERE documento_id = '{id}' AND nombre_archivo LIKE '%Test%';
-- Debe existir 1 registro
```

---

#### 4.4 - Avanzar Paso del Workflow

**Acción:**
1. En la sección de workflow, verificar que el Paso 1 está activo
2. Click en botón "Avanzar Paso" o "Completar Paso"
3. En modal de confirmación:
   - **Comentario:** "Paso 1 completado durante testing"
   - **Datos Adicionales (opcional):** Dejar vacío
4. Click en "Confirmar"

**Resultado Esperado:**
- ✅ Modal se cierra
- ✅ Loading mientras se procesa
- ✅ En DevTools Network:
  - `POST /api/secretaria/documentos/{id}/avanzar` (200 OK)
- ✅ Alerta de éxito: "Paso avanzado correctamente"
- ✅ La página se actualiza:
  - Paso 1 marcado como completado ✅
  - Paso 2 ahora está activo
  - Barra de progreso: 66%
  - Progreso muestra: Paso 2 de 3
- ✅ En historial aparece: "Paso avanzado a: Revisión Administrativa"

**Verificar en Base de Datos:**
```sql
SELECT paso_actual, progreso_porcentaje, estado 
FROM secretaria_documentos 
WHERE id = '{id}';
-- paso_actual debe ser 2
-- progreso_porcentaje debe ser 66 (o 67)
-- estado puede cambiar a 'en_proceso'
```

---

#### 4.5 - Verificar Triggers de BD

**Acción:**
1. Verificar en la BD que el trigger actualizó automáticamente el progreso

**SQL a Ejecutar:**
```sql
-- Verificar que el trigger funcionó
SELECT * FROM secretaria_documentos_historial 
WHERE documento_id = '{id}' 
ORDER BY created_at DESC;
-- Debe haber un registro con accion='cambio_estado' o 'avanzar_paso'

-- Verificar progreso
SELECT 
  paso_actual,
  progreso_porcentaje,
  (SELECT pasos_cantidad FROM secretaria_flujos_tipos WHERE id = flujo_tipo_id) as total_pasos
FROM secretaria_documentos 
WHERE id = '{id}';
-- progreso_porcentaje debe ser (paso_actual / total_pasos) * 100
```

**Resultado Esperado:**
- ✅ Historial tiene registro del cambio
- ✅ Progreso calculado correctamente por el trigger

---

#### 4.6 - Probar Botón de Retroceder

**Acción:**
1. Si existe botón "Retroceder Paso" o similar, hacer click
2. Confirmar

**Resultado Esperado:**
- ✅ Paso actual vuelve a 1
- ✅ Progreso vuelve a 33%
- ✅ Request en Network: `POST /api/secretaria/documentos/{id}/retroceder` (si existe)

---

#### 4.7 - Firmar Documento

**Acción:**
1. Scroll a sección "Firmas"
2. Click en "Firmar Documento"
3. En modal:
   - **Tipo de Firma:** Seleccionar "Digital"
   - **Cargo:** "Responsable de Testing"
   - **Dibujar firma en canvas:** Hacer garabato con el mouse
4. Click en "Firmar"

**Resultado Esperado:**
- ✅ Canvas permite dibujar
- ✅ Botón "Limpiar" borra el canvas
- ✅ Al firmar, muestra loading
- ✅ En DevTools Network:
  - `POST /api/secretaria/documentos/{id}/firmar` (201 Created)
  - Request body contiene firma_base64 (imagen en base64)
- ✅ Modal se cierra
- ✅ Alerta de éxito
- ✅ La firma aparece en la lista con:
  - Imagen de la firma (miniatura)
  - Nombre del firmante
  - Cargo
  - Fecha y hora
  - Badge "Verificada" o "Pendiente"

**Verificar en Base de Datos:**
```sql
SELECT * FROM secretaria_documentos_firmas 
WHERE documento_id = '{id}';
-- Debe existir 1 registro con firma_base64 no null
```

---

## 🎯 TEST 5: TESTING DE ERRORES

### Objetivo
Verificar que el sistema maneja correctamente los errores.

### Pasos de Testing

#### 5.1 - Error de Validación

**Acción:**
1. En el wizard de creación, intentar avanzar sin llenar campos requeridos
2. Intentar crear un flujo sin nombre

**Resultado Esperado:**
- ✅ Muestra mensajes de error en los campos
- ✅ No permite avanzar
- ✅ Alerta: "Por favor complete todos los campos requeridos"

---

#### 5.2 - Error de Conexión

**Acción:**
1. Detener el servidor Nuxt: Ctrl+C en terminal
2. En el navegador, intentar crear un flujo
3. Reiniciar el servidor

**Resultado Esperado:**
- ✅ Muestra alerta de error: "Error de conexión con el servidor"
- ✅ En console: Error de network
- ✅ No crashea la aplicación
- ✅ Al reiniciar servidor y recargar página, funciona normal

---

#### 5.3 - Recurso No Encontrado

**Acción:**
1. Navegar a una URL inválida: `http://localhost:3000/secretaria/activos/99999999`

**Resultado Esperado:**
- ✅ Muestra página de error 404
- ✅ O muestra mensaje: "Documento no encontrado"
- ✅ Opción para volver al dashboard

---

## 📊 VERIFICACIÓN EN BASE DE DATOS

Después de completar todos los tests, ejecutar estas queries para verificar la integridad de los datos:

```sql
-- 1. Verificar que el flujo se creó
SELECT * FROM secretaria_flujos_tipos 
WHERE nombre LIKE '%Test Flujo Manual%';

-- 2. Verificar que el documento tipo se creó
SELECT * FROM secretaria_documentos_tipos 
WHERE codigo = 'DOC_TEST_001';

-- 3. Verificar que el campo personalizado se creó
SELECT * FROM secretaria_campos_personalizados 
WHERE codigo = 'test_observaciones';

-- 4. Verificar que el documento se creó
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
WHERE d.titulo = 'Solicitud de Compra Test';

-- 5. Verificar adjuntos
SELECT * FROM secretaria_documentos_adjuntos 
WHERE documento_id IN (
  SELECT id FROM secretaria_documentos 
  WHERE titulo = 'Solicitud de Compra Test'
);

-- 6. Verificar firmas
SELECT * FROM secretaria_documentos_firmas 
WHERE documento_id IN (
  SELECT id FROM secretaria_documentos 
  WHERE titulo = 'Solicitud de Compra Test'
);

-- 7. Verificar historial
SELECT * FROM secretaria_documentos_historial 
WHERE documento_id IN (
  SELECT id FROM secretaria_documentos 
  WHERE titulo = 'Solicitud de Compra Test'
)
ORDER BY created_at DESC;

-- 8. Verificar configuración actualizada
SELECT * FROM configuracion_sistema_secretaria 
WHERE clave IN ('timeLimits.maxStepTime', 'security.maxFileSize');

-- 9. Verificar integridad de foreign keys
SELECT 
  TABLE_NAME,
  CONSTRAINT_NAME,
  REFERENCED_TABLE_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'hsmaqp'
AND TABLE_NAME LIKE 'secretaria_%'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- 10. Verificar que las vistas funcionan
SELECT * FROM v_secretaria_pendientes_aprobacion LIMIT 5;
SELECT * FROM v_secretaria_documentos_resumen LIMIT 5;
```

---

## ✅ CHECKLIST FINAL

Marcar cada ítem después de probarlo:

### PlantillaFlujos.vue
- [ ] Carga de datos inicial funciona
- [ ] Crear nuevo flujo funciona
- [ ] Editar flujo funciona
- [ ] Eliminar flujo funciona (si existe botón)
- [ ] Cambiar estado activo/inactivo funciona
- [ ] Crear tipo de documento funciona
- [ ] Crear campo personalizado funciona
- [ ] Actualizar configuración general funciona
- [ ] Loading states se muestran correctamente
- [ ] Errores se manejan correctamente

### activos/index.vue (Dashboard)
- [ ] Estadísticas se cargan correctamente
- [ ] Números coinciden con la realidad
- [ ] Filtros rápidos funcionan
- [ ] Filtros avanzados funcionan
- [ ] Búsqueda funciona
- [ ] Tabla muestra datos correctos
- [ ] Badges de estado son correctos
- [ ] Click en una fila navega al detalle

### activos/nuevo.vue (Wizard)
- [ ] Plantillas se cargan correctamente
- [ ] Paso 1: Selección de plantilla funciona
- [ ] Paso 2: Personalización de flujo funciona
- [ ] Paso 3: Formulario de datos funciona
- [ ] Paso 4: Resumen es correcto
- [ ] Creación de documento funciona
- [ ] Redirección al detalle funciona
- [ ] Validaciones de campos funcionan

### activos/[id].vue (Detalle)
- [ ] Carga de documento funciona
- [ ] Datos del formulario se muestran correctos
- [ ] Lista de aprobadores es correcta
- [ ] Subir adjunto funciona
- [ ] Progress bar de upload funciona
- [ ] Lista de adjuntos se actualiza
- [ ] Avanzar paso funciona
- [ ] Progreso se actualiza automáticamente
- [ ] Historial muestra los cambios
- [ ] Firmar documento funciona
- [ ] Canvas de firma funciona

### Base de Datos
- [ ] Todas las tablas existen
- [ ] Foreign keys están correctos
- [ ] Triggers funcionan (progreso automático)
- [ ] Vistas retornan datos
- [ ] Índices existen
- [ ] Configuración inicial cargada
- [ ] Campos personalizados cargados

---

## 🐛 REGISTRO DE ERRORES ENCONTRADOS

Documentar aquí cualquier error encontrado durante el testing:

### Error #1
- **Fecha:** _____
- **Página:** _____
- **Descripción:** _____
- **Pasos para reproducir:** _____
- **Error en Console:** _____
- **Estado:** [ ] Pendiente [ ] Resuelto

### Error #2
- **Fecha:** _____
- **Página:** _____
- **Descripción:** _____
- **Pasos para reproducir:** _____
- **Error en Console:** _____
- **Estado:** [ ] Pendiente [ ] Resuelto

---

## 📈 REPORTE DE TESTING

Después de completar todos los tests, completar este reporte:

**Fecha de Testing:** _____________  
**Tester:** _____________  
**Navegador:** _____________  
**Versión:** _____________

**Resultados:**
- Total de tests: ___ / ___
- Tests exitosos: ___
- Tests fallidos: ___
- Tasa de éxito: ___%

**Comentarios Generales:**
_____________________________________________
_____________________________________________
_____________________________________________

**Recomendaciones:**
_____________________________________________
_____________________________________________
_____________________________________________

---

**FIN DE LA GUÍA DE TESTING**
