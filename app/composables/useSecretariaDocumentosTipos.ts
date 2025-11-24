/**
 * Composable para gestionar los Tipos de Documentos de Secretaría
 * 
 * Endpoints conectados:
 * - GET    /api/secretaria/documentos-tipos           → obtenerDocumentosTipos()
 * - POST   /api/secretaria/documentos-tipos           → crearDocumentoTipo()
 * - GET    /api/secretaria/documentos-tipos/[id]      → obtenerDocumentoTipoPorId()
 * - PUT    /api/secretaria/documentos-tipos/[id]      → actualizarDocumentoTipo()
 * - DELETE /api/secretaria/documentos-tipos/[id]      → eliminarDocumentoTipo()
 */

export interface SecretariaDocumentoTipo {
  id: number;
  flujo_tipo_id: number;
  nombre: string;
  descripcion: string;
  icono: string;
  plantilla_html?: string;
  campos_requeridos: string[];
  anexos_configuracion: Array<{
    nombre: string;
    requerido: boolean;
    tipo_archivo?: string;
    tamano_maximo_mb?: number;
  }>;
  requiere_firma: boolean;
  orden: number;
  activo: boolean;
  creado_en: string;
  actualizado_en: string;
  // Datos relacionados (joins)
  flujo_tipo?: {
    id: number;
    nombre: string;
    icono: string;
  };
}

export interface SecretariaCrearDocumentoTipoRequest {
  flujo_tipo_id: number;
  nombre: string;
  descripcion: string;
  icono?: string;
  plantilla_html?: string;
  campos_requeridos?: string[];
  anexos_configuracion?: Array<{
    nombre: string;
    requerido: boolean;
    tipo_archivo?: string;
    tamano_maximo_mb?: number;
  }>;
  requiere_firma?: boolean;
  orden?: number;
  activo?: boolean;
}

export interface SecretariaActualizarDocumentoTipoRequest extends Partial<SecretariaCrearDocumentoTipoRequest> {}

export const useSecretariaDocumentosTipos = () => {
  const loading = ref(false);
  const error = ref<Error | null>(null);

  /**
   * Obtener todos los tipos de documentos
   * @param flujoTipoId - Filtrar por flujo tipo (opcional)
   * @param activo - Filtrar por estado activo/inactivo (opcional)
   */
  const obtenerDocumentosTipos = async () => {
  try {
    // Usa $fetch directamente en lugar de useFetch
    const response = await $fetch('/api/secretaria/documentos-tipos')
    return response.data
  } catch (error) {
    console.error('Error obteniendo documentos tipos:', error)
    throw error
  }
}
  /**
   * Obtener un tipo de documento por ID
   * @param id - ID del tipo de documento
   */
  const obtenerDocumentoTipoPorId = async (id: number) => {
    loading.value = true;
    error.value = null;

    try {
      const { data, error: fetchError } = await useFetch<{
        success: boolean;
        data: SecretariaDocumentoTipo;
        message?: string;
      }>(`/api/secretaria/documentos-tipos/${id}`, {
        method: 'GET'
      });

      if (fetchError.value || !data.value?.success) {
        throw new Error(data.value?.message || 'Error al obtener tipo de documento');
      }

      return data.value.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en obtenerDocumentoTipoPorId:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Crear un nuevo tipo de documento
   * @param documentoData - Datos del tipo de documento a crear
   */
  const crearDocumentoTipo = async (documentoData: SecretariaCrearDocumentoTipoRequest) => {
    loading.value = true;
    error.value = null;

    try {
      const { data, error: fetchError } = await useFetch<{
        success: boolean;
        data: SecretariaDocumentoTipo;
        message?: string;
      }>('/api/secretaria/documentos-tipos', {
        method: 'POST',
        body: documentoData
      });

      if (fetchError.value || !data.value?.success) {
        throw new Error(data.value?.message || 'Error al crear tipo de documento');
      }

      return data.value.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en crearDocumentoTipo:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Actualizar un tipo de documento existente
   * @param id - ID del tipo de documento
   * @param documentoData - Datos a actualizar
   */
  const actualizarDocumentoTipo = async (id: number, documentoData: SecretariaActualizarDocumentoTipoRequest) => {
    loading.value = true;
    error.value = null;

    try {
      const { data, error: fetchError } = await useFetch<{
        success: boolean;
        data: SecretariaDocumentoTipo;
        message?: string;
      }>(`/api/secretaria/documentos-tipos/${id}`, {
        method: 'PUT',
        body: documentoData
      });

      if (fetchError.value || !data.value?.success) {
        throw new Error(data.value?.message || 'Error al actualizar tipo de documento');
      }

      return data.value.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en actualizarDocumentoTipo:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Eliminar un tipo de documento
   * @param id - ID del tipo de documento
   */
  const eliminarDocumentoTipo = async (id: number) => {
    loading.value = true;
    error.value = null;

    try {
      const { data, error: fetchError } = await useFetch<{
        success: boolean;
        message?: string;
      }>(`/api/secretaria/documentos-tipos/${id}`, {
        method: 'DELETE'
      });

      if (fetchError.value || !data.value?.success) {
        throw new Error(data.value?.message || 'Error al eliminar tipo de documento');
      }

      return data.value;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en eliminarDocumentoTipo:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Obtener tipos de documentos de un flujo específico
   * @param flujoTipoId - ID del flujo tipo
   */
  const obtenerDocumentosPorFlujo = async (flujoTipoId: number) => {
    return obtenerDocumentosTipos(flujoTipoId);
  };

  /**
   * Activar/desactivar un tipo de documento
   * @param id - ID del tipo de documento
   * @param activo - Nuevo estado
   */
  const cambiarEstadoDocumento = async (id: number, activo: boolean) => {
    return actualizarDocumentoTipo(id, { activo });
  };

  return {
    // Estado
    loading: loading,
    error: error,

    // Métodos
    obtenerDocumentosTipos,
    obtenerDocumentoTipoPorId,
    crearDocumentoTipo,
    actualizarDocumentoTipo,
    eliminarDocumentoTipo,
    obtenerDocumentosPorFlujo,
    cambiarEstadoDocumento
  };
};
