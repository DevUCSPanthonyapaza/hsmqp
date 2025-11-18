<template>
  <div class="action-buttons">
    <div class="buttons-group">
      <button @click="handleEntry" class="btn btn-success">
        <span class="btn-icon">📥</span>
        Nueva Entrada
      </button>
      
      <button @click="handleExit" class="btn btn-danger">
        <span class="btn-icon">📤</span>
        Nueva Salida
      </button>
      
      <button @click="handleTransfer" class="btn btn-warning">
        <span class="btn-icon">🔄</span>
        Nuevo Traslado
      </button>
      
      <button @click="handleNewGood" class="btn btn-primary">
        <span class="btn-icon">➕</span>
        Nuevo Bien
      </button>
    </div>

    <div class="export-section">
      <div class="export-select">
        <label class="export-label">Exportar Reporte:</label>
        <select v-model="selectedExportFormat" class="export-dropdown">
          <option value="excel">Excel (.xlsx)</option>
          <option value="pdf">PDF (.pdf)</option>
        </select>
        <button @click="handleExport" class="btn btn-export">
          <span class="btn-icon">📊</span>
          Exportar
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useInventory } from '~/composables/useInventory'
const inventory = useInventory()

const selectedExportFormat = ref<'excel' | 'pdf'>('excel')

// Métodos corregidos - llamando directamente a las funciones del composable
const handleEntry = () => {
  console.log('Abriendo modal de entrada...')
  inventory.openEntryModal()
}

const handleExit = () => {
  console.log('Abriendo modal de salida...')
  inventory.openExitModal()
}

const handleTransfer = () => {
  console.log('Abriendo modal de traslado...')
  inventory.openTransferModal()
}

const handleNewGood = () => {
  console.log('Abriendo modal de nuevo bien...')
  inventory.openCreateGoodModal()
}

const handleExport = () => {
  inventory.exportReport(selectedExportFormat.value)
}
</script>

<style scoped>
.action-buttons {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 16px;
  margin-bottom: 24px;
  padding: 16px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.buttons-group {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 10px 16px;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
  text-decoration: none;
}

.btn:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.btn-success {
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
  color: white;
}

.btn-danger {
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  color: white;
}

.btn-warning {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
  color: white;
}

.btn-primary {
  background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
  color: white;
}

.btn-export {
  background: linear-gradient(135deg, #8b5cf6 0%, #7c3aed 100%);
  color: white;
}

.btn-icon {
  font-size: 16px;
}

.export-section {
  display: flex;
  align-items: center;
}

.export-select {
  display: flex;
  align-items: center;
  gap: 8px;
}

.export-label {
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  white-space: nowrap;
}

.export-dropdown {
  padding: 8px 12px;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  font-size: 14px;
  background: white;
  cursor: pointer;
}

.export-dropdown:focus {
  outline: none;
  border-color: #8b5cf6;
  box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.1);
}

/* Responsive */
@media (max-width: 768px) {
  .action-buttons {
    flex-direction: column;
    align-items: stretch;
  }
  
  .buttons-group {
    justify-content: center;
  }
  
  .export-section {
    justify-content: center;
  }
  
  .export-select {
    flex-direction: column;
    width: 100%;
  }
  
  .export-dropdown {
    width: 100%;
  }
}

@media (max-width: 640px) {
  .buttons-group {
    flex-direction: column;
    width: 100%;
  }
  
  .btn {
    justify-content: center;
    width: 100%;
  }
}
</style>