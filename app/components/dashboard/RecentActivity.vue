<template>
  <Card class="mb-6">
    <template #title>
      <div class="flex justify-between items-center">
        <span>ACTIVIDAD RECIENTE POR FLUJO</span>
        <div class="flex space-x-2">
          <Button 
            v-for="period in periods" 
            :key="period.value"
            :label="period.label" 
            text 
            size="small"
            :severity="activePeriod === period.value ? 'primary' : 'secondary'"
            @click="activePeriod = period.value"
          />
        </div>
      </div>
    </template>
    <template #content>
      <DataTable :value="activity" class="p-datatable-sm" :rows="5">
        <Column field="flow" header="Flujo">
          <template #body="{ data }">
            <div class="flex items-center">
              <i :class="data.icon" class="mr-2"></i>
              {{ data.flow }}
            </div>
          </template>
        </Column>
        <Column field="today" header="Hoy" class="text-center">
          <template #body="{ data }">
            <Badge :value="data.today" :severity="getCountSeverity(data.today)" />
          </template>
        </Column>
        <Column field="week" header="Semana" class="text-center">
          <template #body="{ data }">
            <Badge :value="data.week" severity="info" />
          </template>
        </Column>
        <Column field="status" header="Estado">
          <template #body="{ data }">
            <div class="flex items-center">
              <i :class="getStatusIcon(data.status)" class="mr-2" :style="{ color: getStatusColor(data.status) }"></i>
              <span :class="getStatusTextClass(data.status)">
                {{ getStatusText(data.status) }}
              </span>
            </div>
          </template>
        </Column>
        <Column header="Acciones">
          <template #body="{ data }">
            <Button 
              icon="pi pi-arrow-right" 
              text 
              rounded
              @click="handleFlowClick(data)"
            />
          </template>
        </Column>
      </DataTable>
    </template>
  </Card>
</template>

<script setup lang="ts">
import type { ActivityFlow } from '~/shared/types/dashboard';

interface Props {
  activity: ActivityFlow[];
}

const props = defineProps<Props>();
const emit = defineEmits<{
  flowClick: [flow: ActivityFlow];
}>();

const periods = [
  { label: 'Hoy', value: 'today' },
  { label: 'Semana', value: 'week' },
  { label: 'Mes', value: 'month' }
];

const activePeriod = ref('today');

const getCountSeverity = (count: number) => {
  if (count === 0) return 'secondary';
  if (count <= 2) return 'success';
  if (count <= 5) return 'warning';
  return 'danger';
};

const getStatusIcon = (status: string) => {
  const icons = {
    active: 'pi pi-sync',
    attention: 'pi pi-exclamation-triangle',
    normal: 'pi pi-check-circle'
  };
  return icons[status as keyof typeof icons] || 'pi pi-circle';
};

const getStatusColor = (status: string) => {
  const colors = {
    active: '#3b82f6',
    attention: '#f59e0b',
    normal: '#10b981'
  };
  return colors[status as keyof typeof colors] || '#6b7280';
};

const getStatusText = (status: string) => {
  const texts = {
    active: 'Activo',
    attention: 'Atención',
    normal: 'Normal'
  };
  return texts[status as keyof typeof texts] || status;
};

const getStatusTextClass = (status: string) => {
  const classes = {
    active: 'text-blue-600',
    attention: 'text-orange-600',
    normal: 'text-green-600'
  };
  return classes[status as keyof typeof classes] || 'text-gray-600';
};

const handleFlowClick = (flow: ActivityFlow) => {
  emit('flowClick', flow);
};
</script>