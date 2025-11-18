<template>
  <div class="min-h-screen bg-gradient-to-br from-indigo-50 via-white to-purple-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
        <div class="flex justify-between items-center">
          <div>
            <h1 class="text-3xl font-bold text-gray-900">Gestión de Usuarios</h1>
            <p class="mt-1 text-sm text-gray-600">Administra usuarios y sus roles en el sistema</p>
          </div>
          <button
            v-if="puedeCrearUsuarios"
            @click="abrirModalCrear"
            class="inline-flex items-center gap-2 px-4 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700 transition-colors duration-200 shadow-sm"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
            </svg>
            Nuevo Usuario
          </button>
        </div>
      </div>
    </div>

    <!-- Filtros y búsqueda -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
          <!-- Búsqueda -->
          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-gray-700 mb-1">Buscar</label>
            <input
              v-model="filtros.busqueda"
              @input="buscarUsuarios"
              type="text"
              placeholder="Nombre, email o usuario..."
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
            />
          </div>

          <!-- Filtro por rol -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Rol</label>
            <select
              v-model="filtros.role"
              @change="cargarUsuarios"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
            >
              <option value="">Todos los roles</option>
              <option v-for="rol in roles" :key="rol.id" :value="rol.id">
                {{ rol.name }}
              </option>
            </select>
          </div>

          <!-- Filtro por estado -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
            <select
              v-model="filtros.estado"
              @change="cargarUsuarios"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
            >
              <option value="">Todos</option>
              <option value="true">Activos</option>
              <option value="false">Inactivos</option>
            </select>
          </div>
        </div>
      </div>

      <!-- Estadísticas -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mt-6">
        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4">
          <div class="flex items-center">
            <div class="p-3 bg-indigo-100 rounded-lg">
              <svg class="w-6 h-6 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-gray-600">Total Usuarios</p>
              <p class="text-2xl font-bold text-gray-900">{{ totalUsuarios }}</p>
            </div>
          </div>
        </div>

        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4">
          <div class="flex items-center">
            <div class="p-3 bg-green-100 rounded-lg">
              <svg class="w-6 h-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-gray-600">Activos</p>
              <p class="text-2xl font-bold text-gray-900">{{ usuariosActivos }}</p>
            </div>
          </div>
        </div>

        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4">
          <div class="flex items-center">
            <div class="p-3 bg-yellow-100 rounded-lg">
              <svg class="w-6 h-6 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-gray-600">Inactivos</p>
              <p class="text-2xl font-bold text-gray-900">{{ usuariosInactivos }}</p>
            </div>
          </div>
        </div>

        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4">
          <div class="flex items-center">
            <div class="p-3 bg-purple-100 rounded-lg">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-gray-600">Roles</p>
              <p class="text-2xl font-bold text-gray-900">{{ roles.length }}</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Tabla de usuarios -->
      <div class="mt-6 bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden">
        <div v-if="cargando" class="p-8 text-center">
          <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-indigo-600"></div>
          <p class="mt-2 text-gray-600">Cargando usuarios...</p>
        </div>

        <div v-else-if="usuarios.length === 0" class="p-8 text-center">
          <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
          </svg>
          <h3 class="mt-2 text-sm font-medium text-gray-900">No hay usuarios</h3>
          <p class="mt-1 text-sm text-gray-500">Comienza creando un nuevo usuario.</p>
        </div>

        <div v-else class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Usuario</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Rol</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Contacto</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Creado</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="usuario in usuarios" :key="usuario.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="flex items-center">
                    <div class="flex-shrink-0 h-10 w-10">
                      <div class="h-10 w-10 rounded-full bg-gradient-to-br from-indigo-400 to-purple-400 flex items-center justify-center">
                        <span class="text-white font-semibold text-sm">
                          {{ getInitials(usuario.name) }}
                        </span>
                      </div>
                    </div>
                    <div class="ml-4">
                      <div class="text-sm font-medium text-gray-900">{{ usuario.name }}</div>
                      <div class="text-sm text-gray-500">@{{ usuario.username }}</div>
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span
                    class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium"
                    :class="getRoleBadgeClass(usuario.role?.name)"
                  >
                    {{ usuario.role?.name || 'Sin rol' }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm text-gray-900">{{ usuario.email }}</div>
                  <div class="text-sm text-gray-500">{{ usuario.telefono || '-' }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span
                    class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium"
                    :class="usuario.active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'"
                  >
                    {{ usuario.active ? 'Activo' : 'Inactivo' }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ formatearFecha(usuario.created_at) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                  <div class="flex justify-end gap-2">
                    <button
                      @click="verDetalles(usuario)"
                      class="text-indigo-600 hover:text-indigo-900"
                      title="Ver detalles"
                    >
                      <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                      </svg>
                    </button>
                    <button
                      v-if="puedeEditarUsuarios"
                      @click="editarUsuario(usuario)"
                      class="text-green-600 hover:text-green-900"
                      title="Editar"
                    >
                      <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                      </svg>
                    </button>
                    <button
                      v-if="puedeEliminarUsuarios && usuario.id !== user?.id"
                      @click="confirmarEliminar(usuario)"
                      class="text-red-600 hover:text-red-900"
                      title="Eliminar"
                    >
                      <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                      </svg>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- Paginación -->
        <div v-if="totalPaginas > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200 sm:px-6">
          <div class="flex-1 flex justify-between sm:hidden">
            <button
              @click="cambiarPagina(paginaActual - 1)"
              :disabled="paginaActual === 1"
              class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50"
            >
              Anterior
            </button>
            <button
              @click="cambiarPagina(paginaActual + 1)"
              :disabled="paginaActual === totalPaginas"
              class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50"
            >
              Siguiente
            </button>
          </div>
          <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
            <div>
              <p class="text-sm text-gray-700">
                Mostrando <span class="font-medium">{{ ((paginaActual - 1) * limite) + 1 }}</span> a 
                <span class="font-medium">{{ Math.min(paginaActual * limite, totalUsuarios) }}</span> de 
                <span class="font-medium">{{ totalUsuarios }}</span> usuarios
              </p>
            </div>
            <div>
              <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px">
                <button
                  @click="cambiarPagina(paginaActual - 1)"
                  :disabled="paginaActual === 1"
                  class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50"
                >
                  <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                </button>
                <button
                  v-for="pagina in paginas"
                  :key="pagina"
                  @click="cambiarPagina(pagina)"
                  :class="[
                    'relative inline-flex items-center px-4 py-2 border text-sm font-medium',
                    pagina === paginaActual
                      ? 'z-10 bg-indigo-50 border-indigo-500 text-indigo-600'
                      : 'bg-white border-gray-300 text-gray-500 hover:bg-gray-50'
                  ]"
                >
                  {{ pagina }}
                </button>
                <button
                  @click="cambiarPagina(paginaActual + 1)"
                  :disabled="paginaActual === totalPaginas"
                  class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50"
                >
                  <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                  </svg>
                </button>
              </nav>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal Crear/Editar Usuario -->
    <Modal
      v-model="mostrarModal"
      :title="usuarioEditando ? 'Editar Usuario' : 'Nuevo Usuario'"
      size="lg"
      :loading="guardando"
      @confirm="guardarUsuario"
      @cancel="cerrarModal"
    >
      <form @submit.prevent="guardarUsuario" class="space-y-4">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <!-- Nombre completo -->
          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Nombre Completo <span class="text-red-500">*</span>
            </label>
            <input
              v-model="formulario.name"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
              placeholder="Juan Pérez"
            />
          </div>

          <!-- Usuario -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Usuario
            </label>
            <input
              v-model="formulario.username"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
              placeholder="juanperez"
            />
            <p class="mt-1 text-xs text-gray-500">Se generará automáticamente si se deja vacío</p>
          </div>

          <!-- Email -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Email <span class="text-red-500">*</span>
            </label>
            <input
              v-model="formulario.email"
              type="email"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
              placeholder="juan@example.com"
            />
          </div>

          <!-- Contraseña (solo al crear) -->
          <div v-if="!usuarioEditando">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Contraseña <span class="text-red-500">*</span>
            </label>
            <input
              v-model="formulario.password"
              type="password"
              :required="!usuarioEditando"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
              placeholder="Mínimo 6 caracteres"
            />
          </div>

          <!-- Rol -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Rol <span class="text-red-500">*</span>
            </label>
            <select
              v-model="formulario.role_id"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
            >
              <option value="">Seleccionar rol...</option>
              <option v-for="rol in roles" :key="rol.id" :value="rol.id">
                {{ rol.name }}
              </option>
            </select>
          </div>

          <!-- Estado -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Estado
            </label>
            <select
              v-model="formulario.active"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-transparent"
            >
              <option :value="true">Activo</option>
              <option :value="false">Inactivo</option>
            </select>
          </div>
        </div>
      </form>
    </Modal>

    <!-- Modal de detalles -->
    <Modal
      v-model="mostrarModalDetalles"
      :title="'Detalles de ' + (usuarioSeleccionado?.name || 'Usuario')"
      size="lg"
      :show-confirm-button="false"
      @cancel="cerrarModalDetalles"
    >
      <div v-if="usuarioSeleccionado" class="space-y-4">
        <div class="flex items-center gap-4 pb-4 border-b">
          <div class="h-16 w-16 rounded-full bg-gradient-to-br from-indigo-400 to-purple-400 flex items-center justify-center">
            <span class="text-white font-bold text-xl">
              {{ getInitials(usuarioSeleccionado.name) }}
            </span>
          </div>
          <div>
            <h3 class="text-xl font-bold text-gray-900">{{ usuarioSeleccionado.name }}</h3>
            <p class="text-sm text-gray-500">@{{ usuarioSeleccionado.username }}</p>
            <span
              class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium mt-1"
              :class="getRoleBadgeClass(usuarioSeleccionado.role?.name)"
            >
              {{ usuarioSeleccionado.role?.name || 'Sin rol' }}
            </span>
          </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <p class="text-sm font-medium text-gray-500">Email</p>
            <p class="mt-1 text-sm text-gray-900">{{ usuarioSeleccionado.email }}</p>
          </div>
          <div>
            <p class="text-sm font-medium text-gray-500">Estado</p>
            <span
              class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium mt-1"
              :class="usuarioSeleccionado.active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'"
            >
              {{ usuarioSeleccionado.active ? 'Activo' : 'Inactivo' }}
            </span>
          </div>
          <div>
            <p class="text-sm font-medium text-gray-500">Fecha de registro</p>
            <p class="mt-1 text-sm text-gray-900">{{ formatearFecha(usuarioSeleccionado.created_at) }}</p>
          </div>
          <div v-if="usuarioSeleccionado.role" class="md:col-span-2">
            <p class="text-sm font-medium text-gray-500 mb-2">Permisos del Rol</p>
            <div class="bg-gray-50 rounded-lg p-3">
              <p class="text-sm text-gray-700">{{ usuarioSeleccionado.role.description }}</p>
            </div>
          </div>
        </div>
      </div>
    </Modal>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import Modal from '~/components/ui/Modal.vue'

definePageMeta({
  middleware: 'auth',
  layout: 'default'
})

const { user } = useAuth()
const toast = useToast()

// Estado
const cargando = ref(false)
const guardando = ref(false)
const usuarios = ref<any[]>([])
const roles = ref<any[]>([])
const mostrarModal = ref(false)
const mostrarModalDetalles = ref(false)
const usuarioEditando = ref<any>(null)
const usuarioSeleccionado = ref<any>(null)

const filtros = reactive({
  busqueda: '',
  role: '',
  estado: ''
})

const paginaActual = ref(1)
const limite = ref(10)
const totalUsuarios = ref(0)
const totalPaginas = ref(0)

let timeoutBusqueda: any = null

const formulario = reactive({
  name: '',
  username: '',
  email: '',
  password: '',
  role_id: '',
  active: true
})

// Permisos basados en rol
const puedeCrearUsuarios = computed(() => {
  return user.value?.role?.name === 'Superadministrador'
})

const puedeEditarUsuarios = computed(() => {
  return user.value?.role?.name === 'Superadministrador'
})

const puedeEliminarUsuarios = computed(() => {
  return user.value?.role?.name === 'Superadministrador'
})

// Estadísticas
const usuariosActivos = computed(() => {
  return usuarios.value.filter(u => u.active).length
})

const usuariosInactivos = computed(() => {
  return usuarios.value.filter(u => !u.active).length
})

// Paginación
const paginas = computed(() => {
  const pages = []
  const maxPages = 5
  let start = Math.max(1, paginaActual.value - Math.floor(maxPages / 2))
  let end = Math.min(totalPaginas.value, start + maxPages - 1)
  
  if (end - start < maxPages - 1) {
    start = Math.max(1, end - maxPages + 1)
  }
  
  for (let i = start; i <= end; i++) {
    pages.push(i)
  }
  
  return pages
})

// Métodos
const cargarUsuarios = async () => {
  cargando.value = true
  try {
    const params: any = {
      page: paginaActual.value,
      limit: limite.value
    }
    
    if (filtros.busqueda) params.busqueda = filtros.busqueda
    if (filtros.role) params.role = filtros.role
    if (filtros.estado !== '') params.estado = filtros.estado
    
    const response = await $fetch('/api/usuarios', { params })
    
    if (response.success) {
      usuarios.value = response.data || []
      totalUsuarios.value = response.total || 0
      totalPaginas.value = response.total_pages || 0
    }
  } catch (error: any) {
    console.error('Error al cargar usuarios:', error)
    toast.error(error.data?.message || 'Error al cargar usuarios')
  } finally {
    cargando.value = false
  }
}

const cargarRoles = async () => {
  try {
    const response = await $fetch('/api/roles')
    
    if (response.success) {
      roles.value = response.data || []
    }
  } catch (error: any) {
    console.error('Error al cargar roles:', error)
  }
}

const buscarUsuarios = () => {
  clearTimeout(timeoutBusqueda)
  timeoutBusqueda = setTimeout(() => {
    paginaActual.value = 1
    cargarUsuarios()
  }, 500)
}

const cambiarPagina = (pagina: number) => {
  if (pagina >= 1 && pagina <= totalPaginas.value) {
    paginaActual.value = pagina
    cargarUsuarios()
  }
}

const abrirModalCrear = () => {
  usuarioEditando.value = null
  resetFormulario()
  mostrarModal.value = true
}

const editarUsuario = (usuario: any) => {
  usuarioEditando.value = usuario
  formulario.name = usuario.name
  formulario.username = usuario.username
  formulario.email = usuario.email
  formulario.role_id = usuario.role_id
  formulario.active = usuario.active
  mostrarModal.value = true
}

const guardarUsuario = async () => {
  guardando.value = true
  try {
    if (usuarioEditando.value) {
      // Actualizar
      const response = await $fetch(`/api/usuarios/${usuarioEditando.value.id}`, {
        method: 'PUT',
        body: formulario
      })
      
      if (response.success) {
        toast.success('Usuario actualizado exitosamente')
        cerrarModal()
        cargarUsuarios()
      }
    } else {
      // Crear
      const response = await $fetch('/api/usuarios', {
        method: 'POST',
        body: formulario
      })
      
      if (response.success) {
        toast.success('Usuario creado exitosamente')
        cerrarModal()
        cargarUsuarios()
      }
    }
  } catch (error: any) {
    console.error('Error al guardar usuario:', error)
    toast.error(error.data?.message || 'Error al guardar usuario')
  } finally {
    guardando.value = false
  }
}

const confirmarEliminar = async (usuario: any) => {
  if (confirm(`¿Está seguro de desactivar el usuario "${usuario.name}"?`)) {
    try {
      const response = await $fetch(`/api/usuarios/${usuario.id}`, {
        method: 'DELETE'
      })
      
      if (response.success) {
        toast.success('Usuario desactivado exitosamente')
        cargarUsuarios()
      }
    } catch (error: any) {
      console.error('Error al eliminar usuario:', error)
      toast.error(error.data?.message || 'Error al eliminar usuario')
    }
  }
}

const verDetalles = (usuario: any) => {
  usuarioSeleccionado.value = usuario
  mostrarModalDetalles.value = true
}

const cerrarModal = () => {
  mostrarModal.value = false
  resetFormulario()
}

const cerrarModalDetalles = () => {
  mostrarModalDetalles.value = false
  usuarioSeleccionado.value = null
}

const resetFormulario = () => {
  formulario.name = ''
  formulario.username = ''
  formulario.email = ''
  formulario.password = ''
  formulario.role_id = ''
  formulario.active = true
}

const getInitials = (name: string) => {
  return name
    .split(' ')
    .map(word => word.charAt(0))
    .join('')
    .toUpperCase()
    .slice(0, 2)
}

const getRoleBadgeClass = (roleName: string) => {
  const classes: any = {
    'Superadministrador': 'bg-purple-100 text-purple-800',
    'Mayordomo': 'bg-blue-100 text-blue-800',
    'Secretaria': 'bg-green-100 text-green-800',
    'Tesorero': 'bg-yellow-100 text-yellow-800'
  }
  
  return classes[roleName] || 'bg-gray-100 text-gray-800'
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return '-'
  
  const date = new Date(fecha)
  return date.toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

// Inicialización
onMounted(async () => {
  await Promise.all([
    cargarRoles(),
    cargarUsuarios()
  ])
})
</script>