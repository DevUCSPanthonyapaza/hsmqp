import { ref } from 'vue'

interface ErrorInfo {
  tipo: 'validacion' | 'autenticacion' | 'permisos' | 'no_encontrado' | 'conflicto' | 'servidor' | 'conexion' | 'timeout' | 'generico'
  mensaje: string
  detalles?: string
  codigo?: number
  campo?: string
}

export const useErrorHandler = () => {
  const erroresFormulario = ref<{ [campo: string]: string }>({})
  const errorGlobal = ref<ErrorInfo | null>(null)
  const loading = ref(false)

  // Función principal para manejar errores de API
  const manejarError = (error: any, contexto?: string): ErrorInfo => {
    console.error(`Error${contexto ? ` en ${contexto}` : ''}:`, error)

    let errorInfo: ErrorInfo

    // Determinar tipo de error según el código de estado
    if (error.statusCode || error.status) {
      const codigo = error.statusCode || error.status
      
      switch (codigo) {
        case 400:
          errorInfo = {
            tipo: 'validacion',
            mensaje: 'Datos inválidos',
            detalles: error.data?.message || error.message || 'Los datos enviados no son válidos',
            codigo
          }
          break
        case 401:
          errorInfo = {
            tipo: 'autenticacion',
            mensaje: 'No autorizado',
            detalles: 'Su sesión ha expirado. Por favor, inicie sesión nuevamente',
            codigo
          }
          break
        case 403:
          errorInfo = {
            tipo: 'permisos',
            mensaje: 'Sin permisos',
            detalles: 'No tiene permisos para realizar esta acción',
            codigo
          }
          break
        case 404:
          errorInfo = {
            tipo: 'no_encontrado',
            mensaje: 'No encontrado',
            detalles: 'El recurso solicitado no fue encontrado',
            codigo
          }
          break
        case 409:
          errorInfo = {
            tipo: 'conflicto',
            mensaje: 'Conflicto',
            detalles: error.data?.message || 'El recurso ya existe o está en conflicto',
            codigo
          }
          break
        case 422:
          errorInfo = {
            tipo: 'validacion',
            mensaje: 'Error de validación',
            detalles: error.data?.message || 'Los datos no cumplen con los requisitos',
            codigo
          }
          break
        case 500:
        case 502:
        case 503:
        case 504:
          errorInfo = {
            tipo: 'servidor',
            mensaje: 'Error del servidor',
            detalles: 'Ha ocurrido un error interno. Intente nuevamente en unos momentos',
            codigo
          }
          break
        default:
          errorInfo = {
            tipo: 'generico',
            mensaje: 'Error inesperado',
            detalles: error.message || `Error ${codigo}`,
            codigo
          }
      }
    } else if (error.name === 'FetchError' || error.code === 'NETWORK_ERROR') {
      errorInfo = {
        tipo: 'conexion',
        mensaje: 'Error de conexión',
        detalles: 'No se pudo conectar con el servidor. Verifique su conexión a internet'
      }
    } else if (error.name === 'TimeoutError' || error.code === 'TIMEOUT') {
      errorInfo = {
        tipo: 'timeout',
        mensaje: 'Tiempo agotado',
        detalles: 'La operación tardó demasiado tiempo. Intente nuevamente'
      }
    } else {
      errorInfo = {
        tipo: 'generico',
        mensaje: 'Error inesperado',
        detalles: error.message || 'Ha ocurrido un error desconocido'
      }
    }

    // Manejar errores de validación específicos por campo
    if (error.data?.errors && typeof error.data.errors === 'object') {
      Object.keys(error.data.errors).forEach(campo => {
        erroresFormulario.value[campo] = error.data.errors[campo]
      })
    }

    return errorInfo
  }

  // Mostrar error usando notificaciones
  const mostrarError = (error: any, contexto?: string) => {
    const errorInfo = manejarError(error, contexto)
    
    // Usar el composable de notificaciones si está disponible
    try {
      const { error: notificarError } = useNotificaciones()
      notificarError(errorInfo.mensaje, errorInfo.detalles)
    } catch {
      // Si no está disponible el composable, usar console
      console.error('Error:', errorInfo.mensaje, errorInfo.detalles)
    }

    return errorInfo
  }

  // Manejar errores de formulario específicamente
  const manejarErrorFormulario = (error: any, formulario?: any) => {
    const errorInfo = manejarError(error, 'formulario')

    // Limpiar errores previos
    erroresFormulario.value = {}

    // Mapear errores específicos por campo
    if (error.data?.errors) {
      Object.keys(error.data.errors).forEach(campo => {
        const mensaje = Array.isArray(error.data.errors[campo]) 
          ? error.data.errors[campo][0] 
          : error.data.errors[campo]
        
        erroresFormulario.value[campo] = mensaje
        
        // Si se proporciona el objeto formulario, marcar el campo como inválido
        if (formulario && formulario[campo] !== undefined) {
          formulario[`${campo}_invalid`] = true
        }
      })
    }

    // Mostrar error general si no hay errores específicos por campo
    if (Object.keys(erroresFormulario.value).length === 0) {
      mostrarError(error, 'formulario')
    }

    return errorInfo
  }

  // Ejecutar operación con manejo de errores
  const ejecutarConManejo = async <T>(
    operacion: () => Promise<T>,
    contexto?: string,
    mostrarNotificacion: boolean = true
  ): Promise<{ success: boolean; data?: T; error?: ErrorInfo }> => {
    loading.value = true
    errorGlobal.value = null
    
    try {
      const resultado = await operacion()
      return { success: true, data: resultado }
    } catch (error) {
      const errorInfo = manejarError(error, contexto)
      errorGlobal.value = errorInfo
      
      if (mostrarNotificacion) {
        mostrarError(error, contexto)
      }
      
      return { success: false, error: errorInfo }
    } finally {
      loading.value = false
    }
  }

  // Reintentar operación con backoff exponencial
  const reintentarOperacion = async <T>(
    operacion: () => Promise<T>,
    maxIntentos: number = 3,
    delayInicial: number = 1000,
    contexto?: string
  ): Promise<T> => {
    let ultimoError: any
    
    for (let intento = 1; intento <= maxIntentos; intento++) {
      try {
        return await operacion()
      } catch (error) {
        ultimoError = error
        const errorInfo = manejarError(error, contexto)
        
        // No reintentar para ciertos tipos de error
        if (['autenticacion', 'permisos', 'validacion', 'no_encontrado'].includes(errorInfo.tipo)) {
          throw error
        }
        
        // Si no es el último intento, esperar antes de reintentar
        if (intento < maxIntentos) {
          const delay = delayInicial * Math.pow(2, intento - 1) // Backoff exponencial
          await new Promise(resolve => setTimeout(resolve, delay))
        }
      }
    }
    
    throw ultimoError
  }

  // Validar respuesta de API
  const validarRespuesta = (response: any) => {
    if (!response) {
      throw new Error('Respuesta vacía del servidor')
    }

    if (response.error) {
      throw new Error(response.error)
    }

    if (response.success === false) {
      const error = new Error(response.message || 'Error en la operación')
      ;(error as any).data = response
      throw error
    }

    return response
  }

  // Obtener error de campo específico
  const obtenerErrorCampo = (campo: string): string | undefined => {
    return erroresFormulario.value[campo]
  }

  // Verificar si un campo tiene error
  const tieneErrorCampo = (campo: string): boolean => {
    return !!erroresFormulario.value[campo]
  }

  // Limpiar errores
  const limpiarErrores = () => {
    erroresFormulario.value = {}
    errorGlobal.value = null
  }

  const limpiarErrorCampo = (campo: string) => {
    delete erroresFormulario.value[campo]
  }

  // Establecer error de campo manualmente
  const establecerErrorCampo = (campo: string, mensaje: string) => {
    erroresFormulario.value[campo] = mensaje
  }

  // Obtener clase CSS para campo con error
  const obtenerClaseError = (campo: string): string => {
    return tieneErrorCampo(campo) 
      ? 'border-red-500 focus:border-red-500 focus:ring-red-500' 
      : 'border-gray-300 focus:border-blue-500 focus:ring-blue-500'
  }

  // Obtener color de estado para notificaciones
  const obtenerColorTipoError = (tipo: ErrorInfo['tipo']): string => {
    const colores = {
      validacion: 'bg-yellow-50 border-yellow-200 text-yellow-800',
      autenticacion: 'bg-red-50 border-red-200 text-red-800',
      permisos: 'bg-orange-50 border-orange-200 text-orange-800',
      no_encontrado: 'bg-gray-50 border-gray-200 text-gray-800',
      conflicto: 'bg-purple-50 border-purple-200 text-purple-800',
      servidor: 'bg-red-50 border-red-200 text-red-800',
      conexion: 'bg-blue-50 border-blue-200 text-blue-800',
      timeout: 'bg-indigo-50 border-indigo-200 text-indigo-800',
      generico: 'bg-gray-50 border-gray-200 text-gray-800'
    }
    return colores[tipo]
  }

  // Formatear error para logging
  const formatearErrorParaLog = (error: any, contexto?: string) => {
    return {
      timestamp: new Date().toISOString(),
      contexto: contexto || 'desconocido',
      mensaje: error.message || 'Error sin mensaje',
      stack: error.stack,
      codigo: error.statusCode || error.status,
      datos: error.data,
      url: typeof window !== 'undefined' ? window.location.href : 'servidor',
      userAgent: typeof navigator !== 'undefined' ? navigator.userAgent : 'desconocido'
    }
  }

  return {
    // Estado
    erroresFormulario: readonly(erroresFormulario),
    errorGlobal: readonly(errorGlobal),
    loading: readonly(loading),

    // Métodos principales
    manejarError,
    mostrarError,
    manejarErrorFormulario,
    ejecutarConManejo,
    reintentarOperacion,
    validarRespuesta,

    // Gestión de errores de campos
    obtenerErrorCampo,
    tieneErrorCampo,
    establecerErrorCampo,
    limpiarErrorCampo,
    limpiarErrores,

    // Utilidades
    obtenerClaseError,
    obtenerColorTipoError,
    formatearErrorParaLog
  }
}