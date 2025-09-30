import { ref, computed } from 'vue'

interface FiltrosLocal {
  nombre?: string
  codigo?: string
  activo?: boolean
}

interface PaginacionLocal {
  page: number
  limit: number
  total: number
}

export const useLocales = () => {
  // Estado reactivo
  const locales = ref<any[]>([])
  const localActual = ref<any | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  const paginacion = ref<PaginacionLocal>({
    page: 1,
    limit: 20,
    total: 0
  })
  const filtros = ref<FiltrosLocal>({})

  // Computed
  const totalPaginas = computed(() => 
    Math.ceil(paginacion.value.total / paginacion.value.limit)
  )

  const hayLocales = computed(() => locales.value.length > 0)

  const localesActivos = computed(() => 
    locales.value.filter(l => l.activo)
  )

  const localesInactivos = computed(() => 
    locales.value.filter(l => !l.activo)
  )

  // Métodos para obtener datos
  const obtenerLocales = async (nuevosFiltros?: FiltrosLocal, nuevaPaginacion?: Partial<PaginacionLocal>) => {
    loading.value = true
    error.value = null

    try {
      // Actualizar filtros y paginación si se proporcionan
      if (nuevosFiltros) {
        filtros.value = { ...filtros.value, ...nuevosFiltros }
      }
      if (nuevaPaginacion) {
        paginacion.value = { ...paginacion.value, ...nuevaPaginacion }
      }

      // Construir query parameters
      const query: any = {
        page: paginacion.value.page,
        limit: paginacion.value.limit
      }

      // Agregar filtros activos
      Object.entries(filtros.value).forEach(([key, value]) => {
        if (value !== undefined && value !== null && value !== '') {
          query[key] = value
        }
      })

      const response = await $fetch('/api/locales', { query }) as any

      if (response.success) {
        locales.value = response.data || []
        paginacion.value.total = response.total || 0
      } else {
        throw new Error(response.message || 'Error al obtener locales')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener locales'
      locales.value = []
      paginacion.value.total = 0
    } finally {
      loading.value = false
    }
  }

  const obtenerLocal = async (id: string | number) => {
    loading.value = true
    error.value = null
    localActual.value = null

    try {
      const response = await $fetch(`/api/locales/${id}`) as any

      if (response.success) {
        localActual.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener el local')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener el local'
      return null
    } finally {
      loading.value = false
    }
  }

  const buscarLocales = async (termino: string) => {
    if (!termino.trim()) {
      return []
    }

    try {
      const response = await $fetch('/api/locales', {
        query: {
          search: termino,
          limit: 10
        }
      }) as any

      if (response.success) {
        return response.data || []
      } else {
        return []
      }
    } catch (err) {
      console.error('Error al buscar locales:', err)
      return []
    }
  }

  const crearLocal = async (datosLocal: any) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch('/api/locales', {
        method: 'POST',
        body: datosLocal
      }) as any

      if (response.success) {
        // Actualizar la lista de locales
        await obtenerLocales()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear el local')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear el local'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarLocal = async (id: string | number, datosLocal: any) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/locales/${id}`, {
        method: 'PUT' as any,
        body: datosLocal
      }) as any

      if (response.success) {
        // Actualizar el local actual si es el mismo
        if (localActual.value && localActual.value.idlocal == id) {
          localActual.value = response.data
        }
        // Actualizar la lista de locales
        await obtenerLocales()
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar el local')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar el local'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarLocal = async (id: string | number) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/locales/${id}`, {
        method: 'DELETE' as any
      }) as any

      if (response.success) {
        // Limpiar local actual si es el mismo
        if (localActual.value && localActual.value.idlocal == id) {
          localActual.value = null
        }
        // Actualizar la lista de locales
        await obtenerLocales()
        return true
      } else {
        throw new Error(response.message || 'Error al eliminar el local')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar el local'
      throw err
    } finally {
      loading.value = false
    }
  }

  // Métodos de paginación
  const irAPagina = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginas.value) {
      await obtenerLocales({}, { page: pagina })
    }
  }

  const paginaAnterior = async () => {
    if (paginacion.value.page > 1) {
      await irAPagina(paginacion.value.page - 1)
    }
  }

  const paginaSiguiente = async () => {
    if (paginacion.value.page < totalPaginas.value) {
      await irAPagina(paginacion.value.page + 1)
    }
  }

  // Métodos de filtrado
  const aplicarFiltros = async (nuevosFiltros: FiltrosLocal) => {
    await obtenerLocales(nuevosFiltros, { page: 1 })
  }

  const limpiarFiltros = async () => {
    filtros.value = {}
    await obtenerLocales({}, { page: 1 })
  }

  // Métodos de validación
  const validarCodigo = async (codigo: string, idLocal?: string | number): Promise<{ valido: boolean; mensaje?: string }> => {
    if (!codigo) {
      return { valido: false, mensaje: 'El código es requerido' }
    }

    if (codigo.length < 2 || codigo.length > 10) {
      return { valido: false, mensaje: 'El código debe tener entre 2 y 10 caracteres' }
    }

    // Verificar si el código ya existe
    try {
      const response = await $fetch('/api/locales', {
        query: { codigo }
      }) as any

      if (response.success && response.data && response.data.length > 0) {
        const localExistente = response.data[0] as any
        if (!idLocal || localExistente?.idlocal != idLocal) {
          return { valido: false, mensaje: 'Este código ya está en uso' }
        }
      }
    } catch (err) {
      // Si hay error en la consulta, asumir que es válido
    }

    return { valido: true }
  }

  const validarNombre = (nombre: string): { valido: boolean; mensaje?: string } => {
    if (!nombre || !nombre.trim()) {
      return { valido: false, mensaje: 'El nombre es requerido' }
    }

    if (nombre.length < 2 || nombre.length > 100) {
      return { valido: false, mensaje: 'El nombre debe tener entre 2 y 100 caracteres' }
    }

    return { valido: true }
  }

  // Métodos de utilidad
  const obtenerColorEstado = (activo: boolean) => {
    return activo 
      ? 'bg-green-100 text-green-800' 
      : 'bg-red-100 text-red-800'
  }

  const obtenerTextoEstado = (activo: boolean) => {
    return activo ? 'Activo' : 'Inactivo'
  }

  // Limpiar estado
  const limpiarEstado = () => {
    locales.value = []
    localActual.value = null
    error.value = null
    paginacion.value = { page: 1, limit: 20, total: 0 }
    filtros.value = {}
  }

  return {
    // Estado
    locales: readonly(locales),
    localActual: readonly(localActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    filtros: readonly(filtros),

    // Computed
    totalPaginas,
    hayLocales,
    localesActivos,
    localesInactivos,

    // Métodos CRUD
    obtenerLocales,
    obtenerLocal,
    buscarLocales,
    crearLocal,
    actualizarLocal,
    eliminarLocal,

    // Métodos de paginación
    irAPagina,
    paginaAnterior,
    paginaSiguiente,

    // Métodos de filtrado
    aplicarFiltros,
    limpiarFiltros,

    // Validaciones
    validarCodigo,
    validarNombre,

    // Utilidades
    obtenerColorEstado,
    obtenerTextoEstado,
    limpiarEstado
  }
}