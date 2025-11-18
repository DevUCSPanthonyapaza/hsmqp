# Documentación de Endpoints - Módulo de Egresos

## Resumen Ejecutivo

Se han creado y actualizado **11 endpoints backend** para completar el módulo de egresos, incluyendo:
- ✅ CRUD completo de categorías de egresos (5 endpoints nuevos)
- ✅ Actualización de solicitudes con flujo wizard (1 endpoint mejorado)
- ✅ Conversión de solicitud a egreso (1 endpoint nuevo)
- ✅ Estadísticas mejoradas con datos de solicitudes (1 endpoint mejorado)
- ✅ Composable frontend useSolicitudesEgreso.ts (nuevo)

---

## 📊 Estructura de la Base de Datos

### Tablas Principales Involucradas:

1. **egreso** - Egresos/facturas pagadas o por pagar
2. **egreso_categorias** - Categorías de gastos (NUEVA GESTIÓN)
3. **egreso_solicitudes** - Solicitudes de aprobación de gastos
4. **egreso_solicitudes_documentos** - Documentos adjuntos a solicitudes
5. **pago_egreso** - Pagos realizados a egresos
6. **proveedor** - Proveedores de servicios/productos
7. **detalle_egreso** - Detalles/ítems de cada egreso

---

## 🔗 Endpoints Creados/Actualizados

### 1. **Categorías de Egresos** (NUEVO - 5 endpoints)

#### `GET /api/egresos/categorias`
**Descripción:** Listar categorías de egreso con filtros y paginación.

**Query Parameters:**
```typescript
{
  tipo_gasto?: 'corriente' | 'capital' | 'extraordinario' | 'formacion' | 'comunicacion'
  activo?: boolean
  requiere_aprobacion?: boolean
  search?: string
  page?: number
  limit?: number
}
```

**Response:**
```typescript
{
  success: true,
  message: 'Categorías de egreso obtenidas exitosamente',
  data: [
    {
      id: string,
      codigo: string,
      nombre: string,
      tipo_gasto: string,
      descripcion?: string,
      color: string,
      requiere_aprobacion: boolean,
      monto_maximo_sin_aprobacion: number,
      activo: boolean,
      created_at: string,
      updated_at: string
    }
  ],
  total: number,
  page: number,
  limit: number,
  totalPages: number
}
```

---

#### `POST /api/egresos/categorias`
**Descripción:** Crear nueva categoría de egreso.

**Body:**
```typescript
{
  codigo: string,              // Requerido, único
  nombre: string,              // Requerido
  tipo_gasto: string,          // Requerido
  descripcion?: string,
  color?: string,              // Default: 'blue'
  requiere_aprobacion?: boolean, // Default: true
  monto_maximo_sin_aprobacion?: number, // Default: 0.00
  activo?: boolean             // Default: true
}
```

**Validaciones:**
- Código único (no puede duplicarse)
- Campos requeridos: codigo, nombre, tipo_gasto

---

#### `GET /api/egresos/categorias/[id]`
**Descripción:** Obtener categoría por ID.

**Response:**
```typescript
{
  success: true,
  message: 'Categoría de egreso obtenida exitosamente',
  data: { ... } // Objeto completo de categoría
}
```

---

#### `PUT /api/egresos/categorias/[id]`
**Descripción:** Actualizar categoría existente.

**Body:** (Todos los campos son opcionales)
```typescript
{
  codigo?: string,
  nombre?: string,
  tipo_gasto?: string,
  descripcion?: string,
  color?: string,
  requiere_aprobacion?: boolean,
  monto_maximo_sin_aprobacion?: number,
  activo?: boolean
}
```

**Validaciones:**
- Si cambia código, verifica que no esté duplicado
- Actualización dinámica solo de campos enviados

---

#### `DELETE /api/egresos/categorias/[id]`
**Descripción:** Eliminar o desactivar categoría.

**Comportamiento:**
- Si hay egresos asociados: **Soft delete** (activo = 0)
- Si NO hay egresos: **Hard delete** (elimina registro)

**Response:**
```typescript
{
  success: true,
  message: 'Categoría desactivada exitosamente (existen egresos asociados)'
  // O: 'Categoría de egreso eliminada exitosamente'
}
```

---

### 2. **Solicitudes de Egreso**

#### `PUT /api/egresos/solicitudes/[id]` (ACTUALIZADO)
**Descripción:** Actualizar solicitud con validación de transiciones de estado.

**Transiciones de Estado Permitidas:**
```
borrador → [pendiente, borrador]
pendiente → [en_revision, borrador, pendiente]
en_revision → [aprobado, rechazado, pendiente, en_revision]
aprobado → [convertido, aprobado]
rechazado → [borrador, rechazado]
convertido → [convertido] (final)
```

**Body:** (Todos opcionales)
```typescript
{
  proveedor_id?: string,
  proveedor_nombre?: string,
  tipo_gasto?: string,
  categoria?: string,
  descripcion?: string,
  monto_total?: number,
  moneda?: string,
  tipo_cambio?: number,
  justificacion?: string,
  urgencia?: 'normal' | 'media' | 'alta',
  fecha_requerida?: string,
  metodo_pago?: string,
  estado?: string,
  paso_actual?: number,
  documentos?: [{
    nombre_archivo: string,
    ruta_archivo: string,
    tipo_mime?: string,
    tamano_bytes?: number
  }]
}
```

**Características:**
- ✅ Gestión automática de documentos adjuntos
- ✅ Validación de transiciones de estado
- ✅ Actualización dinámica solo de campos enviados
- ✅ Transaccional (ROLLBACK en caso de error)

---

#### `POST /api/egresos/solicitudes/[id]/convertir-a-egreso` (NUEVO)
**Descripción:** Convierte solicitud aprobada en egreso formal.

**Body:**
```typescript
{
  usuario_id: string,          // Requerido
  tipo_documento?: string,     // Default: 'FACTURA'
  fecha_emision?: string,      // Default: hoy
  fecha_vencimiento?: string,
  subtotal?: number,           // Calculado automáticamente si no se envía
  igv?: number                 // Calculado automáticamente si no se envía
}
```

**Proceso Automático:**
1. ✅ Valida que solicitud esté en estado `aprobado`
2. ✅ Genera serie y número automático: `SOL-YYYYMM-000001`
3. ✅ Crea egreso en tabla `egreso`
4. ✅ Crea detalle en tabla `detalle_egreso`
5. ✅ Actualiza solicitud a estado `convertido`
6. ✅ Registra en log de actividades
7. ✅ Crea notificación para solicitante

**Response:**
```typescript
{
  success: true,
  message: 'Solicitud convertida a egreso exitosamente',
  data: {
    solicitud_id: string,
    egreso_id: string,
    numero_documento: string,  // Ej: "SOL-202410-000001"
    egreso: { ... }            // Objeto completo del egreso creado
  }
}
```

---

### 3. **Estadísticas**

#### `GET /api/egresos/stats` (MEJORADO)
**Descripción:** Estadísticas completas de egresos y solicitudes.

**Response Actualizado:**
```typescript
{
  success: true,
  data: {
    // Totales generales por moneda
    totalSoles: number,
    totalDolares: number,
    totalEuros: number,
    
    // Pendientes de pago (multi-moneda)
    pendientes: {
      monto: number,           // PEN
      montoDolares: number,    // USD
      montoEuros: number,      // EUR
      facturas: number         // Cantidad
    },
    
    // Último mes con variación
    ultimoMes: {
      soles: number,
      dolares: number,
      variacionPorcentaje: number  // % vs mes anterior
    },
    
    // ✨ NUEVO: Estadísticas de Solicitudes
    solicitudes: {
      pendientes: number,              // En estado pendiente/en_revision
      aprobadasMes: number,            // Aprobadas en mes actual
      rechazadasMes: number,           // Rechazadas en mes actual
      totalSolicitadoPEN: number,      // Monto total pendiente (PEN)
      totalSolicitadoUSD: number,      // Monto total pendiente (USD)
      categoriasMasSolicitadas: [{     // Top 5 categorías (últimos 3 meses)
        categoria: string,
        cantidad: number,
        monto_total: number
      }]
    },
    
    // Distribución por tipo de gasto (mes actual)
    tiposGastos: [{
      tipo_gasto: string,
      categoria: string,
      monto: number,
      cantidad: number
    }]
  }
}
```

---

## 💻 Composable Frontend: `useSolicitudesEgreso`

### Ubicación:
```
app/composables/useSolicitudesEgreso.ts
```

### Exportaciones:

```typescript
const {
  // Estado reactivo (readonly)
  solicitudes,      // SolicitudEgreso[]
  solicitudActual,  // SolicitudEgreso | null
  loading,          // boolean
  error,            // string | null
  paginacion,       // { page, limit, total, totalPages }
  filtros,          // FiltrosSolicitudes

  // Computed
  haySolicitudes,          // boolean
  totalPaginas,            // number
  solicitudesPorEstado,    // (estado: string) => SolicitudEgreso[]

  // Métodos CRUD
  listarSolicitudes,       // (filtros?, paginacion?) => Promise
  obtenerSolicitud,        // (id: string) => Promise
  crearSolicitud,          // (datos) => Promise
  actualizarSolicitud,     // (id, datos) => Promise
  aprobarSolicitud,        // (id, aprobadoPor) => Promise
  rechazarSolicitud,       // (id, rechazadoPor, motivo) => Promise
  convertirAEgreso,        // (id, usuarioId, datosAdicionales?) => Promise

  // Utilidades
  cambiarPagina,           // (pagina: number) => Promise
  aplicarFiltros,          // (filtros) => Promise
  limpiarFiltros,          // () => Promise
  resetearEstado           // () => void

} = useSolicitudesEgreso()
```

### Ejemplo de Uso:

```vue
<script setup>
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'

const { 
  solicitudes, 
  loading, 
  listarSolicitudes,
  aprobarSolicitud 
} = useSolicitudesEgreso()

onMounted(async () => {
  await listarSolicitudes({ estado: 'pendiente' })
})

const aprobar = async (id: string) => {
  try {
    await aprobarSolicitud(id, 'user-id-123')
    // Notificación de éxito
  } catch (error) {
    // Manejo de error
  }
}
</script>
```

---

## 🎯 Siguientes Pasos

### Tareas Pendientes (Frontend):

1. **Conectar StepperSolicitud.vue** con `useSolicitudesEgreso`:
   - Guardar borrador en cada paso
   - Validaciones en tiempo real
   - Gestión de documentos
   - Estado final → 'pendiente'

2. **Actualizar /egresos/index.vue**:
   - Integrar stats.get mejorado
   - Tarjetas con estadísticas de solicitudes
   - Filtros dinámicos
   - Acciones: ver, editar, pagar

3. **Actualizar /egresos/solicitudes/index.vue**:
   - Lista con paginación
   - Filtros por estado, urgencia, categoría
   - Botones aprobar/rechazar (mayordomos)
   - Indicadores visuales de estado

4. **Actualizar /egresos/solicitudes/[id].vue**:
   - Tabs: General, Justificación, Historial
   - Visualizar documentos adjuntos
   - Timeline de estados
   - Botón convertir a egreso

### Testing Recomendado:

```bash
# 1. Crear categoría
POST /api/egresos/categorias

# 2. Crear solicitud (borrador)
POST /api/egresos/solicitudes

# 3. Actualizar solicitud (paso 2)
PUT /api/egresos/solicitudes/[id]

# 4. Enviar solicitud (estado → pendiente)
PUT /api/egresos/solicitudes/[id] { estado: 'pendiente' }

# 5. Aprobar solicitud
POST /api/egresos/solicitudes/[id]/aprobar

# 6. Convertir a egreso
POST /api/egresos/solicitudes/[id]/convertir-a-egreso

# 7. Verificar estadísticas
GET /api/egresos/stats
```

---

## 📝 Notas Técnicas

### Seguridad:
- ✅ Todos los endpoints usan transacciones SQL
- ✅ Validación de transiciones de estado
- ✅ Soft delete para integridad referencial
- ✅ Logs de actividades en todas las acciones críticas
- ✅ Notificaciones automáticas a usuarios afectados

### Rendimiento:
- ✅ Paginación en todos los listados
- ✅ Índices en campos filtrados
- ✅ Queries optimizados con JOINs selectivos
- ✅ Carga lazy de documentos adjuntos

### Mantenibilidad:
- ✅ Código TypeScript tipado
- ✅ Composables reutilizables
- ✅ Separación clara backend/frontend
- ✅ Documentación inline en composables
- ✅ Manejo consistente de errores

---

**Documento generado:** 24 de octubre de 2025  
**Estado del módulo:** Backend completo ✅ | Frontend pendiente de integración ⏳
