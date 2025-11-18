// composables/useSecretariaNotificaciones.ts
export const useSecretariaNotificaciones = () => {
  const loading = ref(false)
  const error = ref<Error | null>(null)

    // Crear notificación DUAL (general + secretaría)
  const crearNotificacionDual = async (notificacionData: any) => {
    try {
      const response = await $fetch('/api/secretaria/notificaciones', {
        method: 'POST',
        body: {
          ...notificacionData,
          es_notificacion_importante: true // Siempre va a ambas tablas
        }
      })
      return response
    } catch (err) {
      console.error('Error al crear notificación dual:', err)
      throw err
    }
  }

  // Crear notificación solo para secretaría
  const crearNotificacionSecretaria = async (notificacionData: any) => {
    try {
      const response = await $fetch('/api/secretaria/notificaciones', {
        method: 'POST',
        body: {
          ...notificacionData,
          es_notificacion_importante: false // Solo va a secretaría
        }
      })
      return response
    } catch (err) {
      console.error('Error al crear notificación secretaría:', err)
      throw err
    }
  }

  // Obtener notificaciones de secretaría por documento
  const obtenerNotificacionesDocumento = async (documentoId: string) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/secretaria/notificaciones/documento/${documentoId}`)
      return response
    } catch (err) {
      error.value = err as Error
      throw err
    } finally {
      loading.value = false
    }
  }

  // Marcar como leída en secretaría
  const marcarComoLeidaSecretaria = async (id: string) => {
    try {
      const response = await $fetch(`/api/secretaria/notificaciones/${id}/leer`, {
        method: 'PUT'
      })
      return response
    } catch (err) {
      console.error('Error al marcar notificación como leída:', err)
      throw err
    }
  }

  // Obtener notificaciones
  const obtenerNotificaciones = async (filtros?: any) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch('/api/secretaria/notificaciones', {
        method: 'GET',
        params: filtros
      })
      return response
    } catch (err) {
      error.value = err as Error
      throw err
    } finally {
      loading.value = false
    }
  }

  // Contar notificaciones no leídas
  const contarNotificacionesNoLeidas = async (usuarioId?: string) => {
    try {
      const response = await $fetch('/api/secretaria/notificaciones/contar', {
        method: 'GET',
        params: usuarioId ? { usuario_id: usuarioId } : {}
      })
      return response
    } catch (err) {
      console.error('Error al contar notificaciones:', err)
      throw err
    }
  }

  // Marcar como leída
  const marcarComoLeida = async (id: string) => {
    try {
      const response = await $fetch(`/api/secretaria/notificaciones/${id}`, {
        method: 'PUT',
        body: { leido: true }
      })
      return response
    } catch (err) {
      console.error('Error al marcar notificación como leída:', err)
      throw err
    }
  }

  // Marcar todas como leídas
  const marcarTodasComoLeidas = async (usuarioId?: string) => {
    try {
      const response = await $fetch('/api/secretaria/notificaciones/marcar-todas-leidas', {
        method: 'POST',
        body: { usuario_id: usuarioId }
      })
      return response
    } catch (err) {
      console.error('Error al marcar todas como leídas:', err)
      throw err
    }
  }

  // Crear notificación
  const crearNotificacion = async (notificacionData: any) => {
    try {
      const response = await $fetch('/api/secretaria/notificaciones', {
        method: 'POST',
        body: notificacionData
      })
      return response
    } catch (err) {
      console.error('Error al crear notificación:', err)
      throw err
    }
  }



  // Obtener tipos de notificación
  const obtenerTiposNotificacion = async () => {
    try {
      const response = await $fetch('/api/secretaria/notificaciones/tipos')
      return response
    } catch (err) {
      console.error('Error al obtener tipos de notificación:', err)
      throw err
    }
  }

  return {
    loading: readonly(loading),
    error: readonly(error),
    obtenerNotificaciones,
    contarNotificacionesNoLeidas,
    marcarComoLeida,
    marcarTodasComoLeidas,
    crearNotificacion: crearNotificacionSecretaria, // Por defecto usa solo secretaría
    crearNotificacionDual,
    crearNotificacionSecretaria,
    obtenerNotificacionesDocumento,
    marcarComoLeidaSecretaria,
    obtenerTiposNotificacion
  }
}