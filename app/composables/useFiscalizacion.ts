// Composables para el módulo de Fiscalización
export const useFiscalizacion = () => {
  const api = $fetch.create({
    baseURL: '/api/fiscalizacion',
  })
  const loading = ref(false);
  const error = ref<Error | null>(null);
  // =============================================
  // ESTADÍSTICAS Y DASHBOARD
  // =============================================

  const obtenerEstadisticas = async () => {
    try {
      const response = await api('/estadisticas', {
        method: 'GET'
      })
      return response
    } catch (error) {
      console.error('Error al obtener estadísticas:', error)
      throw error
    }
  }

  const obtenerActividadReciente = async (limit = 10) => {
    try {
      const response = await api('/actividades', {
        method: 'GET',
        params: { limit }
      })
      return response
    } catch (error) {
      console.error('Error al obtener actividad reciente:', error)
      throw error
    }
  }

  // =============================================
  // CASOS DE FISCALIZACIÓN
  // =============================================

  const obtenerCasos = async (filtros = {}) => {
    try {
      const response = await api('/casos', {
        method: 'GET',
        params: filtros
      })
      console.log('Casos obtenidos:', response)
      return response
    } catch (error) {
      console.error('Error al obtener casos:', error)
      throw error
    }
  }

  const obtenerCasoPorId = async (id) => {
    try {
      const response = await api(`/casos/${id}`, {
        method: 'GET'
      })
      return response
    } catch (error) {
      console.error('Error al obtener caso:', error)
      throw error
    }
  }

  const crearCaso = async (datosCaso) => {
    try {
      console.log('Creando caso con datos:', datosCaso)
      const response = await api('/casos', {
        method: 'POST',
        body: datosCaso
      })
      return response
    } catch (error) {
      console.error('Error al crear caso:', error)
      throw error
    }
  }

    /**
   * Eliminar un documento (soft delete)
   */
  const eliminarCaso = async (id: string) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        message?: string;
      }>(`/api/fiscalizacion/casos/${id}/elim-caso`, {
        method: 'DELETE'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al eliminar caso');
      }

      return response;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en eliminarCaso:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  const aplicarSancion = async (casoId, datosSancion) => {
    try {
      const response = await api(`/casos/${casoId}/sancion`, {
        method: 'POST',
        body: datosSancion
      })
      return response
    } catch (error) {
      console.error('Error al aplicar sanción:', error)
      throw error
    }
  }

const generarReporteCaso = async (casoId: string, formato = 'pdf') => {
  try {
    console.log(`📤 Solicitando generación de reporte para caso: ${casoId}, formato: ${formato}`)
    
    const response = await $fetch(`/api/fiscalizacion/casos/${casoId}/generar-reporte`, {
      method: 'POST',
      body: {
        formato,
        fecha_generacion: new Date().toISOString()
      },
      responseType: formato === 'pdf' ? 'blob' : 'json'
    })

    console.log('✅ Respuesta recibida del servidor')

    // Si es PDF, manejar la descarga del blob
    if (formato === 'pdf' && response instanceof Blob) {
      console.log('📥 Descargando PDF...')
      const url = window.URL.createObjectURL(response)
      const link = document.createElement('a')
      link.href = url
      link.setAttribute('download', `reporte-caso-${casoId}-${Date.now()}.pdf`)
      document.body.appendChild(link)
      link.click()
      link.remove()
      window.URL.revokeObjectURL(url)
      console.log('✅ PDF descargado exitosamente')
      
      return { 
        success: true, 
        message: 'PDF descargado exitosamente',
        tipo: 'pdf'
      }
    }

    // Si es HTML, devolver el contenido
    return {
      success: true,
      data: response,
      tipo: 'html'
    }
  } catch (error: any) {
    console.error('❌ Error al generar reporte del caso:', error)
    throw error
  }
}

  // =============================================
  // BÚSQUEDA DE HERMANOS
  // =============================================

  const buscarHermanos = async (searchTerm = '', filtros = {}) => {
    try {
      const response = await $fetch('/api/hermanos/search', {
        method: 'GET',
        params: {
          q: searchTerm,
          ...filtros
        }
      })
      return response
    } catch (error) {
      console.error('Error al buscar hermanos:', error)
      throw error
    }
  }

  // =============================================
  // OBTENER USUARIOS ACTIVOS
  // =============================================

  const obtenerUsuariosActivos = async () => {
    try {
      const response = await $fetch<{
        success: boolean;
        data: any[];
        total: number;
        message?: string;
      }>('/api/secretaria/usuarios/activos', {
        method: 'GET'
      })

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener usuarios')
      }

      return response.data
    } catch (err) {
      console.error('Error en obtenerUsuariosActivos:', err)
      throw err
    }
  }

  // =============================================
  // SUBIDA DE ARCHIVOS
  // =============================================

  const subirArchivosCaso = async (casoId, archivos) => {
    try {
      const formData = new FormData()
      formData.append('caso_id', casoId)
      
      archivos.forEach((archivo) => {
        formData.append('archivos', archivo)
      })

      const response = await api(`/upload/${casoId}`, {
        method: 'POST',
        body: formData
      })
      return response
    } catch (error) {
      console.error('Error al subir archivos:', error)
      throw error
    }
  }

  // =============================================
  // GESTIÓN DE CASOS - OPERACIONES
  // =============================================

  const agregarSeguimientoCaso = async (casoId, datosSeguimiento) => {
    try {
      const response = await api(`/casos/${casoId}`, {
        method: 'POST',
        body: {
          tipo: 'seguimiento',
          datos: datosSeguimiento
        }
      })
      return response
    } catch (error) {
      console.error('Error al agregar seguimiento:', error)
      throw error
    }
  }

  const agregarNotificacionCaso = async (casoId, datosNotificacion) => {
    try {
      const response = await api(`/casos/${casoId}`, {
        method: 'POST',
        body: {
          tipo: 'notificacion',
          datos: datosNotificacion
        }
      })
      return response
    } catch (error) {
      console.error('Error al agregar notificación:', error)
      throw error
    }
  }

  const archivarCaso = async (casoId, datosArchivo) => {
    try {
      const response = await api(`/casos/${casoId}`, {
        method: 'POST',
        body: {
          tipo: 'archivar',
          datos: datosArchivo
        }
      })
      return response
    } catch (error) {
      console.error('Error al archivar caso:', error)
      throw error
    }
  }

  const subirEvidenciaCaso = async (
    casoId: string, 
    archivo: File, 
    descripcion: string, 
    tipo: string = 'documento', 
    usuarioId?: string
  ) => {
    try {
      const formData = new FormData()
      console.log('📤 Preparando para subir evidencia:', {
        casoId,
        archivo: archivo.name,
        descripcion,
        tipo,
        usuarioId
      })
      
      formData.append('casoId', casoId)
      formData.append('archivos', archivo)
      formData.append('descripcion', descripcion)
      formData.append('tipo', tipo)
      
      // Solo agregar usuarioId si tiene valor
      if (usuarioId) {
        formData.append('usuarioId', usuarioId)
        console.log('👤 UsuarioId incluido en FormData:', usuarioId)
      } else {
        console.log('⚠️ UsuarioId no proporcionado, usando valor por defecto')
      }

      const response = await api(`/casos/${casoId}/docevidencias`, {
        method: 'POST',
        body: formData
      })
      return response
    } catch (error) {
      console.error('Error al subir evidencia:', error)
      throw error
    }
  }

  const eliminarEvidenciaCaso = async (evidenciaId: string) => {
    try {
      const response = await api(`/casos/evidencias/${evidenciaId}`, {
        method: 'DELETE'
      })
      return response
    } catch (error) {
      console.error('Error al eliminar evidencia:', error)
      throw error
    }
  }

  const descargarEvidenciaCaso = async (evidencia: any) => {
    try {
      console.log('⬇️ Iniciando descarga de evidencia:', evidencia.id)
      
      // Usar el endpoint CORRECTO de descarga
      const response = await $fetch(`/api/fiscalizacion/casos/evidencias/${evidencia.id}/download`, {
        method: 'GET',
        responseType: 'blob'
      })
      
      console.log('✅ Respuesta recibida, creando blob...')
      
      // Crear blob correctamente
      const blob = new Blob([response], { 
        type: evidencia.tipo_mime || 'application/octet-stream' 
      })
      
      // Crear URL para descarga
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      
      // Usar el nombre original del archivo
      const fileName = evidencia.nombre_original || evidencia.nombre_archivo || 'evidencia'
      link.setAttribute('download', fileName)
      link.style.display = 'none'
      
      document.body.appendChild(link)
      link.click()
      
      // Limpiar después de un tiempo
      setTimeout(() => {
        document.body.removeChild(link)
        window.URL.revokeObjectURL(url)
        console.log('🧹 Recursos liberados')
      }, 100)
      
      return { success: true }
    } catch (error: any) {
      console.error('❌ Error al descargar evidencia:', error)
      
      // Fallback: intentar descarga directa si hay ruta_archivo
      if (evidencia.ruta_archivo) {
        console.log('🔄 Intentando descarga directa...')
        window.open(evidencia.ruta_archivo, '_blank')
        return { success: true }
      }
      
      // Mostrar error al usuario
      alert(`Error al descargar el archivo: ${error.message}`)
      throw new Error(`Error al descargar evidencia: ${error.message}`)
    }
  }

  // =============================================
  // SANCIONES
  // =============================================

  const obtenerSanciones = async (filtros = {}) => {
    try {
      const response = await api('/sanciones', {
        method: 'GET',
        params: filtros
      })
      return response
    } catch (error) {
      console.error('Error al obtener sanciones:', error)
      throw error
    }
  }

  const obtenerSancionPorId = async (id) => {
    try {
      const response = await api(`/sanciones/${id}`, {
        method: 'GET'
      })
      return response
    } catch (error) {
      console.error('Error al obtener sanción:', error)
      throw error
    }
  }

  const obtenerTiposSancion = async () => {
    try {
      const response = await api('/sanciones/tipos', {
        method: 'GET'
      })
      return response
    } catch (error) {
      console.error('Error al obtener tipos de sanción:', error)
      throw error
    }
  }

  const obtenerSancionesVigentes = async (limit = 5) => {
    try {
      const response = await api('/sanciones/vigentes', {
        method: 'GET',
        params: { limit }
      })
      return response
    } catch (error) {
      console.error('Error al obtener sanciones vigentes:', error)
      throw error
    }
  }

  // =============================================
  // REVOCACIONES
  // =============================================

  const obtenerRevocaciones = async (filtros = {}) => {
    try {
      const response = await api('/revocaciones', {
        method: 'GET',
        params: filtros
      })
      return response
    } catch (error) {
      console.error('Error al obtener revocaciones:', error)
      throw error
    }
  }

  const obtenerRevocacionPorId = async (id) => {
    try {
      const response = await api(`/revocaciones/${id}`, {
        method: 'GET'
      })
      return response
    } catch (error) {
      console.error('Error al obtener revocación:', error)
      throw error
    }
  }

  const obtenerRevocacionesPendientes = async (limit = 3) => {
    try {
      const response = await api('/revocaciones/pendientes', {
        method: 'GET',
        params: { limit }
      })
      return response
    } catch (error) {
      console.error('Error al obtener revocaciones pendientes:', error)
      throw error
    }
  }

  // =============================================
  // MÉTODOS AUXILIARES
  // =============================================

  const formatearFecha = (fecha) => {
    if (!fecha) return ''
    return new Date(fecha).toLocaleDateString('es-ES')
  }

  const calcularDiasTranscurridos = (fechaInicio) => {
    if (!fechaInicio) return 0
    const inicio = new Date(fechaInicio)
    const hoy = new Date()
    const diffTime = Math.abs(hoy.getTime() - inicio.getTime())
    return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
  }

  const calcularProgreso = (estado) => {
    const progresos = {
      'investigacion': 30,
      'sancionado': 70,
      'resuelto': 100,
      'archivado': 100
    }
    return progresos[estado] || 0
  }

  const getGravedadBadgeClass = (gravedad) => {
    const classes = {
      'leve': 'bg-green-100 text-green-800',
      'media': 'bg-yellow-100 text-yellow-800',
      'grave': 'bg-red-100 text-red-800'
    }
    return classes[gravedad] || 'bg-gray-100 text-gray-800'
  }

  const getEstadoBadgeClass = (estado) => {
    const classes = {
      'investigacion': 'bg-blue-100 text-blue-800',
      'sancionado': 'bg-yellow-100 text-yellow-800',
      'resuelto': 'bg-green-100 text-green-800',
      'archivado': 'bg-gray-100 text-gray-800',
      'vigente': 'bg-yellow-100 text-yellow-800',
      'completada': 'bg-green-100 text-green-800',
      'revocada': 'bg-blue-100 text-blue-800',
      'pendiente': 'bg-yellow-100 text-yellow-800',
      'aprobada': 'bg-green-100 text-green-800',
      'rechazada': 'bg-red-100 text-red-800'
    }
    return classes[estado] || 'bg-gray-100 text-gray-800'
  }

  const getEstadoLabel = (estado) => {
    const labels = {
      'investigacion': 'En Investigación',
      'sancionado': 'Sancionado',
      'resuelto': 'Resuelto',
      'archivado': 'Archivado',
      'vigente': 'Vigente',
      'completada': 'Completada',
      'revocada': 'Revocada',
      'pendiente': 'Pendiente',
      'aprobada': 'Aprobada',
      'rechazada': 'Rechazada'
    }
    return labels[estado] || estado
  }

  // =============================================
  // EXPORTAR MÉTODOS
  // =============================================

  return {
    // Estadísticas y Dashboard
    obtenerEstadisticas,
    obtenerActividadReciente,
    
    // Casos
    obtenerCasos,
    obtenerCasoPorId,
    crearCaso,
    aplicarSancion,
    generarReporteCaso,
    eliminarCaso,

    // Búsqueda de Hermanos
    buscarHermanos,

    // Usuarios Activos
    obtenerUsuariosActivos,
    
    // Subida de Archivos
    subirArchivosCaso,

    // Gestión de Casos - Operaciones
    agregarSeguimientoCaso,
    agregarNotificacionCaso,
    archivarCaso,
    subirEvidenciaCaso,
    eliminarEvidenciaCaso,
    descargarEvidenciaCaso,
    
    // Sanciones
    obtenerSanciones,
    obtenerSancionPorId,
    obtenerTiposSancion,
    obtenerSancionesVigentes,
    
    // Revocaciones
    obtenerRevocaciones,
    obtenerRevocacionPorId,
    obtenerRevocacionesPendientes,
    
    // Utilidades
    formatearFecha,
    calcularDiasTranscurridos,
    calcularProgreso,
    getGravedadBadgeClass,
    getEstadoBadgeClass,
    getEstadoLabel
  }
}