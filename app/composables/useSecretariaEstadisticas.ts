/**
 * Composable para obtener las Estadísticas del Dashboard de Secretaría
 * 
 * Endpoints conectados:
 * - GET /api/secretaria/estadisticas/dashboard → obtenerEstadisticasDashboard()
 */

export interface EstadisticasDashboard {
  // Estadísticas generales
  totales: {
    flujos_activos: number;
    documentos_totales: number;
    documentos_pendientes: number;
    documentos_completados_mes: number;
    documentos_atrasados: number;
  };

  // Distribución por estado
  por_estado: Array<{
    estado: string;
    cantidad: number;
    porcentaje: number;
  }>;

  // Distribución por prioridad
  por_prioridad: Array<{
    prioridad: string;
    cantidad: number;
    color: string;
  }>;

  // Flujos más usados
  flujos_mas_usados: Array<{
    flujo_id: number;
    flujo_nombre: string;
    flujo_icono: string;
    cantidad_documentos: number;
    promedio_dias: number;
  }>;

  // Actividad reciente
  actividad_reciente: Array<{
    id: number;
    tipo: 'creado' | 'actualizado' | 'completado' | 'aprobado' | 'rechazado';
    descripcion: string;
    documento_id: number;
    documento_titulo: string;
    usuario: string;
    fecha: string;
  }>;

  // Documentos que requieren aprobación
  pendientes_aprobacion: Array<{
    documento_id: number;
    documento_titulo: string;
    flujo_nombre: string;
    prioridad: string;
    solicitante: string;
    fecha_solicitud: string;
    dias_esperando: number;
  }>;

  // Documentos urgentes/vencidos
  documentos_urgentes: Array<{
    documento_id: number;
    documento_titulo: string;
    tipo: string;
    fecha_limite: string;
    dias_restantes: number;
    estado: string;
  }>;

  // Rendimiento del mes
  rendimiento_mensual: {
    documentos_iniciados: number;
    documentos_completados: number;
    tiempo_promedio_dias: number;
    tasa_cumplimiento: number; // porcentaje
  };

  // Gráficos de tendencia (últimos 7 días o 30 días)
  tendencia_diaria: Array<{
    fecha: string;
    iniciados: number;
    completados: number;
    pendientes: number;
  }>;
}

export const useSecretariaEstadisticas = () => {
  const loading = ref(false);
  const error = ref<Error | null>(null);

  /**
   * Obtener estadísticas completas del dashboard
   * @param periodo - Periodo de tiempo para las estadísticas ('dia', 'semana', 'mes', 'trimestre', 'año')
   */
  const obtenerEstadisticasDashboard = async (periodo: string = 'mes'): Promise<EstadisticasDashboard> => {
    loading.value = true;
    error.value = null;

    try {
      // Usamos $fetch en lugar de useFetch para evitar el error de mounted
      const response = await $fetch<{
        success: boolean;
        data: EstadisticasDashboard;
        message?: string;
      }>('/api/secretaria/estadisticas', {
        method: 'GET',
        params: { periodo }
      });

      if (!response.success) {
        throw new Error(response.message || 'Error al obtener estadísticas');
      }

      console.log('Respuesta de obtenerEstadisticasDashboard:', response);

      return response.data;
    } catch (err) {
      error.value = err as Error;
      console.error('Error en obtenerEstadisticasDashboard:', err);
      throw err;
    } finally {
      loading.value = false;
    }
  };

  /**
   * Obtener estadísticas básicas (solo totales)
   */
  const obtenerEstadisticasBasicas = async () => {
    const estadisticas = await obtenerEstadisticasDashboard('mes');
    return estadisticas.totales;
  };

  /**
   * Obtener actividad reciente
   * @param limite - Número máximo de actividades a devolver
   */
  const obtenerActividadReciente = async (limite: number = 10) => {
    try {
      const estadisticas = await obtenerEstadisticasDashboard('mes');
      console.log('Estadísticas obtenidas para actividad reciente padre:', estadisticas.actividades_recientes);
      // ✅ CORRECCIÓN: Verificar que actividades_recientes existe y es un array
      if (!Array.isArray(estadisticas.actividades_recientes)) {
        console.warn('actividades_recientes no está definido o no es un array, retornando array vacío');
        return [];
      }
      console.log('Puedo pasar a la validacion actividades_recientes obtenida:', estadisticas.actividades_recientes);
      return estadisticas.actividades_recientes.slice(0, limite);
    } catch (err) {
      console.error('Error en obtenerActividadReciente:', err);
      return []; // Retornar array vacío en caso de error
    }
  };

  /**
   * Obtener documentos pendientes de aprobación
   */
  const obtenerPendientesAprobacion = async () => {
    try {
      const estadisticas = await obtenerEstadisticasDashboard('mes');
      return estadisticas.pendientes_aprobacion || [];
    } catch (err) {
      console.error('Error en obtenerPendientesAprobacion:', err);
      return [];
    }
  };

  /**
   * Obtener documentos urgentes
   */
  const obtenerDocumentosUrgentes = async () => {
    try {
      const estadisticas = await obtenerEstadisticasDashboard('mes');
      return estadisticas.documentos_por_prioridad || [];
    } catch (err) {
      console.error('Error en obtenerDocumentosUrgentes:', err);
      return [];
    }
  };

  /**
   * Calcular color para prioridad
   * @param prioridad - Nivel de prioridad
   */
  const obtenerColorPrioridad = (prioridad: string): string => {
    const colores: Record<string, string> = {
      'urgente': '#EF4444', // red-500
      'alta': '#F59E0B',    // amber-500
      'media': '#10B981',   // green-500
      'baja': '#6B7280'     // gray-500
    };
    return colores[prioridad.toLowerCase()] || colores['media'];
  };

  /**
   * Calcular color para estado
   * @param estado - Estado del documento
   */
  const obtenerColorEstado = (estado: string): string => {
    const colores: Record<string, string> = {
      'borrador': '#9CA3AF',       // gray-400
      'en_proceso': '#3B82F6',     // blue-500
      'en_revision': '#F59E0B',    // amber-500
      'aprobado': '#10B981',       // green-500
      'rechazado': '#EF4444',      // red-500
      'completado': '#059669',     // green-600
      'cancelado': '#6B7280'       // gray-500
    };
    return colores[estado.toLowerCase()] || colores['en_proceso'];
  };

  /**
   * Formatear fecha relativa (ej: "Hace 2 días")
   * @param fecha - Fecha en formato ISO
   */
  const formatearFechaRelativa = (fecha: string): string => {
    const ahora = new Date();
    const fechaObj = new Date(fecha);
    const diffMs = ahora.getTime() - fechaObj.getTime();
    const diffDias = Math.floor(diffMs / (1000 * 60 * 60 * 24));
    const diffHoras = Math.floor(diffMs / (1000 * 60 * 60));
    const diffMinutos = Math.floor(diffMs / (1000 * 60));

    if (diffDias > 0) {
      return `Hace ${diffDias} ${diffDias === 1 ? 'día' : 'días'}`;
    } else if (diffHoras > 0) {
      return `Hace ${diffHoras} ${diffHoras === 1 ? 'hora' : 'horas'}`;
    } else if (diffMinutos > 0) {
      return `Hace ${diffMinutos} ${diffMinutos === 1 ? 'minuto' : 'minutos'}`;
    } else {
      return 'Hace un momento';
    }
  };

  /**
   * Calcular tendencia (positiva/negativa) comparando dos períodos
   * @param actual - Valor actual
   * @param anterior - Valor anterior
   */
  const calcularTendencia = (actual: number, anterior: number): {
    porcentaje: number;
    tipo: 'aumento' | 'disminucion' | 'igual';
    color: string;
  } => {
    if (anterior === 0) {
      return {
        porcentaje: actual > 0 ? 100 : 0,
        tipo: actual > 0 ? 'aumento' : 'igual',
        color: actual > 0 ? '#10B981' : '#6B7280'
      };
    }

    const porcentaje = Math.round(((actual - anterior) / anterior) * 100);
    
    return {
      porcentaje: Math.abs(porcentaje),
      tipo: porcentaje > 0 ? 'aumento' : porcentaje < 0 ? 'disminucion' : 'igual',
      color: porcentaje > 0 ? '#10B981' : porcentaje < 0 ? '#EF4444' : '#6B7280'
    };
  };

  return {
    // Estado
    loading: loading,
    error: error,

    // Métodos
    obtenerEstadisticasDashboard,
    obtenerEstadisticasBasicas,
    obtenerActividadReciente,
    obtenerPendientesAprobacion,
    obtenerDocumentosUrgentes,

    // Utilidades
    obtenerColorPrioridad,
    obtenerColorEstado,
    formatearFechaRelativa,
    calcularTendencia
  };
};