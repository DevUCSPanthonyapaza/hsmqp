<template>
  <div class="min-h-screen bg-gray-50 py-8">
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center space-x-4">
          <NuxtLink
            to="/inventarios"
            class="inline-flex items-center text-sm text-gray-500 hover:text-gray-700"
          >
            <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
            </svg>
            Volver a Inventarios
          </NuxtLink>
        </div>
        <h1 class="mt-2 text-3xl font-bold text-gray-900">Editar Inventario</h1>
        <p class="mt-1 text-sm text-gray-600">
          Modifique la información del producto en el inventario.
        </p>
      </div>

      <!-- Loading State -->
      <div v-if="cargando" class="bg-white shadow-sm rounded-lg border border-gray-200 p-8">
        <div class="flex items-center justify-center">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
          <span class="ml-2 text-gray-600">Cargando inventario...</span>
        </div>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-lg p-6">
        <div class="flex">
          <div class="flex-shrink-0">
            <svg class="h-5 w-5 text-red-400" viewBox="0 0 20 20" fill="currentColor">
              <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
            </svg>
          </div>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al cargar el inventario</h3>
            <p class="mt-1 text-sm text-red-700">{{ error }}</p>
          </div>
        </div>
      </div>

      <!-- Form Card -->
      <div v-else class="bg-white shadow-sm rounded-lg border border-gray-200">
        <div class="px-6 py-8">
          <form @submit.prevent="guardar">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <!-- Código -->
              <div>
                <label for="codigo" class="block text-sm font-medium text-gray-700 mb-1">
                  Código *
                </label>
                <input
                  id="codigo"
                  v-model="form.codigo"
                  type="text"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="Ej: INV001"
                />
                <p v-if="errores.codigo" class="mt-1 text-sm text-red-600">{{ errores.codigo }}</p>
              </div>

              <!-- Nombre -->
              <div>
                <label for="nombre" class="block text-sm font-medium text-gray-700 mb-1">
                  Nombre *
                </label>
                <input
                  id="nombre"
                  v-model="form.nombre"
                  type="text"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="Nombre del producto"
                />
                <p v-if="errores.nombre" class="mt-1 text-sm text-red-600">{{ errores.nombre }}</p>
              </div>

              <!-- Tipo de Inventario -->
              <div>
                <label for="tipo" class="block text-sm font-medium text-gray-700 mb-1">
                  Tipo de Inventario
                </label>
                <select
                  id="tipo"
                  v-model="form.tipo_inventario_id"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar tipo</option>
                  <option v-for="tipo in tipos" :key="tipo.id" :value="tipo.id">
                    {{ tipo.nombre }}
                  </option>
                </select>
              </div>

              <!-- Categoría -->
              <div>
                <label for="categoria" class="block text-sm font-medium text-gray-700 mb-1">
                  Categoría
                </label>
                <select
                  id="categoria"
                  v-model="form.categoria_inventario_id"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar categoría</option>
                  <option v-for="categoria in categorias" :key="categoria.id" :value="categoria.id">
                    {{ categoria.nombre }}
                  </option>
                </select>
              </div>

              <!-- Unidad de Medida -->
              <div>
                <label for="unidad" class="block text-sm font-medium text-gray-700 mb-1">
                  Unidad de Medida
                </label>
                <select
                  id="unidad"
                  v-model="form.unidad_medida_id"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar unidad</option>
                  <option v-for="unidad in unidades" :key="unidad.id" :value="unidad.id">
                    {{ unidad.nombre }} ({{ unidad.abreviatura }})
                  </option>
                </select>
              </div>

              <!-- Ubicación -->
              <div>
                <label for="ubicacion" class="block text-sm font-medium text-gray-700 mb-1">
                  Ubicación
                </label>
                <select
                  id="ubicacion"
                  v-model="form.ubicacion_id"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar ubicación</option>
                  <option v-for="ubicacion in ubicaciones" :key="ubicacion.id" :value="ubicacion.id">
                    {{ ubicacion.nombre }}
                  </option>
                </select>
              </div>

              <!-- Stock Mínimo -->
              <div>
                <label for="stock_minimo" class="block text-sm font-medium text-gray-700 mb-1">
                  Stock Mínimo *
                </label>
                <input
                  id="stock_minimo"
                  v-model.number="form.stock_minimo"
                  type="number"
                  min="0"
                  step="0.01"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
                <p v-if="errores.stock_minimo" class="mt-1 text-sm text-red-600">{{ errores.stock_minimo }}</p>
              </div>

              <!-- Stock Máximo -->
              <div>
                <label for="stock_maximo" class="block text-sm font-medium text-gray-700 mb-1">
                  Stock Máximo *
                </label>
                <input
                  id="stock_maximo"
                  v-model.number="form.stock_maximo"
                  type="number"
                  min="0"
                  step="0.01"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
                <p v-if="errores.stock_maximo" class="mt-1 text-sm text-red-600">{{ errores.stock_maximo }}</p>
              </div>

              <!-- Stock Actual -->
              <div>
                <label for="stock_actual" class="block text-sm font-medium text-gray-700 mb-1">
                  Stock Actual *
                </label>
                <input
                  id="stock_actual"
                  v-model.number="form.stock_actual"
                  type="number"
                  min="0"
                  step="0.01"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
                <p v-if="errores.stock_actual" class="mt-1 text-sm text-red-600">{{ errores.stock_actual }}</p>
              </div>

              <!-- Precio Unitario -->
              <div>
                <label for="precio_unitario" class="block text-sm font-medium text-gray-700 mb-1">
                  Precio Unitario *
                </label>
                <input
                  id="precio_unitario"
                  v-model.number="form.precio_unitario"
                  type="number"
                  min="0"
                  step="0.01"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
                <p v-if="errores.precio_unitario" class="mt-1 text-sm text-red-600">{{ errores.precio_unitario }}</p>
              </div>

              <!-- Estado -->
              <div>
                <label for="estado" class="block text-sm font-medium text-gray-700 mb-1">
                  Estado *
                </label>
                <select
                  id="estado"
                  v-model="form.estado"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="ACTIVO">Activo</option>
                  <option value="INACTIVO">Inactivo</option>
                </select>
              </div>

              <!-- Descripción -->
              <div class="md:col-span-2">
                <label for="descripcion" class="block text-sm font-medium text-gray-700 mb-1">
                  Descripción
                </label>
                <textarea
                  id="descripcion"
                  v-model="form.descripcion"
                  rows="3"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="Descripción del producto"
                ></textarea>
              </div>

              <!-- Observaciones -->
              <div class="md:col-span-2">
                <label for="observaciones" class="block text-sm font-medium text-gray-700 mb-1">
                  Observaciones
                </label>
                <textarea
                  id="observaciones"
                  v-model="form.observaciones"
                  rows="3"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="Observaciones adicionales"
                ></textarea>
              </div>
            </div>

            <!-- Botones -->
            <div class="flex justify-end space-x-3 mt-8 pt-6 border-t border-gray-200">
              <NuxtLink
                to="/inventarios"
                class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
              >
                Cancelar
              </NuxtLink>
              <button
                type="submit"
                :disabled="guardando"
                class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg v-if="guardando" class="animate-spin -ml-1 mr-3 h-4 w-4 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                <span v-if="guardando">
                  Actualizando...
                </span>
                <span v-else>
                  Actualizar Inventario
                </span>
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useInventario } from '~/composables/useInventario'
import type { ActualizarInventarioRequest } from '~/composables/useInventario'

// Meta
definePageMeta({
  title: 'Editar Inventario'
})

// Router
const router = useRouter()
const route = useRoute()

// Composables
const { 
  obtenerInventarioPorId,
  actualizarInventario, 
  obtenerOpcionesSelect 
} = useInventario()

// Estado reactivo
const cargando = ref(true)
const guardando = ref(false)
const error = ref('')
const tipos = ref<any[]>([])
const categorias = ref<any[]>([])
const unidades = ref<any[]>([])
const ubicaciones = ref<any[]>([])

// Formulario
const form = reactive<ActualizarInventarioRequest>({
  codigo: '',
  nombre: '',
  descripcion: '',
  tipo_inventario_id: '',
  categoria_inventario_id: '',
  unidad_medida_id: '',
  ubicacion_id: '',
  stock_minimo: 0,
  stock_maximo: 0,
  stock_actual: 0,
  precio_unitario: 0,
  observaciones: '',
  estado: 'ACTIVO'
})

// Errores
const errores = reactive<Record<string, string>>({})

// Métodos
const cargarInventario = async () => {
  try {
    cargando.value = true
    error.value = ''
    
    const id = route.params.id as string
    const response = await obtenerInventarioPorId(id)
    
    if (!response.success) {
      error.value = response.message || 'Error al cargar el inventario'
      return
    }

    // Llenar el formulario con los datos del inventario
    const inventario = response.data
    form.codigo = inventario.codigo
    form.nombre = inventario.nombre
    form.descripcion = inventario.descripcion || ''
    form.tipo_inventario_id = inventario.tipo_inventario_id || ''
    form.categoria_inventario_id = inventario.categoria_inventario_id || ''
    form.unidad_medida_id = inventario.unidad_medida_id || ''
    form.ubicacion_id = inventario.ubicacion_id || ''
    form.stock_minimo = inventario.stock_minimo
    form.stock_maximo = inventario.stock_maximo
    form.stock_actual = inventario.stock_actual
    form.precio_unitario = inventario.precio_unitario
    form.observaciones = inventario.observaciones || ''
    form.estado = inventario.estado

  } catch (err: any) {
    error.value = err.message || 'Error al cargar el inventario'
  } finally {
    cargando.value = false
  }
}

const cargarOpciones = async () => {
  try {
    const opciones = await obtenerOpcionesSelect()
    tipos.value = opciones.tipos
    categorias.value = opciones.categorias
    unidades.value = opciones.unidades
    ubicaciones.value = opciones.ubicaciones
  } catch (error) {
    console.error('Error al cargar opciones:', error)
  }
}

const limpiarErrores = () => {
  Object.keys(errores).forEach(key => {
    delete errores[key]
  })
}

const validarFormulario = (): boolean => {
  limpiarErrores()
  let esValido = true

  if (!form.codigo?.trim()) {
    errores.codigo = 'El código es requerido'
    esValido = false
  }

  if (!form.nombre?.trim()) {
    errores.nombre = 'El nombre es requerido'
    esValido = false
  }

  if (form.stock_minimo !== undefined && form.stock_minimo < 0) {
    errores.stock_minimo = 'El stock mínimo debe ser mayor o igual a 0'
    esValido = false
  }

  if (form.stock_maximo !== undefined && form.stock_maximo < 0) {
    errores.stock_maximo = 'El stock máximo debe ser mayor o igual a 0'
    esValido = false
  }

  if (form.stock_actual !== undefined && form.stock_actual < 0) {
    errores.stock_actual = 'El stock actual debe ser mayor o igual a 0'
    esValido = false
  }

  if (form.precio_unitario !== undefined && form.precio_unitario < 0) {
    errores.precio_unitario = 'El precio unitario debe ser mayor o igual a 0'
    esValido = false
  }

  if (form.stock_minimo !== undefined && form.stock_maximo !== undefined && form.stock_minimo > form.stock_maximo) {
    errores.stock_maximo = 'El stock máximo debe ser mayor o igual al stock mínimo'
    esValido = false
  }

  return esValido
}

const guardar = async () => {
  if (!validarFormulario()) {
    return
  }

  try {
    guardando.value = true
    
    const id = route.params.id as string
    const response = await actualizarInventario(id, form)
    
    if (response.success) {
      await router.push('/inventarios')
    } else {
      alert(response.message || 'Error al actualizar el inventario')
    }
  } catch (error: any) {
    console.error('Error al actualizar inventario:', error)
    alert('Error al actualizar el inventario')
  } finally {
    guardando.value = false
  }
}

// Lifecycle
onMounted(async () => {
  await Promise.all([
    cargarInventario(),
    cargarOpciones()
  ])
})
</script>