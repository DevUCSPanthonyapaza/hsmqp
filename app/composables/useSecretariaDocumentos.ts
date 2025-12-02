/**
 * Composable para gestionar los Documentos (procesos/flujos) de Secretaría
 * 
 * Endpoints conectados:
 * - GET    /api/secretaria/documentos                   → obtenerDocumentos()
 * - POST   /api/secretaria/documentos                   → crearDocumento()
 * - GET    /api/secretaria/documentos/[id]              → obtenerDocumentoPorId()
 * - PUT    /api/secretaria/documentos/[id]              → actualizarDocumento()
 * - DELETE /api/secretaria/documentos/[id]              → eliminarDocumento()
 * - POST   /api/secretaria/documentos/[id]/avanzar      → avanzarPaso()
 */

// Agrega estas interfaces al inicio del archivo
export interface AnexoDocumento {
  id: string;
  documento_id: string;
  anexo_tipo_id: string;
  paso_orden: number;
  nombre: string;
  descripcion?: string;
  estado_actual: 'pendiente' | 'subido' | 'revisado' | 'aprobado' | 'rechazado';
  archivo_adjunto?: {
    nombre_archivo: string;
    nombre_original: string;
    ruta_archivo: string;
    tipo_mime?: string;
    tamano_bytes?: number;
  };
  obligatorio: boolean;
  rol_responsable_upload?: string;
  rol_responsable_revision?: string;
  observaciones?: string;
  uploaded_by?: string;
  created_at: string;
  updated_at: string;
}

export interface HistorialAnexo {
  id: string;
  anexo_id: string;
  estado: string;
  observaciones: string;
  usuario_id: string;
  usuario_nombre: string;
  fecha_cambio: string;
  metadata?: any;
}

export interface AnexoDocumento {
  id: string;
  documento_id: string;
  anexo_tipo_id: string;
  nombre: string;
  descripcion?: string;
  estado_actual: 'pendiente' | 'subido' | 'revisado' | 'aprobado' | 'rechazado';
  paso_orden: number;
  rol_responsable_upload?: string;
  rol_responsable_revision?: string;
  archivo_adjunto_id?: string;
  observaciones?: string;
  revisado_por?: string;
  fecha_subida?: string;
  fecha_revision?: string;
  fecha_aprobacion?: string;
  created_at: string;
  updated_at: string;
}

export interface HistorialAnexo {
  id: string;
  anexo_id: string;
  estado: string;
  observaciones: string;
  usuario_id: string;
  usuario_nombre: string;
  fecha_cambio: string;
}

export interface Documento {
  id: string;
  folio: string;
  codigo: string;
  titulo: string;
  asunto?: string;
  descripcion?: string;
  estado: 'borrador' | 'en_proceso' | 'en_revision' | 'aprobado' | 'rechazado' | 'completado' | 'cancelado';
  prioridad: 'baja' | 'media' | 'alta' | 'urgente';
  progreso_porcentaje: number;
  fecha_solicitud: string;
  fecha_vencimiento?: string;
  fecha_completado?: string;
  created_at: string;
  updated_at: string;
  
  // Relaciones
  tipo_documento?: {
    id: string;
    nombre: string;
    icono?: string;
    color?: string;
    requiere_firma: boolean;
    requiere_aprobacion: boolean;
  };
  
  flujo?: {
    id: string;
    nombre: string;
    codigo: string;
    paso_actual?: {
      id: string;
      nombre?: string;
    };
    pasos: Array<{
      id: string;
      nombre: string;
      descripcion?: string;
      orden: number;
      rol_responsable: string;
      dias_estimados: number;
      requiere_firma: boolean;
      estado: string;
    }>;
  };
  
  solicitante?: {
    id: string;
    nombre: string;
    dni?: string;
    email?: string;
    telefono?: string;
  };
  
  usuario_asignado?: {
    id: string;
    nombre: string;
  };
  
  creado_por?: {
    id: string;
    username?: string;
    email?: string;
  };
  
  historial: Array<{
    id: string;
    accion: string;
    paso_numero?: number;
    paso_nombre?: string;
    estado_anterior?: string;
    estado_nuevo?: string;
    usuario: {
      id?: string;
      nombre: string;
    };
    comentarios?: string;
    ip_address?: string;
    fecha: string;
  }>;
  
  aprobaciones: Array<{
    id: string;
    paso_numero: number;
    aprobador: {
      id: string;
      nombre: string;
      cargo?: string;
    };
    accion: string;
    motivo?: string;
    recomendaciones?: string;
    fecha: string;
  }>;
  
  firmas: Array<{
    id: string;
    paso_numero: number;
    firmante: {
      id: string;
      nombre: string;
      cargo?: string;
    };
    firma_imagen?: string;
    firma_hash?: string;
    certificado_valido: boolean;
    comentarios?: string;
    fecha: string;
    ip_address?: string;
  }>;
  
  adjuntos: Array<{
    id: string;
    nombre_archivo: string;
    nombre_original: string;
    ruta_archivo: string;
    tipo_mime?: string;
    tamano_bytes: number;
    es_requerido: boolean;
    uploaded_by?: string;
    fecha_subida: string;
  }>;
  
  campos: Record<string, any>;
}

export interface CrearDocumentoRequest {
  documento_tipo_id: string;
  titulo: string;
  asunto?: string;
  descripcion?: string;
  prioridad?: 'baja' | 'media' | 'alta' | 'urgente';
  estado?: 'borrador' | 'en_proceso';
  fecha_solicitud?: string;
  fecha_vencimiento?: string;
  solicitante_id?: string;
  solicitante_nombre?: string;
  usuario_asignado_id?: string;
  responsable_actual_nombre?: string;
  created_by?: string;
  campos?: Array<{
    nombre: string;
    label: string;
    tipo: string;
    valor: any;
    orden?: number;
  }>;
  datos_formulario?: Record<string, any>;
}

export interface ActualizarDocumentoRequest extends Partial<CrearDocumentoRequest> {
  estado?: 'borrador' | 'en_proceso' | 'en_revision' | 'aprobado' | 'rechazado' | 'completado' | 'cancelado';
  progreso_porcentaje?: number;
  paso_actual_id?: string;
}

export interface AvanzarPasoRequest {
  comentarios?: string;
  datos_paso?: Record<string, any>;
  usuario_id?: string;
  usuario_nombre?: string;
  ip_address?: string;
}

export const useSecretariaDocumentos = () => {
  const loading = ref(false);
  const error = ref<Error | null>(null);


  // Agrega estos métodos al composable existente



// Agrega estos métodos al composable
/**
 * Obtener anexos de un documento organizados por paso
 */
const obtenerAnexosPorDocumento = async (id: string) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: AnexoDocumento[];
      total: number;
      message?: string;
    }>(`/api/secretaria/documentos/${id}/anexos`, {
      method: 'GET'
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al obtener anexos');
    }

    return response.data;
  } catch (err) {
    console.error('Error en obtenerAnexosPorDocumento:', err);
    throw err;
  }
};

/**
 * Subir anexo a un documento
 */
const subirAnexo = async (id: string, formData: FormData) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any;
      message?: string;
    }>(`/api/secretaria/documentos/${id}/anexos`, {
      method: 'POST',
      body: formData
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al subir anexo');
    }

    return response.data;
  } catch (err) {
    console.error('Error en subirAnexo:', err);
    throw err;
  }
};

/**
 * Actualizar estado de un anexo
 */
const actualizarEstadoAnexo = async (
  documentoId: string, 
  anexoId: string, 
  estado: string, 
  observaciones?: string,
  usuarioId?: string,
  usuarioNombre?: string
) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any;
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/anexos/${anexoId}/estado`, {
      method: 'PUT',
      body: {
        estado,
        observaciones,
        usuario_id: usuarioId,
        usuario_nombre: usuarioNombre
      }
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al actualizar estado del anexo');
    }

    return response.data;
  } catch (err) {
    console.error('Error en actualizarEstadoAnexo:', err);
    throw err;
  }
};

/**
 * Obtener historial de un anexo
 */
const obtenerHistorialAnexo = async (anexoId: string) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: HistorialAnexo[];
      total: number;
      message?: string;
    }>(`/api/secretaria/documentos/anexos/${anexoId}/historial`, {
      method: 'GET'
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al obtener historial del anexo');
    }

    return response.data;
  } catch (err) {
    console.error('Error en obtenerHistorialAnexo:', err);
    throw err;
  }
};





/**
 * Aprobar un paso específico del documento
 */
const aprobarPasoDocumento = async (documentoId: string, pasoId: string, datos: {
  usuario_id?: string;
  usuario_nombre?: string;
  comentarios?: string;
  accion?: string;
}) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any;
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/pasos/${pasoId}/aprobar`, {
      method: 'POST',
      body: datos
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al aprobar paso');
    }

    return response.data;
  } catch (err) {
    console.error('Error en aprobarPasoDocumento:', err);
    throw err;
  }
};

/**
 * Firmar un paso específico del documento
 */
const firmarPasoDocumento = async (documentoId: string, pasoId: string, datos: {
  usuario_id?: string;
  usuario_nombre?: string;
  firma_data?: any;
  tipo_firma?: string;
  comentarios?: string;
}) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any;
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/pasos/${pasoId}/firmar`, {
      method: 'POST',
      body: datos
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al firmar paso');
    }

    return response.data;
  } catch (err) {
    console.error('Error en firmarPasoDocumento:', err);
    throw err;
  }
};

/**
 * Obtener comentarios de un paso
 */
const obtenerComentariosPaso = async (documentoId: string, pasoId: string) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any[];
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/pasos/${pasoId}/comentarios`, {
      method: 'GET'
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al obtener comentarios');
    }

    return response.data;
  } catch (err) {
    console.error('Error en obtenerComentariosPaso:', err);
    throw err;
  }
};

/**
 * Obtener tipos de anexos por tipo de documento
 */
const obtenerTiposDocumentos = async () => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any[];
      total: number;
      message?: string;
    }>(`/api/secretaria/documentos-tipos/tipo-doc`, {
      method: 'GET'
    });
    console.log('Respuesta de obtenerTiposDocumentos:',response);
    if (!response.success) {
      throw new Error(response.message || 'Error al obtener tipos de anexos');
    }

    return response.data;
  } catch (err) {
    console.error('Error en obtenerTiposAnexosPorTipoDocumento:', err);
    throw err;
  }
};
  /**
   * Obtener todos los documentos con filtros
   */
const obtenerDocumentos = async (filtros?: {
  estado?: string;
  prioridad?: string;
  documento_tipo_id?: string;
  fecha_desde?: string;
  fecha_hasta?: string;
  folio?: string;
  page?: number;
  limit?: number;
  incluir_detalles?: boolean;
}) => {
  loading.value = true;
  error.value = null;

  try {
    const response = await $fetch<{
      success: boolean;
      data: any[];
      pagination?: any;
      message?: string;
    }>('/api/secretaria/documentos', {
      method: 'GET',
      params: {
        ...filtros,
        page: filtros?.page || 1,
        limit: filtros?.limit || 10
      }
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al obtener documentos');
    }

    return response;
  } catch (err) {
    error.value = err as Error;
    console.error('Error en obtenerDocumentos:', err);
    throw err;
  } finally {
    loading.value = false;
  }
};

  /**
   * Obtener un documento por ID
   */
  const obtenerDocumentoPorId = async (id: string) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: Documento;
        message?: string;
      }>(`/api/secretaria/documentos/${id}`, {
        method: 'GET'
      });
      console.log('Respuesta de obtenerDocumentoPorId:',response);
      if (!response.success) {
        throw new Error(response.message || 'Error al obtener documento');
      }

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en obtenerDocumentoPorId:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  
  /**
   * Crear un nuevo documento
   */
  const crearDocumento = async (documentoData: CrearDocumentoRequest) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: Documento;
        message?: string;
      }>('/api/secretaria/documentos', {
        method: 'POST',
        body: documentoData
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al crear documento');
      }

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en crearDocumento:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Actualizar un documento existente
   */
  const actualizarDocumento = async (id: string, documentoData: ActualizarDocumentoRequest) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: Documento;
        message?: string;
      }>(`/api/secretaria/documentos/${id}`, {
        method: 'PUT',
        body: documentoData
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al actualizar documento');
      }

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en actualizarDocumento:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Eliminar un documento (soft delete)
   */
  const eliminarDocumento = async (id: string) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        message?: string;
      }>(`/api/secretaria/documentos/${id}`, {
        method: 'DELETE'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al eliminar documento');
      }

      return response;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en eliminarDocumento:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Avanzar al siguiente paso del flujo
   */
  const avanzarPaso = async (id: string, datosPaso?: AvanzarPasoRequest) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: Documento;
        message?: string;
      }>(`/api/secretaria/documentos/${id}/avanzar`, {
        method: 'POST',
        body: datosPaso || {}
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al avanzar paso');
      }

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en avanzarPaso:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Obtener adjuntos de un documento
   */
  const obtenerAdjuntos = async (id: string) => {
    try {
      const response = await $fetch<{
        success: boolean;
        data: any[];
        total: number;
        message?: string;
      }>(`/api/secretaria/documentos/${id}/adjuntos`, {
        method: 'GET'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener adjuntos');
      }

      return response.data;
    } catch (err) {
      console.error('Error en obtenerAdjuntos:', err);
      throw err;
    }
  };

  /**
   * Subir adjunto a un documento
   */
  const subirAdjunto = async (id: string, formData: FormData) => {
    try {
      const response = await $fetch<{
        success: boolean;
        data: any;
        message?: string;
      }>(`/api/secretaria/documentos/${id}/adjuntos`, {
        method: 'POST',
        body: formData
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al subir adjunto');
      }

      return response.data;
    } catch (err) {
      console.error('Error en subirAdjunto:', err);
      throw err;
    }
  };

  /**
   * Eliminar adjunto de un documento
   */
  const eliminarAdjunto = async (id: string, adjuntoId: string) => {
    try {
      const response = await $fetch<{
        success: boolean;
        message?: string;
      }>(`/api/secretaria/documentos/${id}/adjuntos/${adjuntoId}`, {
        method: 'DELETE'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al eliminar adjunto');
      }

      return response;
    } catch (err) {
      console.error('Error en eliminarAdjunto:', err);
      throw err;
    }
  };

  /**
   * Obtener información para firmar documento
   */
  const obtenerInfoFirma = async (id: string, usuarioId?: string) => {
    try {
      const response = await $fetch<{
        success: boolean;
        data: any;
        message?: string;
      }>(`/api/secretaria/documentos/${id}/firmar`, {
        method: 'GET',
        params: usuarioId ? { usuario_id: usuarioId } : {}
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener información de firma');
      }

      return response.data;
    } catch (err) {
      console.error('Error en obtenerInfoFirma:', err);
      throw err;
    }
  };

  /**
   * Firmar documento
   */
  const firmarDocumento = async (id: string, firmaData: any) => {
    try {
      const response = await $fetch<{
        success: boolean;
        data: any;
        message?: string;
      }>(`/api/secretaria/documentos/${id}/firmar`, {
        method: 'POST',
        body: firmaData
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al firmar documento');
      }

      return response.data;
    } catch (err) {
      console.error('Error en firmarDocumento:', err);
      throw err;
    }
  };

  /**
   * Obtener firmas de un documento
   */
  const obtenerFirmas = async (id: string) => {
    try {
      const response = await $fetch<{
        success: boolean;
        data: any;
        message?: string;
      }>(`/api/secretaria/documentos/${id}/firmas`, {
        method: 'GET'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener firmas');
      }

      return response.data;
    } catch (err) {
      console.error('Error en obtenerFirmas:', err);
      throw err;
    }
  };

  // En tu composable useSecretariaDocumentos, agrega estos métodos:

/**
 * Agregar comentario a un paso
 */
const agregarComentarioPaso = async (
  documentoId: string, 
  pasoId: string, 
  comentario: {
    usuario_id?: string;
    usuario_nombre?: string;
    texto: string;
    tipo?: string;
  }
) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any;
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/pasos/${pasoId}/comentarios`, {
      method: 'POST',
      body: comentario
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al agregar comentario');
    }

    return response.data;
  } catch (err) {
    console.error('Error en agregarComentarioPaso:', err);
    throw err;
  }
};

/**
 * Subir anexo a un documento
 */
const subirAnexoDocumento = async (documentoId: string, formData: FormData) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any;
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/anexos`, {
      method: 'POST',
      body: formData
    });

    console.log("Se subió exitosamente en el UseComposable", response.success, response.data);


    if (!response.success) {
      throw new Error(response.message || 'Error al subir anexo');
    }
    return response.data;
  } catch (err) {
    console.error('Error en subirAnexoDocumento:', err);
    throw err;
  }
};

/**
 * Obtener tipos de anexos por tipo de documento
 */
const obtenerTiposAnexosPorDocumentoTipo = async (documentoTipoId: string) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any[];
      total: number;
      message?: string;
    }>(`/api/secretaria/documentos-tipos/${documentoTipoId}/anexos`, {
      method: 'GET'
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al obtener tipos de anexos');
    }

    return response.data;
  } catch (err) {
    console.error('Error en obtenerTiposAnexosPorDocumentoTipo:', err);
    throw err;
  }
};

/**
 * Crear tipo de anexo rápido
 */
const crearTipoAnexoRapido = async (
  documentoTipoId: string, 
  datos: { nombre: string; descripcion?: string; paso_orden?: number }
  ) => {
    try {
      const response = await $fetch<{
        success: boolean;
        data: any;
        message?: string;
      }>(`/api/secretaria/documentos-tipos/${documentoTipoId}/rapido`, {
        method: 'POST',
        body: datos
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al crear tipo de anexo');
      }

      return response.data;
    } catch (err) {
      console.error('Error en crearTipoAnexoRapido:', err);
      throw err;
    }
  };

  /**
 * Obtener usuarios activos
 */
const obtenerUsuariosActivos = async () => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any[];
      total: number;
      message?: string;
    }>('/api/secretaria/usuarios/activos', {
      method: 'GET'
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al obtener usuarios');
    }

    return response.data;
  } catch (err) {
    console.error('Error en obtenerUsuariosActivos:', err);
    throw err;
  }
};

/**
 * Obtener roles disponibles
 */
const obtenerRoles = async () => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any[];
      total: number;
      message?: string;
    }>('/api/secretaria/usuarios/roles', {
      method: 'GET'
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al obtener roles');
    }

    return response.data;
  } catch (err) {
    console.error('Error en obtenerRoles:', err);
    throw err;
  }
};

/**
 * Actualizar estado de un paso
 */
const actualizarEstadoPaso = async (
  documentoId: string,
  pasoId: string,
  estado: string,
  comentario?: string,
  usuarioId?: string,
  usuarioNombre?: string
) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any;
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/pasos/${pasoId}/estado`, {
      method: 'PUT',
      body: {
        estado,
        comentario,
        usuario_id: usuarioId,
        usuario_nombre: usuarioNombre
      }
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al actualizar estado del paso');
    }

    return response.data;
  } catch (err) {
    console.error('Error en actualizarEstadoPaso:', err);
    throw err;
  }
};


// Agrega estos métodos al composable existente

/**
 * Obtener solicitudes pendientes de un documento
 */
const obtenerSolicitudesDocumento = async (documentoId: string) => {
  try {
    const response = await $fetch<{
      success: boolean;
      data: any[];
      total: number;
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/solicitudes`, {
      method: 'GET'
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al obtener solicitudes');
    }

    return response.data;
  } catch (err) {
    console.error('Error en obtenerSolicitudesDocumento:', err);
    throw err;
  }
};

/**
 * Generar reporte de un documento
 */
const generarReporteDocumento = async (documentoId: string, formato = 'pdf') => {
  try {
    console.log(`📤 Solicitando generación de reporte para documento: ${documentoId}, formato: ${formato}`)
    
    const response = await $fetch(`/api/secretaria/documentos/${documentoId}/generar-reporte`, {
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
      link.setAttribute('download', `reporte-documento-${documentoId}-${Date.now()}.pdf`)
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
    console.error('❌ Error al generar reporte del documento:', error)
    throw error
  }
};

/**
 * Completar una solicitud (marcar como leída)
 */
const completarSolicitud = async (documentoId: string, solicitudId: string) => {
  try {
    const response = await $fetch<{
      success: boolean;
      message?: string;
    }>(`/api/secretaria/documentos/${documentoId}/solicitudes/${solicitudId}`, {
      method: 'DELETE'
    });

    if (!response.success) {
      throw new Error(response.message || 'Error al completar solicitud');
    }

    return response;
  } catch (err) {
    console.error('Error en completarSolicitud:', err);
    throw err;
  }
};

  return {
    // Estado
    loading: readonly(loading),
    error: readonly(error),

    // Métodos principales
    obtenerDocumentos,
    obtenerTiposDocumentos,
    obtenerDocumentoPorId,
    crearDocumento,
    actualizarDocumento,
    eliminarDocumento,
    avanzarPaso,

    // Métodos de adjuntos
    obtenerAdjuntos,
    subirAdjunto,
    eliminarAdjunto,

    // Métodos de firma
    obtenerInfoFirma,
    firmarDocumento,
    obtenerFirmas,

    // Nuevos métodos para comentarios y anexos
    agregarComentarioPaso,
    obtenerComentariosPaso,
    subirAnexoDocumento,
    actualizarEstadoAnexo,
    actualizarEstadoPaso,

    obtenerAnexosPorDocumento,
    subirAnexo,
    obtenerHistorialAnexo,

    obtenerTiposAnexosPorDocumentoTipo,
    crearTipoAnexoRapido,

    obtenerUsuariosActivos,
    obtenerRoles,

    // Métodos utilitarios
    obtenerDocumentosPorEstado: (estado: string) => obtenerDocumentos({ estado }),
    obtenerDocumentosPendientes: () => obtenerDocumentos({ estado: 'en_revision' }),
    obtenerDocumentosUrgentes: () => obtenerDocumentos({ prioridad: 'urgente' }),
    
    // Nuevos métodos para solicitudes
    obtenerSolicitudesDocumento,
    completarSolicitud,
    generarReporteDocumento,

    cambiarEstadoDocumento: (id: string, estado: Documento['estado']) => 
      actualizarDocumento(id, { estado })
  };
};