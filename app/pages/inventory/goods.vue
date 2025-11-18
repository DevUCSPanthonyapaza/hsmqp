<template>
  <div class="goods-page">
    <div class="page-header">
      <div class="header-content">
        <NuxtLink to="/inventory" class="back-button">
          <i class="icon-arrow">←</i>
          Volver al Kardex
        </NuxtLink>
        <h1 class="page-title">Lista de Bienes del Inventario</h1>
        <p class="page-description">
          Gestión completa de todos los bienes registrados en el sistema de la Hermandad
        </p>
      </div>
      
      <div class="header-actions">
        <button @click="openCreateGoodModal" class="btn btn-primary">
          <i class="icon-add">➕</i>
          Nuevo Bien
        </button>
        <button @click="exportGoodsReport" class="btn btn-secondary" :disabled="exportLoading">
          <i class="icon-export">📊</i>
          {{ exportLoading ? 'Exportando...' : 'Exportar Reporte' }}
        </button>
      </div>
    </div>

    <!-- Filtros Mejorados -->
    <div class="filters-card">
      <div class="filters-header">
        <h3 class="filters-title">
          <i class="icon-filter">🔍</i>
          Filtros de Búsqueda
        </h3>
        <div class="filters-actions">
          <span class="active-filters" v-if="activeFiltersCount > 0">
            {{ activeFiltersCount }} filtro(s) activo(s)
          </span>
          <button 
            @click="clearFilters" 
            class="btn-clear-filters"
            :disabled="activeFiltersCount === 0"
          >
            <i class="icon-clear">🗑️</i>
            Limpiar
          </button>
        </div>
      </div>

      <div class="filters-content">
        <!-- Búsqueda Principal -->
        <div class="search-main">
          <div class="search-box">
            <i class="search-icon">🔍</i>
            <input
              v-model="filters.search"
              type="text"
              placeholder="Buscar por código, nombre o descripción..."
              class="search-input"
              @input="handleFilterChange"
            />
            <button 
              v-if="filters.search" 
              @click="filters.search = ''; handleFilterChange()"
              class="clear-search"
            >
              ✕
            </button>
          </div>
        </div>

        <!-- Filtros Avanzados -->
        <div class="advanced-filters">
          <div class="filter-row">
            <div class="filter-group">
              <label class="filter-label">
                <i class="icon-type">📁</i>
                Tipo de Bien
              </label>
              <select v-model="filters.tipo_id" class="filter-select" @change="handleFilterChange">
                <option value="">Todos los tipos</option>
                <option 
                  v-for="tipo in tipos" 
                  :key="tipo.id" 
                  :value="tipo.id"
                >
                  {{ tipo.nombre }}
                </option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">
                <i class="icon-category">📂</i>
                Categoría
              </label>
              <select v-model="filters.categoria_id" class="filter-select" @change="handleFilterChange">
                <option value="">Todas las categorías</option>
                <option 
                  v-for="categoria in categories" 
                  :key="categoria.id" 
                  :value="categoria.id"
                >
                  {{ categoria.nombre }}
                </option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">
                <i class="icon-location">📍</i>
                Ubicación
              </label>
              <select v-model="filters.ubicacion_id" class="filter-select" @change="handleFilterChange">
                <option value="">Todas las ubicaciones</option>
                <option 
                  v-for="ubicacion in ubicaciones" 
                  :key="ubicacion.id" 
                  :value="ubicacion.id"
                >
                  {{ ubicacion.nombre }}
                </option>
              </select>
            </div>
          </div>

          <div class="filter-row">
            <div class="filter-group">
              <label class="filter-label">
                <i class="icon-status">🔄</i>
                Estado
              </label>
              <select v-model="filters.estado" class="filter-select" @change="handleFilterChange">
                <option value="">Todos los estados</option>
                <option value="ACTIVO">Activo</option>
                <option value="INACTIVO">Inactivo</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">
                <i class="icon-stock">📦</i>
                Estado de Stock
              </label>
              <select v-model="filters.stock_status" class="filter-select" @change="handleFilterChange">
                <option value="">Todos los stocks</option>
                <option value="low">Stock Bajo</option>
                <option value="normal">Stock Normal</option>
                <option value="over">Sobre Stock</option>
              </select>
            </div>

            <div class="filter-group">
              <label class="filter-label">
                <i class="icon-sort">↕️</i>
                Ordenar por
              </label>
              <select v-model="filters.sort" class="filter-select" @change="handleFilterChange">
                <option value="nombre">Nombre (A-Z)</option>
                <option value="-nombre">Nombre (Z-A)</option>
                <option value="codigo">Código</option>
                <option value="-stock_actual">Stock Mayor</option>
                <option value="stock_actual">Stock Menor</option>
                <option value="-created_at">Más Recientes</option>
                <option value="created_at">Más Antiguos</option>
              </select>
            </div>
          </div>
        </div>

        <!-- Filtros Rápidos -->
        <div class="quick-filters">
          <button 
            @click="setQuickFilter('stock_low')"
            :class="['quick-filter-btn', { active: filters.stock_status === 'low' }]"
          >
            <i class="icon-warning">⚠️</i>
            Stock Bajo
          </button>
          <button 
            @click="setQuickFilter('active')"
            :class="['quick-filter-btn', { active: filters.estado === 'ACTIVO' }]"
          >
            <i class="icon-active">✅</i>
            Activos
          </button>
          <button 
            @click="setQuickFilter('inactive')"
            :class="['quick-filter-btn', { active: filters.estado === 'INACTIVO' }]"
          >
            <i class="icon-inactive">❌</i>
            Inactivos
          </button>
        </div>
      </div>
    </div>

    <!-- Resto del contenido se mantiene igual -->
    <GoodsTable 
      :goods="filteredGoods"
      :loading="loading"
      :filtered-count="goods.length"
      @edit="openEditGoodModal"
      @delete="handleDeleteGood"
      @view-movements="viewGoodMovements"
    />

    <!-- Estado vacío -->
    <div v-if="filteredGoods.length === 0 && !loading" class="empty-state">
      <div class="empty-icon">📦</div>
      <h3>No se encontraron bienes</h3>
      <p>Intenta con otros términos de búsqueda o ajusta los filtros</p>
      <button @click="openCreateGoodModal" class="btn btn-primary">
        <i class="icon-add">➕</i>
        Crear Primer Bien
      </button>
    </div>

    <!-- Modal de Movimientos del Bien -->
    <div v-if="showMovementsModal" class="modal-overlay" @click.self="closeMovementsModal">
      <div class="modal-content large">
        <div class="modal-header">
          <h3>Movimientos de {{ selectedGood?.nombre }}</h3>
          <button @click="closeMovementsModal" class="modal-close">✕</button>
        </div>
        <div class="modal-body">
          <GoodMovements :good="selectedGood" />
        </div>
      </div>
    </div>

    <!-- Modal de Gestión de Bienes -->
    <GoodModal
      :show="showGoodModal"
      :good="editingGood"
      :mode="modalMode"
      :loading="loading"
      :categories="categories"
      :tipos="tipos"
      :unidades="unidades"
      :ubicaciones="ubicaciones"
      @close="closeGoodModal"
      @save="handleSaveGood"
    />
  </div>
</template>

<script setup lang="ts">
import type { InventoryGood } from '~/shared/types/inventory'

// Components
import GoodsTable from '~/components/inventory/GoodsTable.vue'
import GoodMovements from '~/components/inventory/GoodMovements.vue'
import GoodModal from '~/components/inventory/GoodModal.vue'

// Composable
const { 
  goods, 
  loading,
  showGoodModal,
  editingGood,
  modalMode,
  categories,
  tipos,
  unidades,
  ubicaciones,
  openCreateGoodModal,
  openEditGoodModal,
  closeGoodModal,
  saveGood,
  deleteGood,
  initialize,
  fetchGoods
} = useInventory()

// Estado de la página
const showMovementsModal = ref(false)
const selectedGood = ref<InventoryGood | null>(null)
const exportLoading = ref(false)
const deleteLoading = ref(false)

// Filtros mejorados
const filters = reactive({
  search: '',
  tipo_id: '',
  categoria_id: '',
  ubicacion_id: '',
  estado: '',
  stock_status: '',
  sort: 'nombre'
})

// Debounce para búsqueda
let searchTimeout: NodeJS.Timeout

const handleFilterChange = () => {
  if (searchTimeout) clearTimeout(searchTimeout)
  
  searchTimeout = setTimeout(() => {
    applyFilters()
  }, 500)
}

const applyFilters = async () => {
  const filterParams: any = {}
  
  if (filters.search) filterParams.nombre = filters.search
  if (filters.tipo_id) filterParams.tipo_id = filters.tipo_id
  if (filters.categoria_id) filterParams.categoria_id = filters.categoria_id
  if (filters.ubicacion_id) filterParams.ubicacion_id = filters.ubicacion_id
  if (filters.estado) filterParams.estado = filters.estado
  if (filters.stock_status === 'low') filterParams.stock_bajo = 'true'
  if (filters.sort) filterParams.sort = filters.sort
  
  await fetchGoods(filterParams)
}

const clearFilters = () => {
  filters.search = ''
  filters.tipo_id = ''
  filters.categoria_id = ''
  filters.ubicacion_id = ''
  filters.estado = ''
  filters.stock_status = ''
  filters.sort = 'nombre'
  fetchGoods()
}

const setQuickFilter = (type: string) => {
  switch (type) {
    case 'stock_low':
      filters.stock_status = filters.stock_status === 'low' ? '' : 'low'
      break
    case 'active':
      filters.estado = filters.estado === 'ACTIVO' ? '' : 'ACTIVO'
      break
    case 'inactive':
      filters.estado = filters.estado === 'INACTIVO' ? '' : 'INACTIVO'
      break
  }
  handleFilterChange()
}

// Computed
const activeFiltersCount = computed(() => {
  let count = 0
  if (filters.search) count++
  if (filters.tipo_id) count++
  if (filters.categoria_id) count++
  if (filters.ubicacion_id) count++
  if (filters.estado) count++
  if (filters.stock_status) count++
  if (filters.sort !== 'nombre') count++
  return count
})

const filteredGoods = computed(() => {
  return goods.value
})

// Inicializar datos cuando se monta el componente
onMounted(async () => {
  await initialize()
})

// Métodos
const exportGoodsReport = async () => {
  exportLoading.value = true
  try {
    await new Promise(resolve => setTimeout(resolve, 2000))
    
    const dataToExport = filteredGoods.value.map(good => ({
      Código: good.codigo,
      Nombre: good.nombre,
      Categoría: good.categoria?.nombre || '',
      Ubicación: good.ubicacion?.nombre || '',
      'Stock Actual': good.stock_actual,
      'Stock Mínimo': good.stock_minimo,
      'Stock Máximo': good.stock_maximo,
      'Precio Unitario': good.precio_unitario,
      Estado: good.estado === 'ACTIVO' ? 'Activo' : 'Inactivo',
      'Stock Status': good.stock_actual <= good.stock_minimo ? 'Bajo' : 'Normal'
    }))
    
    const headers = Object.keys(dataToExport[0] || {})
    const csvContent = [
      headers.join(','),
      ...dataToExport.map(row => headers.map(header => row[header]).join(','))
    ].join('\n')
    
    const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' })
    const link = document.createElement('a')
    const url = URL.createObjectURL(blob)
    link.setAttribute('href', url)
    link.setAttribute('download', `reporte-bienes-${new Date().toISOString().split('T')[0]}.csv`)
    link.style.visibility = 'hidden'
    document.body.appendChild(link)
    link.click()
    document.body.removeChild(link)
    
    alert('Reporte exportado exitosamente')
    
  } catch (error) {
    console.error('Error al exportar reporte:', error)
    alert('Error al exportar el reporte')
  } finally {
    exportLoading.value = false
  }
}

const viewGoodMovements = (good: InventoryGood) => {
  selectedGood.value = good
  showMovementsModal.value = true
}

const closeMovementsModal = () => {
  showMovementsModal.value = false
  selectedGood.value = null
}

const handleSaveGood = async (goodData: any) => {
  try {
    await saveGood(goodData)

    alert('Bien guardado exitosamente')
  } catch (error) {
    console.error('Error en handleSaveGood:', error)
  }
}

const handleDeleteGood = async (good: InventoryGood) => {
  if (!confirm(`¿Estás seguro de que deseas ${good.estado === 'ACTIVO' ? 'desactivar' : 'activar'} el bien "${good.nombre}"?`)) {
    return
  }

  deleteLoading.value = true
  try {
    const message = await deleteGood(good.id)
    
    // Mostrar mensaje de éxito
    alert(message)
    
    // Recargar la lista
    await fetchGoods()
    
  } catch (error: any) {
    console.error('Error al eliminar/desactivar bien:', error)
    alert(`Error: ${error.message || 'No se pudo completar la acción'}`)
  } finally {
    deleteLoading.value = false
  }
}

// Meta tags
useSeoMeta({
  title: 'Bienes - Sistema de Inventarios',
  description: 'Gestión de bienes del inventario'
})
</script>

<style scoped>
.goods-page {
  min-height: 100vh;
  background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
  padding: 24px 16px;
}

.page-header {
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  align-items: flex-start;
  gap: 20px;
  margin-bottom: 32px;
  padding: 24px;
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
  border: 1px solid #e2e8f0;
}

.header-content {
  flex: 1;
}

.back-button {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  color: #3b82f6;
  font-weight: 500;
  margin-bottom: 12px;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 8px;
  transition: all 0.2s ease;
  background: #eff6ff;
}

.back-button:hover {
  color: #2563eb;
  background: #dbeafe;
  transform: translateX(-2px);
}

.page-title {
  font-size: 32px;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 8px;
  background: linear-gradient(135deg, #1e293b 0%, #475569 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}

.page-description {
  font-size: 16px;
  color: #64748b;
  line-height: 1.6;
}

.header-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

/* Filtros Mejorados */
.filters-card {
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
  border: 1px solid #e2e8f0;
  margin-bottom: 24px;
  overflow: hidden;
}

.filters-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 24px;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
  border-bottom: 1px solid #e2e8f0;
}

.filters-title {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 18px;
  font-weight: 600;
  color: #1e293b;
  margin: 0;
}

.filters-actions {
  display: flex;
  align-items: center;
  gap: 16px;
}

.active-filters {
  font-size: 14px;
  color: #64748b;
  background: #f1f5f9;
  padding: 6px 12px;
  border-radius: 20px;
  border: 1px solid #e2e8f0;
}

.btn-clear-filters {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: #ef4444;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-clear-filters:hover:not(:disabled) {
  background: #dc2626;
  transform: translateY(-1px);
}

.btn-clear-filters:disabled {
  background: #cbd5e1;
  cursor: not-allowed;
  transform: none;
}

.filters-content {
  padding: 24px;
}

.search-main {
  margin-bottom: 24px;
}

.search-box {
  position: relative;
  max-width: 500px;
}

.search-input {
  width: 100%;
  padding: 16px 52px 16px 48px;
  border: 2px solid #e2e8f0;
  border-radius: 12px;
  font-size: 16px;
  background: #f8fafc;
  transition: all 0.3s ease;
}

.search-input:focus {
  outline: none;
  border-color: #3b82f6;
  background: white;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.search-icon {
  position: absolute;
  left: 16px;
  top: 50%;
  transform: translateY(-50%);
  color: #64748b;
  font-size: 18px;
}

.clear-search {
  position: absolute;
  right: 16px;
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  color: #64748b;
  cursor: pointer;
  padding: 4px;
  border-radius: 4px;
  transition: all 0.2s ease;
}

.clear-search:hover {
  background: #e2e8f0;
  color: #475569;
}

.advanced-filters {
  margin-bottom: 24px;
}

.filter-row {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-bottom: 20px;
}

.filter-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.filter-label {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  font-weight: 600;
  color: #374151;
}

.filter-select {
  padding: 12px 16px;
  border: 2px solid #e2e8f0;
  border-radius: 8px;
  font-size: 14px;
  background: white;
  transition: all 0.2s ease;
  cursor: pointer;
}

.filter-select:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.quick-filters {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
  padding-top: 16px;
  border-top: 1px solid #f1f5f9;
}

.quick-filter-btn {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 10px 16px;
  background: #f8fafc;
  border: 2px solid #e2e8f0;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  color: #64748b;
  cursor: pointer;
  transition: all 0.2s ease;
}

.quick-filter-btn:hover {
  background: #f1f5f9;
  border-color: #cbd5e1;
  transform: translateY(-1px);
}

.quick-filter-btn.active {
  background: #3b82f6;
  border-color: #3b82f6;
  color: white;
}

/* Botones */
.btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 12px 20px;
  border: none;
  border-radius: 10px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.btn-primary {
  background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
  color: white;
}

.btn-primary:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.4);
}

.btn-secondary {
  background: linear-gradient(135deg, #64748b 0%, #475569 100%);
  color: white;
}

.btn-secondary:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(100, 116, 139, 0.4);
}

.btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none !important;
}

/* Estado vacío */
.empty-state {
  background: white;
  border-radius: 16px;
  padding: 60px 32px;
  text-align: center;
  border: 2px dashed #e2e8f0;
  margin-top: 24px;
}

.empty-icon {
  font-size: 64px;
  margin-bottom: 20px;
  opacity: 0.7;
}

.empty-state h3 {
  font-size: 20px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 12px;
}

.empty-state p {
  color: #64748b;
  margin-bottom: 24px;
  font-size: 16px;
}

/* Responsive */
@media (min-width: 1024px) {
  .page-header {
    flex-direction: row;
    align-items: center;
  }
  
  .filter-row {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 768px) {
  .goods-page {
    padding: 16px 12px;
  }
  
  .page-header {
    padding: 20px;
  }
  
  .page-title {
    font-size: 24px;
  }
  
  .header-actions {
    width: 100%;
  }
  
  .header-actions .btn {
    flex: 1;
    justify-content: center;
  }
  
  .filters-header {
    flex-direction: column;
    gap: 12px;
    align-items: flex-start;
  }
  
  .filter-row {
    grid-template-columns: 1fr;
  }
  
  .quick-filters {
    justify-content: center;
  }
  
  .filters-content {
    padding: 20px;
  }
}

@media (max-width: 480px) {
  .header-actions {
    flex-direction: column;
  }
  
  .filters-actions {
    flex-direction: column;
    gap: 8px;
    width: 100%;
  }
  
  .btn-clear-filters {
    width: 100%;
    justify-content: center;
  }
}
</style>