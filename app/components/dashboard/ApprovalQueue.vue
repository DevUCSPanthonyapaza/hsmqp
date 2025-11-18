<template>
  <Card class="mb-6">
    <template #title>
      <div class="flex justify-between items-center">
        <span class="flex items-center">
          <i class="pi pi-crown text-yellow-600 mr-2"></i>
          DOCUMENTOS PENDIENTES DE MI APROBACIÓN
        </span>
        <div class="flex space-x-2">
          <Button 
            v-for="filter in filters" 
            :key="filter.value"
            :label="filter.label" 
            text 
            size="small"
            :severity="activeFilter === filter.value ? 'primary' : 'secondary'"
            @click="activeFilter = filter.value"
          />
        </div>
      </div>
    </template>
    <template #content>
      <div 
        v-for="item in filteredQueue" 
        :key="item.id"
        class="approval-item p-4 mb-3 border rounded-lg transition-all hover:shadow-md"
      >
        <div class="flex justify-between items-start">
          <div class="flex-1">
            <div class="flex items-center mb-2">
              <i class="pi pi-check-circle text-green-500 mr-2" v-if="item.status === 'reviewed'"></i>
              <i class="pi pi-exclamation-circle text-orange-500 mr-2" v-else-if="item.status === 'pending'"></i>
              <i class="pi pi-file-edit text-blue-500 mr-2" v-else></i>
              <span class="font-semibold text-gray-900">{{ item.title }}</span>
            </div>
            <div class="text-sm text-gray-600 ml-4 mb-1">
              Flujo: {{ item.flow }} • {{ item.documentNumber }}
            </div>
            <div class="text-sm text-gray-500 ml-4" v-if="item.amount">
              Monto: S/ {{ item.amount.toLocaleString() }}
            </div>
            <div class="text-sm text-gray-500 ml-4" v-if="item.details">
              {{ item.details }}
            </div>
          </div>
          <div class="flex space-x-2 ml-4">
            <Button 
              label="Revisar" 
              icon="pi pi-eye" 
              size="small"
              @click="handleAction(item, 'review')"
            />
            <Button 
              v-if="item.requiredAction === 'approve'"
              label="Aprobar" 
              icon="pi pi-check" 
              severity="success"
              size="small"
              @click="handleAction(item, 'approve')"
            />
            <Button 
              v-if="item.requiredAction === 'sign'"
              label="Firmar" 
              icon="pi pi-pencil" 
              severity="warning"
              size="small"
              @click="handleAction(item, 'sign')"
            />
            <Button 
              label="Delegar" 
              icon="pi pi-users" 
              text
              size="small"
              @click="handleAction(item, 'delegate')"
            />
          </div>
        </div>
      </div>
      <div v-if="filteredQueue.length === 0" class="text-center text-gray-500 py-8">
        <i class="pi pi-inbox text-4xl mb-2"></i>
        <div>No hay documentos pendientes</div>
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import type { ApprovalItem } from '~/shared/types/dashboard';

interface Props {
  queue: ApprovalItem[];
}

const props = defineProps<Props>();
const emit = defineEmits<{
  approvalAction: [item: ApprovalItem, action: string];
}>();

const filters = [
  { label: 'Todos', value: 'all' },
  { label: 'Por Aprobar', value: 'approve' },
  { label: 'Por Firmar', value: 'sign' },
  { label: 'Revisados', value: 'reviewed' }
];

const activeFilter = ref('all');

const filteredQueue = computed(() => {
  if (activeFilter.value === 'all') return props.queue;
  if (activeFilter.value === 'reviewed') {
    return props.queue.filter(item => item.status === 'reviewed');
  }
  return props.queue.filter(item => item.requiredAction === activeFilter.value);
});

const handleAction = (item: ApprovalItem, action: string) => {
  emit('approvalAction', item, action);
};
</script>

<style scoped>
.approval-item {
  transition: all 0.3s ease;
}

.approval-item:hover {
  border-color: #3b82f6;
}
</style>