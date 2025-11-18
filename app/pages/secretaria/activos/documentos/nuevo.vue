<template>
  <div class="min-h-screen bg-gradient-to-br from-slate-50 via-white to-blue-50">
    <!-- Header -->
    <div class="bg-white border-b border-gray-200 sticky top-0 z-40">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-4">
          <!-- Breadcrumb -->
          <div class="flex items-center gap-3">
            <button 
              @click="navigateTo('/secretaria')"
              class="text-gray-600 hover:text-gray-900 transition-colors flex items-center gap-2"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
              </svg>
              Dashboard
            </button>
            <span class="text-gray-400">/</span>
            <span class="text-gray-900 font-medium">Nuevo Documento Independiente</span>
          </div>

          <!-- Actions -->
          <div class="flex gap-3">
            <button 
              @click="navigateTo('/secretaria')"
              class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button 
              @click="createDocument"
              :disabled="!canCreateDocument"
              :class="[
                'px-4 py-2 rounded-lg font-medium transition-colors',
                canCreateDocument
                  ? 'bg-blue-600 hover:bg-blue-700 text-white'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              Crear Documento
            </button>
          </div>
        </div>
      </div>
    </div>

    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div class="bg-white rounded-xl shadow-sm border border-gray-200">
        <!-- Header -->
        <div class="p-6 border-b border-gray-200">
          <h1 class="text-2xl font-bold text-gray-900">📄 Crear Documento Independiente</h1>
          <p class="text-gray-600 mt-2">
            Crea un documento que no esté asociado a un proceso específico. Podrás asignarlo a un proceso posteriormente.
          </p>
        </div>

        <!-- Form -->
        <div class="p-6">
          <div class="space-y-6">
            <!-- Información Básica -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Nombre del Documento *
                </label>
                <input
                  v-model="form.name"
                  type="text"
                  placeholder="Ej: Citación General, Memorando Interno..."
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                >
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Tipo de Documento *
                </label>
                <select
                  v-model="form.type"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar tipo...</option>
                  <option value="oficial">📄 Documento Oficial</option>
                  <option value="formulario">📝 Formulario</option>
                  <option value="informe">📊 Informe</option>
                  <option value="memorando">📋 Memorando</option>
                  <option value="circular">🔄 Circular</option>
                </select>
              </div>
            </div>

            <!-- Descripción -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Descripción
              </label>
              <textarea
                v-model="form.description"
                rows="3"
                placeholder="Describe el propósito y contenido de este documento..."
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              ></textarea>
            </div>

            <!-- Asignación a Proceso (Opcional) -->
            <div class="bg-gray-50 rounded-lg p-4">
              <h3 class="font-semibold text-gray-900 mb-3">🔗 Asignar a Proceso (Opcional)</h3>
              <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Seleccionar Proceso
                  </label>
                  <select
                    v-model="form.processId"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  >
                    <option value="">Sin proceso asignado</option>
                    <option 
                      v-for="process in availableProcesses" 
                      :key="process.id" 
                      :value="process.id"
                    >
                      {{ process.title }}
                    </option>
                  </select>
                </div>

                <div v-if="form.processId">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Paso del Flujo
                  </label>
                  <select
                    v-model="form.step"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  >
                    <option value="">Seleccionar paso...</option>
                    <option 
                      v-for="step in getProcessSteps(form.processId)" 
                      :key="step.name" 
                      :value="step.name"
                    >
                      {{ step.name }}
                    </option>
                  </select>
                </div>
              </div>
            </div>

            <!-- Archivo -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Archivo del Documento *
              </label>
              <div 
                @click="triggerFileInput"
                class="border-2 border-dashed border-gray-300 rounded-lg p-8 text-center cursor-pointer hover:border-blue-400 transition-colors bg-gray-50"
              >
                <input
                  ref="fileInputRef"
                  type="file"
                  class="hidden"
                  @change="handleFileSelect"
                />
                <svg class="mx-auto w-12 h-12 text-gray-400 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12"/>
                </svg>
                <p class="text-gray-700 font-medium">
                  {{ form.file ? form.file.name : 'Haz clic para seleccionar archivo' }}
                </p>
                <p class="text-sm text-gray-500 mt-1">
                  PDF, JPG, PNG, DOCX (Máx. 10MB)
                </p>
              </div>
            </div>

            <!-- Configuraciones Adicionales -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="flex items-center gap-3">
                <input
                  v-model="form.requiresSignature"
                  type="checkbox"
                  id="requiresSignature"
                  class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
                >
                <label for="requiresSignature" class="text-sm text-gray-700">
                  Requiere firma digital
                </label>
              </div>

              <div class="flex items-center gap-3">
                <input
                  v-model="form.isConfidential"
                  type="checkbox"
                  id="isConfidential"
                  class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
                >
                <label for="isConfidential" class="text-sm text-gray-700">
                  Documento confidencial
                </label>
              </div>
            </div>

            <!-- Aprobadores -->
            <div v-if="form.requiresSignature" class="bg-blue-50 rounded-lg p-4">
              <h3 class="font-semibold text-blue-900 mb-3">👥 Configurar Aprobadores</h3>
              <div class="space-y-3">
                <div 
                  v-for="(approver, index) in form.approvers"
                  :key="index"
                  class="flex items-center gap-3"
                >
                  <select
                    v-model="approver.role"
                    class="flex-1 px-3 py-2 border border-blue-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  >
                    <option value="mayordomo">Mayordomo</option>
                    <option value="tesorero">Tesorero</option>
                    <option value="secretaria">Secretaria</option>
                    <option value="presidente">Presidente</option>
                  </select>
                  <button
                    @click="removeApprover(index)"
                    class="p-2 text-red-600 hover:text-red-700"
                  >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                    </svg>
                  </button>
                </div>
                <button
                  @click="addApprover"
                  class="text-blue-600 hover:text-blue-700 text-sm font-medium flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
                  </svg>
                  Agregar Aprobador
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Types
interface DocumentForm {
  name: string;
  type: string;
  description: string;
  processId: string;
  step: string;
  file: File | null;
  requiresSignature: boolean;
  isConfidential: boolean;
  approvers: Array<{ role: string; action: 'review' | 'sign' }>;
}

interface Process {
  id: string;
  title: string;
  type: string;
  status: string;
}

const form = ref<DocumentForm>({
  name: '',
  type: '',
  description: '',
  processId: '',
  step: '',
  file: null,
  requiresSignature: false,
  isConfidential: false,
  approvers: []
});

const fileInputRef = ref<HTMLInputElement>();
const availableProcesses = ref<Process[]>([]);

// Cargar procesos disponibles
onMounted(() => {
  // Simular carga de procesos
  availableProcesses.value = [
    {
      id: '1',
      title: 'Fiesta Anual de la Hermandad 2024',
      type: 'evento',
      status: 'active'
    },
    {
      id: '2',
      title: 'Compra de Insumos para Sede',
      type: 'compra',
      status: 'pending_review'
    },
    {
      id: '3',
      title: 'Ingreso de Carlos Mendoza - CDR15',
      type: 'ingreso',
      status: 'active'
    }
  ];
});

const canCreateDocument = computed(() => {
  return form.value.name.trim() && form.value.type && form.value.file;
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
    
    form.value.file = file;
  }
};

const addApprover = () => {
  form.value.approvers.push({ role: 'mayordomo', action: 'sign' });
};

const removeApprover = (index: number) => {
  form.value.approvers.splice(index, 1);
};

const getProcessSteps = (processId: string) => {
  // Simular pasos del proceso
  const stepsMap: Record<string, Array<{name: string}>> = {
    '1': [
      { name: 'Planificación del Evento' },
      { name: 'Aprobación de Presupuesto' },
      { name: 'Ejecución del Evento' },
      { name: 'Evaluación Post-Evento' }
    ],
    '2': [
      { name: 'Solicitud de Compra' },
      { name: 'Cotización' },
      { name: 'Aprobación' },
      { name: 'Ejecución de Compra' }
    ],
    '3': [
      { name: 'Ficha de Solicitud' },
      { name: 'Verificación de Antecedentes' },
      { name: 'Aprobación del Mayordomo' },
      { name: 'Acta de Incorporación' }
    ]
  };
  
  return stepsMap[processId] || [];
};

const createDocument = async () => {
  if (!canCreateDocument.value) return;

  try {
    // Simular creación del documento
    const newDocument = {
      id: Date.now().toString(),
      ...form.value,
      status: 'draft',
      createdAt: new Date().toISOString(),
      createdBy: 'Usuario Actual'
    };

    console.log('Documento creado:', newDocument);
    
    // Navegar al documento creado o mostrar mensaje de éxito
    alert('✅ Documento creado exitosamente');
    navigateTo('/secretaria');
    
  } catch (error) {
    console.error('Error al crear documento:', error);
    alert('❌ Error al crear el documento');
  }
};
</script>