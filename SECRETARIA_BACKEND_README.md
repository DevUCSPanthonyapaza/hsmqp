# 📋 MÓDULO DE SECRETARÍA - BACKEND INTEGRADO

## 📊 Resumen del Análisis

He analizado la estructura de la base de datos existente y el frontend del módulo de secretaría. A continuación, detallo las nuevas tablas creadas y los endpoints desarrollados.

---

## 🗄️ ESTRUCTURA DE BASE DE DATOS

### Tablas Creadas

#### 1. **secretaria_flujos_tipos**
Define los tipos de flujos documentales (Requerimientos de Compra, Eventos, etc.)

**Campos principales:**
- `id`, `codigo`, `nombre`, `descripcion`
- `icono`, `color` (para UI)
- `pasos_cantidad`, `requiere_aprobacion`
- `activo` (soft delete)

#### 2. **secretaria_flujos_pasos**
Los pasos de cada flujo documental ordenados

**Campos principales:**
- `flujo_tipo_id` (FK)
- `orden`, `nombre`, `descripcion`
- `rol_responsable`, `accion_requerida`
- `dias_estimados`, `requiere_firma`

#### 3. **secretaria_documentos_tipos**
Tipos de documentos que se emiten (Solicitud de Compra, Memorándum, etc.)

**Campos principales:**
- `codigo`, `nombre`, `descripcion`
- `requiere_firma`, `requiere_aprobacion`
- `dias_vigencia` (NULL = sin vencimiento)

#### 4. **secretaria_documentos**
Tabla principal de documentos

**Campos principales:**
- `codigo` (generado automáticamente)
- `flujo_tipo_id`, `documento_tipo_id`
- `titulo`, `descripcion`
- `estado` (borrador, en_proceso, pendiente, aprobado, rechazado, completado, cancelado)
- `prioridad` (baja, media, alta, urgente)
- `paso_actual`, `progreso_porcentaje`
- `fecha_inicio`, `fecha_requerida`, `fecha_completado`
- `solicitante_id`, `responsable_actual_id`

#### 5. **secretaria_documentos_campos**
Campos dinámicos de cada documento según el flujo

**Estructura:**
- `documento_id` (FK)
- `campo_nombre`, `campo_label`, `campo_tipo`
- `campo_valor` (almacenado como TEXT/JSON)

#### 6. **secretaria_documentos_adjuntos**
Archivos adjuntos a documentos

**Campos:**
- `documento_id` (FK)
- `nombre_archivo`, `nombre_original`, `ruta_archivo`
- `tipo_mime`, `tamano_bytes`
- `es_requerido`

#### 7. **secretaria_documentos_historial**
Auditoría de cambios

**Registra:**
- Acción realizada
- Usuario, fecha, IP
- Estado anterior y nuevo
- Comentarios

#### 8. **secretaria_documentos_firmas**
Firmas digitales

**Datos:**
- Firmante (ID, nombre, cargo)
- Firma imagen, hash
- IP, user agent, fecha

#### 9. **secretaria_documentos_aprobaciones**
Aprobaciones/Rechazos

**Información:**
- Aprobador
- Acción (aprobar, rechazar, observar)
- Motivo, recomendaciones

#### 10. **secretaria_documentos_notificaciones**
Notificaciones enviadas

**Control de:**
- Destinatario, email
- Tipo de notificación
- Estado (leído, enviado)

#### 11-13. **Tablas específicas por flujo**
- `secretaria_requerimientos_compra`
- `secretaria_eventos`
- `secretaria_ingresos_hermanos`

#### 14. **secretaria_estadisticas**
Métricas agregadas por fecha

---

## 🔌 ENDPOINTS CREADOS

### 📂 Tipos de Flujo

#### `GET /api/secretaria/flujos/tipos`
Obtener todos los tipos de flujo
```typescript
// Response
{
  success: true,
  data: [
    {
      id: "uuid",
      codigo: "REQ-COMP",
      nombre: "Requerimientos de Compra",
      descripcion: "...",
      icono: "pi pi-shopping-cart",
      color: "green",
      activo: 1,
      pasos_cantidad: 6
    }
  ]
}
```

#### `GET /api/secretaria/flujos/tipos/:id`
Obtener flujo específico con sus pasos

#### `POST /api/secretaria/flujos/tipos`
Crear nuevo tipo de flujo
```typescript
// Body
{
  nombre: string,
  descripcion: string,
  icono?: string,
  color?: string,
  pasos_cantidad?: number
}
```

#### `PUT /api/secretaria/flujos/tipos/:id`
Actualizar tipo de flujo

#### `DELETE /api/secretaria/flujos/tipos/:id`
Eliminar tipo de flujo (valida que no tenga documentos)

---

### 📄 Documentos

#### `GET /api/secretaria/documentos`
Obtener documentos con filtros
```typescript
// Query params
{
  estado?: string,
  prioridad?: string,
  flujo_tipo_id?: string,
  solicitante_id?: string,
  responsable_id?: string,
  buscar?: string,
  orden?: string,
  dir?: 'ASC' | 'DESC',
  limit?: number,
  offset?: number
}
```

#### `GET /api/secretaria/documentos/:id`
Obtener documento completo (incluye campos, adjuntos, historial, firmas, aprobaciones)

#### `POST /api/secretaria/documentos`
Crear nuevo documento
```typescript
// Body
{
  flujo_tipo_id: string,
  titulo: string,
  descripcion?: string,
  prioridad?: 'baja' | 'media' | 'alta' | 'urgente',
  fecha_requerida?: Date,
  campos?: Array<{
    nombre: string,
    label: string,
    tipo: string,
    valor: any
  }>
}
```

#### `POST /api/secretaria/documentos/:id/aprobar`
Aprobar documento
```typescript
// Body
{
  motivo?: string,
  recomendaciones?: string
}
```

---

### 📋 Tipos de Documento

#### `GET /api/secretaria/documentos/tipos`
Obtener todos los tipos de documento

#### `POST /api/secretaria/documentos/tipos`
Crear tipo de documento

#### `PUT /api/secretaria/documentos/tipos/:id`
Actualizar tipo de documento

#### `DELETE /api/secretaria/documentos/tipos/:id`
Eliminar tipo de documento

---

### 📊 Estadísticas

#### `GET /api/secretaria/estadisticas`
Dashboard con métricas
```typescript
// Response
{
  success: true,
  data: {
    resumen: {
      total: number,
      en_proceso: number,
      pendientes: number,
      completados: number,
      urgentes: number
    },
    flujos: Array,
    actividad_reciente: Array,
    metricas: {
      tiempo_promedio_dias: number,
      tasa_completado: number
    }
  }
}
```

---

## 🎨 COMPOSABLE FRONTEND

### `useSecretaria()`

Creado en `/app/composables/useSecretaria.ts`

**Métodos disponibles:**

```typescript
const {
  // Tipos de flujo
  getTiposFlujo,
  getTipoFlujo,
  crearTipoFlujo,
  actualizarTipoFlujo,
  eliminarTipoFlujo,
  
  // Documentos
  getDocumentos,
  getDocumento,
  crearDocumento,
  aprobarDocumento,
  rechazarDocumento,
  firmarDocumento,
  observarDocumento,
  
  // Estadísticas
  getEstadisticas,
  
  // Tipos de documento
  getTiposDocumento,
  crearTipoDocumento,
  actualizarTipoDocumento,
  eliminarTipoDocumento
} = useSecretaria()
```

---

## 🚀 INSTALACIÓN Y CONFIGURACIÓN

### 1. Ejecutar Script SQL

```bash
# Conectarse a MySQL
mysql -u root -p sistema_hsma

# Ejecutar el script
source scripts/secretaria_tables.sql
```

O usando un cliente MySQL:
```bash
mysql -u root -p sistema_hsma < scripts/secretaria_tables.sql
```

### 2. Verificar Tablas Creadas

```sql
SHOW TABLES LIKE 'secretaria_%';
```

Deberías ver 14 tablas nuevas.

### 3. Verificar Datos Iniciales

```sql
SELECT * FROM secretaria_flujos_tipos;
SELECT * FROM secretaria_documentos_tipos;
```

---

## 🔧 INTEGRACIÓN CON FRONTEND

### Ejemplo: Dashboard

```vue
<script setup>
const { getEstadisticas } = useSecretaria()

const stats = ref(null)
const loading = ref(true)

onMounted(async () => {
  try {
    const response = await getEstadisticas()
    if (response.success) {
      stats.value = response.data
    }
  } catch (error) {
    console.error('Error:', error)
  } finally {
    loading.value = false
  }
})
</script>
```

### Ejemplo: Listar Documentos

```vue
<script setup>
const { getDocumentos } = useSecretaria()

const documentos = ref([])

const cargarDocumentos = async () => {
  const response = await getDocumentos({
    estado: 'en_proceso',
    limit: 10,
    orden: 'fecha_inicio',
    dir: 'DESC'
  })
  
  if (response.success) {
    documentos.value = response.data
  }
}

onMounted(() => cargarDocumentos())
</script>
```

### Ejemplo: Crear Documento

```vue
<script setup>
const { crearDocumento } = useSecretaria()

const form = ref({
  flujo_tipo_id: '',
  titulo: '',
  descripcion: '',
  prioridad: 'media',
  campos: []
})

const guardar = async () => {
  try {
    const response = await crearDocumento(form.value)
    if (response.success) {
      alert('Documento creado: ' + response.data.codigo)
      navigateTo(`/secretaria/documentos/${response.data.id}`)
    }
  } catch (error) {
    alert('Error: ' + error.message)
  }
}
</script>
```

---

## 📝 NOTAS IMPORTANTES

### 1. Dependencias Requeridas

Asegúrate de tener instalado en tu `package.json`:

```json
{
  "dependencies": {
    "uuid": "^9.0.0"
  }
}
```

### 2. Middleware de Autenticación

Los endpoints asumen que existe `event.context.user` con:
```typescript
{
  id: string,
  name: string,
  email: string,
  cargo?: string
}
```

Si no existe, debes adaptarlo según tu sistema de auth.

### 3. Manejo de Archivos

Para subir adjuntos, necesitarás implementar:

```typescript
// server/api/secretaria/documentos/[id]/adjuntos.post.ts
import { writeFile } from 'fs/promises'

export default defineEventHandler(async (event) => {
  const files = await readMultipartFormData(event)
  // Procesar y guardar archivos
  // Insertar en secretaria_documentos_adjuntos
})
```

### 4. Generación de Códigos

Los códigos se generan automáticamente con el formato:
- `DOC-2024-0001`, `DOC-2024-0002`, etc.
- `REQ-COMP-2024-0001` para requerimientos
- `EVT-2024-0001` para eventos

Puedes personalizar el prefix en `crearDocumento`.

---

## ✅ VALIDACIONES IMPLEMENTADAS

- ✅ Verificar que flujo/documento existe antes de eliminar
- ✅ Validar que no tenga dependencias antes de borrar
- ✅ Generación automática de códigos únicos
- ✅ Registros de auditoría en historial
- ✅ Soft delete con campo `activo`
- ✅ Paginación en listados
- ✅ Filtros avanzados en búsquedas

---

## 🐛 TESTING

### Probar endpoints con cURL

```bash
# Obtener tipos de flujo
curl http://localhost:3000/api/secretaria/flujos/tipos

# Crear documento
curl -X POST http://localhost:3000/api/secretaria/documentos \
  -H "Content-Type: application/json" \
  -d '{
    "flujo_tipo_id": "uuid-aqui",
    "titulo": "Compra de Equipos",
    "descripcion": "Solicitud de compra urgente"
  }'

# Obtener estadísticas
curl http://localhost:3000/api/secretaria/estadisticas
```

---

## 🔄 PRÓXIMOS PASOS

1. **Implementar endpoints faltantes:**
   - `POST /api/secretaria/documentos/:id/rechazar`
   - `POST /api/secretaria/documentos/:id/firmar`
   - `POST /api/secretaria/documentos/:id/observar`
   - `POST /api/secretaria/documentos/:id/adjuntos`

2. **Notificaciones:**
   - Implementar envío de emails
   - Notificaciones en tiempo real con WebSockets

3. **Reportes:**
   - Generar PDFs de documentos
   - Exportar a Excel

4. **Búsqueda avanzada:**
   - Implementar filtros complejos
   - Búsqueda por rango de fechas

---

## 📞 SOPORTE

Si encuentras errores o necesitas ayuda:

1. Verificar logs del servidor: `npm run dev`
2. Verificar consola del navegador
3. Revisar tabla `audit_logs` para auditoría
4. Verificar conexión a base de datos

---

## 📄 LICENCIA

Este módulo es parte del sistema HSMA - Hermandad del Señor de los Milagros de Arequipa.

Desarrollado por: Anthony Jhon
Fecha: Octubre 2025
Versión: 1.0.0
