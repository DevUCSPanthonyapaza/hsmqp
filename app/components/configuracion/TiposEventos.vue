<template>
  <div class="space-y-6 p-6">
    <!-- Header -->
    <div>
      <h3 class="text-lg font-medium text-gray-900">Tipos de Eventos</h3>
      <p class="mt-1 text-sm text-gray-500">
        Gestiona los tipos de eventos disponibles en el sistema
      </p>
    </div>

    <!-- Formulario para crear/editar -->
    <div class="bg-gray-50 p-6 rounded-lg shadow-sm ">
      <h4 class="text-md font-medium text-gray-900 mb-4">
        {{ tipoEditando ? 'Editar Tipo de Evento' : 'Nuevo Tipo de Evento' }}
      </h4>
      
      <form @submit.prevent="guardarTipoEvento" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Código *</label>
          <input
            v-model="formulario.codigo_evento"
            type="text"
            required
            maxlength="50"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Ej: CONF, TALLER, REUNION"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Evento *</label>
          <input
            v-model="formulario.tipo_evento"
            type="text"
            required
            maxlength="100"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Ej: Conferencia, Taller, Reunión"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Descripción *</label>
          <input
            v-model="formulario.descripcion"
            type="text"
            required
            maxlength="100"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Descripción del tipo de evento"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
          <select
            v-model="formulario.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="ACTIVO">Activo</option>
            <option value="INACTIVO">Inactivo</option>
          </select>
        </div>
        
        <div class="md:col-span-2 lg:col-span-4 flex justify-end space-x-3 pt-4">
          <button
            v-if="tipoEditando"
            type="button"
            @click="limpiarFormulario"
            class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 hover:bg-gray-200 rounded-md focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500"
          >
            Cancelar
          </button>
          <button
            type="submit"
            :disabled="guardando"
            class="px-4 py-2 text-sm font-medium text-white bg-purple-600 hover:bg-purple-700 rounded-md focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 disabled:opacity-50"
          >
            {{ guardando ? 'Guardando...' : (tipoEditando ? 'Actualizar' : 'Crear') }}
          </button>
        </div>
      </form>
    </div>

    <!-- Filtros -->
    <div class="border rounded-lg p-4">
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Buscar</label>
          <input
            v-model="filtros.search"
            type="text"
            placeholder="Código o nombre del tipo..."
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          />
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
          <select
            v-model="filtros.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todos</option>
            <option value="ACTIVO">Activo</option>
            <option value="INACTIVO">Inactivo</option>
          </select>
        </div>
        <div class="flex items-end">
          <button
            @click="limpiarFiltros"
            class="w-full px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 hover:bg-gray-200 rounded-md focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500"
          >
            Limpiar Filtros
          </button>
        </div>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-8">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Tabla -->
    <div v-else class="bg-white shadow-sm rounded-lg overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Código
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Tipo de Evento
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Descripción
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Estado
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Fecha Creación
            </th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
              Acciones
            </th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="tipo in tiposEventos" :key="tipo.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ tipo.codigo_evento }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ tipo.tipo_evento }}
            </td>
            <td class="px-6 py-4 text-sm text-gray-900">
              {{ tipo.descripcion }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="[
                'inline-flex px-2 py-1 text-xs font-semibold rounded-full',
                tipo.estado === 'ACTIVO' 
                  ? 'bg-green-100 text-green-800' 
                  : 'bg-red-100 text-red-800'
              ]">
                {{ tipo.estado }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              {{ formatearFecha(tipo.created_at) }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
              <div class="flex justify-end space-x-2">
                <button
                  @click="editarTipo(tipo)"
                  class="text-blue-600 hover:text-blue-900"
                  title="Editar"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                  </svg>
                </button>
                <button
                  @click="cambiarEstado(tipo)"
                  :class="[
                    'hover:opacity-75',
                    tipo.estado === 'ACTIVO' ? 'text-red-600' : 'text-green-600'
                  ]"
                  :title="tipo.estado === 'ACTIVO' ? 'Desactivar' : 'Activar'"
                >
                  <svg v-if="tipo.estado === 'ACTIVO'" class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 18.364A9 9 0 005.636 5.636m12.728 12.728L5.636 5.636m12.728 12.728L18.364 5.636M5.636 18.364l12.728-12.728"></path>
                  </svg>
                  <svg v-else class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                  </svg>
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Empty state -->
      <div v-if="tiposEventos.length === 0" class="text-center py-12">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No hay tipos de eventos</h3>
        <p class="mt-1 text-sm text-gray-500">Comienza creando un nuevo tipo de evento.</p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Estados reactivos
const loading = ref(false)
const guardando = ref(false)
const tiposEventos = ref<any[]>([])
const tipoEditando = ref<any>(null)

// Filtros
const filtros = ref({
  search: '',
  estado: ''
})

// Formulario reactivo
const formulario = ref({
  codigo_evento: '',
  tipo_evento: '',
  descripcion: '',
  estado: 'ACTIVO'
})

// Watchers para filtros
let searchTimeout: NodeJS.Timeout | null = null
watch(() => filtros.value.search, () => {
  if (searchTimeout) clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    cargarTiposEventos()
  }, 300)
})

watch(() => filtros.value.estado, () => {
  cargarTiposEventos()
})

// Métodos
const cargarTiposEventos = async () => {
  try {
    loading.value = true
    const params = new URLSearchParams()
    
    if (filtros.value.search) {
      params.append('search', filtros.value.search)
    }
    if (filtros.value.estado) {
      params.append('estado', filtros.value.estado)
    }
    
    const response = await $fetch(`/api/evento-tipos?${params}`) as any
    tiposEventos.value = response.data || []
  } catch (error) {
    console.error('Error al cargar tipos de eventos:', error)
    tiposEventos.value = []
  } finally {
    loading.value = false
  }
}

const editarTipo = (tipo: any) => {
  tipoEditando.value = tipo
  formulario.value.codigo_evento = tipo.codigo_evento
  formulario.value.tipo_evento = tipo.tipo_evento
  formulario.value.descripcion = tipo.descripcion
  formulario.value.estado = tipo.estado
}

const limpiarFormulario = () => {
  tipoEditando.value = null
  formulario.value.codigo_evento = ''
  formulario.value.tipo_evento = ''
  formulario.value.descripcion = ''
  formulario.value.estado = 'ACTIVO'
}

const guardarTipoEvento = async () => {
  try {
    guardando.value = true
    
    const url = tipoEditando.value 
      ? `/api/evento-tipos/${tipoEditando.value.id}`
      : '/api/evento-tipos'
    
    const method = tipoEditando.value ? 'PUT' : 'POST'
    
    const response = await $fetch(url, {
      method,
      body: formulario.value
    }) as any
    
    if (response?.success) {
      await cargarTiposEventos()
      limpiarFormulario()
    }
  } catch (error) {
    console.error('Error al guardar tipo de evento:', error)
  } finally {
    guardando.value = false
  }
}

const cambiarEstado = async (tipo: any) => {
  try {
    const nuevoEstado = tipo.estado === 'ACTIVO' ? 'INACTIVO' : 'ACTIVO'
    
    const response = await $fetch(`/api/evento-tipos/${tipo.id}`, {
      method: 'PUT',
      body: {
        codigo_evento: tipo.codigo_evento,
        tipo_evento: tipo.tipo_evento,
        descripcion: tipo.descripcion,
        estado: nuevoEstado
      }
    }) as any
    
    if (response?.success) {
      await cargarTiposEventos()
    }
  } catch (error) {
    console.error('Error al cambiar estado:', error)
  }
}

const limpiarFiltros = () => {
  filtros.value = {
    search: '',
    estado: ''
  }
}

const formatearFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

// Cargar datos al montar el componente
onMounted(() => {
  cargarTiposEventos()
})
</script>