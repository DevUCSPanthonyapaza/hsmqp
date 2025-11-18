/**
 * Composable para gestionar la Configuración del Sistema de Secretaría
 * 
 * Endpoints conectados:
 * - GET /api/secretaria/configuracion     → obtenerConfiguracion()
 * - PUT /api/secretaria/configuracion     → actualizarConfiguracion()
 */

export interface ConfiguracionSistema {
  // Configuración de notificaciones
  notificaciones: {
    email_habilitado: boolean;
    recordatorios_automaticos: boolean;
    notificar_atrasos: boolean;
    notificar_aprobaciones: boolean;
    frecuencia_recordatorios: 'diaria' | 'semanal' | 'mensual';
  };

  // Límites de tiempo
  limites_tiempo: {
    tiempo_maximo_por_paso_dias: number;
    dias_recordatorio_antes_vencimiento: number;
    tiempo_inactividad_alerta_dias: number;
  };

  // Roles y permisos
  roles: Array<{
    id: number;
    nombre: string;
    descripcion: string;
    permisos: string[];
    usuarios_asignados: number;
  }>;

  // Configuración de reportes
  reportes: {
    generar_automaticamente: boolean;
    frecuencia: 'diaria' | 'semanal' | 'mensual';
    horario_generacion: string; // HH:mm
    incluir_graficos: boolean;
    destinatarios_email: string[];
  };

  // Configuración de documentos
  documentos: {
    tamanio_maximo_archivo_mb: number;
    tipos_archivo_permitidos: string[];
    requiere_firma_digital: boolean;
    almacenamiento_local: boolean;
  };

  // Configuración de flujos
  flujos: {
    permitir_saltar_pasos: boolean;
    requiere_comentario_rechazo: boolean;
    permitir_delegacion: boolean;
    notificar_cambio_responsable: boolean;
  };

  // Configuración general
  general: {
    nombre_sistema: string;
    logo_url?: string;
    zona_horaria: string;
    idioma: string;
    formato_fecha: string;
    formato_hora: string;
  };

  // Auditoría
  auditoria: {
    registrar_cambios: boolean;
    tiempo_retencion_logs_dias: number;
    notificar_cambios_criticos: boolean;
  };

  // Fechas de control
  creado_en?: string;
  actualizado_en?: string;
  actualizado_por?: number;
}

export interface ActualizarConfiguracionRequest extends Partial<ConfiguracionSistema> {}

export const useSecretariaConfiguracion = () => {
  const loading = ref(false);
  const error = ref<Error | null>(null);
  const configuracion = ref<ConfiguracionSistema | null>(null);

  /**
   * Obtener la configuración actual del sistema
   */
   const obtenerConfiguracion = async () => {
    loading.value = true
    error.value = null
    
    try {
      // USA $fetch en lugar de useFetch para llamadas en componentes montados
      const response = await $fetch('/api/secretaria/configuracion')
      return response.data
    } catch (err) {
      error.value = err as Error
      console.error('Error en obtenerConfiguracion:', err)
      throw new Error('Error al obtener configuración')
    } finally {
      loading.value = false
    }
  }

  /**
   * Actualizar la configuración del sistema
   * @param nuevaConfiguracion - Nuevos valores de configuración
   */
  const actualizarConfiguracion = async (nuevaConfiguracion: ActualizarConfiguracionRequest) => {
    loading.value = true;
    error.value = null;

    try {
      const { data, error: fetchError } = await useFetch<{
        success: boolean;
        data: ConfiguracionSistema;
        message?: string;
      }>('/api/secretaria/configuracion', {
        method: 'PUT',
        body: nuevaConfiguracion
      });

      if (fetchError.value || !data.value?.success) {
        throw new Error(data.value?.message || 'Error al actualizar configuración');
      }

      configuracion.value = data.value.data;
      return data.value.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en actualizarConfiguracion:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Actualizar solo las notificaciones
   * @param notificaciones - Nuevos valores de notificaciones
   */
  const actualizarNotificaciones = async (notificaciones: ConfiguracionSistema['notificaciones']) => {
    return actualizarConfiguracion({ notificaciones });
  };

  /**
   * Actualizar solo los límites de tiempo
   * @param limitesTiempo - Nuevos valores de límites de tiempo
   */
  const actualizarLimitesTiempo = async (limitesTiempo: ConfiguracionSistema['limites_tiempo']) => {
    return actualizarConfiguracion({ limites_tiempo: limitesTiempo });
  };

  /**
   * Actualizar solo la configuración de reportes
   * @param reportes - Nuevos valores de reportes
   */
  const actualizarConfiguracionReportes = async (reportes: ConfiguracionSistema['reportes']) => {
    return actualizarConfiguracion({ reportes });
  };

  /**
   * Obtener valor de configuración específico
   * @param ruta - Ruta del valor (ej: 'notificaciones.email_habilitado')
   */
  const obtenerValorConfiguracion = (ruta: string): any => {
    if (!configuracion.value) return null;

    const partes = ruta.split('.');
    let valor: any = configuracion.value;

    for (const parte of partes) {
      if (valor && typeof valor === 'object' && parte in valor) {
        valor = valor[parte];
      } else {
        return null;
      }
    }

    return valor;
  };

  /**
   * Verificar si una funcionalidad está habilitada
   * @param funcionalidad - Nombre de la funcionalidad
   */
  const funcionalidadHabilitada = (funcionalidad: string): boolean => {
    const valor = obtenerValorConfiguracion(funcionalidad);
    return valor === true;
  };

  /**
   * Restaurar configuración a valores por defecto
   */
  const restaurarDefecto = async () => {
    const configuracionDefecto: ActualizarConfiguracionRequest = {
      notificaciones: {
        email_habilitado: true,
        recordatorios_automaticos: true,
        notificar_atrasos: true,
        notificar_aprobaciones: true,
        frecuencia_recordatorios: 'semanal'
      },
      limites_tiempo: {
        tiempo_maximo_por_paso_dias: 7,
        dias_recordatorio_antes_vencimiento: 2,
        tiempo_inactividad_alerta_dias: 3
      },
      reportes: {
        generar_automaticamente: true,
        frecuencia: 'semanal',
        horario_generacion: '09:00',
        incluir_graficos: true,
        destinatarios_email: []
      },
      documentos: {
        tamanio_maximo_archivo_mb: 10,
        tipos_archivo_permitidos: ['pdf', 'jpg', 'jpeg', 'png', 'doc', 'docx'],
        requiere_firma_digital: false,
        almacenamiento_local: true
      },
      flujos: {
        permitir_saltar_pasos: false,
        requiere_comentario_rechazo: true,
        permitir_delegacion: true,
        notificar_cambio_responsable: true
      },
      auditoria: {
        registrar_cambios: true,
        tiempo_retencion_logs_dias: 90,
        notificar_cambios_criticos: true
      }
    };

    return actualizarConfiguracion(configuracionDefecto);
  };

  /**
   * Validar configuración antes de guardar
   * @param config - Configuración a validar
   */
  const validarConfiguracion = (config: ActualizarConfiguracionRequest): {
    valido: boolean;
    errores: string[];
  } => {
    const errores: string[] = [];

    // Validar límites de tiempo
    if (config.limites_tiempo) {
      if (config.limites_tiempo.tiempo_maximo_por_paso_dias < 1) {
        errores.push('El tiempo máximo por paso debe ser al menos 1 día');
      }
      if (config.limites_tiempo.dias_recordatorio_antes_vencimiento < 1) {
        errores.push('Los días de recordatorio deben ser al menos 1');
      }
    }

    // Validar documentos
    if (config.documentos) {
      if (config.documentos.tamanio_maximo_archivo_mb < 1 || config.documentos.tamanio_maximo_archivo_mb > 50) {
        errores.push('El tamaño máximo de archivo debe estar entre 1 y 50 MB');
      }
    }

    // Validar reportes
    if (config.reportes?.generar_automaticamente && !config.reportes.horario_generacion) {
      errores.push('Debe especificar un horario para la generación automática de reportes');
    }

    return {
      valido: errores.length === 0,
      errores
    };
  };

  return {
    // Estado
    loading: loading,
    error: error,
    configuracion: configuracion,

    // Métodos
    obtenerConfiguracion,
    actualizarConfiguracion,
    actualizarNotificaciones,
    actualizarLimitesTiempo,
    actualizarConfiguracionReportes,
    obtenerValorConfiguracion,
    funcionalidadHabilitada,
    restaurarDefecto,
    validarConfiguracion
  };
};
