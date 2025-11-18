<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-100 p-4 sm:p-6 lg:p-8">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-6">
      <div>
        <div class="flex items-center space-x-3">
          <NuxtLink 
            to="/egresos"
            class="p-2 hover:bg-purple-200 rounded-lg transition-colors"
          >
            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
          </NuxtLink>
          <h1 class="text-2xl sm:text-3xl font-bold text-gray-800">Gestión de Categorías</h1>
        </div>
        <p class="text-sm sm:text-base text-gray-600 mt-1 ml-11">
          Administra las categorías de egresos de la hermandad
        </p>
      </div>
      <button
        @click="abrirModalNueva"
        class="mt-4 sm:mt-0 bg-purple-600 hover:bg-purple-700 text-white font-bold py-2 px-4 rounded-lg flex items-center transition-colors shadow-sm hover:shadow-md"
      >
        <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
        </svg>
        Nueva Categoría
      </button>
    </div>

    <!-- Filtros -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 mb-6">
      <div class="flex flex-col sm:flex-row gap-4">
        <!-- Búsqueda -->
        <div class="flex-1">
          <div class="relative">
            <svg class="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
            </svg>
            <input
              v-model="filtros.busqueda"
              type="text"
              placeholder="Buscar por código o nombre..."
              class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
            />
          </div>
        </div>

        <!-- Tipo de Gasto -->
        <select
          v-model="filtros.tipoGasto"
          class="px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
        >
          <option value="">Todos los tipos</option>
          <option value="corriente">Gasto Corriente</option>
          <option value="capital">Gasto de Capital</option>
          <option value="extraordinario">Gasto Extraordinario</option>
          <option value="formacion">Formación</option>
          <option value="comunicacion">Comunicación</option>
        </select>

        <!-- Estado -->
        <select
          v-model="filtros.activo"
          class="px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
        >
          <option value="">Todos los estados</option>
          <option value="true">Activos</option>
          <option value="false">Inactivos</option>
        </select>

        <!-- Botón Limpiar -->
        <button
          @click="limpiarFiltros"
          class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
        >
          Limpiar
        </button>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="bg-white rounded-lg shadow-sm border border-gray-200 p-8">
      <div class="flex justify-center items-center">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600"></div>
        <p class="ml-4 text-gray-600">Cargando categorías...</p>
      </div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-lg p-6">
      <div class="flex items-center justify-center text-center">
        <div>
          <svg class="w-12 h-12 text-red-500 mx-auto mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
          </svg>
          <h3 class="text-lg font-semibold text-red-900 mb-2">Error al cargar categorías</h3>
          <p class="text-sm text-red-700 mb-4">{{ error }}</p>
          <button 
            @click="cargarCategorias"
            class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors"
          >
            Reintentar
          </button>
        </div>
      </div>
    </div>

    <!-- Tabla -->
    <div v-else class="bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden">
      <!-- Empty State -->
      <div v-if="categoriasFiltradas.length === 0" class="text-center py-12">
        <svg class="w-16 h-16 text-gray-300 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 13h6m-3-3v6m-9 1V7a2 2 0 012-2h6l2 2h6a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/>
        </svg>
        <p class="text-gray-500 text-lg font-medium">No se encontraron categorías</p>
        <p class="text-gray-400 text-sm mt-1">Intenta ajustar los filtros o crea una nueva categoría</p>
      </div>

      <!-- Tabla con datos -->
      <div v-else class="overflow-x-auto">
        <table class="w-full">
          <thead class="bg-gray-50 border-b border-gray-200">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Código</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Nombre</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tipo de Gasto</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Aprobación</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Monto Máximo</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr 
              v-for="categoria in categoriasFiltradas" 
              :key="categoria.id"
              class="hover:bg-gray-50 transition-colors"
            >
              <!-- Código con color -->
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="flex items-center">
                  <div 
                    class="w-3 h-3 rounded-full mr-2"
                    :style="{ backgroundColor: categoria.color || '#9333EA' }"
                  ></div>
                  <span class="text-sm font-medium text-gray-900">{{ categoria.codigo }}</span>
                </div>
              </td>

              <!-- Nombre y Descripción -->
              <td class="px-6 py-4">
                <div class="text-sm font-medium text-gray-900">{{ categoria.nombre }}</div>
                <div class="text-xs text-gray-500">{{ categoria.descripcion || 'Sin descripción' }}</div>
              </td>

              <!-- Tipo de Gasto -->
              <td class="px-6 py-4 whitespace-nowrap">
                <span 
                  :class="[
                    'px-2 py-1 text-xs font-medium rounded-full',
                    getTipoGastoClass(categoria.tipo_gasto)
                  ]"
                >
                  {{ getTipoGastoTexto(categoria.tipo_gasto) }}
                </span>
              </td>

              <!-- Requiere Aprobación -->
              <td class="px-6 py-4 whitespace-nowrap">
                <span 
                  :class="[
                    'px-2 py-1 text-xs font-medium rounded-full',
                    categoria.requiere_aprobacion 
                      ? 'bg-orange-100 text-orange-700' 
                      : 'bg-green-100 text-green-700'
                  ]"
                >
                  {{ categoria.requiere_aprobacion ? 'Requiere' : 'No requiere' }}
                </span>
              </td>

              <!-- Monto Máximo -->
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ categoria.monto_maximo_sin_aprobacion 
                  ? `S/ ${categoria.monto_maximo_sin_aprobacion.toFixed(2)}` 
                  : 'Sin límite' 
                }}
              </td>

              <!-- Estado -->
              <td class="px-6 py-4 whitespace-nowrap">
                <span 
                  :class="[
                    'px-2 py-1 text-xs font-medium rounded-full',
                    categoria.activo 
                      ? 'bg-green-100 text-green-700' 
                      : 'bg-gray-100 text-gray-700'
                  ]"
                >
                  {{ categoria.activo ? 'Activo' : 'Inactivo' }}
                </span>
              </td>

              <!-- Acciones -->
              <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                <div class="flex items-center space-x-3">
                  <button 
                    @click="abrirModalEditar(categoria)"
                    class="text-blue-600 hover:text-blue-900 transition-colors"
                    title="Editar"
                  >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
                    </svg>
                  </button>
                  <button 
                    @click="confirmarEliminar(categoria)"
                    class="text-red-600 hover:text-red-900 transition-colors"
                    title="Eliminar"
                  >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                    </svg>
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- Modal Crear/Editar -->
    <div 
      v-if="modalAbierto" 
      class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50"
      @click.self="cerrarModal"
    >
      <div class="bg-white rounded-lg shadow-xl max-w-2xl w-full max-h-[90vh] overflow-y-auto">
        <!-- Header del Modal -->
        <div class="flex items-center justify-between p-6 border-b border-gray-200">
          <h2 class="text-2xl font-bold text-gray-900">
            {{ categoriaEditando ? 'Editar Categoría' : 'Nueva Categoría' }}
          </h2>
          <button 
            @click="cerrarModal"
            class="text-gray-400 hover:text-gray-600 transition-colors"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
            </svg>
          </button>
        </div>

        <!-- Formulario -->
        <form @submit.prevent="guardarCategoria" class="p-6 space-y-4">
          <!-- Código y Nombre -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Código <span class="text-red-500">*</span>
              </label>
              <input
                v-model="formData.codigo"
                type="text"
                required
                placeholder="Ej: CAT-001"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Nombre <span class="text-red-500">*</span>
              </label>
              <input
                v-model="formData.nombre"
                type="text"
                required
                placeholder="Nombre de la categoría"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              />
            </div>
          </div>

          <!-- Descripción -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Descripción
            </label>
            <textarea
              v-model="formData.descripcion"
              rows="3"
              placeholder="Descripción detallada de la categoría"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 resize-none"
            ></textarea>
          </div>

          <!-- Tipo de Gasto y Color -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Tipo de Gasto <span class="text-red-500">*</span>
              </label>
              <select
                v-model="formData.tipo_gasto"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              >
                <option value="">Seleccionar...</option>
                <option value="corriente">Gasto Corriente</option>
                <option value="capital">Gasto de Capital</option>
                <option value="extraordinario">Gasto Extraordinario</option>
                <option value="formacion">Formación y Capacitación</option>
                <option value="comunicacion">Comunicación y Difusión</option>
              </select>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Color
              </label>
              <div class="flex items-center space-x-2">
                <input
                  v-model="formData.color"
                  type="color"
                  class="h-10 w-20 border border-gray-300 rounded cursor-pointer"
                />
                <input
                  v-model="formData.color"
                  type="text"
                  placeholder="#9333EA"
                  class="flex-1 px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                />
              </div>
            </div>
          </div>

          <!-- Aprobación y Monto -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div class="flex items-center space-x-2 pt-6">
              <input
                v-model="formData.requiere_aprobacion"
                type="checkbox"
                id="requiere_aprobacion"
                class="w-4 h-4 text-purple-600 border-gray-300 rounded focus:ring-purple-500"
              />
              <label for="requiere_aprobacion" class="text-sm font-medium text-gray-700">
                Requiere aprobación
              </label>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Monto Máximo sin Aprobación (S/)
              </label>
              <input
                v-model.number="formData.monto_maximo_sin_aprobacion"
                type="number"
                step="0.01"
                min="0"
                placeholder="0.00"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              />
            </div>
          </div>

          <!-- Estado Activo -->
          <div class="flex items-center space-x-2 pt-2">
            <input
              v-model="formData.activo"
              type="checkbox"
              id="activo"
              class="w-4 h-4 text-purple-600 border-gray-300 rounded focus:ring-purple-500"
            />
            <label for="activo" class="text-sm font-medium text-gray-700">
              Categoría activa
            </label>
          </div>

          <!-- Botones -->
          <div class="flex justify-end space-x-3 pt-4 border-t border-gray-200">
            <button
              type="button"
              @click="cerrarModal"
              class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
            >
              Cancelar
            </button>
            <button
              type="submit"
              :disabled="guardando"
              class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed flex items-center"
            >
              <svg v-if="guardando" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              {{ guardando ? 'Guardando...' : 'Guardar' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, computed, onMounted } from 'vue'

// Types
interface Categoria {
  id: string
  codigo: string
  nombre: string
  descripcion: string | null
  tipo_gasto: string
  color: string | null
  requiere_aprobacion: boolean
  monto_maximo_sin_aprobacion: number | null
  activo: boolean
  created_at?: string
  updated_at?: string
}

interface FormData {
  codigo: string
  nombre: string
  descripcion: string
  tipo_gasto: string
  color: string
  requiere_aprobacion: boolean
  monto_maximo_sin_aprobacion: number | null
  activo: boolean
}

// Estado
const categorias = ref<Categoria[]>([])
const loading = ref(true)
const error = ref<string | null>(null)
const modalAbierto = ref(false)
const categoriaEditando = ref<Categoria | null>(null)
const guardando = ref(false)

// Filtros
const filtros = ref({
  busqueda: '',
  tipoGasto: '',
  activo: ''
})

// Form data
const formData = ref<FormData>({
  codigo: '',
  nombre: '',
  descripcion: '',
  tipo_gasto: '',
  color: '#9333EA',
  requiere_aprobacion: false,
  monto_maximo_sin_aprobacion: null,
  activo: true
})

// Computed
const categoriasFiltradas = computed(() => {
  let resultado = [...categorias.value]

  // Filtro por búsqueda
  if (filtros.value.busqueda) {
    const busqueda = filtros.value.busqueda.toLowerCase()
    resultado = resultado.filter(cat => 
      cat.codigo.toLowerCase().includes(busqueda) ||
      cat.nombre.toLowerCase().includes(busqueda)
    )
  }

  // Filtro por tipo de gasto
  if (filtros.value.tipoGasto) {
    resultado = resultado.filter(cat => cat.tipo_gasto === filtros.value.tipoGasto)
  }

  // Filtro por estado
  if (filtros.value.activo !== '') {
    const activo = filtros.value.activo === 'true'
    resultado = resultado.filter(cat => cat.activo === activo)
  }

  return resultado
})

// Métodos
const cargarCategorias = async () => {
  try {
    loading.value = true
    error.value = null
    
    const response: any = await $fetch('/api/egresos/categorias')
    
    if (response && response.data) {
      categorias.value = response.data
    }
  } catch (err: any) {
    console.error('Error al cargar categorías:', err)
    error.value = err.data?.message || err.message || 'Error al cargar categorías'
  } finally {
    loading.value = false
  }
}

const limpiarFiltros = () => {
  filtros.value = {
    busqueda: '',
    tipoGasto: '',
    activo: ''
  }
}

const abrirModalNueva = () => {
  categoriaEditando.value = null
  formData.value = {
    codigo: '',
    nombre: '',
    descripcion: '',
    tipo_gasto: '',
    color: '#9333EA',
    requiere_aprobacion: false,
    monto_maximo_sin_aprobacion: null,
    activo: true
  }
  modalAbierto.value = true
}

const abrirModalEditar = (categoria: Categoria) => {
  categoriaEditando.value = categoria
  formData.value = {
    codigo: categoria.codigo,
    nombre: categoria.nombre,
    descripcion: categoria.descripcion || '',
    tipo_gasto: categoria.tipo_gasto,
    color: categoria.color || '#9333EA',
    requiere_aprobacion: categoria.requiere_aprobacion,
    monto_maximo_sin_aprobacion: categoria.monto_maximo_sin_aprobacion,
    activo: categoria.activo
  }
  modalAbierto.value = true
}

const cerrarModal = () => {
  modalAbierto.value = false
  categoriaEditando.value = null
}

const guardarCategoria = async () => {
  try {
    guardando.value = true

    const datos = {
      ...formData.value,
      descripcion: formData.value.descripcion || null,
      monto_maximo_sin_aprobacion: formData.value.monto_maximo_sin_aprobacion || null
    }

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

    await cargarCategorias()
    cerrarModal()
  } catch (err: any) {
    console.error('Error al guardar categoría:', err)
    alert(err.data?.message || err.message || 'Error al guardar categoría')
  } finally {
    guardando.value = false
  }
}

const confirmarEliminar = async (categoria: Categoria) => {
  if (!confirm(`¿Estás seguro de eliminar la categoría "${categoria.nombre}"?`)) {
    return
  }

  try {
    await $fetch(`/api/egresos/categorias/${categoria.id}`, {
      method: 'DELETE'
    })
    
    await cargarCategorias()
  } catch (err: any) {
    console.error('Error al eliminar categoría:', err)
    alert(err.data?.message || err.message || 'Error al eliminar categoría')
  }
}

const getTipoGastoTexto = (tipo: string) => {
  const textos: { [key: string]: string } = {
    corriente: 'Corriente',
    capital: 'Capital',
    extraordinario: 'Extraordinario',
    formacion: 'Formación',
    comunicacion: 'Comunicación'
  }
  return textos[tipo] || tipo
}

const getTipoGastoClass = (tipo: string) => {
  const clases: { [key: string]: string } = {
    corriente: 'bg-blue-100 text-blue-700',
    capital: 'bg-green-100 text-green-700',
    extraordinario: 'bg-yellow-100 text-yellow-700',
    formacion: 'bg-purple-100 text-purple-700',
    comunicacion: 'bg-red-100 text-red-700'
  }
  return clases[tipo] || 'bg-gray-100 text-gray-700'
}

// Lifecycle
onMounted(() => {
  cargarCategorias()
})
</script>
