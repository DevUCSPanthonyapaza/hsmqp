export interface CategoriaInventario {
  id: string
  codigo: string
  nombre: string
  descripcion?: string
  estado: boolean
  fecha_creacion: string
  fecha_actualizacion: string
}

export interface CrearCategoriaInventarioRequest {
  codigo: string
  nombre: string
  descripcion?: string
  estado: boolean
}

export interface PaginacionCategorias {
  paginaActual: number
  totalPaginas: number
  totalRegistros: number
  registrosPorPagina: number
}

export interface RespuestaCategorias {
  success: boolean
  data: CategoriaInventario[]
  pagination: PaginacionCategorias
}

export interface RespuestaCategoria {
  success: boolean
  data: CategoriaInventario
}

export const useCategoriasInventario = () => {
  const obtenerCategorias = async (params: {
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

    const data = await $fetch<RespuestaCategorias>(`/api/inventario/categorias?${query.toString()}`)
    return data
  }

  const crearCategoria = async (categoria: CrearCategoriaInventarioRequest) => {
    const data = await $fetch<RespuestaCategoria>('/api/inventario/categorias', {
      method: 'POST',
      body: categoria
    })
    return data
  }

  const actualizarCategoria = async (id: string, categoria: CrearCategoriaInventarioRequest) => {
    const data = await $fetch<RespuestaCategoria>(`/api/inventario/categorias/${id}`, {
      method: 'PUT',
      body: categoria
    })
    return data
  }

  const eliminarCategoria = async (id: string) => {
    const data = await $fetch<{ success: boolean; message: string }>(`/api/inventario/categorias/${id}`, {
      method: 'DELETE'
    })
    return data
  }

  return {
    obtenerCategorias,
    crearCategoria,
    actualizarCategoria,
    eliminarCategoria
  }
}