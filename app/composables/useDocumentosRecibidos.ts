import type { Ref } from 'vue'

// Interfaces
export interface DocumentoRecibido {
  id: string
  nro_documento?: string
  fecha_recepcion: string
  remitente: string
  asunto?: string
  tipo_codigo: string
  tipo_nombre: string
  archivo_url?: string
  estado: 'Pendiente' | 'En Revisión' | 'Derivado' | 'Atendido' | 'Archivado'
  observaciones?: string
  created_at: string
  updated_at: string
}

export interface CrearDocumentoRecibidoRequest {
  nro_documento?: string
  fecha_recepcion: string
  remitente: string
  asunto?: string
  tipo_codigo: string
  tipo_nombre: string
  archivo_url?: string
  estado?: 'Pendiente' | 'En Revisión' | 'Derivado' | 'Atendido' | 'Archivado'
  observaciones?: string
}

export interface ActualizarDocumentoRecibidoRequest {
  nro_documento?: string
  fecha_recepcion?: string
  remitente?: string
  asunto?: string
  tipo_codigo?: string
  tipo_nombre?: string
  archivo_url?: string
  estado?: 'Pendiente' | 'En Revisión' | 'Derivado' | 'Atendido' | 'Archivado'
  observaciones?: string
}

export interface FiltrosDocumentoRecibido {
  nro_documento?: string
  remitente?: string
  asunto?: string
  tipo_codigo?: string
  estado?: 'Pendiente' | 'En Revisión' | 'Derivado' | 'Atendido' | 'Archivado'
  fecha_desde?: string
  fecha_hasta?: string
}

export interface PaginacionDocumentoRecibido {
  page: number
  limit: number
  total: number
}

export interface RespuestaDocumentosRecibidos {
  data: DocumentoRecibido[]
  pagination: PaginacionDocumentoRecibido
}

export interface ParametrosConsultaDocumentosRecibidos {
  page?: number
  limit?: number
  filtros?: FiltrosDocumentoRecibido
}

// Composable
export const useDocumentosRecibidos = () => {
  // Estado reactivo
  const documentosRecibidos: Ref<DocumentoRecibido[]> = ref([])
  const documentoRecibidoActual: Ref<DocumentoRecibido | null> = ref(null)
  const loading: Ref<boolean> = ref(false)
  const error: Ref<string | null> = ref(null)
  const paginacion: Ref<PaginacionDocumentoRecibido> = ref({
    page: 1,
    limit: 10,
    total: 0
  })

  // Computed properties
  const totalPaginas = computed(() => Math.ceil(paginacion.value.total / paginacion.value.limit))
  const hayDocumentosRecibidos = computed(() => documentosRecibidos.value.length > 0)
  
  // Filtros por estado
  const documentosPendientes = computed(() => 
    documentosRecibidos.value.filter(doc => doc.estado === 'Pendiente')
  )
  const documentosEnRevision = computed(() => 
    documentosRecibidos.value.filter(doc => doc.estado === 'En Revisión')
  )
  const documentosDerivados = computed(() => 
    documentosRecibidos.value.filter(doc => doc.estado === 'Derivado')
  )
  const documentosAtendidos = computed(() => 
    documentosRecibidos.value.filter(doc => doc.estado === 'Atendido')
  )
  const documentosArchivados = computed(() => 
    documentosRecibidos.value.filter(doc => doc.estado === 'Archivado')
  )

  // Métodos para API
  const obtenerDocumentosRecibidos = async (params: ParametrosConsultaDocumentosRecibidos = {}) => {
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
      
      const response = await $fetch<RespuestaDocumentosRecibidos>(
        `/api/documentos-recibidos?${queryParams.toString()}`
      )
      
      documentosRecibidos.value = response.data
      paginacion.value = response.pagination
      
      return response
    } catch (err: any) {
      error.value = err.data?.message || 'Error al obtener documentos recibidos'
      throw err
    } finally {
      loading.value = false
    }
  }

  const obtenerDocumentoRecibidoPorId = async (id: string) => {
    loading.value = true
    error.value = null
    
    try {
      const documento = await $fetch<DocumentoRecibido>(`/api/documentos-recibidos/${id}`)
      documentoRecibidoActual.value = documento
      return documento
    } catch (err: any) {
      error.value = err.data?.message || 'Error al obtener documento recibido'
      throw err
    } finally {
      loading.value = false
    }
  }

  const crearDocumentoRecibido = async (datos: CrearDocumentoRecibidoRequest) => {
    loading.value = true
    error.value = null
    
    try {
      const nuevoDocumento = await $fetch<DocumentoRecibido>('/api/documentos-recibidos', {
        method: 'POST',
        body: datos
      })
      
      documentosRecibidos.value.unshift(nuevoDocumento)
      paginacion.value.total += 1
      
      return nuevoDocumento
    } catch (err: any) {
      error.value = err.data?.message || 'Error al crear documento recibido'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarDocumentoRecibido = async (id: string, datos: ActualizarDocumentoRecibidoRequest) => {
    loading.value = true
    error.value = null
    
    try {
      const documentoActualizado = await $fetch<DocumentoRecibido>(`/api/documentos-recibidos/${id}`, {
        method: 'PUT',
        body: datos
      })
      
      const index = documentosRecibidos.value.findIndex(doc => doc.id === id)
      if (index !== -1) {
        documentosRecibidos.value[index] = documentoActualizado
      }
      
      if (documentoRecibidoActual.value?.id === id) {
        documentoRecibidoActual.value = documentoActualizado
      }
      
      return documentoActualizado
    } catch (err: any) {
      error.value = err.data?.message || 'Error al actualizar documento recibido'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarDocumentoRecibido = async (id: string) => {
    loading.value = true
    error.value = null
    
    try {
      await $fetch(`/api/documentos-recibidos/${id}`, {
        method: 'DELETE'
      })
      
      documentosRecibidos.value = documentosRecibidos.value.filter(doc => doc.id !== id)
      paginacion.value.total -= 1
      
      if (documentoRecibidoActual.value?.id === id) {
        documentoRecibidoActual.value = null
      }
      
      return true
    } catch (err: any) {
      error.value = err.data?.message || 'Error al eliminar documento recibido'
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
    documentoRecibidoActual.value = null
  }

  const buscarDocumentos = async (termino: string) => {
    return obtenerDocumentosRecibidos({
      page: 1,
      filtros: {
        nro_documento: termino,
        remitente: termino,
        asunto: termino
      }
    })
  }

  const filtrarPorEstado = async (estado: DocumentoRecibido['estado']) => {
    return obtenerDocumentosRecibidos({
      page: 1,
      filtros: { estado }
    })
  }

  const filtrarPorFechas = async (fechaDesde: string, fechaHasta: string) => {
    return obtenerDocumentosRecibidos({
      page: 1,
      filtros: {
        fecha_desde: fechaDesde,
        fecha_hasta: fechaHasta
      }
    })
  }

  const cambiarEstadoDocumento = async (id: string, nuevoEstado: DocumentoRecibido['estado']) => {
    return actualizarDocumentoRecibido(id, { estado: nuevoEstado })
  }

  // Estadísticas
  const estadisticas = computed(() => ({
    total: documentosRecibidos.value.length,
    pendientes: documentosPendientes.value.length,
    enRevision: documentosEnRevision.value.length,
    derivados: documentosDerivados.value.length,
    atendidos: documentosAtendidos.value.length,
    archivados: documentosArchivados.value.length
  }))

  return {
    // Estado
    documentosRecibidos: readonly(documentosRecibidos),
    documentoRecibidoActual: readonly(documentoRecibidoActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    
    // Computed
    totalPaginas,
    hayDocumentosRecibidos,
    documentosPendientes,
    documentosEnRevision,
    documentosDerivados,
    documentosAtendidos,
    documentosArchivados,
    estadisticas,
    
    // Métodos API
    obtenerDocumentosRecibidos,
    obtenerDocumentoRecibidoPorId,
    crearDocumentoRecibido,
    actualizarDocumentoRecibido,
    eliminarDocumentoRecibido,
    
    // Métodos utilidad
    limpiarError,
    limpiarDocumentoActual,
    buscarDocumentos,
    filtrarPorEstado,
    filtrarPorFechas,
    cambiarEstadoDocumento
  }
}