# ANÁLISIS DETALLADO DEL MÓDULO DE SECRETARÍA

## FECHA DE ANÁLISIS
26 de octubre de 2025

---

## 1. PÁGINAS ANALIZADAS

### 1.1 PlantillaFlujos.vue
**Ubicación**: `/app/pages/secretaria/PlantillaFlujos.vue`

**Campos identificados**:
```typescript
// Tipos de Flujo (flowTypes)
- id: number
- icon: string (emoji)
- name: string
- description: string
- approval: string[] (roles)
- active: boolean
- documents: string[]
- sequence: { name: string, role: string }[]

// Tipos de Documento (documentTypes)
- id: number
- icon: string (emoji)
- name: string
- description: string
- flowType: string
- attachments: { id: number, name: string, required: boolean }[]
- fields: string[]

// Campos Personalizados (customFields)
- id: number
- name: string
- label: string
- type: string ('text' | 'number' | 'currency' | 'date' | 'select')
- required: boolean
- usedIn: string[]
- options?: string[] (para tipo 'select')
- validation: { minLength?: number, maxLength?: number }

// Configuración General (generalConfig)
- notifications: { email: boolean, reminders: boolean, delays: boolean }
- timeLimits: { maxStepTime: number, reminderBeforeDue: number }
- roles: { id: number, name: string, description: string, users: number }[]
- reports: { autoGenerate: boolean, frequency: string, schedule: string }
```

### 1.2 activos/index.vue
**Ubicación**: `/app/pages/secretaria/activos/index.vue`

**Campos identificados**:
```typescript
// Flujos Activos (allFlows)
- id: number
- title: string
- type: string ('document' | 'purchase' | 'membership' | 'event' | 'maintenance')
- description: string
- status: string ('En Revisión' | 'Cotización' | 'En Proceso' | 'Planificación' | 'Pendiente')
- priority: string ('URGENTE' | 'ALTA' | 'MEDIA')
- dueDate: string (fecha)
- requester: string
- documents: number (cantidad)
- progress: number (0-100)
- requiresApproval: boolean
- isUrgent: boolean
- createdAt: string (fecha)

// Actividades Recientes (recentActivities)
- id: number
- title: string
- description: string
- type: string ('membership' | 'approval' | 'reminder' | 'correspondence')
- timestamp: Date
- read: boolean
- flowId: number

// Aprobaciones Pendientes (pendingApprovals)
- id: number
- type: string
- title: string
- requester: string
- date: string
- priority: string ('ALTA' | 'URGENTE')

// Documentos Urgentes (urgentDocuments)
- id: number
- name: string
- dueDate: string
- status: string
- flowId: number
```

### 1.3 activos/nuevo.vue
**Ubicación**: `/app/pages/secretaria/activos/nuevo.vue`

**Campos identificados**:
```typescript
// ProcessForm
- name: string
- description: string
- priority: 'low' | 'medium' | 'high' | 'urgent'
- category: string
- observations: string
- specificData: {
    hermanoName?: string
    dni?: string
    phone?: string
    cuadrilla?: string
    producto?: string
    presupuesto?: string
    justificacion?: string
    eventName?: string
    eventDate?: string
    lugar?: string
    asistentes?: number
    periodo?: string
    tipoSolicitud?: string
    detallesSolicitud?: string
}

// ProcessTemplate
- id: number
- name: string
- description: string
- icon: string (emoji)
- duration: string
- steps: ProcessStep[]
- category: string

// ProcessStep
- name: string
- role: string
- duration?: number

// RequiredDocument
- name: string
- mandatory: boolean
```

### 1.4 activos/[id].vue
**Ubicación**: `/app/pages/secretaria/activos/[id].vue`

**Campos identificados**:
```typescript
// activeProcess
- id: string
- title: string
- type: 'hermano' | 'compra' | ...
- status: 'needs_approval' | 'in_progress' | 'completed'
- specificData: {
    hermanoName?: string
    dni?: string
    // ...otros campos según tipo
}
- currentStep: number
- totalSteps: number
- timeline: Array<{
    step: number
    name: string
    status: 'completed' | 'in_progress' | 'pending'
    date?: string
    user?: string
}>
- documents: Array<{
    id: string
    name: string
    type: string
    uploadedBy: string
    uploadedAt: string
    status: 'pending' | 'approved' | 'rejected'
}>
```

### 1.5 activos/documentos/nuevo.vue
**Ubicación**: `/app/pages/secretaria/activos/documentos/nuevo.vue`

**Campos identificados**:
```typescript
// DocumentForm
- name: string
- type: string
- description: string
- processId: string (opcional)
- step: string (opcional)
- file: File | null
- requiresSignature: boolean
- isConfidential: boolean
- approvers: Array<{ role: string, action: 'review' | 'sign' }>

// Process
- id: string
- title: string
- type: string
- status: string
```

### 1.6 activos/documentos/[id].vue
**Ubicación**: `/app/pages/secretaria/activos/documentos/[id].vue`

**Campos identificados**: (similar a documento nuevo pero en modo vista)

### 1.7 activos/documentos/firmar/[id].vue
**Ubicación**: `/app/pages/secretaria/activos/documentos/firmar/[id].vue`

**Campos identificados**:
```typescript
// Document
- id: string
- name: string
- processName: string

// UserInfo
- name: string
- role: string
- ip: string

// Signature Data
- selectedMethod: 'draw' | 'upload'
- signatureDataURL: string | null
- uploadedSignature: string | null
- timestamp: Date
- certificateHash: string
```

---

## 2. COMPONENTES ANALIZADOS

### 2.1 DocumentModal.vue
**Campos**:
- name, description, icon, flowType
- attachments[], fields[]

### 2.2 FieldModal.vue
**Campos**:
- name, label, type, required
- usedIn[] (documentos asociados)
- options[] (para tipo select)
- validation: { minLength, maxLength }

### 2.3 FlowModal.vue
**Campos**:
- name, description, icon, active
- approval[] (roles)
- sequence[] (pasos del flujo)

---

## 3. COMPARACIÓN CON BASE DE DATOS

### 3.1 TABLAS RELACIONADAS EXISTENTES

#### secretaria_flujos_tipos
```sql
- id (char)
- codigo (varchar)
- nombre (varchar)
- descripcion (text)
- icono (varchar) ✓
- color (varchar)
- orden_display (int)
- activo (tinyint) ✓
- pasos_cantidad (int)
- requiere_aprobacion (tinyint)
- created_at, updated_at
```

**COHERENCIA**: ✅ Alineado
**FALTANTES**: 
- `icon` (emoji) → usar campo `icono` existente
- `approval_roles` → falta campo o tabla relacional

#### secretaria_documentos_tipos
```sql
- id (char)
- codigo (varchar)
- nombre (varchar) ✓
- descripcion (text) ✓
- color (varchar)
- requiere_firma (tinyint)
- requiere_aprobacion (tinyint)
- dias_vigencia (int)
- activo (tinyint)
- created_at, updated_at
```

**COHERENCIA**: ✅ Parcialmente alineado
**FALTANTES**:
- `flujo_tipo_id` (relación con flujos)
- `icono` (para emoji)

#### secretaria_flujos_pasos
```sql
- id (char)
- flujo_tipo_id (char) ✓
- orden (int) ✓
- nombre (varchar) ✓
- descripcion (text)
- rol_responsable (varchar) ✓
- accion_requerida (text)
- dias_estimados (int)
- permite_delegacion (tinyint)
- requiere_firma (tinyint)
- activo (tinyint)
- created_at, updated_at
```

**COHERENCIA**: ✅ Excelente alineación

#### secretaria_documentos
```sql
- id (char)
- codigo (varchar)
- flujo_tipo_id (char) ✓
- documento_tipo_id (char) ✓
- titulo (varchar) ✓
- descripcion (text) ✓
- estado (enum) ✓
- prioridad (enum) ✓
- paso_actual (int) ✓
- progreso_porcentaje (decimal)
- fecha_inicio (date)
- fecha_requerida (date)
- fecha_completado (datetime)
- solicitante_id, solicitante_nombre
- responsable_actual_id, responsable_actual_nombre
- created_by, created_at, updated_at
```

**COHERENCIA**: ✅ Excelente alineación

#### secretaria_documentos_adjuntos
```sql
- id (char)
- documento_id (char) ✓
- nombre_archivo (varchar) ✓
- nombre_original (varchar)
- ruta_archivo (varchar) ✓
- tipo_mime (varchar)
- tamano_bytes (bigint)
- es_requerido (tinyint)
- uploaded_by (char)
- created_at
```

**COHERENCIA**: ✅ Excelente alineación

#### secretaria_documentos_firmas
```sql
- id (char)
- documento_id (char) ✓
- paso_numero (int)
- firmante_id (char) ✓
- firmante_nombre (varchar) ✓
- firmante_cargo (varchar)
- firma_imagen (text) ✓
- firma_hash (varchar) ✓
- certificado_valido (tinyint)
- ip_address (varchar) ✓
- user_agent (text) ✓
- comentarios (text)
- fecha_firma (datetime) ✓
- created_at
```

**COHERENCIA**: ✅ Excelente alineación

#### secretaria_documentos_campos
```sql
- id (char)
- documento_id (char)
- campo_nombre (varchar) ✓
- campo_label (varchar) ✓
- campo_tipo (varchar) ✓
- campo_valor (text)
- campo_orden (int)
- created_at, updated_at
```

**COHERENCIA**: ✅ Buena alineación
**FALTANTES**: 
- Necesitamos tabla para definir campos personalizados globales

---

## 4. TABLAS FALTANTES / MODIFICACIONES REQUERIDAS

### 4.1 NUEVA TABLA: secretaria_campos_personalizados
**Propósito**: Gestionar campos personalizados reutilizables

```sql
CREATE TABLE IF NOT EXISTS secretaria_campos_personalizados (
    id CHAR(36) PRIMARY KEY,
    codigo VARCHAR(50) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    label VARCHAR(100) NOT NULL,
    tipo ENUM('text', 'number', 'currency', 'date', 'datetime', 'select', 'textarea', 'email', 'phone', 'file') NOT NULL,
    requerido TINYINT(1) DEFAULT 0,
    opciones JSON NULL COMMENT 'Para campos tipo select',
    validacion JSON NULL COMMENT '{"minLength": 5, "maxLength": 100, "pattern": "regex"}',
    orden_display INT DEFAULT 0,
    activo TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### 4.2 NUEVA TABLA: secretaria_campos_documentos
**Propósito**: Relación muchos a muchos entre campos y tipos de documento

```sql
CREATE TABLE IF NOT EXISTS secretaria_campos_documentos (
    id CHAR(36) PRIMARY KEY,
    campo_id CHAR(36) NOT NULL,
    documento_tipo_id CHAR(36) NOT NULL,
    requerido_override TINYINT(1) NULL COMMENT 'Sobrescribe el requerido del campo',
    orden INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (campo_id) REFERENCES secretaria_campos_personalizados(id) ON DELETE CASCADE,
    FOREIGN KEY (documento_tipo_id) REFERENCES secretaria_documentos_tipos(id) ON DELETE CASCADE,
    UNIQUE KEY uk_campo_documento (campo_id, documento_tipo_id)
);
```

### 4.3 NUEVA TABLA: secretaria_flujos_aprobadores
**Propósito**: Definir roles que deben aprobar cada tipo de flujo

```sql
CREATE TABLE IF NOT EXISTS secretaria_flujos_aprobadores (
    id CHAR(36) PRIMARY KEY,
    flujo_tipo_id CHAR(36) NOT NULL,
    rol_id CHAR(36) NOT NULL,
    orden INT NOT NULL,
    requerido TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (flujo_tipo_id) REFERENCES secretaria_flujos_tipos(id) ON DELETE CASCADE,
    FOREIGN KEY (rol_id) REFERENCES roles(id) ON DELETE CASCADE,
    UNIQUE KEY uk_flujo_rol_orden (flujo_tipo_id, rol_id, orden)
);
```

### 4.4 MODIFICACIÓN: secretaria_documentos_tipos
**Agregar columnas faltantes**:

```sql
ALTER TABLE secretaria_documentos_tipos 
ADD COLUMN icono VARCHAR(10) NULL COMMENT 'Emoji o clase de icono' AFTER nombre,
ADD COLUMN flujo_tipo_id CHAR(36) NULL AFTER codigo,
ADD CONSTRAINT fk_doc_tipo_flujo FOREIGN KEY (flujo_tipo_id) 
    REFERENCES secretaria_flujos_tipos(id) ON DELETE SET NULL;
```

### 4.5 NUEVA TABLA: secretaria_documentos_tipos_anexos
**Propósito**: Definir anexos requeridos por tipo de documento

```sql
CREATE TABLE IF NOT EXISTS secretaria_documentos_tipos_anexos (
    id CHAR(36) PRIMARY KEY,
    documento_tipo_id CHAR(36) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT NULL,
    obligatorio TINYINT(1) DEFAULT 1,
    tipo_archivo VARCHAR(100) NULL COMMENT 'Extensiones permitidas: pdf,jpg,png',
    tamano_maximo INT NULL COMMENT 'En KB',
    orden INT DEFAULT 0,
    activo TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (documento_tipo_id) REFERENCES secretaria_documentos_tipos(id) ON DELETE CASCADE
);
```

### 4.6 NUEVA TABLA: configuracion_sistema_secretaria
**Propósito**: Configuraciones específicas del módulo

```sql
CREATE TABLE IF NOT EXISTS configuracion_sistema_secretaria (
    id CHAR(36) PRIMARY KEY,
    clave VARCHAR(100) NOT NULL UNIQUE,
    valor TEXT NULL,
    tipo_dato ENUM('boolean', 'integer', 'string', 'json') DEFAULT 'string',
    descripcion TEXT NULL,
    categoria VARCHAR(50) NOT NULL COMMENT 'notifications, timeLimits, reports, etc.',
    es_editable TINYINT(1) DEFAULT 1,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    updated_by CHAR(36) NULL,
    FOREIGN KEY (updated_by) REFERENCES users(id) ON DELETE SET NULL
);
```

---

## 5. RESUMEN DE COHERENCIA

### ✅ BUENA COHERENCIA
- **secretaria_documentos**: Excelente mapeo con los datos del frontend
- **secretaria_documentos_firmas**: Perfecto para el sistema de firmas
- **secretaria_flujos_pasos**: Totalmente alineado
- **secretaria_documentos_adjuntos**: Alineado con sistema de uploads

### ⚠️ REQUIERE AJUSTES
- **secretaria_flujos_tipos**: Falta relación con roles aprobadores
- **secretaria_documentos_tipos**: Falta icono y relación con flujos
- **Campos personalizados**: No existe estructura para definirlos globalmente

### ❌ TABLAS FALTANTES
1. `secretaria_campos_personalizados`
2. `secretaria_campos_documentos`
3. `secretaria_flujos_aprobadores`
4. `secretaria_documentos_tipos_anexos`
5. `configuracion_sistema_secretaria`

---

## 6. MAPEO FRONTEND ↔ BACKEND

### PlantillaFlujos.vue
```
flowTypes → secretaria_flujos_tipos + secretaria_flujos_aprobadores
documentTypes → secretaria_documentos_tipos + secretaria_campos_documentos
customFields → secretaria_campos_personalizados
generalConfig → configuracion_sistema_secretaria
```

### activos/index.vue
```
allFlows → secretaria_documentos (vista de procesos activos)
recentActivities → secretaria_documentos_historial
pendingApprovals → secretaria_documentos (WHERE estado = 'pendiente')
```

### activos/nuevo.vue
```
ProcessForm → secretaria_documentos + secretaria_documentos_campos
ProcessTemplate → secretaria_flujos_tipos
RequiredDocuments → secretaria_documentos_tipos_anexos
```

### activos/[id].vue
```
activeProcess → secretaria_documentos (JOIN completo)
timeline → secretaria_documentos_historial
documents → secretaria_documentos_adjuntos
```

### documentos/firmar/[id].vue
```
Document → secretaria_documentos
Signature → secretaria_documentos_firmas
UserInfo → users + colegiado_auth
```

---

## 7. ENDPOINTS REQUERIDOS

### API de Flujos
```
GET    /api/secretaria/flujos-tipos
GET    /api/secretaria/flujos-tipos/:id
POST   /api/secretaria/flujos-tipos
PUT    /api/secretaria/flujos-tipos/:id
DELETE /api/secretaria/flujos-tipos/:id
GET    /api/secretaria/flujos-tipos/:id/pasos
```

### API de Documentos Tipos
```
GET    /api/secretaria/documentos-tipos
GET    /api/secretaria/documentos-tipos/:id
POST   /api/secretaria/documentos-tipos
PUT    /api/secretaria/documentos-tipos/:id
DELETE /api/secretaria/documentos-tipos/:id
```

### API de Campos Personalizados
```
GET    /api/secretaria/campos-personalizados
GET    /api/secretaria/campos-personalizados/:id
POST   /api/secretaria/campos-personalizados
PUT    /api/secretaria/campos-personalizados/:id
DELETE /api/secretaria/campos-personalizados/:id
```

### API de Documentos (Procesos)
```
GET    /api/secretaria/documentos              # Lista con filtros
GET    /api/secretaria/documentos/:id          # Detalle completo
POST   /api/secretaria/documentos              # Crear proceso
PUT    /api/secretaria/documentos/:id          # Actualizar
DELETE /api/secretaria/documentos/:id          # Eliminar
POST   /api/secretaria/documentos/:id/avanzar  # Avanzar paso
GET    /api/secretaria/documentos/:id/historial
POST   /api/secretaria/documentos/:id/adjuntos
DELETE /api/secretaria/documentos/:id/adjuntos/:adjuntoId
```

### API de Firmas
```
GET    /api/secretaria/documentos/:id/firmar   # Obtener info para firmar
POST   /api/secretaria/documentos/:id/firmar   # Guardar firma
GET    /api/secretaria/documentos/:id/firmas   # Listar firmas
```

### API de Configuración
```
GET    /api/secretaria/configuracion
PUT    /api/secretaria/configuracion
GET    /api/secretaria/estadisticas
```

---

## 8. PLAN DE IMPLEMENTACIÓN

### FASE 1: Base de Datos
1. Ejecutar sentencias SQL para crear tablas faltantes
2. Ejecutar ALTER TABLE para modificaciones
3. Insertar datos de configuración por defecto
4. Crear índices para optimización

### FASE 2: Backend - Flujos y Plantillas
1. Crear controladores para flujos-tipos
2. Crear controladores para documentos-tipos
3. Crear controladores para campos-personalizados
4. Implementar validaciones

### FASE 3: Backend - Documentos y Procesos
1. Crear controladores para documentos (procesos activos)
2. Implementar sistema de adjuntos con upload
3. Implementar sistema de firmas digitales
4. Crear sistema de notificaciones

### FASE 4: Frontend - Conexión
1. Reemplazar datos mock en PlantillaFlujos.vue
2. Reemplazar datos mock en index.vue
3. Reemplazar datos mock en nuevo.vue
4. Implementar sistema de firmas en firmar/[id].vue

### FASE 5: Pruebas
1. Pruebas unitarias de endpoints
2. Pruebas de integración frontend-backend
3. Pruebas de flujo completo
4. Pruebas de seguridad y permisos

---

## 9. CONSIDERACIONES ADICIONALES

### Seguridad
- Validar permisos por rol en cada endpoint
- Cifrar firmas digitales
- Validar tamaño y tipo de archivos
- Sanitizar inputs

### Performance
- Implementar paginación en listados
- Usar eager loading para relaciones
- Cachear configuración del sistema
- Optimizar queries con índices

### UX/UI
- Mantener datos simulados como fallback
- Implementar loading states
- Mostrar mensajes de error claros
- Confirmaciones para acciones destructivas

---

**Documento generado**: 26/10/2025
**Autor**: Sistema de Análisis
**Versión**: 1.0
