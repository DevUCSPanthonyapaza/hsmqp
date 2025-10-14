<template>
  <div class="min-h-screen bg-gray-50 py-6">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <!-- Header con navegación -->
      <div class="mb-6">
        <nav class="flex items-center space-x-4 text-sm">
          <NuxtLink 
            to="/egresos" 
            class="text-gray-500 hover:text-gray-700 flex items-center"
          >
            <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
            </svg>
            Egresos
          </NuxtLink>
          <span class="text-gray-400">/</span>
          <span class="text-gray-900 font-medium">Crear Egreso</span>
        </nav>
      </div>

      <!-- Título -->
      <div class="mb-6">
        <h1 class="text-2xl font-bold text-gray-900">Crear Nuevo Egreso</h1>
        <p class="mt-1 text-sm text-gray-600">
          Registra un nuevo gasto o factura de proveedor en el sistema
        </p>
      </div>

      <!-- Formulario de creación -->
      <div class="bg-white shadow rounded-lg">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-medium text-gray-900">Información del Egreso</h3>
        </div>
        <div class="p-6">
          <div class="egreso-form">
            <form @submit.prevent="guardarEgreso" class="space-y-6">
              <!-- Información del documento -->
              <div class="bg-white border border-gray-200 rounded-lg p-6">
                <h3 class="text-lg font-medium text-gray-900 mb-4">Información del Documento</h3>
                
                <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                  <!-- Tipo de documento -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Documento *</label>
                    <select
                      v-model="egreso.tipo_documento"
                      required
                      class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    >
                      <option value="">Seleccionar tipo</option>
                      <option v-for="tipo in tiposDocumento" :key="tipo.id" :value="tipo.codigo_egreso">
                        {{ tipo.nombre_tipo }}
                      </option>
                    </select>
                  </div>

                  <!-- Serie -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Serie *</label>
                    <input
                      v-model="egreso.serie"
                      type="text"
                      required
                      maxlength="4"
                      placeholder="F001"
                      class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    />
                  </div>

                  <!-- Número -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Número *</label>
                    <input
                      v-model="egreso.numero"
                      type="text"
                      required
                      maxlength="8"
                      placeholder="00000001"
                      class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    />
                  </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mt-4">
                  <!-- Fecha -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Fecha *</label>
                    <input
                      v-model="egreso.fecha"
                      type="date"
                      required
                      class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    />
                  </div>

                  <!-- Moneda -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Moneda *</label>
                    <select
                      v-model="egreso.moneda"
                      required
                      class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    >
                      <option value="">Seleccionar moneda</option>
                      <option value="PEN">Soles (PEN)</option>
                      <option value="USD">Dólares (USD)</option>
                      <option value="EUR">Euros (EUR)</option>
                    </select>
                  </div>
                </div>

                <div class="mt-4">
                  <!-- Orden de compra -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Orden de Compra</label>
                    <input
                      v-model="egreso.orden_compra"
                      type="text"
                      placeholder="Número de orden de compra (opcional)"
                      class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    />
                  </div>
                </div>
              </div>

              <!-- Selector de proveedor -->
              <div class="bg-white border border-gray-200 rounded-lg p-6">
                <h3 class="text-lg font-medium text-gray-900 mb-4">Proveedor</h3>
                <ProveedorSelector v-model="proveedorSeleccionado" />
              </div>

              <!-- Concepto de egreso -->
              <div class="bg-white border border-gray-200 rounded-lg p-6">
                <h3 class="text-lg font-medium text-gray-900 mb-4">Concepto de Egreso</h3>
                <ConceptoEgresoSelector v-model="conceptoEgresoSeleccionado" />
              </div>

              <!-- Detalles del egreso -->
              <div class="bg-white border border-gray-200 rounded-lg p-6">
                <div class="flex justify-between items-center mb-4">
                  <h3 class="text-lg font-medium text-gray-900">Detalles del Egreso</h3>
                  <button
                    type="button"
                    @click="agregarDetalle"
                    class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2"
                  >
                    Agregar Detalle
                  </button>
                </div>

                <div v-if="egreso.detalles.length === 0" class="text-center py-8 text-gray-500">
                  No hay detalles agregados. Haga clic en "Agregar Detalle" para comenzar.
                </div>

                <div v-else class="space-y-4">
                  <div
                    v-for="(detalle, index) in egreso.detalles"
                    :key="index"
                    class="border border-gray-200 rounded-lg p-4"
                  >
                    <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
                      <!-- Descripción -->
                      <div class="md:col-span-2">
                        <label class="block text-sm font-medium text-gray-700 mb-1">Descripción *</label>
                        <input
                          v-model="detalle.descripcion"
                          type="text"
                          required
                          placeholder="Descripción del producto o servicio"
                          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                        />
                      </div>

                      <!-- Cantidad -->
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Cantidad *</label>
                        <input
                          v-model.number="detalle.cantidad"
                          type="number"
                          step="0.01"
                          min="0.01"
                          required
                          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                        />
                      </div>

                      <!-- Precio -->
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Precio *</label>
                        <input
                          v-model.number="detalle.precio"
                          type="number"
                          step="0.01"
                          min="0.01"
                          required
                          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                        />
                      </div>
                    </div>

                    <div class="flex justify-between items-center mt-4">
                      <div class="text-sm text-gray-600">
                        Subtotal: {{ simboloMoneda }} {{ calcularSubtotalDetalle(detalle).toFixed(2) }}
                      </div>
                      <button
                        type="button"
                        @click="eliminarDetalle(index)"
                        class="text-red-600 hover:text-red-800 focus:outline-none"
                      >
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                        </svg>
                      </button>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Observaciones -->
              <div class="bg-white border border-gray-200 rounded-lg p-6">
                <h3 class="text-lg font-medium text-gray-900 mb-4">Observaciones</h3>
                <textarea
                  v-model="egreso.observaciones"
                  rows="3"
                  placeholder="Observaciones adicionales..."
                  class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                ></textarea>
              </div>

              <!-- Resumen de totales -->
              <div v-if="egreso.detalles.length > 0" class="bg-gray-50 border border-gray-200 rounded-lg p-6">
                <h4 class="text-lg font-medium text-gray-900 mb-4">Resumen</h4>
                <div class="space-y-2">
                  <div class="flex justify-between">
                    <span>Subtotal:</span>
                    <span>{{ simboloMoneda }} {{ subtotal.toFixed(2) }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span>IGV (18%):</span>
                    <span>{{ simboloMoneda }} {{ igv.toFixed(2) }}</span>
                  </div>
                  <div class="flex justify-between font-bold text-lg border-t pt-2">
                    <span>Total:</span>
                    <span>{{ simboloMoneda }} {{ total.toFixed(2) }}</span>
                  </div>
                </div>
              </div>

              <!-- Botones de acción -->
              <div class="flex justify-end space-x-4">
                <button
                  type="button"
                  @click="cancelar"
                  class="px-6 py-2 border border-gray-300 text-gray-700 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2"
                >
                  Cancelar
                </button>
                <button
                  type="submit"
                  :disabled="!puedeGuardar || guardando"
                  class="px-6 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  <span v-if="guardando" class="flex items-center">
                    <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                      <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                      <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                    </svg>
                    Guardando...
                  </span>
                  <span v-else>
                    Guardar Egreso
                  </span>
                </button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, onMounted } from 'vue'
import type { CrearEgresoRequest, CrearDetalleEgresoRequest, TipoMoneda, EgresoResponse } from '~/shared/types/egresos'
import { useTiposDocumentoEgreso } from '~/composables/useTiposDocumentoEgreso'
import ProveedorSelector from '~/components/egresos/ProveedorSelector.vue'
import ConceptoEgresoSelector from '~/components/egresos/ConceptoEgresoSelector.vue'

const router = useRouter()

// Estado reactivo
const guardando = ref(false)
const proveedorSeleccionado = ref<any>(null)
const conceptoEgresoSeleccionado = ref<any>(null)

const egreso = ref<CrearEgresoRequest>({
  idproveedor: '',
  tipo_documento: '',
  serie: '',
  numero: '',
  fecha: new Date().toISOString().slice(0, 10),
  orden_compra: '',
  observaciones: '',
  moneda: 'PEN' as TipoMoneda,
  detalles: []
})

// Datos de referencia dinámicos
const { tiposDocumento, obtenerTiposDocumento } = useTiposDocumentoEgreso()
onMounted(() => {
  obtenerTiposDocumento({ estado: 1 })
})

// Computed
const subtotal = computed(() => {
  return egreso.value.detalles.reduce((sum, detalle) => {
    return sum + calcularSubtotalDetalle(detalle)
  }, 0)
})

const igv = computed(() => {
  return subtotal.value * 0.18
})

const total = computed(() => {
  return subtotal.value + igv.value
})

const simboloMoneda = computed(() => {
  switch (egreso.value.moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return 'S/'
  }
})

const puedeGuardar = computed(() => {
  const validacion = {
    tipo_documento: !!egreso.value.tipo_documento,
    serie: !!egreso.value.serie,
    numero: !!egreso.value.numero,
    fecha: !!egreso.value.fecha,
    moneda: !!egreso.value.moneda,
    proveedor: !!proveedorSeleccionado.value,
    detalles_cantidad: egreso.value.detalles.length > 0,
    detalles_validos: egreso.value.detalles.every(detalle => 
      detalle.descripcion && 
      detalle.cantidad > 0 && 
      detalle.precio > 0
    )
  }
  
  return validacion.tipo_documento &&
         validacion.serie &&
         validacion.numero &&
         validacion.fecha &&
         validacion.moneda &&
         validacion.proveedor &&
         validacion.detalles_cantidad &&
         validacion.detalles_validos
})

// Watchers
watch(proveedorSeleccionado, (newValue) => {
  egreso.value.idproveedor = newValue?.id || ''
})

// Autocompletar la descripción del primer detalle con el concepto seleccionado
watch(conceptoEgresoSeleccionado, (nuevoConcepto) => {
  if (!nuevoConcepto) return
  // Si no hay detalles, agregar uno
  if (egreso.value.detalles.length === 0) {
    agregarDetalle()
  }
  // Si la primera descripción está vacía, completar con la del concepto
  const primerDetalle = egreso.value.detalles[0]
  if (primerDetalle && !primerDetalle.descripcion) {
    primerDetalle.descripcion = nuevoConcepto.descripcion || ''
  }
})

// Métodos
const calcularSubtotalDetalle = (detalle: CrearDetalleEgresoRequest) => {
  return (detalle.cantidad || 0) * (detalle.precio || 0)
}

const agregarDetalle = () => {
  egreso.value.detalles.push({
    descripcion: '',
    cantidad: 1,
    precio: 0
  })
}

const eliminarDetalle = (index: number) => {
  egreso.value.detalles.splice(index, 1)
}

const guardarEgreso = async () => {
  if (!puedeGuardar.value) return

  guardando.value = true
  try {
    console.log('Creando nuevo egreso:', JSON.stringify(egreso.value, null, 2))
    console.log('Proveedor seleccionado:', proveedorSeleccionado.value)
    
    // Crear nuevo egreso
    const response = await $fetch<EgresoResponse>('/api/egresos', {
      method: 'POST',
      body: egreso.value
    })
    
    console.log('Respuesta del servidor:', response)

    if (response.success && response.data) {
      console.log('Egreso creado exitosamente:', response.data)
      // Redirigir al detalle del egreso después de crear
      router.push(`/egresos/${response.data.idegreso}`)
    } else {
      console.error('Error al crear egreso:', response.message)
      alert(`Error al crear egreso: ${response.message}`)
    }
  } catch (error: any) {
    console.error('Error al crear egreso:', error)
    
    // Mostrar información más detallada del error
    if (error && typeof error === 'object') {
      console.error('Error details:', {
        status: error.status || 'No status',
        statusCode: error.statusCode || 'No statusCode',
        statusMessage: error.statusMessage || 'No statusMessage',
        message: error.message || 'No message',
        data: error.data || 'No data'
      })
    }
    
    alert(`Error al crear egreso: ${error.message || error.statusMessage || 'Error desconocido'}`)
  } finally {
    guardando.value = false
  }
}

const cancelar = () => {
  // Redirigir a la lista de egresos al cancelar
  router.push('/egresos')
}

// Inicializar con un detalle vacío
onMounted(() => {
  if (egreso.value.detalles.length === 0) {
    agregarDetalle()
  }
})

// Meta del head
definePageMeta({
  middleware: 'auth',
  layout: 'default'
})

useHead({
  title: 'Crear Nuevo Egreso'
})
</script>