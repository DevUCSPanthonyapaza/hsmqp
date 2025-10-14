<template>
  <div class="text-center space-y-8 py-12">
    <!-- Debug: Mostrar estado de datos -->
    <div class="bg-yellow-100 border border-yellow-300 rounded p-4 mb-4">
      <h4 class="font-bold text-yellow-800">DEBUG - Estado de datos:</h4>
      <p class="text-yellow-700">datosVenta existe: {{ !!datosVenta }}</p>
      <p class="text-yellow-700">ventaId: {{ ventaId || 'No definido' }}</p>
      <p class="text-yellow-700">Tipo documento: {{ datosVenta?.tipoDocumento || 'No definido' }}</p>
      <p class="text-yellow-700">Receptor existe: {{ !!datosVenta?.receptor }}</p>
    </div>

    <!-- Icono de éxito -->
    <div class="flex justify-center">
      <div class="w-24 h-24 bg-green-100 rounded-full flex items-center justify-center">
        <svg class="w-12 h-12 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
        </svg>
      </div>
    </div>

    <!-- Mensaje principal -->
    <div class="space-y-4">
      <h2 class="text-3xl font-bold text-gray-900">¡Comprobante Generado Exitosamente!</h2>
      <p class="text-lg text-gray-600 max-w-2xl mx-auto">
        El {{ formatearTipoDocumento(datosVenta?.tipoDocumento) }} ha sido creado correctamente y está listo para su uso.
      </p>
    </div>

    <!-- Información del comprobante generado -->
    <div class="bg-white border border-gray-200 rounded-lg shadow-sm max-w-2xl mx-auto">
      <div class="px-6 py-4 border-b border-gray-200 bg-gray-50">
        <h3 class="text-lg font-semibold text-gray-900">Detalles del Comprobante</h3>
      </div>
      <div class="p-6 space-y-4">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div class="text-center md:text-left">
            <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Documento</label>
            <div class="text-xl font-bold text-gray-900">{{ formatearTipoDocumento(datosVenta?.tipoDocumento) }}</div>
          </div>
          <div class="text-center md:text-left">
            <label class="block text-sm font-medium text-gray-700 mb-1">Número</label>
            <div class="text-xl font-bold text-blue-600 font-mono">{{ datosVenta?.serie }}-{{ datosVenta?.numero }}</div>
          </div>
          <div class="text-center md:text-left">
            <label class="block text-sm font-medium text-gray-700 mb-1">Fecha de Emisión</label>
            <div class="text-lg text-gray-900">{{ formatearFecha(datosVenta?.fechaEmision) }}</div>
          </div>
          <div class="text-center md:text-left">
            <label class="block text-sm font-medium text-gray-700 mb-1">Total</label>
            <div class="text-xl font-bold text-green-600">S/ {{ datosVenta?.total?.toFixed(2) || '0.00' }}</div>
          </div>
        </div>
        
        <div class="border-t pt-4">
          <label class="block text-sm font-medium text-gray-700 mb-1">Cliente</label>
          <div class="text-lg text-gray-900">{{ datosVenta?.receptor?.nombre || 'No especificado' }}</div>
          <div class="text-sm text-gray-500">{{ formatearTipoReceptor(datosVenta?.tipoReceptor) }}: {{ datosVenta?.receptor?.documento }}</div>
        </div>
      </div>
    </div>

    <!-- Acciones disponibles -->
    <div class="space-y-6">
      <div class="flex flex-col sm:flex-row gap-4 justify-center items-center">
        <!-- Botón para ver/imprimir -->
        <button
          @click="verComprobante"
          type="button"
          class="w-full sm:w-auto px-6 py-3 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
          </svg>
          Ver Comprobante
        </button>
        
        <!-- Botón para descargar PDF -->
        <PDFGenerator 
          :venta-id="ventaId"
          button-text="Descargar PDF"
          button-class="w-full sm:w-auto px-6 py-3 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          @success="onPDFSuccess"
          @error="onPDFError"
        />
        
        <!-- Botón para enviar por email -->
        <button
          @click="enviarEmail"
          type="button"
          class="w-full sm:w-auto px-6 py-3 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 4.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
          </svg>
          Enviar por Email
        </button>
      </div>
      
      <!-- Información adicional -->
      <div class="bg-blue-50 border border-blue-200 rounded-lg p-4 max-w-2xl mx-auto">
        <div class="flex align-columns">
          <svg class="w-5 h-5 text-blue-500 mt-0.5 mr-3" fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
          </svg>
          <div class="text-sm text-blue-700">
            <p class="font-medium mb-1">Información importante:</p>
            <ul class="space-y-1 text-xs">
              <li>• El comprobante ha sido registrado en el sistema</li>
              <li>• Puedes encontrarlo en la lista de ventas realizadas</li>
              <li>• Se ha actualizado automáticamente el inventario (si aplica)</li>
              <li v-if="datosVenta.tipoOperacion === 'grabada'">• El comprobante está sujeto a declaración tributaria</li>
            </ul>
          </div>
        </div>
      </div>
    </div>

    <!-- Botones de navegación -->
    <div class="flex flex-col sm:flex-row gap-4 justify-center items-center pt-8 border-t">
      <button
        @click="crearNuevaVenta"
        type="button"
        class="w-full sm:w-auto px-8 py-3 text-sm font-medium text-white bg-green-600 border border-transparent rounded-md hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500"
      >
        <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
        </svg>
        Crear Nueva Venta
      </button>
      
      <button
        @click="irAListaVentas"
        type="button"
        class="w-full sm:w-auto px-8 py-3 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
      >
        <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
        </svg>
        Ver Lista de Ventas
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted } from 'vue'
import PDFGenerator from '@/components/shared/PDFGenerator.vue'

// Props
interface Props {
  datosVenta: any
  ventaId?: string
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  'nueva-venta': []
  'ir-lista': []
}>()

// Estado reactivo
const procesando = ref(false)

// Debug: Log de datos recibidos
console.log('Paso5 - Datos recibidos:', props.datosVenta)
console.log('Paso5 - Venta ID:', props.ventaId)

// Watcher para detectar cambios en los datos
watch(() => props.datosVenta, (newData) => {
  console.log('Paso5 - Datos actualizados:', newData)
}, { deep: true, immediate: true })

watch(() => props.ventaId, (newId) => {
  console.log('Paso5 - Venta ID actualizado:', newId)
}, { immediate: true })

// Métodos
const verComprobante = async () => {
  if (!props.ventaId) {
    console.warn('No se proporcionó ID de venta para visualizar')
    return
  }
  
  try {
    // Abrir el comprobante en una nueva ventana/pestaña
    const url = `/ingresos/${props.ventaId}`
    window.open(url, '_blank')
  } catch (error) {
    console.error('Error al abrir el comprobante:', error)
  }
}

const descargarPDF = async () => {
  if (!props.ventaId) {
    console.warn('No se proporcionó ID de venta para descargar')
    return
  }
  
  procesando.value = true
  
  try {
    // Descargar el PDF del comprobante
    const response = await fetch(`/api/ventas/${props.ventaId}/pdf`)
    
    if (response.ok) {
      const blob = await response.blob()
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `${formatearTipoDocumento(props.datosVenta.tipoDocumento)}_${props.datosVenta.serie}-${props.datosVenta.numero}.pdf`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      window.URL.revokeObjectURL(url)
    } else {
      throw new Error('Error al descargar el PDF')
    }
  } catch (error) {
    console.error('Error al descargar PDF:', error)
    alert('Error al descargar el PDF. Por favor, inténtalo de nuevo.')
  } finally {
    procesando.value = false
  }
}

// Manejadores para el componente PDFGenerator
const onPDFSuccess = () => {
  console.log('PDF descargado exitosamente')
}

const onPDFError = (error: string) => {
  console.error('Error al descargar PDF:', error)
  alert(`Error al descargar el PDF: ${error}`)
}

const enviarEmail = async () => {
  if (!props.ventaId) {
    console.warn('No se proporcionó ID de venta para enviar email')
    return
  }
  
  const email = prompt('Ingresa el email del destinatario:', props.datosVenta.receptor?.email || '')
  
  if (!email) return
  
  procesando.value = true
  
  try {
    const response = await fetch(`/api/ventas/${props.ventaId}/enviar-email`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({ email })
    })
    
    if (response.ok) {
      alert('Email enviado correctamente')
    } else {
      throw new Error('Error al enviar el email')
    }
  } catch (error) {
    console.error('Error al enviar email:', error)
    alert('Error al enviar el email. Por favor, inténtalo de nuevo.')
  } finally {
    procesando.value = false
  }
}

const crearNuevaVenta = () => {
  emit('nueva-venta')
}

const irAListaVentas = () => {
  emit('ir-lista')
}

const formatearTipoDocumento = (tipo: string) => {
  const tipos: Record<string, string> = {
    'BOLETA': 'Boleta de Venta',
    'FACTURA': 'Factura',
    'NOTA_CREDITO': 'Nota de Crédito',
    'NOTA_DEBITO': 'Nota de Débito'
  }
  return tipos[tipo] || tipo
}

const formatearTipoReceptor = (tipo: string) => {
  const tipos: Record<string, string> = {
    '00': 'Código de Hermano',
    '1': 'DNI',
    '6': 'RUC'
  }
  return tipos[tipo] || tipo
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-PE', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}
</script>