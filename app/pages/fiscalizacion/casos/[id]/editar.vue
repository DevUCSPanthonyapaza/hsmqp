<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 py-8">
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
      
      <!-- Header --> 
      <div class="mb-8">
        <div class="flex items-center gap-2 text-sm text-gray-600 mb-4">
          <button @click="cancelarEdicion" class="hover:text-red-600 transition-colors flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
            Volver al Detalle
          </button>
        </div>
        
        <div class="flex justify-between items-start">
          <div>
            <h1 class="text-3xl font-bold text-gray-900 mb-2">Editar Caso: {{ caso.titulo }}</h1>
            <div class="flex items-center gap-4 text-sm text-gray-600">
              <span class="flex items-center gap-1">
                <UserIcon class="w-4 h-4" />
                {{ caso.hermano_nombre }}
              </span>
              <span class="flex items-center gap-1">
                <CalendarIcon class="w-4 h-4" />
                {{ formatFecha(caso.fecha_reporte) }}
              </span>
            </div>
          </div>
          
          <div class="flex gap-3">
            <button 
              @click="cancelarEdicion"
              class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button 
              @click="guardarCambios"
              :disabled="guardando || !formularioValido"
              :class="[
                'px-4 py-2 rounded-lg transition-colors font-medium flex items-center gap-2',
                guardando || !formularioValido
                  ? 'bg-gray-400 text-gray-200 cursor-not-allowed'
                  : 'bg-red-600 hover:bg-red-700 text-white'
              ]"
            >
              <CheckIcon v-if="!guardando" class="w-4 h-4" />
              <div v-else class="animate-spin rounded-full h-4 w-4 border-b-2 border-white"></div>
              {{ guardando ? 'Guardando...' : 'Guardar Cambios' }}
            </button>
          </div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="cargando" class="text-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-red-600 mx-auto"></div>
        <p class="text-gray-600 mt-4">Cargando información del caso...</p>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <ExclamationTriangleIcon class="w-12 h-12 text-red-600 mx-auto mb-4" />
        <h3 class="text-lg font-semibold text-red-800 mb-2">Error al cargar el caso</h3>
        <p class="text-red-600 mb-4">{{ error }}</p>
        <button @click="cargarCaso" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors">
          Reintentar
        </button>
      </div>

      <!-- Formulario de Edición -->
      <div v-else class="space-y-6">
        
        <!-- Información Básica -->
        <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
          <h3 class="text-xl font-bold text-gray-900 mb-4">📋 Información Básica</h3>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Título del Caso *</label>
              <input 
                v-model="formData.titulo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
                placeholder="Ingrese el título del caso"
                required
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Gravedad *</label>
              <select 
                v-model="formData.gravedad"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
                required
              >
                <option value="leve">Leve</option>
                <option value="media">Media</option>
                <option value="grave">Grave</option>
              </select>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Estado *</label>
              <select 
                v-model="formData.estado"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
                required
              >
                <option value="investigacion">En Investigación</option>
                <option value="sancionado">Sancionado</option>
                <option value="resuelto">Resuelto</option>
                <option value="archivado">Archivado</option>
              </select>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de los Hechos *</label>
              <input 
                v-model="formData.fecha_hechos"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
                required
              >
            </div>
          </div>

          <div class="mt-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">Lugar de los Hechos</label>
            <input 
              v-model="formData.lugar_hechos"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
              placeholder="Ingrese el lugar donde ocurrieron los hechos"
            >
          </div>
        </div>

        <!-- Descripción del Caso -->
        <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
          <h3 class="text-xl font-bold text-gray-900 mb-4">📝 Descripción del Caso</h3>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Descripción Detallada *</label>
            <textarea 
              v-model="formData.descripcion"
              rows="6"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
              placeholder="Describa en detalle los hechos ocurridos..."
              required
            ></textarea>
          </div>

          <div class="mt-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">Testigos</label>
            <textarea 
              v-model="formData.testigos"
              rows="3"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
              placeholder="Liste los testigos del caso (separados por comas)"
            ></textarea>
          </div>

          <div class="mt-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">Información Adicional</label>
            <textarea 
              v-model="formData.informacion_adicional"
              rows="3"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
              placeholder="Información adicional relevante para el caso..."
            ></textarea>
          </div>
        </div>

        <!-- Información de Asignación -->
        <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
          <h3 class="text-xl font-bold text-gray-900 mb-4">👥 Asignación del Caso</h3>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>

            
            <!-- Mostrar información del fiscalizador actual si existe -->
            <div v-if="fiscalizadorActual" class="mt-2 p-2 bg-blue-50 rounded-lg">
                <p class="text-sm text-blue-700">
                Fiscalizador actual: <strong>{{ fiscalizadorActual.name }}</strong>
                </p>
            </div>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Hermano Involucrado</label>
              <div class="p-3 bg-gray-50 rounded-lg border">
                <p class="font-medium text-gray-900">{{ caso.hermano_nombre }}</p>
                <p class="text-sm text-gray-600">Cuadrilla: {{ caso.hermano_cuadrilla }}</p>
                <p class="text-sm text-gray-600">Estado: {{ caso.hermano_estado }}</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Información de Contacto -->
        <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
          <h3 class="text-xl font-bold text-gray-900 mb-4">📞 Información de Contacto</h3>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <h4 class="font-semibold text-gray-900 mb-3">Hermano Involucrado</h4>
              <div class="space-y-2 text-sm">
                <div class="flex justify-between">
                  <span class="text-gray-600">Nombre:</span>
                  <span class="font-medium">{{ caso.hermano_nombre }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Teléfono:</span>
                  <span class="font-medium">{{ caso.hermano_telefono || 'No disponible' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Email:</span>
                  <span class="font-medium">{{ caso.hermano_email || 'No disponible' }}</span>
                </div>
              </div>
            </div>
            
            <div>
              <h4 class="font-semibold text-gray-900 mb-3">Mayordomo Solicitante</h4>
              <div class="space-y-2 text-sm">
                <div class="flex justify-between">
                  <span class="text-gray-600">Nombre:</span>
                  <span class="font-medium">{{ caso.mayordomo_nombre }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Email:</span>
                  <span class="font-medium">{{ caso.mayordomo_email || 'No disponible' }}</span>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Acciones -->
        <div class="flex justify-end gap-3 pt-6 border-t">
          <button 
            @click="cancelarEdicion"
            class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="guardarCambios"
            :disabled="guardando || !formularioValido"
            :class="[
              'px-6 py-3 rounded-lg transition-colors font-medium flex items-center gap-2',
              guardando || !formularioValido
                ? 'bg-gray-400 text-gray-200 cursor-not-allowed'
                : 'bg-red-600 hover:bg-red-700 text-white'
            ]"
          >
            <CheckIcon v-if="!guardando" class="w-4 h-4" />
            <div v-else class="animate-spin rounded-full h-4 w-4 border-b-2 border-white"></div>
            {{ guardando ? 'Guardando...' : 'Guardar Cambios' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'

// Iconos
import {
  UserIcon,
  CalendarIcon,
  ExclamationTriangleIcon,
  CheckIcon
} from '@heroicons/vue/24/outline'

const { user: usuario123, hasRole } = useAuth()

// Composables y router
const route = useRoute()
const router = useRouter()

// Estado
const cargando = ref(true)
const guardando = ref(false)
const error = ref('')
const caso = ref<any>({})
const fiscalizadores = ref<any[]>([])

// Computed properties

const fiscalizadorActual = ref('')


// Datos del formulario
const formData = reactive({
  titulo: '',
  descripcion: '',
  gravedad: '',
  estado: '',
  fecha_hechos: '',
  lugar_hechos: '',
  testigos: '',
  informacion_adicional: '',
  fiscalizador_id: '',
  fiscalizador_nombre: ''
})

// Computed properties
const formularioValido = computed(() => {
  return formData.titulo && 
         formData.descripcion && 
         formData.gravedad && 
         formData.estado && 
         formData.fecha_hechos
})

const casoId = computed(() => route.params.id as string)

// Métodos
const cargarCaso = async () => {
  try {
    cargando.value = true
    error.value = ''
    
    const response = await $fetch(`/api/fiscalizacion/casos/${casoId.value}`)
    console.log('Respuesta al cargar caso:', response)
    if (response.success) {
      caso.value = response.data
      
      // Llenar el formulario con los datos actuales
      Object.assign(formData, {
        titulo: caso.value.titulo,
        descripcion: caso.value.descripcion,
        gravedad: caso.value.gravedad,
        estado: caso.value.estado,
        fecha_hechos: formatDateForInput(caso.value.fecha_hechos),
        lugar_hechos: caso.value.lugar_hechos || '',
        testigos: caso.value.testigos || '',
        informacion_adicional: caso.value.informacion_adicional || '',
        fiscalizador_id: caso.value.fiscalizador_id || '',
        fiscalizador_nombre: caso.value.fiscalizador_nombre || ''
      })
      fiscalizadorActual.value = {
        id: caso.value.fiscalizador_id,
        name: caso.value.fiscalizador_nombre
      }
    } else {
      error.value = response.message || 'Error al cargar el caso'
    }
  } catch (err: any) {
    error.value = err.message || 'Error de conexión'
    console.error('Error cargando caso:', err)
  } finally {
    cargando.value = false
  }
}

const cargarFiscalizadores = async () => {
  try {
    // Asumiendo que tienes un endpoint para obtener los fiscalizadores
    const response = await $fetch('/api/fiscalizacion/fiscalizadores')
    if (response.success) {
      fiscalizadores.value = response.data
    }
  } catch (err) {
    console.error('Error cargando fiscalizadores:', err)
  }
}

const formatFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatDateForInput = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toISOString().split('T')[0]
}

const guardarCambios = async () => {
  if (!formularioValido.value) return

  try {
    guardando.value = true

    const datosActualizacion = {
      titulo: formData.titulo,
      descripcion: formData.descripcion,
      gravedad: formData.gravedad,
      estado: formData.estado,
      fecha_hechos: formData.fecha_hechos,
      lugar_hechos: formData.lugar_hechos,
      testigos: formData.testigos,
      informacion_adicional: formData.informacion_adicional,
      fiscalizador_id: formData.fiscalizador_id,
      fiscalizador_nombre: formData.fiscalizador_nombre,
      updated_at: new Date().toISOString(),
      user: usuario123.value
    }

    const response = await $fetch(`/api/fiscalizacion/casos/${casoId.value}`, {
      method: 'PUT',
      body: datosActualizacion
    })

    if (response.success) {
      // Redirigir a la página de detalle
      await router.push(`/fiscalizacion/casos/${casoId.value}`)
    } else {
      alert(`Error al guardar cambios: ${response.message}`)
    }
  } catch (err: any) {
    alert(`Error al guardar cambios: ${err.message}`)
    console.error('Error guardando caso:', err)
  } finally {
    guardando.value = false
  }
}

const cancelarEdicion = () => {
  router.push(`/fiscalizacion/casos/${casoId.value}`)
}

// Lifecycle
onMounted(() => {
  cargarCaso()
  cargarFiscalizadores()
})
</script>