<template>
  <div 
    v-if="show" 
    class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50"
    @click="closeModal"
  >
    <div 
      class="bg-white rounded-xl max-w-2xl w-full max-h-[90vh] overflow-y-auto shadow-2xl"
      @click.stop
    >
      <div class="p-6 border-b border-gray-200">
        <h3 class="text-lg font-semibold text-gray-800 flex items-center gap-2">
          <i class="pi" :class="editingFlow ? 'pi-pencil' : 'pi-plus'"></i>
          {{ editingFlow ? 'Editar' : 'Nuevo' }} Tipo de Flujo
        </h3>
      </div>
      
      <div class="p-6">
        <div class="space-y-6">
          <!-- Información Básica -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                <span class="flex items-center gap-1">
                  <i class="pi pi-tag"></i>
                  Nombre del Flujo *
                </span>
              </label>
              <input 
                type="text" 
                class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:border-purple-500 focus:ring-1 focus:ring-purple-500" 
                v-model="localForm.name"
                placeholder="Ej: Ingreso de Hermanos"
              >
              <p v-if="!localForm.name && formSubmitted" class="text-red-500 text-xs mt-1">
                El nombre es requerido
              </p>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                <span class="flex items-center gap-1">
                  <i class="pi pi-image"></i>
                  Icono
                </span>
              </label>
              <div class="flex gap-2">
                <input 
                  type="text" 
                  class="flex-1 border border-gray-300 rounded-lg px-3 py-2 focus:border-purple-500 focus:ring-1 focus:ring-purple-500" 
                  v-model="localForm.icon"
                  placeholder="🤵"
                >
                <div class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-lg bg-gray-50">
                  {{ localForm.icon || '?' }}
                </div>
              </div>
            </div>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              <span class="flex items-center gap-1">
                <i class="pi pi-align-left"></i>
                Descripción *
              </span>
            </label>
            <textarea 
              class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:border-purple-500 focus:ring-1 focus:ring-purple-500" 
              rows="2" 
              v-model="localForm.description"
              placeholder="Describa el propósito de este flujo..."
            ></textarea>
            <p v-if="!localForm.description && formSubmitted" class="text-red-500 text-xs mt-1">
              La descripción es requerida
            </p>
          </div>
          
          <!-- Estado Activo/Inactivo -->
          <div>
            <label class="flex items-center justify-between p-3 border border-gray-200 rounded-lg hover:bg-gray-50 cursor-pointer">
              <div>
                <span class="text-sm font-medium text-gray-700">Flujo Activo</span>
                <p class="text-xs text-gray-500">El flujo estará disponible para su uso</p>
              </div>
              <input 
                type="checkbox" 
                v-model="localForm.active" 
                class="rounded border-gray-300 text-purple-600 focus:ring-purple-500"
              >
            </label>
          </div>
          
          <!-- Secuencia del Flujo -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-3">
              <span class="flex items-center gap-1">
                <i class="pi pi-list"></i>
                Secuencia del Flujo *
              </span>
              <span class="text-xs text-gray-500 font-normal">Defina los pasos del proceso en orden</span>
            </label>
            <div class="space-y-3">
              <div 
                v-for="(step, index) in localForm.sequence" 
                :key="index"
                class="flex gap-3 items-start p-3 border border-gray-200 rounded-lg bg-gray-50"
              >
                <span class="w-6 h-6 bg-purple-100 text-purple-600 rounded-full text-xs flex items-center justify-center font-medium mt-2 flex-shrink-0">
                  {{ index + 1 }}
                </span>
                <div class="flex-1 grid grid-cols-1 md:grid-cols-2 gap-3">
                  <div>
                    <label class="block text-xs text-gray-600 mb-1">Nombre del paso *</label>
                    <input 
                      type="text" 
                      v-model="step.name" 
                      placeholder="Ej: Ficha de Solicitud" 
                      class="w-full border border-gray-300 rounded px-3 py-2 text-sm focus:border-purple-500 focus:ring-1 focus:ring-purple-500"
                    >
                  </div>
                  <div>
                    <label class="block text-xs text-gray-600 mb-1">Rol responsable *</label>
                    <select 
                      v-model="step.role" 
                      class="w-full border border-gray-300 rounded px-3 py-2 text-sm focus:border-purple-500 focus:ring-1 focus:ring-purple-500"
                    >
                      <option value="">Seleccionar rol</option>
                      <option v-for="role in availableRoles" :key="role" :value="role">{{ role }}</option>
                    </select>
                  </div>
                </div>
                <button 
                  @click="removeStep(index)" 
                  class="text-red-600 hover:text-red-800 p-1 rounded hover:bg-red-50 transition-colors mt-2 flex-shrink-0"
                  :disabled="localForm.sequence.length <= 1"
                  :class="{'opacity-50 cursor-not-allowed': localForm.sequence.length <= 1}"
                >
                  <i class="pi pi-trash"></i>
                </button>
              </div>
              
              <button 
                @click="addStep" 
                class="text-purple-600 hover:text-purple-800 text-sm flex items-center gap-2 px-3 py-2 border border-dashed border-gray-300 rounded-lg hover:border-purple-400 transition-colors w-full justify-center"
              >
                <i class="pi pi-plus"></i>
                Agregar paso
              </button>
            </div>
            <p v-if="localForm.sequence.some(s => !s.name || !s.role) && formSubmitted" class="text-red-500 text-xs mt-1">
              Complete todos los campos de la secuencia
            </p>
          </div>
        </div>
        
        <div class="flex justify-end gap-3 mt-8 pt-6 border-t border-gray-200">
          <button 
            @click="closeModal" 
            class="border border-gray-300 hover:bg-gray-50 text-gray-700 px-6 py-2 rounded-lg transition-colors"
          >
            Cancelar
          </button>
          <button 
            @click="guardarFlujo" 
            class="bg-purple-600 hover:bg-purple-700 text-white px-6 py-2 rounded-lg transition-colors flex items-center gap-2 shadow-md"
          >
            <i class="pi" :class="editingFlow ? 'pi-check' : 'pi-plus'"></i>
            {{ editingFlow ? 'Actualizar' : 'Crear' }} Flujo
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'

const props = defineProps({
  show: Boolean,
  editingFlow: Object,
  flowForm: Object,
  availableRoles: Array,
  formSubmitted: Boolean
})

const emit = defineEmits(['close', 'save'])

// Reactive form data
const localForm = reactive({
  name: '',
  description: '',
  icon: '📋',
  active: true,
  sequence: []
})

// CORRECCIÓN: Watch mejorado para props
watch(() => props.show, (newVal) => {
  if (newVal) {
    // Resetear form cuando se abre el modal
    Object.assign(localForm, {
      name: props.editingFlow?.name || props.flowForm?.name || '',
      description: props.editingFlow?.description || props.flowForm?.description || '',
      icon: props.editingFlow?.icon || props.flowForm?.icon || '📋',
      active: props.editingFlow?.active ?? props.flowForm?.active ?? true,
      sequence: props.editingFlow?.sequence 
        ? [...props.editingFlow.sequence] 
        : props.flowForm?.sequence 
          ? [...props.flowForm.sequence] 
          : []
    });
    
    console.log('Form inicializado:', localForm);
  }
}, { immediate: true })

// Métodos
const addStep = () => {
  localForm.sequence.push({ name: '', role: '', duracion_estimada_dias: 7 })
}

const removeStep = (index) => {
  if (localForm.sequence.length > 1) {
    localForm.sequence.splice(index, 1)
  }
}

const closeModal = () => {
  emit('close')
}

const guardarFlujo = () => {
  console.log('Guardando flujo:', localForm);
  
  // Validaciones
  if (!localForm.name?.trim()) {
    alert('El nombre del flujo es requerido');
    return;
  }

  if (!localForm.description?.trim()) {
    alert('La descripción del flujo es requerida');
    return;
  }

  if (localForm.sequence.length === 0) {
    alert('Debe agregar al menos un paso a la secuencia');
    return;
  }

  // Validar pasos
  const pasosIncompletos = localForm.sequence.filter(step => 
    !step.name?.trim() || !step.role
  );
  
  if (pasosIncompletos.length > 0) {
    alert('Complete todos los campos de la secuencia del flujo');
    return;
  }

  // Emitir datos
  emit('save', {
    name: localForm.name.trim(),
    description: localForm.description.trim(),
    icon: localForm.icon,
    active: localForm.active,
    sequence: localForm.sequence.map(step => ({
      name: step.name.trim(),
      role: step.role,
      duracion_estimada_dias: step.duracion_estimada_dias || 7
    }))
  });
}
</script>