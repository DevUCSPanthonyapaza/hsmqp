<!-- app/components/dashboard/CountdownTimer.vue -->
<template>
  <div class="flex items-center space-x-1 px-2 py-1 bg-red-100 rounded">
    <i class="pi pi-clock text-red-600 text-xs"></i>
    <span class="text-red-600 font-mono text-xs">{{ timeLeft }}</span>
  </div>
</template>

<script setup lang="ts">
interface Props {
  dueDate: string;
}

const props = defineProps<Props>();

const timeLeft = ref('');

const updateTimer = () => {
  const now = new Date();
  const due = new Date(props.dueDate);
  due.setHours(23, 59, 59, 999); // Fin del día
  
  const diff = due.getTime() - now.getTime();
  
  if (diff <= 0) {
    timeLeft.value = '00:00:00';
    return;
  }
  
  const hours = Math.floor(diff / (1000 * 60 * 60));
  const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
  const seconds = Math.floor((diff % (1000 * 60)) / 1000);
  
  timeLeft.value = `${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
};

onMounted(() => {
  updateTimer();
  const interval = setInterval(updateTimer, 1000);
  
  onUnmounted(() => {
    clearInterval(interval);
  });
});
</script>