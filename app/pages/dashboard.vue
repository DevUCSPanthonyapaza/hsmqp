<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Main Content -->
    <main class="dashboard-container py-6 sm:px-6 lg:px-8">
      <ClientOnly>
        <div class="w-full px-4 py-6 sm:px-0">
          <!-- Welcome Card -->
          <div class="bg-white overflow-hidden shadow rounded-lg mb-6">
            <div class="px-4 py-5 sm:p-6">
              <h2 class="text-lg font-medium text-gray-900 mb-2">
                Bienvenido al Sistema
              </h2>
              <p class="text-gray-600">
                Has iniciado sesión exitosamente. Este es tu panel de control.
              </p>
            </div>
          </div>

          <!-- User Info Card -->
          <div class="bg-white overflow-hidden shadow rounded-lg mb-6">
            <div class="px-4 py-5 sm:p-6">
              <h3 class="text-lg font-medium text-gray-900 mb-4">
                Información del Usuario
              </h3>

              <dl class="dashboard-grid">
                <div>
                  <dt class="text-sm font-medium text-gray-500">Nombre</dt>
                  <dd class="mt-1 text-sm text-gray-900">{{ user?.name }}</dd>
                </div>

                <div>
                  <dt class="text-sm font-medium text-gray-500">Usuario</dt>
                  <dd class="mt-1 text-sm text-gray-900">{{ user?.username }}</dd>
                </div>

                <div>
                  <dt class="text-sm font-medium text-gray-500">Email</dt>
                  <dd class="mt-1 text-sm text-gray-900">{{ user?.email }}</dd>
                </div>

                <div>
                  <dt class="text-sm font-medium text-gray-500">Rol</dt>
                  <dd class="mt-1 text-sm text-gray-900">{{ user?.role?.name }}</dd>
                </div>

                <div>
                  <dt class="text-sm font-medium text-gray-500">Estado</dt>
                  <dd class="mt-1">
                    <span
                      class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                      {{ user?.active ? 'Activo' : 'Inactivo' }}
                    </span>
                  </dd>
                </div>

                <div>
                  <dt class="text-sm font-medium text-gray-500">Email verificado</dt>
                  <dd class="mt-1">
                    <span :class="[
                      'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                      user?.email_verified
                        ? 'bg-green-100 text-green-800'
                        : 'bg-yellow-100 text-yellow-800'
                    ]">
                      {{ user?.email_verified ? 'Verificado' : 'Pendiente' }}
                    </span>
                  </dd>
                </div>
              </dl>
            </div>
          </div>

          <!-- Permissions Card -->
          <div class="bg-white overflow-hidden shadow rounded-lg mb-6">
            <div class="px-4 py-5 sm:p-6">
              <h3 class="text-lg font-medium text-gray-900 mb-4">
                Permisos del Usuario
              </h3>

              <div class="grid grid-cols-1 gap-2 sm:grid-cols-3">
                <div v-for="(hasPermission, permission) in user?.role?.permissions" :key="permission">
                  <span :class="[
                    'inline-flex items-center px-3 py-1 rounded-full text-sm font-medium',
                    hasPermission
                      ? 'bg-green-100 text-green-800'
                      : 'bg-gray-100 text-gray-800'
                  ]">
                    {{ permission }}: {{ hasPermission ? 'Sí' : 'No' }}
                  </span>
                </div>
              </div>
            </div>
          </div>

          <!-- Admin Section (only for admins) -->
          <div v-if="hasPermission('admin')" class="bg-white overflow-hidden shadow rounded-lg border-l-4 border-purple-500">
            <div class="px-4 py-5 sm:p-6">
              <h3 class="text-lg font-medium text-gray-900 mb-4">
                Panel de Administración
              </h3>
              <p class="text-gray-600 mb-4">
                Tienes permisos de administrador. Aquí puedes gestionar el sistema.
              </p>

              <div class="space-y-2">
                <NuxtLink to="/admin/users"
                  class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500">
                  Gestionar Usuarios
                </NuxtLink>
                
                <NuxtLink to="/admin/configuracion" class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500">
                  Configuración
                </NuxtLink>
              </div>
            </div>
          </div>

        </div>
      </ClientOnly>
    </main>
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  middleware: 'auth',
  ssr: false
})

const { user, hasPermission, verifyToken, token } = useAuth()

// Verificar usuario al montar el componente
onMounted(async () => {
  if (token.value && !user.value) {
    await verifyToken()
  }
})
</script>