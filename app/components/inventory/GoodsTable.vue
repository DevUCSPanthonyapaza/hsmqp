<template>
  <div class="goods-table-container">
    <div class="table-header">
      <div class="table-info">
        Mostrando <strong>{{ goods.length }}</strong> bienes
        <span v-if="filteredCount !== goods.length" class="filtered-info">
          (filtrado de {{ filteredCount }} total)
        </span>
      </div>
    </div>

    <div class="table-wrapper">
      <table class="goods-table">
        <thead>
          <tr>
            <th>Código</th>
            <th>Nombre</th>
            <th>Categoría</th>
            <th>Ubicación</th>
            <th>Stock Actual</th>
            <th>Stock Mínimo</th>
            <th>Stock Máximo</th>
            <th>Precio Unitario</th>
            <th>Estado</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          <tr 
            v-for="good in goods" 
            :key="good.id"
            :class="{'low-stock': good.stock_actual <= good.stock_minimo, 'inactive': good.estado === 'INACTIVO'}"
          >
            <td class="code-cell">
              <span class="code">{{ good.codigo }}</span>
            </td>
            
            <td class="name-cell">
              <div class="good-name">{{ good.nombre }}</div>
              <div v-if="good.descripcion" class="good-description">{{ good.descripcion }}</div>
            </td>
            
            <td class="category-cell">
              {{ good.categoria?.nombre || 'Sin categoría' }}
            </td>
            
            <td class="location-cell">
              {{ good.ubicacion?.nombre || 'Sin ubicación' }}
            </td>
            
            <td class="stock-cell">
              <div class="stock-info">
                <span class="quantity">{{ good.stock_actual }}</span>
                <span class="unit">{{ good.unidad_medida?.abreviatura || 'und' }}</span>
              </div>
            </td>
            
            <td class="min-stock-cell">
              {{ good.stock_minimo }} {{ good.unidad_medida?.abreviatura || 'und' }}
            </td>
            
            <td class="max-stock-cell">
              {{ good.stock_maximo }} {{ good.unidad_medida?.abreviatura || 'und' }}
            </td>
            
            <td class="price-cell">
              S/ {{ good.precio_unitario.toFixed(2) }}
            </td>
            
            <td class="status-cell">
              <span :class="`status-badge ${
                good.stock_actual <= good.stock_minimo ? 'warning' : 
                good.estado === 'ACTIVO' ? 'success' : 'error'
              }`">
                {{
                  good.stock_actual <= good.stock_minimo ? 'Stock Bajo' :
                  good.estado === 'ACTIVO' ? 'Activo' : 'Inactivo'
                }}
              </span>
            </td>
            
            <td class="actions-cell">
              <div class="action-buttons">
                <button 
                  @click="$emit('edit', good)"
                  class="btn-action edit"
                  title="Editar bien"
                  :disabled="good.estado === 'INACTIVO'"
                >
                  ✏️
                </button>
                <button 
                  @click="$emit('delete', good)"
                  class="btn-action delete"
                  :title="good.estado === 'ACTIVO' ? 'Desactivar bien' : 'Activar bien'"
                >
                  {{ good.estado === 'ACTIVO' ? '🗑️' : '♻️' }}
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <div v-if="loading" class="loading-state">
      <div class="loading-spinner"></div>
      <p>Cargando bienes...</p>
    </div>

    <div v-if="goods.length === 0 && !loading" class="empty-table">
      <div class="empty-icon">📦</div>
      <p>No se encontraron bienes</p>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { InventoryGood } from '~/shared/types/inventory'

interface Props {
  goods: InventoryGood[]
  loading?: boolean
  filteredCount?: number
}

defineProps<Props>()
defineEmits<{
  edit: [good: InventoryGood]
  delete: [good: InventoryGood]
  viewMovements: [good: InventoryGood]
}>()
</script>

<style scoped>
.goods-table-container {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  border: 1px solid #e5e7eb;
}

.table-header {
  padding: 16px;
  border-bottom: 1px solid #e5e7eb;
}

.table-info {
  font-size: 14px;
  color: #6b7280;
}

.filtered-info {
  color: #9ca3af;
}

.table-wrapper {
  overflow-x: auto;
}

.goods-table {
  width: 100%;
  border-collapse: collapse;
}

.goods-table th {
  padding: 12px 16px;
  background-color: #f9fafb;
  text-align: left;
  font-size: 12px;
  font-weight: 500;
  color: #6b7280;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  border-bottom: 1px solid #e5e7eb;
}

.goods-table td {
  padding: 12px 16px;
  white-space: nowrap;
  font-size: 14px;
  border-bottom: 1px solid #f3f4f6;
}

.goods-table tbody tr {
  transition: background-color 0.2s ease;
}

.goods-table tbody tr:hover {
  background-color: #f9fafb;
}

.goods-table tbody tr.low-stock {
  background-color: #fffbeb;
}

.goods-table tbody tr.low-stock:hover {
  background-color: #fef3c7;
}

.goods-table tbody tr.inactive {
  background-color: #f8f9fa;
  opacity: 0.7;
}

.goods-table tbody tr.inactive:hover {
  background-color: #e9ecef;
}

.code-cell .code {
  font-family: 'Courier New', monospace;
  font-size: 12px;
  background-color: #f3f4f6;
  padding: 4px 8px;
  border-radius: 4px;
  color: #374151;
}

.name-cell {
  max-width: 200px;
  white-space: normal;
}

.good-name {
  font-weight: 500;
  color: #111827;
  margin-bottom: 2px;
}

.good-description {
  font-size: 12px;
  color: #6b7280;
  overflow: hidden;
  text-overflow: ellipsis;
}

.stock-info {
  display: flex;
  align-items: center;
  gap: 4px;
}

.quantity {
  font-family: 'Courier New', monospace;
  font-weight: 600;
  color: #111827;
}

.unit {
  color: #6b7280;
  font-size: 12px;
}

.price-cell {
  font-family: 'Courier New', monospace;
  font-weight: 600;
  color: #059669;
}

.status-badge {
  display: inline-flex;
  padding: 4px 8px;
  font-size: 12px;
  font-weight: 500;
  border-radius: 9999px;
}

.status-badge.success {
  background-color: #d1fae5;
  color: #065f46;
}

.status-badge.warning {
  background-color: #fef3c7;
  color: #92400e;
}

.status-badge.error {
  background-color: #fee2e2;
  color: #991b1b;
}

.action-buttons {
  display: flex;
  gap: 4px;
}

.btn-action {
  padding: 6px;
  border: none;
  background: none;
  cursor: pointer;
  border-radius: 4px;
  font-size: 14px;
  transition: all 0.2s ease;
}

.btn-action:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.btn-action.edit:hover:not(:disabled) {
  background-color: #d1fae5;
}

.btn-action.delete:hover {
  background-color: #fee2e2;
}

.loading-state {
  padding: 32px;
  text-align: center;
}

.loading-spinner {
  display: inline-block;
  width: 24px;
  height: 24px;
  border: 2px solid #e5e7eb;
  border-top: 2px solid #3b82f6;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin-bottom: 8px;
}

.loading-state p {
  color: #6b7280;
  font-size: 14px;
}

.empty-table {
  padding: 48px;
  text-align: center;
  color: #6b7280;
}

.empty-table .empty-icon {
  font-size: 48px;
  margin-bottom: 16px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

/* Responsive */
@media (max-width: 768px) {
  .goods-table {
    font-size: 12px;
  }
  
  .goods-table th,
  .goods-table td {
    padding: 8px 12px;
  }
  
  .action-buttons {
    flex-direction: column;
  }
}
</style>