export const useHermanos = () => {
  // Estados reactivos
  const categorias = ref([])
  const cuadrillas = ref([])
  const instrumentos = ref([])
  const loading = ref(false)
  const error = ref('')

  // Obtener todas las categorías
  const getCategorias = async () => {
    loading.value = true
    error.value = ''
    
    try {
      const response = await $fetch('/api/hermanos/categorias') as { success: boolean; data?: any[]; message?: string }
      categorias.value = response.data || []
      return response
    } catch (err) {
      error.value = 'Error al cargar categorías'
      console.error('Error getCategorias:', err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  // Obtener cuadrillas
  const getCuadrillas = async (categoriaId?: string) => {
    loading.value = true
    error.value = ''
    
    try {
      const params = categoriaId ? `?categoria_id=${categoriaId}` : ''
      const response = await $fetch(`/api/hermanos/categorias/cuadrillas${params}`) as { success: boolean; data?: any[]; message?: string }
      cuadrillas.value = response.data || []
      return response
    } catch (err) {
      error.value = 'Error al cargar cuadrillas'
      console.error('Error getCuadrillas:', err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  // Obtener instrumentos
  const getInstrumentos = async (tipo?: string, categoriaId?: string) => {
    loading.value = true
    error.value = ''
    
    try {
      const params = new URLSearchParams()
      if (tipo) params.append('tipo', tipo)
      if (categoriaId) params.append('categoria_id', categoriaId)
      
      const queryString = params.toString() ? `?${params.toString()}` : ''
      const response = await $fetch(`/api/hermanos/categorias/instrumentos${queryString}`) as { success: boolean; data?: any[]; message?: string }
      instrumentos.value = response.data || []
      return response
    } catch (err) {
      error.value = 'Error al cargar instrumentos'
      console.error('Error getInstrumentos:', err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  // Asignar categoría a un hermano
  const asignarCategoria = async (hermanoId: string, categoriaData: any) => {
    loading.value = true
    error.value = ''
    
    try {
      const response = await $fetch('/api/hermanos/asignar-categoria', {
        method: 'POST',
        body: {
          hermano_id: hermanoId,
          ...categoriaData
        }
      }) as { success: boolean; data?: any; message?: string }
      
      return response
    } catch (err) {
      error.value = 'Error al asignar categoría'
      console.error('Error asignarCategoria:', err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  // Obtener asignaciones de un hermano
  const getAsignacionesHermano = async (hermanoId: string) => {
    loading.value = true
    error.value = ''
    
    try {
      const response = await $fetch(`/api/hermanos/${hermanoId}/asignaciones`) as { success: boolean; data?: any[]; message?: string }
      return response
    } catch (err) {
      error.value = 'Error al cargar asignaciones'
      console.error('Error getAsignacionesHermano:', err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  // Finalizar asignación
  const finalizarAsignacion = async (asignacionId: string) => {
    loading.value = true
    error.value = ''
    
    try {
      const response = await $fetch(`/api/hermanos/asignaciones/${asignacionId}/finalizar`, {
        method: 'PUT'
      }) as { success: boolean; data?: any; message?: string }
      
      return response
    } catch (err) {
      error.value = 'Error al finalizar asignación'
      console.error('Error finalizarAsignacion:', err)
      return { success: false, message: error.value }
    } finally {
      loading.value = false
    }
  }

  // Utilidades
  const categoriasBase = computed(() => 
    categorias.value.filter((cat: any) => cat.es_categoria_base || cat.nombre === 'niños/jóvenes')
  )

  const especializaciones = computed(() => 
    categorias.value.filter((cat: any) => cat.es_especializacion)
  )

  const cargosAdministrativos = computed(() => 
    categorias.value.filter((cat: any) => 
      ['tesorero', 'secretario', 'vocal'].includes(cat.nombre)
    )
  )

  return {
    // Estados
    categorias: readonly(categorias),
    cuadrillas: readonly(cuadrillas),
    instrumentos: readonly(instrumentos),
    loading: readonly(loading),
    error: readonly(error),

    // Computed
    categoriasBase,
    especializaciones,
    cargosAdministrativos,

    // Métodos
    getCategorias,
    getCuadrillas,
    getInstrumentos,
    asignarCategoria,
    getAsignacionesHermano,
    finalizarAsignacion
  }
}