<template>
  <div v-if="isOpen" class="fixed inset-0 z-50 overflow-y-auto">
    <div class="flex items-end justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
      <!-- Overlay -->
      <div class="fixed inset-0 bg-gray-500 bg-opacity-75 transition-opacity" @click="closeModal"></div>

      <!-- Modal -->
      <div class="inline-block align-bottom bg-white rounded-lg text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-lg sm:w-full">
        <form @submit.prevent="handleSubmit">
          <div class="bg-white px-4 pt-5 pb-4 sm:p-6 sm:pb-4">
            <div class="sm:flex sm:items-start">
              <div class="mt-3 text-center sm:mt-0 sm:text-left w-full">
                <h3 class="text-lg leading-6 font-medium text-gray-900 mb-4">
                  {{ isEditing ? 'Editar Categoría' : 'Nueva Categoría' }}
                </h3>

                <!-- Nombre -->
                <div class="mb-4">
                  <label for="nombre" class="block text-sm font-medium text-gray-700 mb-2">
                    Nombre *
                  </label>
                  <input
                    id="nombre"
                    v-model="form.nombre"
                    type="text"
                    required
                    class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-purple-500 focus:border-purple-500"
                    placeholder="Ej: Aspirante, Hermano Mayor, etc."
                  />
                </div>

                <!-- Descripción -->
                <div class="mb-4">
                  <label for="descripcion" class="block text-sm font-medium text-gray-700 mb-2">
                    Descripción
                  </label>
                  <textarea
                    id="descripcion"
                    v-model="form.descripcion"
                    rows="3"
                    class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-purple-500 focus:border-purple-500"
                    placeholder="Descripción de la categoría..."
                  ></textarea>
                </div>

                <!-- Tipo de categoría -->
                <div class="mb-4">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Tipo de Categoría *
                  </label>
                  <div class="space-y-2">
                    <label class="flex items-center">
                      <input
                        v-model="form.es_categoria_base"
                        type="checkbox"
                        class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
                      />
                      <span class="ml-2 text-sm text-gray-700">Categoría Base</span>
                    </label>
                    <label class="flex items-center">
                      <input
                        v-model="form.es_especializacion"
                        type="checkbox"
                        class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
                      />
                      <span class="ml-2 text-sm text-gray-700">Especialización</span>
                    </label>
                    <label class="flex items-center">
                      <input
                        v-model="form.es_cargo_administrativo"
                        type="checkbox"
                        class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
                      />
                      <span class="ml-2 text-sm text-gray-700">Cargo Administrativo</span>
                    </label>
                  </div>
                </div>

                <!-- Configuraciones adicionales -->
                <div class="mb-4">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Configuraciones
                  </label>
                  <div class="space-y-2">
                    <label class="flex items-center">
                      <input
                        v-model="form.requiere_cuadrilla"
                        type="checkbox"
                        class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
                      />
                      <span class="ml-2 text-sm text-gray-700">Requiere Cuadrilla</span>
                    </label>
                    <label class="flex items-center">
                      <input
                        v-model="form.requiere_instrumento"
                        type="checkbox"
                        class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
                      />
                      <span class="ml-2 text-sm text-gray-700">Requiere Instrumento</span>
                    </label>
                    <label class="flex items-center">
                      <input
                        v-model="form.activo"
                        type="checkbox"
                        class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
                      />
                      <span class="ml-2 text-sm text-gray-700">Activo</span>
                    </label>
                  </div>
                </div>

                <!-- Orden -->
                <div class="mb-4">
                  <label for="orden" class="block text-sm font-medium text-gray-700 mb-2">
                    Orden de Visualización
                  </label>
                  <input
                    id="orden"
                    v-model.number="form.orden"
                    type="number"
                    min="1"
                    class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-purple-500 focus:border-purple-500"
                  />
                </div>

                <!-- Error message -->
                <div v-if="error" class="mb-4 p-3 bg-red-100 border border-red-400 text-red-700 rounded">
                  {{ error }}
                </div>
              </div>
            </div>
          </div>

          <div class="bg-gray-50 px-4 py-3 sm:px-6 sm:flex sm:flex-row-reverse">
            <button
              type="submit"
              :disabled="loading"
              class="w-full inline-flex justify-center rounded-md border border-transparent shadow-sm px-4 py-2 bg-purple-600 text-base font-medium text-white hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 sm:ml-3 sm:w-auto sm:text-sm disabled:opacity-50"
            >
              <span v-if="loading" class="mr-2">
                <svg class="animate-spin h-4 w-4" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
              </span>
              {{ isEditing ? 'Actualizar' : 'Crear' }}
            </button>
            <button
              type="button"
              @click="closeModal"
              class="mt-3 w-full inline-flex justify-center rounded-md border border-gray-300 shadow-sm px-4 py-2 bg-white text-base font-medium text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 sm:mt-0 sm:ml-3 sm:w-auto sm:text-sm"
            >
              Cancelar
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Categoria {
  id?: number
  nombre: string
  descripcion?: string
  es_categoria_base: boolean
  es_especializacion: boolean
  es_cargo_administrativo: boolean
  requiere_cuadrilla: boolean
  requiere_instrumento: boolean
  activo: boolean
  orden: number
}

interface Props {
  isOpen: boolean
  categoria?: Categoria | null
}

interface Emits {
  (e: 'close'): void
  (e: 'saved', categoria: Categoria): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Estados
const loading = ref(false)
const error = ref('')

// Formulario
const defaultForm: Categoria = {
  nombre: '',
  descripcion: '',
  es_categoria_base: false,
  es_especializacion: false,
  es_cargo_administrativo: false,
  requiere_cuadrilla: false,
  requiere_instrumento: false,
  activo: true,
  orden: 1
}

const form = ref<Categoria>({ ...defaultForm })

// Computed
const isEditing = computed(() => !!props.categoria?.id)

// Watchers
watch(() => props.isOpen, (newVal) => {
  if (newVal) {
    if (props.categoria) {
      form.value = { ...props.categoria }
    } else {
      form.value = { ...defaultForm }
    }
    error.value = ''
  }
})

// Métodos
const closeModal = () => {
  emit('close')
}

const handleSubmit = async () => {
  loading.value = true
  error.value = ''

  try {
    const endpoint = isEditing.value 
      ? `/api/hermanos/categorias/${form.value.id}`
      : '/api/hermanos/categorias'
    
    const method = isEditing.value ? 'PUT' : 'POST'
    
    const response = await $fetch(endpoint, {
      method,
      body: form.value
    }) as { success: boolean; data?: Categoria; message?: string }

    if (response.success) {
      emit('saved', response.data!)
      closeModal()
    } else {
      error.value = response.message || 'Error al guardar la categoría'
    }
  } catch (err: any) {
    error.value = err.data?.message || 'Error al guardar la categoría'
    console.error('Error al guardar categoría:', err)
  } finally {
    loading.value = false
  }
}
</script>