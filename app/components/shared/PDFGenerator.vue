<template>
  <button
    @click="descargarPDF"
    :disabled="procesando"
    type="button"
    :class="buttonClass"
  >
    <div v-if="procesando" class="flex items-center">
      <div class="animate-spin rounded-full h-4 w-4 border-b-2 border-current mr-2"></div>
      Generando PDF...
    </div>
    <div v-else class="flex items-center">
      <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
      </svg>
      {{ buttonText }}
    </div>
  </button>
</template>

<script setup lang="ts">
import { ref } from 'vue'

interface Props {
  ventaId: string
  buttonText?: string
  buttonClass?: string
  fileName?: string
}

const props = withDefaults(defineProps<Props>(), {
  buttonText: 'Descargar PDF',
  buttonClass: 'w-full sm:w-auto px-6 py-3 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed',
  fileName: ''
})

const emit = defineEmits<{
  success: [void]
  error: [error: string]
}>()

const procesando = ref(false)

const descargarPDF = async () => {
  if (!props.ventaId) {
    const errorMsg = 'No se proporcionó ID de venta para descargar'
    console.warn(errorMsg)
    emit('error', errorMsg)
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
      
      // Usar el nombre de archivo personalizado o extraerlo del header
      let fileName: string = props.fileName || ''
      if (!fileName) {
        const contentDisposition = response.headers.get('Content-Disposition')
        if (contentDisposition) {
          const fileNameMatch = contentDisposition.match(/filename="(.+)"/)
          fileName = fileNameMatch ? fileNameMatch[1] : `comprobante_${props.ventaId}.pdf`
        } else {
          fileName = `comprobante_${props.ventaId}.pdf`
        }
      }
      
      link.download = fileName
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      window.URL.revokeObjectURL(url)
      
      emit('success')
    } else {
      const errorText = await response.text()
      throw new Error(`Error ${response.status}: ${errorText}`)
    }
  } catch (error: any) {
    console.error('Error al descargar PDF:', error)
    const errorMsg = error.message || 'Error al descargar el PDF. Por favor, inténtalo de nuevo.'
    emit('error', errorMsg)
  } finally {
    procesando.value = false
  }
}
</script>