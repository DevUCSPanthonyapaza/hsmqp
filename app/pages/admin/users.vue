<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Main Content -->
    <main class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
      <div class="mb-6">
        <div class="flex items-center space-x-4">
          <NuxtLink to="/dashboard" class="text-indigo-600 hover:text-indigo-500">
            ← Volver al Dashboard
          </NuxtLink>
          <h1 class="text-xl font-semibold text-gray-900">Gestión de Usuarios</h1>
        </div>
      </div>
      <div class="px-4 py-6 sm:px-0">
        <div class="bg-white shadow overflow-hidden sm:rounded-md">
          <div class="px-4 py-5 sm:p-6">
            <h2 class="text-lg font-medium text-gray-900 mb-4">
              Panel de Administración - Usuarios
            </h2>
            
            <div class="bg-purple-50 border border-purple-200 rounded-md p-4 mb-6">
              <div class="flex">
                <div class="flex-shrink-0">
                  <svg class="h-5 w-5 text-purple-400" viewBox="0 0 20 20" fill="currentColor">
                    <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="ml-3">
                  <h3 class="text-sm font-medium text-purple-800">
                    Acceso de Administrador
                  </h3>
                  <div class="mt-2 text-sm text-purple-700">
                    <p>
                      Tienes permisos de administrador. Esta página está protegida y solo es accesible 
                      para usuarios con el rol "admin" o permisos de administrador.
                    </p>
                  </div>
                </div>
              </div>
            </div>

            <div class="space-y-6">
              <!-- User Info Section 
              <div>
                <h3 class="text-md font-medium text-gray-900 mb-3">Tu información</h3>
                <div class="bg-gray-50 rounded-lg p-4">
                  <dl class="grid grid-cols-1 gap-x-4 gap-y-3 sm:grid-cols-2">
                    <div>
                      <dt class="text-sm font-medium text-gray-500">Nombre</dt>
                      <dd class="mt-1 text-sm text-gray-900">{{ user?.name }}</dd>
                    </div>
                    <div>
                      <dt class="text-sm font-medium text-gray-500">Rol</dt>
                      <dd class="mt-1 text-sm text-gray-900">{{ user?.role?.name }}</dd>
                    </div>
                    <div>
                      <dt class="text-sm font-medium text-gray-500">Permisos</dt>
                      <dd class="mt-1">
                        <div class="flex flex-wrap gap-1">
                          <span 
                            v-for="(hasPermission, permission) in user?.role?.permissions" 
                            :key="permission"
                            :class="[
                              'inline-flex items-center px-2 py-1 rounded text-xs font-medium',
                              hasPermission 
                                ? 'bg-green-100 text-green-800' 
                                : 'bg-gray-100 text-gray-600'
                            ]"
                          >
                            {{ permission }}
                          </span>
                        </div>
                      </dd>
                    </div>
                  </dl>
                </div>
              </div>
               -->

              <!-- Admin Actions -->
              <div>
                <h3 class="text-md font-medium text-gray-900 mb-3">Acciones de Administrador</h3>
                <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3">
                  <div class="bg-white border border-gray-200 rounded-lg p-4 hover:shadow-md transition-shadow">
                    <h4 class="text-sm font-medium text-gray-900 mb-2">Gestionar Usuarios</h4>
                    <p class="text-sm text-gray-600 mb-3">Ver, crear, editar y eliminar usuarios del sistema.</p>
                    <button class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500">
                      Próximamente
                    </button>
                  </div>
                  
                  <div class="bg-white border border-gray-200 rounded-lg p-4 hover:shadow-md transition-shadow">
                    <h4 class="text-sm font-medium text-gray-900 mb-2">Gestionar Roles</h4>
                    <p class="text-sm text-gray-600 mb-3">Configurar roles y permisos del sistema.</p>
                    <button class="btn-primary text-sm">
                      Próximamente
                    </button>
                  </div>
                  
                  <div class="bg-white border border-gray-200 rounded-lg p-4 hover:shadow-md transition-shadow">
                    <h4 class="text-sm font-medium text-gray-900 mb-2">Sesiones Activas</h4>
                    <p class="text-sm text-gray-600 mb-3">Ver y gestionar sesiones activas de usuarios.</p>
                    <button class="btn-primary text-sm">
                      Próximamente
                    </button>
                  </div>
                </div>
              </div>

              <!-- System Stats -->
              <div>
                <h3 class="text-md font-medium text-gray-900 mb-3">Estadísticas del Sistema</h3>
                <div class="bg-gray-50 rounded-lg p-4">
                  <p class="text-sm text-gray-600">
                    Esta sección mostraría estadísticas del sistema como número de usuarios registrados,
                    sesiones activas, etc. Se implementará en futuras versiones.
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
//definePageMeta({
//  middleware: ['auth', 'admin']
//})

const { user } = useAuth()
</script>