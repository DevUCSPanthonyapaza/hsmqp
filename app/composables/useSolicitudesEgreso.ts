import { ref, computed, readonly } from 'vue'

// ============================================
// TIPOS E INTERFACES
// ============================================

export interface SolicitudEgreso {
  id: string
  codigo: string
  solicitante_id: string
  proveedor_id?: string
  tipo_gasto: string
  categoria: string
  descripcion: string
  monto_total: number
  moneda: string
  tipo_cambio: number
  justificacion?: string
  urgencia: 'baja' | 'normal' | 'alta' | 'urgente'
  fecha_requerida?: string
  metodo_pago: string
  estado: 'borrador' | 'pendiente' | 'en_revision' | 'aprobado' | 'rechazado' | 'pagado' | 'convertido'
  paso_actual: number
  aprobado_por?: string
  fecha_aprobacion?: string
  rechazado_por?: string
  fecha_rechazo?: string
  motivo_rechazo?: string
  created_at: string
  updated_at: string
  created_by?: string
  // Campos de JOIN (opcionales)
  solicitante_nombre?: string
  proveedor_nombre?: string
  aprobado_por_nombre?: string
  rechazado_por_nombre?: string
  creado_por_nombre?: string
  documentos?: DocumentoSolicitud[]
}

export interface DocumentoSolicitud {
  id: string
  solicitud_id: string
  nombre_archivo: string
  ruta_archivo: string
  tipo_mime?: string
  tamano_bytes?: number
  created_at?: string
}

export interface CrearSolicitudRequest {
  solicitante_id: string
  // ELIMINAR: solicitante_nombre: string
  proveedor_id?: string
  // ELIMINAR: proveedor_nombre?: string
  tipo_gasto: string
  categoria: string
  descripcion: string
  monto_total: number
  moneda?: string
  tipo_cambio?: number
  justificacion?: string
  urgencia?: 'baja' | 'normal' | 'alta' | 'urgente'
  fecha_requerida?: string
  metodo_pago?: string
  created_by?: string
  documentos?: Array<{
    nombre_archivo: string
    ruta_archivo: string
    tipo_mime?: string
    tamano_bytes?: number
  }>
}

export interface ActualizarSolicitudRequest extends Partial<CrearSolicitudRequest> {
  estado?: 'borrador' | 'pendiente' | 'en_revision'
  paso_actual?: number
}

export interface FiltrosSolicitudes {
  estado?: string
  urgencia?: string
  categoria?: string
  solicitante_id?: string
  search?: string
  fecha_desde?: string
  fecha_hasta?: string
}

export interface PaginacionSolicitudes {
  page: number
  limit: number
  total: number
  totalPages: number
}

interface ApiResponse<T> {
  success: boolean
  message: string
  data?: T
  total?: number
  page?: number
  limit?: number
  totalPages?: number
  error?: string
}

// ============================================
// COMPOSABLE
// ============================================

export const useSolicitudesEgreso = () => {
  // Estado reactivo
  const solicitudes = ref<SolicitudEgreso[]>([])
  const solicitudActual = ref<SolicitudEgreso | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  
  const paginacion = ref<PaginacionSolicitudes>({
    page: 1,
    limit: 20,
    total: 0,
    totalPages: 0
  })
  
  const filtros = ref<FiltrosSolicitudes>({})

  // Computed
  const haySolicitudes = computed(() => solicitudes.value.length > 0)
  const totalPaginas = computed(() => paginacion.value.totalPages)
  
  const solicitudesPorEstado = computed(() => {
    return (estado: string) => solicitudes.value.filter(s => s.estado === estado)
  })

  // ============================================
  // MÉTODOS CRUD
  // ============================================

  /**
   * Listar solicitudes con filtros y paginación
   */
  const listarSolicitudes = async (nuevosFiltros?: FiltrosSolicitudes, nuevaPaginacion?: Partial<PaginacionSolicitudes>) => {
    loading.value = true
    error.value = null

    try {
      if (nuevosFiltros) {
        filtros.value = { ...filtros.value, ...nuevosFiltros }
      }
      if (nuevaPaginacion) {
        paginacion.value = { ...paginacion.value, ...nuevaPaginacion }
      }

      const query: any = {
        page: paginacion.value.page,
        limit: paginacion.value.limit
      }

      Object.entries(filtros.value).forEach(([key, value]) => {
        if (value !== undefined && value !== null && value !== '') {
          query[key] = value
        }
      })

      const response = await $fetch<ApiResponse<SolicitudEgreso[]>>('/api/egresos/solicitudes', { query })

      if (response.success) {
        solicitudes.value = (response.data || []).map(solicitud => ({
    ...solicitud,
    monto_total: Number(solicitud.monto_total) || 0,
    tipo_cambio: Number(solicitud.tipo_cambio) || 1
  }))
        paginacion.value.total = response.total || 0
        paginacion.value.totalPages = response.totalPages || 0
      } else {
        throw new Error(response.message || 'Error al obtener solicitudes')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener solicitudes'
      solicitudes.value = []
      paginacion.value.total = 0
    } finally {
      loading.value = false
    }
  }

  /**
   * Obtener solicitud por ID
   */
  const obtenerSolicitud = async (id: string) => {
    loading.value = true
    error.value = null
    solicitudActual.value = null

    try {
      const response = await $fetch<ApiResponse<SolicitudEgreso>>(`/api/egresos/solicitudes/${id}`)

      if (response.success) {
        console.log('Solicitud obtenida:', response.data)
        solicitudActual.value = response.data || null
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener la solicitud')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener la solicitud'
      return null
    } finally {
      loading.value = false
    }
  }

  /**
   * Crear nueva solicitud
   */
  const crearSolicitud = async (datos: CrearSolicitudRequest) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<ApiResponse<SolicitudEgreso>>('/api/egresos/solicitudes', {
        method: 'POST',
        body: datos
      })

      if (response.success) {
        // Actualizar lista solo si estamos en la primera página
        if (paginacion.value.page === 1) {
          await listarSolicitudes()
        }
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear la solicitud')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear la solicitud'
      throw err
    } finally {
      loading.value = false
    }
  }

  /**
   * Actualizar solicitud existente
   */
  const actualizarSolicitud = async (id: string, datos: ActualizarSolicitudRequest) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<ApiResponse<SolicitudEgreso>>(`/api/egresos/solicitudes/${id}`, {
        method: 'PUT',
        body: datos
      })

      if (response.success) {
        if (solicitudActual.value && solicitudActual.value.id === id) {
          solicitudActual.value = response.data || null
        }
        await listarSolicitudes()
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar la solicitud')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar la solicitud'
      throw err
    } finally {
      loading.value = false
    }
  }

  /**
   * Aprobar solicitud (solo mayordomos)
   */
  // En los métodos aprobarSolicitud y rechazarSolicitud, cambia:
const aprobarSolicitud = async (id: string, aprobadoPor: string) => {
  loading.value = true
  error.value = null

  try {
    const response = await $fetch<ApiResponse<SolicitudEgreso>>(`/api/egresos/solicitudes/${id}/aprobar`, {
      method: 'POST',
      body: { aprobado_por: aprobadoPor }
    })

    if (response.success) {
      // Recargar la lista completa
      await listarSolicitudes()
      return response.data
    } else {
      throw new Error(response.message || 'Error al aprobar la solicitud')
    }
  } catch (err: any) {
    error.value = err.message || 'Error al aprobar la solicitud'
    throw err
  } finally {
    loading.value = false
  }
}

const rechazarSolicitud = async (id: string, rechazadoPor: string, motivoRechazo: string) => {
  loading.value = true
  error.value = null

  try {
    const response = await $fetch<ApiResponse<SolicitudEgreso>>(`/api/egresos/solicitudes/${id}/rechazar`, {
      method: 'POST',
      body: {
        rechazado_por: rechazadoPor,
        motivo_rechazo: motivoRechazo
      }
    })

    if (response.success) {
      // Recargar la lista completa
      await listarSolicitudes()
      return response.data
    } else {
      throw new Error(response.message || 'Error al rechazar la solicitud')
    }
  } catch (err: any) {
    error.value = err.message || 'Error al rechazar la solicitud'
    throw err
  } finally {
    loading.value = false
  }
}

  /**
   * Convertir solicitud aprobada a egreso
   */
  const convertirAEgreso = async (id: string, usuarioId: string, datosAdicionales?: any) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<ApiResponse<any>>(`/api/egresos/solicitudes/${id}/convertir-a-egreso`, {
        method: 'POST',
        body: {
          usuario_id: usuarioId,
          ...datosAdicionales
        }
      })

      if (response.success) {
        if (solicitudActual.value && solicitudActual.value.id === id) {
          await obtenerSolicitud(id)
        }
        await listarSolicitudes()
        return response.data
      } else {
        throw new Error(response.message || 'Error al convertir la solicitud a egreso')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al convertir la solicitud a egreso'
      throw err
    } finally {
      loading.value = false
    }
  }

  // ============================================
  // MÉTODOS DE UTILIDAD
  // ============================================

  /**
   * Cambiar de página
   */
  const cambiarPagina = async (pagina: number) => {
    paginacion.value.page = pagina
    await listarSolicitudes()
  }

  /**
   * Aplicar filtros
   */
  const aplicarFiltros = async (nuevosFiltros: FiltrosSolicitudes) => {
    paginacion.value.page = 1 // Reset a la primera página
    await listarSolicitudes(nuevosFiltros)
  }

  /**
   * Limpiar filtros
   */
  const limpiarFiltros = async () => {
    filtros.value = {}
    paginacion.value.page = 1
    await listarSolicitudes()
  }

  /**
   * Resetear estado
   */
  const resetearEstado = () => {
    solicitudes.value = []
    solicitudActual.value = null
    loading.value = false
    error.value = null
    paginacion.value = {
      page: 1,
      limit: 20,
      total: 0,
      totalPages: 0
    }
    filtros.value = {}
  }

  // ============================================
  // RETURN
  // ============================================

  return {
    // Estado
    solicitudes: readonly(solicitudes),
    solicitudActual: readonly(solicitudActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    filtros: readonly(filtros),

    // Computed
    haySolicitudes,
    totalPaginas,
    solicitudesPorEstado,

    // Métodos CRUD
    listarSolicitudes,
    obtenerSolicitud,
    crearSolicitud,
    actualizarSolicitud,
    aprobarSolicitud,
    rechazarSolicitud,
    convertirAEgreso,

    // Utilidades
    cambiarPagina,
    aplicarFiltros,
    limpiarFiltros,
    resetearEstado
  }
}
