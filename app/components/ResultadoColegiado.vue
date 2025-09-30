<template>
  <div v-if="colegiado" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 mt-8">
    <div class="bg-white rounded-lg shadow-sm border">
      <div class="px-6 py-4 border-b border-gray-200">
        <div class="flex items-center justify-between">
          <h2 class="text-lg font-medium text-gray-900">Información del Hermano</h2>
          <div class="flex space-x-3">
            <NuxtLink 
              :to="`/editarcolegiado/${colegiado.id}?search=${encodeURIComponent(searchQuery)}`"
              class="inline-flex items-center px-3 py-2 border border-gray-300 shadow-sm text-sm leading-4 font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <svg class="-ml-1 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
              </svg>
              Editar
            </NuxtLink>
            <NuxtLink 
              :to="`/colegiados/${colegiado.id}?search=${encodeURIComponent(searchQuery)}`"
              class="inline-flex items-center px-3 py-2 border border-transparent text-sm leading-4 font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <svg class="-ml-1 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
              </svg>
              Ver Detalle
            </NuxtLink>
          </div>
        </div>
      </div>
      
      <div class="px-6 py-6">
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <!-- Información Personal -->
          <div class="space-y-4">
            <h3 class="text-sm font-medium text-gray-900 uppercase tracking-wide">Información Personal</h3>
            <div class="space-y-3">
              <div>
                <dt class="text-sm font-medium text-gray-500">Nombre Completo</dt>
                <dd class="text-sm text-gray-900">{{ formatFullName(colegiado) }}</dd>
              </div>
              <div v-if="colegiado.codigo">
                <dt class="text-sm font-medium text-gray-500">Código</dt>
                <dd class="text-sm text-gray-900">{{ colegiado.codigo }}</dd>
              </div>
              <div v-if="colegiado.dni">
                <dt class="text-sm font-medium text-gray-500">DNI</dt>
                <dd class="text-sm text-gray-900">{{ colegiado.dni }}</dd>
              </div>
              <div>
                <dt class="text-sm font-medium text-gray-500">Email</dt>
                <dd class="text-sm text-gray-900">{{ colegiado.email }}</dd>
              </div>
            </div>
          </div>
          
          <!-- Estado -->
          <div class="space-y-4">
            <h3 class="text-sm font-medium text-gray-900 uppercase tracking-wide">Estado</h3>
            <div class="space-y-3">
              <div>
                <dt class="text-sm font-medium text-gray-500">Estado Actual</dt>
                <dd>
                  <span :class="[
                    'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                    colegiado.estado_activo ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'
                  ]">
                    {{ colegiado.estado_activo ? 'Activo' : 'Inactivo' }}
                  </span>
                </dd>
              </div>
            </div>
          </div>
          
          <!-- Acciones Rápidas -->
          <div class="space-y-4">
            <h3 class="text-sm font-medium text-gray-900 uppercase tracking-wide">Acciones</h3>
            <div class="space-y-2">
              <button 
                @click="$emit('action-clicked', 'historial-pagos')"
                class="w-full text-left px-3 py-2 text-sm text-gray-700 hover:bg-gray-50 rounded-md border border-gray-200"
              >
                Ver Historial de Pagos
              </button>
              <button 
                @click="$emit('action-clicked', 'generar-certificado')"
                class="w-full text-left px-3 py-2 text-sm text-gray-700 hover:bg-gray-50 rounded-md border border-gray-200"
              >
                Generar Certificado
              </button>
              <button 
                @click="$emit('action-clicked', 'enviar-notificacion')"
                class="w-full text-left px-3 py-2 text-sm text-gray-700 hover:bg-gray-50 rounded-md border border-gray-200"
              >
                Enviar Notificación
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { ColegiadoBusqueda } from '~/shared/types/colegiado'

// Props
interface Props {
  colegiado: ColegiadoBusqueda | null
  searchQuery: string
}

// Emits
interface Emits {
  'action-clicked': [action: string]
}

defineProps<Props>()
defineEmits<Emits>()

// Composables
const { formatFullName } = useColegiados()
</script>