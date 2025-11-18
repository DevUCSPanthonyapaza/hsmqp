// Composable para gestionar tipos de flujo y documentos de secretaría
export const useSecretaria = () => {
  const config = useRuntimeConfig()
  
  // ============================================================================
  // TIPOS DE FLUJO
  // ============================================================================
  
  /**
   * Obtener todos los tipos de flujo
   */
  const getTiposFlujo = async () => {
    try {
      const response = await $fetch('/api/secretaria/flujos/tipos', {
        method: 'GET'
      })
      return response
    } catch (error: any) {
      console.error('Error al obtener tipos de flujo:', error)
      throw error
    }
  }
  
  /**
   * Obtener un tipo de flujo específico con sus pasos
   */
  const getTipoFlujo = async (id: string) => {
    try {
      const response = await $fetch(`/api/secretaria/flujos/tipos/${id}`, {
        method: 'GET'
      })
      return response
    } catch (error: any) {
      console.error('Error al obtener tipo de flujo:', error)
      throw error
    }
  }
  
  /**
   * Crear un nuevo tipo de flujo
   */
  const crearTipoFlujo = async (data: any) => {
    try {
      const response = await $fetch('/api/secretaria/flujos/tipos', {
        method: 'POST',
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al crear tipo de flujo:', error)
      throw error
    }
  }
  
  /**
   * Actualizar un tipo de flujo
   */
  const actualizarTipoFlujo = async (id: string, data: any) => {
    try {
      const response = await $fetch(`/api/secretaria/flujos/tipos/${id}`, {
        method: 'PUT',
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al actualizar tipo de flujo:', error)
      throw error
    }
  }
  
  /**
   * Eliminar un tipo de flujo
   */
  const eliminarTipoFlujo = async (id: string) => {
    try {
      const response = await $fetch(`/api/secretaria/flujos/tipos/${id}`, {
        method: 'DELETE'
      })
      return response
    } catch (error: any) {
      console.error('Error al eliminar tipo de flujo:', error)
      throw error
    }
  }
  
  // ============================================================================
  // DOCUMENTOS
  // ============================================================================
  
  /**
   * Obtener documentos con filtros opcionales
   */
  const getDocumentos = async (params: any = {}) => {
    try {
      const response = await $fetch('/api/secretaria/documentos', {
        method: 'GET',
        params
      })
      return response
    } catch (error: any) {
      console.error('Error al obtener documentos:', error)
      throw error
    }
  }
  
  /**
   * Obtener un documento específico
   */
  const getDocumento = async (id: string) => {
    try {
      const response = await $fetch(`/api/secretaria/documentos/${id}`, {
        method: 'GET'
      })
      return response
    } catch (error: any) {
      console.error('Error al obtener documento:', error)
      throw error
    }
  }
  
  /**
   * Crear un nuevo documento
   */
  const crearDocumento = async (data: any) => {
    try {
      const response = await $fetch('/api/secretaria/documentos', {
        method: 'POST',
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al crear documento:', error)
      throw error
    }
  }
  
  /**
   * Aprobar un documento
   */
  const aprobarDocumento = async (id: string, data: any = {}) => {
    try {
      const response = await $fetch(`/api/secretaria/documentos/${id}/aprobar`, {
        method: 'POST',
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al aprobar documento:', error)
      throw error
    }
  }
  
  /**
   * Rechazar un documento
   */
  const rechazarDocumento = async (id: string, data: any) => {
    try {
      const response: any = await $fetch(`/api/secretaria/documentos/${id}/rechazar`, {
        method: 'POST' as any,
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al rechazar documento:', error)
      throw error
    }
  }
  
  /**
   * Firmar un documento
   */
  const firmarDocumento = async (id: string, data: any) => {
    try {
      const response: any = await $fetch(`/api/secretaria/documentos/${id}/firmar`, {
        method: 'POST' as any,
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al firmar documento:', error)
      throw error
    }
  }
  
  /**
   * Observar un documento
   */
  const observarDocumento = async (id: string, data: any) => {
    try {
      const response: any = await $fetch(`/api/secretaria/documentos/${id}/observar`, {
        method: 'POST' as any,
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al observar documento:', error)
      throw error
    }
  }
  
  // ============================================================================
  // ESTADÍSTICAS
  // ============================================================================
  
  /**
   * Obtener estadísticas del dashboard
   */
  const getEstadisticas = async () => {
    try {
      const response = await $fetch('/api/secretaria/estadisticas', {
        method: 'GET'
      })
      return response
    } catch (error: any) {
      console.error('Error al obtener estadísticas:', error)
      throw error
    }
  }
  
  // ============================================================================
  // TIPOS DE DOCUMENTO
  // ============================================================================
  
  /**
   * Obtener todos los tipos de documento
   */
  const getTiposDocumento = async () => {
    try {
      const response = await $fetch('/api/secretaria/documentos/tipos', {
        method: 'GET'
      })
      return response
    } catch (error: any) {
      console.error('Error al obtener tipos de documento:', error)
      throw error
    }
  }
  
  /**
   * Crear un tipo de documento
   */
  const crearTipoDocumento = async (data: any) => {
    try {
      const response = await $fetch('/api/secretaria/documentos/tipos', {
        method: 'POST',
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al crear tipo de documento:', error)
      throw error
    }
  }
  
  /**
   * Actualizar un tipo de documento
   */
  const actualizarTipoDocumento = async (id: string, data: any) => {
    try {
      const response = await $fetch(`/api/secretaria/documentos/tipos/${id}`, {
        method: 'PUT',
        body: data
      })
      return response
    } catch (error: any) {
      console.error('Error al actualizar tipo de documento:', error)
      throw error
    }
  }
  
  /**
   * Eliminar un tipo de documento
   */
  const eliminarTipoDocumento = async (id: string) => {
    try {
      const response = await $fetch(`/api/secretaria/documentos/tipos/${id}`, {
        method: 'DELETE'
      })
      return response
    } catch (error: any) {
      console.error('Error al eliminar tipo de documento:', error)
      throw error
    }
  }
  
  return {
    // Tipos de flujo
    getTiposFlujo,
    getTipoFlujo,
    crearTipoFlujo,
    actualizarTipoFlujo,
    eliminarTipoFlujo,
    
    // Documentos
    getDocumentos,
    getDocumento,
    crearDocumento,
    aprobarDocumento,
    rechazarDocumento,
    firmarDocumento,
    observarDocumento,
    
    // Estadísticas
    getEstadisticas,
    
    // Tipos de documento
    getTiposDocumento,
    crearTipoDocumento,
    actualizarTipoDocumento,
    eliminarTipoDocumento
  }
}
