<template>
  <div class="good-movements">
    <div class="movements-header">
      <h4 class="movements-title">Historial de Movimientos</h4>
      <div class="good-info">
        <strong>{{ good.name }}</strong> ({{ good.code }}) - 
        Stock actual: <span :class="`stock ${good.quantity <= good.minStock ? 'stock-low' : 'stock-normal'}`">
          {{ good.quantity }} {{ good.unit }}
        </span>
      </div>
    </div>

    <div class="movements-list">
      <div 
        v-for="movement in goodMovements" 
        :key="movement.id"
        class="movement-item"
      >
        <div class="movement-header">
          <span class="movement-type" :class="`type-${movement.type.toLowerCase()}`">
            {{ getTypeLabel(movement.type) }}
          </span>
          <span class="movement-date">
            {{ formatDate(movement.date) }}
          </span>
        </div>
        
        <div class="movement-details">
          <div class="movement-quantity" :class="movement.type === 'IN' ? 'quantity-positive' : 'quantity-negative'">
            {{ movement.type === 'IN' ? '+' : '-' }}{{ movement.quantity }} {{ good.unit }}
          </div>
          
          <div class="movement-info">
            <div v-if="movement.origin" class="info-item">
              <strong>Origen:</strong> {{ movement.origin }}
            </div>
            <div v-if="movement.destination" class="info-item">
              <strong>Destino:</strong> {{ movement.destination }}
            </div>
            <div v-if="movement.fromLocation && movement.toLocation" class="info-item">
              <strong>Traslado:</strong> {{ movement.fromLocation }} → {{ movement.toLocation }}
            </div>
            <div v-if="movement.reason" class="info-item">
              <strong>Motivo:</strong> {{ getReasonLabel(movement.reason) }}
            </div>
          </div>
        </div>
        
        <div class="movement-footer">
          <span class="movement-user">
            Por: {{ movement.performedBy }}
          </span>
          <span class="movement-status" :class="`status-${movement.status.toLowerCase()}`">
            {{ getStatusLabel(movement.status) }}
          </span>
        </div>
        
        <div v-if="movement.observations" class="movement-observations">
          <strong>Observaciones:</strong> {{ movement.observations }}
        </div>
      </div>
    </div>

    <div v-if="goodMovements.length === 0" class="empty-movements">
      No hay movimientos registrados para este bien
    </div>
  </div>
</template>

<script setup lang="ts">
import type { InventoryGood, InventoryMovement } from '~/types/inventory'

interface Props {
  good: InventoryGood
}

const props = defineProps<Props>()

const { movements } = useInventory()

const goodMovements = computed(() => {
  return movements.value
    .filter(movement => movement.goodId === props.good.id)
    .sort((a, b) => new Date(b.date).getTime() - new Date(a.date).getTime())
})

const getTypeLabel = (type: string) => {
  const labels: Record<string, string> = {
    IN: 'Entrada',
    OUT: 'Salida',
    TRANSFER: 'Traslado'
  }
  return labels[type] || type
}

const getStatusLabel = (status: string) => {
  const labels: Record<string, string> = {
    PENDING: 'Pendiente',
    APPROVED: 'Aprobado',
    REJECTED: 'Rechazado'
  }
  return labels[status] || status
}

const getReasonLabel = (reason: string) => {
  const labels: Record<string, string> = {
    USO: 'Uso interno',
    DONATION: 'Donación',
    LOSS: 'Pérdida/Daño',
    OTHER: 'Otro'
  }
  return labels[reason] || reason
}

const formatDate = (date: Date) => {
  return new Date(date).toLocaleDateString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}
</script>

<style scoped>
.good-movements {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.movements-header {
  padding-bottom: 16px;
  border-bottom: 1px solid #e1e5e9;
}

.movements-title {
  font-size: 18px;
  font-weight: 600;
  color: #1f2937;
  margin-bottom: 8px;
}

.good-info {
  font-size: 14px;
  color: #6b7280;
}

.stock {
  font-family: 'Monaco', 'Consolas', monospace;
  font-weight: 600;
}

.stock-normal {
  color: #059669;
}

.stock-low {
  color: #ea580c;
}

.movements-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
  max-height: 384px;
  overflow-y: auto;
}

.movement-item {
  background-color: #f8fafc;
  border-radius: 8px;
  padding: 16px;
  border: 1px solid #e1e5e9;
}

.movement-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.movement-type {
  padding: 4px 8px;
  font-size: 12px;
  font-weight: 500;
  border-radius: 9999px;
}

.type-in {
  background-color: #dcfce7;
  color: #166534;
}

.type-out {
  background-color: #fecaca;
  color: #991b1b;
}

.type-transfer {
  background-color: #dbeafe;
  color: #1e40af;
}

.movement-date {
  font-size: 12px;
  color: #6b7280;
}

.movement-details {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 8px;
}

.movement-quantity {
  font-family: 'Monaco', 'Consolas', monospace;
  font-weight: bold;
  font-size: 16px;
}

.quantity-positive {
  color: #059669;
}

.quantity-negative {
  color: #dc2626;
}

.movement-info {
  font-size: 14px;
  color: #6b7280;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.info-item {
  display: flex;
  gap: 4px;
}

.movement-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 12px;
}

.movement-user {
  color: #6b7280;
}

.movement-status {
  padding: 4px 8px;
  border-radius: 9999px;
  font-size: 11px;
  font-weight: 500;
}

.status-pending {
  background-color: #fef3c7;
  color: #92400e;
}

.status-approved {
  background-color: #dcfce7;
  color: #166534;
}

.status-rejected {
  background-color: #fecaca;
  color: #991b1b;
}

.movement-observations {
  margin-top: 8px;
  padding-top: 8px;
  border-top: 1px solid #e1e5e9;
  font-size: 14px;
  color: #6b7280;
}

.empty-movements {
  text-align: center;
  color: #6b7280;
  padding: 32px;
}
</style>