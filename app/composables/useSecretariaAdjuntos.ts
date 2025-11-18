/**
 * Composable para gestionar los Adjuntos de Documentos de Secretaría
 * 
 * Endpoints conectados:
 * - GET    /api/secretaria/documentos/[id]/adjuntos           → obtenerAdjuntos()
 * - POST   /api/secretaria/documentos/[id]/adjuntos           → subirAdjunto()
 * - DELETE /api/secretaria/documentos/[id]/adjuntos/[adjuntoId] → eliminarAdjunto()
 */
export interface Adjunto {
  id: string;
  documento_id: string;
  nombre_archivo: string;
  nombre_original: string;
  ruta_archivo: string;
  tipo_mime?: string;
  tamano_bytes: number;
  es_requerido: boolean;
  uploaded_by?: string;
  created_at: string;
}

export const useSecretariaAdjuntos = () => {
  const adjuntosLoading = ref(false);
  const adjuntosError = ref<string | null>(null);
  const uploadProgress = ref(0);

  /**
   * Obtener todos los adjuntos de un documento
   */
  const obtenerAdjuntos = async (documentoId: string) => {
    if (!documentoId || documentoId === 'undefined') {
      throw new Error('ID de documento no válido');
    }

    adjuntosLoading.value = true;
    adjuntosError.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: Adjunto[];
        total: number;
        message?: string;
      }>(`/api/secretaria/documentos/${documentoId}/adjuntos`, {
        method: 'GET'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener adjuntos');
      }

      return response.data;
    } catch (err: any) {
      const errorMessage = err.data?.message || err.message || 'Error desconocido al obtener adjuntos';
      adjuntosError.value = errorMessage;
      console.error('Error en obtenerAdjuntos:', err);
      throw new Error(errorMessage);
    } finally {
      adjuntosLoading.value = false;
    }
  };

  /**
   * Subir un nuevo adjunto
   */
  const subirAdjunto = async (documentoId: string, formData: FormData) => {
    if (!documentoId || documentoId === 'undefined') {
      throw new Error('ID de documento no válido');
    }

    adjuntosLoading.value = true;
    adjuntosError.value = null;
    uploadProgress.value = 0;

    try {
      const response = await $fetch<{
        success: boolean;
        data: Adjunto;
        message?: string;
      }>(`/api/secretaria/documentos/${documentoId}/adjuntos`, {
        method: 'POST',
        body: formData
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al subir adjunto');
      }

      return response.data;
    } catch (err: any) {
      const errorMessage = err.data?.message || err.message || 'Error desconocido al subir adjunto';
      adjuntosError.value = errorMessage;
      console.error('Error en subirAdjunto:', err);
      throw new Error(errorMessage);
    } finally {
      adjuntosLoading.value = false;
      uploadProgress.value = 0;
    }
  };

  /**
   * Eliminar un adjunto
   */
  const eliminarAdjunto = async (documentoId: string, adjuntoId: string) => {
    if (!documentoId || documentoId === 'undefined' || !adjuntoId) {
      throw new Error('ID de documento o adjunto no válido');
    }

    adjuntosLoading.value = true;
    adjuntosError.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        message?: string;
      }>(`/api/secretaria/documentos/${documentoId}/adjuntos/${adjuntoId}`, {
        method: 'DELETE'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al eliminar adjunto');
      }

      return response;
    } catch (err: any) {
      const errorMessage = err.data?.message || err.message || 'Error desconocido al eliminar adjunto';
      adjuntosError.value = errorMessage;
      console.error('Error en eliminarAdjunto:', err);
      throw new Error(errorMessage);
    } finally {
      adjuntosLoading.value = false;
    }
  };

  /**
   * Descargar un adjunto
   */
  const descargarAdjunto = (rutaArchivo: string, nombreArchivo: string) => {
    try {
      const url = rutaArchivo.startsWith('/') ? rutaArchivo : `/uploads/${rutaArchivo}`;
      const link = document.createElement('a');
      link.href = url;
      link.download = nombreArchivo;
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);
    } catch (err) {
      console.error('Error al descargar adjunto:', err);
      throw new Error('Error al descargar el archivo');
    }
  };

  return {
    // Estado con nombres específicos
    adjuntosLoading: readonly(adjuntosLoading),
    adjuntosError: readonly(adjuntosError),
    uploadProgress: readonly(uploadProgress),

    // Métodos
    obtenerAdjuntos,
    subirAdjunto,
    eliminarAdjunto,
    descargarAdjunto
  };
};