import type { Ref } from 'vue'

// Interfaces
export interface Requerimiento {
  id: string
  solicitante: string
  tipo_codigo: string
  tipo_nombre: string
  descripcion: string
  fecha_solicitud: string
  estado: 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado'
  observaciones?: string
  created_at: string
  updated_at: string
}

export interface CrearRequerimientoRequest {
  solicitante: string
  tipo_codigo: string
  tipo_nombre: string
  descripcion: string
  fecha_solicitud: string
  estado?: 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado'
  observaciones?: string
}

export interface ActualizarRequerimientoRequest {
  solicitante?: string
  tipo_codigo?: string
  tipo_nombre?: string
  descripcion?: string
  fecha_solicitud?: string
  estado?: 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado'
  observaciones?: string
}

export interface FiltrosRequerimiento {
  solicitante?: string
  tipo_codigo?: string
  descripcion?: string
  estado?: 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado'
  fecha_desde?: string
  fecha_hasta?: string
}

export interface PaginacionRequerimiento {
  page: number
  limit: number
  total: number
}

export interface RespuestaRequerimientos {
  data: Requerimiento[]
  pagination: PaginacionRequerimiento
}

export interface ParametrosConsultaRequerimientos {
  page?: number
  limit?: number
  filtros?: FiltrosRequerimiento
}

// Composable
export const useRequerimientos = () => {
  // Estado reactivo
  const requerimientos: Ref<Requerimiento[]> = ref([])
  const requerimientoActual: Ref<Requerimiento | null> = ref(null)
  const loading: Ref<boolean> = ref(false)
  const error: Ref<string | null> = ref(null)
  const paginacion: Ref<PaginacionRequerimiento> = ref({
    page: 1,
    limit: 10,
    total: 0
  })

  // Computed properties
  const totalPaginas = computed(() => Math.ceil(paginacion.value.total / paginacion.value.limit))
  const hayRequerimientos = computed(() => requerimientos.value.length > 0)
  
  // Filtros por estado
  const requerimientosPendientes = computed(() => 
    requerimientos.value.filter(req => req.estado === 'Pendiente')
  )
  const requerimientosEnProceso = computed(() => 
    requerimientos.value.filter(req => req.estado === 'En Proceso')
  )
  const requerimientosAprobados = computed(() => 
    requerimientos.value.filter(req => req.estado === 'Aprobado')
  )
  const requerimientosRechazados = computed(() => 
    requerimientos.value.filter(req => req.estado === 'Rechazado')
  )

  // Métodos API
  const obtenerRequerimientos = async (params: ParametrosConsultaRequerimientos = {}) => {
    try {
      loading.value = true
      error.value = null

      const queryParams = new URLSearchParams()
      
      if (params.page) queryParams.append('page', params.page.toString())
      if (params.limit) queryParams.append('limit', params.limit.toString())
      
      if (params.filtros) {
        Object.entries(params.filtros).forEach(([key, value]) => {
          if (value) queryParams.append(key, value.toString())
        })
      }

      const response = await $fetch<RespuestaRequerimientos>(`/api/requerimientos?${queryParams}`)
      
      requerimientos.value = response.data
      paginacion.value = response.pagination

      return response
    } catch (err: any) {
      error.value = err.data?.message || 'Error al obtener requerimientos'
      throw err
    } finally {
      loading.value = false
    }
  }

  const obtenerRequerimientoPorId = async (id: string) => {
    try {
      loading.value = true
      error.value = null

      const response = await $fetch<{ data: Requerimiento }>(`/api/requerimientos/${id}`)
      requerimientoActual.value = response.data

      return response.data
    } catch (err: any) {
      error.value = err.data?.message || 'Error al obtener requerimiento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const crearRequerimiento = async (data: CrearRequerimientoRequest) => {
    try {
      loading.value = true
      error.value = null

      const response = await $fetch<{ data: Requerimiento }>('/api/requerimientos', {
        method: 'POST',
        body: data
      })

      // Actualizar la lista local
      requerimientos.value.unshift(response.data)
      
      return response.data
    } catch (err: any) {
      error.value = err.data?.message || 'Error al crear requerimiento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarRequerimiento = async (id: string, data: ActualizarRequerimientoRequest) => {
    try {
      loading.value = true
      error.value = null

      const response = await $fetch<{ data: Requerimiento }>(`/api/requerimientos/${id}`, {
        method: 'PUT',
        body: data
      })

      // Actualizar en la lista local
      const index = requerimientos.value.findIndex(req => req.id === id)
      if (index !== -1) {
        requerimientos.value[index] = response.data
      }

      // Actualizar el requerimiento actual si es el mismo
      if (requerimientoActual.value?.id === id) {
        requerimientoActual.value = response.data
      }

      return response.data
    } catch (err: any) {
      error.value = err.data?.message || 'Error al actualizar requerimiento'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarRequerimiento = async (id: string) => {
    try {
      loading.value = true
      error.value = null

      await $fetch(`/api/requerimientos/${id}`, {
        method: 'DELETE'
      })

      // Remover de la lista local
      requerimientos.value = requerimientos.value.filter(req => req.id !== id)

      // Limpiar el requerimiento actual si es el mismo
      if (requerimientoActual.value?.id === id) {
        requerimientoActual.value = null
      }

      return true
    } catch (err: any) {
      error.value = err.data?.message || 'Error al eliminar requerimiento'
      throw err
    } finally {
      loading.value = false
    }
  }

  // Métodos de utilidad
  const limpiarError = () => {
    error.value = null
  }

  const limpiarRequerimientoActual = () => {
    requerimientoActual.value = null
  }

  const buscarRequerimientos = async (termino: string) => {
    return obtenerRequerimientos({
      page: 1,
      filtros: {
        solicitante: termino,
        descripcion: termino
      }
    })
  }

  const filtrarPorEstado = async (estado: 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado') => {
    return obtenerRequerimientos({
      page: 1,
      filtros: { estado }
    })
  }

  const filtrarPorFechas = async (fechaDesde: string, fechaHasta: string) => {
    return obtenerRequerimientos({
      page: 1,
      filtros: {
        fecha_desde: fechaDesde,
        fecha_hasta: fechaHasta
      }
    })
  }

  const cambiarEstadoRequerimiento = async (id: string, nuevoEstado: 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado') => {
    return actualizarRequerimiento(id, { estado: nuevoEstado })
  }

  // Estadísticas
  const estadisticas = computed(() => ({
    total: requerimientos.value.length,
    pendientes: requerimientosPendientes.value.length,
    enProceso: requerimientosEnProceso.value.length,
    aprobados: requerimientosAprobados.value.length,
    rechazados: requerimientosRechazados.value.length
  }))

  return {
    // Estado
    requerimientos: readonly(requerimientos),
    requerimientoActual: readonly(requerimientoActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    
    // Computed
    totalPaginas,
    hayRequerimientos,
    requerimientosPendientes,
    requerimientosEnProceso,
    requerimientosAprobados,
    requerimientosRechazados,
    estadisticas,
    
    // Métodos API
    obtenerRequerimientos,
    obtenerRequerimientoPorId,
    crearRequerimiento,
    actualizarRequerimiento,
    eliminarRequerimiento,
    
    // Métodos utilidad
    limpiarError,
    limpiarRequerimientoActual,
    buscarRequerimientos,
    filtrarPorEstado,
    filtrarPorFechas,
    cambiarEstadoRequerimiento
  }
}