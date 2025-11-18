<template>
  <Card class="mb-6">
    <template #title>
      <div class="flex justify-between items-center">
        <span class="flex items-center">
          <i class="pi pi-exclamation-triangle text-red-500 mr-2"></i>
          DOCUMENTOS URGENTES (Vencen pronto)
        </span>
        <Button 
          icon="pi pi-chevron-down" 
          text 
          rounded 
          @click="expanded = !expanded"
          :class="{ 'rotate-180': !expanded }"
        />
      </div>
    </template>
    <template #content>
      <div v-if="expanded">
        <div 
          v-for="doc in documents" 
          :key="doc.id"
          class="urgent-document-item p-3 mb-3 border-l-4 rounded-r transition-colors"
          :class="getPriorityClass(doc.priority)"
        >
          <div class="flex justify-between items-start">
            <div class="flex-1">
              <div class="flex items-center mb-1">
                <i class="pi pi-exclamation-triangle mr-2" :class="getPriorityIconClass(doc.priority)"></i>
                <span class="font-semibold text-gray-900">{{ doc.title }}</span>
              </div>
              <div class="text-sm text-gray-600 ml-4">
                Flujo: {{ doc.flow }} • {{ doc.documentNumber }}
              </div>
              <div class="text-sm text-gray-500 ml-4">
                Creado: {{ formatDate(doc.createdDate) }} • 
                <span :class="getDueDateClass(doc.dueDate)">
                  {{ getDueDateText(doc.dueDate) }}
                </span>
              </div>
            </div>
            <div class="flex space-x-2 ml-4">
              <Button 
                v-for="action in doc.actions" 
                :key="action"
                :label="action" 
                text
                size="small"
                class="action-btn"
                @click="handleAction(doc, action)"
              />
            </div>
          </div>
        </div>
      </div>
      <div v-else class="text-center text-gray-500 py-4">
        Lista contraída - {{ documents.length }} documentos urgentes
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import type { UrgentDocument } from '~/shared/types/dashboard';

interface Props {
  documents: UrgentDocument[];
}

const props = defineProps<Props>();
const emit = defineEmits<{
  documentAction: [document: UrgentDocument, action: string];
}>();

const expanded = ref(true);

const getPriorityClass = (priority: string) => {
  const classes = {
    high: 'border-red-500 bg-red-50',
    medium: 'border-orange-500 bg-orange-50',
    low: 'border-blue-500 bg-blue-50'
  };
  return classes[priority as keyof typeof classes] || classes.medium;
};

const getPriorityIconClass = (priority: string) => {
  const classes = {
    high: 'text-red-500',
    medium: 'text-orange-500',
    low: 'text-blue-500'
  };
  return classes[priority as keyof typeof classes] || classes.medium;
};

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleDateString('es-ES');
};

const getDueDateText = (dueDate: string) => {
  const today = new Date();
  const due = new Date(dueDate);
  const diffTime = due.getTime() - today.getTime();
  const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
  
  if (diffDays === 0) return 'Vence hoy';
  if (diffDays === 1) return '1 día';
  return `${diffDays} días`;
};

const getDueDateClass = (dueDate: string) => {
  const today = new Date();
  const due = new Date(dueDate);
  const diffTime = due.getTime() - today.getTime();
  const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
  
  if (diffDays <= 0) return 'text-red-600 font-semibold';
  if (diffDays <= 2) return 'text-orange-600 font-semibold';
  return 'text-blue-600';
};

const handleAction = (document: UrgentDocument, action: string) => {
  emit('documentAction', document, action);
};
</script>

<style scoped>
.urgent-document-item {
  transition: all 0.2s ease;
}

.urgent-document-item:hover {
  transform: translateX(2px);
}

.action-btn {
  transition: all 0.2s ease;
}

.action-btn:hover {
  background-color: rgba(0, 0, 0, 0.04);
}

.rotate-180 {
  transform: rotate(180deg);
  transition: transform 0.3s ease;
}
</style>