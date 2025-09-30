<template>
  <div class="p-6">
    <div class="mb-6">
      <h2 class="text-lg font-semibold text-gray-900 mb-2">Gestión de Tipos de Documentos</h2>
      <p class="text-sm text-gray-600">Administra los tipos de documentos para correspondencia recibida y emitida</p>
    </div>

    <!-- Mensaje de error global -->
    <div v-if="error" class="mb-4 bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded">
      {{ error }}
    </div>

    <!-- Formulario para crear/editar tipo de documento -->
    <div class="bg-gray-50 rounded-lg p-6 mb-6">
      <h3 class="text-md font-medium text-gray-900 mb-4">
        {{ editandoTipo ? 'Editar Tipo de Documento' : 'Nuevo Tipo de Documento' }}
      </h3>
      
      <form @submit.prevent="guardarTipo" class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Código *</label>
          <input
            v-model="formularioTipo.codigo"
            type="text"
            required
            maxlength="10"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Ej: OFICIO"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Nombre *</label>
          <input
            v-model="formularioTipo.nombre"
            type="text"
            required
            maxlength="100"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Nombre descriptivo del tipo"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Categoría *</label>
          <select
            v-model="formularioTipo.categoria"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Seleccionar categoría</option>
            <option value="Recibido">Documento Recibido</option>
            <option value="Emitido">Documento Emitido</option>
          </select>
        </div>

        <div class="flex items-center">
          <input
            v-model="estadoActivo"
            type="checkbox"
            id="estado"
            class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
          />
          <label for="estado" class="ml-2 block text-sm text-gray-700">
            Activo
          </label>
        </div>

        <div class="md:col-span-2 flex gap-3">
          <button
            type="submit"
            :disabled="loading"
            class="px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <span v-if="loading" class="inline-flex items-center">
              <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              Guardando...
            </span>
            <span v-else>
              {{ editandoTipo ? 'Actualizar' : 'Crear' }} Tipo
            </span>
          </button>
          
          <button
            v-if="editandoTipo"
            type="button"
            @click="cancelarEdicion"
            class="px-4 py-2 bg-gray-500 text-white rounded-md hover:bg-gray-600 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
          >
            Cancelar
          </button>
        </div>
      </form>
    </div>

    <!-- Filtros -->
    <div class="bg-white rounded-lg shadow-sm border p-4 mb-6">
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Buscar</label>
          <input
            v-model="filtrosBusqueda.buscar"
            type="text"
            placeholder="Código o nombre..."
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Categoría</label>
          <select
            v-model="filtrosBusqueda.categoria"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Todas</option>
            <option value="Recibido">Documento Recibido</option>
            <option value="Emitido">Documento Emitido</option>
          </select>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
          <select
            v-model="filtrosBusqueda.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option value="Activo">Activo</option>
            <option value="Inactivo">Inactivo</option>
          </select>
        </div>
        
        <div class="flex items-end">
          <button
            @click="limpiarFiltros"
            class="px-4 py-2 bg-gray-500 text-white rounded-md hover:bg-gray-600 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
          >
            Limpiar
          </button>
        </div>
      </div>
    </div>

    <!-- Tabla de tipos de documentos -->
    <div class="bg-white rounded-lg shadow-sm border overflow-hidden">
      <div class="px-6 py-4 border-b border-gray-200">
        <h3 class="text-lg font-medium text-gray-900">
          Tipos de Documentos ({{ paginacion.total }})
        </h3>
      </div>
      
      <div v-if="loading && !documentosTipos.length" class="p-8 text-center">
        <div class="inline-flex items-center">
          <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-gray-500" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          Cargando tipos de documentos...
        </div>
      </div>

      <div v-else-if="!documentosTipos.length" class="p-8 text-center text-gray-500">
        No se encontraron tipos de documentos
      </div>

      <div v-else class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Código
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Nombre
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Categoría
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
            <tr v-for="tipo in documentosTipos" :key="tipo.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                {{ tipo.codigo }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ tipo.nombre }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                <span :class="[
                  'inline-flex px-2 py-1 text-xs font-semibold rounded-full',
                  tipo.categoria === 'Recibido' ? 'bg-blue-100 text-blue-800' : 'bg-green-100 text-green-800'
                ]">
                  {{ tipo.categoria }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                <span :class="[
                  'inline-flex px-2 py-1 text-xs font-semibold rounded-full',
                  tipo.estado === 'Activo' ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'
                ]">
                  {{ tipo.estado }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm font-medium space-x-2">
                <button
                  @click="editarTipo(tipo)"
                  class="text-blue-600 hover:text-blue-900"
                >
                  Editar
                </button>
                <button
                  @click="confirmarEliminar(tipo)"
                  class="text-red-600 hover:text-red-900"
                >
                  Eliminar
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
            Mostrando {{ (paginacion.page - 1) * paginacion.limit + 1 }} a {{ Math.min(paginacion.page * paginacion.limit, paginacion.total) }} de {{ paginacion.total }} resultados
          </div>
          <div class="flex space-x-2">
            <button
              @click="cambiarPagina(paginacion.page - 1)"
              :disabled="paginacion.page <= 1"
              class="px-3 py-1 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Anterior
            </button>
            <button
              @click="cambiarPagina(paginacion.page + 1)"
              :disabled="paginacion.page >= totalPaginas"
              class="px-3 py-1 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Siguiente
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import type { DocumentoTipo } from '~/composables/useDocumentosTipos'

// Composables
const { 
  documentosTipos, 
  loading, 
  error, 
  paginacion,
  totalPaginas,
  obtenerDocumentosTipos, 
  crearDocumentoTipo, 
  actualizarDocumentoTipo, 
  eliminarDocumentoTipo 
} = useDocumentosTipos()

// Estado reactivo
const editandoTipo = ref<DocumentoTipo | null>(null)
const formularioTipo = ref({
  codigo: '',
  nombre: '',
  categoria: '' as 'Recibido' | 'Emitido' | ''
})

const estadoActivo = ref(true)

const filtrosBusqueda = ref({
  buscar: '',
  categoria: '' as 'Recibido' | 'Emitido' | '',
  estado: '' as 'Activo' | 'Inactivo' | ''
})

// Watchers para filtros
watch(filtrosBusqueda, () => {
  const filtros: any = {}
  
  if (filtrosBusqueda.value.buscar) {
    filtros.nombre = filtrosBusqueda.value.buscar
    filtros.codigo = filtrosBusqueda.value.buscar
  }
  
  if (filtrosBusqueda.value.categoria) {
    filtros.categoria = filtrosBusqueda.value.categoria
  }
  
  if (filtrosBusqueda.value.estado) {
    filtros.estado = filtrosBusqueda.value.estado
  }
  
  obtenerDocumentosTipos({
    page: 1,
    filtros
  })
}, { deep: true })

// Métodos
const guardarTipo = async () => {
  try {
    const datos = {
      codigo: formularioTipo.value.codigo,
      nombre: formularioTipo.value.nombre,
      categoria: formularioTipo.value.categoria as 'Recibido' | 'Emitido',
      estado: estadoActivo.value ? 'Activo' as const : 'Inactivo' as const
    }
    
    if (editandoTipo.value) {
      await actualizarDocumentoTipo(editandoTipo.value.id, datos)
    } else {
      await crearDocumentoTipo(datos)
    }
    
    limpiarFormulario()
    await obtenerDocumentosTipos()
  } catch (err) {
    console.error('Error al guardar tipo:', err)
  }
}

const editarTipo = (tipo: DocumentoTipo) => {
  editandoTipo.value = tipo
  formularioTipo.value = {
    codigo: tipo.codigo,
    nombre: tipo.nombre,
    categoria: tipo.categoria
  }
  estadoActivo.value = tipo.estado === 'Activo'
}

const cancelarEdicion = () => {
  editandoTipo.value = null
  limpiarFormulario()
}

const limpiarFormulario = () => {
  formularioTipo.value = {
    codigo: '',
    nombre: '',
    categoria: ''
  }
  estadoActivo.value = true
}

const confirmarEliminar = async (tipo: DocumentoTipo) => {
  if (confirm(`¿Estás seguro de eliminar el tipo "${tipo.nombre}"?`)) {
    try {
      await eliminarDocumentoTipo(tipo.id)
      await obtenerDocumentosTipos()
    } catch (err) {
      console.error('Error al eliminar tipo:', err)
    }
  }
}

const limpiarFiltros = () => {
  filtrosBusqueda.value = {
    buscar: '',
    categoria: '',
    estado: ''
  }
}

const cambiarPagina = (pagina: number) => {
  const filtros: any = {}
  
  if (filtrosBusqueda.value.buscar) {
    filtros.nombre = filtrosBusqueda.value.buscar
    filtros.codigo = filtrosBusqueda.value.buscar
  }
  
  if (filtrosBusqueda.value.categoria) {
    filtros.categoria = filtrosBusqueda.value.categoria
  }
  
  if (filtrosBusqueda.value.estado) {
    filtros.estado = filtrosBusqueda.value.estado
  }
  
  obtenerDocumentosTipos({
    page: pagina,
    filtros
  })
}

// Cargar datos iniciales
onMounted(() => {
  obtenerDocumentosTipos()
})
</script>