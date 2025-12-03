<template>
  <div class="p-6">
    <h2 class="text-lg font-semibold text-gray-900 mb-6">Configuración del Sistema</h2>
    
    <!-- Verificación de permisos -->
    <div v-if="!esAdmin" class="bg-red-50 border border-red-200 rounded-lg p-6 mb-6">
      <div class="flex">
        <svg class="h-12 w-12 text-red-400 mr-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.998-.833-2.732 0L4.732 16.5c-.77.833.192 2.5 1.732 2.5z" />
        </svg>
        <div>
          <h3 class="text-lg font-semibold text-red-800">Acceso Denegado</h3>
          <p class="mt-2 text-red-600">
            Solo los administradores pueden acceder a las funciones de limpieza y backup.
          </p>
          <button 
            @click="goToDashboard"
            class="mt-4 px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700"
          >
            Volver al Dashboard
          </button>
        </div>
      </div>
    </div>

    <!-- Contenido para administradores -->
    <div v-else class="space-y-6">
      <!-- Tarjeta de Limpieza de Datos -->
      <div class="bg-white rounded-lg shadow-sm border border-red-200 p-6">
        <div class="flex items-start">
          <div class="flex-shrink-0 p-3 bg-red-100 rounded-lg">
            <svg class="w-6 h-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
            </svg>
          </div>
          <div class="ml-4 flex-1">
            <h3 class="text-md font-medium text-red-900 mb-1">Limpieza de Datos</h3>
            <p class="text-sm text-red-600 mb-4">
              Elimina todos los datos transaccionales manteniendo configuraciones y usuarios.
              <span class="font-semibold block mt-1">⚠️ Esta acción no se puede deshacer.</span>
            </p>
            
            <!-- Modal de confirmación -->
            <div v-if="showConfirmDialog" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
              <div class="bg-white rounded-lg p-6 max-w-md mx-4">
                <h3 class="text-lg font-semibold text-red-700 mb-3">⚠️ Confirmar Limpieza de Datos</h3>
                <p class="text-gray-600 mb-4">
                  Estás a punto de eliminar:
                </p>
                <ul class="list-disc pl-5 text-sm text-gray-600 mb-4 space-y-1">
                  <li>Todos los documentos y transacciones</li>
                  <li>Logs de auditoría</li>
                  <li>Datos de colegiados</li>
                  <li>Eventos y reservas</li>
                  <li>Ingresos/egresos</li>
                  <li>Inventario</li>
                </ul>
                <p class="text-sm font-semibold text-red-600 mb-4">
                  Esta acción es permanente e irreversible. ¿Estás seguro?
                </p>
                <div class="flex justify-end space-x-3">
                  <button 
                    @click="cancelarLimpieza"
                    class="px-4 py-2 text-gray-700 bg-gray-100 rounded-md hover:bg-gray-200"
                  >
                    Cancelar
                  </button>
                  <button 
                    @click="iniciarConfirmacionPassword"
                    :disabled="limpiezaLoading"
                    class="px-4 py-2 text-white bg-red-600 rounded-md hover:bg-red-700 disabled:opacity-50"
                  >
                    Sí, continuar
                  </button>
                </div>
              </div>
            </div>

            <!-- Modal de contraseña -->
            <div v-if="showPasswordDialog" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
              <div class="bg-white rounded-lg p-6 max-w-md mx-4">
                <h3 class="text-lg font-semibold text-red-700 mb-3">Confirmar Identidad</h3>
                <p class="text-gray-600 mb-4">
                  Para confirmar esta acción peligrosa, ingresa tu contraseña:
                </p>
                <input 
                  v-model="confirmPassword"
                  type="password"
                  placeholder="Tu contraseña"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md mb-4"
                  :class="{ 'border-red-500': passwordError }"
                  @keyup.enter="confirmarLimpieza"
                  ref="passwordInput"
                />
                <p v-if="passwordError" class="text-red-500 text-sm mb-4">{{ passwordError }}</p>
                <div class="flex justify-end space-x-3">
                  <button 
                    @click="cancelarLimpieza"
                    class="px-4 py-2 text-gray-700 bg-gray-100 rounded-md hover:bg-gray-200"
                  >
                    Cancelar
                  </button>
                  <button 
                    @click="confirmarLimpieza"
                    :disabled="limpiezaLoading"
                    class="px-4 py-2 text-white bg-red-600 rounded-md hover:bg-red-700 disabled:opacity-50"
                  >
                    <span v-if="limpiezaLoading">
                      <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-white inline" fill="none" viewBox="0 0 24 24">
                        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                        <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                      </svg>
                      Procesando...
                    </span>
                    <span v-else>
                      Confirmar y Ejecutar
                    </span>
                  </button>
                </div>
              </div>
            </div>

            <button 
              @click="iniciarLimpieza"
              class="px-4 py-2 text-white bg-red-600 rounded-md hover:bg-red-700 disabled:opacity-50"
              :disabled="limpiezaLoading"
            >
              Iniciar Limpieza de Datos
            </button>
          </div>
        </div>

        <!-- Resultado de limpieza -->
        <div v-if="limpiezaResult" class="mt-4 p-4 rounded-md" :class="limpiezaResult.success ? 'bg-green-50 text-green-700' : 'bg-red-50 text-red-700'">
          <div class="flex">
            <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path v-if="limpiezaResult.success" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
              <path v-else stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            <div class="flex-1">
              <p class="font-medium">{{ limpiezaResult.message }}</p>
              <p v-if="limpiezaResult.timestamp" class="text-sm mt-1">
                {{ formatDate(limpiezaResult.timestamp) }}
              </p>
              <p v-if="limpiezaResult.ejecutadoPor" class="text-sm mt-1">
                Ejecutado por: {{ limpiezaResult.ejecutadoPor }}
              </p>
              <div v-if="limpiezaResult.estadisticas" class="mt-2 text-xs">
                <p>Tablas limpiadas: {{ limpiezaResult.estadisticas.tablasLimpieadas }} de {{ limpiezaResult.estadisticas.totalTablas }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Tarjeta de Backup -->
      <div class="bg-white rounded-lg shadow-sm border border-blue-200 p-6">
        <div class="flex items-start">
          <div class="flex-shrink-0 p-3 bg-blue-100 rounded-lg">
            <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7H5a2 2 0 00-2 2v9a2 2 0 002 2h14a2 2 0 002-2V9a2 2 0 00-2-2h-3m-1 4l-3 3m0 0l-3-3m3 3V4" />
            </svg>
          </div>
          <div class="ml-4 flex-1">
            <h3 class="text-md font-medium text-blue-900 mb-1">Backup del Sistema</h3>
            <p class="text-sm text-blue-600 mb-4">
              Crea una copia de seguridad completa de la base de datos para prevenir pérdida de datos.
            </p>
            
            <div class="flex flex-wrap gap-2">
              <button 
                @click="crearBackup"
                :disabled="backupLoading || !adminToken"
                class="px-4 py-2 text-white bg-blue-600 rounded-md hover:bg-blue-700 disabled:opacity-50"
              >
                <span v-if="backupLoading">
                  <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-white inline" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  Creando Backup...
                </span>
                <span v-else>
                  Crear Nuevo Backup
                </span>
              </button>

              <button 
                @click="cargarBackups"
                :disabled="cargandoBackups || !adminToken"
                class="px-4 py-2 text-blue-600 border border-blue-600 rounded-md hover:bg-blue-50 disabled:opacity-50"
              >
                <span v-if="cargandoBackups">
                  <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-blue-600 inline" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  Actualizando...
                </span>
                <span v-else>
                  Actualizar Lista
                </span>
              </button>
            </div>


          </div>
        </div>
      </div>

      <!-- Tarjeta de Backups Disponibles -->
      <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
        <div class="flex items-center justify-between mb-4">
          <div>
            <h3 class="text-md font-medium text-gray-900">Backups Disponibles</h3>
            <p class="text-sm text-gray-600">Lista de copias de seguridad existentes</p>
          </div>
          <div class="text-sm text-gray-500">
            <span v-if="backups.length > 0">
              Total: {{ backups.length }} | Espacio: {{ estadisticasBackups.espacioTotal }}
            </span>
          </div>
        </div>

        <!-- Cargando -->
        <div v-if="cargandoBackups && backups.length === 0" class="text-center py-8">
          <svg class="animate-spin h-8 w-8 text-blue-600 mx-auto" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          <p class="mt-2 text-gray-500">Cargando backups...</p>
        </div>

        <!-- Sin backups -->
        <div v-else-if="backups.length === 0" class="text-center py-8">
          <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4" />
          </svg>
          <p class="mt-2 text-gray-500">No hay backups disponibles</p>
          <p class="text-sm text-gray-400 mt-1">Haz click en "Crear Nuevo Backup" para comenzar</p>
        </div>

        <!-- Lista de backups -->
        <div v-else class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead>
              <tr class="bg-gray-50">
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Nombre</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Fecha</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tamaño</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-gray-200 bg-white">
              <tr v-for="backup in backups" :key="backup.nombre" class="hover:bg-gray-50">
                <td class="px-4 py-3 text-sm text-gray-900 font-medium">{{ backup.nombre }}</td>
                <td class="px-4 py-3 text-sm text-gray-600">{{ formatDate(backup.fecha) }}</td>
                <td class="px-4 py-3 text-sm text-gray-600">{{ backup.tamaño }}</td>
                <td class="px-4 py-3 text-sm space-x-2">
                  <button 
                    @click="descargarBackup(backup.nombre)"
                    class="text-blue-600 hover:text-blue-900 inline-flex items-center"
                    title="Descargar"
                    :disabled="!adminToken"
                  >
                    <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4" />
                    </svg>
                    Descargar
                  </button>
                  <button 
                    @click="eliminarBackup(backup.nombre)"
                    class="text-red-600 hover:text-red-900 inline-flex items-center"
                    title="Eliminar"
                    :disabled="!adminToken"
                  >
                    <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                    </svg>
                    Eliminar
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, onMounted, computed, nextTick } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()
const { user, hasRole, token } = useAuth()

// Verificación de permisos
const esAdmin = computed(() => hasRole('Superadministrador') || hasRole('admin') || hasRole('Administrador'))
const adminToken = computed(() => esAdmin.value ? token.value : null)

// Función para redirigir si no es admin
const goToDashboard = () => {
  router.push('/dashboard')
}

// Estados
const showConfirmDialog = ref(false)
const showPasswordDialog = ref(false)
const confirmPassword = ref('')
const passwordError = ref('')

const limpiezaLoading = ref(false)
const limpiezaResult = ref<any>(null)

const backupLoading = ref(false)
const cargandoBackups = ref(false)
const backupResult = ref<any>(null)
const backups = ref<any[]>([])
const estadisticasBackups = ref({
  total: 0,
  espacioTotal: '0 MB',
  ultimoBackup: null as any
})

// Referencias
const passwordInput = ref<HTMLInputElement>()

// Inicializar
onMounted(() => {
  if (esAdmin.value && adminToken.value) {
    cargarBackups()
  }
})

// Funciones de limpieza
const iniciarLimpieza = () => {
  if (!esAdmin.value || !adminToken.value) {
    mostrarToast('error', 'No tienes permisos para esta acción')
    return
  }
  
  showConfirmDialog.value = true
  limpiezaResult.value = null
}

const iniciarConfirmacionPassword = () => {
  showConfirmDialog.value = false
  showPasswordDialog.value = true
  passwordError.value = ''
  confirmPassword.value = ''
  
  // Enfocar input de contraseña
  nextTick(() => {
    if (passwordInput.value) {
      passwordInput.value.focus()
    }
  })
}

const cancelarLimpieza = () => {
  showConfirmDialog.value = false
  showPasswordDialog.value = false
  confirmPassword.value = ''
  passwordError.value = ''
}

const confirmarLimpieza = async () => {
  if (!esAdmin.value || !adminToken.value) {
    mostrarToast('error', 'No tienes permisos para esta acción')
    return
  }

  if (!confirmPassword.value.trim()) {
    passwordError.value = 'La contraseña es requerida'
    return
  }

  limpiezaLoading.value = true
  passwordError.value = ''

  try {
    console.log('Iniciando limpieza de datos con contraseña:', confirmPassword.value)
    console.log('Usando token de admin:', adminToken.value?.substring(0, 30) + '...')
    
    // En Nuxt 3, $fetch devuelve directamente los datos o lanza error
    const data = await $fetch('/api/config/limpieza-datos', {
      method: 'POST',
      body: { confirmPassword: confirmPassword.value },
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${adminToken.value}`
      }
    })

    limpiezaResult.value = data
    showPasswordDialog.value = false
    confirmPassword.value = ''

    // Mostrar notificación de éxito
    if (limpiezaResult.value?.success) {
      mostrarToast('success', limpiezaResult.value.message)
    }

  } catch (error: any) {
    console.error('Error en limpieza:', error)
    
    // En Nuxt 3, los errores de $fetch son lanzados como excepciones
    const errorMessage = error.data?.message || error.message || 'Error en la limpieza'
    passwordError.value = errorMessage
    limpiezaResult.value = {
      success: false,
      message: errorMessage
    }
    mostrarToast('error', errorMessage)
  } finally {
    limpiezaLoading.value = false
  }
}

// Funciones de backup
const crearBackup = async () => {
  if (!esAdmin.value || !adminToken.value) {
    mostrarToast('error', 'No tienes permisos para esta acción')
    return
  }

  backupLoading.value = true
  backupResult.value = null

  try {
    console.log('Creando backup con token:', adminToken.value?.substring(0, 30) + '...')
    
    // En Nuxt 3, $fetch devuelve directamente los datos
    const data = await $fetch('/api/config/backup', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${adminToken.value}`
      }
    })

    backupResult.value = data

    // Recargar lista de backups si fue exitoso
    if (data?.success) {
      await cargarBackups()
    }

  } catch (error: any) {
    console.error('Error creando backup:', error)
    
    // Manejar error de Nuxt 3 $fetch
    const errorMessage = error.data?.message || error.message || 'Error creando backup'
    backupResult.value = {
      success: false,
      message: errorMessage
    }
    mostrarToast('error', errorMessage)
  } finally {
    backupLoading.value = false
  }
}

const cargarBackups = async () => {
  if (!esAdmin.value || !adminToken.value) return
  
  cargandoBackups.value = true

  try {
    console.log('Cargando backups con token:', adminToken.value?.substring(0, 30) + '...')
    
    // En Nuxt 3, $fetch devuelve directamente los datos
    const response = await $fetch('/api/config/backups', {
      headers: {
        'Authorization': `Bearer ${adminToken.value}`
      }
    })
    
    console.log('Datos de backups recibidos:', response)
    
    // Verificar si response ya contiene los datos directamente
    if (response && typeof response === 'object') {
      if (response.success) {
        backups.value = response.backups || []
        estadisticasBackups.value = {
          total: response.total || 0,
          espacioTotal: response.espacioTotal || '0 MB',
          ultimoBackup: response.ultimoBackup || null
        }
      }
    }

  } catch (error: any) {
    console.error('Error cargando backups:', error)
    
    const errorMessage = error.data?.message || error.message || 'Error cargando lista de backups'
    mostrarToast('error', errorMessage)
  } finally {
    cargandoBackups.value = false
  }
}

const descargarBackup = (nombre: string) => {
  if (!esAdmin.value || !adminToken.value) {
    mostrarToast('error', 'No tienes permisos para esta acción')
    return
  }

  console.log('Descargando backup:', nombre)
  
  // Crear enlace para descarga con token
  const link = document.createElement('a')
  link.href = `/api/config/backups/${encodeURIComponent(nombre)}?token=${encodeURIComponent(adminToken.value!)}`
  link.download = nombre
  link.target = '_blank'
  
  document.body.appendChild(link)
  link.click()
  document.body.removeChild(link)
  
  mostrarToast('info', `Descargando: ${nombre}`)
}

const eliminarBackup = async (nombre: string) => {
  if (!esAdmin.value || !adminToken.value) {
    mostrarToast('error', 'No tienes permisos para esta acción')
    return
  }

  // Asegurarse de que el nombre tenga la extensión correcta
  if (!nombre.endsWith('.sql.gz')) {
    nombre = nombre + '.sql.gz'
  }

  console.log('🗑️ Intentando eliminar backup:', nombre)
  console.log('🔑 Token enviado:', adminToken.value?.substring(0, 30) + '...')

  if (!confirm(`¿Estás seguro de eliminar el backup "${nombre}"?`)) return

  try {
    // En Nuxt 3, $fetch devuelve directamente los datos
    const data = await $fetch(`/api/config/backups/${encodeURIComponent(nombre)}`, {
      method: 'DELETE',
      headers: {
        'Authorization': `Bearer ${adminToken.value}`
      }
    })

    console.log('✅ Respuesta eliminación:', data)

    if (data?.success) {
      await cargarBackups()
      mostrarToast('success', 'Backup eliminado exitosamente')
    }

  } catch (error: any) {
    console.error('❌ Error eliminando backup:', error)
    
    const errorMessage = error.data?.message || error.message || 'Error eliminando backup'
    mostrarToast('error', errorMessage)
  }
}

// Funciones de utilidad
const formatDate = (dateString: string) => {
  try {
    const date = new Date(dateString)
    return date.toLocaleString('es-ES', {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    })
  } catch {
    return dateString
  }
}

const mostrarToast = (type: 'success' | 'error' | 'info' | 'warning', message: string) => {
  // Usar tu sistema de notificaciones existente
  // Si usas Nuxt UI o similar:
  if (typeof useToast === 'function') {
    const toast = useToast()
    toast[type](message)
  } else if (typeof useNuxtApp === 'function') {
    // Alternativa con useNuxtApp
    const { $toast } = useNuxtApp()
    if ($toast) {
      $toast[type](message)
    } else {
      console.log(`${type.toUpperCase()}: ${message}`)
    }
  } else {
    // Fallback simple
    console.log(`${type.toUpperCase()}: ${message}`)
    // O usar un componente de notificación simple
    alert(`${type.toUpperCase()}: ${message}`)
  }
}
</script>