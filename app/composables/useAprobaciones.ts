import { ref } from 'vue'

interface SolicitudAprobacion {
  tipo: 'individual' | 'grupo'
  hermano_id?: string
  hermano_nombre: string
  hermano_documento: string
  hermano_estado: string
  cuadrilla_id?: string
  categoria_id?: string
  hermanos?: Array<{
    id: string
    nombre: string
    documento: string
    estado: string
  }>
  justificacion: string
  fecha_solicitud: string
  datos_documento: {
    tipo_documento_id: string
    serie: string
    numero: string
  }
}

// Función para formatear fecha para MySQL
const formatearFechaMySQL = (fecha: string | Date): string => {
  const date = new Date(fecha)
  return date.toISOString().slice(0, 19).replace('T', ' ')
}

export const useAprobaciones = () => {
  const loading = ref(false)
  const error = ref<string | null>(null)

  const crearSolicitudAprobacion = async (solicitud: SolicitudAprobacion) => {
    loading.value = true
    error.value = null

    try {
      // Formatear la fecha para MySQL antes de enviar
      const solicitudFormateada = {
        ...solicitud,
        fecha_solicitud: formatearFechaMySQL(solicitud.fecha_solicitud)
      }

      const response = await $fetch('/api/aprobaciones/solicitudes', {
        method: 'POST',
        body: solicitudFormateada
      })

      if (response.success) {
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear solicitud de aprobación')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear solicitud de aprobación'
      throw err
    } finally {
      loading.value = false
    }
  }

  const obtenerSolicitudesPendientes = async () => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch('/api/aprobaciones/solicitudes')

      if (response.success) {
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener solicitudes')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener solicitudes'
      return []
    } finally {
      loading.value = false
    }
  }

  const aprobarSolicitud = async (solicitudId: string, datosAprobacion: any) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/aprobaciones/solicitudes/${solicitudId}/aprobar`, {
        method: 'POST',
        body: datosAprobacion
      })

      if (response.success) {
        return response.data
      } else {
        throw new Error(response.message || 'Error al aprobar solicitud')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al aprobar solicitud'
      throw err
    } finally {
      loading.value = false
    }
  }

  const rechazarSolicitud = async (solicitudId: string, motivo: string) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/aprobaciones/solicitudes/${solicitudId}/rechazar`, {
        method: 'POST',
        body: { motivo }
      })

      if (response.success) {
        return response.data
      } else {
        throw new Error(response.message || 'Error al rechazar solicitud')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al rechazar solicitud'
      throw err
    } finally {
      loading.value = false
    }
  }

  return {
    loading: readonly(loading),
    error: readonly(error),
    crearSolicitudAprobacion,
    obtenerSolicitudesPendientes,
    aprobarSolicitud,
    rechazarSolicitud
  }
}