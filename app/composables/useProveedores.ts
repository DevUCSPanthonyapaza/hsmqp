export const useProveedores = () => {
  const proveedores = ref<any[]>([])
  const proveedorActual = ref<any>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)

  // Obtener todos los proveedores
  const cargarProveedores = async () => {
    try {
      loading.value = true
      error.value = null

      const response: any = await $fetch('/api/proveedores', {
        method: 'GET'
      })

      if (response.success) {
        proveedores.value = response.data || []
      } else {
        error.value = response.message || 'Error al cargar proveedores'
      }
    } catch (err: any) {
      console.error('Error cargando proveedores:', err)
      error.value = err.data?.message || err.message || 'Error al cargar proveedores'
    } finally {
      loading.value = false
    }
  }

  // Obtener un proveedor por ID
  const obtenerProveedor = async (id: string) => {
    try {
      loading.value = true
      error.value = null

      const response: any = await $fetch(`/api/proveedores/${id}`, {
        method: 'GET'
      })

      if (response.success) {
        proveedorActual.value = response.data
        return response.data
      } else {
        error.value = response.message || 'Error al cargar proveedor'
        return null
      }
    } catch (err: any) {
      console.error('Error obteniendo proveedor:', err)
      error.value = err.data?.message || err.message || 'Error al obtener proveedor'
      return null
    } finally {
      loading.value = false
    }
  }

  // Crear nuevo proveedor
  const crearProveedor = async (datos: any) => {
    try {
      loading.value = true
      error.value = null

      const response: any = await $fetch('/api/proveedores', {
        method: 'POST',
        body: datos
      })

      if (response.success) {
        await cargarProveedores() // Recargar lista
        return response.data
      } else {
        error.value = response.message || 'Error al crear proveedor'
        return null
      }
    } catch (err: any) {
      console.error('Error creando proveedor:', err)
      error.value = err.data?.message || err.message || 'Error al crear proveedor'
      return null
    } finally {
      loading.value = false
    }
  }

  // Buscar proveedores (filtrar localmente)
  const buscarProveedores = (termino: string) => {
    if (!termino) return proveedores.value

    const terminoLower = termino.toLowerCase()
    return proveedores.value.filter((proveedor: any) => 
      proveedor.razon_social?.toLowerCase().includes(terminoLower) ||
      proveedor.nombre_comercial?.toLowerCase().includes(terminoLower) ||
      proveedor.numero_documento?.includes(termino)
    )
  }

  return {
    proveedores: readonly(proveedores),
    proveedorActual: readonly(proveedorActual),
    loading: readonly(loading),
    error: readonly(error),
    cargarProveedores,
    obtenerProveedor,
    crearProveedor,
    buscarProveedores
  }
}
