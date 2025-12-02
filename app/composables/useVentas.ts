import { ref, computed } from 'vue'
import type { Venta, CrearVentaRequest } from '~/shared/types/ingresos'

interface FiltrosVenta {
  fechaInicio?: string
  fechaFin?: string
  tipoDocumento?: string
  estadoPago?: string
  cliente?: string
  serie?: string
  numero?: string
  idcliente?: string
  id_beneficiado?: string
  limit?: number
}

interface PaginacionVenta {
  page: number
  limit: number
  total: number
}

export const useVentas = () => {
  // Estado reactivo
  const ventas = ref<any[]>([])
  const ventaActual = ref<any | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  const paginacion = ref<PaginacionVenta>({
    page: 1,
    limit: 20,
    total: 0
  })
  const filtros = ref<FiltrosVenta>({})

  // Computed
  const totalPaginas = computed(() => 
    Math.ceil(paginacion.value.total / paginacion.value.limit)
  )

  const hayVentas = computed(() => ventas.value.length > 0)

  const ventasPendientes = computed(() => 
    ventas.value.filter(v => v.estadopago === 'PENDIENTE')
  )

  const ventasPagadas = computed(() => 
    ventas.value.filter(v => v.estadopago === 'PAGADO')
  )

  const totalVentas = computed(() => 
    ventas.value.reduce((sum, v) => sum + (v.txtTOTAL || 0), 0)
  )

  // Métodos para obtener datos
  const fetchVentas = async (nuevosFiltros?: FiltrosVenta, nuevaPaginacion?: Partial<PaginacionVenta>) => {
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
        if (value) query[key] = value
      })

      const response = await $fetch('/api/ingresos', { query })

      if (response.success) {
        ventas.value = response.data || []
        paginacion.value.total = (response as any).total || response.data?.length || 0
        return response
      } else {
        throw new Error((response as any).message || 'Error al obtener ventas')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener ventas'
      ventas.value = []
      paginacion.value.total = 0
      return { success: false, message: error.value, data: [], total: 0 }
    } finally {
      loading.value = false
    }
  }

  const obtenerVenta = async (id: string | number) => {
    loading.value = true
    error.value = null
    ventaActual.value = null

    try {
      const response = await $fetch(`/api/ingresos/${id}`)

      if (response.success) {
        ventaActual.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener el ingreso')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener el ingreso'
      return null
    } finally {
      loading.value = false
    }
  }

  const crearVenta = async (datosVenta: CrearVentaRequest) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch('/api/ingresos', {
        method: 'POST',
        body: datosVenta
      })

      if (response.success) {
        // Actualizar la lista de ingresos
        await fetchVentas()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear el ingreso')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear el ingreso'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarVenta = async (id: string | number, datosVenta: Partial<CrearVentaRequest>) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/ingresos/${id}`, {
        method: 'PUT' as any,
        body: datosVenta
      })

      if (response.success) {
        // Actualizar el ingreso actual si es el mismo
        if (ventaActual.value && ventaActual.value.idventa == id) {
          ventaActual.value = response.data
        }
        // Actualizar la lista de ingresos
        await fetchVentas()
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar el ingreso')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar el ingreso'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarVenta = async (id: string | number, motivo?: string) => {
  loading.value = true
  error.value = null

  try {
    const response = await $fetch(`/api/ingresos/${id}`, {
      method: 'DELETE',
      body: { motivo: motivo || 'Eliminación por usuario' }
    })

    if (response.success) {
      // Remover de la lista local
      const index = ventas.value.findIndex(v => v.idventa == id)
      if (index !== -1) {
        ventas.value.splice(index, 1)
      }
      
      // Si es el ingreso actual, limpiarlo
      if (ventaActual.value && ventaActual.value.idventa == id) {
        ventaActual.value = null
      }
      
      return response
    } else {
      throw new Error(response.message || 'Error al eliminar el ingreso')
    }
  } catch (err: any) {
    error.value = err.message || 'Error al eliminar el ingreso'
    throw err
  } finally {
    loading.value = false
  }
}

const anularVenta = async (id: string | number, motivo: string) => {
  return eliminarVenta(id, motivo)
}

  const generarNotaCredito = async (ventaId: string | number, datos: any) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/ingresos/${ventaId}/nota-credito`, {
        method: 'POST',
        body: datos
      })

      if (response.success) {
        // Actualizar la lista de ingresos
        await fetchVentas()
        return (response as any).data
      } else {
        throw new Error(response.message || 'Error al generar nota de crédito')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al generar nota de crédito'
      throw err
    } finally {
      loading.value = false
    }
  }

  const generarNotaDebito = async (ventaId: string | number, datos: any) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/ingresos/${ventaId}/nota-debito`, {
        method: 'POST',
        body: datos
      })

      if (response.success) {
        // Actualizar la lista de ingresos
        await fetchVentas()
        return (response as any).data
      } else {
        throw new Error(response.message || 'Error al generar nota de débito')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al generar nota de débito'
      throw err
    } finally {
      loading.value = false
    }
  }

  const fetchVentaById = async (id: string) => {
    return $fetch(`/api/ingresos/${id}`)
  }

  const fetchStats = async (filtros?: FiltrosVenta) => {
  try {
    const query: any = {}
    
    // Solo agregar filtros que tengan valor
    if (filtros?.fechaInicio) query.fechaInicio = filtros.fechaInicio
    if (filtros?.fechaFin) query.fechaFin = filtros.fechaFin
    if (filtros?.tipoDocumento) query.tipoDocumento = filtros.tipoDocumento
    if (filtros?.estadoPago) query.estadoPago = filtros.estadoPago
    if (filtros?.cliente) query.cliente = filtros.cliente

    console.log('Enviando filtros a stats:', query)
    
    const response = await $fetch('/api/ingresos/stats', { query })
    return response
  } catch (error) {
    console.error('Error fetching stats:', error)
    return {
      success: false,
      data: {
        totalPagado: 0,
        totalPagadoDolares: 0,
        totalPendiente: 0,
        cuotasOrdinarias: 0,
        ofrendas: 0,
        ventas: 0,
        otrosIngresos: 0,
        porcentajeCambio: 0
      }
    }
  }
}

  // Métodos de paginación
  const irAPagina = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginas.value) {
      await fetchVentas({}, { page: pagina })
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
  const aplicarFiltros = async (nuevosFiltros: FiltrosVenta) => {
    await fetchVentas(nuevosFiltros, { page: 1 })
  }

  const limpiarFiltros = async () => {
    filtros.value = {}
    await fetchVentas({}, { page: 1 })
  }

  // Métodos de utilidad
  const formatearFecha = (fecha: string) => {
    if (!fecha) return ''
    return new Date(fecha).toLocaleDateString('es-PE', {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit'
    })
  }

  const formatearMoneda = (monto: number) => {
    return new Intl.NumberFormat('es-PE', {
      style: 'currency',
      currency: 'PEN'
    }).format(monto || 0)
  }

  const obtenerColorEstado = (estado: string) => {
    switch (estado) {
      case 'PENDIENTE':
        return 'bg-red-100 text-red-800'
      case 'PARCIAL':
        return 'bg-yellow-100 text-yellow-800'
      case 'PAGADO':
        return 'bg-green-100 text-green-800'
      default:
        return 'bg-gray-100 text-gray-800'
    }
  }

  const obtenerColorTipoDocumento = (tipo: string) => {
    switch (tipo) {
      case 'BOLETA':
        return 'bg-blue-100 text-blue-800'
      case 'FACTURA':
        return 'bg-green-100 text-green-800'
      case 'NOTA_CREDITO':
        return 'bg-yellow-100 text-yellow-800'
      case 'NOTA_DEBITO':
        return 'bg-red-100 text-red-800'
      default:
        return 'bg-gray-100 text-gray-800'
    }
  }

  // Limpiar estado
  const limpiarEstado = () => {
    ventas.value = []
    ventaActual.value = null
    error.value = null
    paginacion.value = { page: 1, limit: 20, total: 0 }
    filtros.value = {}
  }

  return {
    // Estado
    ventas: readonly(ventas),
    ventaActual: readonly(ventaActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    filtros: readonly(filtros),

    // Computed
    totalPaginas,
    hayVentas,
    ventasPendientes,
    ventasPagadas,
    totalVentas,

    // Métodos CRUD
    fetchVentas,
    obtenerVenta,
    crearVenta,
    actualizarVenta,
    eliminarVenta,
    anularVenta,
    generarNotaCredito,
    generarNotaDebito,

    // Métodos de paginación
    irAPagina,
    paginaAnterior,
    paginaSiguiente,

    // Métodos de filtrado
    aplicarFiltros,
    limpiarFiltros,

    // Utilidades
    formatearFecha,
    formatearMoneda,
    obtenerColorEstado,
    obtenerColorTipoDocumento,
    limpiarEstado,

    // Nueva funcionalidad
    fetchVentaById,
    fetchStats
  }
}