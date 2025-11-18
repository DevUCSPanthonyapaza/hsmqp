<template>
  <div class="mini-dashboard">
    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-icon">📦</div>
        <div class="stat-info">
          <div class="stat-value">{{ stats.totalGoods }}</div>
          <div class="stat-label">Total de Bienes</div>
        </div>
      </div>
      
      <div class="stat-card warning" v-if="stats.lowStock > 0">
        <div class="stat-icon">⚠️</div>
        <div class="stat-info">
          <div class="stat-value">{{ stats.lowStock }}</div>
          <div class="stat-label">Stock Bajo</div>
        </div>
      </div>
      
      <div class="stat-card" :class="{ 'attention': stats.pendingMovements > 0 }">
        <div class="stat-icon">📋</div>
        <div class="stat-info">
          <div class="stat-value">{{ stats.pendingMovements }}</div>
          <div class="stat-label">Pendientes</div>
        </div>
      </div>
      
      <div class="stat-card">
        <div class="stat-icon">📊</div>
        <div class="stat-info">
          <div class="stat-value">{{ stats.totalMovements }}</div>
          <div class="stat-label">Total Movimientos</div>
        </div>
      </div>
    </div>

    <!-- Alertas de stock bajo -->
    <div v-if="lowStockGoods.length > 0" class="alerts-section">
      <div class="alert alert-warning">
        <strong>Alerta de Stock Bajo:</strong>
        <ul>
          <li v-for="good in lowStockGoods" :key="good.id">
            {{ good.name }} - Solo {{ good.quantity }} {{ good.unit }} disponibles (mínimo: {{ good.minStock }})
          </li>
        </ul>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { InventoryGood } from '~/types/inventory'

interface Props {
  stats: {
    totalGoods: number
    lowStock: number
    pendingMovements: number
    totalMovements: number
  }
  lowStockGoods: InventoryGood[]
}

defineProps<Props>()
</script>

<style scoped>
.mini-dashboard {
  margin-bottom: 2rem;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1rem;
  margin-bottom: 1.5rem;
}

@media (min-width: 768px) {
  .stats-grid {
    grid-template-columns: repeat(4, 1fr);
  }
}

.stat-card {
  background: white;
  border-radius: 0.5rem;
  padding: 1rem;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  border: 1px solid #e5e7eb;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.stat-card.warning {
  border-color: #fed7aa;
  background-color: #fffbeb;
}

.stat-card.attention {
  border-color: #fef3c7;
  background-color: #fefce8;
}

.stat-icon {
  font-size: 1.5rem;
}

.stat-info {
  flex: 1;
}

.stat-value {
  font-size: 1.5rem;
  font-weight: bold;
  color: #1f2937;
}

.stat-label {
  font-size: 0.875rem;
  color: #6b7280;
}

.alerts-section {
  margin-top: 1rem;
}

.alert {
  padding: 0.75rem;
  border-radius: 0.5rem;
  border: 1px solid;
}

.alert-warning {
  background-color: #fffbeb;
  border-color: #f59e0b;
  color: #92400e;
}

.alert ul {
  margin-top: 0.5rem;
  list-style-type: none;
  padding: 0;
}

.alert li {
  font-size: 0.875rem;
  margin-bottom: 0.25rem;
}
</style>