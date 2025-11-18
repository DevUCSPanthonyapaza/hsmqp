// composables/useEventos.ts - ACTUALIZADO
import { ref, computed } from 'vue'

// Interfaces actualizadas para coincidir con la BD real
interface Evento {
  id: string
  codigo_tipo_evento: string
  tipo_evento: string
  asunto: string
  descripcion: string
  fecha: string
  inicio: string
  finalizado: string
  lugar: string
  organizado_por: string
  requiere_registro: boolean
  es_publico: boolean
  capacidad_maxima: number
  codigo_acceso: string
  estado: string
  asistentes_confirmados?: number
  salon_id?: string
  imagen_evento?: string
}

interface Salon {
  id: string
  codigo: string
  nombre: string
  descripcion: string
  capacidad: number
  ubicacion: string
  caracteristicas: any
  equipamiento: any
  costo_alquiler: number
  disponible: boolean
  requiere_aprobacion: boolean
  imagen: string
  estado: string
  created_at: string
  updated_at: string
}

interface Hermano {
  id: string
  nombre_completo: string
  email: string
  cargo: string
  foto_perfil: string
  activo: boolean
  rol: string
  descripcion_rol: string
}

interface Attendee {
  id: string
  name: string
  role: string
  confirmedAt: string
  colegiado_id: string
}

interface EventoDetallado extends Evento {
  title: string
  fullDescription: string
  location: string
  locationType: string
  organizer: {
    name: string
    role: string
  }
  category: string
  code: string
  attendees: number
  attendeesList: Attendee[]
  requirements: string[]
  startTime: string
  endTime: string
  status: 'confirmed' | 'pending' | 'cancelled'
  capacity: number
}

interface ApiResponse<T = any> {
  success: boolean
  data: T
  message?: string
}

export const useEventos = () => {
  // Estado reactivo
  const eventos = ref<Evento[]>([])
  const eventoActual = ref<EventoDetallado | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  
  // Asistencias
  const asistencias = ref<Attendee[]>([])
  const loadingAsistencias = ref(false)

  // Tipos de evento
  const tiposEvento = ref<any[]>([])
  const loadingTiposEvento = ref(false)

  // Salones
  const salones = ref<Salon[]>([])
  const loadingSalones = ref(false)

  // Hermanos (responsables)
  const hermanos = ref<Hermano[]>([])
  const loadingHermanos = ref(false)

  // Estados para solicitudes
  const solicitudes = ref<any[]>([])
  const loadingSolicitudes = ref(false)

  // ============================================
  // MÉTODOS PRINCIPALES - CONECTADOS AL BACKEND REAL
  // ============================================

  const obtenerEventos = async (filtros?: any): Promise<any> => {
    loading.value = true
    error.value = null

    try {
      const query: any = { ...filtros }
      const response = await $fetch<any>('/api/eventos', { 
        method: 'GET',
        query 
      })

      if (response.success) {
        eventos.value = response.data || []
        return response
      } else {
        eventos.value = []
        return { 
          success: false, 
          data: [], 
          message: response.message || 'Error al obtener eventos' 
        }
      }
    } catch (err: any) {
      const errorMsg = err.message || 'Error al obtener eventos'
      error.value = errorMsg
      eventos.value = []
      return { 
        success: false, 
        data: [], 
        message: errorMsg 
      }
    } finally {
      loading.value = false
    }
  }

  // ============================================
  // MÉTODOS CRUD - Evento
  // ============================================
  const obtenerEvento = async (id: string): Promise<EventoDetallado | null> => {
    if (!id?.trim()) {
      error.value = 'ID de evento requerido'
      return null
    }

    loading.value = true
    error.value = null

    try {
      const response = await $fetch<any>(`/api/eventos/${id}`)

      if (response.success) {
        // Transformar los datos del backend al formato que espera el frontend
        const eventoTransformado: EventoDetallado = {
          ...response.data,
          // Asegurar que los campos requeridos existan
          attendees: response.data.attendees || 0,
          attendeesList: response.data.attendeesList || [],
          requirements: response.data.requirements || [],
          status: mapEstadoToStatus(response.data.status),
          capacity: response.data.capacity || response.data.capacidad_maxima || 0
        }
        
        eventoActual.value = eventoTransformado
        return eventoTransformado
      } else {
        error.value = response.message || 'Error al obtener evento'
        return null
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener evento'
      return null
    } finally {
      loading.value = false
    }
  }

    const crearEvento = async (datosEvento: any): Promise<ApiResponse> => {
    loading.value = true
    error.value = null

    try {
      // Validar datos requeridos
      if (!datosEvento.asunto?.trim() || !datosEvento.fecha) {
        throw new Error('Asunto y fecha son requeridos')
      }

      const datosParaBackend = {
        codigo_tipo_evento: datosEvento.tipo_evento_id || datosEvento.codigo_tipo_evento,
        asunto: datosEvento.asunto,
        descripcion: datosEvento.descripcion,
        fecha: datosEvento.fecha,
        inicio: datosEvento.inicio,
        fin: datosEvento.fin,
        salon_id: datosEvento.salon_id,
        responsable_id: datosEvento.responsable_id,
        requiere_asistencia: datosEvento.requiere_asistencia,
        es_publico: datosEvento.es_publico,
        capacidad_maxima: datosEvento.capacidad_maxima,
        codigo_acceso: datosEvento.codigo_acceso
      }

      const response = await $fetch<ApiResponse<Evento>>('/api/eventos', {
        method: 'POST',
        body: datosParaBackend
      })
      
      if (response.success) {
        await obtenerEventos() // Recargar lista
        return response
      } else {
        throw new Error(response.message || 'Error al crear evento')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear evento'
      return { 
        success: false, 
        data: null, 
        message: error.value 
      }
    } finally {
      loading.value = false
    }
  }

  const actualizarEvento = async (id: string, datosEvento: any): Promise<ApiResponse> => {
    if (!id?.trim()) {
      error.value = 'ID de evento requerido'
      return { success: false, data: null, message: error.value }
    }

    loading.value = true
    error.value = null

    try {
      const response = await $fetch<ApiResponse<Evento>>(`/api/eventos/${id}`, {
        method: 'PUT',
        body: datosEvento
      })

      if (response.success) {
        await obtenerEventos() // Recargar lista
        return response
      } else {
        throw new Error(response.message || 'Error al actualizar evento')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar evento'
      return { 
        success: false, 
        data: null, 
        message: error.value 
      }
    } finally {
      loading.value = false
    }
  }

  const eliminarEvento = async (id: string): Promise<ApiResponse> => {
    if (!id?.trim()) {
      error.value = 'ID de evento requerido'
      return { success: false, data: null, message: error.value }
    }

    loading.value = true
    error.value = null

    try {
      const response = await $fetch<ApiResponse>(`/api/eventos/${id}`, {
        method: 'DELETE'
      })

      if (response.success) {
        await obtenerEventos() // Recargar lista
        return response
      } else {
        throw new Error(response.message || 'Error al eliminar evento')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar evento'
      return { 
        success: false, 
        data: null, 
        message: error.value 
      }
    } finally {
      loading.value = false
    }
  }

  const obtenerAsistencias = async (eventoId: string): Promise<Attendee[]> => {
    if (!eventoId?.trim()) {
      console.error('ID de evento requerido')
      asistencias.value = []
      return []
    }

    loadingAsistencias.value = true

    try {
      // Las asistencias ahora vienen incluidas en el endpoint del evento
      if (eventoActual.value && eventoActual.value.id === eventoId) {
        asistencias.value = eventoActual.value.attendeesList
        return eventoActual.value.attendeesList
      } else {
        // Si no tenemos el evento actual, obtenerlo primero
        await obtenerEvento(eventoId)
        asistencias.value = eventoActual.value?.attendeesList || []
        return eventoActual.value?.attendeesList || []
      }
    } catch (err: any) {
      console.error('Error al obtener asistencias:', err)
      asistencias.value = []
      return []
    } finally {
      loadingAsistencias.value = false
    }
  }

  const registrarAsistenciaQR = async (codigoQR: string, eventoId: string): Promise<any> => {
    if (!codigoQR?.trim() || !eventoId?.trim()) {
      return {
        success: false,
        data: null,
        message: 'Código QR y ID de evento son requeridos'
      }
    }

    loadingAsistencias.value = true

    try {
      // Simular decodificación QR - en producción esto vendría del scanner
      const hermanoId = await decodificarQR(codigoQR)
      
      const response = await $fetch<any>('/api/eventos/asistencias', {
        method: 'POST',
        body: {
          evento_id: eventoId,
          hermano_id: hermanoId,
          metodo_registro: 'qr'
        }
      })

      if (response.success) {
        // Recargar el evento para obtener datos actualizados
        await obtenerEvento(eventoId)
      }
      
      return response
    } catch (err: any) {
      console.error('Error al registrar asistencia QR:', err)
      return {
        success: false,
        data: null,
        message: err.message || 'Error al registrar asistencia'
      }
    } finally {
      loadingAsistencias.value = false
    }
  }

  // ============================================
  // MÉTODOS - TIPOS DE EVENTO
  // ============================================

  // En el método obtenerTiposEvento, actualizar para usar el endpoint real:
  const obtenerTiposEvento = async () => {
    loadingTiposEvento.value = true

    try {
      // Usar el endpoint real
      const response = await $fetch('/api/eventos/tipos', {
        query: { estado: 'ACTIVO' }
      })
      
      if (response && response.success) {
        tiposEvento.value = response.data
        return response.data
      } else {
        throw new Error(response?.message || 'Error al obtener tipos de evento')
      }
    } catch (err: any) {
      console.error('Error al obtener tipos de evento:', err)
      // Fallback a datos de ejemplo
      const tiposEjemplo = [
        { 
          codigo_evento: 'CONF', 
          tipo_evento: 'Conferencia', 
          estado: 'ACTIVO',
          color: 'blue',
          icono: 'school',
          requiere_aprobacion: false,
          permite_invitados: true
        },
        { 
          codigo_evento: 'REUN', 
          tipo_evento: 'Reunión', 
          estado: 'ACTIVO',
          color: 'green',
          icono: 'groups',
          requiere_aprobacion: false,
          permite_invitados: false
        }
      ]
      tiposEvento.value = tiposEjemplo
      return tiposEjemplo
    } finally {
      loadingTiposEvento.value = false
    }
  }

  // ============================================
  // MÉTODOS - SALONES
  // ============================================
  
  const obtenerSalones = async (disponible?: boolean): Promise<Salon[]> => {
    loadingSalones.value = true

    try {
      const queryParams: Record<string, any> = {}
      if (disponible !== undefined) {
        queryParams.disponible = disponible
      }

      const response = await $fetch<ApiResponse<Salon[]>>('/api/eventos/salones', {
        method: 'GET',
        query: queryParams
      })
      console.log('Respuesta de salones:', response)
      if (response?.success) {
        salones.value = response.data || []
        return response.data
      } else {
        console.warn('Respuesta sin éxito:', response)
        salones.value = []
        return []
      }
    } catch (err: any) {
      console.error('Error al obtener salones:', err)
      salones.value = []
      return []
    } finally {
      loadingSalones.value = false
    }
  }
  // ============================================
  // MÉTODOS - HERMANOS (RESPONSABLES)
  // ============================================

  const obtenerHermanos = async (): Promise<Hermano[]> => {
    loadingHermanos.value = true

    try {
      const response = await $fetch<ApiResponse<Hermano[]>>('/api/eventos/hermanos')
      
      if (response?.success) {
        hermanos.value = response.data
        return response.data
      } else {
        console.warn('Respuesta sin éxito:', response)
        hermanos.value = []
        return []
      }
    } catch (err: any) {
      console.error('Error al obtener hermanos:', err)
      hermanos.value = []
      return []
    } finally {
      loadingHermanos.value = false
    }
  }


  // ============================================
  // MÉTODOS PARA SOLICITUDES
  // ============================================

  const obtenerSolicitudes = async (filtros?: any): Promise<any> => {
    loadingSolicitudes.value = true
    error.value = null

    try {
      const query: any = { ...filtros }
      const response = await $fetch<any>('/api/eventos/solicitudes', { 
        method: 'GET',
        query 
      })

      if (response.success) {
        solicitudes.value = response.data || []
        return response
      } else {
        solicitudes.value = []
        return { 
          success: false, 
          data: [], 
          message: response.message || 'Error al obtener solicitudes' 
        }
      }
    } catch (err: any) {
      const errorMsg = err.message || 'Error al obtener solicitudes'
      error.value = errorMsg
      solicitudes.value = []
      return { 
        success: false, 
        data: [], 
        message: errorMsg 
      }
    } finally {
      loadingSolicitudes.value = false
    }
  }

  const crearSolicitud = async (datosSolicitud: any): Promise<any> => {
    loadingSolicitudes.value = true
    error.value = null

    try {
      const response = await $fetch<any>('/api/eventos/solicitudes', {
        method: 'POST',
        body: datosSolicitud
      })

      if (response.success) {
        // Recargar la lista de solicitudes
        await obtenerSolicitudes()
        return response
      } else {
        throw new Error(response.message || 'Error al crear solicitud')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear solicitud'
      return { 
        success: false, 
        data: null, 
        message: error.value 
      }
    } finally {
      loadingSolicitudes.value = false
    }
  }

  const aprobarSolicitud = async (solicitudId: string, datosAprobacion: any): Promise<any> => {
    loadingSolicitudes.value = true
    error.value = null

    try {
      const response = await $fetch<any>(`/api/eventos/solicitudes/${solicitudId}/aprobar`, {
        method: 'POST',
        body: datosAprobacion
      })

      if (response.success) {
        // Recargar la lista de solicitudes
        await obtenerSolicitudes()
        return response
      } else {
        throw new Error(response.message || 'Error al aprobar solicitud')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al aprobar solicitud'
      return { 
        success: false, 
        data: null, 
        message: error.value 
      }
    } finally {
      loadingSolicitudes.value = false
    }
  }

  const rechazarSolicitud = async (solicitudId: string, datosRechazo: any): Promise<any> => {
    loadingSolicitudes.value = true
    error.value = null

    try {
      const response = await $fetch<any>(`/api/eventos/solicitudes/${solicitudId}/rechazar`, {
        method: 'POST',
        body: datosRechazo
      })

      if (response.success) {
        // Recargar la lista de solicitudes
        await obtenerSolicitudes()
        return response
      } else {
        throw new Error(response.message || 'Error al rechazar solicitud')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al rechazar solicitud'
      return { 
        success: false, 
        data: null, 
        message: error.value 
      }
    } finally {
      loadingSolicitudes.value = false
    }
  }

  // ============================================
  // MÉTODOS AUXILIARES
  // ============================================

  const mapEstadoToStatus = (estado: string): 'confirmed' | 'pending' | 'cancelled' => {
    const statusMap: Record<string, 'confirmed' | 'pending' | 'cancelled'> = {
      'programado': 'confirmed',
      'confirmado': 'confirmed',
      'pendiente': 'pending',
      'cancelado': 'cancelled',
      'completado': 'confirmed'
    }
    return statusMap[estado] || 'pending'
  }

  const decodificarQR = async (codigoQR: string): Promise<string> => {
    // En una implementación real, aquí decodificarías el QR
    // Por ahora, simulamos que el QR contiene el ID del hermano
    return codigoQR // En producción, extraer el ID del código QR
  }

  // ============================================
  // COMPUTED PROPERTIES
  // ============================================

  const eventosProgramados = computed(() => 
    eventos.value.filter(e => e.estado === 'programado' || e.estado === 'confirmado')
  )

  const eventosProximos = computed(() => {
    const hoy = new Date()
    return eventos.value
      .filter(e => {
        const fechaEvento = new Date(e.fecha)
        return fechaEvento >= hoy && (e.estado === 'programado' || e.estado === 'confirmado')
      })
      .sort((a, b) => new Date(a.fecha).getTime() - new Date(b.fecha).getTime())
  })

  return {
    // Estado
    eventos,
    eventoActual,
    loading,
    error,
    salones,
    loadingSalones,
    asistencias,
    loadingAsistencias,
    tiposEvento,
    loadingTiposEvento,
    hermanos,
    loadingHermanos,
    solicitudes,
    loadingSolicitudes,

    // Computed
    eventosProgramados,
    eventosProximos,

    // Métodos
    obtenerEventos,
    obtenerEvento,
    obtenerAsistencias,
    registrarAsistenciaQR,
    obtenerTiposEvento,
    obtenerSalones,
    obtenerHermanos,
    crearEvento,
    actualizarEvento,
    eliminarEvento,
    obtenerSolicitudes,
    crearSolicitud,
    aprobarSolicitud,
    rechazarSolicitud
  }
}