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
  const obtenerVentas = async (nuevosFiltros?: FiltrosVenta, nuevaPaginacion?: Partial<PaginacionVenta>) => {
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

      const response = await $fetch('/api/ventas', { query })

      if (response.success) {
        ventas.value = response.data || []
        paginacion.value.total = response.total || 0
      } else {
        throw new Error(response.message || 'Error al obtener ventas')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener ventas'
      ventas.value = []
      paginacion.value.total = 0
    } finally {
      loading.value = false
    }
  }

  const obtenerVenta = async (id: string | number) => {
    loading.value = true
    error.value = null
    ventaActual.value = null

    try {
      const response = await $fetch(`/api/ventas/${id}`)

      if (response.success) {
        ventaActual.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener la venta')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener la venta'
      return null
    } finally {
      loading.value = false
    }
  }

  const crearVenta = async (datosVenta: CrearVentaRequest) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch('/api/ventas', {
        method: 'POST',
        body: datosVenta
      })

      if (response.success) {
        // Actualizar la lista de ventas
        await obtenerVentas()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear la venta')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear la venta'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarVenta = async (id: string | number, datosVenta: Partial<CrearVentaRequest>) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/ventas/${id}`, {
        method: 'PUT' as any,
        body: datosVenta
      })

      if (response.success) {
        // Actualizar la venta actual si es la misma
        if (ventaActual.value && ventaActual.value.idventa == id) {
          ventaActual.value = response.data
        }
        // Actualizar la lista de ventas
        await obtenerVentas()
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar la venta')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar la venta'
      throw err
    } finally {
      loading.value = false
    }
  }

  const generarNotaCredito = async (ventaId: string | number, datos: any) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/ventas/${ventaId}/nota-credito`, {
        method: 'POST',
        body: datos
      })

      if (response.success) {
        // Actualizar la lista de ventas
        await obtenerVentas()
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
      const response = await $fetch(`/api/ventas/${ventaId}/nota-debito`, {
        method: 'POST',
        body: datos
      })

      if (response.success) {
        // Actualizar la lista de ventas
        await obtenerVentas()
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

  // Métodos de paginación
  const irAPagina = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginas.value) {
      await obtenerVentas({}, { page: pagina })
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
    await obtenerVentas(nuevosFiltros, { page: 1 })
  }

  const limpiarFiltros = async () => {
    filtros.value = {}
    await obtenerVentas({}, { page: 1 })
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
    obtenerVentas,
    obtenerVenta,
    crearVenta,
    actualizarVenta,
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
    limpiarEstado
  }
}