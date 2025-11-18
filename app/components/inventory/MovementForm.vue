<template>
  <div v-if="show" class="modal-overlay" @click.self="close">
    <div class="modal-content">
      <div class="modal-header">
        <h3 class="modal-title">
          {{ getFormTitle() }}
        </h3>
        <button @click="close" class="modal-close">
          ✕
        </button>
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
              :disabled="type === 'OUT' && good.quantity === 0"
            >
              {{ good.name }} ({{ good.code }}) - Stock: {{ good.quantity }} {{ good.unit }}
            </option>
          </select>
          <div v-if="selectedGood" class="good-details">
            <div class="detail-item">
              <strong>Categoría:</strong> {{ selectedGood.category }}
            </div>
            <div class="detail-item">
              <strong>Ubicación:</strong> {{ selectedGood.location }}
            </div>
            <div 
              v-if="type === 'OUT' && selectedGood.quantity < form.quantity"
              class="error-message"
            >
              Stock insuficiente. Disponible: {{ selectedGood.quantity }}
            </div>
          </div>
        </div>

        <!-- Cantidad -->
        <div class="form-group">
          <label class="form-label">Cantidad *</label>
          <input
            v-model.number="form.quantity"
            type="number"
            :min="type === 'OUT' ? 1 : 0"
            :max="type === 'OUT' ? selectedGood?.quantity : null"
            required
            class="form-input"
            placeholder="Ingrese la cantidad"
          />
          <div class="input-help">
            {{ selectedGood?.unit || 'unidades' }}
          </div>
        </div>

        <!-- Campos específicos por tipo -->
        <div v-if="type === 'IN'" class="form-group">
          <label class="form-label">Origen *</label>
          <input
            v-model="form.origin"
            type="text"
            required
            class="form-input"
            placeholder="Ej: Donación, Compra, Proveedor..."
          />
        </div>

        <div v-if="type === 'OUT'" class="form-group">
          <label class="form-label">Destino/Responsable *</label>
          <input
            v-model="form.destination"
            type="text"
            required
            class="form-input"
            placeholder="Ej: Nombre de responsable, departamento..."
          />
          
          <label class="form-label">Motivo *</label>
          <select v-model="form.reason" required class="form-select">
            <option value="">Seleccione el motivo</option>
            <option value="USO">Uso interno</option>
            <option value="DONATION">Donación</option>
            <option value="LOSS">Pérdida/Daño</option>
            <option value="OTHER">Otro</option>
          </select>
        </div>

        <div v-if="type === 'TRANSFER'" class="form-group">
          <label class="form-label">Ubicación de Origen *</label>
          <input
            v-model="form.fromLocation"
            type="text"
            required
            class="form-input"
            placeholder="Ubicación actual del bien..."
          />
          
          <label class="form-label">Ubicación de Destino *</label>
          <input
            v-model="form.toLocation"
            type="text"
            required
            class="form-input"
            placeholder="Nueva ubicación del bien..."
          />
        </div>

        <!-- Observaciones -->
        <div class="form-group">
          <label class="form-label">Observaciones</label>
          <textarea
            v-model="form.observations"
            rows="3"
            class="form-textarea"
            placeholder="Observaciones adicionales..."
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
            {{ loading ? 'Registrando...' : 'Registrar Movimiento' }}
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { MovementType, InventoryGood, MovementFormData } from '~/types/inventory'

interface Props {
  show: boolean
  type: MovementType
}

const props = defineProps<Props>()
const emit = defineEmits(['close', 'submit'])

const { goods, createMovement, loading } = useInventory()

const form = ref<MovementFormData>({
  goodId: '',
  quantity: 0,
  origin: '',
  destination: '',
  fromLocation: '',
  toLocation: '',
  reason: '',
  observations: ''
})

const selectedGood = ref<InventoryGood | null>(null)

const availableGoods = computed(() => {
  return goods.value.filter(good => good.status === 'AVAILABLE')
})

const isFormValid = computed(() => {
  if (!form.value.goodId || !form.value.quantity) return false
  
  if (props.type === 'IN' && !form.value.origin) return false
  if (props.type === 'OUT' && (!form.value.destination || !form.value.reason)) return false
  if (props.type === 'TRANSFER' && (!form.value.fromLocation || !form.value.toLocation)) return false
  
  // Validar stock para salidas
  if (props.type === 'OUT' && selectedGood.value) {
    return form.value.quantity <= selectedGood.value.quantity
  }
  
  return true
})

const getFormTitle = () => {
  const titles = {
    IN: 'Registrar Entrada de Inventario',
    OUT: 'Registrar Salida de Inventario',
    TRANSFER: 'Registrar Traslado de Inventario'
  }
  return titles[props.type]
}

const onGoodChange = () => {
  selectedGood.value = goods.value.find(g => g.id === form.value.goodId) || null
  // Si es salida, limitar cantidad máxima al stock disponible
  if (props.type === 'OUT' && selectedGood.value) {
    if (form.value.quantity > selectedGood.value.quantity) {
      form.value.quantity = selectedGood.value.quantity
    }
  }
}

const close = () => {
  if (!loading.value) {
    resetForm()
    emit('close')
  }
}

const resetForm = () => {
  form.value = {
    goodId: '',
    quantity: 0,
    origin: '',
    destination: '',
    fromLocation: '',
    toLocation: '',
    reason: '',
    observations: ''
  }
  selectedGood.value = null
}

const submitForm = async () => {
  if (!isFormValid.value) return
  
  try {
    await createMovement({
      type: props.type,
      ...form.value
    })
    resetForm()
    emit('close')
  } catch (error) {
    // El error ya se maneja en el composable
  }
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
  max-width: 42rem;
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

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.form-label {
  display: block;
  font-size: 0.875rem;
  font-weight: 500;
  color: #374151;
}

.form-input,
.form-select,
.form-textarea {
  width: 100%;
  padding: 0.5rem 0.75rem;
  border: 1px solid #d1d5db;
  border-radius: 0.375rem;
  box-shadow: 0 1px 2px rgba(0, 0, 0, 0.05);
  transition: all 0.2s;
}

.form-input:focus,
.form-select:focus,
.form-textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 2px rgba(59, 130, 246, 0.1);
}

.form-textarea {
  resize: vertical;
  min-height: 5rem;
}

.input-help {
  font-size: 0.875rem;
  color: #6b7280;
}

.good-details {
  padding: 0.75rem;
  background-color: #f9fafb;
  border-radius: 0.375rem;
  font-size: 0.875rem;
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.detail-item {
  color: #6b7280;
}

.error-message {
  color: #dc2626;
  font-size: 0.875rem;
  font-weight: 500;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 0.75rem;
  padding-top: 1rem;
  border-top: 1px solid #e5e7eb;
}

.btn {
  padding: 0.5rem 1rem;
  border-radius: 0.375rem;
  font-weight: 500;
  border: none;
  cursor: pointer;
  transition: all 0.2s;
}

.btn:disabled {
  opacity: 0.5;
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
  background-color: #3b82f6;
  color: white;
}

.btn-primary:hover:not(:disabled) {
  background-color: #2563eb;
}

.loading-spinner {
  display: inline-block;
  width: 1rem;
  height: 1rem;
  border: 2px solid white;
  border-top: 2px solid transparent;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin-right: 0.5rem;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}
</style>