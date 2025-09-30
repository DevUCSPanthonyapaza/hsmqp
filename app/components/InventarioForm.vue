<template>
  <div class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
    <div class="relative top-20 mx-auto p-5 border w-11/12 max-w-4xl shadow-lg rounded-md bg-white">
      <!-- Header -->
      <div class="flex items-center justify-between pb-4 border-b border-gray-200">
        <h3 class="text-lg font-medium text-gray-900">
          {{ modo === 'crear' ? 'Crear Nuevo Inventario' : 'Editar Inventario' }}
        </h3>
        <button
          @click="$emit('cerrar')"
          class="text-gray-400 hover:text-gray-600 focus:outline-none"
        >
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      <!-- Form -->
      <form @submit.prevent="guardar" class="mt-6">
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
              :disabled="modo === 'editar'"
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 disabled:bg-gray-100"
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
            <div class="relative">
              <span class="absolute left-3 top-2 text-gray-500">S/</span>
              <input
                id="precio_unitario"
                v-model.number="form.precio_unitario"
                type="number"
                min="0"
                step="0.01"
                required
                class="w-full pl-8 pr-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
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
        </div>

        <!-- Descripción -->
        <div class="mt-6">
          <label for="descripcion" class="block text-sm font-medium text-gray-700 mb-1">
            Descripción
          </label>
          <textarea
            id="descripcion"
            v-model="form.descripcion"
            rows="3"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            placeholder="Descripción del producto..."
          ></textarea>
        </div>

        <!-- Observaciones -->
        <div class="mt-6">
          <label for="observaciones" class="block text-sm font-medium text-gray-700 mb-1">
            Observaciones
          </label>
          <textarea
            id="observaciones"
            v-model="form.observaciones"
            rows="3"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            placeholder="Observaciones adicionales..."
          ></textarea>
        </div>

        <!-- Botones -->
        <div class="flex justify-end space-x-3 mt-8 pt-6 border-t border-gray-200">
          <button
            type="button"
            @click="$emit('cerrar')"
            class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            Cancelar
          </button>
          <button
            type="submit"
            :disabled="guardando"
            class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <span v-if="guardando" class="flex items-center">
              <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              Guardando...
            </span>
            <span v-else>
              {{ modo === 'crear' ? 'Crear Inventario' : 'Actualizar Inventario' }}
            </span>
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, watch } from 'vue'
import { useInventario } from '~/composables/useInventario'
import type { Inventario, CrearInventarioRequest } from '~/composables/useInventario'

// Props
interface Props {
  inventario?: Inventario | null
  modo: 'crear' | 'editar'
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  cerrar: []
  guardado: []
}>()

// Composables
const { 
  crearInventario, 
  actualizarInventario, 
  obtenerOpcionesSelect 
} = useInventario()

// Estado reactivo
const guardando = ref(false)
const tipos = ref<any[]>([])
const categorias = ref<any[]>([])
const unidades = ref<any[]>([])
const ubicaciones = ref<any[]>([])

// Formulario
const form = reactive<CrearInventarioRequest>({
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

const inicializarFormulario = () => {
  if (props.modo === 'editar' && props.inventario) {
    Object.assign(form, {
      codigo: props.inventario.codigo,
      nombre: props.inventario.nombre,
      descripcion: props.inventario.descripcion || '',
      tipo_inventario_id: props.inventario.tipo_inventario_id || '',
      categoria_inventario_id: props.inventario.categoria_inventario_id || '',
      unidad_medida_id: props.inventario.unidad_medida_id || '',
      ubicacion_id: props.inventario.ubicacion_id || '',
      stock_minimo: props.inventario.stock_minimo,
      stock_maximo: props.inventario.stock_maximo,
      stock_actual: props.inventario.stock_actual,
      precio_unitario: props.inventario.precio_unitario,
      observaciones: props.inventario.observaciones || '',
      estado: props.inventario.estado
    })
  }
}

const validarFormulario = (): boolean => {
  // Limpiar errores previos
  Object.keys(errores).forEach(key => delete errores[key])

  let esValido = true

  // Validaciones básicas
  if (!form.codigo.trim()) {
    errores.codigo = 'El código es requerido'
    esValido = false
  }

  if (!form.nombre.trim()) {
    errores.nombre = 'El nombre es requerido'
    esValido = false
  }

  if (form.stock_minimo < 0) {
    errores.stock_minimo = 'El stock mínimo no puede ser negativo'
    esValido = false
  }

  if (form.stock_maximo < 0) {
    errores.stock_maximo = 'El stock máximo no puede ser negativo'
    esValido = false
  }

  if (form.stock_maximo < form.stock_minimo) {
    errores.stock_maximo = 'El stock máximo debe ser mayor o igual al stock mínimo'
    esValido = false
  }

  if (form.stock_actual < 0) {
    errores.stock_actual = 'El stock actual no puede ser negativo'
    esValido = false
  }

  if (form.precio_unitario < 0) {
    errores.precio_unitario = 'El precio unitario no puede ser negativo'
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

    if (props.modo === 'crear') {
      await crearInventario(form)
    } else if (props.inventario) {
      await actualizarInventario(props.inventario.id, form)
    }

    emit('guardado')
  } catch (error: any) {
    console.error('Error al guardar inventario:', error)
    
    // Manejar errores de validación del servidor
    if (error.data?.errors) {
      Object.assign(errores, error.data.errors)
    } else {
      alert('Error al guardar el inventario. Por favor, inténtalo de nuevo.')
    }
  } finally {
    guardando.value = false
  }
}

// Watchers
watch(() => props.inventario, () => {
  inicializarFormulario()
}, { immediate: true })

// Lifecycle
onMounted(() => {
  cargarOpciones()
  inicializarFormulario()
})
</script>