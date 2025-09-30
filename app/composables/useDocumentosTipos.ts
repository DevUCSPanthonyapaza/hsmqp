import { ref, computed } from 'vue'

export interface DocumentoTipo {
  id: string
  codigo: string
  nombre: string
  categoria: 'Recibido' | 'Emitido'
  estado: 'Activo' | 'Inactivo'
  created_at: string
  updated_at: string
}

export interface CrearDocumentoTipoRequest {
  codigo: string
  nombre: string
  categoria: 'Recibido' | 'Emitido'
  estado?: 'Activo' | 'Inactivo'
}

export interface ActualizarDocumentoTipoRequest {
  codigo?: string
  nombre?: string
  categoria?: 'Recibido' | 'Emitido'
  estado?: 'Activo' | 'Inactivo'
}

interface FiltrosDocumentoTipo {
  nombre?: string
  codigo?: string
  categoria?: 'Recibido' | 'Emitido'
  estado?: 'Activo' | 'Inactivo'
}

interface PaginacionDocumentoTipo {
  page: number
  limit: number
  total: number
}

export const useDocumentosTipos = () => {
  // Estado reactivo
  const documentosTipos = ref<DocumentoTipo[]>([])
  const documentoTipoActual = ref<DocumentoTipo | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  const paginacion = ref<PaginacionDocumentoTipo>({
    page: 1,
    limit: 20,
    total: 0
  })
  const filtros = ref<FiltrosDocumentoTipo>({})

  // Computed
  const totalPaginas = computed(() => 
    Math.ceil(paginacion.value.total / paginacion.value.limit)
  )

  const hayDocumentosTipos = computed(() => documentosTipos.value.length > 0)

  const tiposRecibidos = computed(() => 
    documentosTipos.value.filter(t => t.categoria === 'Recibido' && t.estado === 'Activo')
  )

  const tiposEmitidos = computed(() => 
    documentosTipos.value.filter(t => t.categoria === 'Emitido' && t.estado === 'Activo')
  )

  const tiposActivos = computed(() => 
    documentosTipos.value.filter(t => t.estado === 'Activo')
  )

  const tiposInactivos = computed(() => 
    documentosTipos.value.filter(t => t.estado === 'Inactivo')
  )

  // Métodos para API
  const obtenerDocumentosTipos = async (params?: {
    page?: number
    limit?: number
    filtros?: FiltrosDocumentoTipo
  }) => {
    loading.value = true
    error.value = null
    
    try {
      const queryParams = new URLSearchParams()
      
      if (params?.page) queryParams.append('page', params.page.toString())
      if (params?.limit) queryParams.append('limit', params.limit.toString())
      if (params?.filtros?.nombre) queryParams.append('nombre', params.filtros.nombre)
      if (params?.filtros?.codigo) queryParams.append('codigo', params.filtros.codigo)
      if (params?.filtros?.categoria) queryParams.append('categoria', params.filtros.categoria)
      if (params?.filtros?.estado) queryParams.append('estado', params.filtros.estado)

      const response = await $fetch<{
        data: DocumentoTipo[]
        pagination: PaginacionDocumentoTipo
      }>(`/api/documentos-tipos?${queryParams}`)

      documentosTipos.value = response.data
      paginacion.value = response.pagination
      
      if (params?.filtros) {
        filtros.value = params.filtros
      }
      
      return response
    } catch (err: any) {
      error.value = err.message || 'Error al obtener tipos de documentos'
      throw err
    } finally {
      loading.value = false
    }
  }

  const obtenerDocumentoTipoPorId = async (id: string) => {
    loading.value = true
    error.value = null
    
    try {
      const data = await $fetch<DocumentoTipo>(`/api/documentos-tipos/${id}`)
      documentoTipoActual.value = data
      return data
    } catch (err: any) {
      error.value = err.message || 'Error al obtener tipo de documento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const crearDocumentoTipo = async (datos: CrearDocumentoTipoRequest) => {
    loading.value = true
    error.value = null
    
    try {
      const data = await $fetch<DocumentoTipo>('/api/documentos-tipos', {
        method: 'POST',
        body: datos
      })
      
      // Agregar al inicio de la lista
      documentosTipos.value.unshift(data)
      paginacion.value.total++
      
      return data
    } catch (err: any) {
      error.value = err.message || 'Error al crear tipo de documento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarDocumentoTipo = async (id: string, datos: ActualizarDocumentoTipoRequest) => {
    loading.value = true
    error.value = null
    
    try {
      const data = await $fetch<DocumentoTipo>(`/api/documentos-tipos/${id}`, {
        method: 'PUT',
        body: datos
      })
      
      // Actualizar en la lista
      const index = documentosTipos.value.findIndex(t => t.id === id)
      if (index !== -1) {
        documentosTipos.value[index] = data
      }
      
      // Actualizar el actual si es el mismo
      if (documentoTipoActual.value?.id === id) {
        documentoTipoActual.value = data
      }
      
      return data
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar tipo de documento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarDocumentoTipo = async (id: string) => {
    loading.value = true
    error.value = null
    
    try {
      await $fetch(`/api/documentos-tipos/${id}`, {
        method: 'DELETE'
      })
      
      // Remover de la lista
      documentosTipos.value = documentosTipos.value.filter(t => t.id !== id)
      paginacion.value.total--
      
      // Limpiar el actual si es el mismo
      if (documentoTipoActual.value?.id === id) {
        documentoTipoActual.value = null
      }
      
      return true
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar tipo de documento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const cambiarEstado = async (id: string, estado: 'Activo' | 'Inactivo') => {
    return await actualizarDocumentoTipo(id, { estado })
  }

  // Métodos de utilidad
  const limpiarFiltros = () => {
    filtros.value = {}
  }

  const limpiarError = () => {
    error.value = null
  }

  const resetear = () => {
    documentosTipos.value = []
    documentoTipoActual.value = null
    loading.value = false
    error.value = null
    paginacion.value = {
      page: 1,
      limit: 20,
      total: 0
    }
    filtros.value = {}
  }

  // Validaciones
  const validarCodigo = (codigo: string, idExcluir?: string): boolean => {
    return !documentosTipos.value.some(t => 
      t.codigo.toLowerCase() === codigo.toLowerCase() && t.id !== idExcluir
    )
  }

  const validarNombre = (nombre: string, idExcluir?: string): boolean => {
    return !documentosTipos.value.some(t => 
      t.nombre.toLowerCase() === nombre.toLowerCase() && t.id !== idExcluir
    )
  }

  return {
    // Estado
    documentosTipos: readonly(documentosTipos),
    documentoTipoActual: readonly(documentoTipoActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    filtros: readonly(filtros),
    
    // Computed
    totalPaginas,
    hayDocumentosTipos,
    tiposRecibidos,
    tiposEmitidos,
    tiposActivos,
    tiposInactivos,
    
    // Métodos
    obtenerDocumentosTipos,
    obtenerDocumentoTipoPorId,
    crearDocumentoTipo,
    actualizarDocumentoTipo,
    eliminarDocumentoTipo,
    cambiarEstado,
    limpiarFiltros,
    limpiarError,
    resetear,
    validarCodigo,
    validarNombre
  }
}