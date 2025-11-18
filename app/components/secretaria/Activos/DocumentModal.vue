<template>
  <div 
    v-if="show" 
    class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50"
    @click="$emit('close')"
  >
    <div 
      class="bg-white rounded-xl max-w-4xl w-full max-h-[90vh] overflow-y-auto shadow-2xl"
      @click.stop
    >
      <div class="p-6 border-b border-gray-200">
        <h3 class="text-lg font-semibold text-gray-800 flex items-center gap-2">
          <i class="pi" :class="editingDocument ? 'pi-pencil' : 'pi-plus'"></i>
          {{ editingDocument ? 'Editar' : 'Nuevo' }} Tipo de Documento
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
                  Nombre del Documento *
                </span>
              </label>
              <input 
                type="text" 
                class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:border-blue-500 focus:ring-1 focus:ring-blue-500" 
                v-model="documentForm.name"
                placeholder="Ej: Ficha de Solicitud"
              >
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
                  class="flex-1 border border-gray-300 rounded-lg px-3 py-2 focus:border-blue-500 focus:ring-1 focus:ring-blue-500" 
                  v-model="documentForm.icon"
                  placeholder="📝"
                >
                <div class="w-10 h-10 border border-gray-300 rounded-lg flex items-center justify-center text-lg bg-gray-50">
                  {{ documentForm.icon || '?' }}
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
              class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:border-blue-500 focus:ring-1 focus:ring-blue-500" 
              rows="2" 
              v-model="documentForm.description"
              placeholder="Describa el propósito de este documento..."
            ></textarea>
          </div>

          <!-- Flujo Asociado -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              <span class="flex items-center gap-1">
                <i class="pi pi-sitemap"></i>
                Flujo Asociado *
              </span>
            </label>
            <select 
              v-model="documentForm.flowType" 
              class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:border-blue-500 focus:ring-1 focus:ring-blue-500"
            >
              <option value="">Seleccionar flujo</option>
              <option v-for="flow in flowTypes" :key="flow.id" :value="flow.name">
                {{ flow.name }}
              </option>
            </select>
          </div>
          
          <!-- ✅ SECCIÓN: Selección de Campos Personalizados -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-3">
              <span class="flex items-center gap-1">
                <i class="pi pi-tags"></i>
                Campos Personalizados
              </span>
              <span class="text-xs text-gray-500 font-normal">
                Seleccione los campos que contendrá este documento
              </span>
            </label>
            
            <!-- Búsqueda de Campos -->
            <div class="mb-4">
              <input 
                type="text" 
                v-model="searchField" 
                placeholder="Buscar campos..." 
                class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:border-blue-500 focus:ring-1 focus:ring-blue-500"
              >
            </div>
            
            <!-- Lista de Campos Disponibles -->
            <div class="border border-gray-200 rounded-lg max-h-60 overflow-y-auto">
              <div 
                v-for="field in filteredFields" 
                :key="field.id"
                class="flex items-center gap-3 p-3 border-b border-gray-100 hover:bg-gray-50"
              >
                <input 
                  type="checkbox" 
                  :id="`field-${field.id}`"
                  :value="field.name"
                  v-model="selectedFields"
                  class="rounded border-gray-300 text-blue-600 focus:ring-blue-500"
                >
                <label :for="`field-${field.id}`" class="flex-1 cursor-pointer">
                  <div class="flex justify-between items-center">
                    <div>
                      <span class="font-medium text-gray-800">{{ field.label }}</span>
                      <span class="text-xs text-gray-500 ml-2">({{ field.name }})</span>
                    </div>
                    <div class="flex items-center gap-2">
                      <span :class="[
                        'text-xs px-2 py-1 rounded',
                        field.required ? 'bg-red-100 text-red-800' : 'bg-gray-100 text-gray-600'
                      ]">
                        {{ field.required ? 'Requerido' : 'Opcional' }}
                      </span>
                      <span :class="[
                        'text-xs px-2 py-1 rounded',
                        getFieldTypeClass(field.type)
                      ]">
                        {{ field.type }}
                      </span>
                    </div>
                  </div>
                  <p class="text-xs text-gray-500 mt-1">
                    Usado en: {{ field.usedIn?.length || 0 }} documentos
                  </p>
                </label>
              </div>
              
              <div v-if="filteredFields.length === 0" class="p-4 text-center text-gray-500">
                No hay campos disponibles. 
                <button 
                  type="button" 
                  @click="openFieldModal" 
                  class="text-blue-600 hover:text-blue-800 underline"
                >
                  Crear nuevo campo
                </button>
              </div>
            </div>
            
            <!-- Campos Seleccionados -->
            <div v-if="selectedFields.length > 0" class="mt-4">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Campos seleccionados ({{ selectedFields.length }}):
              </label>
              <div class="flex flex-wrap gap-2">
                <span 
                  v-for="fieldName in selectedFields" 
                  :key="fieldName"
                  class="inline-flex items-center gap-2 bg-blue-100 text-blue-800 text-sm px-3 py-1 rounded-full"
                >
                  {{ getFieldLabel(fieldName) }}
                  <button 
                    type="button"
                    @click="removeSelectedField(fieldName)" 
                    class="text-blue-600 hover:text-blue-800"
                  >
                    <i class="pi pi-times text-xs"></i>
                  </button>
                </span>
              </div>
            </div>
          </div>
          
          <!-- Anexos Requeridos -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-3">
              <span class="flex items-center gap-1">
                <i class="pi pi-paperclip"></i>
                Anexos Requeridos
              </span>
              <span class="text-xs text-gray-500 font-normal">Defina los documentos adjuntos necesarios</span>
            </label>
            <div class="space-y-3">
              <div 
                v-for="(attachment, index) in documentForm.anexos_configuracion" 
                :key="index"
                class="flex gap-3 items-start p-3 border border-gray-200 rounded-lg bg-gray-50"
              >
                <div class="flex-1 grid grid-cols-1 md:grid-cols-2 gap-3">
                  <div>
                    <label class="block text-xs text-gray-600 mb-1">Nombre del Anexo *</label>
                    <input 
                      type="text" 
                      v-model="attachment.name" 
                      placeholder="Ej: DNI Frontal" 
                      class="w-full border border-gray-300 rounded px-3 py-2 text-sm focus:border-blue-500 focus:ring-1 focus:ring-blue-500"
                    >
                  </div>
                  <div class="flex items-center gap-3">
                    <label class="flex items-center gap-2 text-xs text-gray-600">
                      <input 
                        type="checkbox" 
                        v-model="attachment.required" 
                        class="rounded border-gray-300 text-blue-600 focus:ring-blue-500"
                      >
                      Requerido
                    </label>
                  </div>
                </div>
                <button 
                  type="button"
                  @click="$emit('remove-attachment', index)" 
                  class="text-red-600 hover:text-red-800 p-1 rounded hover:bg-red-50 transition-colors mt-2 flex-shrink-0"
                >
                  <i class="pi pi-trash"></i>
                </button>
              </div>
              
              <button 
                type="button"
                @click="$emit('add-attachment')" 
                class="text-blue-600 hover:text-blue-800 text-sm flex items-center gap-2 px-3 py-2 border border-dashed border-gray-300 rounded-lg hover:border-blue-400 transition-colors w-full justify-center"
              >
                <i class="pi pi-plus"></i>
                Agregar anexo
              </button>
            </div>
          </div>
        </div>
        
        <div class="flex justify-end gap-3 mt-8 pt-6 border-t border-gray-200">
          <button 
            type="button"
            @click="$emit('close')" 
            class="border border-gray-300 hover:bg-gray-50 text-gray-700 px-6 py-2 rounded-lg transition-colors"
          >
            Cancelar
          </button>
          <button 
            type="button"
            @click="handleSave" 
            class="bg-blue-600 hover:bg-blue-700 text-white px-6 py-2 rounded-lg transition-colors flex items-center gap-2 shadow-md"
          >
            <i class="pi" :class="editingDocument ? 'pi-check' : 'pi-plus'"></i>
            {{ editingDocument ? 'Actualizar' : 'Crear' }} Documento
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'

// ✅ CORREGIDO: Props con valores por defecto
const props = defineProps({
  show: Boolean,
  editingDocument: {
    type: Object,
    default: null
  },
  documentForm: {
    type: Object,
    default: () => ({})
  },
  flowTypes: {
    type: Array,
    default: () => []
  },
  customFields: {
    type: Array,
    default: () => []
  }
})

const emit = defineEmits([
  'close', 
  'save', 
  'add-attachment', 
  'remove-attachment',
  'open-field-modal'
])

const searchField = ref('')
// ✅ CORREGIDO: Inicializar como array vacío
const selectedFields = ref([])

// ✅ CORREGIDO: Watch seguro con verificación
watch(() => props.editingDocument, (newDoc) => {
  console.log('🔄 Watch ejecutado - editingDocument:', newDoc)
  
  if (newDoc && Array.isArray(newDoc.fields)) {
    selectedFields.value = [...newDoc.fields]
    console.log('📝 Campos cargados del documento:', selectedFields.value)
  } else {
    selectedFields.value = []
    console.log('📝 Sin campos previos, inicializando array vacío')
  }
}, { 
  immediate: true,
  deep: true 
})

// ✅ CORREGIDO: Computed seguro
const filteredFields = computed(() => {
  if (!Array.isArray(props.customFields)) {
    console.warn('⚠️ customFields no es un array:', props.customFields)
    return []
  }
  
  const filtered = props.customFields.filter(field => {
    const searchTerm = searchField.value.toLowerCase()
    return (
      field.label?.toLowerCase().includes(searchTerm) ||
      field.name?.toLowerCase().includes(searchTerm)
    )
  })
  
  console.log('🔍 Campos filtrados:', filtered.length)
  return filtered
})

// ✅ CORREGIDO: Método seguro
const getFieldLabel = (fieldName) => {
  if (!Array.isArray(props.customFields)) return fieldName
  
  const field = props.customFields.find(f => f.name === fieldName)
  return field?.label || fieldName
}

// ✅ CORREGIDO: Clase CSS para tipos de campo
const getFieldTypeClass = (type) => {
  const classes = {
    'text': 'bg-blue-100 text-blue-800',
    'number': 'bg-green-100 text-green-800',
    'date': 'bg-purple-100 text-purple-800',
    'select': 'bg-orange-100 text-orange-800'
  }
  return classes[type] || 'bg-gray-100 text-gray-600'
}

// ✅ CORREGIDO: Remover campo seleccionado
const removeSelectedField = (fieldName) => {
  if (Array.isArray(selectedFields.value)) {
    selectedFields.value = selectedFields.value.filter(f => f !== fieldName)
    console.log('🗑️ Campo removido:', fieldName, 'Campos actuales:', selectedFields.value)
  }
}

// ✅ CORREGIDO: Abrir modal para crear nuevo campo
const openFieldModal = () => {
  console.log('📝 Abriendo modal de campos')
  emit('open-field-modal')
}

// ✅ CORREGIDO: Guardar documento con validación robusta
const handleSave = () => {
  console.log('💾 Guardando documento...')
  console.log('📝 Campos seleccionados:', selectedFields.value)
  console.log('📋 Datos del formulario:', props.documentForm)

  // Validaciones
  if (!props.documentForm.name?.trim()) {
    alert('El nombre del documento es requerido')
    return
  }
  
  if (!props.documentForm.description?.trim()) {
    alert('La descripción es requerida')
    return
  }
  
  if (!props.documentForm.flowType) {
    alert('Seleccione un flujo asociado')
    return
  }

  // ✅ Asegurar que selectedFields es un array
  const camposSeleccionados = Array.isArray(selectedFields.value) ? [...selectedFields.value] : []

  const documentData = {
    ...props.documentForm,
    fields: camposSeleccionados // ✅ Campos seleccionados
  }

  console.log('📤 Enviando datos al padre:', documentData)
  emit('save', documentData)
}

// ✅ CORREGIDO: Inicialización en mounted para debugging
onMounted(() => {
  console.log('🚀 DocumentModal montado')
  console.log('📋 Props recibidos:', {
    show: props.show,
    editingDocument: props.editingDocument,
    documentForm: props.documentForm,
    customFields: props.customFields?.length || 0
  })
  console.log('🏷️ selectedFields inicial:', selectedFields.value)
})
</script>