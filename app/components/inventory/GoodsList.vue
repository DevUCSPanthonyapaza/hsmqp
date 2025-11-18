<template>
  <div v-if="show" class="modal-overlay" @click.self="close">
    <div class="modal-content">
      <div class="modal-header">
        <h3 class="modal-title">Lista de Bienes del Inventario</h3>
        <button @click="close" class="modal-close">✕</button>
      </div>

      <div class="modal-body">
        <div class="goods-filters">
          <input
            v-model="searchQuery"
            type="text"
            placeholder="Buscar bienes..."
            class="search-input"
          />
          <select v-model="filterCategory" class="filter-select">
            <option value="">Todas las categorías</option>
            <option 
              v-for="category in categories" 
              :key="category"
              :value="category"
            >
              {{ category }}
            </option>
          </select>
        </div>

        <div class="goods-grid">
          <div
            v-for="good in filteredGoods"
            :key="good.id"
            :class="`good-card ${good.quantity <= good.minStock ? 'low-stock' : ''}`"
          >
            <div class="good-header">
              <h4 class="good-name">{{ good.name }}</h4>
              <span class="good-code">{{ good.code }}</span>
            </div>
            
            <div class="good-details">
              <div class="detail">
                <span class="label">Categoría:</span>
                <span class="value">{{ good.category }}</span>
              </div>
              <div class="detail">
                <span class="label">Ubicación:</span>
                <span class="value">{{ good.location }}</span>
              </div>
              <div class="detail">
                <span class="label">Stock:</span>
                <span :class="`quantity ${good.quantity <= good.minStock ? 'low' : 'normal'}`">
                  {{ good.quantity }} {{ good.unit }}
                </span>
              </div>
              <div class="detail">
                <span class="label">Mínimo:</span>
                <span class="value">{{ good.minStock }} {{ good.unit }}</span>
              </div>
            </div>

            <div class="good-status">
              <span :class="`status-badge ${good.quantity <= good.minStock ? 'warning' : 'success'}`">
                {{ good.quantity <= good.minStock ? 'Stock Bajo' : 'Disponible' }}
              </span>
            </div>
          </div>
        </div>

        <div v-if="filteredGoods.length === 0" class="empty-state">
          <div class="empty-icon">📦</div>
          <h3>No se encontraron bienes</h3>
          <p>Intenta con otros términos de búsqueda</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { InventoryGood } from '~/shared/types/inventory'

interface Props {
  show: boolean
}

const props = defineProps<Props>()
const emit = defineEmits(['close'])

const { goods } = useInventory()

const searchQuery = ref('')
const filterCategory = ref('')

const categories = computed(() => {
  return [...new Set(goods.value.map(good => good.category))]
})

const filteredGoods = computed(() => {
  return goods.value.filter(good => {
    const searchMatch = !searchQuery.value || 
      good.name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
      good.code.toLowerCase().includes(searchQuery.value.toLowerCase())
    
    const categoryMatch = !filterCategory.value || good.category === filterCategory.value
    
    return searchMatch && categoryMatch
  })
})

const close = () => {
  emit('close')
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  right: 0;
  bottom: 0;
  left: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 1rem;
  z-index: 50;
}

.modal-content {
  background: white;
  border-radius: 0.5rem;
  box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
  width: 100%;
  max-width: 64rem;
  max-height: 90vh;
  overflow: hidden;
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 1.5rem;
  border-bottom: 1px solid #e5e7eb;
}

.modal-title {
  font-size: 1.125rem;
  font-weight: 600;
  color: #1f2937;
}

.modal-close {
  padding: 0.5rem;
  border: none;
  background: none;
  cursor: pointer;
  border-radius: 0.375rem;
  transition: background-color 0.2s;
}

.modal-close:hover {
  background-color: #f3f4f6;
}

.modal-body {
  padding: 1.5rem;
  display: flex;
  flex-direction: column;
  gap: 1rem;
  overflow-y: auto;
}

.goods-filters {
  display: flex;
  gap: 1rem;
}

.search-input {
  flex: 1;
  padding: 0.5rem 0.75rem;
  border: 1px solid #d1d5db;
  border-radius: 0.375rem;
  transition: all 0.2s;
}

.search-input:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 2px rgba(59, 130, 246, 0.1);
}

.filter-select {
  padding: 0.5rem 0.75rem;
  border: 1px solid #d1d5db;
  border-radius: 0.375rem;
  transition: all 0.2s;
}

.filter-select:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 2px rgba(59, 130, 246, 0.1);
}

.goods-grid {
  display: grid;
  grid-template-columns: repeat(1, 1fr);
  gap: 1rem;
}

@media (min-width: 768px) {
  .goods-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (min-width: 1024px) {
  .goods-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

.good-card {
  background: white;
  border: 1px solid #e5e7eb;
  border-radius: 0.5rem;
  padding: 1rem;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  transition: box-shadow 0.2s;
}

.good-card:hover {
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
}

.good-card.low-stock {
  border-color: #fdba74;
  background-color: #fffbeb;
}

.good-header {
  margin-bottom: 0.75rem;
}

.good-name {
  font-size: 0.875rem;
  font-weight: 600;
  color: #1f2937;
  margin: 0;
}

.good-code {
  font-size: 0.75rem;
  color: #6b7280;
}

.good-details {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  margin-bottom: 0.75rem;
}

.detail {
  display: flex;
  justify-content: space-between;
  font-size: 0.875rem;
}

.label {
  color: #6b7280;
}

.value {
  color: #1f2937;
  font-weight: 500;
}

.quantity {
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
}

.quantity.low {
  color: #ea580c;
  font-weight: 600;
}

.quantity.normal {
  color: #059669;
}

.good-status {
  padding-top: 0.75rem;
  border-top: 1px solid #e5e7eb;
}

.status-badge {
  display: inline-flex;
  padding: 0.25rem 0.5rem;
  font-size: 0.75rem;
  font-weight: 500;
  border-radius: 9999px;
}

.status-badge.success {
  background-color: #dcfce7;
  color: #166534;
}

.status-badge.warning {
  background-color: #fed7aa;
  color: #9a3412;
}

.empty-state {
  padding: 2rem;
  text-align: center;
}

.empty-icon {
  font-size: 2.25rem;
  margin-bottom: 1rem;
}

.empty-state h3 {
  font-size: 1.125rem;
  font-weight: 500;
  color: #1f2937;
  margin-bottom: 0.5rem;
}

.empty-state p {
  color: #6b7280;
}
</style>