<template>
  <div class="space-y-6">
    <h3 class="text-lg font-semibold text-gray-900">Resumen de la Venta</h3>
    
    <!-- Información del Documento -->
    <div class="bg-white border border-gray-200 rounded-lg p-6">
      <h4 class="font-semibold text-gray-900 mb-4">Información del Documento</h4>
      <div class="grid grid-cols-2 md:grid-cols-4 gap-4 text-sm">
        <div>
          <p class="text-gray-600">Tipo de Documento</p>
          <p class="font-medium mt-1">{{ tipoDocumento }}</p>
        </div>
        <div>
          <p class="text-gray-600">Serie - Número</p>
          <p class="font-medium mt-1">{{ serie }} - {{ numero }}</p>
        </div>
        <div>
          <p class="text-gray-600">Fecha</p>
          <p class="font-medium mt-1">{{ formatearFecha(fechaEmision) }}</p>
        </div>
        <div>
          <p class="text-gray-600">Método de Pago</p>
          <p class="font-medium mt-1">{{ metodoPago }}</p>
        </div>
      </div>
    </div>

    <!-- Información del Receptor -->
    <div class="bg-white border border-gray-200 rounded-lg p-6">
      <h4 class="font-semibold text-gray-900 mb-4">Información del Receptor</h4>
      
      <!-- Hermano de la Hermandad -->
      <div v-if="tipoReceptor === 'hermano'" class="space-y-3">
        <div class="flex items-center space-x-3">
          <div class="w-12 h-12 bg-purple-600 rounded-full flex items-center justify-center text-white font-bold text-lg">
            {{ iniciales }}
          </div>
          <div class="flex-1">
            <p class="font-semibold text-gray-900 text-lg">{{ receptorNombre }}</p>
            <p class="text-sm text-purple-600">Hermano de la Hermandad</p>
          </div>
        </div>
        
        <div class="grid grid-cols-2 gap-4 mt-4 pt-4 border-t border-gray-200">
          <div v-if="receptorCodigo">
            <p class="text-xs text-gray-500 uppercase">Código Hermano</p>
            <p class="font-medium text-gray-900">{{ receptorCodigo }}</p>
          </div>
          <div v-if="receptorDocumento">
            <p class="text-xs text-gray-500 uppercase">DNI</p>
            <p class="font-medium text-gray-900">{{ receptorDocumento }}</p>
          </div>
          <div v-if="receptorTelefono">
            <p class="text-xs text-gray-500 uppercase">Celular</p>
            <p class="font-medium text-gray-900">{{ receptorTelefono }}</p>
          </div>
        </div>
      </div>
      
      <!-- Pago Grupal -->
      <div v-else-if="tipoReceptor === 'grupo'" class="space-y-3">
        <div class="flex items-center space-x-3">
          <div class="w-12 h-12 bg-indigo-600 rounded-full flex items-center justify-center text-white">
            <svg class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
            </svg>
          </div>
          <div>
            <p class="font-semibold text-gray-900 text-lg">Pago Grupal</p>
            <p class="text-sm text-indigo-600">{{ hermanosGrupo.length }} hermano(s) incluido(s)</p>
          </div>
        </div>
      </div>
      
      <!-- Cliente General / Público -->
      <div v-else class="space-y-3">
        <div class="flex items-center space-x-3">
          <div class="w-12 h-12 bg-green-600 rounded-full flex items-center justify-center text-white font-bold text-lg">
            {{ iniciales }}
          </div>
          <div class="flex-1">
            <p class="font-semibold text-gray-900 text-lg">{{ receptorNombre }}</p>
            <p class="text-sm text-green-600">Cliente / Público General</p>
          </div>
        </div>
        
        <div class="grid grid-cols-2 gap-4 mt-4 pt-4 border-t border-gray-200">
          <div v-if="receptorDocumento">
            <p class="text-xs text-gray-500 uppercase">{{ receptorTipoDocumento || 'DNI' }}</p>
            <p class="font-medium text-gray-900">{{ receptorDocumento }}</p>
          </div>
          <div v-if="receptorTelefono">
            <p class="text-xs text-gray-500 uppercase">Celular</p>
            <p class="font-medium text-gray-900">{{ receptorTelefono }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Detalle de Conceptos -->
    <div class="bg-white border border-gray-200 rounded-lg overflow-hidden">
      <div class="px-6 py-4 bg-gray-50 border-b border-gray-200">
        <h4 class="font-semibold text-gray-900">Detalle de Conceptos</h4>
      </div>
      <div class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Concepto</th>
              <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">Cant.</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">P. Unit.</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Desc.</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Total</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="(detalle, index) in detalles" :key="index">
              <td class="px-6 py-4">
                <div class="text-sm font-medium text-gray-900">{{ detalle.concepto.nombre }}</div>
                <div v-if="detalle.observacion" class="text-xs text-gray-500 mt-1">{{ detalle.observacion }}</div>
                <div v-if="detalle.hermanos && detalle.hermanos.length > 0" class="text-xs text-purple-600 mt-1">
                  {{ detalle.hermanos.length }} hermano(s)
                </div>
              </td>
              <td class="px-6 py-4 text-center text-sm text-gray-900">{{ detalle.cantidad }}</td>
              <td class="px-6 py-4 text-right text-sm text-gray-900">{{ formatearMoneda(detalle.precio_unitario) }}</td>
              <td class="px-6 py-4 text-right text-sm text-red-600">{{ detalle.descuento > 0 ? formatearMoneda(detalle.descuento) : '-' }}</td>
              <td class="px-6 py-4 text-right text-sm font-medium text-gray-900">{{ formatearMoneda(detalle.total) }}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- Totales -->
    <div class="bg-gradient-to-r from-purple-50 to-indigo-50 rounded-lg p-6 border border-purple-200">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
        <!-- Columna en moneda original -->
        <div>
          <h4 class="text-sm font-semibold text-gray-700 mb-4">Totales en {{ nombreMoneda }}</h4>
          <div class="space-y-3">
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Subtotal:</span>
              <span class="font-medium">{{ formatearMoneda(subtotal) }}</span>
            </div>
            <div v-if="igv > 0" class="flex justify-between text-sm">
              <span class="text-gray-600">IGV (18%):</span>
              <span class="font-medium">{{ formatearMoneda(igv) }}</span>
            </div>
            <div class="flex justify-between text-xl font-bold pt-3 border-t border-purple-300">
              <span class="text-gray-900">TOTAL:</span>
              <span class="text-purple-600">{{ formatearMoneda(total) }}</span>
            </div>
          </div>
        </div>

        <!-- Columna en soles (si es moneda extranjera) -->
        <div v-if="moneda !== 'PEN'" class="border-l border-purple-300 pl-8">
          <h4 class="text-sm font-semibold text-gray-700 mb-4">Equivalente en Soles</h4>
          <div class="space-y-3">
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Subtotal:</span>
              <span class="font-medium">S/ {{ formatearNumero(subtotalSoles) }}</span>
            </div>
            <div v-if="igv > 0" class="flex justify-between text-sm">
              <span class="text-gray-600">IGV (18%):</span>
              <span class="font-medium">S/ {{ formatearNumero(igvSoles) }}</span>
            </div>
            <div class="flex justify-between text-xl font-bold pt-3 border-t border-purple-300">
              <span class="text-gray-900">TOTAL:</span>
              <span class="text-green-600">S/ {{ formatearNumero(totalSoles) }}</span>
            </div>
          </div>
          <p class="text-xs text-gray-500 mt-4">
            Tipo de Cambio Venta: S/ {{ tipoCambioVenta.toFixed(3) }}
          </p>
        </div>
      </div>
    </div>

    <!-- Observaciones -->
    <div v-if="observaciones" class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
      <div class="flex items-start space-x-3">
        <svg class="w-5 h-5 text-yellow-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 8h10M7 12h4m1 8l-4-4H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-3l-4 4z"></path>
        </svg>
        <div>
          <h4 class="text-sm font-medium text-yellow-900 mb-1">Observaciones</h4>
          <p class="text-sm text-yellow-800">{{ observaciones }}</p>
        </div>
      </div>
    </div>

    <!-- Confirmación -->
    <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
      <label class="flex items-start space-x-3 cursor-pointer">
        <input
          type="checkbox"
          v-model="confirmado"
          class="mt-1 rounded border-gray-300 text-purple-600 focus:ring-purple-500"
        />
        <div>
          <p class="text-sm font-medium text-blue-900">Confirmo que la información es correcta</p>
          <p class="text-xs text-blue-700 mt-1">
            Al confirmar, se generará el documento y se registrará la venta en el sistema.
          </p>
        </div>
      </label>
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
        @click="confirmar"
        :disabled="!confirmado || guardando"
        class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors flex items-center space-x-2"
      >
        <svg v-if="guardando" class="animate-spin h-5 w-5" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        <span>{{ guardando ? 'Procesando...' : 'Confirmar Venta' }}</span>
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'

const emit = defineEmits(['anterior', 'confirmar'])

const props = defineProps({
  tipoDocumento: String,
  serie: String,
  numero: String,
  fechaEmision: String,
  metodoPago: String,
  tipoPago: String,
  tipoOperacion: String,
  tipoReceptor: String,
  receptorNombre: String,
  receptorDocumento: String,
  receptorTipoDocumento: String,
  receptorCodigo: String,
  receptorTelefono: String,
  hermanosGrupo: {
    type: Array as () => any[],
    default: () => []
  },
  moneda: String,
  tipoCambioVenta: {
    type: Number,
    default: 1
  },
  detalles: {
    type: Array as () => any[],
    default: () => []
  },
  subtotal: Number,
  igv: Number,
  total: Number,
  subtotalSoles: Number,
  igvSoles: Number,
  totalSoles: Number,
  observaciones: String
})

const confirmado = ref(false)
const guardando = ref(false)

const nombreMoneda = computed(() => {
  const monedas: { [key: string]: string } = {
    'PEN': 'Soles (S/)',
    'USD': 'Dólares ($)',
    'EUR': 'Euros (€)'
  }
  return monedas[props.moneda || 'PEN'] || 'Soles (S/)'
})

const iniciales = computed(() => {
  if (!props.receptorNombre) return '??'
  const partes = props.receptorNombre.split(' ')
  if (partes.length >= 2) {
    return `${partes[0].charAt(0)}${partes[1].charAt(0)}`.toUpperCase()
  }
  return props.receptorNombre.substring(0, 2).toUpperCase()
})

const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  const [año, mes, dia] = fecha.split('-')
  return `${dia}/${mes}/${año}`
}

const formatearMoneda = (valor: number | string) => {
  const simbolos: { [key: string]: string } = {
    'PEN': 'S/',
    'USD': '$',
    'EUR': '€'
  }
  const numero = typeof valor === 'number' ? valor : parseFloat(valor) || 0
  return `${simbolos[props.moneda || 'PEN'] || 'S/'} ${numero.toFixed(2)}`
}

const formatearNumero = (valor: number | string) => {
  const numero = typeof valor === 'number' ? valor : parseFloat(valor) || 0
  return numero.toFixed(2)
}

const confirmar = () => {
  guardando.value = true
  emit('confirmar')
}
</script>
