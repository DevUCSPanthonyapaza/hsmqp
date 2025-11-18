<template>
  <div class="inventory-kardex">
    <div class="kardex-header">
      <h2 class="kardex-title">Kardex - Historial de Movimientos</h2>
      <div class="kardex-filters">
        <select v-model="filterType" class="filter-select">
          <option value="">Todos los tipos</option>
          <option value="IN">Entradas</option>
          <option value="OUT">Salidas</option>
          <option value="TRANSFER">Traslados</option>
        </select>
        
        <select v-model="filterStatus" class="filter-select">
          <option value="">Todos los estados</option>
          <option value="PENDING">Pendientes</option>
          <option value="APPROVED">Aprobados</option>
          <option value="REJECTED">Rechazados</option>
        </select>
      </div>
    </div>

    <div class="kardex-table-container">
      <table class="kardex-table">
        <thead>
          <tr>
            <th>Fecha</th>
            <th>Tipo</th>
            <th>Bien</th>
            <th>Cantidad</th>
            <th>Responsable</th>
            <th>Detalles</th>
            <th>Estado</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          <tr 
            v-for="movement in filteredMovements" 
            :key="movement.id"
            :class="getRowClass(movement)"
          >
            <td class="date-cell">
              {{ formatDate(movement.date) }}
            </td>
            
            <td class="type-cell">
              <span :class="`type-badge type-${movement.type.toLowerCase()}`">
                {{ getTypeLabel(movement.type) }}
              </span>
            </td>
            
            <td class="good-cell">
              <div class="good-info">
                <div class="good-name">{{ movement.good.name }}</div>
                <div class="good-code">{{ movement.good.code }}</div>
              </div>
            </td>
            
            <td class="quantity-cell">
              <span :class="`quantity ${movement.type === 'IN' ? 'positive' : 'negative'}`">
                {{ movement.type === 'IN' ? '+' : '-' }}{{ movement.quantity }}
              </span>
            </td>
            
            <td class="user-cell">
              {{ movement.performedBy }}
            </td>
            
            <td class="details-cell">
              <div class="details">
                <div v-if="movement.origin" class="detail">
                  <strong>Origen:</strong> {{ movement.origin }}
                </div>
                <div v-if="movement.destination" class="detail">
                  <strong>Destino:</strong> {{ movement.destination }}
                </div>
                <div v-if="movement.fromLocation && movement.toLocation" class="detail">
                  <strong>Traslado:</strong> {{ movement.fromLocation }} → {{ movement.toLocation }}
                </div>
                <div v-if="movement.reason" class="detail">
                  <strong>Motivo:</strong> {{ getReasonLabel(movement.reason) }}
                </div>
                <div v-if="movement.observations" class="detail">
                  <strong>Obs:</strong> {{ movement.observations }}
                </div>
              </div>
            </td>
            
            <td class="status-cell">
              <span :class="`status-badge status-${movement.status.toLowerCase()}`">
                {{ getStatusLabel(movement.status) }}
              </span>
            </td>
            
            <td class="actions-cell">
              <div v-if="movement.status === 'PENDING'" class="action-buttons">
                <button 
                  @click="approveMovement(movement.id)"
                  class="btn-approve"
                  title="Aprobar movimiento"
                >
                  ✅
                </button>
                <button 
                  @click="rejectMovement(movement.id)"
                  class="btn-reject"
                  title="Rechazar movimiento"
                >
                  ❌
                </button>
              </div>
              <span v-else class="approved-by">
                Por: {{ movement.approvedBy }}
              </span>
            </td>
          </tr>
        </tbody>
      </table>
      
      <div v-if="filteredMovements.length === 0" class="empty-state">
        <div class="empty-icon">📊</div>
        <h3>No hay movimientos registrados</h3>
        <p>Comienza registrando el primer movimiento de inventario</p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { InventoryMovement, MovementType, MovementStatus } from '~/types/inventory'

const { 
  movements, 
  approveMovement, 
  rejectMovement 
} = useInventory()

const filterType = ref<MovementType | ''>('')
const filterStatus = ref<MovementStatus | ''>('')

const filteredMovements = computed(() => {
  return movements.value.filter(movement => {
    const typeMatch = !filterType.value || movement.type === filterType.value
    const statusMatch = !filterStatus.value || movement.status === filterStatus.value
    return typeMatch && statusMatch
  })
})

const getTypeLabel = (type: MovementType) => {
  const labels = {
    IN: 'Entrada',
    OUT: 'Salida',
    TRANSFER: 'Traslado'
  }
  return labels[type]
}

const getStatusLabel = (status: MovementStatus) => {
  const labels = {
    PENDING: 'Pendiente',
    APPROVED: 'Aprobado',
    REJECTED: 'Rechazado'
  }
  return labels[status]
}

const getReasonLabel = (reason: string) => {
  const labels: Record<string, string> = {
    USO: 'Uso interno',
    DONATION: 'Donación',
    LOSS: 'Pérdida/Daño'
  }
  return labels[reason] || reason
}

const getRowClass = (movement: InventoryMovement) => {
  return {
    'row-pending': movement.status === 'PENDING',
    'row-approved': movement.status === 'APPROVED',
    'row-rejected': movement.status === 'REJECTED'
  }
}

const formatDate = (date: Date) => {
  return new Date(date).toLocaleDateString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric'
  })
}
</script>

<style scoped>
.inventory-kardex {
  background: white;
  border-radius: 0.5rem;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  border: 1px solid #e5e7eb;
}

.kardex-header {
  padding: 1rem;
  border-bottom: 1px solid #e5e7eb;
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

@media (min-width: 640px) {
  .kardex-header {
    flex-direction: row;
    justify-content: space-between;
    align-items: center;
  }
}

.kardex-title {
  font-size: 1.125rem;
  font-weight: 600;
  color: #1f2937;
}

.kardex-filters {
  display: flex;
  gap: 0.5rem;
}

.filter-select {
  padding: 0.5rem 0.75rem;
  border: 1px solid #d1d5db;
  border-radius: 0.375rem;
  font-size: 0.875rem;
}

.kardex-table-container {
  overflow-x: auto;
}

.kardex-table {
  width: 100%;
  border-collapse: collapse;
}

.kardex-table th {
  padding: 0.75rem 1rem;
  background-color: #f9fafb;
  text-align: left;
  font-size: 0.75rem;
  font-weight: 500;
  color: #6b7280;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  border-bottom: 1px solid #e5e7eb;
}

.kardex-table td {
  padding: 0.75rem 1rem;
  white-space: nowrap;
  font-size: 0.875rem;
  color: #1f2937;
  border-bottom: 1px solid #e5e7eb;
}

.kardex-table tbody tr {
  transition: background-color 0.2s;
}

.kardex-table tbody tr:hover {
  background-color: #f9fafb;
}

.row-pending {
  background-color: #fefce8;
}

.row-pending:hover {
  background-color: #fef9c3;
}

.row-approved {
  background-color: #f0fdf4;
}

.row-approved:hover {
  background-color: #dcfce7;
}

.row-rejected {
  background-color: #fef2f2;
}

.row-rejected:hover {
  background-color: #fee2e2;
}

.type-badge {
  display: inline-flex;
  padding: 0.25rem 0.5rem;
  font-size: 0.75rem;
  font-weight: 500;
  border-radius: 9999px;
}

.type-in {
  background-color: #dcfce7;
  color: #166534;
}

.type-out {
  background-color: #fee2e2;
  color: #991b1b;
}

.type-transfer {
  background-color: #dbeafe;
  color: #1e40af;
}

.quantity {
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
  font-weight: 600;
}

.quantity.positive {
  color: #059669;
}

.quantity.negative {
  color: #dc2626;
}

.good-info {
  min-width: 0;
}

.good-name {
  font-weight: 500;
  overflow: hidden;
  text-overflow: ellipsis;
}

.good-code {
  font-size: 0.75rem;
  color: #6b7280;
}

.details {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
  max-width: 20rem;
}

.detail {
  font-size: 0.75rem;
  color: #6b7280;
}

.status-badge {
  display: inline-flex;
  padding: 0.25rem 0.5rem;
  font-size: 0.75rem;
  font-weight: 500;
  border-radius: 9999px;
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
  background-color: #fee2e2;
  color: #991b1b;
}

.action-buttons {
  display: flex;
  gap: 0.25rem;
}

.btn-approve, .btn-reject {
  padding: 0.25rem;
  border: none;
  background: none;
  cursor: pointer;
  border-radius: 0.25rem;
  transition: background-color 0.2s;
}

.btn-approve:hover {
  background-color: rgba(34, 197, 94, 0.2);
}

.btn-reject:hover {
  background-color: rgba(239, 68, 68, 0.2);
}

.approved-by {
  font-size: 0.75rem;
  color: #6b7280;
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

/* Responsive */
@media (max-width: 768px) {
  .kardex-table {
    font-size: 0.75rem;
  }
  
  .kardex-table th,
  .kardex-table td {
    padding: 0.5rem;
  }
}
</style>