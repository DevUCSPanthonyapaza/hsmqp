export interface TipoInventario {
  id: string
  codigo: string
  nombre: string
  descripcion?: string
  estado: boolean
  fecha_creacion: string
  fecha_actualizacion: string
}

export interface CrearTipoInventarioRequest {
  codigo: string
  nombre: string
  descripcion?: string
  estado: boolean
}

export interface PaginacionTipos {
  paginaActual: number
  totalPaginas: number
  totalRegistros: number
  registrosPorPagina: number
}

export interface RespuestaTipos {
  success: boolean
  data: TipoInventario[]
  pagination: PaginacionTipos
}

export interface RespuestaTipo {
  success: boolean
  data: TipoInventario
}

export const useTiposInventario = () => {
  const obtenerTipos = async (params: {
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

    const data = await $fetch<RespuestaTipos>(`/api/inventario/tipos?${query.toString()}`)
    return data
  }

  const crearTipo = async (tipo: CrearTipoInventarioRequest) => {
    const data = await $fetch<RespuestaTipo>('/api/inventario/tipos', {
      method: 'POST',
      body: tipo
    })
    return data
  }

  const actualizarTipo = async (id: string, tipo: CrearTipoInventarioRequest) => {
    const data = await $fetch<RespuestaTipo>(`/api/inventario/tipos/${id}`, {
      method: 'PUT',
      body: tipo
    })
    return data
  }

  const eliminarTipo = async (id: string) => {
    const data = await $fetch<{ success: boolean; message: string }>(`/api/inventario/tipos/${id}`, {
      method: 'DELETE'
    })
    return data
  }

  return {
    obtenerTipos,
    crearTipo,
    actualizarTipo,
    eliminarTipo
  }
}