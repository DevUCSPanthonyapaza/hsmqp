/**
 * Composable para gestionar los Campos Personalizados de Secretaría
 */

export interface CampoPersonalizado {
  id: string;
  codigo: string;
  nombre: string;
  label: string;
  tipo: 'text' | 'number' | 'currency' | 'date' | 'datetime' | 'select' | 'textarea' | 'email' | 'phone' | 'file';
  requerido: number;
  opciones?: string[] | null;
  validacion?: Record<string, any> | null;
  valor_default?: string | null;
  placeholder?: string | null;
  descripcion?: string | null;
  orden_display: number;
  activo: number;
  created_at?: string;
  updated_at?: string;
}

export const useSecretariaCampos = () => {
  const camposLoading = ref(false);
  const camposError = ref<Error | null>(null);

  /**
   * Obtener todos los campos personalizados
   */
  const obtenerCampos = async () => {
    camposLoading.value = true;
    camposError.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: CampoPersonalizado[];
        total: number;
        message?: string;
      }>('/api/secretaria/campos-personalizados', {
        method: 'GET'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener campos personalizados');
      }

      return response.data;
    } catch (err: any) {
      const error = new Error(err.data?.message || err.message || 'Error desconocido al obtener campos');
      camposError.value = error;
      console.error('Error en obtenerCampos:', err);
      throw error;
    } finally {
      camposLoading.value = false;
    }
  };

  /**
   * Obtener un campo personalizado por ID
   */
  const obtenerCampoPorId = async (id: string) => {
    camposLoading.value = true;
    camposError.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: CampoPersonalizado;
        message?: string;
      }>(`/api/secretaria/campos-personalizados/${id}`, {
        method: 'GET'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener campo personalizado');
      }

      return response.data;
    } catch (err: any) {
      const error = new Error(err.data?.message || err.message || 'Error desconocido al obtener campo');
      camposError.value = error;
      console.error('Error en obtenerCampoPorId:', err);
      throw error;
    } finally {
      camposLoading.value = false;
    }
  };

  /**
   * Crear un nuevo campo personalizado
   */
  const crearCampo = async (campoData: Partial<CampoPersonalizado>) => {
    camposLoading.value = true;
    camposError.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: CampoPersonalizado;
        message?: string;
      }>('/api/secretaria/campos-personalizados', {
        method: 'POST',
        body: campoData
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al crear campo personalizado');
      }

      return response.data;
    } catch (err: any) {
      const error = new Error(err.data?.message || err.message || 'Error desconocido al crear campo');
      camposError.value = error;
      console.error('Error en crearCampo:', err);
      throw error;
    } finally {
      camposLoading.value = false;
    }
  };

  /**
   * Actualizar un campo personalizado existente
   */
  const actualizarCampo = async (id: string, campoData: Partial<CampoPersonalizado>) => {
    camposLoading.value = true;
    camposError.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        data: CampoPersonalizado;
        message?: string;
      }>(`/api/secretaria/campos-personalizados/${id}`, {
        method: 'PUT',
        body: campoData
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al actualizar campo personalizado');
      }

      return response.data;
    } catch (err: any) {
      const error = new Error(err.data?.message || err.message || 'Error desconocido al actualizar campo');
      camposError.value = error;
      console.error('Error en actualizarCampo:', err);
      throw error;
    } finally {
      camposLoading.value = false;
    }
  };

  /**
   * Eliminar un campo personalizado
   */
  const eliminarCampo = async (id: string) => {
    camposLoading.value = true;
    camposError.value = null;

    try {
      const response = await $fetch<{
        success: boolean;
        message?: string;
      }>(`/api/secretaria/campos-personalizados/${id}`, {
        method: 'DELETE'
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al eliminar campo personalizado');
      }

      return response;
    } catch (err: any) {
      const error = new Error(err.data?.message || err.message || 'Error desconocido al eliminar campo');
      camposError.value = error;
      console.error('Error en eliminarCampo:', err);
      throw error;
    } finally {
      camposLoading.value = false;
    }
  };

  /**
   * Obtener campos por tipo
   */
  const obtenerCamposPorTipo = async (tipo: CampoPersonalizado['tipo']) => {
    camposLoading.value = true;
    camposError.value = null;

    try {
      const campos = await obtenerCampos();
      return campos.filter(campo => campo.tipo === tipo);
    } catch (err: any) {
      const error = new Error(err.message || 'Error al obtener campos por tipo');
      camposError.value = error;
      console.error('Error en obtenerCamposPorTipo:', err);
      throw error;
    } finally {
      camposLoading.value = false;
    }
  };

  /**
   * Obtener solo campos activos
   */
  const obtenerCamposActivos = async () => {
    camposLoading.value = true;
    camposError.value = null;

    try {
      const campos = await obtenerCampos();
      return campos.filter(campo => campo.activo === 1);
    } catch (err: any) {
      const error = new Error(err.message || 'Error al obtener campos activos');
      camposError.value = error;
      console.error('Error en obtenerCamposActivos:', err);
      throw error;
    } finally {
      camposLoading.value = false;
    }
  };

  /**
   * Validar un valor según las reglas del campo
   */
  const validarValorCampo = (campo: CampoPersonalizado, valor: any): { valido: boolean; mensaje?: string } => {
    // Campo requerido
    if (campo.requerido === 1 && (!valor || valor === '')) {
      return { valido: false, mensaje: `${campo.label} es requerido` };
    }

    // Si no hay valor y no es requerido, es válido
    if (!valor && campo.requerido === 0) {
      return { valido: true };
    }

    // Validaciones por tipo
    switch (campo.tipo) {
      case 'email':
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(valor)) {
          return { valido: false, mensaje: 'Email inválido' };
        }
        break;

      case 'phone':
        const phoneRegex = /^\d{9,15}$/;
        if (!phoneRegex.test(valor.replace(/[\s\-\(\)]/g, ''))) {
          return { valido: false, mensaje: 'Teléfono inválido' };
        }
        break;

      case 'number':
      case 'currency':
        if (isNaN(Number(valor))) {
          return { valido: false, mensaje: 'Debe ser un número válido' };
        }
        break;

      case 'date':
      case 'datetime':
        const date = new Date(valor);
        if (isNaN(date.getTime())) {
          return { valido: false, mensaje: 'Fecha inválida' };
        }
        break;
    }

    // Validaciones personalizadas del campo
    if (campo.validacion) {
      const validacion = campo.validacion;

      if (validacion.minLength && valor.length < validacion.minLength) {
        return { valido: false, mensaje: `Debe tener al menos ${validacion.minLength} caracteres` };
      }

      if (validacion.maxLength && valor.length > validacion.maxLength) {
        return { valido: false, mensaje: `Debe tener máximo ${validacion.maxLength} caracteres` };
      }

      if (validacion.min && Number(valor) < validacion.min) {
        return { valido: false, mensaje: `Debe ser mayor o igual a ${validacion.min}` };
      }

      if (validacion.max && Number(valor) > validacion.max) {
        return { valido: false, mensaje: `Debe ser menor o igual a ${validacion.max}` };
      }

      if (validacion.pattern) {
        const regex = new RegExp(validacion.pattern);
        if (!regex.test(valor)) {
          return { valido: false, mensaje: validacion.patternMessage || 'Formato inválido' };
        }
      }
    }

    return { valido: true };
  };

  return {
    // Estado
    loading: readonly(camposLoading),
    error: readonly(camposError),

    // Métodos CRUD
    obtenerCampos,
    obtenerCampoPorId,
    crearCampo,
    actualizarCampo,
    eliminarCampo,

    // Métodos de filtrado
    obtenerCamposPorTipo,
    obtenerCamposActivos,

    // Utilidades
    validarValorCampo
  };
};