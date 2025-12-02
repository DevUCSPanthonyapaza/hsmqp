<template>
  <header 
    class="bg-gradient-to-r from-purple-50 via-purple-100 to-indigo-50 shadow-md border-b border-purple-200/40 fixed top-0 z-30 backdrop-blur-sm transition-all duration-300"
    :class="[
      sidebarExpanded ? 'lg:left-72 lg:w-[calc(100%-288px)]' : 'lg:left-20 lg:w-[calc(100%-80px)]',
      'left-0 w-full' // Comportamiento móvil por defecto
    ]"
  >
    <div class="flex items-center justify-between h-16 px-4 sm:px-6 w-full">
      <!-- Sección izquierda: Botón menú móvil -->
      <div class="flex items-center flex-shrink-0">
        <!-- Menu Button for Mobile -->
        <button 
          v-if="isMobile"
          @click="toggleSidebar"
          class="p-2 rounded-lg bg-white/80 backdrop-blur-sm border border-purple-200/50 hover:bg-white transition-all duration-300 lg:hidden mr-4"
        >
          <svg class="h-6 w-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
          </svg>
        </button>
      </div>

      <!-- Sección derecha: User Menu - SIEMPRE PEGADO A LA DERECHA -->
      <div class="flex items-center justify-end flex-shrink-0">
        <div class="relative" ref="userMenuRef">
          <button 
            @click="showUserMenu = !showUserMenu"
            type="button" 
            class="flex items-center space-x-2 sm:space-x-3 bg-white/80 backdrop-blur-sm rounded-xl px-3 sm:px-4 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-purple-300 focus:ring-offset-1 hover:bg-white transition-all duration-300 border border-purple-200/50 shadow-sm" 
            id="user-menu-button" 
            aria-expanded="false" 
            aria-haspopup="true"
          >
            <!-- Avatar con gradiente suave -->
            <div class="h-8 w-8 sm:h-9 sm:w-9 rounded-full bg-gradient-to-br from-purple-300 to-indigo-300 flex items-center justify-center shadow-sm">
              <span class="text-xs sm:text-sm font-semibold text-purple-800">
                {{ getUserInitials() }}
              </span>
            </div>
            
            <!-- Información del usuario -->
            <div class="hidden md:block text-left">
              <p class="text-sm font-semibold text-gray-800">
                {{ user?.name || user?.username }}
              </p>
              <p class="text-xs text-gray-600">
                {{ user?.role?.name || 'Usuario' }}
              </p>
            </div>
            
            <!-- Ícono de flecha -->
            <svg class="h-4 w-4 text-gray-600 transition-transform duration-300" 
                 :class="showUserMenu ? 'rotate-180' : ''"
                 fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
            </svg>
          </button>
          
          <!-- Dropdown Menu Modernizado -->
          <Transition
            enter-active-class="transition ease-out duration-300"
            enter-from-class="transform opacity-0 scale-95 -translate-y-2"
            enter-to-class="transform opacity-100 scale-100 translate-y-0"
            leave-active-class="transition ease-in duration-200"
            leave-from-class="transform opacity-100 scale-100 translate-y-0"
            leave-to-class="transform opacity-0 scale-95 -translate-y-2"
          >
            <div 
              v-show="showUserMenu"
              class="origin-top-right absolute right-0 mt-2 w-80 rounded-2xl shadow-2xl py-3 bg-white/95 backdrop-blur-xl ring-1 ring-white/20 focus:outline-none z-50 overflow-hidden" 
              role="menu" 
              aria-orientation="vertical" 
              aria-labelledby="user-menu-button" 
              tabindex="-1"
            >
              <!-- Fondo decorativo -->
              <div class="absolute inset-0 bg-gradient-to-br from-purple-50 via-white to-indigo-50 opacity-95"></div>
              
              <!-- User Info -->
              <div class="relative px-4 sm:px-6 py-4 border-b border-purple-100">
                <div class="flex items-center space-x-3 sm:space-x-4">
                  <div class="h-10 w-10 sm:h-12 sm:w-12 rounded-full bg-gradient-to-br from-purple-300 to-indigo-300 flex items-center justify-center shadow-sm">
                    <span class="text-sm font-bold text-purple-800">
                      {{ getUserInitials() }}
                    </span>
                  </div>
                  <div class="flex-1 min-w-0">
                    <p class="text-base sm:text-lg font-bold text-gray-900 truncate">{{ user?.name || user?.username }}</p>
                    <p class="text-xs sm:text-sm text-gray-600 truncate">{{ user?.email }}</p>
                    <span class="inline-flex items-center px-2 sm:px-3 py-1 rounded-full text-xs font-semibold bg-purple-100 text-purple-700 border border-purple-200 mt-2">
                      {{ user?.role?.name || 'Sin rol asignado' }}
                    </span>
                  </div>
                </div>
              </div>
              
              <!-- Menu Items -->
              <div class="relative py-2">
                <NuxtLink 
                  to="/profile" 
                  class="group flex items-center px-4 sm:px-6 py-3 text-sm text-gray-700 hover:bg-purple-50 transition-all duration-200" 
                  role="menuitem" 
                  tabindex="-1"
                  @click="showUserMenu = false"
                >
                  <div class="mr-3 sm:mr-4 p-2 rounded-lg bg-purple-100 group-hover:bg-purple-200 transition-colors duration-200">
                    <svg class="h-4 w-4 sm:h-5 sm:w-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-semibold text-gray-900">Mi Perfil</p>
                    <p class="text-xs text-gray-500 hidden sm:block">Gestiona tu información personal</p>
                  </div>
                </NuxtLink>
                
                <!-- Gestión de Usuarios (solo Superadministrador) -->
                <NuxtLink 
                  v-if="user?.role?.name === 'Superadministrador'"
                  to="/admin/usuarios" 
                  class="group flex items-center px-4 sm:px-6 py-3 text-sm text-gray-700 hover:bg-purple-50 transition-all duration-200" 
                  role="menuitem" 
                  tabindex="-1"
                  @click="showUserMenu = false"
                >
                  <div class="mr-3 sm:mr-4 p-2 rounded-lg bg-indigo-100 group-hover:bg-indigo-200 transition-colors duration-200">
                    <svg class="h-4 w-4 sm:h-5 sm:w-5 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-semibold text-gray-900">Gestión de Usuarios</p>
                    <p class="text-xs text-gray-500 hidden sm:block">Administrar usuarios y roles</p>
                  </div>
                </NuxtLink>
                
                <NuxtLink 
                  to="/configuracion" 
                  class="group flex items-center px-4 sm:px-6 py-3 text-sm text-gray-700 hover:bg-purple-50 transition-all duration-200" 
                  role="menuitem" 
                  tabindex="-1"
                  @click="showUserMenu = false"
                >
                  <div class="mr-3 sm:mr-4 p-2 rounded-lg bg-purple-100 group-hover:bg-purple-200 transition-colors duration-200">
                    <svg class="h-4 w-4 sm:h-5 sm:w-5 text-purple-600" xmlns="http://www.w3.org/2000/svg" width="24" height="24"  
                         fill="none" viewBox="0 0 24 24" stroke="currentColor">
                      <path d="M12 8c-2.21 0-4 1.79-4 4s1.79 4 4 4 4-1.79 4-4-1.79-4-4-4m0 6c-1.08 0-2-.92-2-2s.92-2 2-2 2 .92 2 2-.92 2-2 2"></path>
                      <path d="m20.42 13.4-.51-.29c.05-.37.08-.74.08-1.11s-.03-.74-.08-1.11l.51-.29c.96-.55 1.28-1.78.73-2.73l-1-1.73a2.006 2.006 0 0 0-2.73-.73l-.53.31c-.58-.46-1.22-.83-1.9-1.11v-.6c0-1.1-.9-2-2-2h-2c-1.1 0-2 .9-2 2v.6c-.67.28-1.31.66-1.9 1.11l-.53-.31c-.96-.55-2.18-.22-2.73.73l-1 1.73c-.55.96-.22 2.18.73 2.73l.51.29c-.05.37-.08.74-.08 1.11s.03.74.08 1.11l-.51.29c-.96.55-1.28 1.78-.73 2.73l1 1.73c.55.95 1.77 1.28 2.73.73l.53-.31c.58.46 1.22.83 1.9 1.11v.6c0 1.1.9 2 2 2h2c1.1 0 2-.9 2-2v-.6a8.7 8.7 0 0 0 1.9-1.11l.53.31c.95.55 2.18.22 2.73-.73l1-1.73c.55-.96.22-2.18-.73-2.73m-2.59-2.78c.11.45.17.92.17 1.38s-.06.92-.17 1.38a1 1 0 0 0 .47 1.11l1.12.65-1 1.73-1.14-.66c-.38-.22-.87-.16-1.19.14-.68.65-1.51 1.13-2.38 1.4-.42.13-.71.52-.71.96v1.3h-2v-1.3c0-.44-.29-.83-.71-.96-.88-.27-1.7-.75-2.38-1.4a1.01 1.01 0 0 0-1.19-.15l-1.14.66-1-1.73 1.12-.65c.39-.22.58-.68.47-1.11-.11-.45-.17-.92-.17-1.38s.06-.93.17-1.38A1 1 0 0 0 5.7 9.5l-1.12-.65 1-1.73 1.14.66c.38.22.87.16 1.19-.14.68-.65 1.51-1.13 2.38-1.4.42-.13.71-.52.71-.96v-1.3h2v1.3c0 .44.29.83.71.96.88.27 1.7.75 2.38 1.4.32.31.81.36 1.19.14l1.14-.66 1 1.73-1.12.65c-.39.22-.58.68-.47 1.11Z"></path>
                    </svg>
                  </div>
                  <div>
                    <p class="font-semibold text-gray-900">Configuración</p>
                    <p class="text-xs text-gray-500 hidden sm:block">Ajustes del sistema</p>
                  </div>
                </NuxtLink>
                
                <!-- Separador -->
                <div class="border-t border-purple-100 my-2"></div>
                
                <button 
                  @click="handleLogout" 
                  class="group flex items-center w-full text-left px-4 sm:px-6 py-3 text-sm text-gray-700 hover:bg-red-50 transition-all duration-200" 
                  role="menuitem" 
                  tabindex="-1"
                >
                  <div class="mr-3 sm:mr-4 p-2 rounded-lg bg-red-100 group-hover:bg-red-200 transition-colors duration-200">
                    <svg class="h-4 w-4 sm:h-5 sm:w-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-semibold text-gray-900">Cerrar Sesión</p>
                    <p class="text-xs text-gray-500 hidden sm:block">Salir del sistema</p>
                  </div>
                </button>
              </div>
            </div>
          </Transition>
        </div>
      </div>
    </div>
  </header>
</template>

<script setup lang="ts">
// Props
interface Props {
  sidebarExpanded: boolean
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  'toggle-sidebar': []
}>()

// Composables
const { user, logout } = useAuth()
const router = useRouter()
const route = useRoute()

// Estado reactivo para menús
const showUserMenu = ref(false)
const userMenuRef = ref<HTMLElement | null>(null)
const isMobile = ref(false)

// Detectar si es móvil
const checkMobile = () => {
  if (process.client) {
    isMobile.value = window.innerWidth < 1024
  }
}

// Cerrar menú de usuario al hacer clic fuera
const handleClickOutside = (event: Event) => {
  if (userMenuRef.value && !userMenuRef.value.contains(event.target as Node)) {
    showUserMenu.value = false
  }
}

onMounted(() => {
  if (process.client) {
    checkMobile()
    window.addEventListener('resize', checkMobile)
    document.addEventListener('click', handleClickOutside)
  }
})

onUnmounted(() => {
  if (process.client) {
    window.removeEventListener('resize', checkMobile)
    document.removeEventListener('click', handleClickOutside)
  }
})

// Funciones
const getUserInitials = (): string => {
  if (!user.value) return 'HS'
  const name = user.value.name || user.value.username || ''
  return name
    .split(' ')
    .map(word => word.charAt(0))
    .join('')
    .toUpperCase()
    .slice(0, 2)
}

const getPageTitle = (): string => {
  const routeName = route.name?.toString() || ''
  const titles: Record<string, string> = {
    'index': 'Dashboard',
    'dashboard': 'Dashboard',
    'profile': 'Mi Perfil',
    'admin-usuarios': 'Gestión de Usuarios',
    'configuracion': 'Configuración'
  }
  return titles[routeName] || 'Sistema de Asistencia'
}

const handleLogout = async () => {
  showUserMenu.value = false
  await logout()
  await router.push('/login')
}

const toggleSidebar = () => {
  emit('toggle-sidebar')
}
</script>

<style scoped>
/* Efectos de transición mejorados */
.header-transition {
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

/* Mejora en el backdrop blur */
.backdrop-blur-lg {
  backdrop-filter: blur(16px);
}

/* Sombras suaves */
.shadow-soft {
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
}

/* Gradientes sutiles */
.gradient-overlay {
  background: linear-gradient(135deg, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0.05) 100%);
}
</style>