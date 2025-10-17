import { ref, computed, readonly } from 'vue'

// Interfaces
export interface Proveedor {
  id?: string
  tipo_documento: string
  numero_documento: string
  razon_social: string
  nombre_comercial?: string | null
  direccion?: string | null
  telefono?: string | null
  correo?: string | null
  created_at?: string | null
  updated_at?: string | null
}

export interface ProveedorFormData {
  tipo_documento: string
  numero_documento: string
  razon_social: string
  nombre_comercial?: string
  direccion?: string
  telefono?: string
  correo?: string
}

// Estado global
const proveedores = ref<Proveedor[]>([])
const loading = ref(false)
const error = ref<string | null>(null)
const totalProveedores = ref(0)

// Tipos de documento disponibles
const tiposDocumento = [
  { value: 'DNI', label: 'DNI' },
  { value: 'RUC', label: 'RUC' },
  { value: 'CE', label: 'Carné de Extranjería' },
  { value: 'PASAPORTE', label: 'Pasaporte' }
]

export const useProveedores = () => {

  // Obtener todos los proveedores
  const obtenerProveedores = async (params?: {
    pagina?: number
    limite?: number
    busqueda?: string
    tipo_documento?: string
  }) => {
    loading.value = true
    error.value = null

    try {
      const query = new URLSearchParams()
      if (params?.pagina) query.append('pagina', params.pagina.toString())
      if (params?.limite) query.append('limite', params.limite.toString())
      if (params?.busqueda) query.append('busqueda', params.busqueda)
      if (params?.tipo_documento) query.append('tipo_documento', params.tipo_documento)

      const response = await $fetch<{ success: boolean, data: { proveedores: Proveedor[], total: number } }>(`/api/proveedores?${query}`)
      
      if (response.success && response.data) {
        proveedores.value = response.data.proveedores || []
        totalProveedores.value = response.data.total || 0
      } else {
        proveedores.value = []
        totalProveedores.value = 0
      }
      return true
    } catch (err) {
      console.error('Error al obtener proveedores:', err)
      error.value = 'Error al cargar los proveedores'
      proveedores.value = []
      totalProveedores.value = 0
      return false
    } finally {
      loading.value = false
    }
  }

  // Obtener un proveedor por ID
  const obtenerProveedor = async (id: string): Promise<Proveedor | null> => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<{ success: boolean, data: Proveedor }>(`/api/proveedores/${id}`)
      return (response.success && response.data) ? response.data : null
    } catch (err) {
      console.error('Error al obtener proveedor:', err)
      error.value = 'Error al cargar el proveedor'
      return null
    } finally {
      loading.value = false
    }
  }

  // Crear nuevo proveedor
  const crearProveedor = async (proveedorData: ProveedorFormData): Promise<boolean> => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<{ success: boolean, data?: Proveedor, message?: string }>('/api/proveedores', {
        method: 'POST',
        body: proveedorData
      })

      if (response.success) {
        // Recargar la lista de proveedores
        await obtenerProveedores()
        return true
      } else {
        error.value = response.message || 'Error al crear el proveedor'
        return false
      }
    } catch (err: any) {
      console.error('Error al crear proveedor:', err)
      error.value = err.data?.message || 'Error al crear el proveedor'
      return false
    } finally {
      loading.value = false
    }
  }

  // Actualizar proveedor
  const actualizarProveedor = async (id: string, proveedorData: ProveedorFormData): Promise<boolean> => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<{ success: boolean, data?: Proveedor, message?: string }>(`/api/proveedores/${id}`, {
        method: 'PUT',
        body: proveedorData
      })

      if (response.success) {
        // Recargar la lista de proveedores
        await obtenerProveedores()
        return true
      } else {
        error.value = response.message || 'Error al actualizar el proveedor'
        return false
      }
    } catch (err: any) {
      console.error('Error al actualizar proveedor:', err)
      error.value = err.data?.message || 'Error al actualizar el proveedor'
      return false
    } finally {
      loading.value = false
    }
  }

  // Eliminar proveedor
  const eliminarProveedor = async (id: string): Promise<boolean> => {
    loading.value = true
    error.value = null

    try {
      const response = await $fetch<{ success: boolean, message?: string }>(`/api/proveedores/${id}`, {
        method: 'DELETE'
      })

      if (response.success) {
        // Recargar la lista de proveedores
        await obtenerProveedores()
        return true
      } else {
        error.value = response.message || 'Error al eliminar el proveedor'
        return false
      }
    } catch (err: any) {
      console.error('Error al eliminar proveedor:', err)
      error.value = err.data?.message || 'Error al eliminar el proveedor'
      return false
    } finally {
      loading.value = false
    }
  }

  // Buscar proveedores
  const buscarProveedores = async (termino: string, tipoDocumento?: string): Promise<void> => {
    await obtenerProveedores({
      busqueda: termino,
      tipo_documento: tipoDocumento
    })
  }

  // Validar datos del proveedor
  const validarProveedor = (proveedor: ProveedorFormData): string[] => {
    const errores: string[] = []

    if (!proveedor.tipo_documento) {
      errores.push('El tipo de documento es requerido')
    }

    if (!proveedor.numero_documento) {
      errores.push('El número de documento es requerido')
    } else {
      // Validar formato según tipo de documento
      if (proveedor.tipo_documento === 'DNI' && proveedor.numero_documento.length !== 8) {
        errores.push('El DNI debe tener 8 dígitos')
      } else if (proveedor.tipo_documento === 'RUC' && proveedor.numero_documento.length !== 11) {
        errores.push('El RUC debe tener 11 dígitos')
      }

      // Validar que solo contenga números para DNI y RUC
      if (['DNI', 'RUC'].includes(proveedor.tipo_documento) && !/^\d+$/.test(proveedor.numero_documento)) {
        errores.push('El número de documento debe contener solo números')
      }
    }

    if (!proveedor.razon_social || proveedor.razon_social.trim().length === 0) {
      errores.push('La razón social es requerida')
    }

    // Validar email si se proporciona
    if (proveedor.correo && proveedor.correo.trim().length > 0) {
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      if (!emailRegex.test(proveedor.correo)) {
        errores.push('El formato del correo electrónico no es válido')
      }
    }

    return errores
  }

  // Computed properties
  const proveedoresActivos = computed(() => 
    proveedores.value.filter(p => p.id)
  )

  return {
    // Estado
    proveedores: readonly(proveedores),
    loading: readonly(loading),
    error: readonly(error),
    totalProveedores: readonly(totalProveedores),
    
    // Datos
    tiposDocumento,
    
    // Métodos
    obtenerProveedores,
    obtenerProveedor,
    crearProveedor,
    actualizarProveedor,
    eliminarProveedor,
    buscarProveedores,
    validarProveedor,
    
    // Computed
    proveedoresActivos
  }
}