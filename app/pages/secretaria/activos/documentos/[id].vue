<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-orange-50">
    <!-- Header -->
    <header class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-4">
          <div class="flex items-center gap-4">
            <button 
              @click="navigateTo(`/secretaria/procesos/${activeProcess.id}`)"
              class="p-2 hover:bg-gray-100 rounded-lg transition-colors"
            >
              <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
              </svg>
            </button>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Gestión de Documento</h1>
              <p class="text-gray-600 text-sm">Paso: {{ currentStep?.name }}</p>
            </div>
          </div>
          
          <div class="flex items-center gap-3">
            <span :class="['px-3 py-1 rounded-full text-sm font-medium', statusClasses[document.status]]">
              {{ statusLabels[document.status] }}
            </span>
            <button class="px-4 py-2 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors text-gray-700 font-medium">
              <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
              </svg>
              Editar
            </button>
          </div>
        </div>
      </div>
    </header>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="grid grid-cols-1 xl:grid-cols-4 gap-6">
        <!-- Sidebar de Pasos -->
        <div class="xl:col-span-1">
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6 sticky top-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">📋 Pasos del Proceso</h3>
            <div class="space-y-2">
              <div
                v-for="(step, index) in activeProcess.steps"
                :key="step.id"
                @click="navigateToStep(step)"
                :class="[
                  'p-3 rounded-lg cursor-pointer transition-all border-2',
                  currentStep?.id === step.id
                    ? 'bg-gradient-to-r from-purple-50 to-orange-50 border-purple-300 shadow-sm'
                    : step.completed
                    ? 'bg-green-50 border-green-200 hover:border-green-300'
                    : step === getCurrentStep()
                    ? 'bg-blue-50 border-blue-200 hover:border-blue-300'
                    : 'bg-gray-50 border-gray-200 hover:border-gray-300'
                ]"
              >
                <div class="flex items-center gap-3">
                  <div :class="[
                    'w-8 h-8 rounded-full flex items-center justify-center text-white text-sm font-bold flex-shrink-0',
                    currentStep?.id === step.id
                      ? 'bg-gradient-to-r from-purple-600 to-orange-500'
                      : step.completed
                      ? 'bg-green-500'
                      : step === getCurrentStep()
                      ? 'bg-blue-500'
                      : 'bg-gray-400'
                  ]">
                    {{ step.completed ? '✓' : index + 1 }}
                  </div>
                  <div class="flex-1 min-w-0">
                    <p class="font-medium text-gray-900 text-sm truncate">{{ step.name }}</p>
                    <p class="text-xs text-gray-600 capitalize">{{ step.responsible }}</p>
                    <p v-if="step.completed" class="text-xs text-green-600">
                      {{ formatDate(step.completedAt) }}
                    </p>
                  </div>
                </div>
              </div>
            </div>

            <!-- Progreso General -->
            <div class="mt-6 pt-6 border-t border-gray-200">
              <div class="flex justify-between text-sm text-gray-600 mb-2">
                <span>Progreso del Proceso</span>
                <span>{{ activeProcess.progress }}%</span>
              </div>
              <div class="w-full bg-gray-200 rounded-full h-2">
                <div 
                  class="bg-gradient-to-r from-purple-600 to-orange-500 h-2 rounded-full transition-all duration-500"
                  :style="{ width: `${activeProcess.progress}%` }"
                ></div>
              </div>
            </div>
          </div>
        </div>

        <!-- Contenido Principal -->
        <div class="xl:col-span-3 space-y-6">
          <!-- Alerta de Estado -->
          <div v-if="document.status === 'pending_review'" class="bg-yellow-50 border border-yellow-200 rounded-xl p-4">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-yellow-100 rounded-full flex items-center justify-center">
                <svg class="w-4 h-4 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"/>
                </svg>
              </div>
              <div class="flex-1">
                <p class="text-yellow-800 font-medium">Documento pendiente de revisión</p>
                <p class="text-yellow-600 text-sm">Esperando la revisión de {{ getNextApprover() }}</p>
              </div>
              <button 
                v-if="userRole === 'secretaria'"
                @click="sendForApproval"
                class="px-4 py-2 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700 transition-colors text-sm font-medium"
              >
                Enviar para Aprobación
              </button>
            </div>
          </div>

          <!-- Documento Principal -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <div class="flex justify-between items-start mb-6">
              <div>
                <h2 class="text-2xl font-bold text-gray-900 mb-2">
                  {{ getDocumentIcon(document.type) }}
                  {{ document.name }}
                </h2>
                <div class="flex items-center gap-4 text-sm text-gray-600">
                  <span>Creado: {{ formatDate(document.createdAt) }}</span>
                  <span>Por: {{ document.createdBy }}</span>
                  <span>Paso: {{ currentStep?.name }}</span>
                </div>
              </div>
              
              <div class="flex gap-2">
                <button 
                  v-if="canEdit"
                  @click="editDocument"
                  class="px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg transition-colors flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
                  </svg>
                  Editar
                </button>

                <button 
                  v-if="canApprove"
                  @click="showApproveModal = true"
                  class="px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg transition-colors flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                  </svg>
                  Aprobar
                </button>

                <button 
                  v-if="document.requiresSignature && canSign"
                  @click="navigateToSign"
                  class="px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg transition-colors flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15.232 5.232l3.536 3.536m-2.036-5.036a2.5 2.5 0 113.536 3.536L6.5 21.036H3v-3.572L16.732 3.732z"/>
                  </svg>
                  Firmar
                </button>
              </div>
            </div>

            <!-- Contenido del Documento -->
            <div class="space-y-6">
              <!-- Formulario Dinámico -->
              <div v-if="document.formData" class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div 
                  v-for="field in getFormFields()" 
                  :key="field.name"
                  :class="['space-y-2', field.fullWidth ? 'md:col-span-2' : '']"
                >
                  <label class="block text-sm font-medium text-gray-700">
                    {{ field.label }}
                    <span v-if="field.required" class="text-red-500">*</span>
                  </label>
                  
                  <template v-if="field.type === 'text'">
                    <input
                      :value="document.formData[field.name]"
                      @input="updateFormField(field.name, $event.target.value)"
                      type="text"
                      :class="[
                        'w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors',
                        !canEdit && 'bg-gray-100 cursor-not-allowed'
                      ]"
                      :disabled="!canEdit"
                      :placeholder="field.placeholder"
                    >
                  </template>

                  <template v-else-if="field.type === 'textarea'">
                    <textarea
                      :value="document.formData[field.name]"
                      @input="updateFormField(field.name, $event.target.value)"
                      :rows="field.rows || 4"
                      :class="[
                        'w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors',
                        !canEdit && 'bg-gray-100 cursor-not-allowed'
                      ]"
                      :disabled="!canEdit"
                      :placeholder="field.placeholder"
                    ></textarea>
                  </template>

                  <template v-else-if="field.type === 'select'">
                    <select
                      :value="document.formData[field.name]"
                      @change="updateFormField(field.name, $event.target.value)"
                      :class="[
                        'w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors',
                        !canEdit && 'bg-gray-100 cursor-not-allowed'
                      ]"
                      :disabled="!canEdit"
                    >
                      <option value="">Seleccionar...</option>
                      <option 
                        v-for="option in field.options" 
                        :key="option.value" 
                        :value="option.value"
                      >
                        {{ option.label }}
                      </option>
                    </select>
                  </template>

                  <template v-else-if="field.type === 'date'">
                    <input
                      :value="document.formData[field.name]"
                      @input="updateFormField(field.name, $event.target.value)"
                      type="date"
                      :class="[
                        'w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors',
                        !canEdit && 'bg-gray-100 cursor-not-allowed'
                      ]"
                      :disabled="!canEdit"
                    >
                  </template>
                </div>
              </div>

              <!-- Vista Previa de Archivo -->
              <div v-if="document.fileUrl" class="border-2 border-dashed border-gray-300 rounded-lg p-8 text-center bg-gray-50">
                <div class="text-4xl mb-4">{{ getDocumentIcon(document.type) }}</div>
                <p class="text-gray-700 font-medium mb-2">{{ document.name }}</p>
                <p class="text-sm text-gray-500 mb-4">
                  {{ document.fileType }} • {{ formatFileSize(document.fileSize) }}
                </p>
                <button 
                  @click="downloadDocument"
                  class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg font-medium transition-colors"
                >
                  Ver Documento Completo
                </button>
              </div>

              <!-- Sin Contenido -->
              <div v-if="!document.formData && !document.fileUrl" class="text-center py-8 text-gray-500">
                <svg class="mx-auto w-12 h-12 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
                <p>Este documento no tiene contenido configurado</p>
                <button 
                  v-if="canEdit"
                  @click="showContentModal = true"
                  class="mt-2 text-purple-600 hover:text-purple-700 font-medium"
                >
                  Agregar contenido
                </button>
              </div>
            </div>
          </div>

          <!-- Secciones Adicionales -->
          <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
            <!-- Anexos -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <div class="flex items-center justify-between mb-4">
                <h3 class="text-lg font-semibold text-gray-900">📎 Anexos</h3>
                <button 
                  v-if="canEdit"
                  @click="showAnnexModal = true"
                  class="bg-blue-600 hover:bg-blue-700 text-white px-3 py-2 rounded-lg transition-colors flex items-center gap-2 text-sm"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
                  </svg>
                  Agregar
                </button>
              </div>

              <div v-if="document.annexes && document.annexes.length > 0" class="space-y-3">
                <div 
                  v-for="annex in document.annexes"
                  :key="annex.id"
                  class="flex items-center justify-between p-3 bg-gray-50 rounded-lg border border-gray-200"
                >
                  <div class="flex items-center gap-3">
                    <div class="text-xl">📎</div>
                    <div>
                      <h4 class="font-medium text-gray-900 text-sm">{{ annex.name }}</h4>
                      <p class="text-xs text-gray-600">{{ formatFileSize(annex.fileSize) }}</p>
                    </div>
                  </div>
                  <div class="flex gap-1">
                    <button 
                      @click="viewAnnex(annex)"
                      class="p-1 text-blue-600 hover:text-blue-800 transition-colors"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                      </svg>
                    </button>
                    <button 
                      @click="downloadAnnex(annex)"
                      class="p-1 text-gray-600 hover:text-gray-800 transition-colors"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"/>
                      </svg>
                    </button>
                  </div>
                </div>
              </div>
              <div v-else class="text-center py-4 text-gray-500 text-sm">
                No hay anexos adjuntos
              </div>
            </div>

            <!-- Historial -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">🕒 Historial</h3>
              <div class="space-y-3 max-h-64 overflow-y-auto">
                <div 
                  v-for="activity in recentActivities"
                  :key="activity.id"
                  class="flex items-start gap-3 text-sm"
                >
                  <div :class="[
                    'w-6 h-6 rounded-full flex items-center justify-center text-white text-xs mt-0.5 flex-shrink-0',
                    activityTypeClasses[activity.type]
                  ]">
                    {{ activity.icon }}
                  </div>
                  <div class="flex-1 min-w-0">
                    <p class="text-gray-900">{{ activity.description }}</p>
                    <p class="text-xs text-gray-500">
                      {{ activity.user }} • {{ formatTime(activity.timestamp) }}
                    </p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modales -->
    <!-- Modal de Aprobación -->
    <DocumentApprovalModal 
      v-if="showApproveModal"
      :document="document"
      @approved="handleApproved"
      @rejected="handleRejected"
      @close="showApproveModal = false"
    />

    <!-- Modal de Anexos -->
    <AnnexModal 
      v-if="showAnnexModal"
      @annex-added="handleAnnexAdded"
      @close="showAnnexModal = false"
    />

    <!-- Modal de Contenido -->
    <ContentModal 
      v-if="showContentModal"
      :document="document"
      @content-updated="handleContentUpdated"
      @close="showContentModal = false"
    />
  </div>
</template>

<script setup lang="ts">
// Types
interface ProcessStep {
  id: string;
  name: string;
  responsible: string;
  completed: boolean;
  completedAt?: string;
  documentId?: string;
}

interface Process {
  id: string;
  title: string;
  progress: number;
  steps: ProcessStep[];
}

interface Document {
  id: string;
  name: string;
  type: string;
  status: 'draft' | 'pending_review' | 'approved' | 'rejected' | 'signed';
  createdAt: string;
  updatedAt: string;
  createdBy: string;
  formData?: Record<string, any>;
  fileUrl?: string;
  fileSize?: number;
  fileType?: string;
  requiresSignature: boolean;
  annexes: Annex[];
}

interface Annex {
  id: string;
  name: string;
  fileUrl: string;
  fileSize: number;
  fileType: string;
  uploadedBy: string;
  uploadedAt: string;
}

interface Activity {
  id: string;
  type: 'created' | 'updated' | 'approved' | 'rejected' | 'signed' | 'commented';
  description: string;
  user: string;
  timestamp: string;
  icon: string;
}

interface FormField {
  name: string;
  label: string;
  type: 'text' | 'textarea' | 'select' | 'date' | 'file';
  required: boolean;
  placeholder?: string;
  options?: { value: string; label: string }[];
  fullWidth?: boolean;
  rows?: number;
}

// Props
const route = useRoute();
const documentId = route.params.id as string;

// State
const showApproveModal = ref(false);
const showAnnexModal = ref(false);
const showContentModal = ref(false);
const userRole = ref('secretaria'); // secretaria | mayordomo

// Datos de ejemplo
const activeProcess = ref<Process>({
  id: 'proc-001',
  title: 'Ingreso de Carlos Mendoza Ruiz',
  progress: 60,
  steps: [
    {
      id: 'step-1',
      name: 'Ficha de Solicitud',
      responsible: 'solicitante',
      completed: true,
      completedAt: '2024-01-15T10:00:00Z',
      documentId: 'doc-001'
    },
    {
      id: 'step-2',
      name: 'Documentación Requerida',
      responsible: 'solicitante',
      completed: true,
      completedAt: '2024-01-16T14:30:00Z',
      documentId: 'doc-002'
    },
    {
      id: 'step-3',
      name: 'Revisión Secretaría',
      responsible: 'secretaria',
      completed: false,
      documentId: documentId
    },
    {
      id: 'step-4',
      name: 'Aprobación Tesorería',
      responsible: 'tesorero',
      completed: false
    },
    {
      id: 'step-5',
      name: 'Firma Mayordomo',
      responsible: 'mayordomo',
      completed: false
    }
  ]
});

const document = ref<Document>({
  id: documentId,
  name: 'Revisión de Documentación',
  type: 'revision',
  status: 'draft',
  createdAt: '2024-01-20T09:00:00Z',
  updatedAt: '2024-01-20T09:00:00Z',
  createdBy: 'Secretaria María',
  requiresSignature: false,
  formData: {
    observaciones: 'Documentación completa y en orden',
    estadoDocumentos: 'aprobado',
    comentariosAdicionales: 'Se recomienda proceder con la aprobación'
  },
  annexes: [
    {
      id: 'annex-1',
      name: 'Checklist de Revisión',
      fileUrl: '/checklist.pdf',
      fileSize: 102400,
      fileType: 'pdf',
      uploadedBy: 'Secretaria María',
      uploadedAt: '2024-01-20T09:15:00Z'
    }
  ]
});

const recentActivities = ref<Activity[]>([
  {
    id: '1',
    type: 'created',
    description: 'Documento creado',
    user: 'Secretaria María',
    timestamp: '2024-01-20T09:00:00Z',
    icon: '📄'
  },
  {
    id: '2',
    description: 'Checklist de revisión agregado',
    user: 'Secretaria María',
    timestamp: '2024-01-20T09:15:00Z',
    type: 'updated',
    icon: '📎'
  }
]);

// Computed
const currentStep = computed(() => {
  return activeProcess.value.steps.find(step => step.documentId === documentId);
});

const canEdit = computed(() => {
  return userRole.value === 'secretaria' && document.value.status === 'draft';
});

const canApprove = computed(() => {
  return userRole.value === 'mayordomo' && document.value.status === 'pending_review';
});

const canSign = computed(() => {
  return userRole.value === 'mayordomo' && document.value.requiresSignature;
});

// Classes
const statusClasses = {
  draft: 'bg-gray-100 text-gray-800',
  pending_review: 'bg-yellow-100 text-yellow-800',
  approved: 'bg-green-100 text-green-800',
  rejected: 'bg-red-100 text-red-800',
  signed: 'bg-blue-100 text-blue-800'
};

const statusLabels = {
  draft: 'Borrador',
  pending_review: 'Pendiente de Revisión',
  approved: 'Aprobado',
  rejected: 'Rechazado',
  signed: 'Firmado'
};

const activityTypeClasses = {
  created: 'bg-purple-500',
  updated: 'bg-blue-500',
  approved: 'bg-green-500',
  rejected: 'bg-red-500',
  signed: 'bg-orange-500',
  commented: 'bg-gray-500'
};

// Methods
const getCurrentStep = () => {
  return activeProcess.value.steps.find(step => !step.completed);
};

const getNextApprover = () => {
  const currentStep = getCurrentStep();
  return currentStep?.responsible === 'secretaria' ? 'Mayordomo' : 'Tesorería';
};

const getDocumentIcon = (type: string) => {
  const icons: Record<string, string> = {
    formulario: '📝',
    revision: '👁️',
    aprobacion: '✅',
    firma: '✍️',
    oficial: '📄'
  };
  return icons[type] || '📄';
};

const getFormFields = (): FormField[] => {
  // Campos dinámicos según el tipo de documento
  if (document.value.type === 'revision') {
    return [
      {
        name: 'observaciones',
        label: 'Observaciones de Revisión',
        type: 'textarea',
        required: true,
        placeholder: 'Describe las observaciones de la revisión...',
        fullWidth: true,
        rows: 4
      },
      {
        name: 'estadoDocumentos',
        label: 'Estado de Documentos',
        type: 'select',
        required: true,
        options: [
          { value: 'aprobado', label: '✅ Aprobado' },
          { value: 'observado', label: '⚠️ Con Observaciones' },
          { value: 'rechazado', label: '❌ Rechazado' }
        ]
      },
      {
        name: 'comentariosAdicionales',
        label: 'Comentarios Adicionales',
        type: 'textarea',
        required: false,
        placeholder: 'Comentarios adicionales...',
        fullWidth: true,
        rows: 3
      }
    ];
  }
  
  return [];
};

const updateFormField = (fieldName: string, value: string) => {
  if (!document.value.formData) {
    document.value.formData = {};
  }
  document.value.formData[fieldName] = value;
  document.value.updatedAt = new Date().toISOString();
};

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleDateString('es-ES');
};

const formatTime = (dateString: string) => {
  return new Date(dateString).toLocaleTimeString('es-ES', {
    hour: '2-digit',
    minute: '2-digit'
  });
};

const formatFileSize = (bytes?: number) => {
  if (!bytes) return 'N/A';
  const sizes = ['Bytes', 'KB', 'MB', 'GB'];
  const i = Math.floor(Math.log(bytes) / Math.log(1024));
  return Math.round(bytes / Math.pow(1024, i) * 100) / 100 + ' ' + sizes[i];
};

// Actions
const navigateToStep = (step: ProcessStep) => {
  if (step.documentId) {
    navigateTo(`/secretaria/documentos/${step.documentId}`);
  }
};

const editDocument = () => {
  showContentModal.value = true;
};

const sendForApproval = () => {
  document.value.status = 'pending_review';
  
  recentActivities.value.unshift({
    id: Date.now().toString(),
    type: 'updated',
    description: 'Documento enviado para aprobación',
    user: 'Secretaria María',
    timestamp: new Date().toISOString(),
    icon: '📨'
  });
  
  alert('Documento enviado para aprobación');
};

const navigateToSign = () => {
  navigateTo(`/secretaria/firmar/${document.value.id}`);
};

const downloadDocument = () => {
  alert(`Descargando documento: ${document.value.name}`);
};

const viewAnnex = (annex: Annex) => {
  alert(`Viendo anexo: ${annex.name}`);
};

const downloadAnnex = (annex: Annex) => {
  alert(`Descargando anexo: ${annex.name}`);
};

// Handlers de Modales
const handleApproved = (comments: string) => {
  document.value.status = 'approved';
  
  recentActivities.value.unshift({
    id: Date.now().toString(),
    type: 'approved',
    description: 'Documento aprobado',
    user: 'Mayordomo Juan',
    timestamp: new Date().toISOString(),
    icon: '✅'
  });
  
  // Avanzar al siguiente paso si es el último aprobador
  if (currentStep.value) {
    currentStep.value.completed = true;
    currentStep.value.completedAt = new Date().toISOString();
  }
};

const handleRejected = (comments: string) => {
  document.value.status = 'rejected';
  
  recentActivities.value.unshift({
    id: Date.now().toString(),
    type: 'rejected',
    description: 'Documento rechazado',
    user: 'Mayordomo Juan',
    timestamp: new Date().toISOString(),
    icon: '❌'
  });
};

const handleAnnexAdded = (annex: Annex) => {
  document.value.annexes.push(annex);
  
  recentActivities.value.unshift({
    id: Date.now().toString(),
    type: 'updated',
    description: `Anexo agregado: ${annex.name}`,
    user: userRole.value === 'mayordomo' ? 'Mayordomo Juan' : 'Secretaria María',
    timestamp: new Date().toISOString(),
    icon: '📎'
  });
};

const handleContentUpdated = (content: any) => {
  document.value.formData = content;
  document.value.updatedAt = new Date().toISOString();
  
  recentActivities.value.unshift({
    id: Date.now().toString(),
    type: 'updated',
    description: 'Contenido del documento actualizado',
    user: 'Secretaria María',
    timestamp: new Date().toISOString(),
    icon: '✏️'
  });
};

// Navigation (simulada)
const navigateTo = (path: string) => {
  alert(`Navegando a: ${path}`);
};
</script>

<style scoped>
/* Estilos personalizados */
.bg-gradient-to-r {
  background-size: 200% 200%;
  animation: gradient 3s ease infinite;
}

@keyframes gradient {
  0% {
    background-position: 0% 50%;
  }
  50% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0% 50%;
  }
}

/* Scroll personalizado */
::-webkit-scrollbar {
  width: 6px;
}

::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

::-webkit-scrollbar-thumb {
  background: #cbd5e0;
  border-radius: 3px;
}

::-webkit-scrollbar-thumb:hover {
  background: #a0aec0;
}
</style>