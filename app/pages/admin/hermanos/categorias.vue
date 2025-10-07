<template>
  <div class="container mx-auto px-4 py-8">
    <div class="mb-8">
      <h1 class="text-3xl font-bold text-gray-900">Administración de Categorías de Hermanos</h1>
      <p class="mt-2 text-gray-600">Gestiona las categorías, cuadrillas e instrumentos del sistema</p>
    </div>

    <!-- Tabs de navegación -->
    <div class="mb-8">
      <nav class="flex space-x-8" aria-label="Tabs">
        <button
          v-for="tab in tabs"
          :key="tab.id"
          @click="activeTab = tab.id"
          :class="[
            activeTab === tab.id
              ? 'border-purple-500 text-purple-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300',
            'whitespace-nowrap py-2 px-1 border-b-2 font-medium text-sm'
          ]"
        >
          {{ tab.name }}
        </button>
      </nav>
    </div>

    <!-- Contenido de las tabs -->
    <div class="bg-white shadow rounded-lg">
      <!-- Tab de Categorías -->
      <div v-if="activeTab === 'categorias'" class="p-6">
        <div class="flex justify-between items-center mb-6">
          <h2 class="text-xl font-semibold text-gray-900">Categorías</h2>
          <button
            @click="openCategoriaModal()"
            class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-md text-sm font-medium"
          >
            Nueva Categoría
          </button>
        </div>

        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Nombre
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Descripción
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
              <tr v-for="categoria in categorias" :key="categoria.id">
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  {{ categoria.nombre }}
                </td>
                <td class="px-6 py-4 text-sm text-gray-500">
                  {{ categoria.descripcion }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  <span v-if="categoria.es_categoria_base" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                    Base
                  </span>
                  <span v-else-if="categoria.es_especializacion" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                    Especialización
                  </span>
                  <span v-else class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-purple-100 text-purple-800">
                    Administrativa
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  <span :class="[
                    categoria.activo 
                      ? 'bg-green-100 text-green-800' 
                      : 'bg-red-100 text-red-800',
                    'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium'
                  ]">
                    {{ categoria.activo ? 'Activo' : 'Inactivo' }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <button
                    @click="openCategoriaModal(categoria)"
                    class="text-purple-600 hover:text-purple-900 mr-3"
                  >
                    Editar
                  </button>
                  <button
                    @click="toggleCategoriaStatus(categoria)"
                    :class="[
                      categoria.activo 
                        ? 'text-red-600 hover:text-red-900' 
                        : 'text-green-600 hover:text-green-900'
                    ]"
                  >
                    {{ categoria.activo ? 'Desactivar' : 'Activar' }}
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Tab de Cuadrillas -->
      <div v-if="activeTab === 'cuadrillas'" class="p-6">
        <div class="flex justify-between items-center mb-6">
          <h2 class="text-xl font-semibold text-gray-900">Cuadrillas</h2>
          <button
            @click="openCuadrillaModal()"
            class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-md text-sm font-medium"
          >
            Nueva Cuadrilla
          </button>
        </div>

        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Número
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
              <tr v-for="cuadrilla in cuadrillas" :key="cuadrilla.id">
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  {{ cuadrilla.numero_cuadrilla }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ cuadrilla.nombre }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ cuadrilla.categoria_nombre || 'Todas' }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  <span :class="[
                    cuadrilla.activo 
                      ? 'bg-green-100 text-green-800' 
                      : 'bg-red-100 text-red-800',
                    'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium'
                  ]">
                    {{ cuadrilla.activo ? 'Activo' : 'Inactivo' }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <button
                    @click="openCuadrillaModal(cuadrilla)"
                    class="text-purple-600 hover:text-purple-900 mr-3"
                  >
                    Editar
                  </button>
                  <button
                    @click="toggleCuadrillaStatus(cuadrilla)"
                    :class="[
                      cuadrilla.activo 
                        ? 'text-red-600 hover:text-red-900' 
                        : 'text-green-600 hover:text-green-900'
                    ]"
                  >
                    {{ cuadrilla.activo ? 'Desactivar' : 'Activar' }}
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Tab de Instrumentos -->
      <div v-if="activeTab === 'instrumentos'" class="p-6">
        <div class="flex justify-between items-center mb-6">
          <h2 class="text-xl font-semibold text-gray-900">Instrumentos</h2>
          <button
            @click="openInstrumentoModal()"
            class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-md text-sm font-medium"
          >
            Nuevo Instrumento
          </button>
        </div>

        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Nombre
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Tipo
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
              <tr v-for="instrumento in instrumentos" :key="instrumento.id">
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  {{ instrumento.nombre }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ instrumento.tipo_instrumento }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ instrumento.categoria_nombre || 'Todas' }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  <span :class="[
                    instrumento.activo 
                      ? 'bg-green-100 text-green-800' 
                      : 'bg-red-100 text-red-800',
                    'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium'
                  ]">
                    {{ instrumento.activo ? 'Activo' : 'Inactivo' }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <button
                    @click="openInstrumentoModal(instrumento)"
                    class="text-purple-600 hover:text-purple-900 mr-3"
                  >
                    Editar
                  </button>
                  <button
                    @click="toggleInstrumentoStatus(instrumento)"
                    :class="[
                      instrumento.activo 
                        ? 'text-red-600 hover:text-red-900' 
                        : 'text-green-600 hover:text-green-900'
                    ]"
                  >
                    {{ instrumento.activo ? 'Desactivar' : 'Activar' }}
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Tab de Asignaciones -->
      <div v-if="activeTab === 'asignaciones'" class="p-6">
        <div class="flex justify-between items-center mb-6">
          <h2 class="text-xl font-semibold text-gray-900">Asignaciones Activas</h2>
          <div class="flex space-x-2">
            <input
              v-model="searchTerm"
              type="text"
              placeholder="Buscar hermano..."
              class="px-3 py-2 border border-gray-300 rounded-md text-sm"
            />
            <button
              @click="loadAsignaciones"
              class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-md text-sm font-medium"
            >
              Buscar
            </button>
          </div>
        </div>

        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Hermano
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Categoría
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Cuadrilla
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Instrumento
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Fecha Asignación
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="asignacion in asignaciones" :key="asignacion.id">
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  {{ asignacion.hermano_nombre }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ asignacion.categoria_nombre }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ asignacion.cuadrilla_nombre || '-' }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ asignacion.instrumento_nombre || '-' }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ formatDate(asignacion.fecha_asignacion) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <button
                    @click="finalizarAsignacion(asignacion)"
                    class="text-red-600 hover:text-red-900"
                    :disabled="asignacion.categoria_nombre === 'aspirante'"
                  >
                    Finalizar
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Modales aquí (se implementarían por separado) -->
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

// Interfaces
interface Asignacion {
  id: number
  hermano_nombre: string
  categoria_nombre: string
  cuadrilla_nombre?: string
  instrumento_nombre?: string
  fecha_asignacion: string
}

// Estados reactivos
const categorias = ref<any[]>([])
const cuadrillas = ref<any[]>([])
const instrumentos = ref<any[]>([])
const loading = ref(false)
const error = ref('')

// Computed properties
const categoriasBase = computed(() => 
  categorias.value.filter(cat => cat.es_categoria_base)
)

const especializaciones = computed(() => 
  categorias.value.filter(cat => cat.es_especializacion)
)

const cargosAdministrativos = computed(() => 
  categorias.value.filter(cat => !cat.es_categoria_base && !cat.es_especializacion)
)

// Métodos para cargar datos
const getCategorias = async () => {
  try {
    loading.value = true
    const response = await $fetch('/api/hermanos/categorias') as { success: boolean; data?: any[]; message?: string }
    if (response.success && response.data) {
      categorias.value = response.data
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar categorías'
    console.error('Error al cargar categorías:', err)
  } finally {
    loading.value = false
  }
}

const getCuadrillas = async (categoriaId?: number) => {
  try {
    loading.value = true
    const url = categoriaId 
      ? `/api/hermanos/categorias/cuadrillas?categoria_id=${categoriaId}`
      : '/api/hermanos/categorias/cuadrillas'
    const response = await $fetch(url) as { success: boolean; data?: any[]; message?: string }
    if (response.success && response.data) {
      cuadrillas.value = response.data
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar cuadrillas'
    console.error('Error al cargar cuadrillas:', err)
  } finally {
    loading.value = false
  }
}

const getInstrumentos = async (categoriaId?: number) => {
  try {
    loading.value = true
    const url = categoriaId 
      ? `/api/hermanos/categorias/instrumentos?categoria_id=${categoriaId}`
      : '/api/hermanos/categorias/instrumentos'
    const response = await $fetch(url) as { success: boolean; data?: any[]; message?: string }
    if (response.success && response.data) {
      instrumentos.value = response.data
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar instrumentos'
    console.error('Error al cargar instrumentos:', err)
  } finally {
    loading.value = false
  }
}

const finalizarAsignacionAPI = async (asignacionId: number) => {
  try {
    loading.value = true
    const response = await $fetch(`/api/hermanos/asignaciones/${asignacionId}/finalizar`, {
      method: 'POST'
    }) as { success: boolean; message?: string }
    if (!response.success) {
      throw new Error(response.message || 'Error al finalizar asignación')
    }
  } catch (err: any) {
    error.value = err.message || 'Error al finalizar asignación'
    console.error('Error al finalizar asignación:', err)
    throw err
  } finally {
    loading.value = false
  }
}

// Estados locales
const activeTab = ref('categorias')
const searchTerm = ref('')
const asignaciones = ref<Asignacion[]>([])

const tabs = [
  { id: 'categorias', name: 'Categorías' },
  { id: 'cuadrillas', name: 'Cuadrillas' },
  { id: 'instrumentos', name: 'Instrumentos' },
  { id: 'asignaciones', name: 'Asignaciones' }
]

// Métodos
const loadAsignaciones = async () => {
  // Implementar búsqueda de asignaciones
  console.log('Cargar asignaciones para:', searchTerm.value)
}

const openCategoriaModal = (categoria?: any) => {
  console.log('Abrir modal de categoría:', categoria)
}

const openCuadrillaModal = (cuadrilla?: any) => {
  console.log('Abrir modal de cuadrilla:', cuadrilla)
}

const openInstrumentoModal = (instrumento?: any) => {
  console.log('Abrir modal de instrumento:', instrumento)
}

const toggleCategoriaStatus = async (categoria: any) => {
  console.log('Toggle status categoría:', categoria)
}

const toggleCuadrillaStatus = async (cuadrilla: any) => {
  console.log('Toggle status cuadrilla:', cuadrilla)
}

const toggleInstrumentoStatus = async (instrumento: any) => {
  console.log('Toggle status instrumento:', instrumento)
}

const finalizarAsignacion = async (asignacion: any) => {
  if (confirm('¿Estás seguro de finalizar esta asignación?')) {
    try {
      await finalizarAsignacionAPI(asignacion.id)
      await loadAsignaciones()
    } catch (error) {
      console.error('Error al finalizar asignación:', error)
    }
  }
}

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleDateString('es-ES')
}

// Inicialización
onMounted(async () => {
  await getCategorias()
  await getCuadrillas()
  await getInstrumentos()
})
</script>