# Integración Frontend - Módulo Egresos

## 📋 Estado Actual

### ✅ Completado

#### 1. **Backend (100%)**
- ✅ 11 endpoints operativos (categorías CRUD, solicitudes, convertir-a-egreso, stats)
- ✅ State machine para transiciones de estado
- ✅ Composable `useSolicitudesEgreso` con 10+ métodos
- ✅ Documentación completa en `DOCUMENTACION_ENDPOINTS_EGRESOS.md`

#### 2. **Componentes Flujo Solicitud (100%)**
- ✅ **StepperSolicitud.vue**: Integrado con `useSolicitudesEgreso` y `useAuth`
  - Guardado automático de borrador en cada paso
  - Cambio a estado 'pendiente' en envío final
  - Loading overlay y error handling
  - Tracking de `solicitudIdActual`
  
- ✅ **Paso1InfoBasica.vue**: Campos actualizados a snake_case
  - `tipo_gasto`, `categoria`, `descripcion`
  - `monto_total`, `moneda`, `metodo_pago`
  - `proveedor_id`, `proveedor_nombre`
  
- ✅ **Paso2DetalleGasto.vue**: Campos actualizados a snake_case
  - `justificacion`, `urgencia`, `fecha_requerida`
  - `documentos[]` con estructura backend
  - Helpers: `formatBytes()`, `getExtension()`

### ⏳ Pendiente

#### 3. **Páginas del Módulo**
- ⏳ `/egresos/index.vue` - Dashboard con stats reales
- ⏳ `/egresos/solicitudes/index.vue` - Lista de solicitudes
- ⏳ `/egresos/solicitudes/[id].vue` - Vista detalle
- ⏳ `/egresos/categorias/index.vue` - Gestión de categorías (nueva página)

---

## 🔄 Flujo de Trabajo Implementado

### Creación de Solicitud

```mermaid
graph TD
    A[Usuario inicia creación] --> B[Paso 1: Información Básica]
    B --> C{Completa campos?}
    C -->|Sí| D[Guardar como borrador]
    D --> E[Paso 2: Justificación]
    E --> F{Completa campos?}
    F -->|Sí| G[Actualizar borrador]
    G --> H[Paso 3: Resumen]
    H --> I[Usuario confirma]
    I --> J[Cambiar estado a 'pendiente']
    J --> K[✅ Solicitud creada]
    
    C -->|No| B
    F -->|No| E
```

### State Machine de Solicitudes

```typescript
// Transiciones permitidas
const transiciones = {
  borrador: ['pendiente', 'borrador'],
  pendiente: ['en_revision', 'borrador', 'pendiente'],
  en_revision: ['aprobado', 'rechazado', 'pendiente', 'en_revision'],
  aprobado: ['convertido', 'aprobado'],
  rechazado: ['borrador', 'rechazado'],
  convertido: ['convertido']  // Estado final
}
```

---

## 📂 Estructura de Archivos

```
app/
├── components/
│   └── egresos/
│       ├── flujo-solicitud/
│       │   ├── StepperSolicitud.vue          ✅ INTEGRADO
│       │   ├── Paso1InfoBasica.vue           ✅ ACTUALIZADO
│       │   ├── Paso2DetalleGasto.vue         ✅ ACTUALIZADO
│       │   └── Paso3Resumen.vue              ⚠️  Revisar campos
│       └── [otros componentes]
├── composables/
│   └── useSolicitudesEgreso.ts               ✅ CREADO (398 líneas)
└── pages/
    └── egresos/
        ├── index.vue                          ⏳ Actualizar
        ├── solicitudes/
        │   ├── index.vue                      ⏳ Actualizar
        │   ├── crear.vue                      ✅ Usa StepperSolicitud
        │   └── [id].vue                       ⏳ Actualizar
        └── categorias/
            └── index.vue                      ⏳ Crear (nueva)

server/
└── api/
    └── egresos/
        ├── categorias/                        ✅ 5 endpoints
        ├── solicitudes/                       ✅ Actualizados
        └── stats.get.ts                       ✅ Mejorado
```

---

## 🔌 Uso del Composable

### Importación Básica

```vue
<script setup lang="ts">
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'

const {
  // Estado
  solicitudes,
  solicitudActual,
  loading,
  error,
  paginacion,
  filtros,
  
  // Computed
  haySolicitudes,
  totalPaginas,
  solicitudesPorEstado,
  
  // CRUD Methods
  listarSolicitudes,
  obtenerSolicitud,
  crearSolicitud,
  actualizarSolicitud,
  aprobarSolicitud,
  rechazarSolicitud,
  convertirAEgreso,
  
  // Utilities
  cambiarPagina,
  aplicarFiltros,
  limpiarFiltros,
  resetearEstado
} = useSolicitudesEgreso()
</script>
```

### Ejemplo: Listar Solicitudes

```vue
<script setup>
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'

const {
  solicitudes,
  loading,
  error,
  paginacion,
  listarSolicitudes,
  aplicarFiltros
} = useSolicitudesEgreso()

// Cargar al montar
onMounted(async () => {
  await listarSolicitudes()
})

// Filtrar por estado
const filtrarPorEstado = async (estado: string) => {
  await aplicarFiltros({ estado })
}
</script>

<template>
  <div>
    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="alert alert-error">
      {{ error }}
    </div>

    <!-- Content -->
    <div v-else class="space-y-4">
      <!-- Filtros -->
      <div class="flex gap-2">
        <button @click="filtrarPorEstado('pendiente')" class="btn btn-sm">
          Pendientes
        </button>
        <button @click="filtrarPorEstado('aprobado')" class="btn btn-sm">
          Aprobadas
        </button>
      </div>

      <!-- Lista -->
      <div v-for="solicitud in solicitudes" :key="solicitud.id" class="card">
        <div class="card-body">
          <h3>{{ solicitud.codigo }}</h3>
          <p>{{ solicitud.descripcion }}</p>
          <span class="badge">{{ solicitud.estado }}</span>
        </div>
      </div>

      <!-- Paginación -->
      <div class="flex justify-center">
        <span>Página {{ paginacion.page }} de {{ paginacion.total_pages }}</span>
      </div>
    </div>
  </div>
</template>
```

### Ejemplo: Aprobar Solicitud

```vue
<script setup>
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'
import { useAuth } from '~/composables/useAuth'

const { user } = useAuth()
const { aprobarSolicitud, loading } = useSolicitudesEgreso()

const handleAprobar = async (solicitudId: string) => {
  const confirmado = confirm('¿Aprobar esta solicitud?')
  if (!confirmado) return

  try {
    await aprobarSolicitud(solicitudId, user.value.id)
    alert('Solicitud aprobada exitosamente')
  } catch (err) {
    alert('Error al aprobar: ' + err.message)
  }
}
</script>

<template>
  <button 
    @click="handleAprobar(solicitud.id)"
    :disabled="loading"
    class="btn btn-success"
  >
    <span v-if="loading" class="loading loading-spinner"></span>
    Aprobar Solicitud
  </button>
</template>
```

### Ejemplo: Convertir a Egreso

```vue
<script setup>
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'
import { useAuth } from '~/composables/useAuth'

const { user } = useAuth()
const { convertirAEgreso, loading } = useSolicitudesEgreso()

const handleConvertir = async (solicitudId: string) => {
  try {
    const resultado = await convertirAEgreso(solicitudId, user.value.id, {
      observaciones: 'Conversión automática desde aprobación'
    })
    
    alert(`Egreso creado: ${resultado.numero_documento}`)
    // Redirigir a la vista del egreso
    navigateTo(`/egresos/${resultado.egreso_id}`)
  } catch (err) {
    alert('Error: ' + err.message)
  }
}
</script>

<template>
  <button 
    @click="handleConvertir(solicitud.id)"
    :disabled="loading || solicitud.estado !== 'aprobado'"
    class="btn btn-primary"
  >
    Convertir a Egreso Formal
  </button>
</template>
```

---

## 🎯 Próximos Pasos

### 1. Actualizar `/egresos/index.vue` (Dashboard)

**Objetivo**: Mostrar estadísticas en tiempo real desde `/api/egresos/stats`

```vue
<script setup lang="ts">
const { data: stats, pending, error } = await useFetch('/api/egresos/stats')

const statCards = computed(() => [
  {
    titulo: 'Solicitudes Pendientes',
    valor: stats.value?.solicitudes?.pendientes || 0,
    icon: 'clock',
    color: 'orange'
  },
  {
    titulo: 'Aprobadas Este Mes',
    valor: stats.value?.solicitudes?.aprobadasMes || 0,
    icon: 'check-circle',
    color: 'green'
  },
  {
    titulo: 'Total Solicitado PEN',
    valor: `S/ ${stats.value?.solicitudes?.totalSolicitadoPEN?.toFixed(2) || '0.00'}`,
    icon: 'currency',
    color: 'blue'
  }
])
</script>

<template>
  <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
    <!-- Stat Cards -->
    <div v-for="stat in statCards" :key="stat.titulo" class="stat-card">
      <div class="stat-title">{{ stat.titulo }}</div>
      <div class="stat-value">{{ stat.valor }}</div>
    </div>

    <!-- Categorías Más Solicitadas -->
    <div class="col-span-full">
      <h3>Categorías Más Solicitadas (últimos 3 meses)</h3>
      <div class="chart-container">
        <!-- Integrar chart component -->
        <div v-for="cat in stats?.solicitudes?.categoriasMasSolicitadas" :key="cat.categoria">
          {{ cat.categoria }}: {{ cat.total }}
        </div>
      </div>
    </div>
  </div>
</template>
```

### 2. Actualizar `/egresos/solicitudes/index.vue`

**Objetivo**: Lista completa con filtros, búsqueda y acciones

```vue
<script setup lang="ts">
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'
import { useAuth } from '~/composables/useAuth'

const { user } = useAuth()
const {
  solicitudes,
  loading,
  error,
  paginacion,
  filtros,
  listarSolicitudes,
  aplicarFiltros,
  aprobarSolicitud,
  rechazarSolicitud
} = useSolicitudesEgreso()

// Estados disponibles para filtro
const estadosDisponibles = [
  { value: 'borrador', label: 'Borrador', color: 'gray' },
  { value: 'pendiente', label: 'Pendiente', color: 'yellow' },
  { value: 'en_revision', label: 'En Revisión', color: 'blue' },
  { value: 'aprobado', label: 'Aprobado', color: 'green' },
  { value: 'rechazado', label: 'Rechazado', color: 'red' },
  { value: 'convertido', label: 'Convertido', color: 'purple' }
]

const urgencias = ['normal', 'media', 'alta']

// Cargar inicial
onMounted(() => {
  listarSolicitudes()
})

// Aprobar/Rechazar (solo mayordomos)
const esMayordomo = computed(() => user.value?.role_id === 2) // Ajustar según tu lógica

const handleAprobar = async (id: string) => {
  if (!confirm('¿Aprobar esta solicitud?')) return
  await aprobarSolicitud(id, user.value.id)
  await listarSolicitudes() // Recargar
}

const handleRechazar = async (id: string) => {
  const motivo = prompt('Motivo del rechazo:')
  if (!motivo) return
  await rechazarSolicitud(id, user.value.id, motivo)
  await listarSolicitudes()
}
</script>

<template>
  <div class="p-6">
    <h1 class="text-3xl font-bold mb-6">Solicitudes de Egreso</h1>

    <!-- Filtros -->
    <div class="card bg-base-100 shadow-xl mb-6">
      <div class="card-body">
        <h2 class="card-title">Filtros</h2>
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
          <!-- Estado -->
          <select
            v-model="filtros.estado"
            @change="aplicarFiltros(filtros)"
            class="select select-bordered"
          >
            <option value="">Todos los estados</option>
            <option v-for="estado in estadosDisponibles" :key="estado.value" :value="estado.value">
              {{ estado.label }}
            </option>
          </select>

          <!-- Urgencia -->
          <select
            v-model="filtros.urgencia"
            @change="aplicarFiltros(filtros)"
            class="select select-bordered"
          >
            <option value="">Todas las urgencias</option>
            <option v-for="urg in urgencias" :key="urg" :value="urg">
              {{ urg.charAt(0).toUpperCase() + urg.slice(1) }}
            </option>
          </select>

          <!-- Búsqueda -->
          <input
            v-model="filtros.search"
            @input="aplicarFiltros(filtros)"
            type="text"
            placeholder="Buscar por código o descripción..."
            class="input input-bordered"
          >

          <!-- Botón Limpiar -->
          <button @click="limpiarFiltros(); listarSolicitudes()" class="btn btn-outline">
            Limpiar Filtros
          </button>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center py-12">
      <span class="loading loading-spinner loading-lg"></span>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="alert alert-error">
      <svg xmlns="http://www.w3.org/2000/svg" class="stroke-current shrink-0 h-6 w-6" fill="none" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z" />
      </svg>
      <span>{{ error }}</span>
    </div>

    <!-- Tabla -->
    <div v-else class="overflow-x-auto">
      <table class="table table-zebra w-full">
        <thead>
          <tr>
            <th>Código</th>
            <th>Solicitante</th>
            <th>Descripción</th>
            <th>Monto</th>
            <th>Estado</th>
            <th>Urgencia</th>
            <th>Fecha Solicitud</th>
            <th v-if="esMayordomo">Acciones</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="sol in solicitudes" :key="sol.id">
            <td>
              <NuxtLink :to="`/egresos/solicitudes/${sol.id}`" class="link link-primary font-medium">
                {{ sol.codigo }}
              </NuxtLink>
            </td>
            <td>{{ sol.solicitante_nombre }}</td>
            <td class="max-w-xs truncate">{{ sol.descripcion }}</td>
            <td>
              <span class="font-mono">
                {{ sol.moneda }} {{ sol.monto_total.toFixed(2) }}
              </span>
            </td>
            <td>
              <span class="badge" :class="`badge-${estadosDisponibles.find(e => e.value === sol.estado)?.color}`">
                {{ estadosDisponibles.find(e => e.value === sol.estado)?.label }}
              </span>
            </td>
            <td>
              <span 
                class="badge badge-sm"
                :class="{
                  'badge-error': sol.urgencia === 'alta',
                  'badge-warning': sol.urgencia === 'media',
                  'badge-info': sol.urgencia === 'normal'
                }"
              >
                {{ sol.urgencia }}
              </span>
            </td>
            <td>{{ new Date(sol.created_at).toLocaleDateString() }}</td>
            <td v-if="esMayordomo">
              <div class="flex gap-2">
                <button
                  v-if="sol.estado === 'pendiente' || sol.estado === 'en_revision'"
                  @click="handleAprobar(sol.id)"
                  class="btn btn-success btn-xs"
                >
                  Aprobar
                </button>
                <button
                  v-if="sol.estado === 'pendiente' || sol.estado === 'en_revision'"
                  @click="handleRechazar(sol.id)"
                  class="btn btn-error btn-xs"
                >
                  Rechazar
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Paginación -->
      <div class="flex justify-center mt-6">
        <div class="join">
          <button
            v-for="page in paginacion.total_pages"
            :key="page"
            @click="cambiarPagina(page)"
            class="join-item btn"
            :class="{ 'btn-active': page === paginacion.page }"
          >
            {{ page }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>
```

### 3. Actualizar `/egresos/solicitudes/[id].vue`

**Objetivo**: Vista detallada con tabs, historial y acciones

```vue
<script setup lang="ts">
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'
import { useAuth } from '~/composables/useAuth'

const route = useRoute()
const router = useRouter()
const { user } = useAuth()
const {
  solicitudActual,
  loading,
  obtenerSolicitud,
  aprobarSolicitud,
  rechazarSolicitud,
  convertirAEgreso
} = useSolicitudesEgreso()

const solicitudId = route.params.id as string
const tabActual = ref('general')

// Cargar solicitud
onMounted(() => {
  obtenerSolicitud(solicitudId)
})

const esMayordomo = computed(() => user.value?.role_id === 2)

// Acciones
const handleConvertir = async () => {
  if (!confirm('¿Convertir a egreso formal?')) return
  const resultado = await convertirAEgreso(solicitudId, user.value.id)
  alert(`Egreso creado: ${resultado.numero_documento}`)
  router.push(`/egresos/${resultado.egreso_id}`)
}
</script>

<template>
  <div class="p-6">
    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <span class="loading loading-spinner loading-lg"></span>
    </div>

    <!-- Contenido -->
    <div v-else-if="solicitudActual">
      <!-- Header -->
      <div class="flex items-center justify-between mb-6">
        <div>
          <h1 class="text-3xl font-bold">{{ solicitudActual.codigo }}</h1>
          <p class="text-gray-600">Solicitado por {{ solicitudActual.solicitante_nombre }}</p>
        </div>
        <div class="flex gap-2">
          <!-- Botón Aprobar -->
          <button
            v-if="esMayordomo && solicitudActual.estado === 'pendiente'"
            @click="handleAprobar(solicitudId)"
            class="btn btn-success"
          >
            Aprobar
          </button>
          
          <!-- Botón Rechazar -->
          <button
            v-if="esMayordomo && solicitudActual.estado === 'pendiente'"
            @click="handleRechazar(solicitudId)"
            class="btn btn-error"
          >
            Rechazar
          </button>
          
          <!-- Botón Convertir -->
          <button
            v-if="esMayordomo && solicitudActual.estado === 'aprobado'"
            @click="handleConvertir"
            class="btn btn-primary"
          >
            Convertir a Egreso
          </button>
        </div>
      </div>

      <!-- Tabs -->
      <div class="tabs tabs-boxed mb-6">
        <a
          class="tab"
          :class="{ 'tab-active': tabActual === 'general' }"
          @click="tabActual = 'general'"
        >
          General
        </a>
        <a
          class="tab"
          :class="{ 'tab-active': tabActual === 'justificacion' }"
          @click="tabActual = 'justificacion'"
        >
          Justificación
        </a>
        <a
          class="tab"
          :class="{ 'tab-active': tabActual === 'documentos' }"
          @click="tabActual = 'documentos'"
        >
          Documentos ({{ solicitudActual.documentos?.length || 0 }})
        </a>
        <a
          class="tab"
          :class="{ 'tab-active': tabActual === 'historial' }"
          @click="tabActual = 'historial'"
        >
          Historial
        </a>
      </div>

      <!-- Tab Content: General -->
      <div v-if="tabActual === 'general'" class="card bg-base-100 shadow-xl">
        <div class="card-body">
          <div class="grid grid-cols-2 gap-4">
            <div>
              <h3 class="font-semibold text-gray-600">Tipo de Gasto</h3>
              <p>{{ solicitudActual.tipo_gasto }}</p>
            </div>
            <div>
              <h3 class="font-semibold text-gray-600">Categoría</h3>
              <p>{{ solicitudActual.categoria }}</p>
            </div>
            <div>
              <h3 class="font-semibold text-gray-600">Monto Total</h3>
              <p class="text-2xl font-bold">
                {{ solicitudActual.moneda }} {{ solicitudActual.monto_total.toFixed(2) }}
              </p>
            </div>
            <div>
              <h3 class="font-semibold text-gray-600">Urgencia</h3>
              <p>{{ solicitudActual.urgencia }}</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Tab Content: Justificación -->
      <div v-if="tabActual === 'justificacion'" class="card bg-base-100 shadow-xl">
        <div class="card-body">
          <h3 class="card-title">Justificación</h3>
          <p class="whitespace-pre-wrap">{{ solicitudActual.justificacion }}</p>
        </div>
      </div>

      <!-- Tab Content: Documentos -->
      <div v-if="tabActual === 'documentos'" class="card bg-base-100 shadow-xl">
        <div class="card-body">
          <h3 class="card-title">Documentos Adjuntos</h3>
          <div v-if="solicitudActual.documentos?.length" class="space-y-2">
            <div
              v-for="doc in solicitudActual.documentos"
              :key="doc.id"
              class="flex items-center justify-between p-3 bg-gray-50 rounded-lg"
            >
              <span>{{ doc.nombre_archivo }}</span>
              <a :href="doc.ruta_archivo" target="_blank" class="btn btn-sm btn-primary">
                Descargar
              </a>
            </div>
          </div>
          <p v-else class="text-gray-500">No hay documentos adjuntos</p>
        </div>
      </div>

      <!-- Tab Content: Historial -->
      <div v-if="tabActual === 'historial'" class="card bg-base-100 shadow-xl">
        <div class="card-body">
          <h3 class="card-title">Historial de Cambios</h3>
          <!-- Implementar timeline de cambios desde actividades_log -->
          <p class="text-gray-500">Timeline de cambios aquí...</p>
        </div>
      </div>
    </div>
  </div>
</template>
```

### 4. Crear `/egresos/categorias/index.vue` (Nueva Página)

```vue
<script setup lang="ts">
// Composable para categorías (similar a solicitudes)
const { data: categorias, pending, refresh } = await useFetch('/api/egresos/categorias')

const modalAbierto = ref(false)
const categoriaEditando = ref(null)

const abrirModal = (categoria = null) => {
  categoriaEditando.value = categoria
  modalAbierto.value = true
}

const guardarCategoria = async (datos) => {
  if (categoriaEditando.value) {
    // Actualizar
    await $fetch(`/api/egresos/categorias/${categoriaEditando.value.id}`, {
      method: 'PUT',
      body: datos
    })
  } else {
    // Crear
    await $fetch('/api/egresos/categorias', {
      method: 'POST',
      body: datos
    })
  }
  modalAbierto.value = false
  refresh()
}

const eliminarCategoria = async (id) => {
  if (!confirm('¿Eliminar esta categoría?')) return
  await $fetch(`/api/egresos/categorias/${id}`, { method: 'DELETE' })
  refresh()
}
</script>

<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <h1 class="text-3xl font-bold">Categorías de Egresos</h1>
      <button @click="abrirModal()" class="btn btn-primary">
        + Nueva Categoría
      </button>
    </div>

    <!-- Tabla -->
    <div class="overflow-x-auto">
      <table class="table table-zebra w-full">
        <thead>
          <tr>
            <th>Código</th>
            <th>Nombre</th>
            <th>Tipo de Gasto</th>
            <th>Requiere Aprobación</th>
            <th>Monto Máximo sin Aprobación</th>
            <th>Activo</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="cat in categorias" :key="cat.id">
            <td>{{ cat.codigo }}</td>
            <td>{{ cat.nombre }}</td>
            <td>{{ cat.tipo_gasto }}</td>
            <td>
              <span class="badge" :class="cat.requiere_aprobacion ? 'badge-warning' : 'badge-success'">
                {{ cat.requiere_aprobacion ? 'Sí' : 'No' }}
              </span>
            </td>
            <td>S/ {{ cat.monto_maximo_sin_aprobacion?.toFixed(2) || 'N/A' }}</td>
            <td>
              <span class="badge" :class="cat.activo ? 'badge-success' : 'badge-error'">
                {{ cat.activo ? 'Activo' : 'Inactivo' }}
              </span>
            </td>
            <td>
              <div class="flex gap-2">
                <button @click="abrirModal(cat)" class="btn btn-sm btn-primary">
                  Editar
                </button>
                <button @click="eliminarCategoria(cat.id)" class="btn btn-sm btn-error">
                  Eliminar
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Modal (implementar formulario) -->
    <dialog :open="modalAbierto" class="modal">
      <div class="modal-box">
        <h3 class="font-bold text-lg">
          {{ categoriaEditando ? 'Editar' : 'Nueva' }} Categoría
        </h3>
        <!-- Formulario aquí -->
        <div class="modal-action">
          <button @click="modalAbierto = false" class="btn">Cancelar</button>
          <button @click="guardarCategoria(formData)" class="btn btn-primary">Guardar</button>
        </div>
      </div>
    </dialog>
  </div>
</template>
```

---

## ✅ Checklist de Testing

### Backend (✅ Completado)
- [x] Categorías CRUD funcionando
- [x] State machine valida transiciones
- [x] Soft delete preserva integridad
- [x] Convertir-a-egreso genera numeración automática
- [x] Stats incluye datos de solicitudes

### Frontend (⏳ En Progreso)
- [x] StepperSolicitud guarda borrador automáticamente
- [x] Paso1 y Paso2 usan campos correctos
- [ ] Paso3 muestra resumen completo
- [ ] Dashboard muestra stats reales
- [ ] Lista de solicitudes con filtros funciona
- [ ] Vista detalle muestra tabs correctamente
- [ ] Botones Aprobar/Rechazar solo para mayordomos
- [ ] Convertir a egreso redirige correctamente

### Integración End-to-End
- [ ] Flujo completo: Crear → Aprobar → Convertir → Ver Egreso
- [ ] Validaciones de state machine en UI
- [ ] Loading states en todas las operaciones
- [ ] Error handling con mensajes claros
- [ ] Notificaciones al usuario

---

## 📝 Notas Técnicas

### Nombres de Campos (snake_case vs camelCase)

**Backend (snake_case)**:
```typescript
{
  proveedor_id: string
  tipo_gasto: string
  monto_total: number
  fecha_requerida: string
  solicitante_nombre: string
  metodo_pago: string
}
```

**Frontend (snake_case mantenido)**:
- Mantener snake_case para coincidir con backend
- No transformar a camelCase en frontend
- Usar directamente los nombres del backend

### Loading States

```vue
<!-- Pattern recomendado -->
<div v-if="loading" class="loading-overlay">
  <div class="loading-spinner"></div>
</div>

<!-- Error handling -->
<div v-if="error" class="alert alert-error">
  {{ error }}
</div>

<!-- Content -->
<div v-else>
  <!-- Contenido principal -->
</div>
```

### Permisos por Rol

```typescript
// Mayordomos (role_id = 2) pueden:
- Aprobar solicitudes
- Rechazar solicitudes
- Convertir a egreso

// Usuarios regulares pueden:
- Crear solicitudes (borrador)
- Ver sus propias solicitudes
- Editar borradores
```

---

## 🚀 Próximo Sprint

1. **Actualizar Dashboard** (`/egresos/index.vue`)
   - Reemplazar datos estáticos con `/api/egresos/stats`
   - Agregar gráficas de categorías más solicitadas
   
2. **Completar Lista de Solicitudes** (`/egresos/solicitudes/index.vue`)
   - Implementar filtros completos
   - Agregar búsqueda en tiempo real
   - Botones de acción por rol
   
3. **Vista Detalle Completa** (`/egresos/solicitudes/[id].vue`)
   - Tabs funcionales
   - Timeline de historial desde `actividades_log`
   - Descarga de documentos
   
4. **Gestión de Categorías** (nueva página)
   - CRUD completo en UI
   - Validaciones de formulario
   
5. **Testing E2E**
   - Probar flujo completo
   - Verificar permisos
   - Validar notificaciones

---

## 📚 Recursos

- **Documentación Backend**: `DOCUMENTACION_ENDPOINTS_EGRESOS.md`
- **Composable**: `app/composables/useSolicitudesEgreso.ts`
- **Componentes**: `app/components/egresos/flujo-solicitud/`

---

**Última actualización**: {{ new Date().toISOString().split('T')[0] }}
