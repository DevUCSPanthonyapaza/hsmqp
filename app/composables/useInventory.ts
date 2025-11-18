// Types basados en la estructura real de la base de datos
export interface InventoryGood {
  id: string
  codigo: string
  nombre: string
  descripcion?: string
  tipo_id?: string
  categoria_id?: string
  unidad_medida_id?: string
  ubicacion_id?: string
  stock_minimo: number
  stock_maximo: number
  stock_actual: number
  precio_unitario: number
  observaciones?: string
  estado: string
  created_at: string
  updated_at: string
  tipo?: {
    id: string
    codigo: string
    nombre: string
  }
  categoria?: {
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

export interface InventoryMovement {
  id: string
  inventario_id: string
  tipo_movimiento: 'ENTRADA' | 'SALIDA' | 'TRASLADO'
  cantidad: number
  stock_anterior: number
  stock_nuevo: number
  motivo?: string
  origen?: string
  destino?: string
  ubicacion_origen?: string
  ubicacion_destino?: string
  responsable?: string
  observaciones?: string
  fecha_movimiento: string
  estado: string
  created_at: string
  inventario?: InventoryGood
}

export interface MovementFormData {
  inventario_id: string
  tipo_movimiento: 'ENTRADA' | 'SALIDA' | 'TRASLADO'
  cantidad: number
  motivo?: string
  origen?: string
  destino?: string
  ubicacion_origen?: string
  ubicacion_destino?: string
  responsable?: string
  observaciones?: string
}

export const useInventory = () => {
  const api = $fetch.create({
    baseURL: '/api',
    headers: {
      'Content-Type': 'application/json',
    },
  })

  // Estado reactivo
  const goods = ref<InventoryGood[]>([])
  const movements = ref<InventoryMovement[]>([])
  const loading = ref(false)
  const categories = ref<any[]>([])
  const tipos = ref<any[]>([])
  const unidades = ref<any[]>([])
  const ubicaciones = ref<any[]>([])
  
  // Estado del modal
  const showGoodModal = ref(false)
  const editingGood = ref<InventoryGood | null>(null)
  const modalMode = ref<'create' | 'edit'>('create')

  // Obtener todos los bienes
  const fetchGoods = async (filters?: any) => {
    loading.value = true
    try {
      const response = await api('/inventory', {
        method: 'GET',
        query: filters
      }) as any
      
      if (response.success) {
        goods.value = response.data
        return response.data
      }
    } catch (error) {
      console.error('Error fetching goods:', error)
      throw error
    } finally {
      loading.value = false
    }
  }

  // Obtener un bien por ID
  const fetchGoodById = async (id: string) => {
    try {
      const response = await api(`/inventory/${id}`) as any
      if (response.success) {
        return response.data
      }
    } catch (error) {
      console.error('Error fetching good:', error)
      throw error
    }
  }

  // Crear nuevo bien
  const createGood = async (goodData: Partial<InventoryGood>) => {
    loading.value = true
    try {
      const response = await api('/inventory', {
        method: 'POST',
        body: goodData
      }) as any
      
      if (response.success) {
        await fetchGoods() // Refresh the list
        return response.data
      }
    } catch (error) {
      console.error('Error creating good:', error)
      throw error
    } finally {
      loading.value = false
    }
  }

  // Actualizar bien
  const updateGood = async (id: string, goodData: Partial<InventoryGood>) => {
    loading.value = true
    try {
      const response = await api(`/inventory/${id}`, {
        method: 'PUT',
        body: goodData
      }) as any
      
      if (response.success) {
        await fetchGoods() // Refresh the list
        return response.data
      }
    } catch (error) {
      console.error('Error updating good:', error)
      throw error
    } finally {
      loading.value = false
    }
  }

  // Eliminar bien
  const deleteGood = async (id: string) => {
    loading.value = true
    try {
      const response = await api(`/inventory/${id}`, {
        method: 'DELETE'
      }) as any
      
      if (response.success) {
        await fetchGoods() // Refresh the list
        return response.message
      }
    } catch (error) {
      console.error('Error deleting good:', error)
      throw error
    } finally {
      loading.value = false
    }
  }

  // Obtener movimientos
  const fetchMovements = async (filters?: any) => {
    try {
      const response = await api('/inventory/movimientos/todos', {
        method: 'GET',
        query: filters
      }) as any
      
      if (response.success) {
        movements.value = response.data
        console.log("Fetched movements:", movements.value)
        console.log("Fetched response data:", response.data)
        return movements.value
      }
    } catch (error) {
      console.error('Error fetching movements:', error)
      throw error
    }
  }

  // Crear movimiento
  const createMovement = async (movementData: MovementFormData) => {
    loading.value = true
    try {
      const response = await api('/inventory/movimientos', {
        method: 'POST',
        body: movementData
      }) as any
      
      if (response.success) {
        await fetchMovements() // Refresh the list
        await fetchGoods() // Refresh goods stock
        return response.data
      }
    } catch (error) {
      console.error('Error creating movement:', error)
      throw error
    } finally {
      loading.value = false
    }
  }

  // Obtener datos maestros
  const fetchMasterData = async () => {
    try {
      const [cats, types, units, locations] = await Promise.all([
        api('/inventory/categorias') as any,
        api('/inventory/tipos') as any,
        api('/inventory/unidades-medida') as any,
        api('/inventory/ubicaciones') as any
      ])
      
      if (cats.success) categories.value = cats.data
      if (types.success) tipos.value = types.data
      if (units.success) unidades.value = units.data
      if (locations.success) ubicaciones.value = locations.data

    } catch (error) {
      console.error('Error fetching master data:', error)
    }
  }

  // Estadísticas
  const stats = computed(() => {
    const totalGoods = goods.value.length
    const lowStock = goods.value.filter(g => g.stock_actual <= g.stock_minimo).length
    const totalMovements = movements.value.length
    
    // Calcular movimientos pendientes (si aplica)
    const pendingMovements = movements.value.filter(m => m.estado === 'PENDIENTE').length

    return {
      totalGoods,
      lowStock,
      pendingMovements,
      totalMovements
    }
  })

  // Bienes con stock bajo
  const lowStockGoods = computed(() => {
    return goods.value.filter(good => good.stock_actual <= good.stock_minimo)
  })

  // Inicializar datos
  const initialize = async () => {
    await Promise.all([
      fetchGoods(),
      fetchMovements(),
      fetchMasterData()
    ])
  }

  // Métodos del modal de bienes
  const openCreateGoodModal = () => {
    editingGood.value = null
    modalMode.value = 'create'
    showGoodModal.value = true
  }

  const openEditGoodModal = (good: InventoryGood) => {
    editingGood.value = good
    modalMode.value = 'edit'
    showGoodModal.value = true
  }

  const closeGoodModal = () => {
    showGoodModal.value = false
    editingGood.value = null
    modalMode.value = 'create'
  }

  const saveGood = async (goodData: Partial<InventoryGood>) => {
    try {
      if (modalMode.value === 'edit' && editingGood.value?.id) {
        await updateGood(editingGood.value.id, goodData)
      } else {
        await createGood(goodData)
      }
      closeGoodModal()
      await fetchGoods()
    } catch (error) {
      console.error('Error al guardar bien:', error)
      throw error
    }
  }

  return {
    // State
    goods,
    movements,
    loading,
    categories,
    tipos,
    unidades,
    ubicaciones,
    
    // Modal state
    showGoodModal,
    editingGood,
    modalMode,
    
    // Computed
    stats,
    lowStockGoods,
    
    // Actions
    initialize,
    fetchGoods,
    fetchGoodById,
    createGood,
    updateGood,
    deleteGood,
    fetchMovements,
    createMovement,
    fetchMasterData,
    
    // Modal actions
    openCreateGoodModal,
    openEditGoodModal,
    closeGoodModal,
    saveGood
  }
}