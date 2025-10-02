<template>
  <div class="space-y-6">
    <!-- Resumen de información previa -->
    <div class="bg-gray-50 p-4 rounded-lg">
      <h3 class="text-lg font-medium text-gray-900 mb-3">Resumen de la Venta</h3>
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4 text-sm">
        <div>
          <span class="font-medium text-gray-700">Comprobante:</span>
          <div class="text-gray-900">{{ formatearTipoDocumento(datosVenta.tipoDocumento) }} {{ datosVenta.serie }}-{{ datosVenta.numero }}</div>
        </div>
        <div>
          <span class="font-medium text-gray-700">Cliente:</span>
          <div class="text-gray-900">{{ datosVenta.receptor?.nombre || 'No seleccionado' }}</div>
        </div>
        <div>
          <span class="font-medium text-gray-700">Fecha:</span>
          <div class="text-gray-900">{{ formatearFecha(datosVenta.fechaEmision) }}</div>
        </div>
        <div>
          <span class="font-medium text-gray-700">Método de Pago:</span>
          <div class="text-gray-900">{{ obtenerNombreMetodoPago(datosVenta.metodoPago) }}</div>
        </div>
        <div>
          <span class="font-medium text-gray-700">Tipo de Operación:</span>
          <div class="text-gray-900 capitalize">{{ datosVenta.tipoOperacion }}</div>
        </div>
      </div>
    </div>

    <!-- Configuración de Moneda y Tipo de Cambio -->
    <div class="bg-blue-50 p-4 rounded-lg">
      <h3 class="text-lg font-medium text-gray-900 mb-3">Configuración de Moneda</h3>
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <!-- Tipo de Moneda -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Moneda *
          </label>
          <select
            v-model="datosLocales.txtID_MONEDA"
            @change="actualizarDatos"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Seleccionar moneda</option>
            <option value="PEN">Soles Peruanos (PEN)</option>
            <option value="USD">Dólares Americanos (USD)</option>
            <option value="EUR">Euros (EUR)</option>
          </select>
        </div>

        <!-- Tipo de Cambio -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Cambio
            <span v-if="datosLocales.txtID_MONEDA === 'PEN'" class="text-gray-500 text-xs">(No aplica para soles)</span>
          </label>
          <input
            v-model.number="datosLocales.tipocambio"
            @input="actualizarDatos"
            type="number"
            min="0"
            step="0.0001"
            :disabled="datosLocales.txtID_MONEDA === 'PEN'"
            :placeholder="datosLocales.txtID_MONEDA === 'PEN' ? '1.0000' : 'Ej: 3.7500'"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:text-gray-500"
          />
          <p v-if="datosLocales.txtID_MONEDA !== 'PEN'" class="mt-1 text-xs text-gray-600">
            Ingrese el tipo de cambio de {{ obtenerNombreMoneda(datosLocales.txtID_MONEDA) }} a Soles
          </p>
        </div>
      </div>
    </div>

    <!-- Detalles de venta -->
    <div>
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-medium text-gray-900">Detalles de la Venta</h3>
        <button
          @click="agregarDetalle"
          type="button"
          class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
          </svg>
          Agregar Concepto
        </button>
      </div>

      <!-- Lista de detalles -->
      <div class="space-y-4">
        <div
          v-for="(detalle, index) in datosLocales.detalles"
          :key="index"
          class="border border-gray-200 rounded-lg p-4 bg-white"
        >
          <div class="flex justify-between items-start mb-4">
            <h4 class="font-medium text-gray-900">Concepto {{ index + 1 }}</h4>
            <button
              v-if="datosLocales.detalles.length > 1"
              @click="eliminarDetalle(index)"
              type="button"
              class="text-red-500 hover:text-red-700"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1-1H8a1 1 0 00-1 1v3M4 7h16"></path>
              </svg>
            </button>
          </div>

          <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-6 gap-4">
            <!-- Concepto -->
            <div class="lg:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Concepto *
              </label>
              <div v-if="cargandoConceptos" class="flex items-center text-gray-500">
                <div class="animate-spin rounded-full h-4 w-4 border-b-2 border-gray-500 mr-2"></div>
                Cargando...
              </div>
              <select
                v-else
                v-model="detalle.concepto"
                @change="actualizarDetalle(index)"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                <option :value="null">Seleccionar concepto...</option>
                <option
                  v-for="concepto in conceptos"
                  :key="concepto.id"
                  :value="concepto"
                >
                  {{ concepto.nombre }} - S/ {{ concepto.precio }}
                </option>
              </select>
            </div>

            <!-- Cantidad -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Cantidad *
              </label>
              <input
                v-model.number="detalle.cantidad"
                @input="actualizarDetalle(index)"
                type="number"
                min="1"
                step="1"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
            </div>

            <!-- Precio unitario -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Precio Unit.
              </label>
              <input
                v-model.number="detalle.precioUnitario"
                @input="actualizarDetalle(index)"
                type="number"
                min="0"
                step="0.01"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
            </div>

            <!-- Descuento % -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Descuento %
              </label>
              <input
                v-model.number="detalle.descuento"
                @input="actualizarDetalle(index)"
                type="number"
                min="0"
                max="100"
                step="0.01"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
            </div>

            <!-- Total -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">
                Total
              </label>
              <div class="px-3 py-2 bg-gray-50 border border-gray-300 rounded-md text-gray-900 font-medium">
                S/ {{ detalle.total.toFixed(2) }}
              </div>
            </div>
          </div>

          <!-- Observación individual -->
          <div class="mt-4">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Observación (opcional)
            </label>
            <textarea
              v-model="detalle.observacion"
              @input="actualizarDetalle(index)"
              rows="2"
              placeholder="Observación específica para este concepto..."
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            ></textarea>
          </div>
        </div>

        <!-- Mensaje cuando no hay detalles -->
        <div v-if="datosLocales.detalles.length === 0" class="text-center py-8 text-gray-500">
          <svg class="w-12 h-12 mx-auto mb-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
          </svg>
          <p class="text-lg font-medium">No hay conceptos agregados</p>
          <p class="text-sm">Haz clic en "Agregar Concepto" para comenzar</p>
        </div>
      </div>
    </div>

    <!-- Resumen de totales -->
    <div v-if="datosLocales.detalles.length > 0" class="bg-gray-50 p-6 rounded-lg border">
      <h4 class="text-lg font-medium text-gray-900 mb-4">Resumen de Totales</h4>
      <div class="space-y-3">
        <div class="flex justify-between text-sm">
          <span class="text-gray-600">Subtotal:</span>
          <span class="font-medium">S/ {{ datosLocales.subtotal.toFixed(2) }}</span>
        </div>
        <div class="flex justify-between text-sm">
          <span class="text-gray-600">IGV (18%):</span>
          <span class="font-medium">S/ {{ datosLocales.igv.toFixed(2) }}</span>
        </div>
        <div class="flex justify-between text-lg font-semibold border-t pt-3">
          <span class="text-gray-900">Total:</span>
          <span class="text-gray-900">S/ {{ datosLocales.total.toFixed(2) }}</span>
        </div>
      </div>
      
      <!-- Información sobre IGV -->
      <div class="mt-4 p-3 rounded-md"
           :class="datosVenta.tipoOperacion === 'grabada' ? 'bg-blue-50 text-blue-700' : 'bg-green-50 text-green-700'">
        <div class="flex items-start">
          <svg class="w-4 h-4 mt-0.5 mr-2" fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
          </svg>
          <p class="text-xs">
            <template v-if="datosVenta.tipoOperacion === 'grabada'">
              El IGV se calcula automáticamente sobre los conceptos que lo requieran.
            </template>
            <template v-else>
              Operación gratuita - No se aplica IGV.
            </template>
          </p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, onMounted } from 'vue'
import { useConceptos } from '~/composables/useConceptos'
import { useMetodosPago } from '~/composables/useMetodosPago'

// Tipos
interface DetalleVenta {
  concepto: any | null
  cantidad: number
  precioUnitario: number
  descuento: number
  total: number
  observacion: string
}

// Props
interface Props {
  datosVenta: any
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  'actualizar': [datos: any]
}>()

// Composables
const { conceptos, loading: cargandoConceptos, obtenerConceptos } = useConceptos()
const { metodosPago } = useMetodosPago()

// Estado reactivo
const datosLocales = ref({
  detalles: props.datosVenta.detalles || [],
  subtotal: props.datosVenta.subtotal || 0,
  igv: props.datosVenta.igv || 0,
  total: props.datosVenta.total || 0,
  txtID_MONEDA: props.datosVenta.txtID_MONEDA || 'PEN',
  tipocambio: props.datosVenta.tipocambio || 1
})

// Computed
const totalesCalculados = computed(() => {
  let subtotal = 0
  let igv = 0
  let total = 0

  datosLocales.value.detalles.forEach((detalle: DetalleVenta) => {
    if (detalle.concepto && detalle.cantidad > 0) {
      const subtotalDetalle = detalle.total
      
      if (props.datosVenta.tipoOperacion === 'grabada' && detalle.concepto.afecta_igv) {
        // Para operaciones grabadas, calcular IGV
        const baseImponible = subtotalDetalle / 1.18
        subtotal += baseImponible
        igv += baseImponible * 0.18
        total += subtotalDetalle
      } else {
        // Para operaciones gratuitas o conceptos exentos
        subtotal += subtotalDetalle
        total += subtotalDetalle
      }
    }
  })

  return { subtotal, igv, total }
})

// Métodos
const agregarDetalle = () => {
  const nuevoDetalle: DetalleVenta = {
    concepto: null,
    cantidad: 1,
    precioUnitario: 0,
    descuento: 0,
    total: 0,
    observacion: ''
  }
  
  datosLocales.value.detalles.push(nuevoDetalle)
  actualizarDatos()
}

const eliminarDetalle = (index: number) => {
  datosLocales.value.detalles.splice(index, 1)
  actualizarDatos()
}

const actualizarDetalle = (index: number) => {
  const detalle = datosLocales.value.detalles[index]
  
  if (detalle.concepto) {
    // Siempre actualizar el precio unitario cuando se cambia el concepto
    detalle.precioUnitario = detalle.concepto.precio || 0
  }
  
  // Calcular total del detalle
  const subtotalSinDescuento = detalle.cantidad * detalle.precioUnitario
  const montoDescuento = subtotalSinDescuento * (detalle.descuento / 100)
  detalle.total = subtotalSinDescuento - montoDescuento
  
  actualizarDatos()
}

const actualizarDatos = () => {
  // Actualizar totales calculados
  const totales = totalesCalculados.value
  datosLocales.value.subtotal = totales.subtotal
  datosLocales.value.igv = totales.igv
  datosLocales.value.total = totales.total
  
  // Si la moneda es PEN, el tipo de cambio siempre es 1
  if (datosLocales.value.txtID_MONEDA === 'PEN') {
    datosLocales.value.tipocambio = 1
  }
  
  emit('actualizar', datosLocales.value)
}

const formatearTipoDocumento = (tipo: string) => {
  const tipos: Record<string, string> = {
    'BOLETA': 'Boleta',
    'FACTURA': 'Factura',
    'NOTA_CREDITO': 'N. Crédito',
    'NOTA_DEBITO': 'N. Débito'
  }
  return tipos[tipo] || tipo
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-PE')
}

const obtenerNombreMetodoPago = (codigo: string | number) => {
  if (!codigo) return 'No especificado'
  const metodo = metodosPago.value.find(m => m.codigo === String(codigo))
  return metodo?.nombre || `Método ${codigo}`
}

const obtenerNombreMoneda = (codigo: string) => {
  const monedas: Record<string, string> = {
    'PEN': 'Soles Peruanos',
    'USD': 'Dólares Americanos',
    'EUR': 'Euros'
  }
  return monedas[codigo] || codigo
}

// Lifecycle
onMounted(async () => {
  await obtenerConceptos()
  
  // Si no hay detalles, agregar uno por defecto
  if (datosLocales.value.detalles.length === 0) {
    agregarDetalle()
  }
})

// Watchers
watch(() => props.datosVenta, (nuevosDatos) => {
  datosLocales.value = {
    detalles: nuevosDatos.detalles || [],
    subtotal: nuevosDatos.subtotal || 0,
    igv: nuevosDatos.igv || 0,
    total: nuevosDatos.total || 0,
    txtID_MONEDA: nuevosDatos.txtID_MONEDA || 'PEN',
    tipocambio: nuevosDatos.tipocambio || 1
  }
}, { deep: true })

// Recalcular totales cuando cambia el tipo de operación
watch(() => props.datosVenta.tipoOperacion, () => {
  actualizarDatos()
})

// Watcher para el tipo de moneda
watch(() => datosLocales.value.txtID_MONEDA, (nuevaMoneda) => {
  if (nuevaMoneda === 'PEN') {
    datosLocales.value.tipocambio = 1
  } else if (!datosLocales.value.tipocambio || datosLocales.value.tipocambio === 1) {
    // Si cambia a moneda extranjera y no hay tipo de cambio, sugerir un valor por defecto
    datosLocales.value.tipocambio = nuevaMoneda === 'USD' ? 3.75 : nuevaMoneda === 'EUR' ? 4.10 : 1
  }
  actualizarDatos()
})
</script>