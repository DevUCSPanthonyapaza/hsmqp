<template>
  <div v-if="show" class="modal-overlay" @click.self="close">
    <div class="modal-content">
      <div class="modal-header">
        <h3 class="modal-title">
          {{ mode === 'create' ? 'Crear Nuevo Bien' : 'Editar Bien' }}
        </h3>
        <button @click="close" class="modal-close">✕</button>
      </div>

      <form @submit.prevent="submitForm" class="modal-body">
        <div class="form-grid">
          <!-- Código -->
          <div class="form-group">
            <label class="form-label">Código *</label>
            <input
              v-model="form.codigo"
              type="text"
              required
              class="form-input"
              placeholder="Ej: SILLA-001"
              :readonly="mode === 'edit'"
            />
          </div>

          <!-- Nombre -->
          <div class="form-group">
            <label class="form-label">Nombre *</label>
            <input
              v-model="form.nombre"
              type="text"
              required
              class="form-input"
              placeholder="Nombre del bien"
            />
          </div>

          <!-- Tipo de Inventario -->
          <div class="form-group">
            <label class="form-label">Tipo de Inventario</label>
            <select v-model="form.tipo_inventario_id" class="form-select">
              <option value="">Seleccionar tipo</option>
              <option 
                v-for="tipo in tipos" 
                :key="tipo.id" 
                :value="tipo.id"
              >
                {{ tipo.nombre }}
              </option>
            </select>
          </div>

          <!-- Categoría -->
          <div class="form-group">
            <label class="form-label">Categoría</label>
            <select v-model="form.categoria_inventario_id" class="form-select">
              <option value="">Seleccionar categoría</option>
              <option 
                v-for="categoria in categories" 
                :key="categoria.id" 
                :value="categoria.id"
              >
                {{ categoria.nombre }}
              </option>
            </select>
          </div>

          <!-- Unidad de Medida -->
          <div class="form-group">
            <label class="form-label">Unidad de Medida</label>
            <select v-model="form.unidad_medida_id" class="form-select">
              <option value="">Seleccionar unidad</option>
              <option 
                v-for="unidad in unidades" 
                :key="unidad.id" 
                :value="unidad.id"
              >
                {{ unidad.nombre }} ({{ unidad.abreviatura }})
              </option>
            </select>
          </div>

          <!-- Ubicación -->
          <div class="form-group">
            <label class="form-label">Ubicación</label>
            <select v-model="form.ubicacion_id" class="form-select">
              <option value="">Seleccionar ubicación</option>
              <option 
                v-for="ubicacion in ubicaciones" 
                :key="ubicacion.id" 
                :value="ubicacion.id"
              >
                {{ ubicacion.nombre }}
              </option>
            </select>
          </div>

          <!-- Stock Mínimo -->
          <div class="form-group">
            <label class="form-label">Stock Mínimo *</label>
            <input
              v-model.number="form.stock_minimo"
              type="number"
              min="0"
              step="0.01"
              required
              class="form-input"
              placeholder="0"
            />
          </div>

          <!-- Stock Máximo -->
          <div class="form-group">
            <label class="form-label">Stock Máximo *</label>
            <input
              v-model.number="form.stock_maximo"
              type="number"
              min="0"
              step="0.01"
              required
              class="form-input"
              placeholder="0"
            />
          </div>

          <!-- Stock Actual -->
          <div class="form-group">
            <label class="form-label">Stock Actual *</label>
            <input
              v-model.number="form.stock_actual"
              type="number"
              min="0"
              step="0.01"
              required
              class="form-input"
              placeholder="0"
            />
          </div>

          <!-- Precio Unitario -->
          <div class="form-group">
            <label class="form-label">Precio Unitario *</label>
            <input
              v-model.number="form.precio_unitario"
              type="number"
              min="0"
              step="0.01"
              required
              class="form-input"
              placeholder="0.00"
            />
          </div>

          <!-- Descripción -->
          <div class="form-group full-width">
            <label class="form-label">Descripción</label>
            <textarea
              v-model="form.descripcion"
              rows="3"
              class="form-textarea"
              placeholder="Descripción detallada del bien..."
            />
          </div>

          <!-- Observaciones -->
          <div class="form-group full-width">
            <label class="form-label">Observaciones</label>
            <textarea
              v-model="form.observaciones"
              rows="2"
              class="form-textarea"
              placeholder="Observaciones adicionales..."
            />
          </div>
        </div>

        <!-- Mensajes de validación -->
        <div v-if="validationErrors.length > 0" class="validation-errors">
          <div class="error-message" v-for="error in validationErrors" :key="error">
            {{ error }}
          </div>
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
            {{ loading ? 'Guardando...' : (mode === 'create' ? 'Crear Bien' : 'Actualizar Bien') }}
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { InventoryGood } from '~/shared/types/inventory'

interface Props {
  show: boolean
  good: InventoryGood | null
  mode: 'create' | 'edit'
  loading?: boolean
  categories?: any[]
  tipos?: any[]
  unidades?: any[]
  ubicaciones?: any[]
}

const props = defineProps<Props>()
const emit = defineEmits(['close', 'save'])

// Formulario actualizado con todos los campos requeridos por el endpoint
const form = ref({
  codigo: '',
  nombre: '',
  descripcion: '',
  tipo_inventario_id: '',
  categoria_inventario_id: '',
  unidad_medida_id: '',
  ubicacion_id: '',
  stock_minimo: 0,
  stock_maximo: 0,
  stock_actual: 0,
  precio_unitario: 0,
  observaciones: ''
})

// Validaciones del formulario
const isFormValid = computed(() => {
  return form.value.codigo && 
         form.value.nombre && 
         form.value.stock_minimo >= 0 &&
         form.value.stock_maximo >= 0 &&
         form.value.stock_actual >= 0 &&
         form.value.precio_unitario >= 0
})

// Validaciones adicionales
const validationErrors = computed(() => {
  const errors: string[] = []
  
  if (form.value.stock_maximo < form.value.stock_minimo) {
    errors.push('El stock máximo debe ser mayor o igual al stock mínimo')
  }
  
  if (form.value.stock_actual < form.value.stock_minimo || form.value.stock_actual > form.value.stock_maximo) {
    errors.push('El stock actual debe estar entre el stock mínimo y máximo')
  }
  
  return errors
})

const close = () => {
  if (!props.loading) {
    resetForm()
    emit('close')
  }
}

const submitForm = () => {
  if (isFormValid.value && validationErrors.value.length === 0) {
    // Preparar datos para enviar al endpoint
    const formData = {
      ...form.value,
      // Asegurar que los valores numéricos sean números
      stock_minimo: Number(form.value.stock_minimo),
      stock_maximo: Number(form.value.stock_maximo),
      stock_actual: Number(form.value.stock_actual),
      precio_unitario: Number(form.value.precio_unitario),
      // Convertir strings vacíos a null para campos opcionales
      descripcion: form.value.descripcion || null,
      observaciones: form.value.observaciones || null,
      tipo_inventario_id: form.value.tipo_inventario_id || null,
      categoria_inventario_id: form.value.categoria_inventario_id || null,
      unidad_medida_id: form.value.unidad_medida_id || null,
      ubicacion_id: form.value.ubicacion_id || null
    }
    
    emit('save', formData)
  }
}

const resetForm = () => {
  form.value = {
    codigo: '',
    nombre: '',
    descripcion: '',
    tipo_inventario_id: '',
    categoria_inventario_id: '',
    unidad_medida_id: '',
    ubicacion_id: '',
    stock_minimo: 0,
    stock_maximo: 0,
    stock_actual: 0,
    precio_unitario: 0,
    observaciones: ''
  }
}

// Cargar datos cuando se abre el modal en modo edición
watch(() => props.show, (newVal) => {
  if (newVal && props.mode === 'edit' && props.good) {
    form.value = {
      codigo: props.good.codigo,
      nombre: props.good.nombre,
      descripcion: props.good.descripcion || '',
      tipo_inventario_id: props.good.tipo_inventario_id || '',
      categoria_inventario_id: props.good.categoria_inventario_id || '',
      unidad_medida_id: props.good.unidad_medida_id || '',
      ubicacion_id: props.good.ubicacion_id || '',
      stock_minimo: props.good.stock_minimo,
      stock_maximo: props.good.stock_maximo,
      stock_actual: props.good.stock_actual,
      precio_unitario: props.good.precio_unitario,
      observaciones: props.good.observaciones || ''
    }
  } else if (newVal && props.mode === 'create') {
    resetForm()
    // Generar código automático para nuevo bien
    form.value.codigo = `BIEN-${Date.now().toString().slice(-6)}`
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
  max-width: 700px;
  max-height: 90vh;
  overflow: hidden;
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 24px;
  border-bottom: 1px solid #e5e7eb;
}

.modal-title {
  font-size: 18px;
  font-weight: 600;
  color: #111827;
  margin: 0;
}

.modal-close {
  padding: 8px;
  border: none;
  background: none;
  cursor: pointer;
  border-radius: 4px;
  color: #6b7280;
  font-size: 18px;
}

.modal-close:hover {
  background-color: #f3f4f6;
  color: #374151;
}

.modal-body {
  padding: 24px;
  overflow-y: auto;
}

.form-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
  margin-bottom: 24px;
}

.form-group {
  display: flex;
  flex-direction: column;
}

.form-group.full-width {
  grid-column: 1 / -1;
}

.form-label {
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  margin-bottom: 4px;
}

.form-input,
.form-select,
.form-textarea {
  padding: 8px 12px;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  font-size: 14px;
  transition: all 0.2s ease;
}

.form-input:focus,
.form-select:focus,
.form-textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.form-input:readonly {
  background-color: #f9fafb;
  color: #6b7280;
  cursor: not-allowed;
}

.form-textarea {
  resize: vertical;
  min-height: 80px;
}

.validation-errors {
  margin-bottom: 16px;
  padding: 12px;
  background-color: #fef2f2;
  border: 1px solid #fecaca;
  border-radius: 6px;
}

.error-message {
  color: #dc2626;
  font-size: 14px;
  margin-bottom: 4px;
}

.error-message:last-child {
  margin-bottom: 0;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  padding-top: 24px;
  border-top: 1px solid #e5e7eb;
}

.btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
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
  background-color: #3b82f6;
  color: white;
}

.btn-primary:hover:not(:disabled) {
  background-color: #2563eb;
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
@media (max-width: 768px) {
  .form-grid {
    grid-template-columns: 1fr;
  }
  
  .modal-content {
    margin: 16px;
    max-width: 100%;
  }
  
  .modal-header,
  .modal-body {
    padding: 16px;
  }
  
  .form-actions {
    flex-direction: column;
  }
  
  .btn {
    width: 100%;
    justify-content: center;
  }
}
</style>