<template>
  <div class="space-y-4">
    <!-- Drop Zone -->
    <div
      :class="[
        'border-2 border-dashed rounded-lg p-8 text-center transition-all',
        isDragging ? 'border-purple-500 bg-purple-50' : 'border-gray-300 bg-gray-50 hover:border-purple-400'
      ]"
      @drop.prevent="handleDrop"
      @dragover.prevent="isDragging = true"
      @dragleave="isDragging = false"
    >
      <div class="space-y-3">
        <i class="pi pi-cloud-upload text-4xl text-gray-400"></i>
        <div>
          <p class="text-gray-700 font-medium">Arrastra archivos aquí</p>
          <p class="text-sm text-gray-500">o</p>
        </div>
        <Button 
          label="Seleccionar Archivos" 
          icon="pi pi-folder-open" 
          severity="info"
          class="bg-purple-600 border-purple-600"
          @click="triggerFileInput"
        />
        <p class="text-xs text-gray-500">
          Formatos aceptados: PDF, JPG, PNG, DOCX • Tamaño máximo: 10MB
        </p>
      </div>
      <input
        ref="fileInput"
        type="file"
        multiple
        accept=".pdf,.jpg,.jpeg,.png,.docx,.doc"
        class="hidden"
        @change="handleFileSelect"
      />
    </div>

    <!-- Lista de Archivos -->
    <div v-if="files.length > 0" class="space-y-2">
      <h4 class="font-semibold text-gray-900">Archivos Seleccionados</h4>
      <div
        v-for="(file, index) in files"
        :key="index"
        class="flex items-center justify-between p-3 bg-white border border-gray-200 rounded-lg"
      >
        <div class="flex items-center gap-3 flex-1 min-w-0">
          <i :class="getFileIcon(file.type)" class="text-2xl text-gray-600"></i>
          <div class="flex-1 min-w-0">
            <p class="font-medium text-gray-900 truncate text-sm">{{ file.name }}</p>
            <p class="text-xs text-gray-500">{{ formatFileSize(file.size) }}</p>
          </div>
        </div>
        <div class="flex items-center gap-2">
          <ProgressBar 
            v-if="file.progress !== undefined && file.progress < 100" 
            :value="file.progress" 
            :showValue="false"
            class="w-24"
          />
          <Badge 
            v-else-if="file.uploaded" 
            label="✓" 
            severity="success" 
          />
          <Button 
            icon="pi pi-times" 
            text 
            rounded
            severity="danger"
            size="small"
            @click="removeFile(index)"
          />
        </div>
      </div>
    </div>

    <!-- Botón de Subida -->
    <div v-if="files.length > 0 && !allUploaded" class="flex justify-end gap-2">
      <Button 
        label="Cancelar" 
        icon="pi pi-times" 
        outlined
        severity="secondary"
        @click="clearFiles"
      />
      <Button 
        label="Subir Archivos" 
        icon="pi pi-upload" 
        severity="success"
        class="bg-green-600 border-green-600"
        :loading="isUploading"
        @click="uploadFiles"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
interface FileUpload {
  name: string;
  size: number;
  type: string;
  progress?: number;
  uploaded?: boolean;
  file: File;
}

const emit = defineEmits<{
  upload: [files: FileUpload[]];
}>();

// State
const fileInput = ref<HTMLInputElement | null>(null);
const files = ref<FileUpload[]>([]);
const isDragging = ref(false);
const isUploading = ref(false);

// Computed
const allUploaded = computed(() => {
  return files.value.length > 0 && files.value.every(f => f.uploaded);
});

// Methods
const triggerFileInput = () => {
  fileInput.value?.click();
};

const handleFileSelect = (event: Event) => {
  const target = event.target as HTMLInputElement;
  if (target.files) {
    addFiles(Array.from(target.files));
  }
};

const handleDrop = (event: DragEvent) => {
  isDragging.value = false;
  if (event.dataTransfer?.files) {
    addFiles(Array.from(event.dataTransfer.files));
  }
};

const addFiles = (newFiles: File[]) => {
  const fileUploads: FileUpload[] = newFiles.map(file => ({
    name: file.name,
    size: file.size,
    type: file.type,
    file: file,
    progress: 0,
    uploaded: false
  }));
  
  files.value.push(...fileUploads);
};

const removeFile = (index: number) => {
  files.value.splice(index, 1);
};

const clearFiles = () => {
  files.value = [];
};

const uploadFiles = async () => {
  isUploading.value = true;
  
  // Simular subida de archivos
  for (const file of files.value) {
    if (!file.uploaded) {
      // Simular progreso
      for (let progress = 0; progress <= 100; progress += 20) {
        file.progress = progress;
        await new Promise(resolve => setTimeout(resolve, 200));
      }
      file.uploaded = true;
    }
  }
  
  isUploading.value = false;
  emit('upload', files.value);
};

const getFileIcon = (type: string) => {
  if (type.includes('pdf')) return 'pi pi-file-pdf';
  if (type.includes('image')) return 'pi pi-image';
  if (type.includes('word')) return 'pi pi-file-word';
  if (type.includes('excel')) return 'pi pi-file-excel';
  return 'pi pi-file';
};

const formatFileSize = (bytes: number): string => {
  if (bytes === 0) return '0 Bytes';
  const k = 1024;
  const sizes = ['Bytes', 'KB', 'MB', 'GB'];
  const i = Math.floor(Math.log(bytes) / Math.log(k));
  return Math.round(bytes / Math.pow(k, i) * 100) / 100 + ' ' + sizes[i];
};
</script>
