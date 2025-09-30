<template>
  <div class="p-6">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-900 mb-2">Documentos Recibidos</h1>
      <p class="text-gray-600">Gestión de documentos recibidos en la institución</p>
    </div>

    <!-- Formulario para crear/editar -->
    <div class="bg-white rounded-lg shadow-md p-6 mb-6">
      <h2 class="text-lg font-semibold mb-4">
        {{ modoEdicion ? 'Editar Documento' : 'Nuevo Documento Recibido' }}
      </h2>
      
      <form @submit.prevent="guardarDocumento" class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Número de Documento
          </label>
          <input
            v-model="formularioDocumento.nro_documento"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            placeholder="Opcional - se puede generar automáticamente"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha de Recepción *
          </label>
          <input
            v-model="formularioDocumento.fecha_recepcion"
            type="date"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Remitente *
          </label>
          <input
            v-model="formularioDocumento.remitente"
            type="text"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            placeholder="Nombre del remitente"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Tipo de Documento *
          </label>
          <select
            v-model="formularioDocumento.tipo_codigo"
            @change="actualizarTipoNombre"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            <option value="">Seleccionar tipo</option>
            <option
              v-for="tipo in tiposRecibidos"
              :key="tipo.codigo"
              :value="tipo.codigo"
            >
              {{ tipo.codigo }} - {{ tipo.nombre }}
            </option>
          </select>
        </div>

        <div class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Asunto
          </label>
          <input
            v-model="formularioDocumento.asunto"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            placeholder="Asunto del documento"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Estado
          </label>
          <select
            v-model="formularioDocumento.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            <option value="Pendiente">Pendiente</option>
            <option value="En Revisión">En Revisión</option>
            <option value="Derivado">Derivado</option>
            <option value="Atendido">Atendido</option>
            <option value="Archivado">Archivado</option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Archivo URL
          </label>
          <input
            v-model="formularioDocumento.archivo_url"
            type="url"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            placeholder="URL del archivo adjunto"
          />
        </div>

        <div class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Observaciones
          </label>
          <textarea
            v-model="formularioDocumento.observaciones"
            rows="3"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            placeholder="Observaciones adicionales"
          ></textarea>
        </div>

        <div class="md:col-span-2 flex gap-2">
          <button
            type="submit"
            :disabled="loading"
            class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 disabled:opacity-50"
          >
            {{ loading ? 'Guardando...' : (modoEdicion ? 'Actualizar' : 'Crear') }}
          </button>
          
          <button
            v-if="modoEdicion"
            type="button"
            @click="cancelarEdicion"
            class="px-4 py-2 bg-gray-500 text-white rounded-md hover:bg-gray-600"
          >
            Cancelar
          </button>
        </div>
      </form>
    </div>

    <!-- Filtros y búsqueda -->
    <div class="bg-white rounded-lg shadow-md p-6 mb-6">
      <h3 class="text-lg font-semibold mb-4">Filtros de Búsqueda</h3>
      
      <div class="grid grid-cols-1 md:grid-cols-3 lg:grid-cols-4 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Buscar
          </label>
          <input
            v-model="filtrosBusqueda.busqueda"
            @input="buscarDocumentos"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            placeholder="Número, remitente o asunto"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Estado
          </label>
          <select
            v-model="filtrosBusqueda.estado"
            @change="aplicarFiltros"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            <option value="">Todos los estados</option>
            <option value="Pendiente">Pendiente</option>
            <option value="En Revisión">En Revisión</option>
            <option value="Derivado">Derivado</option>
            <option value="Atendido">Atendido</option>
            <option value="Archivado">Archivado</option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Tipo
          </label>
          <select
            v-model="filtrosBusqueda.tipo_codigo"
            @change="aplicarFiltros"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            <option value="">Todos los tipos</option>
            <option
              v-for="tipo in tiposRecibidos"
              :key="tipo.codigo"
              :value="tipo.codigo"
            >
              {{ tipo.codigo }} - {{ tipo.nombre }}
            </option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Desde
          </label>
          <input
            v-model="filtrosBusqueda.fecha_desde"
            @change="aplicarFiltros"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Hasta
          </label>
          <input
            v-model="filtrosBusqueda.fecha_hasta"
            @change="aplicarFiltros"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

        <div class="flex items-end">
          <button
            @click="limpiarFiltros"
            class="px-4 py-2 bg-gray-500 text-white rounded-md hover:bg-gray-600"
          >
            Limpiar
          </button>
        </div>
      </div>
    </div>

    <!-- Estadísticas -->
    <div class="grid grid-cols-1 md:grid-cols-5 gap-4 mb-6">
      <div class="bg-blue-50 p-4 rounded-lg">
        <h4 class="text-sm font-medium text-blue-800">Total</h4>
        <p class="text-2xl font-bold text-blue-900">{{ totalDocumentos }}</p>
      </div>
      <div class="bg-yellow-50 p-4 rounded-lg">
        <h4 class="text-sm font-medium text-yellow-800">Pendientes</h4>
        <p class="text-2xl font-bold text-yellow-900">{{ documentosPendientes.length }}</p>
      </div>
      <div class="bg-orange-50 p-4 rounded-lg">
        <h4 class="text-sm font-medium text-orange-800">En Revisión</h4>
        <p class="text-2xl font-bold text-orange-900">{{ documentosEnRevision.length }}</p>
      </div>
      <div class="bg-purple-50 p-4 rounded-lg">
        <h4 class="text-sm font-medium text-purple-800">Derivados</h4>
        <p class="text-2xl font-bold text-purple-900">{{ documentosDerivados.length }}</p>
      </div>
      <div class="bg-green-50 p-4 rounded-lg">
        <h4 class="text-sm font-medium text-green-800">Atendidos</h4>
        <p class="text-2xl font-bold text-green-900">{{ documentosAtendidos.length }}</p>
      </div>
    </div>

    <!-- Tabla de documentos -->
    <div class="bg-white rounded-lg shadow-md overflow-hidden">
      <div class="px-6 py-4 border-b border-gray-200">
        <h3 class="text-lg font-semibold">Lista de Documentos Recibidos</h3>
      </div>

      <div v-if="loading" class="p-6 text-center">
        <p class="text-gray-500">Cargando documentos...</p>
      </div>

      <div v-else-if="error" class="p-6 text-center">
        <p class="text-red-500">{{ error }}</p>
        <button
          @click="cargarDocumentos"
          class="mt-2 px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700"
        >
          Reintentar
        </button>
      </div>

      <div v-else-if="!hayDocumentosRecibidos" class="p-6 text-center">
        <p class="text-gray-500">No hay documentos recibidos registrados</p>
      </div>

      <div v-else class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Número
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Fecha Recepción
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Remitente
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Asunto
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Tipo
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Estado
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Acciones
              </th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="documento in documentosRecibidos" :key="documento.id">
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ documento.nro_documento || 'Sin número' }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ formatearFecha(documento.fecha_recepcion) }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ documento.remitente }}
              </td>
              <td class="px-6 py-4 text-sm text-gray-900 max-w-xs truncate">
                {{ documento.asunto || 'Sin asunto' }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ documento.tipo_codigo }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span :class="getEstadoClase(documento.estado)" class="px-2 py-1 text-xs font-medium rounded-full">
                  {{ documento.estado }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm font-medium space-x-2">
                <button
                  @click="editarDocumento(documento)"
                  class="text-blue-600 hover:text-blue-900"
                >
                  Editar
                </button>
                <button
                  @click="eliminarDocumento(documento.id)"
                  class="text-red-600 hover:text-red-900"
                >
                  Eliminar
                </button>
                <button
                  v-if="documento.archivo_url"
                  @click="abrirArchivo(documento.archivo_url)"
                  class="text-green-600 hover:text-green-900"
                >
                  Ver Archivo
                </button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Paginación -->
      <div v-if="totalPaginas > 1" class="px-6 py-4 border-t border-gray-200">
        <div class="flex items-center justify-between">
          <div class="text-sm text-gray-700">
            Mostrando {{ (paginacion.pagina - 1) * paginacion.limite + 1 }} a 
            {{ Math.min(paginacion.pagina * paginacion.limite, paginacion.total) }} 
            de {{ paginacion.total }} documentos
          </div>
          <div class="flex space-x-2">
            <button
              @click="cambiarPagina(paginacion.pagina - 1)"
              :disabled="!paginacion.hayAnterior"
              class="px-3 py-1 border border-gray-300 rounded-md text-sm disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
            >
              Anterior
            </button>
            <span class="px-3 py-1 text-sm text-gray-700">
              Página {{ paginacion.pagina }} de {{ totalPaginas }}
            </span>
            <button
              @click="cambiarPagina(paginacion.pagina + 1)"
              :disabled="!paginacion.haySiguiente"
              class="px-3 py-1 border border-gray-300 rounded-md text-sm disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
            >
              Siguiente
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { DocumentoRecibido } from '~/composables/useDocumentosRecibidos'
import { useDocumentosRecibidos } from '~/composables/useDocumentosRecibidos'
import { useDocumentosTipos } from '~/composables/useDocumentosTipos'

// Composables
const {
  documentosRecibidos,
  loading,
  error,
  paginacion,
  totalPaginas,
  hayDocumentosRecibidos,
  documentosPendientes,
  documentosEnRevision,
  documentosDerivados,
  documentosAtendidos,
  estadisticas,
  obtenerDocumentosRecibidos,
  crearDocumentoRecibido,
  actualizarDocumentoRecibido,
  eliminarDocumentoRecibido,
  buscarDocumentos,
  filtrarPorEstado,
  filtrarPorFechas,
  limpiarError
} = useDocumentosRecibidos()

const {
  tiposRecibidos,
  obtenerDocumentosTipos
} = useDocumentosTipos()

// Estado reactivo
const modoEdicion = ref(false)
const documentoEditando = ref<string | null>(null)

const formularioDocumento = ref<{
  nro_documento: string
  fecha_recepcion: string
  remitente: string
  asunto: string
  tipo_codigo: string
  tipo_nombre: string
  archivo_url: string
  estado: 'Pendiente' | 'En Revisión' | 'Derivado' | 'Atendido' | 'Archivado'
  observaciones: string
}>({
  nro_documento: '',
  fecha_recepcion: '',
  remitente: '',
  asunto: '',
  tipo_codigo: '',
  tipo_nombre: '',
  archivo_url: '',
  estado: 'Pendiente',
  observaciones: ''
})

const filtrosBusqueda = ref({
  busqueda: '',
  estado: '' as '' | 'Pendiente' | 'En Revisión' | 'Derivado' | 'Atendido' | 'Archivado',
  tipo_codigo: '',
  fecha_desde: '',
  fecha_hasta: ''
})

// Computed
const totalDocumentos = computed(() => paginacion.value.total)

// Métodos
const cargarDocumentos = async () => {
  await obtenerDocumentosRecibidos()
}

const cargarTipos = async () => {
  await obtenerDocumentosTipos()
}

const actualizarTipoNombre = () => {
  const tipoSeleccionado = tiposRecibidos.value.find(
    tipo => tipo.codigo === formularioDocumento.value.tipo_codigo
  )
  if (tipoSeleccionado) {
    formularioDocumento.value.tipo_nombre = tipoSeleccionado.nombre
  }
}

const guardarDocumento = async () => {
  try {
    limpiarError()
    
    if (modoEdicion.value && documentoEditando.value) {
      await actualizarDocumentoRecibido(documentoEditando.value, formularioDocumento.value)
    } else {
      await crearDocumentoRecibido(formularioDocumento.value)
    }
    
    limpiarFormulario()
    await cargarDocumentos()
  } catch (err) {
    console.error('Error al guardar documento:', err)
  }
}

const editarDocumento = (documento: DocumentoRecibido) => {
  modoEdicion.value = true
  documentoEditando.value = documento.id
  
  formularioDocumento.value = {
    nro_documento: documento.nro_documento || '',
    fecha_recepcion: documento.fecha_recepcion || '',
    remitente: documento.remitente || '',
    asunto: documento.asunto || '',
    tipo_codigo: documento.tipo_codigo || '',
    tipo_nombre: documento.tipo_nombre || '',
    archivo_url: documento.archivo_url || '',
    estado: documento.estado || 'Pendiente',
    observaciones: documento.observaciones || ''
  }
}

const eliminarDocumento = async (id: string) => {
  if (confirm('¿Está seguro de que desea eliminar este documento?')) {
    try {
      await eliminarDocumentoRecibido(id)
      await cargarDocumentos()
    } catch (err) {
      console.error('Error al eliminar documento:', err)
    }
  }
}

const cancelarEdicion = () => {
  modoEdicion.value = false
  documentoEditando.value = null
  limpiarFormulario()
}

const limpiarFormulario = () => {
  formularioDocumento.value = {
    nro_documento: '',
    fecha_recepcion: '',
    remitente: '',
    asunto: '',
    tipo_codigo: '',
    tipo_nombre: '',
    archivo_url: '',
    estado: 'Pendiente',
    observaciones: ''
  }
}

const buscarDocumentosDebounced = useDebounceFn(async () => {
  if (filtrosBusqueda.value.busqueda.trim()) {
    await buscarDocumentos(filtrosBusqueda.value.busqueda)
  } else {
    await cargarDocumentos()
  }
}, 300)

const aplicarFiltros = async () => {
  const filtros: any = {}
  
  if (filtrosBusqueda.value.estado) {
    filtros.estado = filtrosBusqueda.value.estado
  }
  
  if (filtrosBusqueda.value.tipo_codigo) {
    filtros.tipo_codigo = filtrosBusqueda.value.tipo_codigo
  }
  
  if (filtrosBusqueda.value.fecha_desde) {
    filtros.fecha_desde = filtrosBusqueda.value.fecha_desde
  }
  
  if (filtrosBusqueda.value.fecha_hasta) {
    filtros.fecha_hasta = filtrosBusqueda.value.fecha_hasta
  }
  
  await obtenerDocumentosRecibidos({ filtros })
}

const limpiarFiltros = async () => {
  filtrosBusqueda.value = {
    busqueda: '',
    estado: '',
    tipo_codigo: '',
    fecha_desde: '',
    fecha_hasta: ''
  }
  await cargarDocumentos()
}

const cambiarPagina = async (nuevaPagina: number) => {
  if (nuevaPagina >= 1 && nuevaPagina <= totalPaginas.value) {
    await obtenerDocumentosRecibidos({ page: nuevaPagina })
  }
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return 'Sin fecha'
  return new Date(fecha).toLocaleDateString('es-ES')
}

const getEstadoClase = (estado: string) => {
  const clases = {
    'Pendiente': 'bg-yellow-100 text-yellow-800',
    'En Revisión': 'bg-orange-100 text-orange-800',
    'Derivado': 'bg-purple-100 text-purple-800',
    'Atendido': 'bg-green-100 text-green-800',
    'Archivado': 'bg-gray-100 text-gray-800'
  }
  return clases[estado as keyof typeof clases] || 'bg-gray-100 text-gray-800'
}

const abrirArchivo = (url: string) => {
  window.open(url, '_blank')
}

// Inicialización
onMounted(async () => {
  await Promise.all([
    cargarDocumentos(),
    cargarTipos()
  ])
})
</script>