<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-6">
          <div class="flex items-center space-x-4">
            <button 
              @click="goBackToSearch"
              class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700"
            >
              <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
              </svg>
              Volver a Colegiados
            </button>
            <div v-if="currentColegiado">
              <h1 class="text-2xl font-bold text-gray-900">
                {{ formatFullName(currentColegiado) }}
              </h1>
              <p class="text-sm text-gray-600 mt-1">
                {{ formatIdentification(currentColegiado) }}
              </p>
            </div>
            <div v-else-if="loading">
              <div class="animate-pulse">
                <div class="h-6 bg-gray-200 rounded w-48 mb-2"></div>
                <div class="h-4 bg-gray-200 rounded w-32"></div>
              </div>
            </div>
          </div>
          
          <div v-if="currentColegiado" class="flex space-x-3">
            <NuxtLink 
              :to="`/editarcolegiado/${currentColegiado.auth.id}`"
              class="inline-flex items-center px-4 py-2 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <svg class="-ml-1 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
              </svg>
              Editar
            </NuxtLink>
            <button class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
              <svg class="-ml-1 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
              Generar Certificado
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Content -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Loading State -->
      <div v-if="loading" class="space-y-6">
        <div class="bg-white rounded-lg shadow-sm border p-8">
          <div class="animate-pulse">
            <div class="flex items-center space-x-4 mb-6">
              <div class="h-16 w-16 bg-gray-200 rounded-full"></div>
              <div class="flex-1">
                <div class="h-6 bg-gray-200 rounded w-1/2 mb-2"></div>
                <div class="h-4 bg-gray-200 rounded w-1/3"></div>
              </div>
            </div>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="space-y-4">
                <div class="h-4 bg-gray-200 rounded w-3/4"></div>
                <div class="h-4 bg-gray-200 rounded w-5/6"></div>
                <div class="h-4 bg-gray-200 rounded w-2/3"></div>
              </div>
              <div class="space-y-4">
                <div class="h-4 bg-gray-200 rounded w-4/5"></div>
                <div class="h-4 bg-gray-200 rounded w-3/5"></div>
                <div class="h-4 bg-gray-200 rounded w-5/6"></div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-md p-4">
        <div class="flex">
          <svg class="h-5 w-5 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al cargar colegiado</h3>
            <p class="text-sm text-red-700 mt-1">{{ error }}</p>
          </div>
        </div>
      </div>

      <!-- Colegiado Details -->
      <div v-else-if="currentColegiado" class="space-y-6">
        <!-- Status Card -->
        <div class="bg-white rounded-lg shadow-sm border p-6">
          <div class="flex items-center justify-between">
            <div class="flex items-center space-x-4">
              <div class="h-16 w-16 rounded-full bg-gray-200 flex items-center justify-center">
                <span class="text-xl font-medium text-gray-600">
                  {{ getInitials(formatFullName(currentColegiado)) }}
                </span>
              </div>
              <div>
                <h2 class="text-xl font-semibold text-gray-900">
                  {{ formatFullName(currentColegiado) }}
                </h2>
                <p class="text-sm text-gray-600">{{ currentColegiado.auth.email }}</p>
              </div>
            </div>
            <div class="text-right">
              <span :class="[
                'inline-flex items-center px-3 py-1 rounded-full text-sm font-medium',
                currentColegiado.auth.active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'
              ]">
                {{ currentColegiado.auth.active ? 'Activo' : 'Inactivo' }}
              </span>
              <p class="text-sm text-gray-500 mt-1">
                Creado: {{ formatDate(currentColegiado.auth.created_at) }}
              </p>
            </div>
          </div>
        </div>

        <!-- Main Information Grid -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <!-- Personal Information -->
          <div class="lg:col-span-2 space-y-6">
            <!-- Datos Personales -->
            <div class="bg-white rounded-lg shadow-sm border">
              <div class="px-6 py-4 border-b border-gray-200">
                <h3 class="text-lg font-medium text-gray-900">Información Personal</h3>
              </div>
              <div class="px-6 py-4">
                <dl class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                  <div>
                    <dt class="text-sm font-medium text-gray-500">Nombres</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.data.nombres }}</dd>
                  </div>
                  <div>
                    <dt class="text-sm font-medium text-gray-500">Apellidos</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.data.apellidos }}</dd>
                  </div>
                  <div v-if="currentColegiado.data.dni">
                    <dt class="text-sm font-medium text-gray-500">DNI</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.data.dni }}</dd>
                  </div>
                  <div v-if="currentColegiado.data.codigo">
                    <dt class="text-sm font-medium text-gray-500">Código</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.data.codigo }}</dd>
                  </div>
                  <div v-if="currentColegiado.data.sexo">
                    <dt class="text-sm font-medium text-gray-500">Sexo</dt>
                    <dd class="text-sm text-gray-900">{{ formatSexo(currentColegiado.data.sexo) }}</dd>
                  </div>
                  <div v-if="currentColegiado.data.fecha_nacimiento">
                    <dt class="text-sm font-medium text-gray-500">Fecha de Nacimiento</dt>
                    <dd class="text-sm text-gray-900">{{ formatDate(currentColegiado.data.fecha_nacimiento) }}</dd>
                  </div>
                  <div v-if="currentColegiado.data.telefono">
                    <dt class="text-sm font-medium text-gray-500">Teléfono</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.data.telefono }}</dd>
                  </div>
                  <div v-if="currentColegiado.data.celular">
                    <dt class="text-sm font-medium text-gray-500">Celular</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.data.celular }}</dd>
                  </div>
                </dl>
              </div>
            </div>

            <!-- Residencia -->
            <div v-if="currentColegiado.residencia" class="bg-white rounded-lg shadow-sm border">
              <div class="px-6 py-4 border-b border-gray-200">
                <h3 class="text-lg font-medium text-gray-900">Residencia</h3>
              </div>
              <div class="px-6 py-4">
                <dl class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                  <div v-if="currentColegiado.residencia.direccion" class="sm:col-span-2">
                    <dt class="text-sm font-medium text-gray-500">Dirección</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.residencia.direccion }}</dd>
                  </div>
                  <div v-if="currentColegiado.residencia.referencia" class="sm:col-span-2">
                    <dt class="text-sm font-medium text-gray-500">Referencia</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.residencia.referencia }}</dd>
                  </div>
                  <div v-if="currentColegiado.residencia.region">
                    <dt class="text-sm font-medium text-gray-500">Región</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.residencia.region }}</dd>
                  </div>
                  <div v-if="currentColegiado.residencia.provincia">
                    <dt class="text-sm font-medium text-gray-500">Provincia</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.residencia.provincia }}</dd>
                  </div>
                  <div v-if="currentColegiado.residencia.distrito">
                    <dt class="text-sm font-medium text-gray-500">Distrito</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.residencia.distrito }}</dd>
                  </div>
                </dl>
              </div>
            </div>

            <!-- Trabajo -->
            <div v-if="currentColegiado.trabajo" class="bg-white rounded-lg shadow-sm border">
              <div class="px-6 py-4 border-b border-gray-200">
                <h3 class="text-lg font-medium text-gray-900">Información Laboral</h3>
              </div>
              <div class="px-6 py-4">
                <dl class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                  <div v-if="currentColegiado.trabajo.centro_trabajo">
                    <dt class="text-sm font-medium text-gray-500">Centro de Trabajo</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.trabajo.centro_trabajo }}</dd>
                  </div>
                  <div v-if="currentColegiado.trabajo.cargo">
                    <dt class="text-sm font-medium text-gray-500">Cargo</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.trabajo.cargo }}</dd>
                  </div>
                  <div v-if="currentColegiado.trabajo.sector">
                    <dt class="text-sm font-medium text-gray-500">Sector</dt>
                    <dd class="text-sm text-gray-900">{{ formatSector(currentColegiado.trabajo.sector) }}</dd>
                  </div>
                </dl>
              </div>
            </div>
          </div>

          <!-- Sidebar -->
          <div class="space-y-6">
            <!-- Colegiación -->
            <div v-if="currentColegiado.colegiacion" class="bg-white rounded-lg shadow-sm border">
              <div class="px-6 py-4 border-b border-gray-200">
                <h3 class="text-lg font-medium text-gray-900">Colegiación</h3>
              </div>
              <div class="px-6 py-4">
                <dl class="space-y-3">
                  <div v-if="currentColegiado.colegiacion.fecha_colegiacion">
                    <dt class="text-sm font-medium text-gray-500">Fecha de Colegiación</dt>
                    <dd class="text-sm text-gray-900">{{ formatDate(currentColegiado.colegiacion.fecha_colegiacion) }}</dd>
                  </div>
                  <div v-if="currentColegiado.colegiacion.codigo_colegiacion">
                    <dt class="text-sm font-medium text-gray-500">Código de Colegiación</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.colegiacion.codigo_colegiacion }}</dd>
                  </div>
                </dl>
              </div>
            </div>

            <!-- Estado -->
            <div v-if="currentColegiado.estado" class="bg-white rounded-lg shadow-sm border">
              <div class="px-6 py-4 border-b border-gray-200">
                <h3 class="text-lg font-medium text-gray-900">Estado Actual</h3>
              </div>
              <div class="px-6 py-4">
                <dl class="space-y-3">
                  <div>
                    <dt class="text-sm font-medium text-gray-500">Estado</dt>
                    <dd>
                      <span :class="[
                        'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                        currentColegiado.estado.estado ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'
                      ]">
                        {{ currentColegiado.estado.estado ? 'Al día' : 'Pendiente' }}
                      </span>
                    </dd>
                  </div>
                  <div v-if="currentColegiado.estado.ultima_fecha_pago">
                    <dt class="text-sm font-medium text-gray-500">Último Pago</dt>
                    <dd class="text-sm text-gray-900">{{ formatDate(currentColegiado.estado.ultima_fecha_pago) }}</dd>
                  </div>
                  <div v-if="currentColegiado.estado.concepto">
                    <dt class="text-sm font-medium text-gray-500">Concepto</dt>
                    <dd class="text-sm text-gray-900">{{ currentColegiado.estado.concepto }}</dd>
                  </div>
                </dl>
              </div>
            </div>

            <!-- Acciones -->
            <div class="bg-white rounded-lg shadow-sm border">
              <div class="px-6 py-4 border-b border-gray-200">
                <h3 class="text-lg font-medium text-gray-900">Acciones</h3>
              </div>
              <div class="px-6 py-4 space-y-3">
                <button class="w-full text-left px-3 py-2 text-sm text-gray-700 hover:bg-gray-50 rounded-md border border-gray-200">
                  Ver Historial de Pagos
                </button>
                <button class="w-full text-left px-3 py-2 text-sm text-gray-700 hover:bg-gray-50 rounded-md border border-gray-200">
                  Generar Certificado
                </button>
                <button class="w-full text-left px-3 py-2 text-sm text-gray-700 hover:bg-gray-50 rounded-md border border-gray-200">
                  Actualizar Estado
                </button>
                <button class="w-full text-left px-3 py-2 text-sm text-gray-700 hover:bg-gray-50 rounded-md border border-gray-200">
                  Enviar Notificación
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- Estudios -->
        <div v-if="currentColegiado.estudios && currentColegiado.estudios.length > 0" class="bg-white rounded-lg shadow-sm border">
          <div class="px-6 py-4 border-b border-gray-200">
            <h3 class="text-lg font-medium text-gray-900">Estudios</h3>
          </div>
          <div class="px-6 py-4">
            <div class="space-y-4">
              <div v-for="estudio in currentColegiado.estudios" :key="estudio.tipo" class="border-l-4 border-blue-400 pl-4">
                <div class="flex justify-between items-start">
                  <div>
                    <h4 class="text-sm font-medium text-gray-900">{{ estudio.titulo_profesional || estudio.grado_academico }}</h4>
                    <p class="text-sm text-gray-600">{{ estudio.universidad }}</p>
                    <p v-if="estudio.mencion" class="text-sm text-gray-500">Mención: {{ estudio.mencion }}</p>
                  </div>
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                    {{ formatTipoEstudio(estudio.tipo) }}
                  </span>
                </div>
                <p v-if="estudio.fecha_expedicion" class="text-xs text-gray-500 mt-1">
                  Expedido: {{ formatDate(estudio.fecha_expedicion) }}
                </p>
              </div>
            </div>
          </div>
        </div>

        <!-- Familia -->
        <div v-if="currentColegiado.familia && currentColegiado.familia.length > 0" class="bg-white rounded-lg shadow-sm border">
          <div class="px-6 py-4 border-b border-gray-200">
            <h3 class="text-lg font-medium text-gray-900">Información Familiar</h3>
          </div>
          <div class="px-6 py-4">
            <div class="space-y-4">
              <div v-for="familiar in currentColegiado.familia" :key="familiar.tipo" class="border-l-4 border-green-400 pl-4">
                <div class="flex justify-between items-start">
                  <div>
                    <h4 class="text-sm font-medium text-gray-900">{{ familiar.nombres }} {{ familiar.apellidos }}</h4>
                    <p v-if="familiar.dni" class="text-sm text-gray-600">DNI: {{ familiar.dni }}</p>
                    <p v-if="familiar.fecha_nacimiento" class="text-sm text-gray-500">
                      Nacimiento: {{ formatDate(familiar.fecha_nacimiento) }}
                    </p>
                  </div>
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                    {{ formatTipoFamiliar(familiar.tipo) }}
                  </span>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Deportes -->
        <div v-if="currentColegiado.deportes && currentColegiado.deportes.length > 0" class="bg-white rounded-lg shadow-sm border">
          <div class="px-6 py-4 border-b border-gray-200">
            <h3 class="text-lg font-medium text-gray-900">Deportes</h3>
          </div>
          <div class="px-6 py-4">
            <div class="flex flex-wrap gap-2">
              <span v-for="deporte in currentColegiado.deportes" :key="deporte.deporte" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-purple-100 text-purple-800">
                {{ deporte.deporte }}
              </span>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { ColegiadoCompleto } from '~/shared/types/colegiado'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Composables
const route = useRoute()
const router = useRouter()
const { currentColegiado, loading, error, getColegiado, formatFullName, formatIdentification } = useColegiados()

// Función para regresar al buscador manteniendo el estado
const goBackToSearch = () => {
  const searchParam = route.query.search as string
  if (searchParam) {
    router.push(`/colegiados?search=${encodeURIComponent(searchParam)}`)
  } else {
    router.push('/colegiados')
  }
}

// Computed para obtener la familia como array mutable
const familiaData = computed(() => {
  if (!currentColegiado.value?.familia) return []
  return [...currentColegiado.value.familia] // Crear una copia mutable del array readonly
})

// Cargar colegiado al montar el componente
onMounted(async () => {
  const id = route.params.id as string
  if (id) {
    await getColegiado(id)
  }
})

// Funciones de formateo
const formatDate = (date: Date | string): string => {
  if (!date) return ''
  const d = new Date(date)
  return d.toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatSexo = (sexo: string): string => {
  const map: Record<string, string> = {
    'M': 'Masculino',
    'F': 'Femenino',
    'Otro': 'Otro'
  }
  return map[sexo] || sexo
}

const formatSector = (sector: string): string => {
  const map: Record<string, string> = {
    'publico': 'Público',
    'privado': 'Privado',
    'independiente': 'Independiente'
  }
  return map[sector] || sector
}

const formatTipoEstudio = (tipo: string): string => {
  const map: Record<string, string> = {
    'superior': 'Educación Superior',
    'especialidad': 'Especialidad'
  }
  return map[tipo] || tipo
}

const formatTipoFamiliar = (tipo: string): string => {
  const map: Record<string, string> = {
    'pareja': 'Pareja',
    'hijo': 'Hijo/a',
    'referencia': 'Referencia'
  }
  return map[tipo] || tipo
}

const getInitials = (name: string): string => {
  return name
    .split(' ')
    .map(word => word.charAt(0))
    .join('')
    .toUpperCase()
    .slice(0, 2)
}
</script>