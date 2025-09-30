<template>
  <div v-if="mostrar" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
    <div class="bg-white rounded-lg shadow-xl w-full max-w-2xl max-h-[90vh] overflow-y-auto">
      <!-- Header -->
      <div class="flex items-center justify-between p-6 border-b">
        <h2 class="text-xl font-semibold text-gray-900">
          {{ modo === 'crear' ? 'Nuevo Movimiento' : 'Editar Movimiento' }}
        </h2>
        <button
          @click="cerrar"
          class="text-gray-400 hover:text-gray-600 transition-colors"
        >
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      <!-- Form -->
      <form @submit.prevent="guardar" class="p-6 space-y-6">
        <!-- Inventario -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Inventario *
          </label>
          <select
            v-model="formulario.inventario_id"
            :disabled="cargandoOpciones"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            required
          >
            <option value="">Seleccionar inventario</option>
            <option
              v-for="inventario in opcionesInventario"
              :key="inventario.id"
              :value="inventario.id"
            >
              {{ inventario.codigo }} - {{ inventario.nombre }}
            </option>
          </select>
          <p v-if="errores.inventario_id" class="mt-1 text-sm text-red-600">
            {{ errores.inventario_id }}
          </p>
        </div>

        <!-- Tipo de Movimiento -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Movimiento *
          </label>
          <select
            v-model="formulario.tipo_movimiento_id"
            :disabled="cargandoOpciones"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            required
          >
            <option value="">Seleccionar tipo</option>
            <option
              v-for="tipo in opcionesTiposMovimiento"
              :key="tipo.id"
              :value="tipo.id"
            >
              {{ tipo.nombre }} ({{ tipo.afecta_stock }})
            </option>
          </select>
          <p v-if="errores.tipo_movimiento_id" class="mt-1 text-sm text-red-600">
            {{ errores.tipo_movimiento_id }}
          </p>
        </div>

        <!-- Cantidad -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Cantidad *
          </label>
          <input
            v-model.number="formulario.cantidad"
            type="number"
            step="0.01"
            min="0"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            required
          />
          <p v-if="errores.cantidad" class="mt-1 text-sm text-red-600">
            {{ errores.cantidad }}
          </p>
        </div>

        <!-- Precio Unitario -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Precio Unitario
          </label>
          <input
            v-model.number="formulario.precio_unitario"
            type="number"
            step="0.01"
            min="0"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
          <p v-if="errores.precio_unitario" class="mt-1 text-sm text-red-600">
            {{ errores.precio_unitario }}
          </p>
        </div>

        <!-- Motivo -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Motivo
          </label>
          <textarea
            v-model="formulario.motivo"
            rows="3"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Descripción del motivo del movimiento"
          ></textarea>
          <p v-if="errores.motivo" class="mt-1 text-sm text-red-600">
            {{ errores.motivo }}
          </p>
        </div>

        <!-- Documento de Referencia -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Documento de Referencia
          </label>
          <input
            v-model="formulario.documento_referencia"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Número de factura, orden, etc."
          />
          <p v-if="errores.documento_referencia" class="mt-1 text-sm text-red-600">
            {{ errores.documento_referencia }}
          </p>
        </div>

        <!-- Stock Actual (solo lectura) -->
        <div v-if="stockActual !== null">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Stock Actual
          </label>
          <input
            :value="stockActual"
            type="number"
            readonly
            class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-50 text-gray-600"
          />
        </div>

        <!-- Botones -->
        <div class="flex justify-end space-x-3 pt-6 border-t">
          <button
            type="button"
            @click="cerrar"
            class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            Cancelar
          </button>
          <button
            type="submit"
            :disabled="guardando"
            class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <span v-if="guardando">Guardando...</span>
            <span v-else>{{ modo === 'crear' ? 'Crear' : 'Actualizar' }}</span>
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  mostrar: boolean
  modo: 'crear' | 'editar'
  movimiento?: any
}

interface Emits {
  (e: 'cerrar'): void
  (e: 'guardado', movimiento: any): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Composables
const { 
  crearMovimiento,
  obtenerInventarios,
  obtenerTiposMovimiento,
  obtenerInventarioPorId
} = useInventario()

// Estados reactivos
const formulario = ref({
  inventario_id: '',
  tipo_movimiento_id: '',
  cantidad: 0,
  precio_unitario: 0,
  motivo: '',
  documento_referencia: ''
})

const errores = ref<Record<string, string>>({})
const guardando = ref(false)
const cargandoOpciones = ref(false)
const stockActual = ref<number | null>(null)

// Opciones para selects
const opcionesInventario = ref<any[]>([])
const opcionesTiposMovimiento = ref<any[]>([])

// Watchers
watch(() => props.mostrar, (nuevo) => {
  if (nuevo) {
    cargarOpciones()
    if (props.modo === 'editar' && props.movimiento) {
      cargarDatosMovimiento()
    } else {
      limpiarFormulario()
    }
  }
})

watch(() => formulario.value.inventario_id, async (nuevoId) => {
  if (nuevoId) {
    await cargarStockActual(nuevoId)
  } else {
    stockActual.value = null
  }
})

// Métodos
const cargarOpciones = async () => {
  try {
    cargandoOpciones.value = true
    
    const [inventariosRes, tiposRes] = await Promise.all([
      obtenerInventarios({ limit: 1000, estado: 'ACTIVO' }),
      obtenerTiposMovimiento()
    ])
    
    opcionesInventario.value = inventariosRes.data
    opcionesTiposMovimiento.value = tiposRes
  } catch (error) {
    console.error('Error al cargar opciones:', error)
  } finally {
    cargandoOpciones.value = false
  }
}

const cargarStockActual = async (inventarioId: string) => {
  try {
    const response = await obtenerInventarioPorId(inventarioId)
    stockActual.value = response.data.stock_actual
  } catch (error) {
    console.error('Error al cargar stock actual:', error)
    stockActual.value = null
  }
}

const cargarDatosMovimiento = () => {
  if (props.movimiento) {
    formulario.value = {
      inventario_id: props.movimiento.inventario_id || '',
      tipo_movimiento_id: props.movimiento.tipo_movimiento_id || '',
      cantidad: props.movimiento.cantidad || 0,
      precio_unitario: props.movimiento.precio_unitario || 0,
      motivo: props.movimiento.motivo || '',
      documento_referencia: props.movimiento.documento_referencia || ''
    }
  }
}

const limpiarFormulario = () => {
  formulario.value = {
    inventario_id: '',
    tipo_movimiento_id: '',
    cantidad: 0,
    precio_unitario: 0,
    motivo: '',
    documento_referencia: ''
  }
  errores.value = {}
  stockActual.value = null
}

const validarFormulario = (): boolean => {
  errores.value = {}
  
  if (!formulario.value.inventario_id) {
    errores.value.inventario_id = 'El inventario es requerido'
  }
  
  if (!formulario.value.tipo_movimiento_id) {
    errores.value.tipo_movimiento_id = 'El tipo de movimiento es requerido'
  }
  
  if (!formulario.value.cantidad || formulario.value.cantidad <= 0) {
    errores.value.cantidad = 'La cantidad debe ser mayor a 0'
  }
  
  if (formulario.value.precio_unitario < 0) {
    errores.value.precio_unitario = 'El precio no puede ser negativo'
  }
  
  return Object.keys(errores.value).length === 0
}

const guardar = async () => {
  if (!validarFormulario()) return
  
  try {
    guardando.value = true
    
    const movimiento = await crearMovimiento(formulario.value)
    
    emit('guardado', movimiento)
    cerrar()
  } catch (error: any) {
    console.error('Error al guardar movimiento:', error)
    
    if (error.data?.errors) {
      errores.value = error.data.errors
    }
  } finally {
    guardando.value = false
  }
}

const cerrar = () => {
  limpiarFormulario()
  emit('cerrar')
}
</script>