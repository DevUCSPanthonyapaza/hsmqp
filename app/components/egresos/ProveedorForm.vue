<template>
  <div class="bg-white rounded-lg shadow-md p-6">
    <div class="flex justify-between items-center mb-6">
      <h2 class="text-xl font-semibold text-gray-900">
        {{ isEditing ? 'Editar Proveedor' : 'Nuevo Proveedor' }}
      </h2>
      <button
        @click="$emit('close')"
        class="text-gray-400 hover:text-gray-600 transition-colors"
      >
        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
        </svg>
      </button>
    </div>

    <!-- Mostrar errores -->
    <div v-if="errores.length > 0" class="mb-4 p-4 bg-red-50 border border-red-200 rounded-md">
      <div class="flex">
        <div class="flex-shrink-0">
          <svg class="h-5 w-5 text-red-400" viewBox="0 0 20 20" fill="currentColor">
            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
          </svg>
        </div>
        <div class="ml-3">
          <h3 class="text-sm font-medium text-red-800">Errores de validación:</h3>
          <ul class="mt-1 text-sm text-red-700 list-disc list-inside">
            <li v-for="error in errores" :key="error">{{ error }}</li>
          </ul>
        </div>
      </div>
    </div>

    <form @submit.prevent="guardarProveedor" class="space-y-6">
      <!-- Tipo y Número de Documento -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label for="tipo_documento" class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Documento *
          </label>
          <select
            id="tipo_documento"
            v-model="form.tipo_documento"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Seleccionar tipo</option>
            <option v-for="tipo in tiposDocumento" :key="tipo.value" :value="tipo.value">
              {{ tipo.label }}
            </option>
          </select>
        </div>

        <div>
          <label for="numero_documento" class="block text-sm font-medium text-gray-700 mb-2">
            Número de Documento *
          </label>
          <input
            id="numero_documento"
            v-model="form.numero_documento"
            type="text"
            required
            :maxlength="form.tipo_documento === 'RUC' ? 11 : form.tipo_documento === 'DNI' ? 8 : 20"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Ingrese el número de documento"
          />
        </div>
      </div>

      <!-- Razón Social -->
      <div>
        <label for="razon_social" class="block text-sm font-medium text-gray-700 mb-2">
          Razón Social *
        </label>
        <input
          id="razon_social"
          v-model="form.razon_social"
          type="text"
          required
          maxlength="255"
          class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          placeholder="Ingrese la razón social"
        />
      </div>

      <!-- Nombre Comercial -->
      <div>
        <label for="nombre_comercial" class="block text-sm font-medium text-gray-700 mb-2">
          Nombre Comercial
        </label>
        <input
          id="nombre_comercial"
          v-model="form.nombre_comercial"
          type="text"
          maxlength="255"
          class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          placeholder="Ingrese el nombre comercial (opcional)"
        />
      </div>

      <!-- Dirección -->
      <div>
        <label for="direccion" class="block text-sm font-medium text-gray-700 mb-2">
          Dirección
        </label>
        <textarea
          id="direccion"
          v-model="form.direccion"
          rows="3"
          maxlength="255"
          class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          placeholder="Ingrese la dirección (opcional)"
        ></textarea>
      </div>

      <!-- Teléfono y Correo -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label for="telefono" class="block text-sm font-medium text-gray-700 mb-2">
            Teléfono
          </label>
          <input
            id="telefono"
            v-model="form.telefono"
            type="tel"
            maxlength="20"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Ingrese el teléfono (opcional)"
          />
        </div>

        <div>
          <label for="correo" class="block text-sm font-medium text-gray-700 mb-2">
            Correo Electrónico
          </label>
          <input
            id="correo"
            v-model="form.correo"
            type="email"
            maxlength="255"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Ingrese el correo electrónico (opcional)"
          />
        </div>
      </div>

      <!-- Botones -->
      <div class="flex justify-end space-x-3 pt-6 border-t border-gray-200">
        <button
          type="button"
          @click="$emit('close')"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md shadow-sm hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          Cancelar
        </button>
        <button
          type="submit"
          :disabled="loading"
          class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md shadow-sm hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <span v-if="loading" class="flex items-center">
            <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
            Guardando...
          </span>
          <span v-else>
            {{ isEditing ? 'Actualizar' : 'Crear' }} Proveedor
          </span>
        </button>
      </div>
    </form>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, watch } from 'vue'
import { useProveedores, type ProveedorFormData, type Proveedor } from '~/composables/useProveedores'

// Props
interface Props {
  proveedor?: Proveedor | null
}

const props = withDefaults(defineProps<Props>(), {
  proveedor: null
})

// Emits
const emit = defineEmits<{
  close: []
  success: [proveedor: Proveedor]
}>()

// Composables
const { tiposDocumento, crearProveedor, actualizarProveedor, validarProveedor, loading } = useProveedores()

// Estado reactivo
const errores = ref<string[]>([])

// Formulario
const form = reactive<ProveedorFormData>({
  tipo_documento: '',
  numero_documento: '',
  razon_social: '',
  nombre_comercial: '',
  direccion: '',
  telefono: '',
  correo: ''
})

// Computed
const isEditing = computed(() => !!props.proveedor?.id)

// Watchers
watch(() => props.proveedor, (newProveedor) => {
  if (newProveedor) {
    // Cargar datos del proveedor en el formulario
    form.tipo_documento = newProveedor.tipo_documento
    form.numero_documento = newProveedor.numero_documento
    form.razon_social = newProveedor.razon_social
    form.nombre_comercial = newProveedor.nombre_comercial || ''
    form.direccion = newProveedor.direccion || ''
    form.telefono = newProveedor.telefono || ''
    form.correo = newProveedor.correo || ''
  } else {
    // Limpiar formulario
    resetForm()
  }
}, { immediate: true })

// Métodos
const resetForm = () => {
  form.tipo_documento = ''
  form.numero_documento = ''
  form.razon_social = ''
  form.nombre_comercial = ''
  form.direccion = ''
  form.telefono = ''
  form.correo = ''
  errores.value = []
}

const guardarProveedor = async () => {
  // Limpiar errores previos
  errores.value = []

  // Validar formulario
  const validationErrors = validarProveedor(form)
  if (validationErrors.length > 0) {
    errores.value = validationErrors
    return
  }

  try {
    let success = false
    let proveedorGuardado: Proveedor | null = null

    if (isEditing.value && props.proveedor?.id) {
      // Actualizar proveedor existente
      success = await actualizarProveedor(props.proveedor.id, form)
      if (success) {
        proveedorGuardado = { ...props.proveedor, ...form }
      }
    } else {
      // Crear nuevo proveedor
      success = await crearProveedor(form)
      if (success) {
        proveedorGuardado = { ...form } as Proveedor
      }
    }

    if (success && proveedorGuardado) {
      emit('success', proveedorGuardado)
      emit('close')
      resetForm()
    } else {
      errores.value = ['Error al guardar el proveedor. Inténtelo nuevamente.']
    }
  } catch (error) {
    console.error('Error al guardar proveedor:', error)
    errores.value = ['Error inesperado al guardar el proveedor.']
  }
}
</script>