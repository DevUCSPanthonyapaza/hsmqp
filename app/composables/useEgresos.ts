import { ref, computed, readonly } from 'vue'
import {
  MetodoPago,
  TipoMoneda,
  TipoConceptoEgreso
} from '~/shared/types/egresos'
import type {
  Proveedor,
  Egreso,
  EgresoCompleto,
  ConceptoEgreso,
  PagoEgreso,
  CrearProveedorRequest,
  ActualizarProveedorRequest,
  CrearEgresoRequest,
  ActualizarEgresoRequest,
  CrearConceptoEgresoRequest,
  ActualizarConceptoEgresoRequest,
  CrearPagoEgresoRequest,
  FiltrosProveedor,
  FiltrosEgreso,
  FiltrosConceptoEgreso,
  FiltrosPagoEgreso,
  PaginacionProveedor,
  PaginacionEgreso,
  PaginacionConceptoEgreso,
  EgresosResponse,
  ProveedoresResponse,
  ConceptosEgresoResponse,
  EgresoResponse,
  ProveedorResponse,
  ConceptoEgresoResponse,
  PagosEgresoResponse
} from '~/shared/types/egresos'

export const useEgresos = () => {
  // ============================================
  // ESTADO REACTIVO - EGRESOS
  // ============================================
  const egresos = ref<EgresoCompleto[]>([])
  const egresoActual = ref<EgresoCompleto | null>(null)
  const loadingEgresos = ref(false)
  const errorEgresos = ref<string | null>(null)
  const paginacionEgresos = ref<PaginacionEgreso>({
    page: 1,
    limit: 20,
    total: 0,
    totalPages: 0
  })
  const filtrosEgresos = ref<FiltrosEgreso>({})

  // ============================================
  // ESTADO REACTIVO - PROVEEDORES
  // ============================================
  const proveedores = ref<Proveedor[]>([])
  const proveedorActual = ref<Proveedor | null>(null)
  const loadingProveedores = ref(false)
  const errorProveedores = ref<string | null>(null)
  const paginacionProveedores = ref<PaginacionProveedor>({
    page: 1,
    limit: 20,
    total: 0,
    totalPages: 0
  })
  const filtrosProveedores = ref<FiltrosProveedor>({})

  // ============================================
  // ESTADO REACTIVO - CONCEPTOS DE EGRESOS
  // ============================================
  const conceptosEgresos = ref<ConceptoEgreso[]>([])
  const conceptoEgresoActual = ref<ConceptoEgreso | null>(null)
  const loadingConceptosEgresos = ref(false)
  const errorConceptosEgresos = ref<string | null>(null)
  const paginacionConceptosEgresos = ref<PaginacionConceptoEgreso>({
    page: 1,
    limit: 20,
    total: 0,
    totalPages: 0
  })
  const filtrosConceptosEgresos = ref<FiltrosConceptoEgreso>({})

  // ============================================
  // ESTADO REACTIVO - PAGOS
  // ============================================
  const pagosEgreso = ref<PagoEgreso[]>([])
  const loadingPagos = ref(false)
  const errorPagos = ref<string | null>(null)

  // ============================================
  // ESTADO REACTIVO - SOLICITUDES
  // ============================================
  const solicitudes = ref<any[]>([])
  const solicitudActual = ref<any | null>(null)
  const loadingSolicitudes = ref(false)
  const errorSolicitudes = ref<string | null>(null)
  const paginacionSolicitudes = ref({
    page: 1,
    limit: 20,
    total: 0,
    totalPages: 0
  })

  // ============================================
  // COMPUTED - EGRESOS
  // ============================================
  const totalPaginasEgresos = computed(() => 
    Math.ceil(paginacionEgresos.value.total / paginacionEgresos.value.limit)
  )

  const hayEgresos = computed(() => egresos.value.length > 0)

  // Comentando funciones que dependen del campo 'estado' que no existe en la BD
  // const egresosPendientes = computed(() => 
  //   egresos.value.filter(e => e.estado === EstadoEgreso.PENDIENTE)
  // )

  // const egresosPagados = computed(() => 
  //   egresos.value.filter(e => e.estado === EstadoEgreso.PAGADO)
  // )

  // const egresosVencidos = computed(() => {
  //   const hoy = new Date()
  //   return egresos.value.filter(e => {
  //     if (e.estado === EstadoEgreso.PAGADO) return false
  //     // Aquí podrías agregar lógica de fecha de vencimiento si la tienes
  //     return false
  //   })
  // })

  const totalEgresos = computed(() => 
    egresos.value.reduce((sum, e) => sum + e.total, 0)
  )

  const totalPagado = computed(() => 
    egresos.value.reduce((sum, e) => sum + e.total_pagado, 0)
  )

  const totalPendiente = computed(() => 
    egresos.value.reduce((sum, e) => sum + e.saldo_pendiente, 0)
  )

  // ============================================
  // COMPUTED - PROVEEDORES
  // ============================================
  const totalPaginasProveedores = computed(() => 
    Math.ceil(paginacionProveedores.value.total / paginacionProveedores.value.limit)
  )

  const hayProveedores = computed(() => proveedores.value.length > 0)

  const proveedoresPersonas = computed(() => 
    proveedores.value.filter(p => p.tipo_documento === 'DNI' || p.tipo_documento === 'CE')
  )

  const proveedoresEmpresas = computed(() => 
    proveedores.value.filter(p => p.tipo_documento === 'RUC')
  )

  // ============================================
  // COMPUTED - CONCEPTOS DE EGRESOS
  // ============================================
  const totalPaginasConceptosEgresos = computed(() => 
    Math.ceil(paginacionConceptosEgresos.value.total / paginacionConceptosEgresos.value.limit)
  )

  const hayConceptosEgresos = computed(() => conceptosEgresos.value.length > 0)

  const conceptosEgresosPorTipo = computed(() => {
    const tipos: { [key: string]: ConceptoEgreso[] } = {}
    conceptosEgresos.value.forEach(concepto => {
      const tipo = concepto.tipo || TipoConceptoEgreso.OTROS
      if (!tipos[tipo]) {
        tipos[tipo] = []
      }
      tipos[tipo].push(concepto)
    })
    return tipos
  })

  // ============================================
  // MÉTODOS CRUD - EGRESOS
  // ============================================
  const obtenerEgresos = async (nuevosFiltros?: FiltrosEgreso, nuevaPaginacion?: Partial<PaginacionEgreso>) => {
    loadingEgresos.value = true
    errorEgresos.value = null

    try {
      if (nuevosFiltros) {
        filtrosEgresos.value = { ...filtrosEgresos.value, ...nuevosFiltros }
      }
      if (nuevaPaginacion) {
        paginacionEgresos.value = { ...paginacionEgresos.value, ...nuevaPaginacion }
      }

      const query: any = {
        page: paginacionEgresos.value.page,
        limit: paginacionEgresos.value.limit
      }

      Object.entries(filtrosEgresos.value).forEach(([key, value]) => {
        if (value !== undefined && value !== null && value !== '') {
          query[key] = value
        }
      })

      const response = await $fetch('/api/egresos', { query }) as EgresosResponse

      if (response.success) {
        egresos.value = response.data || []
        paginacionEgresos.value.total = response.total || 0
        paginacionEgresos.value.totalPages = Math.ceil((response.total || 0) / paginacionEgresos.value.limit)
      } else {
        throw new Error(response.message || 'Error al obtener egresos')
      }
    } catch (err: any) {
      errorEgresos.value = err.message || 'Error al obtener egresos'
      egresos.value = []
      paginacionEgresos.value.total = 0
    } finally {
      loadingEgresos.value = false
    }
  }

  const obtenerEgreso = async (id: string) => {
    loadingEgresos.value = true
    errorEgresos.value = null
    egresoActual.value = null

    try {
      const response = await $fetch(`/api/egresos/${id}`) as EgresoResponse

      if (response.success) {
        egresoActual.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener el egreso')
      }
    } catch (err: any) {
      errorEgresos.value = err.message || 'Error al obtener el egreso'
      return null
    } finally {
      loadingEgresos.value = false
    }
  }

  const crearEgreso = async (datosEgreso: CrearEgresoRequest) => {
    loadingEgresos.value = true
    errorEgresos.value = null

    try {
      const response = await $fetch('/api/egresos', {
        method: 'POST',
        body: datosEgreso
      }) as EgresoResponse

      if (response.success) {
        await obtenerEgresos()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear el egreso')
      }
    } catch (err: any) {
      errorEgresos.value = err.message || 'Error al crear el egreso'
      throw err
    } finally {
      loadingEgresos.value = false
    }
  }

  const actualizarEgreso = async (id: string, datosEgreso: ActualizarEgresoRequest) => {
    loadingEgresos.value = true
    errorEgresos.value = null

    try {
      const response = await $fetch(`/api/egresos/${id}`, {
        method: 'PUT',
        body: datosEgreso
      }) as EgresoResponse

      if (response.success) {
        if (egresoActual.value && egresoActual.value.idegreso === id) {
          egresoActual.value = response.data
        }
        await obtenerEgresos()
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar el egreso')
      }
    } catch (err: any) {
      errorEgresos.value = err.message || 'Error al actualizar el egreso'
      throw err
    } finally {
      loadingEgresos.value = false
    }
  }

  const eliminarEgreso = async (id: string) => {
    loadingEgresos.value = true
    errorEgresos.value = null

    try {
      const response = await $fetch(`/api/egresos/${id}`, {
        method: 'DELETE'
      })

      if (response.success) {
        await obtenerEgresos()
        if (egresoActual.value && egresoActual.value.idegreso === id) {
          egresoActual.value = null
        }
        return true
      } else {
        throw new Error(response.message || 'Error al eliminar el egreso')
      }
    } catch (err: any) {
      errorEgresos.value = err.message || 'Error al eliminar el egreso'
      throw err
    } finally {
      loadingEgresos.value = false
    }
  }

  // ============================================
  // MÉTODOS CRUD - PROVEEDORES
  // ============================================
  const obtenerProveedores = async (nuevosFiltros?: FiltrosProveedor, nuevaPaginacion?: Partial<PaginacionProveedor>) => {
    loadingProveedores.value = true
    errorProveedores.value = null

    try {
      if (nuevosFiltros) {
        filtrosProveedores.value = { ...filtrosProveedores.value, ...nuevosFiltros }
      }
      if (nuevaPaginacion) {
        paginacionProveedores.value = { ...paginacionProveedores.value, ...nuevaPaginacion }
      }

      const query: any = {
        page: paginacionProveedores.value.page,
        limit: paginacionProveedores.value.limit
      }

      Object.entries(filtrosProveedores.value).forEach(([key, value]) => {
        if (value !== undefined && value !== null && value !== '') {
          query[key] = value
        }
      })

      const response = await $fetch('/api/proveedores', { query })

      if (response.success) {
        proveedores.value = response.data || []
        paginacionProveedores.value.total = response.total || 0
        paginacionProveedores.value.totalPages = Math.ceil((response.total || 0) / paginacionProveedores.value.limit)
      } else {
        throw new Error(response.message || 'Error al obtener proveedores')
      }
    } catch (err: any) {
      errorProveedores.value = err.message || 'Error al obtener proveedores'
      proveedores.value = []
      paginacionProveedores.value.total = 0
    } finally {
      loadingProveedores.value = false
    }
  }

  const buscarProveedores = async (termino: string) => {
    if (!termino.trim()) {
      return []
    }

    try {
      const response = await $fetch('/api/proveedores', {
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
      console.error('Error al buscar proveedores:', err)
      return []
    }
  }

  const crearProveedor = async (datosProveedor: CrearProveedorRequest) => {
    loadingProveedores.value = true
    errorProveedores.value = null

    try {
      const response = await $fetch('/api/proveedores', {
        method: 'POST',
        body: datosProveedor
      })

      if (response.success) {
        await obtenerProveedores()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear el proveedor')
      }
    } catch (err: any) {
      errorProveedores.value = err.message || 'Error al crear el proveedor'
      throw err
    } finally {
      loadingProveedores.value = false
    }
  }

  // ============================================
  // MÉTODOS CRUD - CONCEPTOS DE EGRESOS
  // ============================================
  const obtenerConceptosEgresos = async (nuevosFiltros?: FiltrosConceptoEgreso, nuevaPaginacion?: Partial<PaginacionConceptoEgreso>) => {
    loadingConceptosEgresos.value = true
    errorConceptosEgresos.value = null

    try {
      if (nuevosFiltros) {
        filtrosConceptosEgresos.value = { ...filtrosConceptosEgresos.value, ...nuevosFiltros }
      }
      if (nuevaPaginacion) {
        paginacionConceptosEgresos.value = { ...paginacionConceptosEgresos.value, ...nuevaPaginacion }
      }

      const query: any = {
        page: paginacionConceptosEgresos.value.page,
        limit: paginacionConceptosEgresos.value.limit
      }

      Object.entries(filtrosConceptosEgresos.value).forEach(([key, value]) => {
        if (value !== undefined && value !== null && value !== '') {
          query[key] = value
        }
      })

      const response = await $fetch('/api/conceptos-egresos', { query })

      if (response.success) {
        conceptosEgresos.value = response.data || []
        paginacionConceptosEgresos.value.total = response.total || 0
        paginacionConceptosEgresos.value.totalPages = Math.ceil((response.total || 0) / paginacionConceptosEgresos.value.limit)
      } else {
        throw new Error(response.message || 'Error al obtener conceptos de egresos')
      }
    } catch (err: any) {
      errorConceptosEgresos.value = err.message || 'Error al obtener conceptos de egresos'
      conceptosEgresos.value = []
      paginacionConceptosEgresos.value.total = 0
    } finally {
      loadingConceptosEgresos.value = false
    }
  }

  const crearConceptoEgreso = async (datosConcepto: CrearConceptoEgresoRequest) => {
    loadingConceptosEgresos.value = true
    errorConceptosEgresos.value = null

    try {
      const response = await $fetch('/api/conceptos-egresos', {
        method: 'POST',
        body: datosConcepto
      })

      if (response.success) {
        await obtenerConceptosEgresos()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear el concepto de egreso')
      }
    } catch (err: any) {
      errorConceptosEgresos.value = err.message || 'Error al crear el concepto de egreso'
      throw err
    } finally {
      loadingConceptosEgresos.value = false
    }
  }

  const eliminarConceptoEgreso = async (id: string) => {
    loadingConceptosEgresos.value = true
    errorConceptosEgresos.value = null

    try {
      const response = await $fetch(`/api/conceptos-egresos/${id}`, {
        method: 'DELETE'
      }) as ConceptoEgresoResponse

      if (response.success) {
        await obtenerConceptosEgresos()
        return true
      } else {
        throw new Error(response.message || 'Error al eliminar concepto de egreso')
      }
    } catch (err: any) {
      errorConceptosEgresos.value = err.message || 'Error al eliminar concepto de egreso'
      throw err
    } finally {
      loadingConceptosEgresos.value = false
    }
  }

  // ============================================
  // MÉTODOS CRUD - PAGOS
  // ============================================
  const obtenerPagosEgreso = async (idEgreso: string) => {
    loadingPagos.value = true
    errorPagos.value = null

    try {
      const response = await $fetch(`/api/egresos/${idEgreso}/pagos`)

      if (response.success) {
        pagosEgreso.value = response.data || []
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener pagos del egreso')
      }
    } catch (err: any) {
      errorPagos.value = err.message || 'Error al obtener pagos del egreso'
      pagosEgreso.value = []
      return []
    } finally {
      loadingPagos.value = false
    }
  }

  const crearPagoEgreso = async (idEgreso: string, datosPago: CrearPagoEgresoRequest) => {
    loadingPagos.value = true
    errorPagos.value = null

    try {
      const response = await $fetch(`/api/egresos/${idEgreso}/pagos`, {
        method: 'POST',
        body: datosPago
      })

      if (response.success) {
        await obtenerPagosEgreso(idEgreso)
        await obtenerEgreso(idEgreso) // Actualizar el egreso para reflejar el nuevo estado
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear el pago')
      }
    } catch (err: any) {
      errorPagos.value = err.message || 'Error al crear el pago'
      throw err
    } finally {
      loadingPagos.value = false
    }
  }

  // ============================================
  // MÉTODOS DE PAGINACIÓN
  // ============================================
  const irAPaginaEgresos = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginasEgresos.value) {
      await obtenerEgresos({}, { page: pagina })
    }
  }

  const irAPaginaProveedores = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginasProveedores.value) {
      await obtenerProveedores({}, { page: pagina })
    }
  }

  const irAPaginaConceptosEgresos = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginasConceptosEgresos.value) {
      await obtenerConceptosEgresos({}, { page: pagina })
    }
  }

  // ============================================
  // MÉTODOS DE FILTRADO
  // ============================================
  const aplicarFiltrosEgresos = async (nuevosFiltros: FiltrosEgreso) => {
    await obtenerEgresos(nuevosFiltros, { page: 1 })
  }

  const limpiarFiltrosEgresos = async () => {
    filtrosEgresos.value = {}
    await obtenerEgresos({}, { page: 1 })
  }

  const aplicarFiltrosProveedores = async (nuevosFiltros: FiltrosProveedor) => {
    await obtenerProveedores(nuevosFiltros, { page: 1 })
  }

  const limpiarFiltrosProveedores = async () => {
    filtrosProveedores.value = {}
    await obtenerProveedores({}, { page: 1 })
  }

  // ============================================
  // MÉTODOS DE CÁLCULO
  // ============================================
  const calcularIgv = (subtotal: number): number => {
    return subtotal * 0.18
  }

  const calcularTotal = (subtotal: number, igv: number): number => {
    return subtotal + igv
  }

  const calcularSubtotalDetalle = (cantidad: number, precio: number): number => {
    return cantidad * precio
  }

  const calcularTotalDetalle = (cantidad: number, precio: number): number => {
    const subtotal = calcularSubtotalDetalle(cantidad, precio)
    const igv = calcularIgv(subtotal)
    return calcularTotal(subtotal, igv)
  }

  // ============================================
  // MÉTODOS DE VALIDACIÓN
  // ============================================
  const validarDocumentoProveedor = (tipoDocumento: string, numeroDocumento: string): { valido: boolean; mensaje?: string } => {
    if (!numeroDocumento) {
      return { valido: false, mensaje: 'El número de documento es requerido' }
    }

    switch (tipoDocumento) {
      case 'DNI':
        if (numeroDocumento.length !== 8 || !/^\d+$/.test(numeroDocumento)) {
          return { valido: false, mensaje: 'El DNI debe tener 8 dígitos' }
        }
        break
      case 'RUC':
        if (numeroDocumento.length !== 11 || !/^\d+$/.test(numeroDocumento)) {
          return { valido: false, mensaje: 'El RUC debe tener 11 dígitos' }
        }
        break
      case 'CE':
        if (numeroDocumento.length < 8 || numeroDocumento.length > 12) {
          return { valido: false, mensaje: 'El CE debe tener entre 8 y 12 caracteres' }
        }
        break
      default:
        return { valido: false, mensaje: 'Tipo de documento no válido' }
    }

    return { valido: true }
  }

  const validarSerieNumero = (serie: string, numero: string): { valido: boolean; mensaje?: string } => {
    if (!serie || !numero) {
      return { valido: false, mensaje: 'Serie y número son requeridos' }
    }

    if (serie.length < 1 || serie.length > 4) {
      return { valido: false, mensaje: 'La serie debe tener entre 1 y 4 caracteres' }
    }

    if (numero.length < 1 || numero.length > 8) {
      return { valido: false, mensaje: 'El número debe tener entre 1 y 8 caracteres' }
    }

    return { valido: true }
  }

  // ============================================
  // MÉTODOS DE UTILIDAD
  // ============================================
  const formatearMoneda = (monto: number, moneda: TipoMoneda = TipoMoneda.PEN) => {
    const simbolos = {
      [TipoMoneda.PEN]: 'S/',
      [TipoMoneda.USD]: '$',
      [TipoMoneda.EUR]: '€'
    }

    return `${simbolos[moneda]} ${new Intl.NumberFormat('es-PE', {
      minimumFractionDigits: 2,
      maximumFractionDigits: 2
    }).format(monto || 0)}`
  }

  const obtenerColorEstadoEgreso = (estado: EstadoEgreso) => {
    const colores = {
      [EstadoEgreso.PENDIENTE]: 'bg-yellow-100 text-yellow-800',
      [EstadoEgreso.PAGADO]: 'bg-green-100 text-green-800',
      [EstadoEgreso.PARCIAL]: 'bg-blue-100 text-blue-800',
      [EstadoEgreso.ANULADO]: 'bg-red-100 text-red-800'
    }
    return colores[estado] || 'bg-gray-100 text-gray-800'
  }

  const obtenerTextoEstadoEgreso = (estado: EstadoEgreso) => {
    const textos = {
      [EstadoEgreso.PENDIENTE]: 'Pendiente',
      [EstadoEgreso.PAGADO]: 'Pagado',
      [EstadoEgreso.PARCIAL]: 'Pago Parcial',
      [EstadoEgreso.ANULADO]: 'Anulado'
    }
    return textos[estado] || 'Desconocido'
  }

  const obtenerColorTipoDocumento = (tipoDocumento: string) => {
    const map: Record<string, string> = {
      '01': 'bg-blue-100 text-blue-800', // FACTURA
      '03': 'bg-green-100 text-green-800', // BOLETA
      '02': 'bg-purple-100 text-purple-800', // RECIBO HONORARIOS
      '00': 'bg-orange-100 text-orange-800' // PLANILLA MOVILIDAD
    }
    return map[tipoDocumento] || 'bg-gray-100 text-gray-800'
  }

  const obtenerSiguienteNumeroEgreso = async (tipoDocumento: string) => {
  try {
    const response = await $fetch('/api/egresos/siguiente-numero', {
      query: {
        tipo_documento: tipoDocumento
      }
    })

    if (response.success) {
      return response.data
    } else {
      throw new Error(response.message || 'Error al obtener siguiente número')
    }
  } catch (err: any) {
    throw new Error(err.message || 'Error al obtener siguiente número')
  }
}

  // ============================================
  // MÉTODOS CRUD - SOLICITUDES
  // ============================================
  const obtenerSolicitudes = async (filtros?: any) => {
    loadingSolicitudes.value = true
    errorSolicitudes.value = null

    try {
      const query: any = {
        page: paginacionSolicitudes.value.page,
        limit: paginacionSolicitudes.value.limit,
        ...filtros
      }

      const response = await $fetch('/api/egresos/solicitudes', { query })

      if (response.success) {
        solicitudes.value = response.data || []
        paginacionSolicitudes.value.total = response.total || 0
        paginacionSolicitudes.value.totalPages = response.totalPages || 0
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener solicitudes')
      }
    } catch (err: any) {
      errorSolicitudes.value = err.message || 'Error al obtener solicitudes'
      solicitudes.value = []
      return []
    } finally {
      loadingSolicitudes.value = false
    }
  }

  const obtenerSolicitud = async (id: string) => {
    loadingSolicitudes.value = true
    errorSolicitudes.value = null

    try {
      const response = await $fetch(`/api/egresos/solicitudes/${id}`)

      if (response.success) {
        solicitudActual.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener solicitud')
      }
    } catch (err: any) {
      errorSolicitudes.value = err.message || 'Error al obtener solicitud'
      return null
    } finally {
      loadingSolicitudes.value = false
    }
  }

  const crearSolicitud = async (datosSolicitud: any) => {
    loadingSolicitudes.value = true
    errorSolicitudes.value = null

    try {
      const response = await $fetch('/api/egresos/solicitudes', {
        method: 'POST',
        body: datosSolicitud
      })

      if (response.success) {
        await obtenerSolicitudes()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear solicitud')
      }
    } catch (err: any) {
      errorSolicitudes.value = err.message || 'Error al crear solicitud'
      throw err
    } finally {
      loadingSolicitudes.value = false
    }
  }

  const actualizarSolicitud = async (id: string, datos: any) => {
    loadingSolicitudes.value = true
    errorSolicitudes.value = null

    try {
      const response = await $fetch(`/api/egresos/solicitudes/${id}`, {
        method: 'PUT',
        body: datos
      })

      if (response.success) {
        await obtenerSolicitudes()
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar solicitud')
      }
    } catch (err: any) {
      errorSolicitudes.value = err.message || 'Error al actualizar solicitud'
      throw err
    } finally {
      loadingSolicitudes.value = false
    }
  }

  const aprobarSolicitud = async (id: string, aprobadoPor: string) => {
    loadingSolicitudes.value = true
    errorSolicitudes.value = null

    try {
      const response = await $fetch(`/api/egresos/solicitudes/${id}/aprobar`, {
        method: 'POST',
        body: { aprobado_por: aprobadoPor }
      })

      if (response.success) {
        await obtenerSolicitudes()
        return response.data
      } else {
        throw new Error(response.message || 'Error al aprobar solicitud')
      }
    } catch (err: any) {
      errorSolicitudes.value = err.message || 'Error al aprobar solicitud'
      throw err
    } finally {
      loadingSolicitudes.value = false
    }
  }

  const rechazarSolicitud = async (id: string, rechazadoPor: string, motivo: string) => {
    loadingSolicitudes.value = true
    errorSolicitudes.value = null

    try {
      const response = await $fetch(`/api/egresos/solicitudes/${id}/rechazar`, {
        method: 'POST',
        body: { 
          rechazado_por: rechazadoPor,
          motivo_rechazo: motivo
        }
      })

      if (response.success) {
        await obtenerSolicitudes()
        return response.data
      } else {
        throw new Error(response.message || 'Error al rechazar solicitud')
      }
    } catch (err: any) {
      errorSolicitudes.value = err.message || 'Error al rechazar solicitud'
      throw err
    } finally {
      loadingSolicitudes.value = false
    }
  }

  // ============================================
  // MÉTODOS DE LIMPIEZA
  // ============================================
  const limpiarEstadoEgresos = () => {
    egresos.value = []
    egresoActual.value = null
    errorEgresos.value = null
    paginacionEgresos.value = { page: 1, limit: 20, total: 0, totalPages: 0 }
    filtrosEgresos.value = {}
  }

  const limpiarEstadoProveedores = () => {
    proveedores.value = []
    proveedorActual.value = null
    errorProveedores.value = null
    paginacionProveedores.value = { page: 1, limit: 20, total: 0, totalPages: 0 }
    filtrosProveedores.value = {}
  }

  const limpiarEstadoConceptosEgresos = () => {
    conceptosEgresos.value = []
    conceptoEgresoActual.value = null
    errorConceptosEgresos.value = null
    paginacionConceptosEgresos.value = { page: 1, limit: 20, total: 0, totalPages: 0 }
    filtrosConceptosEgresos.value = {}
  }

  const limpiarTodoElEstado = () => {
    limpiarEstadoEgresos()
    limpiarEstadoProveedores()
    limpiarEstadoConceptosEgresos()
    pagosEgreso.value = []
    errorPagos.value = null
  }

  // ============================================
  // RETURN DEL COMPOSABLE
  // ============================================
  return {
    // Estado - Egresos
    egresos: readonly(egresos),
    egresoActual: readonly(egresoActual),
    loadingEgresos: readonly(loadingEgresos),
    errorEgresos: readonly(errorEgresos),
    paginacionEgresos: readonly(paginacionEgresos),
    filtrosEgresos: readonly(filtrosEgresos),

    // Estado - Solicitudes
    solicitudes: readonly(solicitudes),
    solicitudActual: readonly(solicitudActual),
    loadingSolicitudes: readonly(loadingSolicitudes),
    errorSolicitudes: readonly(errorSolicitudes),
    paginacionSolicitudes: readonly(paginacionSolicitudes),

    // Estado - Proveedores
    proveedores: readonly(proveedores),
    proveedorActual: readonly(proveedorActual),
    loadingProveedores: readonly(loadingProveedores),
    errorProveedores: readonly(errorProveedores),
    paginacionProveedores: readonly(paginacionProveedores),
    filtrosProveedores: readonly(filtrosProveedores),

    // Estado - Conceptos de Egresos
    conceptosEgresos: readonly(conceptosEgresos),
    conceptoEgresoActual: readonly(conceptoEgresoActual),
    loadingConceptosEgresos: readonly(loadingConceptosEgresos),
    errorConceptosEgresos: readonly(errorConceptosEgresos),
    paginacionConceptosEgresos: readonly(paginacionConceptosEgresos),
    filtrosConceptosEgresos: readonly(filtrosConceptosEgresos),

    // Estado - Pagos
    pagosEgreso: readonly(pagosEgreso),
    loadingPagos: readonly(loadingPagos),
    errorPagos: readonly(errorPagos),

    // Computed - Egresos
    totalPaginasEgresos,
    hayEgresos,
    // egresosPendientes, // Comentado porque depende del campo 'estado' que no existe
    // egresosPagados, // Comentado porque depende del campo 'estado' que no existe
    // egresosVencidos, // Comentado porque depende del campo 'estado' que no existe
    totalEgresos,
    totalPagado,
    totalPendiente,

    // Computed - Proveedores
    totalPaginasProveedores,
    hayProveedores,
    proveedoresPersonas,
    proveedoresEmpresas,

    // Computed - Conceptos de Egresos
    totalPaginasConceptosEgresos,
    hayConceptosEgresos,
    conceptosEgresosPorTipo,

    // Métodos CRUD - Egresos
    obtenerEgresos,
    obtenerEgreso,
    crearEgreso,
    actualizarEgreso,
    eliminarEgreso,
    obtenerSiguienteNumeroEgreso,

    // Métodos CRUD - Proveedores
    obtenerProveedores,
    buscarProveedores,
    crearProveedor,

    // Métodos CRUD - Conceptos de Egresos
    obtenerConceptosEgresos,
    crearConceptoEgreso,
    eliminarConceptoEgreso,

    // Métodos CRUD - Pagos
    obtenerPagosEgreso,
    crearPagoEgreso,

    // Métodos CRUD - Solicitudes
    obtenerSolicitudes,
    obtenerSolicitud,
    crearSolicitud,
    actualizarSolicitud,
    aprobarSolicitud,
    rechazarSolicitud,

    // Métodos de paginación
    irAPaginaEgresos,
    irAPaginaProveedores,
    irAPaginaConceptosEgresos,

    // Métodos de filtrado
    aplicarFiltrosEgresos,
    limpiarFiltrosEgresos,
    aplicarFiltrosProveedores,
    limpiarFiltrosProveedores,

    // Métodos de cálculo
    calcularIgv,
    calcularTotal,
    calcularSubtotalDetalle,
    calcularTotalDetalle,

    // Métodos de validación
    validarDocumentoProveedor,
    validarSerieNumero,

    // Métodos de utilidad
    formatearMoneda,
    obtenerColorEstadoEgreso,
    obtenerTextoEstadoEgreso,
    obtenerColorTipoDocumento,

    // Métodos de limpieza
    limpiarEstadoEgresos,
    limpiarEstadoProveedores,
    limpiarEstadoConceptosEgresos,
    limpiarTodoElEstado
  }
}