// Interfaces para Inventario
export interface Inventario {
  id: string
  codigo: string
  nombre: string
  descripcion?: string
  tipo_inventario_id?: string
  categoria_inventario_id?: string
  unidad_medida_id?: string
  ubicacion_id?: string
  stock_minimo: number
  stock_maximo: number
  stock_actual: number
  precio_unitario: number
  observaciones?: string
  estado: 'ACTIVO' | 'INACTIVO'
  created_at: string
  updated_at: string
  // Relaciones
  tipo_inventario?: {
    id: string
    codigo: string
    nombre: string
  }
  categoria_inventario?: {
    id: string
    codigo: string
    nombre: string
  }
  unidad_medida?: {
    id: string
    codigo: string
    nombre: string
    abreviatura: string
  }
  ubicacion?: {
    id: string
    codigo: string
    nombre: string
  }
}

export interface CrearInventarioRequest {
  codigo: string
  nombre: string
  descripcion?: string
  tipo_inventario_id?: string
  categoria_inventario_id?: string
  unidad_medida_id?: string
  ubicacion_id?: string
  stock_minimo: number
  stock_maximo: number
  stock_actual: number
  precio_unitario: number
  observaciones?: string
  estado: 'ACTIVO' | 'INACTIVO'
}

export interface ActualizarInventarioRequest extends Partial<CrearInventarioRequest> {}

export interface PaginacionInventarios {
  paginaActual: number
  totalPaginas: number
  totalRegistros: number
  registrosPorPagina: number
}

export interface RespuestaInventarios {
  success: boolean
  data: Inventario[]
  total: number
  total_paginas: number
  pagination: PaginacionInventarios
  message?: string
}

export interface RespuestaInventario {
  success: boolean
  data: Inventario
  message?: string
}

export interface MovimientoInventario {
  id: string
  inventario_id: string
  tipo_movimiento_id?: string
  cantidad: number
  precio_unitario: number
  total: number
  stock_anterior: number
  stock_nuevo: number
  motivo?: string
  documento_referencia?: string
  usuario_id?: string
  fecha_movimiento: string
  created_at: string
  // Relaciones
  inventario?: {
    id: string
    codigo: string
    nombre: string
  }
  tipo_movimiento?: {
    id: string
    codigo: string
    nombre: string
    afecta_stock: 'ENTRADA' | 'SALIDA' | 'NEUTRO'
  }
}

export interface CrearMovimientoRequest {
  inventario_id: string
  tipo_movimiento_id?: string
  cantidad: number
  precio_unitario?: number
  motivo?: string
  documento_referencia?: string
}

export interface RespuestaMovimientos {
  success: boolean
  data: MovimientoInventario[]
  pagination: PaginacionInventarios
  message?: string
}

export interface FiltrosInventario {
  busqueda?: string
  codigo?: string
  nombre?: string
  tipo_id?: string
  categoria_id?: string
  tipo_inventario_id?: string
  categoria_inventario_id?: string
  ubicacion_id?: string
  estado?: string
  activo?: string
  stock_bajo?: boolean
}

export const useInventario = () => {
  // Obtener inventarios con filtros y paginación
  const obtenerInventarios = async (params: any = {}): Promise<RespuestaInventarios> => {
    try {
      const query = new URLSearchParams()
      
      Object.keys(params).forEach(key => {
        if (params[key] !== undefined && params[key] !== null && params[key] !== '') {
          query.append(key, params[key].toString())
        }
      })

      const response = await $fetch<RespuestaInventarios>(`/api/inventario?${query.toString()}`)
      return response
    } catch (error: any) {
      console.error('Error al obtener inventarios:', error)
      return {
        success: false,
        data: [],
        total: 0,
        total_paginas: 0,
        pagination: {
          paginaActual: 1,
          totalPaginas: 1,
          totalRegistros: 0,
          registrosPorPagina: 10
        },
        message: error.message || 'Error al obtener inventarios'
      }
    }
  }

  // Obtener inventario por ID
  const obtenerInventarioPorId = async (id: string): Promise<RespuestaInventario> => {
    try {
      const response = await $fetch<RespuestaInventario>(`/api/inventario/${id}`)
      return response
    } catch (error: any) {
      console.error('Error al obtener inventario:', error)
      return {
        success: false,
        data: {} as Inventario,
        message: error.message || 'Error al obtener inventario'
      }
    }
  }

  // Crear inventario
  const crearInventario = async (inventario: CrearInventarioRequest): Promise<RespuestaInventario> => {
    try {
      const response = await $fetch<RespuestaInventario>('/api/inventario', {
        method: 'POST',
        body: inventario
      })
      return response
    } catch (error: any) {
      console.error('Error al crear inventario:', error)
      return {
        success: false,
        data: {} as Inventario,
        message: error.message || 'Error al crear inventario'
      }
    }
  }

  // Actualizar inventario
  const actualizarInventario = async (id: string, inventario: ActualizarInventarioRequest): Promise<RespuestaInventario> => {
    try {
      const response = await $fetch<RespuestaInventario>(`/api/inventario/${id}`, {
        method: 'PUT',
        body: inventario
      })
      return response
    } catch (error: any) {
      console.error('Error al actualizar inventario:', error)
      return {
        success: false,
        data: {} as Inventario,
        message: error.message || 'Error al actualizar inventario'
      }
    }
  }

  // Eliminar inventario
  const eliminarInventario = async (id: string): Promise<{ success: boolean; message?: string }> => {
    try {
      const response = await $fetch<{ success: boolean; message?: string }>(`/api/inventario/${id}`, {
        method: 'DELETE'
      })
      return response
    } catch (error: any) {
      console.error('Error al eliminar inventario:', error)
      return {
        success: false,
        message: error.message || 'Error al eliminar inventario'
      }
    }
  }

  // Obtener movimientos de un inventario
  const obtenerMovimientos = async (inventarioId: string, params: any = {}): Promise<RespuestaMovimientos> => {
    try {
      const query = new URLSearchParams()
      
      Object.keys(params).forEach(key => {
        if (params[key] !== undefined && params[key] !== null && params[key] !== '') {
          query.append(key, params[key].toString())
        }
      })

      const response = await $fetch<RespuestaMovimientos>(`/api/inventario/${inventarioId}/movimientos?${query.toString()}`)
      return response
    } catch (error: any) {
      console.error('Error al obtener movimientos:', error)
      return {
        success: false,
        data: [],
        pagination: {
          paginaActual: 1,
          totalPaginas: 1,
          totalRegistros: 0,
          registrosPorPagina: 10
        },
        message: error.message || 'Error al obtener movimientos'
      }
    }
  }

  // Obtener todos los movimientos (para la vista general)
  const obtenerTodosMovimientos = async (params: any = {}): Promise<RespuestaMovimientos> => {
    try {
      const query = new URLSearchParams()
      
      Object.keys(params).forEach(key => {
        if (params[key] !== undefined && params[key] !== null && params[key] !== '') {
          query.append(key, params[key].toString())
        }
      })

      const response = await $fetch<RespuestaMovimientos>(`/api/inventario/movimientos/todos?${query.toString()}`)
      return response
    } catch (error: any) {
      console.error('Error al obtener todos los movimientos:', error)
      return {
        success: false,
        data: [],
        pagination: {
          paginaActual: 1,
          totalPaginas: 1,
          totalRegistros: 0,
          registrosPorPagina: 10
        },
        message: error.message || 'Error al obtener movimientos'
      }
    }
  }

  // Crear movimiento de inventario
  const crearMovimiento = async (movimiento: CrearMovimientoRequest): Promise<{ success: boolean; data?: MovimientoInventario; message?: string }> => {
    try {
      const response = await $fetch<{ success: boolean; data?: MovimientoInventario; message?: string }>('/api/inventario/movimientos', {
        method: 'POST',
        body: movimiento
      })
      return response
    } catch (error: any) {
      console.error('Error al crear movimiento:', error)
      return {
        success: false,
        message: error.message || 'Error al crear movimiento'
      }
    }
  }

  // Obtener opciones para selects (tipos, categorías, ubicaciones, unidades)
  const obtenerOpcionesSelect = async () => {
    try {
      const [tipos, categorias, ubicaciones, unidades] = await Promise.all([
        $fetch('/api/inventario/tipos?estado=true&limit=1000'),
        $fetch('/api/inventario/categorias?estado=true&limit=1000'),
        $fetch('/api/inventario/ubicaciones?estado=true&limit=1000'),
        $fetch('/api/inventario/unidades-medida?estado=true&limit=1000')
      ])

      return {
        tipos: (tipos as any)?.data || [],
        categorias: (categorias as any)?.data || [],
        ubicaciones: (ubicaciones as any)?.data || [],
        unidades: (unidades as any)?.data || []
      }
    } catch (error) {
      console.error('Error al obtener opciones:', error)
      return {
        tipos: [],
        categorias: [],
        ubicaciones: [],
        unidades: []
      }
    }
  }

  // Obtener tipos de movimiento para selects
  const obtenerTiposMovimiento = async () => {
    try {
      const response = await $fetch('/api/inventario/tipos-movimiento?estado=ACTIVO&limit=1000')
      return (response as any)?.data || []
    } catch (error) {
      console.error('Error al obtener tipos de movimiento:', error)
      return []
    }
  }

  return {
    obtenerInventarios,
    obtenerInventarioPorId,
    crearInventario,
    actualizarInventario,
    eliminarInventario,
    obtenerMovimientos,
    obtenerTodosMovimientos,
    crearMovimiento,
    obtenerOpcionesSelect,
    obtenerTiposMovimiento
  }
}