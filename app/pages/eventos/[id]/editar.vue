<template>
  <div class="min-h-screen bg-background-light dark:bg-background-dark">
    <!-- Header -->
    <div class="bg-surface-light dark:bg-surface-dark shadow-sm border-b border-gray-200 dark:border-gray-700">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-text-light dark:text-text-dark">Editar Evento</h1>
            <p class="mt-1 text-sm text-subtle-light dark:text-subtle-dark">
              Modifique la información del evento
            </p>
          </div>
          <div class="flex gap-3">
            <NuxtLink
              :to="`/eventos/${eventoId}`"
              class="inline-flex items-center px-4 py-2 border border-gray-300 dark:border-gray-600 text-sm font-medium rounded-lg text-text-light dark:text-text-dark bg-surface-light dark:bg-surface-dark hover:bg-gray-50 dark:hover:bg-gray-800 transition-colors"
            >
              <span class="material-icons mr-2 text-lg">arrow_back</span>
              Volver
            </NuxtLink>
          </div>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="cargando" class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div class="flex justify-center items-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
      </div>
    </div>

    <!-- Formulario -->
    <div v-else class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div class="bg-surface-light dark:bg-surface-dark rounded-lg shadow-sm border border-gray-200 dark:border-gray-700 p-6">
        <form @submit.prevent="actualizarEvento" class="space-y-8">
          <!-- Información Básica -->
          <div>
            <h3 class="text-lg font-medium text-text-light dark:text-text-dark mb-4">Información Básica</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Asunto del Evento *
                </label>
                <input
                  v-model="formulario.asunto"
                  type="text"
                  required
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                />
              </div>

              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Tipo de Evento *
                </label>
                <select
                  v-model="formulario.tipo_evento_id"
                  required
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                >
                  <option value="">Seleccione un tipo</option>
                  <option v-for="tipo in tiposEventos" :key="tipo.id" :value="tipo.id">
                    {{ tipo.nombre }}
                  </option>
                </select>
              </div>

              <div class="md:col-span-2">
                <label class="block text-sm font-medium text-text-light dark:text-subtle-dark mb-2">
                  Descripción
                </label>
                <textarea
                  v-model="formulario.descripcion"
                  rows="4"
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                  placeholder="Describa el evento..."
                ></textarea>
              </div>
            </div>
          </div>

          <!-- Fecha y Hora -->
          <div>
            <h3 class="text-lg font-medium text-text-light dark:text-text-dark mb-4">Fecha y Hora</h3>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Fecha *
                </label>
                <input
                  v-model="formulario.fecha"
                  type="date"
                  required
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                />
              </div>

              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Hora de Inicio *
                </label>
                <input
                  v-model="formulario.inicio"
                  type="time"
                  required
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                />
              </div>

              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Hora de Fin *
                </label>
                <input
                  v-model="formulario.fin"
                  type="time"
                  required
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                />
              </div>
            </div>
          </div>

          <!-- Ubicación y Responsable -->
          <div>
            <h3 class="text-lg font-medium text-text-light dark:text-text-dark mb-4">Ubicación y Responsable</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Salón / Lugar *
                </label>
                <select
                  v-model="formulario.salon_id"
                  required
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                >
                  <option value="">Seleccione un salón</option>
                  <option v-for="salon in salones" :key="salon.id" :value="salon.id">
                    {{ salon.nombre }}
                  </option>
                </select>
              </div>

              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Responsable *
                </label>
                <select
                  v-model="formulario.responsable_id"
                  required
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                >
                  <option value="">Seleccione un responsable</option>
                  <option v-for="hermano in hermanos" :key="hermano.id" :value="hermano.id">
                    {{ hermano.nombre }}
                  </option>
                </select>
              </div>
            </div>
          </div>

          <!-- Configuración Adicional -->
          <div>
            <h3 class="text-lg font-medium text-text-light dark:text-text-dark mb-4">Configuración Adicional</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Capacidad Máxima
                </label>
                <input
                  v-model.number="formulario.capacidad_maxima"
                  type="number"
                  min="1"
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                />
              </div>

              <div>
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Código de Acceso
                </label>
                <input
                  v-model="formulario.codigo_acceso"
                  type="text"
                  placeholder="Opcional"
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                />
              </div>

              <div class="flex items-center">
                <input
                  v-model="formulario.requiere_asistencia"
                  type="checkbox"
                  class="w-4 h-4 text-primary border-gray-300 rounded focus:ring-primary"
                />
                <label class="ml-2 text-sm text-text-light dark:text-text-dark">
                  Requiere confirmación de asistencia
                </label>
              </div>

              <div class="flex items-center">
                <input
                  v-model="formulario.es_publico"
                  type="checkbox"
                  class="w-4 h-4 text-primary border-gray-300 rounded focus:ring-primary"
                />
                <label class="ml-2 text-sm text-text-light dark:text-text-dark">
                  Evento público
                </label>
              </div>
            </div>
          </div>

          <!-- Botones de Acción -->
          <div class="flex justify-between pt-6 border-t border-gray-200">
            <button
              type="button"
              @click="eliminarEvento"
              class="inline-flex items-center px-6 py-2 border border-red-300 text-sm font-medium rounded-lg text-red-700  bg-red-50  hover:bg-red-100  transition-colors"
            >
              <span class="material-icons mr-2 text-lg">delete</span>
              Eliminar Evento
            </button>
            
            <div class="flex gap-3">
              <NuxtLink
                :to="`/eventos/${eventoId}`"
                class="inline-flex items-center px-6 py-2 border border-gray-300 text-sm font-medium rounded-lg text-text-light bg-surface-light hover:bg-gray-50 transition-colors"
              >
                Cancelar
              </NuxtLink>
              <button
                type="submit"
                :disabled="cargandoGuardar"
                class="inline-flex items-center px-6 py-2 bg-primary text-white text-sm font-medium rounded-lg hover:bg-purple-800 focus:outline-none focus:ring-2 focus:ring-primary focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
              >
                <span v-if="cargandoGuardar" class="animate-spin mr-2">⟳</span>
                <span v-else class="material-icons mr-2 text-lg">save</span>
                {{ cargandoGuardar ? 'Actualizando...' : 'Actualizar Evento' }}
              </button>
            </div>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const route = useRoute()
const { $toast } = useNuxtApp()
const eventoId = route.params.id as string

const cargando = ref(true)
const cargandoGuardar = ref(false)

// Datos de ejemplo
const tiposEventos = ref([
  { id: '1', nombre: 'Conferencia' },
  { id: '2', nombre: 'Reunión de Hermanos' },
  { id: '3', nombre: 'Celebración Eucarística' },
  { id: '4', nombre: 'Procesión' },
  { id: '5', nombre: 'Taller' },
  { id: '6', nombre: 'Asamblea' }
])

const salones = ref([
  { id: '1', nombre: 'Iglesia San Agustín' },
  { id: '2', nombre: 'Salón Santa Mónica' },
  { id: '3', nombre: 'Capilla del Señor de los Milagros' },
  { id: '4', nombre: 'Patio Central' },
  { id: '5', nombre: 'Auditorio' }
])

const hermanos = ref([
  { id: '1', nombre: 'Juan Pérez Rodríguez' },
  { id: '2', nombre: 'María González López' },
  { id: '3', nombre: 'Carlos Mendoza Silva' },
  { id: '4', nombre: 'Ana Torres Jiménez' },
  { id: '5', nombre: 'Luis Ramírez Castro' }
])

// Datos de ejemplo de eventos por ID
const eventosEjemplo: { [key: string]: any } = {
  '1': {
    id: '1',
    asunto: 'Conferencia del Papa Francisco',
    descripcion: 'Conferencia especial sobre la fe católica y la devoción al Señor de los Milagros.',
    tipo_evento_id: '1',
    fecha: '2025-09-30',
    inicio: '19:30',
    fin: '21:00',
    salon_id: '1',
    responsable_id: '1',
    requiere_asistencia: true,
    es_publico: true,
    capacidad_maxima: 200,
    codigo_acceso: 'CONF2025'
  },
  '2': {
    id: '2',
    asunto: 'Reunión de Planificación Anual',
    descripcion: 'Reunión para planificar las actividades del próximo año.',
    tipo_evento_id: '2',
    fecha: '2025-10-15',
    inicio: '18:00',
    fin: '20:00',
    salon_id: '2',
    responsable_id: '2',
    requiere_asistencia: true,
    es_publico: false,
    capacidad_maxima: 50,
    codigo_acceso: ''
  },
  '3': {
    id: '3',
    asunto: 'Procesión del Señor de los Milagros',
    descripcion: 'Procesión anual en honor al Señor de los Milagros.',
    tipo_evento_id: '4',
    fecha: '2025-10-28',
    inicio: '16:00',
    fin: '19:00',
    salon_id: '4',
    responsable_id: '3',
    requiere_asistencia: false,
    es_publico: true,
    capacidad_maxima: 1000,
    codigo_acceso: ''
  }
}

// Formulario reactivo
const formulario = reactive({
  asunto: '',
  descripcion: '',
  tipo_evento_id: '',
  fecha: '',
  inicio: '',
  fin: '',
  salon_id: '',
  responsable_id: '',
  requiere_asistencia: false,
  es_publico: false,
  capacidad_maxima: 0,
  codigo_acceso: ''
})

const actualizarEvento = async () => {
  cargandoGuardar.value = true
  try {
    // Simular llamada a API
    await new Promise(resolve => setTimeout(resolve, 2000))
    
    $toast.success('Evento actualizado exitosamente')
    await navigateTo(`/eventos/${eventoId}`)
  } catch (error) {
    console.error('Error al actualizar evento:', error)
    $toast.error('Error al actualizar el evento')
  } finally {
    cargandoGuardar.value = false
  }
}

const eliminarEvento = async () => {
  if (confirm('¿Está seguro de que desea eliminar este evento? Esta acción no se puede deshacer.')) {
    try {
      // Simular llamada a API
      await new Promise(resolve => setTimeout(resolve, 1000))
      
      $toast.success('Evento eliminado exitosamente')
      await navigateTo('/eventos')
    } catch (error) {
      console.error('Error al eliminar evento:', error)
      $toast.error('Error al eliminar el evento')
    }
  }
}

// Cargar datos del evento
onMounted(async () => {
  cargando.value = true
  try {
    // Simular carga de datos
    await new Promise(resolve => setTimeout(resolve, 800))
    
    const eventoData = eventosEjemplo[eventoId] || eventosEjemplo['1']
    
    if (!eventosEjemplo[eventoId]) {
      $toast.warning('Evento no encontrado, cargando evento de ejemplo')
    }
    
    // Llenar formulario con datos del evento
    Object.assign(formulario, eventoData)
    
  } catch (error) {
    console.error('Error al cargar evento:', error)
    $toast.error('Error al cargar el evento')
    // Cargar datos por defecto en caso de error
    Object.assign(formulario, eventosEjemplo['1'])
  } finally {
    cargando.value = false
  }
})

useHead({
  title: 'Editar Evento'
})
</script>

<style scoped>
@import url('https://fonts.googleapis.com/icon?family=Material+Icons');

.material-icons {
  font-family: 'Material Icons';
  font-weight: normal;
  font-style: normal;
  font-size: 24px;
  line-height: 1;
  letter-spacing: normal;
  text-transform: none;
  display: inline-block;
  white-space: nowrap;
  word-wrap: normal;
  direction: ltr;
  -webkit-font-feature-settings: 'liga';
  -webkit-font-smoothing: antialiased;
}
</style>