<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Sidebar -->
    <ClientOnly>
      <AppSidebar 
        v-if="isLoggedIn" 
        @sidebar-state-change="handleSidebarStateChange"
      />
    </ClientOnly>
    
    <!-- Header -->
    <ClientOnly>
      <AppHeader 
        v-if="isLoggedIn" 
        :class="[
          'transition-all duration-300 ease-in-out',
          sidebarExpanded ? 'ml-64' : 'ml-16'
        ]"
      />
    </ClientOnly>
    
    <!-- Main content -->
    <ClientOnly>
      <main 
        :class="[
          'transition-all duration-300 ease-in-out',
          isLoggedIn ? 'pt-16' : '',
          isLoggedIn && sidebarExpanded ? 'ml-64' : isLoggedIn ? 'ml-16' : ''
        ]"
      >
        <div class="min-h-screen">
          <slot />
        </div>
      </main>
      <template #fallback>
        <main class="transition-all duration-300 ease-in-out">
          <div class="min-h-screen">
            <slot />
          </div>
        </main>
      </template>
    </ClientOnly>
  </div>
</template>

<script setup lang="ts">
const { isLoggedIn } = useAuth()

// Estado reactivo para sidebar
const sidebarExpanded = ref(false)

// Función para manejar cambios de estado del sidebar
const handleSidebarStateChange = (expanded: boolean) => {
  sidebarExpanded.value = expanded
}
</script>

<style>
/* Estilos globales básicos */
* {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
}
</style>