<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Redirigir si no está logueado -->
    <template v-if="!isLoggedIn && !isLoginPage">
      <!-- Mostrar loader mientras redirige -->
      <div class="min-h-screen flex items-center justify-center">
        <div class="text-center">
          <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mx-auto mb-4"></div>
          <p class="text-gray-600">Redirigiendo al login...</p>
        </div>
      </div>
    </template>
    
    <template v-else-if="isLoggedIn">
      <!-- Sidebar -->
      <ClientOnly>
        <AppSidebar 
          v-if="isLoggedIn" 
          @sidebar-state-change="handleSidebarStateChange"
          ref="sidebarRef"
        />
      </ClientOnly>
      
      <!-- Header -->
      <ClientOnly>
        <AppHeader 
          v-if="isLoggedIn" 
          :sidebar-expanded="sidebarExpanded"
          @toggle-sidebar="toggleSidebar"
        />
      </ClientOnly>
      
      <!-- Main content -->
      <ClientOnly>
        <main 
          class="transition-all duration-300 ease-in-out min-h-screen"
          :class="[
            isLoggedIn ? 'pt-16' : '',
            isLoggedIn && sidebarExpanded && !isMobile ? 'lg:ml-72' : 
            isLoggedIn && !isMobile ? 'lg:ml-20' : 
            isLoggedIn ? 'ml-0' : ''
          ]"
        >
          <div class="min-h-screen">
            <slot />
          </div>
        </main>
        <template #fallback>
          <main class="min-h-screen pt-16">
            <div class="p-4 lg:p-6">
              <slot />
            </div>
          </main>
        </template>
      </ClientOnly>
    </template>
    
    <template v-else>
      <!-- Páginas públicas (login/register) - esto permite que /login.vue se muestre -->
      <slot />
    </template>
  </div>
</template>

<script setup lang="ts">
import { useAuth } from '~/composables/useAuth'
import { useRoute } from '#imports'

const { isLoggedIn } = useAuth()
const route = useRoute()
const router = useRouter()

// Estado reactivo para sidebar
const sidebarExpanded = ref(false)
const isMobile = ref(false)
const sidebarRef = ref()

// Detectar si es página de login
const isLoginPage = computed(() => {
  return route.path === '/login' || route.path === '/register' || route.path === '/'
})

// Detectar si es móvil
const checkMobile = () => {
  if (process.client) {
    isMobile.value = window.innerWidth < 1024
  }
}

// Función para manejar cambios de estado del sidebar
const handleSidebarStateChange = (expanded: boolean) => {
  sidebarExpanded.value = expanded
}

// Toggle sidebar desde header (mobile)
const toggleSidebar = () => {
  if (isMobile.value && sidebarRef.value) {
    sidebarRef.value.toggleSidebar()
  }
}

// Redirigir automáticamente si no está logueado
onMounted(() => {
  if (process.client) {
    checkMobile()
    window.addEventListener('resize', checkMobile)
    
    // Redirigir solo si estamos en cliente
    if (!isLoggedIn.value && !isLoginPage.value) {
      router.push('/login')
    }
  }
})

onUnmounted(() => {
  if (process.client) {
    window.removeEventListener('resize', checkMobile)
  }
})
</script>