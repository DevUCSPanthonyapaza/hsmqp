<template>
  <div 
    class="bg-white rounded-xl border border-gray-200 p-4 hover:shadow-md transition-all cursor-pointer"
    @click="emit('view', document)"
  >
    <div class="flex flex-col gap-3">
      <!-- Header -->
      <div class="flex items-start justify-between">
        <div class="flex items-start gap-3 flex-1">
          <div class="text-2xl">{{ document.icon }}</div>
          <div class="flex-1 min-w-0">
            <h3 class="font-bold text-gray-900 truncate">{{ document.name }}</h3>
            <p class="text-sm text-gray-600 truncate">{{ document.type }}</p>
          </div>
        </div>
        <Badge 
          :label="document.status" 
          :severity="getStatusSeverity(document.status)"
          class="flex-shrink-0"
        />
      </div>

      <!-- Details -->
      <div class="flex flex-wrap gap-2 text-xs text-gray-500">
        <span class="flex items-center gap-1">
          <i class="pi pi-calendar"></i>
          {{ document.date }}
        </span>
        <span v-if="document.code" class="flex items-center gap-1">
          <i class="pi pi-hashtag"></i>
          {{ document.code }}
        </span>
      </div>

      <!-- Progress Bar (si existe) -->
      <div v-if="document.progress !== undefined" class="space-y-1">
        <div class="flex justify-between text-xs text-gray-600">
          <span>Progreso</span>
          <span>{{ document.progress }}%</span>
        </div>
        <ProgressBar :value="document.progress" :showValue="false" />
      </div>

      <!-- Actions -->
      <div class="flex gap-2 pt-2 border-t border-gray-100">
        <Button 
          label="Ver" 
          icon="pi pi-eye" 
          size="small"
          text
          severity="info"
          class="flex-1 text-purple-600 hover:bg-purple-50"
          @click.stop="emit('view', document)"
        />
        <Button 
          icon="pi pi-ellipsis-v" 
          size="small"
          text
          severity="secondary"
          @click.stop="emit('action', { document, action: 'menu' })"
        />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Document {
  id: string | number;
  name: string;
  type: string;
  icon?: string;
  status: string;
  date?: string;
  code?: string;
  progress?: number;
}

interface Props {
  document: Document;
}

const props = defineProps<Props>();

const emit = defineEmits<{
  view: [document: Document];
  action: [payload: { document: Document; action: string }];
}>();

const getStatusSeverity = (status: string) => {
  const severities: Record<string, any> = {
    'En Proceso': 'warning',
    'Completado': 'success',
    'Pendiente': 'secondary',
    'Rechazado': 'danger',
    'Urgente': 'danger'
  };
  return severities[status] || 'secondary';
};
</script>
