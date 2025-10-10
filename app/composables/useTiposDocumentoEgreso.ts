import { ref, computed, readonly } from 'vue'

export interface TipoDocumentoEgresoItem {
  id: string
  codigo_egreso: string
  nombre_tipo: string
  estado: number | boolean
  created_at?: string
  updated_at?: string
}

interface FiltrosTiposDocumentoEgreso {
  search?: string
  estado?: number | ''
}

interface PaginacionTiposDocumentoEgreso {
  page: number
  limit: number
  total: number
}

export const useTiposDocumentoEgreso = () => {
  const tiposDocumento = ref<TipoDocumentoEgresoItem[]>([])
  const tipoActual = ref<TipoDocumentoEgresoItem | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  const filtros = ref<FiltrosTiposDocumentoEgreso>({})
  const paginacion = ref<PaginacionTiposDocumentoEgreso>({ page: 1, limit: 20, total: 0 })

  const totalPaginas = computed(() => Math.ceil(paginacion.value.total / paginacion.value.limit))
  const hayTipos = computed(() => tiposDocumento.value.length > 0)
  const tiposActivos = computed(() => tiposDocumento.value.filter(t => Number(t.estado) === 1))
  const tiposInactivos = computed(() => tiposDocumento.value.filter(t => Number(t.estado) === 0))

  const obtenerTiposDocumento = async (nuevosFiltros?: FiltrosTiposDocumentoEgreso, nuevaPaginacion?: Partial<PaginacionTiposDocumentoEgreso>) => {
    loading.value = true
    error.value = null

    try {
      if (nuevosFiltros) filtros.value = { ...filtros.value, ...nuevosFiltros }
      if (nuevaPaginacion) paginacion.value = { ...paginacion.value, ...nuevaPaginacion }

      const query: Record<string, any> = {
        page: paginacion.value.page,
        limit: paginacion.value.limit
      }

      Object.entries(filtros.value).forEach(([key, value]) => {
        if (value !== undefined && value !== null && value !== '') query[key] = value
      })

      const response = await $fetch('/api/tipos-documento-egreso', { query }) as any
      if (response.success) {
        tiposDocumento.value = response.data || []
        paginacion.value.total = response.total || 0
      } else {
        throw new Error(response.message || 'Error al obtener tipos de documento de egreso')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener tipos de documento de egreso'
      tiposDocumento.value = []
      paginacion.value.total = 0
    } finally {
      loading.value = false
    }
  }

  const obtenerTipoPorId = async (id: string) => {
    loading.value = true
    error.value = null
    try {
      const response = await $fetch(`/api/tipos-documento-egreso/${id}`)
      tipoActual.value = response as any
      return tipoActual.value
    } catch (err: any) {
      error.value = err.message || 'Error al obtener tipo de documento de egreso'
      return null
    } finally {
      loading.value = false
    }
  }

  const crearTipoDocumento = async (data: { codigo_egreso: string, nombre_tipo: string, estado?: number | boolean }) => {
    loading.value = true
    error.value = null
    try {
      const response = await $fetch('/api/tipos-documento-egreso', { method: 'POST', body: data }) as any
      if (response.success) {
        await obtenerTiposDocumento()
        return response.data
      }
      throw new Error(response.message || 'Error al crear tipo de documento de egreso')
    } catch (err: any) {
      error.value = err.message || 'Error al crear tipo de documento de egreso'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarTipoDocumento = async (id: string, data: { codigo_egreso?: string, nombre_tipo?: string, estado?: number | boolean }) => {
    loading.value = true
    error.value = null
    try {
      const response = await $fetch(`/api/tipos-documento-egreso/${id}`, { method: 'PUT', body: data }) as any
      if (response.success) {
        await obtenerTiposDocumento()
        return true
      }
      throw new Error(response.message || 'Error al actualizar tipo de documento de egreso')
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar tipo de documento de egreso'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarTipoDocumento = async (id: string) => {
    loading.value = true
    error.value = null
    try {
      const response = await $fetch(`/api/tipos-documento-egreso/${id}`, { method: 'DELETE' }) as any
      if (response.success) {
        await obtenerTiposDocumento()
        return true
      }
      throw new Error(response.message || 'Error al eliminar tipo de documento de egreso')
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar tipo de documento de egreso'
      throw err
    } finally {
      loading.value = false
    }
  }

  const irAPagina = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginas.value) {
      await obtenerTiposDocumento({}, { page: pagina })
    }
  }

  const aplicarFiltros = (f: FiltrosTiposDocumentoEgreso) => {
    filtros.value = f
    obtenerTiposDocumento()
  }

  const limpiarFiltros = () => {
    filtros.value = {}
    obtenerTiposDocumento()
  }

  const resetear = () => {
    tiposDocumento.value = []
    tipoActual.value = null
    error.value = null
    filtros.value = {}
    paginacion.value = { page: 1, limit: 20, total: 0 }
  }

  return {
    // Estado
    tiposDocumento: readonly(tiposDocumento),
    tipoActual: readonly(tipoActual),
    loading: readonly(loading),
    error: readonly(error),
    filtros: readonly(filtros),
    paginacion: readonly(paginacion),

    // Computed
    totalPaginas,
    hayTipos,
    tiposActivos,
    tiposInactivos,

    // Métodos
    obtenerTiposDocumento,
    obtenerTipoPorId,
    crearTipoDocumento,
    actualizarTipoDocumento,
    eliminarTipoDocumento,
    irAPagina,
    aplicarFiltros,
    limpiarFiltros,
    resetear
  }
}