// Interfaces
export interface TipoMovimiento {
  id: number
  codigo: string
  nombre: string
  tipo: 'entrada' | 'salida'
  descripcion?: string
  estado: boolean
  created_at: string
  updated_at: string
}

export interface CrearTipoMovimientoRequest {
  codigo: string
  nombre: string
  tipo: 'entrada' | 'salida'
  descripcion?: string
  estado: boolean
}

export interface PaginacionTiposMovimiento {
  paginaActual: number
  totalPaginas: number
  totalRegistros: number
  registrosPorPagina: number
}

export interface RespuestaTiposMovimiento {
  success: boolean
  data: TipoMovimiento[]
  pagination: PaginacionTiposMovimiento
  message?: string
}

export interface RespuestaTipoMovimiento {
  success: boolean
  data: TipoMovimiento
  message?: string
}

export const useTiposMovimiento = () => {
  // Función para obtener tipos de movimiento
  const obtenerTiposMovimiento = async (params?: any): Promise<RespuestaTiposMovimiento> => {
    try {
      const queryParams = new URLSearchParams()
      if (params?.page) queryParams.append('page', params.page.toString())
      if (params?.limit) queryParams.append('limit', params.limit.toString())
      if (params?.codigo) queryParams.append('codigo', params.codigo)
      if (params?.nombre) queryParams.append('nombre', params.nombre)
      if (params?.tipo) queryParams.append('tipo', params.tipo)
      if (params?.estado !== undefined) queryParams.append('estado', params.estado.toString())
      
      const url = `/api/tipos-movimiento${queryParams.toString() ? '?' + queryParams.toString() : ''}`
      const response = await $fetch<RespuestaTiposMovimiento>(url)
      
      return response
    } catch (error) {
      console.error('Error al obtener tipos de movimiento:', error)
      return {
        success: false,
        data: [],
        pagination: {
          paginaActual: 1,
          totalPaginas: 1,
          totalRegistros: 0,
          registrosPorPagina: 10
        },
        message: 'Error al obtener tipos de movimiento'
      }
    }
  }

  // Función para crear tipo de movimiento
  const crearTipoMovimiento = async (datos: CrearTipoMovimientoRequest): Promise<RespuestaTipoMovimiento> => {
    try {
      const response = await $fetch<RespuestaTipoMovimiento>('/api/tipos-movimiento', {
        method: 'POST',
        body: datos
      })
      
      return response
    } catch (error) {
      console.error('Error al crear tipo de movimiento:', error)
      return {
        success: false,
        data: {} as TipoMovimiento,
        message: 'Error al crear tipo de movimiento'
      }
    }
  }

  // Función para actualizar tipo de movimiento
  const actualizarTipoMovimiento = async (id: number, datos: CrearTipoMovimientoRequest): Promise<RespuestaTipoMovimiento> => {
    try {
      const response = await $fetch<RespuestaTipoMovimiento>(`/api/tipos-movimiento/${id}`, {
        method: 'PUT',
        body: datos
      })
      
      return response
    } catch (error) {
      console.error('Error al actualizar tipo de movimiento:', error)
      return {
        success: false,
        data: {} as TipoMovimiento,
        message: 'Error al actualizar tipo de movimiento'
      }
    }
  }

  // Función para eliminar tipo de movimiento
  const eliminarTipoMovimiento = async (id: number): Promise<{ success: boolean; message?: string }> => {
    try {
      const response = await $fetch<{ success: boolean; message?: string }>(`/api/tipos-movimiento/${id}`, {
        method: 'DELETE'
      })
      
      return response
    } catch (error) {
      console.error('Error al eliminar tipo de movimiento:', error)
      return {
        success: false,
        message: 'Error al eliminar tipo de movimiento'
      }
    }
  }

  return {
    obtenerTiposMovimiento,
    crearTipoMovimiento,
    actualizarTipoMovimiento,
    eliminarTipoMovimiento
  }
}