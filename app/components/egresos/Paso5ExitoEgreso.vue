<template>
  <div class="max-w-4xl mx-auto">
    <!-- Header del Paso -->
    <div class="text-center mb-8">
      <div class="w-16 h-16 bg-green-50 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-8 h-8 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
        </svg>
      </div>
      <h2 class="text-2xl font-bold text-gray-900 mb-2">{{ tituloMensaje }}</h2>
      <p class="text-gray-600">{{ mensajeDetalle }}</p>
    </div>

    <!-- Ticketera del Egreso -->
    <div class="flex justify-center">
      <TicketeraEgreso
        ref="ticketeraRef"
        :tipo-documento="tipoDocumento"
        :serie="serie"
        :numero="numero"
        :fecha-emision="fechaEmision"
        :proveedor-nombre="proveedorNombre"
        :proveedor-documento="proveedorDocumento"
        :tipo-gasto="tipoGasto"
        :categoria="categoria"
        :metodo-pago="metodoPago"
        :moneda="moneda"
        :total="total"
        :total-soles="totalSoles"
        :detalles="detallesTicketera"
        :aplica-igv="aplicaIGV"
        :descripcion="descripcion"
        :orden-compra="ordenCompra"
        :requiere-aprobacion="datos.requiereAprobacion"
      />
    </div>

    <!-- Información Adicional para Solicitudes Pendientes -->
    <div 
      v-if="datos.requiereAprobacion"
      class="mt-6 bg-yellow-50 border border-yellow-200 rounded-xl p-6"
    >
      <div class="flex items-center">
        <svg class="w-6 h-6 text-yellow-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z"/>
        </svg>
        <div>
          <h3 class="font-semibold text-yellow-800">Solicitud Enviada para Aprobación</h3>
          <p class="text-sm text-yellow-700 mt-1">
            Este egreso requiere la aprobación del mayordomo antes de poder proceder con el pago.
            Recibirás una notificación cuando sea revisado.
          </p>
        </div>
      </div>
    </div>

    <!-- Acciones Mejoradas -->
    <div class="flex flex-col sm:flex-row justify-center space-y-3 sm:space-y-0 sm:space-x-4 mt-8 print:hidden">
      <button
        @click="imprimirTicketera"
        :disabled="procesando"
        class="px-6 py-3 bg-green-600 text-white rounded-lg font-medium hover:bg-green-700 transition-colors flex items-center justify-center group disabled:opacity-50 disabled:cursor-not-allowed"
      >
        <svg 
          v-if="!procesando"
          class="w-5 h-5 mr-2 group-hover:scale-110 transition-transform" 
          fill="none" 
          stroke="currentColor" 
          viewBox="0 0 24 24"
        >
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"/>
        </svg>
        <svg 
          v-else
          class="w-5 h-5 mr-2 animate-spin" 
          fill="none" 
          stroke="currentColor" 
          viewBox="0 0 24 24"
        >
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 2v4m0 12v4m8-10h-4M6 12H2m16.364-6.364l-2.828 2.828M7.464 17.536l-2.828 2.828m12.728 0l-2.828-2.828M7.464 6.464L4.636 3.636"/>
        </svg>
        {{ procesando ? 'Imprimiendo...' : 'Imprimir Ticket' }}
      </button>
      
      <button
        @click="descargarPDF"
        :disabled="procesando"
        class="px-6 py-3 bg-blue-600 text-white rounded-lg font-medium hover:bg-blue-700 transition-colors flex items-center justify-center group disabled:opacity-50 disabled:cursor-not-allowed"
      >
        <svg 
          v-if="!procesando"
          class="w-5 h-5 mr-2 group-hover:scale-110 transition-transform" 
          fill="none" 
          stroke="currentColor" 
          viewBox="0 0 24 24"
        >
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"/>
        </svg>
        <svg 
          v-else
          class="w-5 h-5 mr-2 animate-spin" 
          fill="none" 
          stroke="currentColor" 
          viewBox="0 0 24 24"
        >
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 2v4m0 12v4m8-10h-4M6 12H2m16.364-6.364l-2.828 2.828M7.464 17.536l-2.828 2.828m12.728 0l-2.828-2.828M7.464 6.464L4.636 3.636"/>
        </svg>
        {{ procesando ? 'Generando...' : 'Descargar PDF' }}
      </button>
      
      <button
        @click="nuevoEgreso"
        class="px-6 py-3 bg-purple-600 text-white rounded-lg font-medium hover:bg-purple-700 transition-colors flex items-center justify-center group"
      >
        <svg class="w-5 h-5 mr-2 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
        </svg>
        Nuevo Egreso
      </button>

      <button
        @click="volverInicio"
        class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center justify-center group"
      >
        <svg class="w-5 h-5 mr-2 group-hover:-translate-x-1 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/>
        </svg>
        Volver al Inicio
      </button>
    </div>

    <!-- Instrucciones de Impresión -->
    <div v-if="mostrarInstrucciones" class="mt-4 bg-blue-50 border border-blue-200 rounded-lg p-4">
      <div class="flex items-start">
        <svg class="w-5 h-5 text-blue-500 mr-2 mt-0.5 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
        </svg>
        <div>
          <h4 class="font-semibold text-blue-800">Instrucciones para Imprimir</h4>
          <ul class="text-sm text-blue-700 mt-1 list-disc list-inside space-y-1">
            <li>Selecciona tu impresora de tickets</li>
            <li>Ajusta la escala al 100% si es necesario</li>
            <li>Haz clic en "Imprimir" cuando estés listo</li>
          </ul>
        </div>
      </div>
    </div>

    <!-- Información Adicional -->
    <div class="mt-8 text-center text-sm text-gray-500 print:hidden">
      <p>¿Necesitas ayuda? <a href="#" class="text-purple-600 hover:underline">Contacta al administrador</a></p>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, computed, onMounted } from 'vue'
import TicketeraEgreso from './TicketeraEgreso.vue'

interface Props {
  datos: any
}

interface Emits {
  (e: 'completar'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Refs
const ticketeraRef = ref<InstanceType<typeof TicketeraEgreso>>()
const procesando = ref(false)
const mostrarInstrucciones = ref(false)

// Computed para la ticketera
const tituloMensaje = computed(() => {
  return props.datos.requiereAprobacion 
    ? 'Solicitud Enviada Exitosamente' 
    : 'Egreso Registrado Exitosamente'
})

const mensajeDetalle = computed(() => {
  return props.datos.requiereAprobacion
    ? 'Tu solicitud ha sido enviada para aprobación'
    : 'El egreso ha sido registrado correctamente en el sistema'
})

const tipoDocumento = computed(() => props.datos.documento?.tipo || 'factura')
const serie = computed(() => props.datos.documento?.serie || '')
const numero = computed(() => props.datos.documento?.numero || '')
const fechaEmision = computed(() => props.datos.documento?.fechaEmision || '')
const proveedorNombre = computed(() => props.datos.proveedor_nombre || '')
const proveedorDocumento = computed(() => props.datos.proveedor?.numero_documento || '')
const tipoGasto = computed(() => props.datos.tipoGasto || '')
const categoria = computed(() => props.datos.categoria || '')
const metodoPago = computed(() => props.datos.pago?.metodo || 'transferencia')
const moneda = computed(() => props.datos.pago?.moneda || 'PEN')
const total = computed(() => props.datos.total || 0)
const totalSoles = computed(() => {
  const total = props.datos.total || 0
  const tipoCambio = props.datos.pago?.tipoCambio || 1
  return total * tipoCambio
})
const detallesTicketera = computed(() => props.datos.items || [])
const aplicaIGV = computed(() => props.datos.configuracionIGV !== 'sin')
const descripcion = computed(() => props.datos.descripcion || '')
const ordenCompra = computed(() => props.datos.orden_compra || '')

// Método mejorado para imprimir usando el método de la ticketera
const imprimirTicketera = async () => {
  if (!ticketeraRef.value || procesando.value) return

  procesando.value = true
  mostrarInstrucciones.value = true

  try {
    // Usar el método de impresión de la ticketera
    await ticketeraRef.value.imprimirPDF()
    
    // Ocultar instrucciones después de un tiempo
    setTimeout(() => {
      mostrarInstrucciones.value = false
    }, 5000)
    
  } catch (error) {
    console.error('Error al imprimir:', error)
    alert('Error al imprimir el ticket. Por favor, intenta nuevamente.')
    mostrarInstrucciones.value = false
  } finally {
    procesando.value = false
  }
}

// Método para descargar PDF usando el método de la ticketera
const descargarPDF = async () => {
  if (!ticketeraRef.value || procesando.value) return

  procesando.value = true

  try {
    const pdf = await ticketeraRef.value.generarPDF()
    const nombreArchivo = `ticket-egreso-${serie.value}-${numero.value}-${Date.now()}.pdf`
    pdf.save(nombreArchivo)
  } catch (error) {
    console.error('Error al descargar el PDF:', error)
    alert('Error al descargar el ticket. Por favor, intenta nuevamente.')
  } finally {
    procesando.value = false
  }
}

const volverInicio = () => {
  emit('completar')
}

const nuevoEgreso = () => {
  emit('completar')
}

// Ocultar instrucciones después de 8 segundos
onMounted(() => {
  setTimeout(() => {
    mostrarInstrucciones.value = false
  }, 8000)
})
</script>

<style scoped>
@media print {
  .print\:hidden {
    display: none !important;
  }
}
</style>