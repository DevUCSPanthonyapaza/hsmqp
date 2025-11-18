<template>
  <div v-if="show" class="modal-overlay" @click.self="close">
    <div class="modal-content">
      <div class="modal-header">
        <h3 class="modal-title">📥 Registrar Entrada de Inventario</h3>
        <button @click="close" class="modal-close">✕</button>
      </div>

      <form @submit.prevent="submitForm" class="modal-body">
        <!-- Selección de Bien -->
        <div class="form-group">
          <label class="form-label">Seleccionar Bien *</label>
          <select 
            v-model="form.goodId" 
            required
            class="form-select"
            @change="onGoodChange"
          >
            <option value="">Seleccione un bien</option>
            <option 
              v-for="good in availableGoods" 
              :key="good.id" 
              :value="good.id"
            >
              {{ good.name }} ({{ good.code }}) - Stock: {{ good.quantity }} {{ good.unit }}
            </option>
          </select>
          <div v-if="selectedGood" class="good-details">
            <div class="detail-item">
              <strong>Categoría:</strong> {{ selectedGood.category }}
            </div>
            <div class="detail-item">
              <strong>Ubicación actual:</strong> {{ selectedGood.location }}
            </div>
          </div>
        </div>

        <!-- Cantidad -->
        <div class="form-group">
          <label class="form-label">Cantidad a Ingresar *</label>
          <input
            v-model.number="form.quantity"
            type="number"
            min="1"
            required
            class="form-input"
            placeholder="Ingrese la cantidad"
          />
          <div class="input-help">
            {{ selectedGood?.unit || 'unidades' }}
          </div>
        </div>

        <!-- Origen -->
        <div class="form-group">
          <label class="form-label">Origen *</label>
          <select v-model="form.origin" required class="form-select">
            <option value="">Seleccionar origen</option>
            <option value="COMPRA">Compra</option>
            <option value="DONACION">Donación</option>
            <option value="DEVOLUCION">Devolución</option>
            <option value="PRODUCCION">Producción propia</option>
            <option value="OTRO">Otro</option>
          </select>
        </div>

        <!-- Detalles del Origen -->
        <div class="form-group">
          <label class="form-label">Detalles del Origen *</label>
          <input
            v-model="form.originDetails"
            type="text"
            required
            class="form-input"
            placeholder="Ej: Proveedor XYZ, Donante Juan Pérez..."
          />
        </div>

        <!-- Ubicación de Almacenamiento -->
        <div class="form-group">
          <label class="form-label">Ubicación de Almacenamiento *</label>
          <input
            v-model="form.storageLocation"
            type="text"
            required
            class="form-input"
            placeholder="Ej: Almacén principal, Estante A..."
          />
        </div>

        <!-- Observaciones -->
        <div class="form-group">
          <label class="form-label">Observaciones</label>
          <textarea
            v-model="form.observations"
            rows="3"
            class="form-textarea"
            placeholder="Observaciones adicionales sobre la entrada..."
          />
        </div>

        <div class="form-actions">
          <button
            type="button"
            @click="close"
            class="btn btn-secondary"
            :disabled="loading"
          >
            Cancelar
          </button>
          <button
            type="submit"
            class="btn btn-primary"
            :disabled="loading || !isFormValid"
          >
            <span v-if="loading" class="loading-spinner"></span>
            {{ loading ? 'Registrando...' : 'Registrar Entrada' }}
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { InventoryGood } from '~/types/inventory'

interface Props {
  show: boolean
  loading?: boolean
}

const props = defineProps<Props>()
const emit = defineEmits(['close', 'save'])

const { goods, createMovement } = useInventory()

const form = ref({
  goodId: '',
  quantity: 0,
  origin: '',
  originDetails: '',
  storageLocation: ''
})

const selectedGood = ref<InventoryGood | null>(null)

const availableGoods = computed(() => {
  return goods.value.filter(good => good.status === 'AVAILABLE')
})

const isFormValid = computed(() => {
  return form.value.goodId && 
         form.value.quantity > 0 &&
         form.value.origin &&
         form.value.originDetails &&
         form.value.storageLocation
})

const onGoodChange = () => {
  selectedGood.value = goods.value.find(g => g.id === form.value.goodId) || null
  // Si hay un bien seleccionado, sugerir su ubicación actual
  if (selectedGood.value && !form.value.storageLocation) {
    form.value.storageLocation = selectedGood.value.location
  }
}

const close = () => {
  if (!props.loading) {
    resetForm()
    emit('close')
  }
}

const submitForm = async () => {
  if (!isFormValid.value) return
  
  try {
    await createMovement({
      type: 'IN',
      goodId: form.value.goodId,
      quantity: form.value.quantity,
      origin: `${form.value.origin} - ${form.value.originDetails}`,
      destination: form.value.storageLocation,
      observations: form.value.observations
    })
    resetForm()
  } catch (error) {
    // El error ya se maneja en el composable
  }
}

const resetForm = () => {
  form.value = {
    goodId: '',
    quantity: 0,
    origin: '',
    originDetails: '',
    storageLocation: ''
  }
  selectedGood.value = null
}

// Resetear formulario cuando se abre
watch(() => props.show, (newVal) => {
  if (newVal) {
    resetForm()
  }
})
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 16px;
  z-index: 50;
}

.modal-content {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
  width: 100%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  border-bottom: 1px solid #e5e7eb;
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
}

.modal-title {
  font-size: 18px;
  font-weight: 600;
  color: white;
  margin: 0;
}

.modal-close {
  padding: 6px;
  border: none;
  background: rgba(255, 255, 255, 0.2);
  cursor: pointer;
  border-radius: 4px;
  color: white;
  font-size: 16px;
}

.modal-close:hover {
  background: rgba(255, 255, 255, 0.3);
}

.modal-body {
  padding: 20px;
  overflow-y: auto;
}

.form-group {
  margin-bottom: 16px;
}

.form-label {
  display: block;
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  margin-bottom: 6px;
}

.form-input,
.form-select,
.form-textarea {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  font-size: 14px;
  transition: all 0.2s ease;
  box-sizing: border-box;
}

.form-input:focus,
.form-select:focus,
.form-textarea:focus {
  outline: none;
  border-color: #10b981;
  box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
}

.form-textarea {
  resize: vertical;
  min-height: 80px;
}

.input-help {
  font-size: 12px;
  color: #6b7280;
  margin-top: 4px;
}

.good-details {
  background-color: #f0fdf4;
  border: 1px solid #bbf7d0;
  border-radius: 6px;
  padding: 12px;
  margin-top: 8px;
}

.detail-item {
  font-size: 12px;
  color: #065f46;
  margin-bottom: 4px;
}

.detail-item:last-child {
  margin-bottom: 0;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  padding-top: 20px;
  border-top: 1px solid #e5e7eb;
  margin-top: 20px;
}

.btn {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 10px 16px;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.btn-secondary {
  background-color: #6b7280;
  color: white;
}

.btn-secondary:hover:not(:disabled) {
  background-color: #4b5563;
}

.btn-primary {
  background-color: #10b981;
  color: white;
}

.btn-primary:hover:not(:disabled) {
  background-color: #059669;
}

.loading-spinner {
  display: inline-block;
  width: 16px;
  height: 16px;
  border: 2px solid transparent;
  border-top: 2px solid currentColor;
  border-radius: 50%;
  animation: spin 1s linear infinite;
}

@keyframes spin {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}

/* Responsive */
@media (max-width: 640px) {
  .modal-content {
    margin: 16px;
  }
  
  .modal-header,
  .modal-body {
    padding: 16px;
  }
  
  .form-actions {
    flex-direction: column;
  }
  
  .btn {
    justify-content: center;
  }
}
</style>