export default defineNuxtRouteMiddleware((to, from) => {
  // Este middleware se ejecuta globalmente en todas las rutas
  // Maneja errores de navegación y configuración inicial

  // Configurar manejo global de errores no capturados
  if (process.client) {
    // Manejar errores de JavaScript no capturados
    window.addEventListener('error', (event) => {
      console.error('Error no capturado:', event.error)
      
      // Enviar error a servicio de logging si está configurado
      if (typeof $fetch !== 'undefined') {
        $fetch('/api/logs/error', {
          method: 'POST',
          body: {
            message: event.error?.message || 'Error desconocido',
            stack: event.error?.stack,
            url: window.location.href,
            userAgent: navigator.userAgent,
            timestamp: new Date().toISOString()
          }
        }).catch(() => {
          // Silenciar errores de logging para evitar bucles
        })
      }
    })

    // Manejar promesas rechazadas no capturadas
    window.addEventListener('unhandledrejection', (event) => {
      console.error('Promesa rechazada no capturada:', event.reason)
      
      // Enviar error a servicio de logging si está configurado
      if (typeof $fetch !== 'undefined') {
        $fetch('/api/logs/error', {
          method: 'POST',
          body: {
            message: event.reason?.message || 'Promesa rechazada',
            stack: event.reason?.stack,
            url: window.location.href,
            userAgent: navigator.userAgent,
            timestamp: new Date().toISOString()
          }
        }).catch(() => {
          // Silenciar errores de logging para evitar bucles
        })
      }
    })
  }

  // Validar rutas protegidas
  const rutasProtegidas = [
    '/ingresos',
    '/clientes',
    '/conceptos',
    '/reportes',
    '/configuracion'
  ]

  const rutaRequiereAuth = rutasProtegidas.some(ruta => 
    to.path.startsWith(ruta)
  )

  if (rutaRequiereAuth) {
    // Verificar autenticación (esto se puede expandir según el sistema de auth)
    const token = useCookie('auth-token')
    
    if (!token.value) {
      // Redirigir a login si no hay token
      return navigateTo('/login')
    }
  }

  // Validar parámetros de ruta
  if (to.params.id && !/^\d+$/.test(to.params.id as string)) {
    // Si hay un parámetro ID que no es numérico, mostrar error 404
    throw createError({
      statusCode: 404,
      statusMessage: 'Página no encontrada'
    })
  }
})

// Función auxiliar para manejar errores de API
export const handleApiError = (error: any) => {
  console.error('Error de API:', error)

  // Determinar tipo de error
  if (error.statusCode) {
    switch (error.statusCode) {
      case 400:
        return {
          tipo: 'validacion',
          mensaje: 'Datos inválidos enviados al servidor',
          detalles: error.data?.message || error.message
        }
      case 401:
        return {
          tipo: 'autenticacion',
          mensaje: 'No está autorizado para realizar esta acción',
          detalles: 'Por favor, inicie sesión nuevamente'
        }
      case 403:
        return {
          tipo: 'permisos',
          mensaje: 'No tiene permisos para realizar esta acción',
          detalles: 'Contacte al administrador si cree que esto es un error'
        }
      case 404:
        return {
          tipo: 'no_encontrado',
          mensaje: 'El recurso solicitado no fue encontrado',
          detalles: 'Verifique que la información sea correcta'
        }
      case 409:
        return {
          tipo: 'conflicto',
          mensaje: 'Conflicto con el estado actual del recurso',
          detalles: error.data?.message || 'El recurso ya existe o está en uso'
        }
      case 422:
        return {
          tipo: 'validacion',
          mensaje: 'Error de validación',
          detalles: error.data?.message || 'Los datos enviados no son válidos'
        }
      case 500:
        return {
          tipo: 'servidor',
          mensaje: 'Error interno del servidor',
          detalles: 'Intente nuevamente en unos momentos'
        }
      default:
        return {
          tipo: 'desconocido',
          mensaje: 'Error inesperado',
          detalles: error.message || 'Ha ocurrido un error inesperado'
        }
    }
  }

  // Error de red o conexión
  if (error.name === 'FetchError' || error.code === 'NETWORK_ERROR') {
    return {
      tipo: 'conexion',
      mensaje: 'Error de conexión',
      detalles: 'Verifique su conexión a internet e intente nuevamente'
    }
  }

  // Error de timeout
  if (error.name === 'TimeoutError' || error.code === 'TIMEOUT') {
    return {
      tipo: 'timeout',
      mensaje: 'Tiempo de espera agotado',
      detalles: 'La operación tardó demasiado tiempo. Intente nuevamente'
    }
  }

  // Error genérico
  return {
    tipo: 'generico',
    mensaje: 'Ha ocurrido un error',
    detalles: error.message || 'Error desconocido'
  }
}

// Función para mostrar errores al usuario
export const mostrarError = (error: any) => {
  const errorInfo = handleApiError(error)
  
  // Usar el composable de notificaciones si está disponible
  if (process.client) {
    const { error: mostrarNotificacionError } = useNotificaciones()
    mostrarNotificacionError(errorInfo.mensaje, errorInfo.detalles)
  } else {
    console.error('Error:', errorInfo.mensaje, errorInfo.detalles)
  }

  return errorInfo
}

// Función para validar respuestas de API
export const validarRespuestaApi = (response: any) => {
  if (!response) {
    throw new Error('Respuesta vacía del servidor')
  }

  if (response.error) {
    throw new Error(response.error)
  }

  if (response.success === false) {
    throw new Error(response.message || 'Error en la operación')
  }

  return response
}

// Función para reintentar operaciones
export const reintentarOperacion = async (
  operacion: () => Promise<any>,
  maxIntentos: number = 3,
  delayMs: number = 1000
): Promise<any> => {
  let ultimoError: any

  for (let intento = 1; intento <= maxIntentos; intento++) {
    try {
      return await operacion()
    } catch (error) {
      ultimoError = error
      
      // No reintentar en ciertos tipos de error
      const errorInfo = handleApiError(error)
      if (['autenticacion', 'permisos', 'validacion', 'no_encontrado'].includes(errorInfo.tipo)) {
        throw error
      }

      // Si no es el último intento, esperar antes de reintentar
      if (intento < maxIntentos) {
        await new Promise(resolve => setTimeout(resolve, delayMs * intento))
      }
    }
  }

  throw ultimoError
}

// Función para manejar errores de formulario
export const manejarErrorFormulario = (error: any, formulario?: any) => {
  const errorInfo = handleApiError(error)

  // Si hay errores de validación específicos, mapearlos al formulario
  if (error.data?.errors && formulario) {
    Object.keys(error.data.errors).forEach(campo => {
      if (formulario[campo] !== undefined) {
        // Marcar campo como inválido
        formulario[`${campo}_error`] = error.data.errors[campo]
      }
    })
  }

  return errorInfo
}