import { ref, computed } from 'vue'
import type { Concepto, CrearConceptoRequest } from '~/shared/types/ingresos'

interface FiltrosConcepto {
  nombre?: string
  codigo?: string
  categoria?: string
  afectaIgv?: boolean
}

interface PaginacionConcepto {
  page: number
  limit: number
  total: number
}

export const useConceptos = () => {
  // Estado reactivo
  const conceptos = ref<any[]>([])
  const conceptoActual = ref<any | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  const paginacion = ref<PaginacionConcepto>({
    page: 1,
    limit: 20,
    total: 0
  })
  const filtros = ref<FiltrosConcepto>({})

  // Computed
  const totalPaginas = computed(() => 
    Math.ceil(paginacion.value.total / paginacion.value.limit)
  )

  const hayConceptos = computed(() => conceptos.value.length > 0)

  const conceptosAfectosIgv = computed(() => 
    conceptos.value.filter(c => c.afecta_igv)
  )

  const conceptosExentosIgv = computed(() => 
    conceptos.value.filter(c => !c.afecta_igv)
  )

  const conceptosPorCategoria = computed(() => {
    const categorias: { [key: string]: any[] } = {}
    conceptos.value.forEach(concepto => {
      const categoria = concepto.categoria || 'Sin categoría'
      if (!categorias[categoria]) {
        categorias[categoria] = []
      }
      categorias[categoria].push(concepto)
    })
    return categorias
  })

  // Métodos para obtener datos
  const obtenerConceptos = async (nuevosFiltros?: FiltrosConcepto, nuevaPaginacion?: Partial<PaginacionConcepto>) => {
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

      const response = await $fetch('/api/conceptos', { query })

      if (response.success) {
        conceptos.value = response.data || []
        paginacion.value.total = response.total || 0
      } else {
        throw new Error(response.message || 'Error al obtener conceptos')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener conceptos'
      conceptos.value = []
      paginacion.value.total = 0
    } finally {
      loading.value = false
    }
  }

  const obtenerConcepto = async (id: string | number) => {
    loading.value = true
    error.value = null
    conceptoActual.value = null

    try {
      const response = await $fetch(`/api/conceptos/${id}`)

      if (response.success) {
        conceptoActual.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener el concepto')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener el concepto'
      return null
    } finally {
      loading.value = false
    }
  }

  const buscarConceptos = async (termino: string) => {
    if (!termino.trim()) {
      return []
    }

    try {
      const response = await $fetch('/api/conceptos', {
        query: {
          search: termino,
          limit: 10
        }
      })

      if (response.success) {
        return response.data || []
      } else {
        return []
      }
    } catch (err) {
      console.error('Error al buscar conceptos:', err)
      return []
    }
  }

  const crearConcepto = async (datosConcepto: CrearConceptoRequest) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch('/api/conceptos', {
        method: 'POST',
        body: datosConcepto
      })

      if (response.success) {
        // Actualizar la lista de conceptos
        await obtenerConceptos()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear el concepto')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear el concepto'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarConcepto = async (id: string | number, datosConcepto: Partial<CrearConceptoRequest>) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/conceptos/${id}`, {
        method: 'PUT' as any,
        body: datosConcepto
      })

      if (response.success) {
        // Actualizar el concepto actual si es el mismo
        if (conceptoActual.value && conceptoActual.value.idconcepto == id) {
          conceptoActual.value = response.data
        }
        // Actualizar la lista de conceptos
        await obtenerConceptos()
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar el concepto')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar el concepto'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarConcepto = async (id: string | number) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/conceptos/${id}`, {
        method: 'DELETE' as any
      })

      if (response.success) {
        // Limpiar concepto actual si es el mismo
        if (conceptoActual.value && conceptoActual.value.idconcepto == id) {
          conceptoActual.value = null
        }
        // Actualizar la lista de conceptos
        await obtenerConceptos()
        return true
      } else {
        throw new Error(response.message || 'Error al eliminar el concepto')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar el concepto'
      throw err
    } finally {
      loading.value = false
    }
  }

  // Métodos de paginación
  const irAPagina = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginas.value) {
      await obtenerConceptos({}, { page: pagina })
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
  const aplicarFiltros = async (nuevosFiltros: FiltrosConcepto) => {
    await obtenerConceptos(nuevosFiltros, { page: 1 })
  }

  const limpiarFiltros = async () => {
    filtros.value = {}
    await obtenerConceptos({}, { page: 1 })
  }

  // Métodos de cálculo
  const calcularIgv = (precio: number, afectaIgv: boolean = true): number => {
    if (!afectaIgv) return 0
    return precio * 0.18
  }

  const calcularPrecioConIgv = (precio: number, afectaIgv: boolean = true): number => {
    return precio + calcularIgv(precio, afectaIgv)
  }

  const calcularPrecioSinIgv = (precioConIgv: number, afectaIgv: boolean = true): number => {
    if (!afectaIgv) return precioConIgv
    return precioConIgv / 1.18
  }

  const calcularSubtotalDetalle = (cantidad: number, precio: number): number => {
    return cantidad * precio
  }

  const calcularIgvDetalle = (cantidad: number, precio: number, afectaIgv: boolean = true): number => {
    const subtotal = calcularSubtotalDetalle(cantidad, precio)
    return calcularIgv(subtotal, afectaIgv)
  }

  const calcularTotalDetalle = (cantidad: number, precio: number, afectaIgv: boolean = true): number => {
    const subtotal = calcularSubtotalDetalle(cantidad, precio)
    const igv = calcularIgv(subtotal, afectaIgv)
    return subtotal + igv
  }

  // Métodos de validación
  const validarCodigo = async (codigo: string, idConcepto?: string | number): Promise<{ valido: boolean; mensaje?: string }> => {
    if (!codigo) {
      return { valido: false, mensaje: 'El código es requerido' }
    }

    if (codigo.length < 2 || codigo.length > 20) {
      return { valido: false, mensaje: 'El código debe tener entre 2 y 20 caracteres' }
    }

    // Verificar si el código ya existe
    try {
      const response = await $fetch('/api/conceptos', {
        query: { codigo }
      })

      if (response.success && response.data && response.data.length > 0) {
        const conceptoExistente = response.data[0] as any
        if (!idConcepto || conceptoExistente?.idconcepto != idConcepto) {
          return { valido: false, mensaje: 'Este código ya está en uso' }
        }
      }
    } catch (err) {
      // Si hay error en la consulta, asumir que es válido
    }

    return { valido: true }
  }

  const validarPrecio = (precio: number): { valido: boolean; mensaje?: string } => {
    if (precio === undefined || precio === null) {
      return { valido: false, mensaje: 'El precio es requerido' }
    }

    if (precio < 0) {
      return { valido: false, mensaje: 'El precio no puede ser negativo' }
    }

    if (precio > 999999.99) {
      return { valido: false, mensaje: 'El precio no puede ser mayor a 999,999.99' }
    }

    return { valido: true }
  }

  // Métodos de utilidad
  const formatearPrecio = (precio: number) => {
    return new Intl.NumberFormat('es-PE', {
      style: 'currency',
      currency: 'PEN'
    }).format(precio || 0)
  }

  const obtenerCategorias = () => {
    const categorias = new Set(conceptos.value.map(c => c.categoria).filter(Boolean))
    return Array.from(categorias).sort()
  }

  const obtenerColorAfectaIgv = (afectaIgv: boolean) => {
    return afectaIgv 
      ? 'bg-green-100 text-green-800' 
      : 'bg-gray-100 text-gray-800'
  }

  // Limpiar estado
  const limpiarEstado = () => {
    conceptos.value = []
    conceptoActual.value = null
    error.value = null
    paginacion.value = { page: 1, limit: 20, total: 0 }
    filtros.value = {}
  }

  return {
    // Estado
    conceptos: readonly(conceptos),
    conceptoActual: readonly(conceptoActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    filtros: readonly(filtros),

    // Computed
    totalPaginas,
    hayConceptos,
    conceptosAfectosIgv,
    conceptosExentosIgv,
    conceptosPorCategoria,

    // Métodos CRUD
    obtenerConceptos,
    obtenerConcepto,
    buscarConceptos,
    crearConcepto,
    actualizarConcepto,
    eliminarConcepto,

    // Métodos de paginación
    irAPagina,
    paginaAnterior,
    paginaSiguiente,

    // Métodos de filtrado
    aplicarFiltros,
    limpiarFiltros,

    // Cálculos
    calcularIgv,
    calcularPrecioConIgv,
    calcularPrecioSinIgv,
    calcularSubtotalDetalle,
    calcularIgvDetalle,
    calcularTotalDetalle,

    // Validaciones
    validarCodigo,
    validarPrecio,

    // Utilidades
    formatearPrecio,
    obtenerCategorias,
    obtenerColorAfectaIgv,
    limpiarEstado
  }
}