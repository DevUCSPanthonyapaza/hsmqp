<template>
  <div v-if="show" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
    <div class="bg-white rounded-xl shadow-2xl w-full max-w-2xl mx-4 max-h-[90vh] overflow-y-auto">
      <!-- Header -->
      <div class="bg-gradient-to-r from-green-500 to-green-600 p-6 rounded-t-xl">
        <div class="flex justify-between items-center">
          <h2 class="text-2xl font-bold text-white flex items-center gap-3">
            <i class="pi pi-tag"></i>
            {{ editingField ? 'Editar Campo' : 'Nuevo Campo Personalizado' }}
          </h2>
          <button @click="$emit('close')" class="text-white hover:text-green-200 text-xl">
            <i class="pi pi-times"></i>
          </button>
        </div>
      </div>

      <!-- Form -->
      <div class="p-6 space-y-6">
        <!-- Información Básica -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Nombre del Campo *
            </label>
            <input
              type="text"
              v-model="localFieldForm.name"
              class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:border-green-500 focus:ring-1 focus:ring-green-500"
              placeholder="Ej: nombre_completo"
              :class="{ 'border-red-500': formSubmitted && !localFieldForm.name }"
            >
            <p class="text-xs text-gray-500 mt-1">Nombre interno del campo (sin espacios)</p>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Etiqueta del Campo *
            </label>
            <input
              type="text"
              v-model="localFieldForm.label"
              class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:border-green-500 focus:ring-1 focus:ring-green-500"
              placeholder="Ej: Nombre Completo"
              :class="{ 'border-red-500': formSubmitted && !localFieldForm.label }"
            >
            <p class="text-xs text-gray-500 mt-1">Nombre visible para los usuarios</p>
          </div>
        </div>

        <!-- Tipo y Requerido -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Tipo de Campo *
            </label>
            <select
              v-model="localFieldForm.type"
              class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:border-green-500 focus:ring-1 focus:ring-green-500"
            >
              <option value="text">Texto</option>
              <option value="number">Número</option>
              <option value="currency">Moneda</option>
              <option value="date">Fecha</option>
              <option value="select">Selección</option>
              <option value="textarea">Área de Texto</option>
              <option value="email">Email</option>
              <option value="phone">Teléfono</option>
            </select>
          </div>

          <div class="flex items-center">
            <label class="flex items-center space-x-3 cursor-pointer">
              <input
                type="checkbox"
                v-model="localFieldForm.required"
                class="w-4 h-4 text-green-600 border-gray-300 rounded focus:ring-green-500"
              >
              <span class="text-sm font-medium text-gray-700">Campo requerido</span>
            </label>
          </div>
        </div>

        <!-- Documentos donde se usa -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-3">
            Documentos donde se utiliza
          </label>
          <div class="space-y-2 max-h-32 overflow-y-auto border border-gray-200 rounded-lg p-3">
            <div
              v-for="doc in documentTypes"
              :key="doc.id"
              class="flex items-center space-x-3"
            >
              <input
                type="checkbox"
                :value="doc.name"
                v-model="localFieldForm.usedIn"
                :id="`doc-${doc.id}`"
                class="w-4 h-4 text-green-600 border-gray-300 rounded focus:ring-green-500"
              >
              <label :for="`doc-${doc.id}`" class="text-sm text-gray-700 cursor-pointer flex items-center gap-2">
                <span class="text-lg">{{ doc.icon }}</span>
                {{ doc.name }}
              </label>
            </div>
          </div>
          <p class="text-xs text-gray-500 mt-1">Seleccione los documentos donde este campo estará disponible</p>
        </div>

        <!-- Opciones adicionales para select -->
        <div v-if="localFieldForm.type === 'select'" class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
          <label class="block text-sm font-medium text-yellow-800 mb-2">
            Opciones de Selección
          </label>
          <div class="space-y-2">
            <div
              v-for="(option, index) in localFieldForm.options"
              :key="index"
              class="flex items-center space-x-2"
            >
              <input
                type="text"
                v-model="localFieldForm.options[index]"
                class="flex-1 border border-yellow-300 rounded px-3 py-1 text-sm focus:border-yellow-500 focus:ring-1 focus:ring-yellow-500"
                placeholder="Opción de selección"
              >
              <button
                @click="removeOption(index)"
                class="text-red-500 hover:text-red-700 p-1"
                type="button"
              >
                <i class="pi pi-times"></i>
              </button>
            </div>
            <button
              @click="addOption"
              class="text-yellow-600 hover:text-yellow-800 text-sm font-medium flex items-center gap-1"
              type="button"
            >
              <i class="pi pi-plus"></i>
              Agregar Opción
            </button>
          </div>
        </div>

        <!-- Validaciones -->
        <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
          <h4 class="text-sm font-medium text-blue-800 mb-3 flex items-center gap-2">
            <i class="pi pi-shield"></i>
            Configuración de Validaciones
          </h4>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-medium text-blue-700 mb-1">
                Longitud Mínima
              </label>
              <input
                type="number"
                v-model="localFieldForm.validation.minLength"
                class="w-full border border-blue-200 rounded px-3 py-1 text-sm focus:border-blue-500 focus:ring-1 focus:ring-blue-500"
                placeholder="0"
              >
            </div>
            <div>
              <label class="block text-xs font-medium text-blue-700 mb-1">
                Longitud Máxima
              </label>
              <input
                type="number"
                v-model="localFieldForm.validation.maxLength"
                class="w-full border border-blue-200 rounded px-3 py-1 text-sm focus:border-blue-500 focus:ring-1 focus:ring-blue-500"
                placeholder="255"
              >
            </div>
          </div>
        </div>
      </div>

      <!-- Footer -->
      <div class="bg-gray-50 px-6 py-4 border-t border-gray-200 rounded-b-xl flex justify-end space-x-3">
        <button
          @click="$emit('close')"
          class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-100 transition-colors"
        >
          Cancelar
        </button>
        <button
          @click="saveField"
          class="px-6 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors flex items-center gap-2"
        >
          <i class="pi pi-save"></i>
          {{ editingField ? 'Actualizar' : 'Crear' }} Campo
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, watch, computed } from 'vue'

const props = defineProps({
  show: Boolean,
  editingField: Object,
  fieldForm: Object,
  documentTypes: Array,
  formSubmitted: Boolean
})

const emit = defineEmits(['close', 'save'])

// Form local para evitar mutaciones directas
const localFieldForm = reactive({
  name: '',
  label: '',
  type: 'text',
  required: false,
  usedIn: [],
  options: [],
  validation: {
    minLength: null,
    maxLength: null
  }
})

// Observar cambios en el form prop
watch(() => props.fieldForm, (newForm) => {
  Object.assign(localFieldForm, newForm)
}, { deep: true, immediate: true })

// Observar cambios en editingField
watch(() => props.editingField, (newField) => {
  if (newField) {
    Object.assign(localFieldForm, newField)
  } else {
    // Reset form
    Object.assign(localFieldForm, {
      name: '',
      label: '',
      type: 'text',
      required: false,
      usedIn: [],
      options: [],
      validation: {
        minLength: null,
        maxLength: null
      }
    })
  }
}, { immediate: true })

// Métodos para opciones de select
const addOption = () => {
  localFieldForm.options.push('')
}

const removeOption = (index) => {
  localFieldForm.options.splice(index, 1)
}

// Validar y guardar
const saveField = () => {
  if (!localFieldForm.name || !localFieldForm.label) {
    // Mostrar error de validación
    return
  }

  emit('save', { ...localFieldForm })
}
</script>