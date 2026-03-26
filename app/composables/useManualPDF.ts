// composables/useManualPDF.ts

export const useManualPDF = () => {
  const loading = ref(false)
  const error = ref<string | null>(null)

  const exportManualToPDF = async () => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch('/api/export-manual', {
        method: 'POST',
        responseType: 'blob'
      })

      // Crear un blob con la respuesta
      const blob = new Blob([response], { type: 'application/pdf' })
      
      // Crear una URL para el blob
      const url = window.URL.createObjectURL(blob)
      
      // Crear un enlace temporal para descargar el archivo
      const link = document.createElement('a')
      link.href = url
      link.download = 'Manual_de_Usuario_Hermandad_Milagros.pdf'
      
      // Simular clic en el enlace
      document.body.appendChild(link)
      link.click()
      
      // Limpiar
      document.body.removeChild(link)
      window.URL.revokeObjectURL(url)

    } catch (err: any) {
      console.error('Error al exportar el manual:', err)
      error.value = err.data?.message || 'Error al generar el PDF'
      
      // Mostrar notificación de error
      if (process.client) {
        alert(`Error al generar el PDF: ${error.value}`)
      }
    } finally {
      loading.value = false
    }
  }

  return {
    loading,
    error,
    exportManualToPDF
  }
}