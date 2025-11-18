# DOCUMENTACIÓN DE ENDPOINTS - MÓDULO SECRETARÍA

## Estado de Implementación

### ✅ Completados
- GET /api/secretaria/flujos-tipos
- POST /api/secretaria/flujos-tipos

### 🚧 En Desarrollo
Los siguientes endpoints están pendientes de implementación según el plan de fases.

---

## ENDPOINTS IMPLEMENTADOS

### 1. Flujos Tipos

#### GET /api/secretaria/flujos-tipos
**Descripción**: Obtener listado de tipos de flujo

**Query Params**:
- `activo` (opcional): "true" | "false"
- `incluir_pasos` (opcional): "true" | "false"
- `incluir_aprobadores` (opcional): "true" | "false"

**Respuesta**:
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "icon": "🤵",
      "name": "Ingreso de Hermanos",
      "description": "Gestión del proceso de incorporación",
      "approval": ["Mayordomo", "Secretaria"],
      "active": true,
      "documents": 4,
      "sequence": [...]
    }
  ],
  "total": 3
}
```

#### POST /api/secretaria/flujos-tipos
**Descripción**: Crear nuevo tipo de flujo

**Body**:
```json
{
  "nombre": "Nuevo Flujo",
  "descripcion": "Descripción del flujo",
  "icon": "📋",
  "color": "blue",
  "sequence": [
    {
      "name": "Paso 1",
      "role": "secretaria",
      "duration": 3
    }
  ],
  "approval": ["Mayordomo", "Secretaria"]
}
```

---

## ENDPOINTS PENDIENTES (Plan de Implementación)

### FASE 1A: Completar Flujos-Tipos

#### PUT /api/secretaria/flujos-tipos/:id
- Actualizar tipo de flujo existente
- Actualizar pasos asociados
- Actualizar aprobadores

#### DELETE /api/secretaria/flujos-tipos/:id
- Eliminar tipo de flujo
- Validar que no tenga documentos activos

#### GET /api/secretaria/flujos-tipos/:id
- Obtener detalle completo de un flujo
- Incluir pasos y aprobadores

---

### FASE 1B: Documentos-Tipos

#### GET /api/secretaria/documentos-tipos
- Listar tipos de documento
- Filtros: flujo_tipo_id, activo
- Incluir: anexos requeridos, campos personalizados

#### POST /api/secretaria/documentos-tipos
- Crear tipo de documento
- Asociar a flujo
- Definir anexos requeridos

#### PUT /api/secretaria/documentos-tipos/:id
- Actualizar tipo de documento

#### DELETE /api/secretaria/documentos-tipos/:id
- Eliminar tipo de documento

---

### FASE 1C: Campos Personalizados

#### GET /api/secretaria/campos-personalizados
- Listar campos personalizados
- Filtros: tipo, activo

#### POST /api/secretaria/campos-personalizados
- Crear campo personalizado
- Validar tipo y opciones

#### PUT /api/secretaria/campos-personalizados/:id
- Actualizar campo

#### DELETE /api/secretaria/campos-personalizados/:id
- Eliminar si no está en uso

---

### FASE 1D: Configuración

#### GET /api/secretaria/configuracion
- Obtener todas las configuraciones
- Agrupar por categoría

#### PUT /api/secretaria/configuracion
- Actualizar múltiples configuraciones
- Validar es_editable

---

### FASE 2A: Documentos (Procesos Activos)

#### GET /api/secretaria/documentos
- Listar procesos activos
- Filtros: estado, prioridad, tipo, fecha
- Paginación
- Ordenamiento

#### POST /api/secretaria/documentos
- Crear nuevo proceso/documento
- Validar flujo y pasos
- Crear registros de historial

#### GET /api/secretaria/documentos/:id
- Obtener detalle completo
- Incluir: adjuntos, historial, firmas

#### PUT /api/secretaria/documentos/:id
- Actualizar documento
- Actualizar campos personalizados

#### DELETE /api/secretaria/documentos/:id
- Eliminar documento (soft delete)

#### POST /api/secretaria/documentos/:id/avanzar
- Avanzar al siguiente paso
- Validar requisitos del paso actual
- Notificar al siguiente responsable

---

### FASE 2B: Adjuntos

#### GET /api/secretaria/documentos/:id/adjuntos
- Listar adjuntos del documento

#### POST /api/secretaria/documentos/:id/adjuntos
- Subir nuevo adjunto
- Validar tipo y tamaño
- Almacenar en file system

#### DELETE /api/secretaria/documentos/:id/adjuntos/:adjuntoId
- Eliminar adjunto

---

### FASE 2C: Firmas

#### GET /api/secretaria/documentos/:id/firmar
- Obtener información para firmar
- Verificar permisos del usuario

#### POST /api/secretaria/documentos/:id/firmar
- Guardar firma digital
- Generar hash de certificación
- Registrar IP y timestamp

#### GET /api/secretaria/documentos/:id/firmas
- Listar todas las firmas del documento

---

### FASE 2D: Historial y Notificaciones

#### GET /api/secretaria/documentos/:id/historial
- Obtener historial de cambios

#### POST /api/secretaria/notificaciones/enviar
- Enviar notificación manual

---

### FASE 3: Estadísticas y Reportes

#### GET /api/secretaria/estadisticas
- Dashboard de estadísticas
- Documentos por estado
- Tiempos promedio
- Documentos atrasados

#### GET /api/secretaria/reportes/general
- Reporte general del sistema

#### GET /api/secretaria/reportes/flujo/:flujo_id
- Reporte específico de un flujo

---

## ESTRUCTURA DE RESPUESTAS ESTÁNDAR

### Éxito
```json
{
  "success": true,
  "data": {},
  "message": "Operación exitosa"
}
```

### Error
```json
{
  "success": false,
  "statusCode": 400,
  "statusMessage": "Error descriptivo",
  "data": {
    "message": "Detalles del error",
    "field": "campo_con_error"
  }
}
```

### Lista con Paginación
```json
{
  "success": true,
  "data": [],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```

---

## AUTENTICACIÓN Y PERMISOS

Todos los endpoints requieren:
1. **Autenticación**: Header `Authorization: Bearer <token>`
2. **Permisos**: Según rol del usuario

### Roles y Permisos
- **Mayordomo**: Acceso completo
- **Secretaria**: Crear, editar, eliminar documentos y flujos
- **Tesorero**: Ver documentos relacionados con finanzas
- **Hermano**: Solo ver sus propios documentos

---

## MANEJO DE ERRORES

### Códigos HTTP
- `200`: OK
- `201`: Created
- `400`: Bad Request (validación)
- `401`: Unauthorized
- `403`: Forbidden (permisos)
- `404`: Not Found
- `409`: Conflict (duplicado)
- `500`: Internal Server Error

---

## SIGUIENTE PASO

Completar la implementación de:
1. ✅ GET /api/secretaria/flujos-tipos
2. ✅ POST /api/secretaria/flujos-tipos
3. ⏳ PUT /api/secretaria/flujos-tipos/:id
4. ⏳ DELETE /api/secretaria/flujos-tipos/:id
5. ⏳ GET /api/secretaria/flujos-tipos/:id

Luego continuar con documentos-tipos y campos personalizados.
