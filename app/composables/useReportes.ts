import { ref, computed } from 'vue'

interface FiltrosReporte {
  fechaInicio: string
  fechaFin: string
  tipoDocumento: string
  estado: string
  cliente: string
  local: string
  moneda: string
}

interface DatosReporte {
  ventas: any[]
  totales: {
    cantidad: number
    subtotal: number
    igv: number
    total: number
  }
  resumen: {
    facturas: number
    boletas: number
    notasCredito: number
    notasDebito: number
  }
}

interface ConfiguracionExportacion {
  formato: 'excel' | 'pdf' | 'csv'
  incluirDetalles: boolean
  incluirTotales: boolean
  incluirGraficos: boolean
  orientacion: 'portrait' | 'landscape'
}

export const useReportes = () => {
  const loading = ref(false)
  const filtros = ref<FiltrosReporte>({
    fechaInicio: '',
    fechaFin: '',
    tipoDocumento: '',
    estado: '',
    cliente: '',
    local: '',
    moneda: 'PEN'
  })
  const datosReporte = ref<DatosReporte | null>(null)
  const configuracionExportacion = ref<ConfiguracionExportacion>({
    formato: 'excel',
    incluirDetalles: true,
    incluirTotales: true,
    incluirGraficos: false,
    orientacion: 'portrait'
  })

  // Computed para validar filtros
  const filtrosValidos = computed(() => {
    return filtros.value.fechaInicio && filtros.value.fechaFin
  })

  // Computed para obtener rango de fechas formateado
  const rangoFechas = computed(() => {
    if (!filtros.value.fechaInicio || !filtros.value.fechaFin) return ''
    
    const inicio = new Date(filtros.value.fechaInicio).toLocaleDateString('es-PE')
    const fin = new Date(filtros.value.fechaFin).toLocaleDateString('es-PE')
    return `${inicio} - ${fin}`
  })

  // Generar reporte de ventas
  const generarReporteVentas = async () => {
    if (!filtrosValidos.value) {
      throw new Error('Debe especificar al menos el rango de fechas')
    }

    loading.value = true
    try {
      const response = await $fetch('/api/reportes/ventas', {
        method: 'POST',
        body: filtros.value
      }) as any

      if (response.success) {
        datosReporte.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al generar reporte')
      }
    } finally {
      loading.value = false
    }
  }

  // Generar reporte de ingresos por concepto
  const generarReporteConceptos = async () => {
    if (!filtrosValidos.value) {
      throw new Error('Debe especificar al menos el rango de fechas')
    }

    loading.value = true
    try {
      const response = await $fetch('/api/reportes/conceptos', {
        method: 'POST',
        body: filtros.value
      }) as any

      return response.data
    } finally {
      loading.value = false
    }
  }

  // Generar reporte de clientes
  const generarReporteClientes = async () => {
    if (!filtrosValidos.value) {
      throw new Error('Debe especificar al menos el rango de fechas')
    }

    loading.value = true
    try {
      const response = await $fetch('/api/reportes/clientes', {
        method: 'POST',
        body: filtros.value
      }) as any

      return response.data
    } finally {
      loading.value = false
    }
  }

  // Generar reporte de notas de crédito/débito
  const generarReporteNotas = async () => {
    if (!filtrosValidos.value) {
      throw new Error('Debe especificar al menos el rango de fechas')
    }

    loading.value = true
    try {
      const response = await $fetch('/api/reportes/notas', {
        method: 'POST',
        body: {
          ...filtros.value,
          tipoDocumento: ['07', '08'] // Solo notas de crédito y débito
        }
      }) as any

      return response.data
    } finally {
      loading.value = false
    }
  }

  // Exportar reporte a Excel
  const exportarExcel = async (datos: any[], nombreArchivo: string = 'reporte') => {
    try {
      const response = await $fetch('/api/reportes/exportar/excel', {
        method: 'POST',
        body: {
          datos,
          configuracion: configuracionExportacion.value,
          filtros: filtros.value
        },
        responseType: 'blob'
      }) as any

      // Crear enlace de descarga
      const blob = new Blob([response], { 
        type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' 
      })
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `${nombreArchivo}_${new Date().toISOString().split('T')[0]}.xlsx`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      window.URL.revokeObjectURL(url)

      return true
    } catch (error) {
      console.error('Error al exportar Excel:', error)
      throw error
    }
  }

  // Exportar reporte a PDF
  const exportarPDF = async (datos: any[], nombreArchivo: string = 'reporte') => {
    try {
      const response = await $fetch('/api/reportes/exportar/pdf', {
        method: 'POST',
        body: {
          datos,
          configuracion: configuracionExportacion.value,
          filtros: filtros.value
        },
        responseType: 'blob'
      }) as any

      // Crear enlace de descarga
      const blob = new Blob([response], { type: 'application/pdf' })
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `${nombreArchivo}_${new Date().toISOString().split('T')[0]}.pdf`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      window.URL.revokeObjectURL(url)

      return true
    } catch (error) {
      console.error('Error al exportar PDF:', error)
      throw error
    }
  }

  // Exportar reporte a CSV
  const exportarCSV = async (datos: any[], nombreArchivo: string = 'reporte') => {
    try {
      const response = await $fetch('/api/reportes/exportar/csv', {
        method: 'POST',
        body: {
          datos,
          configuracion: configuracionExportacion.value,
          filtros: filtros.value
        }
      }) as any

      // Crear enlace de descarga
      const blob = new Blob([response.data], { type: 'text/csv;charset=utf-8;' })
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `${nombreArchivo}_${new Date().toISOString().split('T')[0]}.csv`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      window.URL.revokeObjectURL(url)

      return true
    } catch (error) {
      console.error('Error al exportar CSV:', error)
      throw error
    }
  }

  // Exportar según formato configurado
  const exportarReporte = async (datos: any[], nombreArchivo: string = 'reporte') => {
    const { formato } = configuracionExportacion.value
    
    switch (formato) {
      case 'excel':
        return await exportarExcel(datos, nombreArchivo)
      case 'pdf':
        return await exportarPDF(datos, nombreArchivo)
      case 'csv':
        return await exportarCSV(datos, nombreArchivo)
      default:
        throw new Error('Formato de exportación no válido')
    }
  }

  // Obtener estadísticas del dashboard
  const obtenerEstadisticasDashboard = async () => {
    loading.value = true
    try {
      const response = await $fetch('/api/reportes/dashboard') as any
      return response.data
    } finally {
      loading.value = false
    }
  }

  // Obtener datos para gráficos
  const obtenerDatosGraficos = async (tipo: 'ventas' | 'conceptos' | 'clientes') => {
    loading.value = true
    try {
      const response = await $fetch(`/api/reportes/graficos/${tipo}`, {
        method: 'POST',
        body: filtros.value
      }) as any

      return response.data
    } finally {
      loading.value = false
    }
  }

  // Limpiar filtros
  const limpiarFiltros = () => {
    filtros.value = {
      fechaInicio: '',
      fechaFin: '',
      tipoDocumento: '',
      estado: '',
      cliente: '',
      local: '',
      moneda: 'PEN'
    }
    datosReporte.value = null
  }

  // Establecer filtros predefinidos
  const establecerFiltrosPredefinidos = (periodo: 'hoy' | 'semana' | 'mes' | 'trimestre' | 'año') => {
    const hoy = new Date()
    const año = hoy.getFullYear()
    const mes = hoy.getMonth()
    const dia = hoy.getDate()

    switch (periodo) {
      case 'hoy':
        filtros.value.fechaInicio = hoy.toISOString().split('T')[0] || ''
        filtros.value.fechaFin = hoy.toISOString().split('T')[0] || ''
        break
      case 'semana':
        const inicioSemana = new Date(hoy)
        inicioSemana.setDate(dia - hoy.getDay())
        filtros.value.fechaInicio = inicioSemana.toISOString().split('T')[0] || ''
        filtros.value.fechaFin = hoy.toISOString().split('T')[0] || ''
        break
      case 'mes':
        filtros.value.fechaInicio = new Date(año, mes, 1).toISOString().split('T')[0] || ''
        filtros.value.fechaFin = hoy.toISOString().split('T')[0] || ''
        break
      case 'trimestre':
        const inicioTrimestre = new Date(año, Math.floor(mes / 3) * 3, 1)
        filtros.value.fechaInicio = inicioTrimestre.toISOString().split('T')[0] || ''
        filtros.value.fechaFin = hoy.toISOString().split('T')[0] || ''
        break
      case 'año':
        filtros.value.fechaInicio = new Date(año, 0, 1).toISOString().split('T')[0] || ''
        filtros.value.fechaFin = hoy.toISOString().split('T')[0] || ''
        break
    }
  }

  // Formatear moneda
  const formatearMoneda = (valor: number, moneda: string = 'PEN'): string => {
    const simbolos = {
      PEN: 'S/',
      USD: '$',
      EUR: '€'
    }
    
    const simbolo = simbolos[moneda as keyof typeof simbolos] || 'S/'
    return `${simbolo} ${valor.toFixed(2)}`
  }

  // Formatear porcentaje
  const formatearPorcentaje = (valor: number): string => {
    return `${valor.toFixed(2)}%`
  }

  // Obtener color para estado
  const obtenerColorEstado = (estado: string): string => {
    const colores = {
      'EMITIDO': 'text-green-600 bg-green-100',
      'ANULADO': 'text-red-600 bg-red-100',
      'PENDIENTE': 'text-yellow-600 bg-yellow-100',
      'RECHAZADO': 'text-red-600 bg-red-100',
      'ACEPTADO': 'text-green-600 bg-green-100'
    }
    return colores[estado as keyof typeof colores] || 'text-gray-600 bg-gray-100'
  }

  // Obtener icono para tipo de documento
  const obtenerIconoTipoDocumento = (tipo: string): string => {
    const iconos = {
      '01': '📄', // Factura
      '03': '🧾', // Boleta
      '07': '↩️', // Nota de Crédito
      '08': '↪️'  // Nota de Débito
    }
    return iconos[tipo as keyof typeof iconos] || '📄'
  }

  // Validar rango de fechas
  const validarRangoFechas = (): boolean => {
    if (!filtros.value.fechaInicio || !filtros.value.fechaFin) {
      return false
    }

    const inicio = new Date(filtros.value.fechaInicio)
    const fin = new Date(filtros.value.fechaFin)
    
    return inicio <= fin
  }

  return {
    // Estado
    loading: readonly(loading),
    filtros,
    datosReporte: readonly(datosReporte),
    configuracionExportacion,
    
    // Computed
    filtrosValidos,
    rangoFechas,

    // Métodos de generación de reportes
    generarReporteVentas,
    generarReporteConceptos,
    generarReporteClientes,
    generarReporteNotas,

    // Métodos de exportación
    exportarExcel,
    exportarPDF,
    exportarCSV,
    exportarReporte,

    // Métodos de dashboard y gráficos
    obtenerEstadisticasDashboard,
    obtenerDatosGraficos,

    // Utilidades
    limpiarFiltros,
    establecerFiltrosPredefinidos,
    formatearMoneda,
    formatearPorcentaje,
    obtenerColorEstado,
    obtenerIconoTipoDocumento,
    validarRangoFechas
  }
}