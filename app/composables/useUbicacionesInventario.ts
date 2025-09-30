export interface UbicacionInventario {
  id: string
  codigo: string
  nombre: string
  descripcion?: string
  direccion?: string
  estado: boolean
  fecha_creacion: string
  fecha_actualizacion: string
}

export interface CrearUbicacionInventarioRequest {
  codigo: string
  nombre: string
  descripcion?: string
  direccion?: string
  estado: boolean
}

export interface PaginacionUbicaciones {
  paginaActual: number
  totalPaginas: number
  totalRegistros: number
  registrosPorPagina: number
}

export interface RespuestaUbicaciones {
  success: boolean
  data: UbicacionInventario[]
  pagination: PaginacionUbicaciones
}

export interface RespuestaUbicacion {
  success: boolean
  data: UbicacionInventario
}

export const useUbicacionesInventario = () => {
  const obtenerUbicaciones = async (params: {
    page?: number
    limit?: number
    nombre?: string
    codigo?: string
    estado?: boolean
  } = {}) => {
    const query = new URLSearchParams()
    
    if (params.page) query.append('page', params.page.toString())
    if (params.limit) query.append('limit', params.limit.toString())
    if (params.nombre) query.append('nombre', params.nombre)
    if (params.codigo) query.append('codigo', params.codigo)
    if (params.estado !== undefined) query.append('estado', params.estado.toString())

    const data = await $fetch<RespuestaUbicaciones>(`/api/inventario/ubicaciones?${query.toString()}`)
    return data
  }

  const crearUbicacion = async (ubicacion: CrearUbicacionInventarioRequest) => {
    const data = await $fetch<RespuestaUbicacion>('/api/inventario/ubicaciones', {
      method: 'POST',
      body: ubicacion
    })
    return data
  }

  const actualizarUbicacion = async (id: string, ubicacion: CrearUbicacionInventarioRequest) => {
    const data = await $fetch<RespuestaUbicacion>(`/api/inventario/ubicaciones/${id}`, {
      method: 'PUT',
      body: ubicacion
    })
    return data
  }

  const eliminarUbicacion = async (id: string) => {
    const data = await $fetch<{ success: boolean; message: string }>(`/api/inventario/ubicaciones/${id}`, {
      method: 'DELETE'
    })
    return data
  }

  return {
    obtenerUbicaciones,
    crearUbicacion,
    actualizarUbicacion,
    eliminarUbicacion
  }
}