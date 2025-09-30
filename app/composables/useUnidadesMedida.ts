// Interfaces
export interface UnidadMedida {
  id: number
  codigo: string
  nombre: string
  abreviatura: string
  descripcion?: string
  estado: boolean
  created_at: string
  updated_at: string
}

export interface CrearUnidadMedidaRequest {
  codigo: string
  nombre: string
  abreviatura: string
  descripcion?: string
  estado: boolean
}

export interface PaginacionUnidades {
  paginaActual: number
  totalPaginas: number
  totalRegistros: number
  registrosPorPagina: number
}

export interface RespuestaUnidades {
  success: boolean
  data: UnidadMedida[]
  pagination: PaginacionUnidades
  message?: string
}

export interface RespuestaUnidad {
  success: boolean
  data: UnidadMedida
  message?: string
}

export const useUnidadesMedida = () => {
  // Función para obtener unidades de medida
  const obtenerUnidades = async (params?: any): Promise<RespuestaUnidades> => {
    try {
      const queryParams = new URLSearchParams()
      if (params?.page) queryParams.append('page', params.page.toString())
      if (params?.limit) queryParams.append('limit', params.limit.toString())
      if (params?.codigo) queryParams.append('codigo', params.codigo)
      if (params?.nombre) queryParams.append('nombre', params.nombre)
      if (params?.estado !== undefined) queryParams.append('estado', params.estado.toString())
      
      const url = `/api/inventario/unidades-medida${queryParams.toString() ? '?' + queryParams.toString() : ''}`
      const response = await $fetch<RespuestaUnidades>(url)
      
      return response
    } catch (error) {
      console.error('Error al obtener unidades de medida:', error)
      return {
        success: false,
        data: [],
        pagination: {
          paginaActual: 1,
          totalPaginas: 1,
          totalRegistros: 0,
          registrosPorPagina: 10
        },
        message: 'Error al obtener unidades de medida'
      }
    }
  }

  // Función para crear unidad de medida
  const crearUnidad = async (datos: CrearUnidadMedidaRequest): Promise<RespuestaUnidad> => {
    try {
      const response = await $fetch<RespuestaUnidad>('/api/inventario/unidades-medida', {
        method: 'POST',
        body: datos
      })
      
      return response
    } catch (error) {
      console.error('Error al crear unidad de medida:', error)
      return {
        success: false,
        data: {} as UnidadMedida,
        message: 'Error al crear unidad de medida'
      }
    }
  }

  // Función para actualizar unidad de medida
  const actualizarUnidad = async (id: number, datos: CrearUnidadMedidaRequest): Promise<RespuestaUnidad> => {
    try {
      const response = await $fetch<RespuestaUnidad>(`/api/inventario/unidades-medida/${id}`, {
        method: 'PUT',
        body: datos
      })
      
      return response
    } catch (error) {
      console.error('Error al actualizar unidad de medida:', error)
      return {
        success: false,
        data: {} as UnidadMedida,
        message: 'Error al actualizar unidad de medida'
      }
    }
  }

  // Función para eliminar unidad de medida
  const eliminarUnidad = async (id: number): Promise<{ success: boolean; message?: string }> => {
    try {
      const response = await $fetch<{ success: boolean; message?: string }>(`/api/inventario/unidades-medida/${id}`, {
        method: 'DELETE'
      })
      
      return response
    } catch (error) {
      console.error('Error al eliminar unidad de medida:', error)
      return {
        success: false,
        message: 'Error al eliminar unidad de medida'
      }
    }
  }

  return {
    obtenerUnidades,
    crearUnidad,
    actualizarUnidad,
    eliminarUnidad
  }
}