// composables/useTiposDocumentoIngreso.ts
import { ref, computed } from 'vue'

interface TipoDocumentoIngreso {
  id: string
  codigo: string
  nombre: string
  descripcion?: string
  activo: number
  created_at?: string
  updated_at?: string
}

interface Paginacion {
  page: number
  limit: number
  total: number
}

export const useTiposDocumentoIngreso = () => {
  const tiposDocumento = ref<TipoDocumentoIngreso[]>([])
  const loading = ref(false)
  const error = ref<string | null>(null)
  
  const paginacion = ref<Paginacion>({
    page: 1,
    limit: 10,
    total: 0
  })

  const filtros = ref<Record<string, any>>({})

  const totalPaginas = computed(() => {
    return Math.ceil(paginacion.value.total / paginacion.value.limit)
  })

  const hayTipos = computed(() => {
    return tiposDocumento.value.length > 0
  })

  const obtenerTiposDocumento = async () => {
    loading.value = true
    error.value = null
    try {
      const params = new URLSearchParams({
        page: String(paginacion.value.page),
        limit: String(paginacion.value.limit),
        ...filtros.value
      })

      const res = await $fetch<any>(`/api/tipos-documento-ingreso?${params}`)
      
      if (res?.success) {
        tiposDocumento.value = res.data || []
        paginacion.value.total = res.total || 0
      } else {
        throw new Error(res?.message || 'Error al obtener tipos de documento')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al cargar tipos de documento'
      console.error('Error en obtenerTiposDocumento:', err)
    } finally {
      loading.value = false
    }
  }

  const crearTipoDocumento = async (data: Partial<TipoDocumentoIngreso>) => {
    loading.value = true
    error.value = null
    try {
      const res = await $fetch<any>('/api/tipos-documento-ingreso', {
        method: 'POST',
        body: data
      })

      if (res?.success) {
        await obtenerTiposDocumento()
        return res
      } else {
        throw new Error(res?.message || 'Error al crear tipo de documento')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear tipo de documento'
      console.error('Error en crearTipoDocumento:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarTipoDocumento = async (id: string, data: Partial<TipoDocumentoIngreso>) => {
    loading.value = true
    error.value = null
    try {
      const res = await $fetch<any>(`/api/tipos-documento-ingreso/${id}`, {
        method: 'PUT',
        body: data
      })

      if (res?.success) {
        await obtenerTiposDocumento()
        return res
      } else {
        throw new Error(res?.message || 'Error al actualizar tipo de documento')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar tipo de documento'
      console.error('Error en actualizarTipoDocumento:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarTipoDocumento = async (id: string) => {
    loading.value = true
    error.value = null
    try {
      const res = await $fetch<any>(`/api/tipos-documento-ingreso/${id}`, {
        method: 'DELETE'
      })

      if (res?.success) {
        await obtenerTiposDocumento()
        return res
      } else {
        throw new Error(res?.message || 'Error al eliminar tipo de documento')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar tipo de documento'
      console.error('Error en eliminarTipoDocumento:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  const irAPagina = (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginas.value) {
      paginacion.value.page = pagina
      obtenerTiposDocumento()
    }
  }

  const aplicarFiltros = (nuevosFiltros: Record<string, any>) => {
    filtros.value = { ...nuevosFiltros }
    paginacion.value.page = 1
    obtenerTiposDocumento()
  }

  return {
    tiposDocumento,
    loading,
    error,
    paginacion,
    totalPaginas,
    hayTipos,
    obtenerTiposDocumento,
    crearTipoDocumento,
    actualizarTipoDocumento,
    eliminarTipoDocumento,
    irAPagina,
    aplicarFiltros
  }
}