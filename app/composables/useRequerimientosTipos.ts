import { ref, computed } from 'vue'

export interface RequerimientoTipo {
  id: string
  codigo: string
  nombre: string
  estado: 'Activo' | 'Inactivo'
  created_at: string
  updated_at: string
}

export interface CrearRequerimientoTipoRequest {
  codigo: string
  nombre: string
  estado?: 'Activo' | 'Inactivo'
}

export interface ActualizarRequerimientoTipoRequest {
  codigo?: string
  nombre?: string
  estado?: 'Activo' | 'Inactivo'
}

interface FiltrosRequerimientoTipo {
  nombre?: string
  codigo?: string
  estado?: 'Activo' | 'Inactivo'
}

interface PaginacionRequerimientoTipo {
  page: number
  limit: number
  total: number
}

export const useRequerimientosTipos = () => {
  // Estado reactivo
  const requerimientosTipos = ref<RequerimientoTipo[]>([])
  const requerimientoTipoActual = ref<RequerimientoTipo | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  const paginacion = ref<PaginacionRequerimientoTipo>({
    page: 1,
    limit: 20,
    total: 0
  })
  const filtros = ref<FiltrosRequerimientoTipo>({})

  // Computed
  const totalPaginas = computed(() => 
    Math.ceil(paginacion.value.total / paginacion.value.limit)
  )

  const hayRequerimientosTipos = computed(() => requerimientosTipos.value.length > 0)

  const tiposActivos = computed(() => 
    requerimientosTipos.value.filter(t => t.estado === 'Activo')
  )

  const tiposInactivos = computed(() => 
    requerimientosTipos.value.filter(t => t.estado === 'Inactivo')
  )

  // Métodos para API
  const obtenerRequerimientosTipos = async (params?: {
    page?: number
    limit?: number
    filtros?: FiltrosRequerimientoTipo
  }) => {
    loading.value = true
    error.value = null
    
    try {
      const queryParams = new URLSearchParams()
      
      if (params?.page) queryParams.append('page', params.page.toString())
      if (params?.limit) queryParams.append('limit', params.limit.toString())
      if (params?.filtros?.nombre) queryParams.append('nombre', params.filtros.nombre)
      if (params?.filtros?.codigo) queryParams.append('codigo', params.filtros.codigo)
      if (params?.filtros?.estado) queryParams.append('estado', params.filtros.estado)

      const response = await $fetch<{
        data: RequerimientoTipo[]
        pagination: PaginacionRequerimientoTipo
      }>(`/api/requerimientos-tipos?${queryParams}`)

      requerimientosTipos.value = response.data
      paginacion.value = response.pagination
      
      if (params?.filtros) {
        filtros.value = params.filtros
      }
      
      return response
    } catch (err: any) {
      error.value = err.message || 'Error al obtener tipos de requerimientos'
      throw err
    } finally {
      loading.value = false
    }
  }

  const obtenerRequerimientoTipoPorId = async (id: string) => {
    loading.value = true
    error.value = null
    
    try {
      const data = await $fetch<RequerimientoTipo>(`/api/requerimientos-tipos/${id}`)
      requerimientoTipoActual.value = data
      return data
    } catch (err: any) {
      error.value = err.message || 'Error al obtener tipo de requerimiento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const crearRequerimientoTipo = async (datos: CrearRequerimientoTipoRequest) => {
    loading.value = true
    error.value = null
    
    try {
      const data = await $fetch<RequerimientoTipo>('/api/requerimientos-tipos', {
        method: 'POST',
        body: datos
      })
      
      // Agregar al inicio de la lista
      requerimientosTipos.value.unshift(data)
      paginacion.value.total++
      
      return data
    } catch (err: any) {
      error.value = err.message || 'Error al crear tipo de requerimiento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarRequerimientoTipo = async (id: string, datos: ActualizarRequerimientoTipoRequest) => {
    loading.value = true
    error.value = null
    
    try {
      const data = await $fetch<RequerimientoTipo>(`/api/requerimientos-tipos/${id}`, {
        method: 'PUT',
        body: datos
      })
      
      // Actualizar en la lista
      const index = requerimientosTipos.value.findIndex(t => t.id === id)
      if (index !== -1) {
        requerimientosTipos.value[index] = data
      }
      
      // Actualizar el actual si es el mismo
      if (requerimientoTipoActual.value?.id === id) {
        requerimientoTipoActual.value = data
      }
      
      return data
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar tipo de requerimiento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarRequerimientoTipo = async (id: string) => {
    loading.value = true
    error.value = null
    
    try {
      await $fetch(`/api/requerimientos-tipos/${id}`, {
        method: 'DELETE'
      })
      
      // Remover de la lista
      requerimientosTipos.value = requerimientosTipos.value.filter(t => t.id !== id)
      paginacion.value.total--
      
      // Limpiar el actual si es el mismo
      if (requerimientoTipoActual.value?.id === id) {
        requerimientoTipoActual.value = null
      }
      
      return true
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar tipo de requerimiento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const cambiarEstado = async (id: string, estado: 'Activo' | 'Inactivo') => {
    return await actualizarRequerimientoTipo(id, { estado })
  }

  // Métodos de utilidad
  const limpiarFiltros = () => {
    filtros.value = {}
  }

  const limpiarError = () => {
    error.value = null
  }

  const resetear = () => {
    requerimientosTipos.value = []
    requerimientoTipoActual.value = null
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
    return !requerimientosTipos.value.some(t => 
      t.codigo.toLowerCase() === codigo.toLowerCase() && t.id !== idExcluir
    )
  }

  const validarNombre = (nombre: string, idExcluir?: string): boolean => {
    return !requerimientosTipos.value.some(t => 
      t.nombre.toLowerCase() === nombre.toLowerCase() && t.id !== idExcluir
    )
  }

  return {
    // Estado
    requerimientosTipos: readonly(requerimientosTipos),
    requerimientoTipoActual: readonly(requerimientoTipoActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    filtros: readonly(filtros),
    
    // Computed
    totalPaginas,
    hayRequerimientosTipos,
    tiposActivos,
    tiposInactivos,
    
    // Métodos
    obtenerRequerimientosTipos,
    obtenerRequerimientoTipoPorId,
    crearRequerimientoTipo,
    actualizarRequerimientoTipo,
    eliminarRequerimientoTipo,
    cambiarEstado,
    limpiarFiltros,
    limpiarError,
    resetear,
    validarCodigo,
    validarNombre
  }
}