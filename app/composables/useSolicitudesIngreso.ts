// composables/useSolicitudesIngreso.ts
export const useSolicitudesIngreso = () => {
  const loading = ref(false)
  const error = ref<string | null>(null)

  // Obtener solicitudes con filtros
  const obtenerSolicitudes = async (filtros: any = {}) => {
    loading.value = true
    error.value = null
    
    try {
      const queryParams = new URLSearchParams()
      
      // Agregar filtros a los parámetros
      Object.keys(filtros).forEach(key => {
        if (filtros[key] !== undefined && filtros[key] !== null && filtros[key] !== '') {
          queryParams.append(key, filtros[key])
        }
      })

      const response = await $fetch(`/api/ingresos/solicitudes?${queryParams.toString()}`, {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        }
      })

      return response
    } catch (err: any) {
      error.value = err.message || 'Error al obtener solicitudes'
      console.error('Error en obtenerSolicitudes:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  // Aprobar solicitud
  const aprobarSolicitud = async (solicitudId: string, datos: any = {}) => {
    loading.value = true
    error.value = null
    
    try {
      const response = await $fetch(`/api/ingresos/solicitudes/${solicitudId}/aprobar`, {
        method: 'POST',
        body: datos
      })

      return response
    } catch (err: any) {
      error.value = err.message || 'Error al aprobar solicitud'
      console.error('Error en aprobarSolicitud:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  // Rechazar solicitud
  const rechazarSolicitud = async (solicitudId: string, datos: any = {}) => {
    loading.value = true
    error.value = null
    
    try {
      const response = await $fetch(`/api/ingresos/solicitudes/${solicitudId}/rechazar`, {
        method: 'POST',
        body: datos
      })

      return response
    } catch (err: any) {
      error.value = err.message || 'Error al rechazar solicitud'
      console.error('Error en rechazarSolicitud:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  // Obtener estadísticas
  const obtenerEstadisticas = async () => {
    try {
      const response = await $fetch('/api/ingresos/solicitudes/estadisticas', {
        method: 'GET'
      })

      return response
    } catch (err: any) {
      error.value = err.message || 'Error al obtener estadísticas'
      console.error('Error en obtenerEstadisticas:', err)
      throw err
    }
  }

  return {
    loading: readonly(loading),
    error: readonly(error),
    obtenerSolicitudes,
    aprobarSolicitud,
    rechazarSolicitud,
    obtenerEstadisticas
  }
}