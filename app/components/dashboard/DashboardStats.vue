<template>
  <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
    <Card 
      v-for="stat in stats" 
      :key="stat.id"
      class="dashboard-stat-card cursor-pointer transition-all duration-300 hover:shadow-lg"
      @click="handleStatClick(stat.id)"
    >
      <template #content>
        <div class="flex justify-between items-center">
          <div>
            <div class="text-2xl font-bold text-gray-900 dark:text-white">
              {{ stat.value }}
            </div>
            <div class="text-sm text-gray-600 dark:text-gray-400 mt-1">
              {{ stat.label }}
            </div>
          </div>
          <div 
            class="p-3 rounded-full"
            :class="stat.bgColor"
          >
            <i :class="stat.icon" class="text-white text-xl"></i>
          </div>
        </div>
        <div 
          v-if="stat.trend"
          class="flex items-center mt-2 text-xs"
          :class="stat.trendColor"
        >
          <i :class="stat.trendIcon"></i>
          <span class="ml-1">{{ stat.trendValue }}</span>
        </div>
      </template>
    </Card>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue';

interface StatCard {
  id: string;
  label: string;
  value: number;
  icon: string;
  bgColor: string;
  trend?: 'up' | 'down' | 'same';
  trendValue?: string;
  trendIcon?: string;
  trendColor?: string;
}

const props = defineProps<{
  metrics: {
    pending: number;
    inProgress: number;
    completed: number;
    urgent: number;
  };
  isMayordomo?: boolean;
}>();

const emit = defineEmits<{
  statClick: [statId: string];
}>();

const stats = computed<StatCard[]>(() => {
  const baseStats: StatCard[] = props.isMayordomo 
    ? [
        {
          id: 'pending-approval',
          label: 'Por Aprobar',
          value: props.metrics.pending,
          icon: 'pi pi-clock',
          bgColor: 'bg-blue-500',
          trend: 'up',
          trendValue: '+2 esta semana',
          trendIcon: 'pi pi-arrow-up',
          trendColor: 'text-green-600'
        },
        {
          id: 'reviewed-today',
          label: 'Revisados Hoy',
          value: props.metrics.inProgress,
          icon: 'pi pi-eye',
          bgColor: 'bg-green-500',
          trend: 'same',
          trendValue: 'Sin cambios',
          trendIcon: 'pi pi-minus',
          trendColor: 'text-gray-600'
        },
        {
          id: 'urgent-48h',
          label: 'Urgentes (48h)',
          value: props.metrics.urgent,
          icon: 'pi pi-exclamation-triangle',
          bgColor: 'bg-red-500',
          trend: 'down',
          trendValue: '-1',
          trendIcon: 'pi pi-arrow-down',
          trendColor: 'text-orange-600'
        }
      ]
    : [
        {
          id: 'pending',
          label: 'Pendientes',
          value: props.metrics.pending,
          icon: 'pi pi-clock',
          bgColor: 'bg-blue-500',
          trend: 'up',
          trendValue: '+3 esta semana',
          trendIcon: 'pi pi-arrow-up',
          trendColor: 'text-orange-600'
        },
        {
          id: 'in-progress',
          label: 'En Proceso',
          value: props.metrics.inProgress,
          icon: 'pi pi-sync',
          bgColor: 'bg-yellow-500',
          trend: 'same',
          trendValue: 'Sin cambios',
          trendIcon: 'pi pi-minus',
          trendColor: 'text-gray-600'
        },
        {
          id: 'completed',
          label: 'Completados',
          value: props.metrics.completed,
          icon: 'pi pi-check',
          bgColor: 'bg-green-500',
          trend: 'up',
          trendValue: '+5 este mes',
          trendIcon: 'pi pi-arrow-up',
          trendColor: 'text-green-600'
        },
        {
          id: 'urgent',
          label: 'Urgentes',
          value: props.metrics.urgent,
          icon: 'pi pi-exclamation-triangle',
          bgColor: 'bg-red-500',
          trend: 'down',
          trendValue: '-2',
          trendIcon: 'pi pi-arrow-down',
          trendColor: 'text-green-600'
        }
      ];

  return baseStats;
});

const handleStatClick = (statId: string) => {
  emit('statClick', statId);
};
</script>

<style scoped>
.dashboard-stat-card {
  transition: all 0.3s ease;
}

.dashboard-stat-card:hover {
  transform: translateY(-2px);
}
</style>