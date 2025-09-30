import { ref, computed } from 'vue'
import type { Cliente, CrearClienteRequest } from '~/shared/types/ingresos'

interface FiltrosCliente {
  nombre?: string
  documento?: string
  tipoDocumento?: string
  tipoCliente?: string
}

interface PaginacionCliente {
  page: number
  limit: number
  total: number
}

export const useClientes = () => {
  // Estado reactivo
  const clientes = ref<any[]>([])
  const clienteActual = ref<any | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  const paginacion = ref<PaginacionCliente>({
    page: 1,
    limit: 20,
    total: 0
  })
  const filtros = ref<FiltrosCliente>({})

  // Computed
  const totalPaginas = computed(() => 
    Math.ceil(paginacion.value.total / paginacion.value.limit)
  )

  const hayClientes = computed(() => clientes.value.length > 0)

  const clientesPersonas = computed(() => 
    clientes.value.filter(c => c.tipo_cliente === 'PERSONA')
  )

  const clientesEmpresas = computed(() => 
    clientes.value.filter(c => c.tipo_cliente === 'EMPRESA')
  )

  // Métodos para obtener datos
  const obtenerClientes = async (nuevosFiltros?: FiltrosCliente, nuevaPaginacion?: Partial<PaginacionCliente>) => {
    loading.value = true
    error.value = null

    try {
      // Actualizar filtros y paginación si se proporcionan
      if (nuevosFiltros) {
        filtros.value = { ...filtros.value, ...nuevosFiltros }
      }
      if (nuevaPaginacion) {
        paginacion.value = { ...paginacion.value, ...nuevaPaginacion }
      }

      // Construir query parameters
      const query: any = {
        page: paginacion.value.page,
        limit: paginacion.value.limit
      }

      // Agregar filtros activos
      Object.entries(filtros.value).forEach(([key, value]) => {
        if (value) query[key] = value
      })

      const response = await $fetch('/api/clientes', { query })

      if (response.success) {
        clientes.value = response.data || []
        paginacion.value.total = response.total || 0
      } else {
        throw new Error(response.message || 'Error al obtener clientes')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener clientes'
      clientes.value = []
      paginacion.value.total = 0
    } finally {
      loading.value = false
    }
  }

  const obtenerCliente = async (id: string | number) => {
    loading.value = true
    error.value = null
    clienteActual.value = null

    try {
      const response = await $fetch(`/api/clientes/${id}`)

      if (response.success) {
        clienteActual.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener el cliente')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener el cliente'
      return null
    } finally {
      loading.value = false
    }
  }

  const buscarClientes = async (termino: string) => {
    if (!termino.trim()) {
      return []
    }

    try {
      const response = await $fetch('/api/clientes', {
        query: {
          search: termino,
          limit: 10
        }
      })

      if (response.success) {
        return response.data || []
      } else {
        return []
      }
    } catch (err) {
      console.error('Error al buscar clientes:', err)
      return []
    }
  }

  const crearCliente = async (datosCliente: CrearClienteRequest) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch('/api/clientes', {
        method: 'POST',
        body: datosCliente
      })

      if (response.success) {
        // Actualizar la lista de clientes
        await obtenerClientes()
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear el cliente')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear el cliente'
      throw err
    } finally {
      loading.value = false
    }
  }

  const actualizarCliente = async (id: string | number, datosCliente: Partial<CrearClienteRequest>) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/clientes/${id}`, {
        method: 'PUT' as any,
        body: datosCliente
      })

      if (response.success) {
        // Actualizar el cliente actual si es el mismo
        if (clienteActual.value && clienteActual.value.idcliente == id) {
          clienteActual.value = response.data
        }
        // Actualizar la lista de clientes
        await obtenerClientes()
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar el cliente')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar el cliente'
      throw err
    } finally {
      loading.value = false
    }
  }

  const eliminarCliente = async (id: string | number) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch(`/api/clientes/${id}`, {
        method: 'DELETE' as any
      })

      if (response.success) {
        // Limpiar cliente actual si es el mismo
        if (clienteActual.value && clienteActual.value.idcliente == id) {
          clienteActual.value = null
        }
        // Actualizar la lista de clientes
        await obtenerClientes()
        return true
      } else {
        throw new Error(response.message || 'Error al eliminar el cliente')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar el cliente'
      throw err
    } finally {
      loading.value = false
    }
  }

  // Métodos de paginación
  const irAPagina = async (pagina: number) => {
    if (pagina >= 1 && pagina <= totalPaginas.value) {
      await obtenerClientes({}, { page: pagina })
    }
  }

  const paginaAnterior = async () => {
    if (paginacion.value.page > 1) {
      await irAPagina(paginacion.value.page - 1)
    }
  }

  const paginaSiguiente = async () => {
    if (paginacion.value.page < totalPaginas.value) {
      await irAPagina(paginacion.value.page + 1)
    }
  }

  // Métodos de filtrado
  const aplicarFiltros = async (nuevosFiltros: FiltrosCliente) => {
    await obtenerClientes(nuevosFiltros, { page: 1 })
  }

  const limpiarFiltros = async () => {
    filtros.value = {}
    await obtenerClientes({}, { page: 1 })
  }

  // Métodos de validación
  const validarDocumento = (tipoDocumento: string, numeroDocumento: string): { valido: boolean; mensaje?: string } => {
    if (!numeroDocumento) {
      return { valido: false, mensaje: 'El número de documento es requerido' }
    }

    switch (tipoDocumento) {
      case 'DNI':
        if (!/^\d{8}$/.test(numeroDocumento)) {
          return { valido: false, mensaje: 'El DNI debe tener 8 dígitos' }
        }
        break
      case 'RUC':
        if (!/^\d{11}$/.test(numeroDocumento)) {
          return { valido: false, mensaje: 'El RUC debe tener 11 dígitos' }
        }
        break
      case 'CE':
        if (!/^\d{9}$/.test(numeroDocumento)) {
          return { valido: false, mensaje: 'El Carnet de Extranjería debe tener 9 dígitos' }
        }
        break
      case 'PASAPORTE':
        if (numeroDocumento.length < 6 || numeroDocumento.length > 12) {
          return { valido: false, mensaje: 'El pasaporte debe tener entre 6 y 12 caracteres' }
        }
        break
    }

    return { valido: true }
  }

  const validarEmail = (email: string): boolean => {
    if (!email) return true // Email es opcional
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
    return emailRegex.test(email)
  }

  const validarTelefono = (telefono: string): boolean => {
    if (!telefono) return true // Teléfono es opcional
    const telefonoRegex = /^[+]?[\d\s\-()]{7,15}$/
    return telefonoRegex.test(telefono)
  }

  // Métodos de utilidad
  const formatearDocumento = (tipoDocumento: string, numeroDocumento: string) => {
    return `${tipoDocumento}: ${numeroDocumento}`
  }

  const obtenerTiposDocumento = () => [
    { value: 'DNI', label: 'DNI' },
    { value: 'RUC', label: 'RUC' },
    { value: 'CE', label: 'Carnet de Extranjería' },
    { value: 'PASAPORTE', label: 'Pasaporte' }
  ]

  const obtenerTiposCliente = () => [
    { value: 'PERSONA', label: 'Persona Natural' },
    { value: 'EMPRESA', label: 'Empresa' }
  ]

  const obtenerColorTipoCliente = (tipo: string) => {
    switch (tipo) {
      case 'PERSONA':
        return 'bg-blue-100 text-blue-800'
      case 'EMPRESA':
        return 'bg-green-100 text-green-800'
      default:
        return 'bg-gray-100 text-gray-800'
    }
  }

  // Limpiar estado
  const limpiarEstado = () => {
    clientes.value = []
    clienteActual.value = null
    error.value = null
    paginacion.value = { page: 1, limit: 20, total: 0 }
    filtros.value = {}
  }

  return {
    // Estado
    clientes: readonly(clientes),
    clienteActual: readonly(clienteActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    filtros: readonly(filtros),

    // Computed
    totalPaginas,
    hayClientes,
    clientesPersonas,
    clientesEmpresas,

    // Métodos CRUD
    obtenerClientes,
    obtenerCliente,
    buscarClientes,
    crearCliente,
    actualizarCliente,
    eliminarCliente,

    // Métodos de paginación
    irAPagina,
    paginaAnterior,
    paginaSiguiente,

    // Métodos de filtrado
    aplicarFiltros,
    limpiarFiltros,

    // Validaciones
    validarDocumento,
    validarEmail,
    validarTelefono,

    // Utilidades
    formatearDocumento,
    obtenerTiposDocumento,
    obtenerTiposCliente,
    obtenerColorTipoCliente,
    limpiarEstado
  }
}