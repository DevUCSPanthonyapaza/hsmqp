<template>
  <div class="relative">
    <!-- Loading overlay solo en cliente -->
    <ClientOnly>
      <div v-if="isInitializing && $route.path !== '/login' && $route.path !== '/register'" 
           class="fixed inset-0 bg-gray-50 flex items-center justify-center z-50">
        <div class="text-center">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-indigo-600 mx-auto"></div>
          <p class="mt-2 text-sm text-gray-600">Cargando...</p>
        </div>
      </div>
    </ClientOnly>
    
    <!-- Content -->
    <slot />
  </div>
</template>

<script setup lang="ts">
const { isInitializing } = useAuth()
</script>