<template>
  <div class="max-w-2xl mx-auto">
    <!-- Header del Paso Responsive -->
    <div class="text-center mb-6 sm:mb-8">
      <div class="w-12 h-12 sm:w-16 sm:h-16 bg-green-50 rounded-full flex items-center justify-center mx-auto mb-3 sm:mb-4">
        <svg class="w-6 h-6 sm:w-8 sm:h-8 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
        </svg>
      </div>
      <h2 class="text-xl sm:text-2xl font-bold text-gray-800 mb-2">Documento y Configuración</h2>
      <p class="text-sm text-gray-600">Configura los detalles del documento de gasto</p>
    </div>

    <!-- Formulario Responsive -->
    <div class="space-y-4 sm:space-y-6">
      <!-- Tipo de Documento Responsive -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2 sm:mb-3">
          Tipo de Documento *
        </label>
        <div class="grid grid-cols-2 sm:grid-cols-4 gap-2 sm:gap-3">
          <button
            v-for="tipo in tiposDocumento"
            :key="tipo.id"
            @click="seleccionarTipoDocumento(tipo.id)"
            :class="[
              'p-2 sm:p-3 border rounded-lg text-center transition-all duration-200 group text-xs sm:text-sm',
              datosLocales.documento.tipo === tipo.id
                ? 'border-purple-500 bg-purple-50 text-purple-700 ring-2 ring-purple-200'
                : 'border-gray-300 hover:border-purple-300 text-gray-700 hover:bg-purple-25',
              loadingSerieNumero ? 'opacity-50 cursor-not-allowed' : 'cursor-pointer'
            ]"
            :disabled="loadingSerieNumero"
          >
            <div class="font-medium">{{ tipo.nombre }}</div>
            <div class="text-gray-500 mt-1 hidden sm:block">{{ tipo.abreviatura }}</div>
          </button>
        </div>
        <div v-if="loadingSerieNumero" class="mt-2 text-sm text-purple-600 flex items-center space-x-2">
          <svg class="animate-spin h-4 w-4 text-purple-600" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          <span>Generando serie y número...</span>
        </div>
      </div>

      <!-- Serie y Número Responsive -->
      <div class="grid grid-cols-2 gap-3 sm:gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Serie *
          </label>
          <input
            v-model="datosLocales.documento.serie"
            type="text"
            placeholder="F001"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-gray-50 transition-colors text-sm sm:text-base"
            readonly
            @input="onDatosCambiados"
          >
          <p class="text-xs text-gray-500 mt-1">Generado automáticamente</p>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Número *
          </label>
          <input
            v-model="datosLocales.documento.numero"
            type="text"
            placeholder="000123"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-gray-50 transition-colors text-sm sm:text-base"
            readonly
            @input="onDatosCambiados"
          >
          <p class="text-xs text-gray-500 mt-1">Generado automáticamente</p>
        </div>
      </div>

      <!-- Fechas Responsive -->
      <div class="grid grid-cols-1 sm:grid-cols-2 gap-3 sm:gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Fecha de Emisión *
          </label>
          <input
            v-model="datosLocales.documento.fechaEmision"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors text-sm sm:text-base"
            @change="onDatosCambiados"
          >
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Fecha de Vencimiento
          </label>
          <input
            v-model="datosLocales.documento.fechaVencimiento"
            type="date"
            :min="datosLocales.documento.fechaEmision"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors text-sm sm:text-base"
            @change="onDatosCambiados"
          >
        </div>
      </div>

      <!-- Método de Pago y Moneda Responsive -->
      <div class="grid grid-cols-1 sm:grid-cols-2 gap-3 sm:gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Método de Pago *
          </label>
          <select
            v-model="datosLocales.pago.metodo"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors text-sm sm:text-base"
            @change="onDatosCambiados"
          >
            <option value="transferencia">Transferencia Bancaria</option>
            <option value="cheque">Cheque</option>
            <option value="efectivo">Efectivo</option>
            <option value="tarjeta">Tarjeta de Crédito/Débito</option>
          </select>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Moneda *
          </label>
          <select
            v-model="datosLocales.pago.moneda"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors text-sm sm:text-base"
            @change="onMonedaChange"
          >
            <option value="PEN">Soles (PEN)</option>
            <option value="USD">Dólares (USD)</option>
          </select>
          <div v-if="datosLocales.pago.moneda !== 'PEN'" class="mt-2">
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Tipo de Cambio
            </label>
            <input
              v-model="datosLocales.pago.tipoCambio"
              type="number"
              step="0.01"
              min="0"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors text-sm sm:text-base"
              @input="onDatosCambiados"
            >
          </div>
        </div>
      </div>

      <!-- Descripción Responsive -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Descripción del Gasto
        </label>
        <textarea
          v-model="datosLocales.descripcion"
          rows="3"
          placeholder="Describe el propósito de este gasto..."
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors resize-none text-sm sm:text-base"
          @input="onDatosCambiados"
        ></textarea>
      </div>
    </div>

    <!-- Navegación Responsive -->
    <div class="flex flex-col sm:flex-row justify-between space-y-3 sm:space-y-0 pt-6 sm:pt-8 mt-6 sm:mt-8 border-t border-gray-200">
      <button
        @click="anterior"
        class="px-4 sm:px-6 py-2 sm:py-3 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center group justify-center order-2 sm:order-1"
      >
        <svg class="w-4 h-4 mr-2 group-hover:-translate-x-1 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
        </svg>
        Anterior
      </button>
      
      <button
        @click="siguiente"
        :disabled="!formularioValido"
        :class="[
          'px-4 sm:px-6 py-2 sm:py-3 rounded-lg font-medium transition-all duration-200 flex items-center group justify-center order-1 sm:order-2',
          formularioValido
            ? 'bg-purple-600 text-white hover:bg-purple-700 shadow-sm hover:shadow-md'
            : 'bg-gray-100 text-gray-400 cursor-not-allowed'
        ]"
      >
        <span class="hidden sm:inline">Continuar</span>
        <span class="sm:hidden">Siguiente</span>
        <svg class="w-4 h-4 ml-2 group-hover:translate-x-1 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
        </svg>
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  datos: any
}

interface Emits {
  (e: 'actualizar-datos', datos: any): void
  (e: 'siguiente'): void
  (e: 'anterior'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Estado reactivo
const datosLocales = ref({
  documento: {
    tipo: '',
    serie: '',
    numero: '',
    fechaEmision: '',
    fechaVencimiento: ''
  },
  pago: {
    metodo: 'transferencia',
    moneda: 'PEN',
    tipoCambio: 1
  },
  descripcion: ''
})

const loadingSerieNumero = ref(false)

// Tipos de documento para egresos
const tiposDocumento = [
  { id: 'factura', nombre: 'Factura', abreviatura: 'F' },
  { id: 'recibo', nombre: 'Recibo', abreviatura: 'R' },
  { id: 'boleta', nombre: 'Boleta', abreviatura: 'B' },
  { id: 'ticket', nombre: 'Ticket', abreviatura: 'T' }
]

// Computed
const formularioValido = computed(() => {
  return datosLocales.value.documento.fechaEmision && 
         datosLocales.value.documento.tipo &&
         datosLocales.value.documento.serie &&
         datosLocales.value.documento.numero &&
         datosLocales.value.pago.metodo &&
         datosLocales.value.pago.moneda
})

// Métodos
const seleccionarTipoDocumento = async (tipo: string) => {
  datosLocales.value.documento.tipo = tipo
  await obtenerSiguienteNumero(tipo)
  onDatosCambiados()
}

const obtenerSiguienteNumero = async (tipoDocumento: string) => {
  loadingSerieNumero.value = true
  console.log('Obteniendo siguiente número para tipo:', tipoDocumento)
  try {
    const response = await $fetch('/api/egresos/siguiente-numero', {
      query: {
        tipo_documento: tipoDocumento
      }
    })

    if (response.success) {
      datosLocales.value.documento.serie = response.data.serie
      datosLocales.value.documento.numero = response.data.numero
    } else {
      console.error('Error al obtener siguiente número:', response.message)
      // En caso de error, establecer valores por defecto
      datosLocales.value.documento.serie = '001'
      datosLocales.value.documento.numero = '0000001'
    }
  } catch (error) {
    console.error('Error al obtener siguiente número:', error)
    // En caso de error, establecer valores por defecto
    datosLocales.value.documento.serie = '001'
    datosLocales.value.documento.numero = '0000001'
  } finally {
    loadingSerieNumero.value = false
  }
}

const onDatosCambiados = () => {
  emit('actualizar-datos', datosLocales.value)
}

const onMonedaChange = () => {
  if (datosLocales.value.pago.moneda === 'PEN') {
    datosLocales.value.pago.tipoCambio = 1
  } else {
    // Establecer tipo de cambio por defecto
    datosLocales.value.pago.tipoCambio = datosLocales.value.pago.moneda === 'USD' ? 3.85 : 4.20
  }
  onDatosCambiados()
}

const siguiente = () => {
  if (!formularioValido.value) {
    alert('Por favor completa todos los campos requeridos')
    return
  }
  
  emit('siguiente')
}

const anterior = () => {
  emit('anterior')
}

// Inicializar con datos existentes
watchEffect(() => {
  if (props.datos) {
    datosLocales.value = { ...datosLocales.value, ...props.datos }
  }
})

// Establecer fecha de emisión por defecto y obtener número si ya hay tipo
onMounted(() => {
  if (!datosLocales.value.documento.fechaEmision) {
    const fechaActual = new Date().toISOString().split('T')[0]
    datosLocales.value.documento.fechaEmision = fechaActual || ''
  }
  
  // Si ya hay un tipo de documento seleccionado, obtener el siguiente número
  if (datosLocales.value.documento.tipo && 
      (!datosLocales.value.documento.serie || !datosLocales.value.documento.numero)) {
    obtenerSiguienteNumero(datosLocales.value.documento.tipo)
  }
  
  onDatosCambiados()
})
</script>

<style scoped>
.bg-purple-25 {
  background-color: #faf5ff;
}
</style>