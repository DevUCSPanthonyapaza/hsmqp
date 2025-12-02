<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-orange-50">
    <!-- Header Principal -->
    <header class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-4">
          <div class="flex items-center gap-4">
            <button 
              @click="$router.push('/secretaria/activos')"
              class="p-2 hover:bg-gray-100 rounded-lg transition-colors"
            >
              <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
              </svg>
            </button>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Editar Documento</h1>
              <p class="text-gray-600 text-sm">Modificar información del trámite</p>
            </div>
          </div>
          
          <div class="flex items-center gap-3">
            <button
              @click="$router.push(`/secretaria/activos/${$route.params.id}`)"
              class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button
              @click="guardarCambios"
              :disabled="guardando"
              :class="[
                'px-6 py-2 rounded-lg font-semibold transition-colors flex items-center gap-2',
                formularioValido
                  ? 'bg-gradient-to-r from-purple-600 to-orange-500 hover:from-purple-700 hover:to-orange-600 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              <svg v-if="guardando" class="animate-spin w-4 h-4 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
              </svg>
              <svg v-else class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
              </svg>
              {{ guardando ? 'Guardando...' : 'Guardar Cambios' }}
            </button>
          </div>
        </div>
      </div>
    </header>

    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <!-- Loading State -->
      <div v-if="loading" class="text-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mx-auto mb-4"></div>
        <p class="text-gray-600">Cargando documento...</p>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <div class="w-12 h-12 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
          <svg class="w-6 h-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
          </svg>
        </div>
        <h3 class="text-lg font-semibold text-red-800 mb-2">Error al cargar el documento</h3>
        <p class="text-red-600 mb-4">{{ error }}</p>
        <button 
          @click="cargarDocumento"
          class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors"
        >
          Reintentar
        </button>
      </div>

      <!-- Formulario de Edición -->
      <div v-else-if="documento" class="space-y-6">
        <!-- Información General -->
        <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
          <h2 class="text-xl font-bold text-gray-900 mb-6 flex items-center gap-2">
            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
            </svg>
            Información General
          </h2>

          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Título -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Título del Documento <span class="text-red-500">*</span>
              </label>
              <input
                v-model="formData.titulo"
                type="text"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                placeholder="Ingrese el título del documento"
                required
              >
            </div>

            <!-- Asunto -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Asunto <span class="text-red-500">*</span>
              </label>
              <input
                v-model="formData.asunto"
                type="text"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                placeholder="Describa el asunto del documento"
                required
              >
            </div>

            <!-- Descripción -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Descripción
              </label>
              <textarea
                v-model="formData.descripcion"
                rows="4"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
                placeholder="Agregue una descripción detallada del documento..."
              ></textarea>
            </div>

            <!-- Estado -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Estado <span class="text-red-500">*</span>
              </label>
              <select
                v-model="formData.estado"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                required
              >
                <option value="borrador">📝 Borrador</option>
                <option value="en_proceso">🔄 En Proceso</option>
                <option value="en_revision">👀 En Revisión</option>
                <option value="aprobado">✅ Aprobado</option>
                <option value="completado">🏁 Completado</option>
                <option value="rechazado">❌ Rechazado</option>
                <option value="archivado">📦 Archivado</option>
                <option value="cancelado">🚫 Cancelado</option>
              </select>
            </div>

            <!-- Prioridad -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Prioridad <span class="text-red-500">*</span>
              </label>
              <select
                v-model="formData.prioridad"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                required
              >
                <option value="baja">🟢 Baja</option>
                <option value="media">🟡 Media</option>
                <option value="alta">🔴 Alta</option>
                <option value="urgente">🚨 Urgente</option>
              </select>
            </div>

            <!-- Fecha de Vencimiento -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Fecha de Vencimiento
              </label>
              <input
                v-model="formData.fecha_vencimiento"
                type="date"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
              >
            </div>

            <!-- Progreso -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Progreso (%)
              </label>
              <div class="flex items-center gap-3">
                <input
                  v-model.number="formData.progreso_porcentaje"
                  type="range"
                  min="0"
                  max="100"
                  step="5"
                  class="flex-1"
                >
                <span class="text-sm font-medium text-gray-700 w-12 text-center">
                  {{ formData.progreso_porcentaje }}%
                </span>
              </div>
            </div>
          </div>
        </div>

        <!-- Información de Personas Involucradas -->
        <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
          <h2 class="text-xl font-bold text-gray-900 mb-6 flex items-center gap-2">
            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
            </svg>
            Personas Involucradas
          </h2>

          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Solicitante -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Solicitante <span class="text-red-500">*</span>
              </label>
              <input
                v-model="formData.solicitante_nombre"
                type="text"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                placeholder="Nombre del solicitante"
                required
              >
            </div>

            <!-- Usuario Asignado -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Usuario Asignado
              </label>
              <select
                v-model="formData.usuario_asignado_id"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
              >
                <option value="">Sin asignar</option>
                <option 
                  v-for="usuario in usuariosDisponibles" 
                  :key="usuario.id" 
                  :value="usuario.id"
                >
                  {{ usuario.nombre }} ({{ usuario.rol.nombre }})
                </option>
              </select>
            </div>

            <!-- Responsable Actual -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Responsable Actual
              </label>
              <input
                v-model="formData.responsable_actual_nombre"
                type="text"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                placeholder="Nombre del responsable actual"
              >
            </div>
          </div>
        </div>

        <!-- Campos Personalizados -->
        <div v-if="documento.campos && Object.keys(documento.campos).length > 0" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
          <h2 class="text-xl font-bold text-gray-900 mb-6 flex items-center gap-2">
            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
            </svg>
            Información Adicional
          </h2>

          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div 
              v-for="(campo, clave) in documento.campos" 
              :key="clave"
              class="space-y-2"
            >
              <label class="block text-sm font-medium text-gray-700">
                {{ campo.label || clave }}
              </label>
              <input
                v-model="formData.campos[clave]"
                type="text"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                :placeholder="`Ingrese ${campo.label || clave}`"
              >
            </div>
          </div>
        </div>

        <!-- Comentarios de Edición -->
        <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
          <h2 class="text-xl font-bold text-gray-900 mb-6 flex items-center gap-2">
            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z"/>
            </svg>
            Comentarios de la Edición
          </h2>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Comentario (Opcional)
            </label>
            <textarea
              v-model="comentarioEdicion"
              rows="3"
              class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
              placeholder="Agregue un comentario sobre los cambios realizados..."
            ></textarea>
            <p class="text-sm text-gray-500 mt-2">
              Este comentario se registrará en el historial del documento.
            </p>
          </div>
        </div>

        <!-- Resumen de Cambios -->
        <div v-if="cambiosDetectados.length > 0" class="bg-blue-50 border border-blue-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-blue-900 mb-4 flex items-center gap-2">
            <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
            </svg>
            Resumen de Cambios
          </h3>
          <ul class="space-y-2">
            <li 
              v-for="cambio in cambiosDetectados" 
              :key="cambio.campo"
              class="flex items-center gap-2 text-sm text-blue-800"
            >
              <svg class="w-4 h-4 text-blue-600 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
              </svg>
              {{ cambio.mensaje }}
            </li>
          </ul>
        </div>

        <!-- Acciones -->
        <div class="flex justify-between items-center pt-6 border-t border-gray-200">
          <button
            @click="$router.push(`/secretaria/activos/${$route.params.id}`)"
            class="px-6 py-3 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
          >
            Cancelar
          </button>
          
          <div class="flex gap-3">
            <button
              @click="restaurarValoresOriginales"
              type="button"
              class="px-6 py-3 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Restaurar
            </button>
            <button
              @click="guardarCambios"
              :disabled="guardando || !formularioValido"
              :class="[
                'px-6 py-3 rounded-lg font-semibold transition-colors flex items-center gap-2',
                formularioValido && !guardando
                  ? 'bg-gradient-to-r from-purple-600 to-orange-500 hover:from-purple-700 hover:to-orange-600 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              <svg v-if="guardando" class="animate-spin w-4 h-4 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
              </svg>
              <svg v-else class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
              </svg>
              {{ guardando ? 'Guardando...' : 'Guardar Cambios' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, onMounted } from 'vue'

// Composables
const { 
  obtenerDocumentoPorId, 
  actualizarDocumento,
  obtenerUsuariosActivos,
  loading,
  error 
} = useSecretariaDocumentos()

// Router
const route = useRoute()
const router = useRouter()

// Estado reactivo
const documento = ref<any>(null)
const usuariosDisponibles = ref<any[]>([])
const guardando = ref(false)
const comentarioEdicion = ref('')

// Datos del formulario
const formData = ref({
  titulo: '',
  asunto: '',
  descripcion: '',
  estado: '',
  prioridad: '',
  progreso_porcentaje: 0,
  fecha_vencimiento: '',
  solicitante_nombre: '',
  usuario_asignado_id: '',
  responsable_actual_nombre: '',
  campos: {} as Record<string, any>
})

// Datos originales para comparación
const datosOriginales = ref({ ...formData.value })

// Computed
const formularioValido = computed(() => {
  return formData.value.titulo?.trim() && 
         formData.value.asunto?.trim() && 
         formData.value.estado && 
         formData.value.prioridad
})

const cambiosDetectados = computed(() => {
  const cambios = []
  
  // Comparar campos principales
  const camposPrincipales = [
    'titulo', 'asunto', 'descripcion', 'estado', 'prioridad',
    'progreso_porcentaje', 'fecha_vencimiento', 'solicitante_nombre',
    'usuario_asignado_id', 'responsable_actual_nombre'
  ]
  
  camposPrincipales.forEach(campo => {
    if (formData.value[campo] !== datosOriginales.value[campo]) {
      const valorAnterior = datosOriginales.value[campo] || 'vacío'
      const valorNuevo = formData.value[campo] || 'vacío'
      
      let mensaje = ''
      switch (campo) {
        case 'titulo':
          mensaje = `Título: "${valorAnterior}" → "${valorNuevo}"`
          break
        case 'asunto':
          mensaje = `Asunto: "${valorAnterior}" → "${valorNuevo}"`
          break
        case 'estado':
          mensaje = `Estado: ${valorAnterior} → ${valorNuevo}`
          break
        case 'prioridad':
          mensaje = `Prioridad: ${valorAnterior} → ${valorNuevo}`
          break
        case 'progreso_porcentaje':
          mensaje = `Progreso: ${valorAnterior}% → ${valorNuevo}%`
          break
        case 'fecha_vencimiento':
          mensaje = `Fecha de vencimiento actualizada`
          break
        case 'solicitante_nombre':
          mensaje = `Solicitante: "${valorAnterior}" → "${valorNuevo}"`
          break
        case 'usuario_asignado_id':
          mensaje = `Usuario asignado modificado`
          break
        case 'responsable_actual_nombre':
          mensaje = `Responsable actual: "${valorAnterior}" → "${valorNuevo}"`
          break
        default:
          mensaje = `${campo}: ${valorAnterior} → ${valorNuevo}`
      }
      
      cambios.push({ campo, mensaje })
    }
  })
  
  // Comparar campos personalizados
  if (documento.value?.campos) {
    Object.keys(documento.value.campos).forEach(clave => {
      const valorOriginal = datosOriginales.value.campos[clave]
      const valorNuevo = formData.value.campos[clave]
      
      if (valorNuevo !== valorOriginal) {
        cambios.push({
          campo: clave,
          mensaje: `${documento.value.campos[clave].label || clave}: "${valorOriginal || 'vacío'}" → "${valorNuevo || 'vacío'}"`
        })
      }
    })
  }
  
  return cambios
})

// Métodos
const cargarDocumento = async () => {
  const documentoId = route.params.id as string
  if (!documentoId) return

  try {
    // Cargar documento
    documento.value = await obtenerDocumentoPorId(documentoId)
    
    // Cargar usuarios disponibles
    usuariosDisponibles.value = await obtenerUsuariosActivos()
    
    // Inicializar formData con los datos del documento
    if (documento.value) {
      formData.value = {
        titulo: documento.value.titulo || '',
        asunto: documento.value.asunto || '',
        descripcion: documento.value.descripcion || '',
        estado: documento.value.estado || 'borrador',
        prioridad: documento.value.prioridad || 'media',
        progreso_porcentaje: documento.value.progreso_porcentaje || 0,
        fecha_vencimiento: documento.value.fecha_vencimiento || '',
        solicitante_nombre: documento.value.solicitante?.nombre || '',
        usuario_asignado_id: documento.value.usuario_asignado?.id || '',
        responsable_actual_nombre: documento.value.usuario_asignado?.nombre || '',
        campos: {}
      }
      
      // Inicializar campos personalizados
      if (documento.value.campos) {
        Object.keys(documento.value.campos).forEach(clave => {
          formData.value.campos[clave] = documento.value.campos[clave].valor || ''
        })
      }
      
      // Guardar datos originales
      datosOriginales.value = { ...formData.value }
    }
  } catch (err: any) {
    console.error('❌ Error cargando documento:', err)
    error.value = err
  }
}

const guardarCambios = async () => {
  if (!formularioValido.value || guardando.value || !documento.value) return

  guardando.value = true

  try {
    // Preparar datos para la actualización
    const datosActualizacion = {
      ...formData.value,
      comentarios: comentarioEdicion.value,
      usuario_id: 'usuario_actual_id', // Esto debería venir del contexto de autenticación
      usuario_nombre: 'Usuario Actual' // Esto debería venir del contexto de autenticación
    }

    // Realizar la actualización
    const resultado = await actualizarDocumento(documento.value.id, datosActualizacion)

    // Mostrar mensaje de éxito
    alert('✅ Cambios guardados exitosamente')
    
    // Redirigir a la página de detalle
    router.push(`/secretaria/activos/${documento.value.id}`)

  } catch (err: any) {
    console.error('❌ Error guardando cambios:', err)
    alert(`❌ Error al guardar cambios: ${err.message}`)
  } finally {
    guardando.value = false
  }
}

const restaurarValoresOriginales = () => {
  if (confirm('¿Estás seguro de que quieres restaurar los valores originales? Se perderán todos los cambios no guardados.')) {
    formData.value = { ...datosOriginales.value }
    comentarioEdicion.value = ''
  }
}

// Watchers
watch(() => route.params.id, (newId) => {
  if (newId) {
    cargarDocumento()
  }
})

// Ciclo de vida
onMounted(() => {
  cargarDocumento()
})
</script>

<style scoped>
.bg-gradient-to-r {
  background-size: 200% 200%;
  animation: gradient 3s ease infinite;
}

@keyframes gradient {
  0% {
    background-position: 0% 50%;
  }
  50% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0% 50%;
  }
}

input[type="range"] {
  -webkit-appearance: none;
  appearance: none;
  height: 6px;
  background: #e5e7eb;
  border-radius: 3px;
  outline: none;
}

input[type="range"]::-webkit-slider-thumb {
  -webkit-appearance: none;
  appearance: none;
  width: 18px;
  height: 18px;
  background: #8b5cf6;
  border-radius: 50%;
  cursor: pointer;
  border: 2px solid #ffffff;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

input[type="range"]::-moz-range-thumb {
  width: 18px;
  height: 18px;
  background: #8b5cf6;
  border-radius: 50%;
  cursor: pointer;
  border: 2px solid #ffffff;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}
</style>