/**
 * Composable para gestionar las Firmas Digitales de Documentos de Secretaría
 * 
 * Endpoints conectados:
 * - POST   /api/secretaria/documentos/[id]/firmar              → firmarDocumento()
 * - GET    /api/secretaria/documentos/[id]/firmar/imagen      → obtenerImagenFirma()
 * - GET    /api/secretaria/documentos/[id]/firmas             → obtenerFirmas()
 */

export interface Firma {
  id: number;
  documento_id: number;
  usuario_id: number;
  tipo_firma: 'digital' | 'electronica' | 'manuscrita';
  firma_base64?: string;
  firma_texto?: string;
  ip_address: string;
  user_agent: string;
  fecha_firma: string;
  verificada: boolean;
  // Datos relacionados
  usuario?: {
    id: number;
    nombre: string;
    email: string;
    rol: string;
  };
}

export interface FirmarDocumentoRequest {
  tipo_firma: 'digital' | 'electronica' | 'manuscrita';
  firma_base64?: string; // Para firmas manuscritas escaneadas
  firma_texto?: string; // Para firmas de texto simples
  comentarios?: string;
}

export const useSecretariaFirmas = () => {
  const loading = ref(false);
  const error = ref<Error | null>(null);

  /**
   * Obtener todas las firmas de un documento
   * @param documentoId - ID del documento
   */
  const obtenerFirmas = async (documentoId: number) => {
    loading.value = true;
    error.value = null;

    try {
      const { data, error: fetchError } = await useFetch<{
        success: boolean;
        data: Firma[];
        message?: string;
      }>(`/api/secretaria/documentos/${documentoId}/firmas`, {
        method: 'GET'
      });

      if (fetchError.value || !data.value?.success) {
        throw new Error(data.value?.message || 'Error al obtener firmas');
      }

      return data.value.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en obtenerFirmas:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Firmar un documento
   * @param documentoId - ID del documento
   * @param firmaData - Datos de la firma
   */
  const firmarDocumento = async (documentoId: number, firmaData: FirmarDocumentoRequest) => {
    loading.value = true;
    error.value = null;

    try {
      const { data, error: fetchError } = await useFetch<{
        success: boolean;
        data: Firma;
        message?: string;
      }>(`/api/secretaria/documentos/${documentoId}/firmar`, {
        method: 'POST',
        body: firmaData
      });

      if (fetchError.value || !data.value?.success) {
        throw new Error(data.value?.message || 'Error al firmar documento');
      }

      return data.value.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en firmarDocumento:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Obtener la imagen de una firma
   * @param documentoId - ID del documento
   * @param firmaId - ID de la firma
   */
  const obtenerImagenFirma = async (documentoId: number, firmaId: number) => {
    loading.value = true;
    error.value = null;

    try {
      const { data, error: fetchError } = await useFetch<{
        success: boolean;
        data: { firma_base64: string };
        message?: string;
      }>(`/api/secretaria/documentos/${documentoId}/firmar/imagen`, {
        method: 'GET',
        params: { firma_id: firmaId.toString() }
      });

      if (fetchError.value || !data.value?.success) {
        throw new Error(data.value?.message || 'Error al obtener imagen de firma');
      }

      return data.value.data.firma_base64;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en obtenerImagenFirma:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Verificar si un documento requiere firma
   * @param documentoId - ID del documento
   */
  const documentoRequiereFirma = async (documentoId: number): Promise<boolean> => {
    try {
      // Este método puede usar el composable de documentos para verificar
      const { obtenerDocumentoPorId } = useSecretariaDocumentos();
      const documento = await obtenerDocumentoPorId(documentoId);
      
      // Verificar en documento_tipo si requiere_firma
      return documento.documento_tipo?.requiere_firma || false;
    } catch (err) {
      console.error('Error al verificar si requiere firma:', err);
      return false;
    }
  };

  /**
   * Verificar si un usuario ya firmó un documento
   * @param documentoId - ID del documento
   * @param usuarioId - ID del usuario
   */
  const usuarioYaFirmo = async (documentoId: number, usuarioId: number): Promise<boolean> => {
    try {
      const firmas = await obtenerFirmas(documentoId);
      return firmas.some(firma => firma.usuario_id === usuarioId);
    } catch (err) {
      console.error('Error al verificar firma de usuario:', err);
      return false;
    }
  };

  /**
   * Convertir canvas de firma a base64
   * @param canvas - Elemento canvas con la firma
   */
  const canvasToBase64 = (canvas: HTMLCanvasElement): string => {
    return canvas.toDataURL('image/png');
  };

  /**
   * Limpiar un canvas de firma
   * @param canvas - Elemento canvas a limpiar
   */
  const limpiarCanvas = (canvas: HTMLCanvasElement) => {
    const ctx = canvas.getContext('2d');
    if (ctx) {
      ctx.clearRect(0, 0, canvas.width, canvas.height);
    }
  };

  /**
   * Verificar si un canvas tiene contenido
   * @param canvas - Elemento canvas a verificar
   */
  const canvasTieneContenido = (canvas: HTMLCanvasElement): boolean => {
    const ctx = canvas.getContext('2d');
    if (!ctx) return false;

    const imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);
    return imageData.data.some(channel => channel !== 0);
  };

  return {
    // Estado
    loading: loading,
    error: error,

    // Métodos
    obtenerFirmas,
    firmarDocumento,
    obtenerImagenFirma,
    documentoRequiereFirma,
    usuarioYaFirmo,
    canvasToBase64,
    limpiarCanvas,
    canvasTieneContenido
  };
};
