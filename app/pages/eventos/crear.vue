<template>
  <div class="min-h-screen bg-background-light dark:bg-background-dark">
    <!-- Header -->
    <div class="bg-surface-light dark:bg-surface-dark shadow-sm border-b border-gray-200 dark:border-gray-700">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-text-light dark:text-text-dark">Crear Nuevo Evento</h1>
            <p class="mt-1 text-sm text-subtle-light dark:text-subtle-dark">
              Complete la información del nuevo evento
            </p>
          </div>
          <div class="flex gap-3">
            <NuxtLink
              to="/eventos"
              class="inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-lg text-text-light bg-surface-light hover:bg-gray-50 transition-colors"
            >
              <span class="material-icons mr-2 text-lg">arrow_back</span>
              Volver
            </NuxtLink>
          </div>
        </div>
      </div>
    </div>

    <!-- Formulario -->
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div class="bg-surface-light dark:bg-surface-dark rounded-lg shadow-sm border border-gray-200 dark:border-gray-700 p-6">
        <form @submit.prevent="crearEvento" class="space-y-8">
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
                  placeholder="Ej: Conferencia Anual"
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
                  <option v-for="tipo in tiposEventos" :key="tipo.codigo_evento" :value="tipo.codigo_evento">
                    {{ tipo.tipo_evento }}
                  </option>
                </select>
              </div>

              <div class="md:col-span-2">
                <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                  Descripción
                </label>
                <textarea
                  v-model="formulario.descripcion"
                  rows="3"
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                  placeholder="Descripción detallada del evento..."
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
                  Fecha del Evento *
                </label>
                <input
                  v-model="formulario.fecha"
                  type="date"
                  required
                  :min="fechaMinima"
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
                  Hora de Fin
                </label>
                <input
                  v-model="formulario.fin"
                  type="time"
                  :min="formulario.inicio"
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
                  Lugar/Salón *
                </label>
                <select
                  v-model="formulario.salon_id"
                  required
                  class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                >
                  <option value="">Seleccione un salón</option>
                  <option v-for="salon in salones" :key="salon.id" :value="salon.id">
                    {{ salon.nombre }} - Capacidad: {{ salon.capacidad }}
                  </option>
                </select>
                <p v-if="salonSeleccionado" class="mt-1 text-sm text-subtle-light dark:text-subtle-dark">
                  {{ salonSeleccionado.descripcion }}
                </p>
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
                    {{ hermano.nombre_completo }} - {{ hermano.cargo }}
                  </option>
                </select>
              </div>
            </div>
          </div>

          <!-- Configuraciones Adicionales -->
          <div>
            <h3 class="text-lg font-medium text-text-light dark:text-text-dark mb-4">Configuraciones Adicionales</h3>
            <div class="space-y-4">
              <div class="flex items-center">
                <input
                  v-model="formulario.requiere_asistencia"
                  type="checkbox"
                  class="h-4 w-4 text-primary focus:ring-primary border-gray-300 rounded"
                />
                <label class="ml-2 text-sm text-text-light dark:text-text-dark">
                  Requiere registro de asistencia
                </label>
              </div>

              <div class="flex items-center">
                <input
                  v-model="formulario.es_publico"
                  type="checkbox"
                  class="h-4 w-4 text-primary focus:ring-primary border-gray-300 rounded"
                />
                <label class="ml-2 text-sm text-text-light dark:text-text-dark">
                  Evento público (visible para todos los hermanos)
                </label>
              </div>

              <div v-if="formulario.requiere_asistencia" class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                  <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                    Capacidad máxima
                  </label>
                  <input
                    v-model.number="formulario.capacidad_maxima"
                    type="number"
                    min="1"
                    :max="capacidadMaximaSalon"
                    class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                    placeholder="Ej: 100"
                  />
                  <p v-if="salonSeleccionado" class="mt-1 text-xs text-subtle-light dark:text-subtle-dark">
                    Capacidad del salón: {{ salonSeleccionado.capacidad }} personas
                  </p>
                </div>

                <div>
                  <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                    Código de acceso (opcional)
                  </label>
                  <input
                    v-model="formulario.codigo_acceso"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                    placeholder="Código para registro"
                  />
                </div>
              </div>
            </div>
          </div>

          <!-- Botones de Acción -->
          <div class="flex justify-end gap-3 pt-6 border-t border-gray-200 d">
            <NuxtLink
              to="/eventos"
              class="px-6 py-2 border border-gray-300 dark:border-gray-600 text-sm font-medium rounded-lg text-text-light  bg-surface-light hover:bg-gray-50 dark:hover:bg-gray-800 transition-colors"
            >
              Cancelar
            </NuxtLink>
            <button
              type="submit"
              :disabled="cargando || !formularioValido"
              class="px-6 py-2 bg-primary text-white text-sm font-medium rounded-lg bg-purple-800 focus:outline-none focus:ring-2 focus:ring-primary focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
            >
              <span v-if="cargando" class="animate-spin mr-2">⟳</span>
              {{ cargando ? 'Creando...' : 'Crear Evento' }}
            </button>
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

const cargando = ref(false)
const eventosStore = useEventos()

// Formulario
const formulario = reactive({
  asunto: '',
  descripcion: '',
  tipo_evento_id: '',
  fecha: '',
  inicio: '',
  fin: '',
  salon_id: '',
  responsable_id: '',
  requiere_asistencia: true,
  es_publico: true,
  capacidad_maxima: null as number | null,
  codigo_acceso: ''
})

// Datos cargados
const tiposEventos = ref<any[]>([])
const salones = ref<any[]>([])
const hermanos = ref<any[]>([])

// Computed
const salonSeleccionado = computed(() => {
  const aux = salones.value.find(s => s.id === formulario.salon_id)
  formulario.capacidad_maxima = aux?.capacidad || null
  return aux
})

const capacidadMaximaSalon = computed(() => {
  console.log('Calculando capacidad máxima del salón seleccionado...', salonSeleccionado.value)
  return salonSeleccionado.value?.capacidad || 0
})

const fechaMinima = computed(() => {
  return new Date().toISOString().split('T')[0]
})

const formularioValido = computed(() => {
  return formulario.asunto &&
         formulario.tipo_evento_id &&
         formulario.fecha &&
         formulario.inicio &&
         formulario.salon_id &&
         formulario.responsable_id
})

// Método simple para mostrar mensajes
const mostrarMensaje = (mensaje: string, tipo: 'success' | 'error' | 'warning' = 'success') => {
  if (tipo === 'error') {
    alert(`❌ ${mensaje}`)
  } else if (tipo === 'warning') {
    alert(`⚠️ ${mensaje}`)
  } else {
    alert(`✅ ${mensaje}`)
  }
}

const cargarDatosIniciales = async () => {
  try {
    console.log('Cargando datos iniciales...')
    
    // Cargar tipos de evento
    tiposEventos.value = await eventosStore.obtenerTiposEvento()
    console.log('Tipos de evento cargados:', tiposEventos.value)
    
    // Cargar salones
    salones.value = await eventosStore.obtenerSalones(true)
    console.log('Salones cargados:', salones.value)
    
    // Cargar hermanos
    hermanos.value = await eventosStore.obtenerHermanos()
    console.log('Hermanos cargados:', hermanos.value)
    
  } catch (error) {
    console.error('Error al cargar datos iniciales:', error)
    mostrarMensaje('Error al cargar datos del formulario', 'error')
  }
}

const crearEvento = async () => {
  if (!formularioValido.value) {
    mostrarMensaje('Por favor complete todos los campos requeridos', 'warning')
    return
  }

  // Validar que la hora de fin sea posterior a la de inicio
  if (formulario.fin && formulario.inicio >= formulario.fin) {
    mostrarMensaje('La hora de fin debe ser posterior a la hora de inicio', 'warning')
    return
  }

  // Validar capacidad
  if (formulario.requiere_asistencia && formulario.capacidad_maxima) {
    if (formulario.capacidad_maxima > capacidadMaximaSalon.value) {
      mostrarMensaje(`La capacidad máxima no puede superar la del salón (${capacidadMaximaSalon.value})`, 'warning')
      return
    }
  }

  cargando.value = true
  
  try {
    console.log('Creando evento con datos:', formulario)
    
    // Usar el composable para crear el evento
    const resultado = await eventosStore.crearEvento(formulario)
    
    if (resultado) {
      mostrarMensaje('Evento creado exitosamente')
      
      // Redirigir al listado de eventos
      await navigateTo('/eventos')
    } else {
      throw new Error('No se pudo crear el evento')
    }
    
  } catch (error: any) {
    console.error('Error al crear evento:', error)
    mostrarMensaje(error.message || 'Error al crear el evento', 'error')
  } finally {
    cargando.value = false
  }
}

// Ciclo de vida
onMounted(() => {
  // Establecer fecha mínima como hoy
  formulario.fecha = fechaMinima.value
  // Cargar datos necesarios
  cargarDatosIniciales()
})
</script>