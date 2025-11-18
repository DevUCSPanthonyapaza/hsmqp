<template>
  <Card class="mb-6">
    <template #title>
      <div class="flex items-center">
        <i class="pi pi-bell text-blue-500 mr-2"></i>
        RECORDATORIOS IMPORTANTES
      </div>
    </template>
    <template #content>
      <div 
        v-for="reminder in reminders" 
        :key="reminder.title"
        class="reminder-item p-3 mb-2 rounded-lg border-l-4 transition-colors"
        :class="getReminderClass(reminder.type)"
      >
        <div class="flex items-center">
          <i :class="getReminderIcon(reminder.type)" class="mr-3 text-lg"></i>
          <div class="flex-1">
            <div class="font-medium text-gray-900">{{ reminder.title }}</div>
            <div class="text-sm text-gray-600">{{ formatDate(reminder.date) }}</div>
          </div>
        </div>
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
import type { Reminder } from '~/shared/types/dashboard';

interface Props {
  reminders: Reminder[];
}

defineProps<Props>();

const getReminderIcon = (type: string) => {
  const icons = {
    meeting: 'pi pi-calendar',
    deadline: 'pi pi-clock',
    event: 'pi pi-star'
  };
  return icons[type as keyof typeof icons] || 'pi pi-info-circle';
};

const getReminderClass = (type: string) => {
  const classes = {
    meeting: 'border-blue-500 bg-blue-50',
    deadline: 'border-orange-500 bg-orange-50',
    event: 'border-purple-500 bg-purple-50'
  };
  return classes[type as keyof typeof classes] || 'border-gray-500 bg-gray-50';
};

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleDateString('es-ES', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  });
};
</script>

<style scoped>
.reminder-item {
  transition: all 0.2s ease;
}

.reminder-item:hover {
  transform: translateX(2px);
}
</style>