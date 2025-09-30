import type { Ref } from 'vue'

// Interfaces
export interface DocumentoEmitido {
  id: string
  nro_documento?: string
  fecha_emision: string
  destinatario: string
  asunto?: string
  tipo_codigo: string
  tipo_nombre: string
  archivo_url?: string
  estado: 'Borrador' | 'Pendiente Firma' | 'Firmado' | 'Enviado' | 'Entregado'
  observaciones?: string
  created_at: string
  updated_at: string
}

export interface CrearDocumentoEmitidoRequest {
  nro_documento?: string
  fecha_emision: string
  destinatario: string
  asunto?: string
  tipo_codigo: string
  tipo_nombre: string
  archivo_url?: string
  estado?: 'Borrador' | 'Pendiente Firma' | 'Firmado' | 'Enviado' | 'Entregado'
  observaciones?: string
}

export interface ActualizarDocumentoEmitidoRequest {
  nro_documento?: string
  fecha_emision?: string
  destinatario?: string
  asunto?: string
  tipo_codigo?: string
  tipo_nombre?: string
  archivo_url?: string
  estado?: 'Borrador' | 'Pendiente Firma' | 'Firmado' | 'Enviado' | 'Entregado'
  observaciones?: string
}

export interface FiltrosDocumentoEmitido {
  nro_documento?: string
  destinatario?: string
  asunto?: string
  tipo_codigo?: string
  estado?: 'Borrador' | 'Pendiente Firma' | 'Firmado' | 'Enviado' | 'Entregado'
  fecha_desde?: string
  fecha_hasta?: string
}

export interface PaginacionDocumentoEmitido {
  page: number
  limit: number
  total: number
}

export interface RespuestaDocumentosEmitidos {
  data: DocumentoEmitido[]
  pagination: PaginacionDocumentoEmitido
}

export interface ParametrosConsultaDocumentosEmitidos {
  page?: number
  limit?: number
  filtros?: FiltrosDocumentoEmitido
}

// Composable
export const useDocumentosEmitidos = () => {
  // Estado reactivo
  const documentosEmitidos: Ref<DocumentoEmitido[]> = ref([])
  const documentoEmitidoActual: Ref<DocumentoEmitido | null> = ref(null)
  const loading: Ref<boolean> = ref(false)
  const error: Ref<string | null> = ref(null)
  const paginacion: Ref<PaginacionDocumentoEmitido> = ref({
    page: 1,
    limit: 10,
    total: 0
  })

  // Computed properties
  const totalPaginas = computed(() => Math.ceil(paginacion.value.total / paginacion.value.limit))
  const hayDocumentosEmitidos = computed(() => documentosEmitidos.value.length > 0)
  
  // Filtros por estado
  const documentosBorrador = computed(() => 
    documentosEmitidos.value.filter(doc => doc.estado === 'Borrador')
  )
  const documentosPendienteFirma = computed(() => 
    documentosEmitidos.value.filter(doc => doc.estado === 'Pendiente Firma')
  )
  const documentosFirmados = computed(() => 
    documentosEmitidos.value.filter(doc => doc.estado === 'Firmado')
  )
  const documentosEnviados = computed(() => 
    documentosEmitidos.value.filter(doc => doc.estado === 'Enviado')
  )
  const documentosEntregados = computed(() => 
    documentosEmitidos.value.filter(doc => doc.estado === 'Entregado')
  )

  // Métodos para API
  const obtenerDocumentosEmitidos = async (params: ParametrosConsultaDocumentosEmitidos = {}) => {
    loading.value = true
    error.value = null
    
    try {
      const queryParams = new URLSearchParams()
      
      // Paginación
      if (params.page) queryParams.append('page', params.page.toString())
      if (params.limit) queryParams.append('limit', params.limit.toString())
      
      // Filtros
      if (params.filtros) {
        Object.entries(params.filtros).forEach(([key, value]) => {
          if (value !== undefined && value !== null && value !== '') {
            queryParams.append(key, value.toString())
          }
        })
      }
      
      const response = await $fetch<RespuestaDocumentosEmitidos>(
        `/api/documentos-emitidos?${queryParams.toString()}`
      )
      
      documentosEmitidos.value = response.data
      paginacion.value = response.pagination
      
      return response
    } catch (err: any) {
      error.value = err.data?.message || 'Error al obtener documentos emitidos'
      throw err
    } finally {
      loading.value = false
    }
  }

  const obtenerDocumentoEmitidoPorId = async (id: string) => {
    loading.value = true
    error.value = null
    
    try {
      const documento = await $fetch<DocumentoEmitido>(`/api/documentos-emitidos/${id}`)
      documentoEmitidoActual.value = documento
      return documento
    } catch (err: any) {
      error.value = err.data?.message || 'Error al obtener documento emitido'
      throw err
    } finally {
      loading.value = false
    }
  }

  const crearDocumentoEmitido = async (datos: CrearDocumentoEmitidoRequest) => {
    loading.value = true
    error.value = null
    
    try {
      const nuevoDocumento = await $fetch<DocumentoEmitido>('/api/documentos-emitidos', {
        method: 'POST',
        body: datos
      })
      
      documentosEmitidos.value.unshift(nuevoDocumento)
      paginacion.value.total += 1
      
      return nuevoDocumento
    } catch (err: any) {
      error.value = err.data?.message || 'Error al crear documento emitido'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarDocumentoEmitido = async (id: string, datos: ActualizarDocumentoEmitidoRequest) => {
    loading.value = true
    error.value = null
    
    try {
      const documentoActualizado = await $fetch<DocumentoEmitido>(`/api/documentos-emitidos/${id}`, {
        method: 'PUT',
        body: datos
      })
      
      const index = documentosEmitidos.value.findIndex(doc => doc.id === id)
      if (index !== -1) {
        documentosEmitidos.value[index] = documentoActualizado
      }
      
      if (documentoEmitidoActual.value?.id === id) {
        documentoEmitidoActual.value = documentoActualizado
      }
      
      return documentoActualizado
    } catch (err: any) {
      error.value = err.data?.message || 'Error al actualizar documento emitido'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarDocumentoEmitido = async (id: string) => {
    loading.value = true
    error.value = null
    
    try {
      await $fetch(`/api/documentos-emitidos/${id}`, {
        method: 'DELETE'
      })
      
      documentosEmitidos.value = documentosEmitidos.value.filter(doc => doc.id !== id)
      paginacion.value.total -= 1
      
      if (documentoEmitidoActual.value?.id === id) {
        documentoEmitidoActual.value = null
      }
      
      return true
    } catch (err: any) {
      error.value = err.data?.message || 'Error al eliminar documento emitido'
      throw err
    } finally {
      loading.value = false
    }
  }

  // Métodos de utilidad
  const limpiarError = () => {
    error.value = null
  }

  const limpiarDocumentoActual = () => {
    documentoEmitidoActual.value = null
  }

  const buscarDocumentos = async (termino: string) => {
    return obtenerDocumentosEmitidos({
      page: 1,
      filtros: {
        nro_documento: termino,
        destinatario: termino,
        asunto: termino
      }
    })
  }

  const filtrarPorEstado = async (estado: DocumentoEmitido['estado']) => {
    return obtenerDocumentosEmitidos({
      page: 1,
      filtros: { estado }
    })
  }

  const filtrarPorFechas = async (fechaDesde: string, fechaHasta: string) => {
    return obtenerDocumentosEmitidos({
      page: 1,
      filtros: {
        fecha_desde: fechaDesde,
        fecha_hasta: fechaHasta
      }
    })
  }

  const cambiarEstadoDocumento = async (id: string, nuevoEstado: DocumentoEmitido['estado']) => {
    return actualizarDocumentoEmitido(id, { estado: nuevoEstado })
  }

  // Flujo de estados para documentos emitidos
  const avanzarEstado = async (id: string) => {
    const documento = documentosEmitidos.value.find(doc => doc.id === id)
    if (!documento) return
    
    const flujoEstados: Record<DocumentoEmitido['estado'], DocumentoEmitido['estado'] | null> = {
      'Borrador': 'Pendiente Firma',
      'Pendiente Firma': 'Firmado',
      'Firmado': 'Enviado',
      'Enviado': 'Entregado',
      'Entregado': null
    }
    
    const siguienteEstado = flujoEstados[documento.estado]
    if (siguienteEstado) {
      return cambiarEstadoDocumento(id, siguienteEstado)
    }
  }

  const retrocederEstado = async (id: string) => {
    const documento = documentosEmitidos.value.find(doc => doc.id === id)
    if (!documento) return
    
    const flujoEstadosReverso: Record<DocumentoEmitido['estado'], DocumentoEmitido['estado'] | null> = {
      'Entregado': 'Enviado',
      'Enviado': 'Firmado',
      'Firmado': 'Pendiente Firma',
      'Pendiente Firma': 'Borrador',
      'Borrador': null
    }
    
    const estadoAnterior = flujoEstadosReverso[documento.estado]
    if (estadoAnterior) {
      return cambiarEstadoDocumento(id, estadoAnterior)
    }
  }

  // Estadísticas
  const estadisticas = computed(() => ({
    total: documentosEmitidos.value.length,
    borradores: documentosBorrador.value.length,
    pendientesFirma: documentosPendienteFirma.value.length,
    firmados: documentosFirmados.value.length,
    enviados: documentosEnviados.value.length,
    entregados: documentosEntregados.value.length
  }))

  return {
    // Estado
    documentosEmitidos: readonly(documentosEmitidos),
    documentoEmitidoActual: readonly(documentoEmitidoActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    
    // Computed
    totalPaginas,
    hayDocumentosEmitidos,
    documentosBorrador,
    documentosPendienteFirma,
    documentosFirmados,
    documentosEnviados,
    documentosEntregados,
    estadisticas,
    
    // Métodos API
    obtenerDocumentosEmitidos,
    obtenerDocumentoEmitidoPorId,
    crearDocumentoEmitido,
    actualizarDocumentoEmitido,
    eliminarDocumentoEmitido,
    
    // Métodos utilidad
    limpiarError,
    limpiarDocumentoActual,
    buscarDocumentos,
    filtrarPorEstado,
    filtrarPorFechas,
    cambiarEstadoDocumento,
    avanzarEstado,
    retrocederEstado
  }
}