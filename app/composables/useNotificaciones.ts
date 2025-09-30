import { ref, computed } from 'vue'

interface Notificacion {
  id: string
  tipo: 'success' | 'error' | 'warning' | 'info'
  titulo: string
  mensaje?: string
  duracion?: number
  persistente?: boolean
  acciones?: Array<{
    texto: string
    accion: () => void
    tipo?: 'primary' | 'secondary'
  }>
  timestamp: number
}

export const useNotificaciones = () => {
  const notificaciones = ref<Notificacion[]>([])
  const maxNotificaciones = ref(5)

  // Computed
  const hayNotificaciones = computed(() => notificaciones.value.length > 0)
  
  const notificacionesVisibles = computed(() => 
    notificaciones.value.slice(0, maxNotificaciones.value)
  )

  const contadorNotificaciones = computed(() => notificaciones.value.length)

  // Generar ID único
  const generarId = (): string => {
    return `notif_${Date.now()}_${Math.random().toString(36).substring(2, 11)}`
  }

  // Agregar notificación
  const agregar = (notificacion: Omit<Notificacion, 'id' | 'timestamp'>): string => {
    const id = generarId()
    const nuevaNotificacion: Notificacion = {
      ...notificacion,
      id,
      timestamp: Date.now(),
      duracion: notificacion.duracion || (notificacion.persistente ? 0 : 5000)
    }

    notificaciones.value.unshift(nuevaNotificacion)

    // Auto-remover si no es persistente
    if (!notificacion.persistente && nuevaNotificacion.duracion && nuevaNotificacion.duracion > 0) {
      setTimeout(() => {
        remover(id)
      }, nuevaNotificacion.duracion)
    }

    // Limitar número de notificaciones
    if (notificaciones.value.length > maxNotificaciones.value * 2) {
      notificaciones.value = notificaciones.value.slice(0, maxNotificaciones.value * 2)
    }

    return id
  }

  // Métodos de conveniencia para diferentes tipos
  const exito = (titulo: string, mensaje?: string, opciones?: Partial<Notificacion>): string => {
    return agregar({
      tipo: 'success',
      titulo,
      mensaje,
      ...opciones
    })
  }

  const error = (titulo: string, mensaje?: string, opciones?: Partial<Notificacion>): string => {
    return agregar({
      tipo: 'error',
      titulo,
      mensaje,
      persistente: true, // Los errores son persistentes por defecto
      ...opciones
    })
  }

  const advertencia = (titulo: string, mensaje?: string, opciones?: Partial<Notificacion>): string => {
    return agregar({
      tipo: 'warning',
      titulo,
      mensaje,
      duracion: 7000, // Más tiempo para advertencias
      ...opciones
    })
  }

  const info = (titulo: string, mensaje?: string, opciones?: Partial<Notificacion>): string => {
    return agregar({
      tipo: 'info',
      titulo,
      mensaje,
      ...opciones
    })
  }

  // Remover notificación
  const remover = (id: string): void => {
    const index = notificaciones.value.findIndex(n => n.id === id)
    if (index !== -1) {
      notificaciones.value.splice(index, 1)
    }
  }

  // Remover todas las notificaciones
  const limpiar = (): void => {
    notificaciones.value = []
  }

  // Remover por tipo
  const limpiarPorTipo = (tipo: Notificacion['tipo']): void => {
    notificaciones.value = notificaciones.value.filter(n => n.tipo !== tipo)
  }

  // Remover notificaciones antiguas
  const limpiarAntiguas = (tiempoLimite: number = 30000): void => {
    const ahora = Date.now()
    notificaciones.value = notificaciones.value.filter(n => 
      n.persistente || (ahora - n.timestamp) < tiempoLimite
    )
  }

  // Marcar como leída (para futuras funcionalidades)
  const marcarComoLeida = (id: string): void => {
    const notificacion = notificaciones.value.find(n => n.id === id)
    if (notificacion) {
      // Aquí se podría agregar una propiedad 'leida' en el futuro
      // Por ahora, simplemente la removemos
      remover(id)
    }
  }

  // Obtener notificación por ID
  const obtener = (id: string): Notificacion | undefined => {
    return notificaciones.value.find(n => n.id === id)
  }

  // Configurar límite de notificaciones
  const configurarLimite = (limite: number): void => {
    maxNotificaciones.value = Math.max(1, Math.min(10, limite))
  }

  // Métodos para casos de uso específicos del sistema
  const exitoOperacion = (operacion: string, entidad?: string): string => {
    const mensaje = entidad 
      ? `${entidad} ${operacion} correctamente`
      : `Operación ${operacion} completada`
    
    return exito('Operación exitosa', mensaje)
  }

  const errorOperacion = (operacion: string, error: string, entidad?: string): string => {
    const titulo = entidad 
      ? `Error al ${operacion} ${entidad}`
      : `Error en la operación`
    
    return error(titulo, error)
  }

  const errorValidacion = (errores: string[] | string): string => {
    const mensaje = Array.isArray(errores) 
      ? errores.join(', ')
      : errores
    
    return error('Error de validación', mensaje)
  }

  const errorConexion = (): string => {
    return error(
      'Error de conexión',
      'No se pudo conectar con el servidor. Verifique su conexión a internet.',
      {
        acciones: [
          {
            texto: 'Reintentar',
            accion: () => window.location.reload(),
            tipo: 'primary'
          }
        ]
      }
    )
  }

  const errorPermisos = (): string => {
    return error(
      'Sin permisos',
      'No tiene permisos suficientes para realizar esta acción.',
      {
        acciones: [
          {
            texto: 'Contactar administrador',
            accion: () => {
              // Aquí se podría abrir un modal de contacto o redirigir
              console.log('Contactar administrador')
            },
            tipo: 'secondary'
          }
        ]
      }
    )
  }

  const exitoGuardado = (entidad: string = 'registro'): string => {
    return exito('Guardado exitoso', `El ${entidad} se guardó correctamente`)
  }

  const exitoEliminado = (entidad: string = 'registro'): string => {
    return exito('Eliminado exitoso', `El ${entidad} se eliminó correctamente`)
  }

  const exitoActualizado = (entidad: string = 'registro'): string => {
    return exito('Actualización exitosa', `El ${entidad} se actualizó correctamente`)
  }

  const advertenciaFormulario = (mensaje: string = 'Hay campos que requieren atención'): string => {
    return advertencia('Revisar formulario', mensaje)
  }

  const infoSesion = (mensaje: string): string => {
    return info('Información de sesión', mensaje, { duracion: 3000 })
  }

  // Utilidades para obtener estilos
  const obtenerColorTipo = (tipo: Notificacion['tipo']): string => {
    const colores = {
      success: 'bg-green-50 border-green-200 text-green-800',
      error: 'bg-red-50 border-red-200 text-red-800',
      warning: 'bg-yellow-50 border-yellow-200 text-yellow-800',
      info: 'bg-blue-50 border-blue-200 text-blue-800'
    }
    return colores[tipo]
  }

  const obtenerIconoTipo = (tipo: Notificacion['tipo']): string => {
    const iconos = {
      success: '✓',
      error: '✕',
      warning: '⚠',
      info: 'ℹ'
    }
    return iconos[tipo]
  }

  // Formatear tiempo transcurrido
  const formatearTiempo = (timestamp: number): string => {
    const ahora = Date.now()
    const diferencia = ahora - timestamp
    const segundos = Math.floor(diferencia / 1000)
    const minutos = Math.floor(segundos / 60)
    const horas = Math.floor(minutos / 60)

    if (segundos < 60) {
      return 'Hace un momento'
    } else if (minutos < 60) {
      return `Hace ${minutos} minuto${minutos > 1 ? 's' : ''}`
    } else if (horas < 24) {
      return `Hace ${horas} hora${horas > 1 ? 's' : ''}`
    } else {
      return new Date(timestamp).toLocaleDateString()
    }
  }

  // Auto-limpieza periódica
  const iniciarAutoLimpieza = (intervalo: number = 60000): void => {
    setInterval(() => {
      limpiarAntiguas()
    }, intervalo)
  }

  return {
    // Estado
    notificaciones: readonly(notificaciones),
    maxNotificaciones: readonly(maxNotificaciones),

    // Computed
    hayNotificaciones,
    notificacionesVisibles,
    contadorNotificaciones,

    // Métodos principales
    agregar,
    remover,
    limpiar,
    limpiarPorTipo,
    limpiarAntiguas,
    marcarComoLeida,
    obtener,
    configurarLimite,

    // Métodos de conveniencia
    exito,
    error,
    advertencia,
    info,

    // Métodos específicos del sistema
    exitoOperacion,
    errorOperacion,
    errorValidacion,
    errorConexion,
    errorPermisos,
    exitoGuardado,
    exitoEliminado,
    exitoActualizado,
    advertenciaFormulario,
    infoSesion,

    // Utilidades
    obtenerColorTipo,
    obtenerIconoTipo,
    formatearTiempo,
    iniciarAutoLimpieza
  }
}