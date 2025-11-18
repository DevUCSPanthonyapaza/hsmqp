<template>
  <div class="space-y-8">
    <div>
      <h3 class="text-xl font-bold text-gray-900 mb-4 text-center">Resumen y Confirmación de Ingreso</h3>
      <p class="text-center text-gray-600">
        Por favor, revise cuidadosamente los detalles de la transacción antes de confirmar.
      </p>
    </div>

    <!-- Información del Documento -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
      <div class="bg-white border border-gray-200 rounded-lg p-6">
        <h4 class="font-semibold text-gray-800 mb-4">Información del Documento</h4>
        <div class="space-y-3">
          <div class="flex justify-between">
            <span class="text-gray-600">Tipo de Documento:</span>
            <span class="font-medium">{{ datos.tipo_documento_nombre || 'No especificado' }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-600">Serie y Número:</span>
            <span class="font-medium text-purple-600">{{ datos.serie }} - {{ datos.numero }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-600">Fecha de Emisión:</span>
            <span class="font-medium">{{ formatearFecha(datos.fecha_emision) }}</span>
          </div>
        </div>
      </div>

      <div class="bg-white border border-gray-200 rounded-lg p-6">
        <h4 class="font-semibold text-gray-800 mb-4">Información de Pago</h4>
        <div class="space-y-3">
          <div class="flex justify-between">
            <span class="text-gray-600">Método de Pago:</span>
            <span class="font-medium">{{ datos.metodo_pago_nombre || 'No especificado' }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-600">Tipo de Pago:</span>
            <span class="font-medium">{{ datos.tipo_pago }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-600">Tipo de Operación:</span>
            <span class="font-medium">{{ datos.tipo_operacion }}</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Información del Receptor -->
    <div class="bg-white border border-gray-200 rounded-lg p-6">
      <h4 class="font-semibold text-gray-800 mb-4">Información del Receptor</h4>
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <span class="text-gray-600">Nombre:</span>
          <p class="font-medium">{{ datos.receptor_nombre }}</p>
        </div>
        <div>
          <span class="text-gray-600">Documento:</span>
          <p class="font-medium">{{ datos.receptor_documento }} ({{ datos.receptor_tipo_documento }})</p>
        </div>
        <div v-if="datos.receptor_codigo">
          <span class="text-gray-600">Código:</span>
          <p class="font-medium">{{ datos.receptor_codigo }}</p>
        </div>
        <div v-if="datos.receptor_telefono">
          <span class="text-gray-600">Teléfono:</span>
          <p class="font-medium">{{ datos.receptor_telefono }}</p>
        </div>
      </div>
    </div>

    <!-- Detalle de Conceptos -->
    <div class="border border-gray-200 rounded-lg p-6 space-y-6 bg-gray-50">
      <h4 class="font-semibold text-gray-800 text-lg">Detalle de Conceptos</h4>
      
      <div v-if="!tieneConceptos" class="text-center py-8 text-gray-500">
        <svg class="w-16 h-16 mx-auto text-gray-400 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        <p>No hay conceptos asignados</p>
      </div>
      
      <div v-else class="max-h-80 overflow-y-auto space-y-4 pr-4">
        <!-- Concepto General -->
        <div v-if="datos.concepto_general" class="bg-white p-4 rounded-lg shadow-sm border">
          <div class="flex justify-between items-center mb-3">
            <div>
              <p class="font-bold text-purple-700">CONCEPTO GENERAL</p>
              <p class="text-sm text-gray-600">Aplicado a todos los hermanos</p>
            </div>
            <span class="text-lg font-semibold text-purple-600">
              {{ formatearMoneda(calcularTotalConceptoGeneral()) }}
            </span>
          </div>
          
          <div class="border-t border-gray-200 pt-3">
            <div class="flex justify-between items-center text-sm">
              <span class="text-gray-700">{{ datos.concepto_general.concepto?.nombre || 'Concepto general' }} (1x)</span>
              <span class="font-medium text-gray-800">
                {{ formatearMoneda(datos.concepto_general.precio_unitario) }}
              </span>
            </div>
            <p class="text-xs text-gray-500 mt-2">
              Aplicado a {{ totalHermanos }} hermano(s)
            </p>
          </div>
        </div>

        <!-- Detalles por Hermano -->
        <div 
          v-for="hermano in detallesPorHermano" 
          :key="hermano.hermano?.id || hermano.id" 
          class="bg-white p-4 rounded-lg shadow-sm border"
        >
          <div class="flex justify-between items-center mb-3">
            <div>
              <p class="font-bold text-purple-700">{{ obtenerNombreHermano(hermano) }}</p>
              <p class="text-sm text-gray-600">DNI: {{ obtenerDocumentoHermano(hermano) }}</p>
            </div>
            <span class="text-lg font-semibold text-purple-600">
              {{ formatearMoneda(calcularTotalHermano(hermano)) }}
            </span>
          </div>
          
          <div v-if="tieneConceptosHermano(hermano)" class="border-t border-gray-200 pt-3 space-y-2">
            <div 
              v-for="(concepto, index) in obtenerConceptosHermano(hermano)" 
              :key="index"
              class="flex justify-between items-center text-sm"
            >
              <span class="text-gray-700">{{ obtenerNombreConcepto(concepto) }} ({{ concepto.cantidad || 1 }}x)</span>
              <span class="font-medium text-gray-800">
                {{ formatearMoneda(calcularTotalConcepto(concepto)) }}
              </span>
            </div>
          </div>
          
          <div v-else class="border-t border-gray-200 pt-3 text-center text-gray-500 text-sm">
            Sin conceptos asignados
          </div>
        </div>
      </div>
    </div>

    <!-- Resumen de Totales -->
    <div class="bg-gradient-to-r from-purple-50 to-indigo-50 rounded-lg p-6 border border-purple-200">
      <h4 class="text-lg font-bold text-gray-800 mb-4 text-center">Total General</h4>
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6" :class="{ 'md:grid-cols-1': datos.moneda === 'PEN' }">
        
        <div>
          <h4 class="text-sm font-semibold text-gray-700 mb-3 text-center">Total en {{ nombreMoneda }}</h4>
          <div class="space-y-2 text-center">
            <div class="text-3xl font-bold text-purple-600">
              {{ formatearMoneda(datos.total || 0) }}
            </div>
            <div class="text-sm text-gray-600">
              Subtotal: {{ formatearMoneda(datos.subtotal || 0) }}
            </div>
          </div>
        </div>

        <div v-if="datos.moneda !== 'PEN'" class="border-t md:border-t-0 md:border-l border-purple-300 pt-4 md:pt-0 md:pl-6">
          <h4 class="text-sm font-semibold text-gray-700 mb-3 text-center">Equivalente en Soles (PEN)</h4>
           <div class="space-y-2 text-center">
            <div class="text-3xl font-bold text-green-600">
              S/ {{ (datos.total_soles || 0).toFixed(2) }}
            </div>
            <div class="text-sm text-gray-600">
              Subtotal: S/ {{ (datos.subtotal_soles || 0).toFixed(2) }}
            </div>
            <p class="text-xs text-gray-500 mt-2">
              Tipo de Cambio (Venta): S/ {{ (datos.tipo_cambio_venta || 1).toFixed(3) }}
            </p>
          </div>
        </div>
      </div>
    </div>

    <!-- Observaciones -->
    <div v-if="datos.observaciones" class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
      <h4 class="text-sm font-semibold text-yellow-800 mb-2">Observaciones</h4>
      <p class="text-sm text-yellow-700">{{ datos.observaciones }}</p>
    </div>

    <!-- Botones de navegación -->
    <div class="flex justify-between items-center pt-6 border-t">
      <button
        @click="$emit('anterior')"
        class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-100 transition-colors"
      >
        Anterior
      </button>
      <button
        @click="$emit('confirmar')"
        class="px-8 py-3 bg-green-600 text-white font-semibold rounded-lg hover:bg-green-700 transition-colors shadow-md"
      >
        Confirmar y Generar Ingreso
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'

// Props
const props = defineProps({
  datosIniciales: {
    type: Object,
    required: true
  }
})

// Emits
const emit = defineEmits(['anterior', 'confirmar'])

// Data - Usar datosIniciales directamente
const datos = ref<any>({})

// Computed
const nombreMoneda = computed(() => {
  if (datos.value.moneda === 'USD') return 'Dólares Americanos'
  if (datos.value.moneda === 'EUR') return 'Euros'
  return 'Soles'
})

const detallesPorHermano = computed(() => {
  return datos.value.detalles_por_hermano || datos.value.hermanos_detalles || []
})

const totalHermanos = computed(() => {
  return detallesPorHermano.value.length
})

const tieneConceptos = computed(() => {
  if (datos.value.concepto_general) return true
  
  return detallesPorHermano.value.some((hermano: any) => {
    return tieneConceptosHermano(hermano)
  })
})

// Methods
const formatearFecha = (fecha: string | undefined) => {
  if (!fecha) return ''
  const [año, mes, dia] = fecha.split('-')
  return `${dia}/${mes}/${año}`
}

const formatearMoneda = (valor: number | undefined) => {
  if (valor === undefined || valor === null) return 'S/ 0.00'
  
  const simbolos: { [key: string]: string } = {
    'PEN': 'S/',
    'USD': '$',
    'EUR': '€'
  }
  
  const simbolo = simbolos[datos.value.moneda] || 'S/'
  return `${simbolo} ${valor.toFixed(2)}`
}

const calcularTotalConcepto = (concepto: any) => {
  if (!concepto) return 0
  const cantidad = concepto.cantidad || 1
  const precio = concepto.precio_unitario || 0
  return cantidad * precio
}

const calcularTotalConceptoGeneral = () => {
  if (!datos.value.concepto_general) return 0
  const precio = datos.value.concepto_general.precio_unitario || 0
  return precio * totalHermanos.value
}

const calcularTotalHermano = (hermano: any) => {
  if (!hermano) return 0
  
  const conceptos = obtenerConceptosHermano(hermano)
  if (!conceptos || !Array.isArray(conceptos)) return 0
  
  return conceptos.reduce((total: number, concepto: any) => {
    return total + (concepto.total || calcularTotalConcepto(concepto))
  }, 0)
}

const obtenerNombreHermano = (hermano: any) => {
  if (hermano.hermano) {
    return `${hermano.hermano.nombres || ''} ${hermano.hermano.apellidos || ''}`.trim()
  }
  return `${hermano.nombres || ''} ${hermano.apellidos || ''}`.trim() || 'Hermano sin nombre'
}

const obtenerDocumentoHermano = (hermano: any) => {
  if (hermano.hermano) {
    return hermano.hermano.numero_documento || 'Sin documento'
  }
  return hermano.numero_documento || 'Sin documento'
}

const obtenerConceptosHermano = (hermano: any) => {
  if (hermano.conceptos && Array.isArray(hermano.conceptos)) {
    return hermano.conceptos
  }
  return []
}

const tieneConceptosHermano = (hermano: any) => {
  const conceptos = obtenerConceptosHermano(hermano)
  return conceptos && conceptos.length > 0
}

const obtenerNombreConcepto = (concepto: any) => {
  return concepto.concepto?.nombre || concepto.nombre || 'Concepto sin nombre'
}

// Lifecycle
onMounted(() => {
  console.log('Paso 4: Datos recibidos', props.datosIniciales)
  datos.value = { ...props.datosIniciales }
  
  // Debug: verificar estructura de datos
  console.log('📊 Estructura de datos en Paso 4:')
  console.log('- concepto_general:', datos.value.concepto_general)
  console.log('- detalles_por_hermano:', datos.value.detalles_por_hermano)
  console.log('- hermanos_detalles:', datos.value.hermanos_detalles)
  console.log('- total hermanos:', totalHermanos.value)
  console.log('- tiene conceptos:', tieneConceptos.value)
})
</script>