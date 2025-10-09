import type { 
  ColegiadoBusqueda, 
  ColegiadoCompleto, 
  CrearColegiadoRequest, 
  ActualizarColegiadoRequest,
  BusquedaColegiadosResponse,
  ColegiadoResponse
} from '~/shared/types/colegiado'

export const useColegiados = () => {
  // Estado reactivo para búsquedas
  const searchResults = ref<ColegiadoBusqueda[]>([])
  const searchLoading = ref(false)
  const searchTotal = ref(0)

  // Estado para colegiado actual
  const currentColegiado = ref<ColegiadoCompleto | null>(null)
  const loading = ref(false)
  const error = ref<string | null>(null)

  // Función de búsqueda con sugerencias
  const searchColegiados = async (query: string, limit: number = 10): Promise<ColegiadoBusqueda[]> => {
    if (!query || query.length < 2) {
      searchResults.value = []
      searchTotal.value = 0
      return []
    }

    try {
      searchLoading.value = true
      error.value = null

      const data = await $fetch<BusquedaColegiadosResponse>('/api/colegiados/search', {
        query: { q: query, limit }
      })

      if (data.success) {
        searchResults.value = data.data || []
        searchTotal.value = data.total || 0
        return searchResults.value
      } else {
        throw new Error(data.message || 'Error en la búsqueda')
      }
    } catch (err) {
      error.value = err instanceof Error ? err.message : 'Error desconocido'
      searchResults.value = []
      searchTotal.value = 0
      return []
    } finally {
      searchLoading.value = false
    }
  }

  // Obtener colegiado por ID
  const getColegiado = async (id: string): Promise<ColegiadoCompleto | null> => {
    try {
      loading.value = true
      error.value = null

      const data = await $fetch<ColegiadoResponse>(`/api/colegiados/${id}`)

      if (data.success && data.data) {
        currentColegiado.value = data.data
        return data.data
      } else {
        throw new Error(data.message || 'Colegiado no encontrado')
      }
    } catch (err) {
      error.value = err instanceof Error ? err.message : 'Error desconocido'
      currentColegiado.value = null
      return null
    } finally {
      loading.value = false
    }
  }

  // Crear nuevo colegiado
  const createColegiado = async (colegiadoData: CrearColegiadoRequest | FormData): Promise<boolean> => {
    try {
      loading.value = true
      error.value = null

      const data = await $fetch<ColegiadoResponse>('/api/colegiados', {
        method: 'POST',
        body: colegiadoData
      })

      if (data.success) {
        return true
      } else {
        throw new Error(data.message || 'Error al crear colegiado')
      }
    } catch (err: any) {
      if (err.data?.message) {
        error.value = err.data.message
      } else {
        error.value = err instanceof Error ? err.message : 'Error desconocido al crear colegiado'
      }
      return false
    } finally {
      loading.value = false
    }
  }

  // Actualizar colegiado
  const updateColegiado = async (id: string, data: any): Promise<boolean> => {
    try {
      loading.value = true
      error.value = null
      
      // Preparar los datos para enviar
      const updateData: any = {
        email: data.email,
        nombres: data.nombres,
        apellidos: data.apellidos,
        dni: data.dni,
        codigo: data.codigo,
        sexo: data.sexo,
        fecha_nacimiento: data.fecha_nacimiento,
        telefono: data.telefono,
        celular: data.celular,
        grupo_sanguineo: data.grupo_sanguineo,
        estado_civil: data.estado_civil,
        licencia_conducir: data.licencia_conducir,
        regimen_pension: data.regimen_pension,
        lugar_nacimiento: data.lugar_nacimiento,
        region_nacimiento: data.region_nacimiento,
        provincia_nacimiento: data.provincia_nacimiento,
        distrito_nacimiento: data.distrito_nacimiento
      }
      
      // Agregar contraseña solo si se proporciona
      if (data.password) {
        updateData.password = data.password
      }
      
      // Agregar residencia si hay datos
      if (data.residencia) {
        updateData.residencia = {
          direccion: data.residencia.direccion,
          referencia: data.residencia.referencia,
          region: data.residencia.region,
          provincia: data.residencia.provincia,
          distrito: data.residencia.distrito
        }
      }
      
      // Agregar trabajo si hay datos
      if (data.trabajo) {
        updateData.trabajo = {
          centro_trabajo: data.trabajo.centro_trabajo,
          cargo: data.trabajo.cargo,
          sector: data.trabajo.sector,
          direccion: data.trabajo.direccion,
          region: data.trabajo.region,
          provincia: data.trabajo.provincia,
          distrito: data.trabajo.distrito
        }
      }
      
      // Agregar colegiación si hay datos
      if (data.colegiacion) {
        updateData.colegiacion = {
          fecha_colegiacion: data.colegiacion.fecha_colegiacion,
          codigo_colegiacion: data.colegiacion.codigo_colegiacion,
          fecha_colegiatura_regional: data.colegiacion.fecha_colegiatura_regional,
          codigo_colegiatura_regional: data.colegiacion.codigo_colegiatura_regional
        }
      }
      
      // Agregar familia si hay datos
      if (data.familia && Array.isArray(data.familia)) {
        updateData.familia = data.familia
      }
      
      // Agregar estudios si hay datos
      if (data.estudios && Array.isArray(data.estudios)) {
        updateData.estudios = data.estudios
      }
      
      // Agregar deportes si hay datos
      if (data.deportes && Array.isArray(data.deportes)) {
        updateData.deportes = data.deportes
      }
      
      // Agregar estados del colegiado
      if (data.estado_activo !== undefined) updateData.estado_activo = data.estado_activo
      if (data.compromiso !== undefined) updateData.compromiso = data.compromiso
      if (data.vitalicio !== undefined) updateData.vitalicio = data.vitalicio
      if (data.incorrecto !== undefined) updateData.incorrecto = data.incorrecto
      if (data.fallecido !== undefined) updateData.fallecido = data.fallecido
      
      const response = await $fetch<ColegiadoResponse>(`/api/colegiados/${id}`, {
        method: 'PUT',
        body: updateData
      })
      
      if (response.success) {
        // Recargar el colegiado actualizado
        await getColegiado(id)
        return true
      } else {
        error.value = response.message || 'Error al actualizar colegiado'
        return false
      }
    } catch (err: any) {
      console.error('Error updating colegiado:', err)
      error.value = err.data?.message || 'Error al actualizar colegiado'
      return false
    } finally {
      loading.value = false
    }
  }

  // Limpiar estado
  const clearState = () => {
    searchResults.value = []
    searchTotal.value = 0
    currentColegiado.value = null
    error.value = null
    loading.value = false
    searchLoading.value = false
  }

  // Formatear nombre completo
  const formatFullName = (colegiado: ColegiadoBusqueda | ColegiadoCompleto): string => {
    if ('auth' in colegiado) {
      return `${colegiado.data.nombres} ${colegiado.data.apellidos}`
    }
    return `${colegiado.nombres} ${colegiado.apellidos}`
  }

  // Formatear información de identificación
  const formatIdentification = (colegiado: ColegiadoBusqueda | ColegiadoCompleto): string => {
    const parts: string[] = []
    
    if ('auth' in colegiado) {
      if (colegiado.data.codigo) parts.push(`Código: ${colegiado.data.codigo}`)
      if (colegiado.data.dni) parts.push(`DNI: ${colegiado.data.dni}`)
    } else {
      if (colegiado.codigo) parts.push(`Código: ${colegiado.codigo}`)
      if (colegiado.dni) parts.push(`DNI: ${colegiado.dni}`)
    }
    
    return parts.join(' • ')
  }

  return {
    // Estado
    searchResults: readonly(searchResults),
    searchLoading: readonly(searchLoading),
    searchTotal: readonly(searchTotal),
    currentColegiado: readonly(currentColegiado),
    loading: readonly(loading),
    error: readonly(error),

    // Métodos
    searchColegiados,
    getColegiado,
    createColegiado,
     updateColegiado,
     clearState,
    formatFullName,
    formatIdentification
  }
}