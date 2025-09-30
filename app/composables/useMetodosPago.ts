import { ref, computed } from 'vue'
import type { 
  MetodoPago, 
  CrearMetodoPagoRequest, 
  ActualizarMetodoPagoRequest,
  FiltrosMetodoPago,
  MetodoPagoResponse,
  MetodosPagoResponse
} from '~/shared/types/metodos-pago'

interface PaginacionMetodoPago {
  page: number
  limit: number
  total: number
}

export const useMetodosPago = () => {
  // Estado reactivo
  const metodosPago = ref<MetodoPago[]>([])
  const metodoPagoActual = ref<MetodoPago | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)
  const paginacion = ref<PaginacionMetodoPago>({
    page: 1,
    limit: 20,
    total: 0
  })
  const filtros = ref<FiltrosMetodoPago>({})

  // Computed
  const totalPaginas = computed(() => 
    Math.ceil(paginacion.value.total / paginacion.value.limit)
  )

  const hayMetodosPago = computed(() => metodosPago.value.length > 0)

  const metodosActivos = computed(() => 
    metodosPago.value.filter(m => m.activo)
  )

  const metodosInactivos = computed(() => 
    metodosPago.value.filter(m => !m.activo)
  )

  // Métodos para obtener métodos de pago
  const obtenerMetodosPago = async (filtrosPersonalizados?: FiltrosMetodoPago) => {
    loading.value = true
    error.value = null

    try {
      const filtrosFinales = { ...filtros.value, ...filtrosPersonalizados }
      const params = new URLSearchParams()

      // Aplicar filtros
      if (filtrosFinales.codigo) params.append('codigo', filtrosFinales.codigo)
      if (filtrosFinales.nombre) params.append('nombre', filtrosFinales.nombre)
      if (filtrosFinales.activo !== undefined) params.append('activo', filtrosFinales.activo.toString())
      
      // Paginación
      params.append('page', paginacion.value.page.toString())
      params.append('limit', paginacion.value.limit.toString())

      const response = await $fetch<MetodosPagoResponse>(`/api/metodos-pago?${params.toString()}`)
      
      if (response.success && response.data) {
        metodosPago.value = response.data
        paginacion.value.total = response.total || 0
      } else {
        throw new Error(response.message || 'Error al obtener métodos de pago')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener métodos de pago'
      console.error('Error al obtener métodos de pago:', err)
    } finally {
      loading.value = false
    }
  }

  // Método para obtener un método de pago específico
  const obtenerMetodoPago = async (id: string) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<MetodoPagoResponse>(`/api/metodos-pago/${id}`)
      
      if (response.success && response.data) {
        metodoPagoActual.value = response.data
        return response.data
      } else {
        throw new Error(response.message || 'Error al obtener método de pago')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al obtener método de pago'
      console.error('Error al obtener método de pago:', err)
      return null
    } finally {
      loading.value = false
    }
  }

  // Método para crear un método de pago
  const crearMetodoPago = async (datos: CrearMetodoPagoRequest) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<MetodoPagoResponse>('/api/metodos-pago', {
        method: 'POST',
        body: datos
      })
      
      if (response.success && response.data) {
        // Agregar el nuevo método a la lista
        metodosPago.value.unshift(response.data)
        paginacion.value.total += 1
        return response.data
      } else {
        throw new Error(response.message || 'Error al crear método de pago')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al crear método de pago'
      console.error('Error al crear método de pago:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  // Método para actualizar un método de pago
  const actualizarMetodoPago = async (id: string, datos: ActualizarMetodoPagoRequest) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<MetodoPagoResponse>(`/api/metodos-pago/${id}`, {
        method: 'PUT',
        body: { ...datos, id }
      })
      
      if (response.success && response.data) {
        // Actualizar el método en la lista
        const index = metodosPago.value.findIndex(m => m.id === id)
        if (index !== -1) {
          metodosPago.value[index] = response.data
        }
        
        // Actualizar el método actual si es el mismo
        if (metodoPagoActual.value?.id === id) {
          metodoPagoActual.value = response.data
        }
        
        return response.data
      } else {
        throw new Error(response.message || 'Error al actualizar método de pago')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al actualizar método de pago'
      console.error('Error al actualizar método de pago:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  // Método para eliminar un método de pago
  const eliminarMetodoPago = async (id: string) => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<MetodoPagoResponse>(`/api/metodos-pago/${id}`, {
        method: 'DELETE'
      })
      
      if (response.success) {
        // Remover el método de la lista
        metodosPago.value = metodosPago.value.filter(m => m.id !== id)
        paginacion.value.total -= 1
        
        // Limpiar el método actual si es el mismo
        if (metodoPagoActual.value?.id === id) {
          metodoPagoActual.value = null
        }
        
        return true
      } else {
        throw new Error(response.message || 'Error al eliminar método de pago')
      }
    } catch (err: any) {
      error.value = err.message || 'Error al eliminar método de pago'
      console.error('Error al eliminar método de pago:', err)
      throw err
    } finally {
      loading.value = false
    }
  }

  // Métodos de utilidad
  const limpiarError = () => {
    error.value = null
  }

  const limpiarMetodoPagoActual = () => {
    metodoPagoActual.value = null
  }

  const aplicarFiltros = (nuevosFiltros: FiltrosMetodoPago) => {
    filtros.value = { ...filtros.value, ...nuevosFiltros }
    paginacion.value.page = 1 // Resetear a la primera página
    obtenerMetodosPago()
  }

  const limpiarFiltros = () => {
    filtros.value = {}
    paginacion.value.page = 1
    obtenerMetodosPago()
  }

  const cambiarPagina = (nuevaPagina: number) => {
    if (nuevaPagina >= 1 && nuevaPagina <= totalPaginas.value) {
      paginacion.value.page = nuevaPagina
      obtenerMetodosPago()
    }
  }

  const cambiarLimitePorPagina = (nuevoLimit: number) => {
    paginacion.value.limit = nuevoLimit
    paginacion.value.page = 1
    obtenerMetodosPago()
  }

  // Método para buscar métodos de pago por texto
  const buscarMetodosPago = (texto: string) => {
    aplicarFiltros({
      nombre: texto,
      codigo: texto
    })
  }

  return {
    // Estado
    metodosPago: readonly(metodosPago),
    metodoPagoActual: readonly(metodoPagoActual),
    loading: readonly(loading),
    error: readonly(error),
    paginacion: readonly(paginacion),
    filtros: readonly(filtros),
    
    // Computed
    totalPaginas,
    hayMetodosPago,
    metodosActivos,
    metodosInactivos,
    
    // Métodos
    obtenerMetodosPago,
    obtenerMetodoPago,
    crearMetodoPago,
    actualizarMetodoPago,
    eliminarMetodoPago,
    limpiarError,
    limpiarMetodoPagoActual,
    aplicarFiltros,
    limpiarFiltros,
    cambiarPagina,
    cambiarLimitePorPagina,
    buscarMetodosPago
  }
}