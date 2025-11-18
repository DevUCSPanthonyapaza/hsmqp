<template>
  <div v-if="show" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
    <div class="bg-white rounded-xl shadow-2xl max-w-md w-full">
      <!-- Header -->
      <div class="p-6 border-b border-gray-200">
        <div class="flex items-center justify-between">
          <h2 class="text-xl font-bold text-gray-900">📎 Agregar Anexo</h2>
          <button @click="$emit('close')" class="text-gray-400 hover:text-gray-600">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
            </svg>
          </button>
        </div>
        <p class="text-gray-600 mt-1">Agregar documento anexo a: {{ document?.name }}</p>
      </div>

      <!-- Form -->
      <div class="p-6">
        <div class="space-y-4">
          <!-- Nombre del Anexo -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Nombre del Anexo *
            </label>
            <input
              v-model="annexForm.name"
              type="text"
              placeholder="Ej: Cotización Empresa XYZ, Contrato firmado..."
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
          </div>

          <!-- Descripción -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Descripción
            </label>
            <textarea
              v-model="annexForm.description"
              rows="3"
              placeholder="Describe el contenido de este anexo..."
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            ></textarea>
          </div>

          <!-- Archivo -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Archivo *
            </label>
            <div 
              @click="triggerFileInput"
              class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center cursor-pointer hover:border-blue-400 transition-colors bg-gray-50"
            >
              <input
                ref="fileInputRef"
                type="file"
                class="hidden"
                @change="handleFileSelect"
              />
              <svg class="mx-auto w-8 h-8 text-gray-400 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12"/>
              </svg>
              <p class="text-gray-700 font-medium">
                {{ selectedFile ? selectedFile.name : 'Haz clic para seleccionar archivo' }}
              </p>
              <p class="text-sm text-gray-500 mt-1">
                PDF, JPG, PNG, DOCX (Máx. 10MB)
              </p>
            </div>
          </div>
        </div>
      </div>

      <!-- Footer -->
      <div class="p-6 border-t border-gray-200 bg-gray-50">
        <div class="flex gap-3 justify-end">
          <button
            @click="$emit('close')"
            class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button
            @click="createAnnex"
            :disabled="!canCreateAnnex"
            :class="[
              'px-4 py-2 rounded-lg font-medium transition-colors',
              canCreateAnnex
                ? 'bg-blue-600 hover:bg-blue-700 text-white'
                : 'bg-gray-300 text-gray-500 cursor-not-allowed'
            ]"
          >
            Agregar Anexo
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Annex {
  id: string;
  name: string;
  description: string;
  fileUrl: string;
  fileSize: number;
  fileType: string;
  uploadedBy: string;
  uploadedAt: string;
}

interface Document {
  id: string;
  name: string;
}

interface Props {
  show: boolean;
  document: Document | null;
}

interface Emits {
  (e: 'close'): void;
  (e: 'annex-created', annex: Annex): void;
}

const props = defineProps<Props>();
const emit = defineEmits<Emits>();

const fileInputRef = ref<HTMLInputElement>();
const selectedFile = ref<File | null>(null);

const annexForm = ref({
  name: '',
  description: ''
});

const canCreateAnnex = computed(() => {
  return annexForm.value.name.trim() && selectedFile.value;
});

const triggerFileInput = () => {
  fileInputRef.value?.click();
};

const handleFileSelect = (event: Event) => {
  const target = event.target as HTMLInputElement;
  if (target.files && target.files[0]) {
    const file = target.files[0];
    
    // Validar tamaño
    if (file.size > 10 * 1024 * 1024) {
      alert('El archivo debe ser menor a 10MB');
      return;
    }
    
    selectedFile.value = file;
  }
};

const createAnnex = async () => {
  if (!canCreateAnnex.value || !props.document || !selectedFile.value) return;

  try {
    // Simular upload del archivo
    const newAnnex: Annex = {
      id: Date.now().toString(),
      name: annexForm.value.name,
      description: annexForm.value.description,
      fileUrl: URL.createObjectURL(selectedFile.value), // En realidad sería la URL del servidor
      fileSize: selectedFile.value.size,
      fileType: selectedFile.value.type,
      uploadedBy: 'Usuario Actual',
      uploadedAt: new Date().toISOString()
    };

    console.log('Creando anexo:', newAnnex);

    // Aquí iría la llamada a la API para subir el archivo
    // const formData = new FormData();
    // formData.append('file', selectedFile.value);
    // formData.append('name', annexForm.value.name);
    // formData.append('description', annexForm.value.description);
    // formData.append('documentId', props.document.id);
    // await $fetch('/api/annexes', { method: 'POST', body: formData });

    emit('annex-created', newAnnex);
    
    // Reset form
    annexForm.value = { name: '', description: '' };
    selectedFile.value = null;
    
  } catch (error) {
    console.error('Error al crear anexo:', error);
    alert('❌ Error al crear el anexo. Por favor, intenta nuevamente.');
  }
};

// Reset form cuando se cierra el modal
watch(() => props.show, (newVal) => {
  if (!newVal) {
    annexForm.value = { name: '', description: '' };
    selectedFile.value = null;
  }
});
</script>