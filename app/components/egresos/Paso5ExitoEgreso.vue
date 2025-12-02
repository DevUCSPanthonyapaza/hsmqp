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
      <div 
        ref="ticketeraContainer"
        class="ticketera-unificada ticketera-egreso"
        :style="estilosTicketera"
        v-html="vistaPreviaHTML"
      ></div>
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
        @click="descargarTextoTermica"
        :disabled="procesando"
        class="px-6 py-3 bg-orange-600 text-white rounded-lg font-medium hover:bg-orange-700 transition-colors flex items-center justify-center group disabled:opacity-50 disabled:cursor-not-allowed"
      >
        <svg 
          v-if="!procesando"
          class="w-5 h-5 mr-2 group-hover:scale-110 transition-transform" 
          fill="none" 
          stroke="currentColor" 
          viewBox="0 0 24 24"
        >
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/>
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
        {{ procesando ? 'Generando...' : 'Térmica (.txt)' }}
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
import { useTicketeraEngine } from '~/composables/useTicketeraEngine'

interface Props {
  datos: any
}

interface Emits {
  (e: 'completar'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Refs
const ticketeraContainer = ref<HTMLElement>()
const procesando = ref(false)
const mostrarInstrucciones = ref(false)

// Usar el engine de ticketera
const ticketeraEngine = useTicketeraEngine()
const { 
  generarVistaPreviaHTML, 
  descargarPDF: descargarPDFEngine,
  descargarTextoTermica: descargarTextoTermicaEngine,
  generarTextoTermica,
  formatearNumero,
  getSimboloMoneda
} = ticketeraEngine

// Preparar datos para la ticketera
const datosTicketera = computed(() => {
  const d = props.datos
  
  return {
    // Información del documento
    tipoDocumento: d.documento?.tipo?.toUpperCase() || 'FACTURA',
    serie: d.documento?.serie || '',
    numero: d.documento?.numero || '',
    fechaEmision: d.documento?.fechaEmision || '',
    
    // Información del proveedor
    proveedorNombre: d.proveedor_nombre || d.proveedor?.razon_social || 'PROVEEDOR NO ESPECIFICADO',
    proveedorDocumento: d.proveedor?.numero_documento || '',
    
    // Clasificación del gasto
    tipoGasto: d.tipoGasto || '',
    categoria: d.categoria || '',
    
    // Información de pago
    metodoPago: d.pago?.metodo?.toUpperCase() || 'TRANSFERENCIA',
    moneda: d.pago?.moneda || 'PEN',
    
    // Detalles del gasto
    detalles: (d.items || []).map((item: any) => ({
      concepto: item.descripcion || 'Concepto no especificado',
      cantidad: item.cantidad || 1,
      precio: item.precioUnitario || 0,
      total: (item.cantidad || 1) * (item.precioUnitario || 0)
    })),
    
    // Totales
    total: d.total || 0,
    totalSoles: (d.total || 0) * (d.pago?.tipoCambio || 1),
    
    // Configuración de impuestos
    aplicaIGV: d.configuracionIGV !== 'sin',
    
    // Información adicional
    descripcion: d.descripcion || '',
    ordenCompra: d.orden_compra || '',
    
    // Empresa (datos fijos)
    empresa: 'HERMANDAD DEL SEÑOR DE LOS MILAGROS'
  }
})

// Computed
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

const vistaPreviaHTML = computed(() => {
  try {
    return generarVistaPreviaHTML('egreso', datosTicketera.value)
  } catch (error) {
    console.error('Error generando vista previa HTML:', error)
    return '<div class="text-red-500 p-4">Error al generar vista previa</div>'
  }
})

const estilosTicketera = computed(() => {
  return {
    fontFamily: 'Courier New, monospace',
    fontSize: '11px',
    lineHeight: '1.2',
    width: '300px',
    minHeight: '400px',
    padding: '15px',
    background: 'white',
    border: '1px dashed #ccc',
    margin: '0 auto',
    color: '#000000'
  }
})

// Métodos mejorados para imprimir usando el engine de ticketera
const imprimirTicketera = async () => {
  if (procesando.value) return

  procesando.value = true
  mostrarInstrucciones.value = true

  try {
    // Generar texto térmico con comandos ESC/POS
    const textoTermico = generarTextoTermica('egreso', datosTicketera.value)
    
    // Crear un blob con el texto térmico
    const blob = new Blob([textoTermico], { 
      type: 'text/plain;charset=utf-8' 
    })
    
    // Crear una URL para el blob
    const url = URL.createObjectURL(blob)
    
    // Intentar abrir la ventana de impresión
    if (window.navigator && (window.navigator as any).userAgentData) {
      // Para navegadores modernos con API de impresión
      const printWindow = window.open(url, '_blank')
      if (printWindow) {
        printWindow.onload = () => {
          printWindow.print()
        }
      }
    } else {
      // Método alternativo: descargar y luego imprimir
      const link = document.createElement('a')
      link.href = url
      link.download = `ticket-egreso-${datosTicketera.value.serie}-${datosTicketera.value.numero}.txt`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
    }
    
    // Liberar la URL después de un tiempo
    setTimeout(() => {
      URL.revokeObjectURL(url)
    }, 1000)
    
    // Ocultar instrucciones después de un tiempo
    setTimeout(() => {
      mostrarInstrucciones.value = false
    }, 5000)
    
  } catch (error) {
    console.error('Error al imprimir:', error)
    alert('Error al imprimir el ticket. Por favor, intenta descargar el archivo .txt y ábrelo con tu impresora térmica.')
    mostrarInstrucciones.value = false
  } finally {
    procesando.value = false
  }
}

// Método para descargar PDF usando el engine de ticketera
const descargarPDF = async () => {
  if (procesando.value) return

  procesando.value = true

  try {
    await descargarPDFEngine(
      'egreso', 
      datosTicketera.value, 
      `ticket-egreso-${datosTicketera.value.serie}-${datosTicketera.value.numero}.pdf`,
      {
        ancho: 80,
        tamanioFuente: 8,
        incluirQR: true,
        textoPie: 'Comprobante de egreso generado electrónicamente'
      }
    )
  } catch (error) {
    console.error('Error al descargar el PDF:', error)
    alert('Error al descargar el ticket. Por favor, intenta nuevamente.')
  } finally {
    procesando.value = false
  }
}

// Método para descargar texto térmico
const descargarTextoTermica = () => {
  if (procesando.value) return

  procesando.value = true

  try {
    descargarTextoTermicaEngine(
      'egreso',
      datosTicketera.value,
      `ticket-egreso-${datosTicketera.value.serie}-${datosTicketera.value.numero}.txt`
    )
  } catch (error) {
    console.error('Error al descargar el texto térmico:', error)
    alert('Error al descargar el archivo. Por favor, intenta nuevamente.')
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

// Generar vista previa al montar el componente
onMounted(() => {
  // Ocultar instrucciones después de 8 segundos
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

/* Estilos adicionales para la ticketera */
.ticketera-unificada {
  page-break-inside: avoid;
}

.ticketera-unificada * {
  box-sizing: border-box;
}

.ticketera-unificada .text-right {
  text-align: right;
}

.ticketera-unificada .font-semibold {
  font-weight: 600;
}

.ticketera-unificada .font-bold {
  font-weight: 700;
}

.ticketera-unificada .text-lg {
  font-size: 13px;
}

.ticketera-unificada .text-green-600 {
  color: #059669;
}

.ticketera-unificada .text-purple-600 {
  color: #7c3aed;
}
</style>