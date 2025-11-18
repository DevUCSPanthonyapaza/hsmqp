/**
 * Composable para gestionar los Flujos-Tipos de Secretaría
 * 
 * Endpoints conectados:
 * - GET    /api/secretaria/flujos-tipos           → obtenerFlujos()
 * - POST   /api/secretaria/flujos-tipos           → crearFlujo()
 * - GET    /api/secretaria/flujos-tipos/[id]      → obtenerFlujoPorId()
 * - PUT    /api/secretaria/flujos-tipos/[id]      → actualizarFlujo()
 * - DELETE /api/secretaria/flujos-tipos/[id]      → eliminarFlujo()
 */

export interface FlujoTipo {
  id: number;
  nombre: string;
  descripcion: string;
  icono: string;
  activo: boolean;
  orden: number;
  documentos_requeridos: string[];
  roles_aprobacion: string[];
  secuencia_pasos: Array<{
    orden: number;
    nombre: string;
    rol_responsable: string;
    duracion_estimada_dias?: number;
  }>;
  duracion_estimada_total?: number;
  creado_en: string;
  actualizado_en: string;
}

export interface CrearFlujoRequest {
  nombre: string;
  descripcion: string;
  icono?: string;
  activo?: boolean;
  orden?: number;
  documentos_requeridos?: string[];
  roles_aprobacion?: string[];
  secuencia_pasos?: Array<{
    orden: number;
    nombre: string;
    rol_responsable: string;
    duracion_estimada_dias?: number;
  }>;
}

export interface ActualizarFlujoRequest extends Partial<CrearFlujoRequest> {}

export const useSecretariaFlujos = () => {
  const loading = ref(false);
  const error = ref<Error | null>(null);

  /**
   * Obtener todos los flujos-tipos
   */
  const obtenerFlujos = async (activo?: boolean) => {
    loading.value = true;
    error.value = null;

    try {
      const params = activo !== undefined ? { activo: activo ? '1' : '0' } : {};
      
      // Reemplazar useFetch con $fetch
      const response = await $fetch('/api/secretaria/flujos-tipos', {
        method: 'GET',
        params
      });
      console.log('Respuesta de obtenerFlujos:', response.data);
      if (!response.success) {
        throw new Error(response.message || 'Error al obtener flujos');
      }

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en obtenerFlujos:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Obtener un flujo-tipo por ID
   */
  const obtenerFlujoPorId = async (id: number) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch(`/api/secretaria/flujos-tipos/${id}`, {
        method: 'GET'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener flujo');
      }

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en obtenerFlujoPorId:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Crear un nuevo flujo-tipo - CORREGIDO
   */
  const crearFlujo = async (flujoData: any) => {
    loading.value = true;
    error.value = null;

    try {
      // Usar $fetch en lugar de useFetch para componentes montados
      const response = await $fetch('/api/secretaria/flujos-tipos', {
        method: 'POST',
        body: flujoData,
        headers: {
          'Content-Type': 'application/json',
        }
      });

      // Validar respuesta
      if (!response || !response.success) {
        throw new Error(response?.message || 'Error al crear flujo');
      }

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en crearFlujo:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Actualizar un flujo-tipo existente
   */
  const actualizarFlujo = async (id: number, flujoData: any) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch(`/api/secretaria/flujos-tipos/${id}`, {
        method: 'PUT',
        body: flujoData,
        headers: {
          'Content-Type': 'application/json',
        }
      });

      if (!response || !response.success) {
        throw new Error(response?.message || 'Error al actualizar flujo');
      }

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en actualizarFlujo:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Eliminar un flujo-tipo
   */
  const eliminarFlujo = async (id: number) => {
    loading.value = true;
    error.value = null;

    try {
      const response = await $fetch(`/api/secretaria/flujos-tipos/${id}`, {
        method: 'DELETE'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al eliminar flujo');
      }

      return response;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en eliminarFlujo:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Activar/desactivar un flujo-tipo
   */
  const cambiarEstadoFlujo = async (id: number, activo: boolean) => {
    return actualizarFlujo(id, { activo });
  };

  /**
   * Obtener flujos activos solamente
   */
  const obtenerFlujosActivos = async () => {
    return obtenerFlujos(true);
  };

  return {
    // Estado
    loading: loading,
    error: error,

    // Métodos
    obtenerFlujos,
    obtenerFlujoPorId,
    crearFlujo,
    actualizarFlujo,
    eliminarFlujo,
    cambiarEstadoFlujo,
    obtenerFlujosActivos
  };
};