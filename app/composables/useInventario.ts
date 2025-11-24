import type { InventoryGood, InventoryMovement, MovementType, MovementFormData } from '~/types/inventory'

// Estado global del inventario
export const useInventario = () => {
  const goods = ref<InventoryGood[]>([
    {
      id: '1',
      name: 'Velas grandes',
      code: 'VEL-001',
      category: 'Litúrgico',
      quantity: 50,
      unit: 'unidades',
      location: 'Sacristía',
      minStock: 20,
      status: 'AVAILABLE'
    },
    {
      id: '2',
      name: 'Incienso',
      code: 'INC-001',
      category: 'Litúrgico',
      quantity: 5,
      unit: 'paquetes',
      location: 'Sacristía',
      minStock: 10,
      status: 'AVAILABLE'
    }
  ])

  const movements = ref<InventoryMovement[]>([
    {
      id: '1',
      type: 'IN',
      good: goods.value[0],
      quantity: 20,
      date: new Date('2024-01-15'),
      performedBy: 'Admin User',
      status: 'APPROVED',
      origin: 'Compra mensual'
    }
  ])

  // Estados para modales - DEBEN SER reactivos
  const showEntryModal = ref(false)
  const showExitModal = ref(false)
  const showTransferModal = ref(false)
  const showGoodModal = ref(false)
  
  const editingGood = ref<InventoryGood | null>(null)
  const modalMode = ref<'create' | 'edit'>('create')
  const loading = ref(false)

  const stats = computed(() => ({
    totalGoods: goods.value.length,
    lowStock: goods.value.filter(g => g.quantity <= g.minStock).length,
    pendingMovements: movements.value.filter(m => m.status === 'PENDING').length,
    totalMovements: movements.value.length
  }))

  const lowStockGoods = computed(() => {
    return goods.value.filter(good => good.quantity <= good.minStock)
  })

  // Métodos para abrir modales - CORREGIDOS
  const openEntryModal = () => {
    console.log('Abriendo modal de entrada') // Para debug
    showEntryModal.value = true
  }

  const openExitModal = () => {
    console.log('Abriendo modal de salida') // Para debug
    showExitModal.value = true
  }

  const openTransferModal = () => {
    console.log('Abriendo modal de traslado') // Para debug
    showTransferModal.value = true
  }

  const openCreateGoodModal = () => {
    console.log('Abriendo modal de nuevo bien') // Para debug
    modalMode.value = 'create'
    editingGood.value = null
    showGoodModal.value = true
  }

  const openEditGoodModal = (good: InventoryGood) => {
    modalMode.value = 'edit'
    editingGood.value = good
    showGoodModal.value = true
  }

  const closeEntryModal = () => {
    showEntryModal.value = false
  }

  const closeExitModal = () => {
    showExitModal.value = false
  }

  const closeTransferModal = () => {
    showTransferModal.value = false
  }

  const closeGoodModal = () => {
    showGoodModal.value = false
    editingGood.value = null
  }

  const createMovement = async (formData: MovementFormData & { type: MovementType }) => {
    loading.value = true
    
    try {
      // Simular API call
      await new Promise(resolve => setTimeout(resolve, 1000))
      
      const good = goods.value.find(g => g.id === formData.goodId)
      if (!good) throw new Error('Bien no encontrado')

      const newMovement: InventoryMovement = {
        id: Date.now().toString(),
        type: formData.type,
        good,
        quantity: formData.quantity,
        date: new Date(),
        performedBy: 'Usuario Actual',
        status: 'PENDING',
        origin: formData.origin,
        destination: formData.destination,
        fromLocation: formData.fromLocation,
        toLocation: formData.toLocation,
        reason: formData.reason,
        observations: formData.observations
      }

      movements.value.unshift(newMovement)
      
      // Actualizar stock si está aprobado
      if (formData.type === 'IN') {
        good.quantity += formData.quantity
      } else if (formData.type === 'OUT') {
        good.quantity -= formData.quantity
      }

      // Cerrar el modal correspondiente
      if (formData.type === 'IN') {
        closeEntryModal()
      } else if (formData.type === 'OUT') {
        closeExitModal()
      } else if (formData.type === 'TRANSFER') {
        closeTransferModal()
      }

      return newMovement
    } catch (error) {
      console.error('Error creating movement:', error)
      throw error
    } finally {
      loading.value = false
    }
  }

  const saveGood = async (goodData: Partial<InventoryGood>) => {
    loading.value = true
    try {
      // Simular API call
      await new Promise(resolve => setTimeout(resolve, 1000))
      
      if (modalMode.value === 'create') {
        // Crear nuevo bien
        const newGood: InventoryGood = {
          id: Date.now().toString(),
          code: goodData.code || `BIEN-${Date.now()}`,
          name: goodData.name || '',
          description: goodData.description || '',
          category: goodData.category || '',
          quantity: goodData.quantity || 0,
          unit: goodData.unit || 'unidad',
          location: goodData.location || '',
          minStock: goodData.minStock || 0,
          status: 'AVAILABLE',
          createdAt: new Date(),
          updatedAt: new Date()
        }
        goods.value.unshift(newGood)
      } else if (modalMode.value === 'edit' && editingGood.value) {
        // Actualizar bien existente
        const index = goods.value.findIndex(g => g.id === editingGood.value!.id)
        if (index !== -1) {
          goods.value[index] = {
            ...goods.value[index],
            ...goodData,
            updatedAt: new Date()
          }
        }
      }
      
      closeGoodModal()
      
    } catch (error) {
      alert('Error al guardar el bien')
    } finally {
      loading.value = false
    }
  }

  // Función para exportar reportes
  const exportReport = (format: 'excel' | 'pdf') => {
    // Simular exportación
    console.log(`Exportando reporte en formato: ${format}`)
    
    // Aquí iría la lógica real de exportación
    if (format === 'excel') {
      // Lógica para Excel
      alert('Exportando a Excel...')
    } else if (format === 'pdf') {
      // Lógica para PDF
      alert('Exportando a PDF...')
    }
  }

  return {
    // State
    goods,
    movements,
    loading,
    
    // Modal states - IMPORTANTE: exportar estos estados
    showEntryModal,
    showExitModal,
    showTransferModal,
    showGoodModal,
    editingGood,
    modalMode,
    
    // Computed
    stats,
    lowStockGoods,
    
    // Actions
    openEntryModal,
    openExitModal,
    openTransferModal,
    openCreateGoodModal,
    openEditGoodModal,
    closeEntryModal,
    closeExitModal,
    closeTransferModal,
    closeGoodModal,
    createMovement,
    saveGood,
    exportReport
  }
}