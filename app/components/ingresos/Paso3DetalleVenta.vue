<template>
  <div class="space-y-6">
    <div class="flex items-center justify-between">
      <h3 class="text-lg font-semibold text-gray-900">Detalle de la Venta</h3>
      <button
        type="button"
        @click="abrirModalAgregarConcepto"
        class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors flex items-center space-x-2"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
        </svg>
        <span>Agregar Concepto</span>
      </button>
    </div>

    <!-- Lista de detalles -->
    <div v-if="detalles.length === 0" class="text-center py-12 bg-gray-50 rounded-lg border-2 border-dashed border-gray-300">
      <svg class="w-16 h-16 mx-auto text-gray-400 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
      </svg>
      <p class="text-gray-600">No hay conceptos agregados</p>
      <p class="text-sm text-gray-500 mt-1">Haga clic en "Agregar Concepto" para comenzar</p>
    </div>

    <div v-else class="space-y-3">
      <div 
        v-for="(detalle, index) in detalles" 
        :key="index"
        class="bg-white border border-gray-200 rounded-lg p-4 hover:border-purple-300 transition-colors"
      >
        <div class="flex items-start justify-between">
          <div class="flex-1">
            <div class="flex items-center space-x-3 mb-2">
              <h4 class="font-semibold text-gray-900">{{ detalle.concepto.nombre }}</h4>
              <span class="px-2 py-1 text-xs font-medium rounded-full bg-purple-100 text-purple-800">
                {{ detalle.concepto.codigo }}
              </span>
            </div>
            
            <div class="grid grid-cols-2 md:grid-cols-4 gap-4 text-sm">
              <div>
                <span class="text-gray-600">Cantidad:</span>
                <span class="ml-2 font-medium">{{ detalle.cantidad }}</span>
              </div>
              <div>
                <span class="text-gray-600">P. Unitario:</span>
                <span class="ml-2 font-medium">{{ formatearMoneda(detalle.precio_unitario) }}</span>
              </div>
              <div v-if="detalle.descuento > 0">
                <span class="text-gray-600">Descuento:</span>
                <span class="ml-2 font-medium text-red-600">-{{ formatearMoneda(detalle.descuento) }}</span>
              </div>
              <div class="md:col-span-1">
                <span class="text-gray-600">Total:</span>
                <span class="ml-2 font-medium text-purple-600">{{ formatearMoneda(detalle.total) }}</span>
              </div>
            </div>

            <!-- Mostrar hermanos si es cuota -->
            <div v-if="detalle.hermanos && detalle.hermanos.length > 0" class="mt-3 pt-3 border-t border-gray-200">
              <p class="text-xs text-gray-600 mb-2">Hermanos incluidos ({{ detalle.hermanos.length }}):</p>
              <div class="flex flex-wrap gap-2">
                <span 
                  v-for="hermano in detalle.hermanos.slice(0, 5)" 
                  :key="hermano.id"
                  class="px-2 py-1 text-xs bg-gray-100 text-gray-700 rounded"
                >
                  {{ hermano.nombres }} {{ hermano.apellido_paterno }}
                </span>
                <span 
                  v-if="detalle.hermanos.length > 5"
                  class="px-2 py-1 text-xs bg-gray-200 text-gray-600 rounded"
                >
                  +{{ detalle.hermanos.length - 5 }} más
                </span>
              </div>
            </div>

            <div v-if="detalle.observacion" class="mt-2 text-sm text-gray-600">
              <span class="font-medium">Observación:</span> {{ detalle.observacion }}
            </div>
          </div>

          <div class="flex space-x-2 ml-4">
            <button
              type="button"
              @click="editarDetalle(index)"
              class="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition-colors"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
              </svg>
            </button>
            <button
              type="button"
              @click="eliminarDetalle(index)"
              class="p-2 text-red-600 hover:bg-red-50 rounded-lg transition-colors"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
              </svg>
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Toggle IGV -->
    <div v-if="detalles.length > 0" class="bg-white border border-gray-200 rounded-lg p-4">
      <label class="flex items-center justify-between cursor-pointer">
        <div class="flex items-center space-x-3">
          <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 7h6m0 10v-3m-3 3h.01M9 17h.01M9 14h.01M12 14h.01M15 11h.01M12 11h.01M9 11h.01M7 21h10a2 2 0 002-2V5a2 2 0 00-2-2H7a2 2 0 00-2 2v14a2 2 0 002 2z"></path>
          </svg>
          <div>
            <span class="text-sm font-semibold text-gray-900">Incluir IGV (18%)</span>
            <p class="text-xs text-gray-500">Aplicar impuesto general a las ventas</p>
          </div>
        </div>
        <div class="relative">
          <input
            type="checkbox"
            v-model="aplicarIGV"
            @change="actualizarIGV"
            class="sr-only peer"
          />
          <div class="w-11 h-6 bg-gray-200 rounded-full peer peer-checked:bg-purple-600 peer-focus:ring-4 peer-focus:ring-purple-300 transition-colors"></div>
          <div class="absolute left-1 top-1 bg-white w-4 h-4 rounded-full transition-transform peer-checked:translate-x-5"></div>
        </div>
      </label>
    </div>

    <!-- Resumen de totales -->
    <div v-if="detalles.length > 0" class="bg-gradient-to-r from-purple-50 to-indigo-50 rounded-lg p-6 border border-purple-200">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <!-- Columna en moneda original -->
        <div>
          <h4 class="text-sm font-semibold text-gray-700 mb-3">En {{ nombreMoneda }}</h4>
          <div class="space-y-2">
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Subtotal:</span>
              <span class="font-medium">{{ formatearMoneda(subtotal) }}</span>
            </div>
            <div v-if="tieneIgv" class="flex justify-between text-sm">
              <span class="text-gray-600">IGV (18%):</span>
              <span class="font-medium">{{ formatearMoneda(igv) }}</span>
            </div>
            <div class="flex justify-between text-lg font-bold pt-2 border-t border-purple-300">
              <span class="text-gray-900">Total:</span>
              <span class="text-purple-600">{{ formatearMoneda(total) }}</span>
            </div>
          </div>
        </div>

        <!-- Columna en soles (si es moneda extranjera) -->
        <div v-if="moneda !== 'PEN'" class="border-l border-purple-300 pl-6">
          <h4 class="text-sm font-semibold text-gray-700 mb-3">Equivalente en Soles</h4>
          <div class="space-y-2">
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Subtotal:</span>
              <span class="font-medium">S/ {{ formatearNumero(subtotalSoles) }}</span>
            </div>
            <div v-if="tieneIgv" class="flex justify-between text-sm">
              <span class="text-gray-600">IGV (18%):</span>
              <span class="font-medium">S/ {{ formatearNumero(igvSoles) }}</span>
            </div>
            <div class="flex justify-between text-lg font-bold pt-2 border-t border-purple-300">
              <span class="text-gray-900">Total:</span>
              <span class="text-green-600">S/ {{ formatearNumero(totalSoles) }}</span>
            </div>
          </div>
          <p class="text-xs text-gray-500 mt-3">
            T.C. Venta: S/ {{ tipoCambioVenta.toFixed(3) }}
          </p>
        </div>
      </div>
    </div>

    <!-- Modal Agregar/Editar Concepto -->
    <div v-if="mostrarModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-lg max-w-2xl w-full max-h-[90vh] overflow-y-auto">
        <div class="sticky top-0 bg-white border-b border-gray-200 px-6 py-4 flex items-center justify-between">
          <h3 class="text-lg font-semibold">
            {{ detalleEditando !== null ? 'Editar' : 'Agregar' }} Concepto
          </h3>
          <button
            type="button"
            @click="cerrarModal"
            class="text-gray-500 hover:text-gray-700"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
          </button>
        </div>

        <div class="p-6 space-y-4">
          <!-- Seleccionar concepto -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Concepto <span class="text-red-500">*</span>
            </label>
            <select
              v-model="modalForm.concepto_id"
              @change="conceptoSeleccionado"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
              :disabled="detalleEditando !== null"
            >
              <option value="">Seleccionar...</option>
              <optgroup 
                v-for="(conceptosGrupo, categoria) in conceptosPorCategoria" 
                :key="categoria"
                :label="categoria"
              >
                <option 
                  v-for="concepto in conceptosGrupo" 
                  :key="concepto.id" 
                  :value="concepto.id"
                >
                  {{ concepto.codigo }} - {{ concepto.nombre }} ({{ formatearMoneda(concepto.precio) }})
                </option>
              </optgroup>
            </select>
          </div>

          <!-- Si es cuota y hay hermanos del grupo -->
          <div v-if="esCuota && hermanosGrupo.length > 0" class="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <div class="flex items-start space-x-3">
              <svg class="w-5 h-5 text-blue-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
              </svg>
              <div class="flex-1">
                <h4 class="text-sm font-medium text-blue-900 mb-2">Pago Grupal Detectado</h4>
                <p class="text-sm text-blue-700 mb-3">
                  Se registrará el pago de {{ hermanosGrupo.length }} hermano(s). La cantidad se ajustará automáticamente.
                </p>
                <label class="flex items-center space-x-2">
                  <input
                    type="checkbox"
                    v-model="modalForm.aplicar_a_grupo"
                    class="rounded border-gray-300 text-purple-600 focus:ring-purple-500"
                  />
                  <span class="text-sm text-blue-800">Aplicar cuota a todos los hermanos seleccionados</span>
                </label>
              </div>
            </div>
          </div>

          <!-- Cantidad y Precio -->
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Cantidad <span class="text-red-500">*</span>
              </label>
              <input
                v-model.number="modalForm.cantidad"
                type="number"
                min="1"
                step="1"
                :readonly="modalForm.aplicar_a_grupo"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                :class="{ 'bg-gray-100': modalForm.aplicar_a_grupo }"
              />
            </div>

            <!-- Precios en ambas monedas -->
            <div class="grid grid-cols-2 gap-4">
              <!-- Precio en Soles -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Precio en Soles (S/) <span class="text-red-500">*</span>
                </label>
                <input
                  v-model.number="modalForm.precio_soles"
                  type="number"
                  min="0"
                  step="0.01"
                  placeholder="0.00"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                  :class="{ 'bg-purple-50 font-semibold': moneda === 'PEN' }"
                />
                <p v-if="moneda === 'PEN'" class="text-xs text-purple-600 mt-1">
                  💰 Moneda principal
                </p>
              </div>

              <!-- Precio en Dólares -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Precio en Dólares ($) <span class="text-red-500">*</span>
                </label>
                <input
                  v-model.number="modalForm.precio_dolares"
                  type="number"
                  min="0"
                  step="0.01"
                  placeholder="0.00"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                  :class="{ 'bg-green-50 font-semibold': moneda === 'USD' }"
                />
                <p v-if="moneda === 'USD'" class="text-xs text-green-600 mt-1">
                  💰 Moneda principal
                </p>
              </div>
            </div>

            <!-- Información del tipo de cambio -->
            <div class="bg-blue-50 border border-blue-200 rounded-lg p-3">
              <div class="flex items-start gap-2">
                <svg class="w-5 h-5 text-blue-600 mt-0.5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <div class="flex-1">
                  <p class="text-sm text-blue-800 font-medium">
                    Tipo de cambio: S/ {{ tipoCambioVenta.toFixed(3) }}
                  </p>
                  <p class="text-xs text-blue-600 mt-1">
                    Los campos se actualizan automáticamente según el tipo de cambio configurado.
                  </p>
                </div>
              </div>
            </div>
          </div>

          <!-- Descuento -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Descuento (Opcional)
            </label>
            <input
              v-model.number="modalForm.descuento"
              type="number"
              min="0"
              step="0.01"
              placeholder="0.00"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            />
          </div>

          <!-- Total calculado -->
          <div class="bg-gray-50 rounded-lg p-4">
            <div class="flex justify-between items-center">
              <span class="text-gray-700 font-medium">Total del concepto:</span>
              <span class="text-2xl font-bold text-purple-600">
                {{ formatearMoneda(totalConcepto) }}
              </span>
            </div>
          </div>

          <!-- Observación -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Observación (Opcional)
            </label>
            <textarea
              v-model="modalForm.observacion"
              rows="2"
              placeholder="Detalles adicionales..."
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent resize-none"
            ></textarea>
          </div>
        </div>

        <div class="border-t border-gray-200 px-6 py-4 flex justify-end space-x-3">
          <button
            type="button"
            @click="cerrarModal"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50"
          >
            Cancelar
          </button>
          <button
            type="button"
            @click="guardarDetalle"
            :disabled="!modalFormValido"
            class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed"
          >
            {{ detalleEditando !== null ? 'Actualizar' : 'Agregar' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Botones de navegación -->
    <div class="flex justify-between pt-4 border-t border-gray-200">
      <button
        type="button"
        @click="$emit('anterior')"
        class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
      >
        Anterior
      </button>
      <button
        type="button"
        @click="siguiente"
        :disabled="detalles.length === 0"
        class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
      >
        Siguiente
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch, nextTick } from 'vue'

const emit = defineEmits(['siguiente', 'anterior', 'actualizar-datos'])

const props = defineProps({
  datosIniciales: {
    type: Object,
    default: () => ({})
  },
  moneda: {
    type: String,
    default: 'PEN'
  },
  tipoCambioVenta: {
    type: Number,
    default: 1
  },
  hermanosGrupo: {
    type: Array as () => any[],
    default: () => []
  }
})

// Estado reactivo
const detalles = ref<any[]>([])
const conceptos = ref<any[]>([])
const mostrarModal = ref(false)
const detalleEditando = ref<number | null>(null)
const aplicarIGV = ref(true) // Toggle para controlar si se aplica IGV

const modalForm = ref({
  concepto_id: '',
  concepto: null as any,
  cantidad: 1,
  precio_unitario: 0,
  precio_soles: 0,
  precio_dolares: 0,
  descuento: 0,
  observacion: '',
  aplicar_a_grupo: false,
  hermanos: [] as any[]
})

// Variable para evitar loops infinitos en watchers
const actualizandoPrecio = ref(false)

// Computed
const conceptosPorCategoria = computed(() => {
  const categorias: { [key: string]: any[] } = {}
  conceptos.value.forEach(concepto => {
    const categoria = concepto.categoria || 'Otros'
    if (!categorias[categoria]) {
      categorias[categoria] = []
    }
    categorias[categoria].push(concepto)
  })
  return categorias
})

const esCuota = computed(() => {
  if (!modalForm.value.concepto) return false
  const nombre = modalForm.value.concepto.nombre.toLowerCase()
  return nombre.includes('cuota') || nombre.includes('ordinaria') || nombre.includes('extraordinaria')
})

const totalConcepto = computed(() => {
  const subtotal = modalForm.value.cantidad * modalForm.value.precio_unitario
  return Math.max(0, subtotal - modalForm.value.descuento)
})

const modalFormValido = computed(() => {
  return modalForm.value.concepto_id && 
         modalForm.value.cantidad > 0 && 
         modalForm.value.precio_unitario >= 0
})

const subtotal = computed(() => {
  return detalles.value.reduce((sum, d) => sum + (d.cantidad * d.precio_unitario - d.descuento), 0)
})

const tieneIgv = computed(() => {
  return aplicarIGV.value && detalles.value.some(d => d.concepto.afecta_igv)
})

const igv = computed(() => {
  if (!aplicarIGV.value || !tieneIgv.value) return 0
  const baseImponible = detalles.value
    .filter(d => d.concepto.afecta_igv)
    .reduce((sum, d) => sum + (d.cantidad * d.precio_unitario - d.descuento), 0)
  return baseImponible * 0.18
})

const total = computed(() => {
  return subtotal.value + igv.value
})

const subtotalSoles = computed(() => {
  if (props.moneda === 'PEN') return subtotal.value
  return subtotal.value * props.tipoCambioVenta
})

const igvSoles = computed(() => {
  if (props.moneda === 'PEN') return igv.value
  return igv.value * props.tipoCambioVenta
})

const totalSoles = computed(() => {
  if (props.moneda === 'PEN') return total.value
  return total.value * props.tipoCambioVenta
})

const nombreMoneda = computed(() => {
  const monedas: { [key: string]: string } = {
    'PEN': 'Soles (S/)',
    'USD': 'Dólares ($)',
    'EUR': 'Euros (€)'
  }
  return monedas[props.moneda] || 'Soles (S/)'
})

// Métodos
const cargarConceptos = async () => {
  try {
    const response = await $fetch('/api/conceptos', {
      query: { activo: 1, limit: 100 }
    })
    if (response.success) {
      conceptos.value = response.data
    }
  } catch (error) {
    console.error('Error al cargar conceptos:', error)
  }
}

const conceptoSeleccionado = () => {
  const concepto = conceptos.value.find(c => c.id === modalForm.value.concepto_id)
  if (concepto) {
    modalForm.value.concepto = concepto
    const precio = concepto.precio || 0
    modalForm.value.precio_unitario = precio
    
    // Inicializar ambos campos de moneda según la moneda principal
    actualizandoPrecio.value = true
    if (props.moneda === 'PEN') {
      modalForm.value.precio_soles = precio
      modalForm.value.precio_dolares = precio / (props.tipoCambioVenta || 1)
    } else {
      modalForm.value.precio_dolares = precio
      modalForm.value.precio_soles = precio * (props.tipoCambioVenta || 1)
    }
    nextTick(() => {
      actualizandoPrecio.value = false
    })
    
    // Si es cuota y hay hermanos del grupo, auto-aplicar
    if (esCuota.value && props.hermanosGrupo.length > 0) {
      modalForm.value.aplicar_a_grupo = true
    }
  }
}

const abrirModalAgregarConcepto = () => {
  detalleEditando.value = null
  modalForm.value = {
    concepto_id: '',
    concepto: null,
    cantidad: 1,
    precio_unitario: 0,
    precio_soles: 0,
    precio_dolares: 0,
    descuento: 0,
    observacion: '',
    aplicar_a_grupo: false,
    hermanos: []
  }
  mostrarModal.value = true
}

const editarDetalle = (index: number) => {
  detalleEditando.value = index
  const detalle = detalles.value[index]
  const precio = detalle.precio_unitario
  
  // Calcular precios en ambas monedas
  let precio_soles = 0
  let precio_dolares = 0
  
  actualizandoPrecio.value = true
  if (props.moneda === 'PEN') {
    precio_soles = precio
    precio_dolares = precio / (props.tipoCambioVenta || 1)
  } else {
    precio_dolares = precio
    precio_soles = precio * (props.tipoCambioVenta || 1)
  }
  
  modalForm.value = {
    concepto_id: detalle.concepto.id,
    concepto: detalle.concepto,
    cantidad: detalle.cantidad,
    precio_unitario: precio,
    precio_soles: precio_soles,
    precio_dolares: precio_dolares,
    descuento: detalle.descuento || 0,
    observacion: detalle.observacion || '',
    aplicar_a_grupo: detalle.hermanos && detalle.hermanos.length > 0,
    hermanos: detalle.hermanos || []
  }
  
  nextTick(() => {
    actualizandoPrecio.value = false
  })
  
  mostrarModal.value = true
}

const eliminarDetalle = (index: number) => {
  if (confirm('¿Está seguro de eliminar este concepto?')) {
    detalles.value.splice(index, 1)
  }
}

const guardarDetalle = () => {
  const nuevoDetalle = {
    concepto: modalForm.value.concepto,
    cantidad: modalForm.value.aplicar_a_grupo ? props.hermanosGrupo.length : modalForm.value.cantidad,
    precio_unitario: modalForm.value.precio_unitario,
    descuento: modalForm.value.descuento,
    total: totalConcepto.value,
    observacion: modalForm.value.observacion,
    hermanos: modalForm.value.aplicar_a_grupo ? props.hermanosGrupo : []
  }

  if (detalleEditando.value !== null) {
    detalles.value[detalleEditando.value] = nuevoDetalle
  } else {
    detalles.value.push(nuevoDetalle)
  }

  cerrarModal()
}

const cerrarModal = () => {
  mostrarModal.value = false
  detalleEditando.value = null
}

const formatearMoneda = (valor: number | string) => {
  const simbolos: { [key: string]: string } = {
    'PEN': 'S/',
    'USD': '$',
    'EUR': '€'
  }
  const numero = typeof valor === 'number' ? valor : parseFloat(valor) || 0
  return `${simbolos[props.moneda] || 'S/'} ${numero.toFixed(2)}`
}

const formatearNumero = (valor: number | string) => {
  const numero = typeof valor === 'number' ? valor : parseFloat(valor) || 0
  return numero.toFixed(2)
}

const siguiente = () => {
  const datosDetalle = {
    detalles: detalles.value,
    subtotal: subtotal.value,
    igv: igv.value,
    total: total.value,
    subtotal_soles: subtotalSoles.value,
    igv_soles: igvSoles.value,
    total_soles: totalSoles.value,
    aplicaIGV: aplicarIGV.value
  }
  
  emit('actualizar-datos', datosDetalle)
  emit('siguiente')
}

const actualizarIGV = () => {
  // Simplemente recalcular totales cuando cambia el toggle
  // Los computed properties se actualizarán automáticamente
  const datosDetalle = {
    detalles: detalles.value,
    subtotal: subtotal.value,
    igv: igv.value,
    total: total.value,
    subtotal_soles: subtotalSoles.value,
    igv_soles: igvSoles.value,
    total_soles: totalSoles.value,
    aplicaIGV: aplicarIGV.value
  }
  
  emit('actualizar-datos', datosDetalle)
}

// Watch
watch(() => modalForm.value.aplicar_a_grupo, (aplicar) => {
  if (aplicar && props.hermanosGrupo.length > 0) {
    modalForm.value.cantidad = props.hermanosGrupo.length
    modalForm.value.hermanos = props.hermanosGrupo
  } else {
    modalForm.value.cantidad = 1
    modalForm.value.hermanos = []
  }
})

// Watch para conversión bidireccional de moneda (Soles → Dólares)
watch(() => modalForm.value.precio_soles, (nuevoValor) => {
  if (actualizandoPrecio.value) return
  
  actualizandoPrecio.value = true
  const valorNumerico = typeof nuevoValor === 'number' ? nuevoValor : parseFloat(nuevoValor) || 0
  
  if (props.moneda === 'PEN') {
    modalForm.value.precio_unitario = valorNumerico
    modalForm.value.precio_dolares = valorNumerico / (props.tipoCambioVenta || 1)
  } else {
    modalForm.value.precio_dolares = valorNumerico / (props.tipoCambioVenta || 1)
  }
  
  nextTick(() => {
    actualizandoPrecio.value = false
  })
})

// Watch para conversión bidireccional de moneda (Dólares → Soles)
watch(() => modalForm.value.precio_dolares, (nuevoValor) => {
  if (actualizandoPrecio.value) return
  
  actualizandoPrecio.value = true
  const valorNumerico = typeof nuevoValor === 'number' ? nuevoValor : parseFloat(nuevoValor) || 0
  
  if (props.moneda === 'USD') {
    modalForm.value.precio_unitario = valorNumerico
    modalForm.value.precio_soles = valorNumerico * (props.tipoCambioVenta || 1)
  } else {
    modalForm.value.precio_soles = valorNumerico * (props.tipoCambioVenta || 1)
  }
  
  nextTick(() => {
    actualizandoPrecio.value = false
  })
})

// Lifecycle
onMounted(() => {
  cargarConceptos()
  
  // Cargar datos iniciales si existen
  if (props.datosIniciales && props.datosIniciales.detalles) {
    detalles.value = props.datosIniciales.detalles
  }
})
</script>
