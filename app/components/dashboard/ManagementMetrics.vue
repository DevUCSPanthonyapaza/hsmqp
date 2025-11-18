<template>
  <Card class="mb-6">
    <template #title>
      <div class="flex justify-between items-center">
        <span>MÉTRICAS DE GESTIÓN</span>
        <Button 
          icon="pi pi-download" 
          label="Exportar" 
          text
          size="small"
          @click="exportMetrics"
        />
      </div>
    </template>
    <template #content>
      <DataTable :value="metrics" class="p-datatable-sm">
        <Column field="metric" header="Métrica">
          <template #body="{ data }">
            <span class="font-medium">{{ data.metric }}</span>
          </template>
        </Column>
        <Column field="current" header="Actual" class="text-center">
          <template #body="{ data }">
            <span class="font-bold text-lg">{{ data.current }}</span>
          </template>
        </Column>
        <Column field="change" header="Vs. Mes Anterior">
          <template #body="{ data }">
            <div class="flex items-center justify-end" :class="getTrendColor(data.trend)">
              <i :class="getTrendIcon(data.trend)" class="mr-1"></i>
              <span>{{ data.change }}</span>
            </div>
          </template>
        </Column>
      </DataTable>
    </template>
  </Card>
</template>

<script setup lang="ts">
import type { ManagementMetric } from '~/shared/types/dashboard';

interface Props {
  metrics: ManagementMetric[];
}

defineProps<Props>();

const getTrendIcon = (trend: string) => {
  const icons = {
    up: 'pi pi-arrow-up',
    down: 'pi pi-arrow-down',
    same: 'pi pi-minus'
  };
  return icons[trend as keyof typeof icons] || 'pi pi-minus';
};

const getTrendColor = (trend: string) => {
  const colors = {
    up: 'text-green-600',
    down: 'text-red-600',
    same: 'text-gray-600'
  };
  return colors[trend as keyof typeof colors] || 'text-gray-600';
};

const exportMetrics = () => {
  // Implementar exportación a PDF/Excel
  console.log('Exportando métricas...');
};
</script>