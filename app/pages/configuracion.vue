<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="py-6">
          <h1 class="text-2xl font-bold text-gray-900">Configuración del Sistema</h1>
          <p class="mt-1 text-sm text-gray-600">Gestiona las configuraciones generales del sistema</p>
        </div>
      </div>
    </div>

    <!-- Main Content -->
    <div v-if="!accesoDenegado" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div class="flex gap-8">
        <!-- Sidebar con pestañas verticales agrupadas -->
        <div class="w-64 flex-shrink-0">
          <nav class="space-y-3">
            <template v-for="(group, gi) in tabGroups" :key="group.id">
              <div class="space-y-1">
                <div v-if="group.name" class="text-xs font-semibold text-gray-500 uppercase px-3">{{ group.name }}</div>
                <button
                  v-for="tab in group.tabs"
                  :key="tab.id"
                  @click="activeTab = tab.id"
                  :class="[
                    'w-full text-left px-3 py-2 rounded-md text-sm font-medium transition-colors flex items-center',
                    activeTab === tab.id
                      ? 'bg-purple-100 text-purple-700 border-l-4 border-purple-500'
                      : 'text-gray-600 hover:text-gray-900 hover:bg-gray-100'
                  ]"
                >
                  <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path v-if="tab.id === 'conceptos'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M7 3h5c.512 0 1.024.195 1.414.586l7 7a2 2 0 010 2.828l-7 7a2 2 0 01-2.828 0l-7-7A1.994 1.994 0 013 12V7a4 4 0 014-4z" />
                    <path v-else-if="tab.id === 'proveedores'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
                    <path v-else-if="tab.id === 'conceptos-egresos'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z" />
                    <path v-else-if="tab.id === 'metodos-pago'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z" />
                    <path v-else-if="tab.id === 'tipos-inventario'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4" />
                    <path v-else-if="tab.id === 'categorias-inventario'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
                    <path v-else-if="tab.id === 'ubicaciones-inventario'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
                    <path v-else-if="tab.id === 'unidades-medida'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 6l3 1m0 0l-3 9a5.002 5.002 0 006.001 0M6 7l3 9M6 7l6-2m6 2l3-1m-3 1l-3 9a5.002 5.002 0 006.001 0M18 7l3 9m-3-9l-6-2m0-2v2m0 16V5m0 16l-3-9m3 9l3-9" />
                    <path v-else-if="tab.id === 'tipos-movimiento'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7h12m0 0l-4-4m4 4l-4 4m0 6H4m0 0l4 4m-4-4l4-4" />
                    <path v-else-if="tab.id === 'sistema'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543 .94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543 .826-3.31 2.37-2.37 .996 .608 2.296 .07 2.572-1.065z" />
                    <path v-else-if="tab.id === 'usuarios'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z" />
                    <path v-else-if="tab.id === 'secretaria'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                    <path v-else stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
                  </svg>
                  {{ tab.name }}
                </button>
              </div>
              <hr v-if="gi < tabGroups.length - 1" class="my-2 border-gray-200" />
            </template>
          </nav>
        </div>

        <!-- Content Area -->
        <div class="flex-1 bg-white rounded-lg shadow-sm border min-h-[600px]">
          <!-- Conceptos de Ingresos Tab -->
          <ConceptosIngresos v-if="activeTab === 'conceptos'" />
          
          <!-- Tipos de Documento de Ingreso Tab -->
          <TiposDocumentoIngresos v-if="activeTab === 'tipos-documento-ingreso'" />
          
          <!-- Proveedores Tab -->
          <Proveedores v-if="activeTab === 'proveedores'" />

          <!-- Conceptos de Egresos Tab -->
          <ConceptosEgresos v-if="activeTab === 'conceptos-egresos'" />
          
          <!-- Tipos de Documento de Egreso Tab -->
          <TiposDocumentoEgresos v-if="activeTab === 'tipos-documento-egreso'" />
          
          <!-- Métodos de Pago Tab -->
          <MetodosPago v-if="activeTab === 'metodos-pago'" />
          
          <!-- Tipos de Eventos Tab -->
          <TiposEventos v-if="activeTab === 'tipos-eventos'" />
          
          <!-- Tipos de Documentos Tab -->
          <DocumentosTipos v-if="activeTab === 'documentos-tipos'" />
          
          <!-- Tipos de Requerimientos Tab -->
          <RequerimientosTipos v-if="activeTab === 'requerimientos-tipos'" />
          
          <!-- Tipos de Inventario Tab -->
          <TiposInventario v-if="activeTab === 'tipos-inventario'" />
          
          <!-- Categorías de Inventario Tab -->
          <CategoriasInventario v-if="activeTab === 'categorias-inventario'" />
          
          <!-- Ubicaciones de Inventario Tab -->
          <UbicacionesInventario v-if="activeTab === 'ubicaciones-inventario'" />
          
          <!-- Unidades de Medida Tab -->
          <UnidadesMedida v-if="activeTab === 'unidades-medida'" />
          
          <!-- Tipos de Movimiento Tab -->
          <TiposMovimiento v-if="activeTab === 'tipos-movimiento'" />
          
          <!-- Sistema Tab -->
          <ConfiguracionSistema v-if="activeTab === 'sistema'" :is-admin="esAdmin" />
          
          <!-- Usuarios Tab -->
          <GestionUsuarios v-if="activeTab === 'usuarios'" />
          
          <!-- Reportes Tab -->
          <ConfiguracionReportes v-if="activeTab === 'reportes'" />
          
          <!-- Secretaria Tab -->
          <ConfiguracionSecretaria v-if="activeTab === 'secretaria'" />
        </div>
      </div>
    </div>

    <!-- Acceso Denegado -->
    <div v-else class="flex items-center justify-center min-h-[70vh]">
      <div class="text-center p-8 max-w-md">
        <div class="bg-red-50 border border-red-200 rounded-lg p-8">
          <svg class="h-16 w-16 text-red-400 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.998-.833-2.732 0L4.732 16.5c-.77.833.192 2.5 1.732 2.5z" />
          </svg>
          <h2 class="text-2xl font-bold text-red-800 mb-2">Acceso Denegado</h2>
          <p class="text-red-600 mb-6">No tienes permisos de administrador para acceder a esta sección.</p>
          <button 
            @click="redirectToDashboard"
            class="px-6 py-3 bg-red-600 text-white font-medium rounded-lg hover:bg-red-700 transition-colors"
          >
            Volver al Dashboard
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
// Importar componentes existentes
import ConceptosIngresos from '~/components/configuracion/ConceptosIngresos.vue'
import TiposDocumentoIngresos from '~/components/configuracion/TiposDocumentoIngresos.vue'
import ConceptosEgresos from '~/components/configuracion/ConceptosEgresos.vue'
import MetodosPago from '~/components/configuracion/MetodosPago.vue'
import ConfiguracionSistema from '~/components/configuracion/ConfiguracionSistema.vue'
import GestionUsuarios from '~/components/configuracion/GestionUsuarios.vue'
import ConfiguracionReportes from '~/components/configuracion/ConfiguracionReportes.vue'
import TiposInventario from '~/components/configuracion/TiposInventario.vue'
import CategoriasInventario from '~/components/configuracion/CategoriasInventario.vue'
import UbicacionesInventario from '~/components/configuracion/UbicacionesInventario.vue'
import UnidadesMedida from '~/components/configuracion/UnidadesMedida.vue'
import TiposMovimiento from '~/components/configuracion/TiposMovimiento.vue'
import TiposEventos from '~/components/configuracion/TiposEventos.vue'
import DocumentosTipos from '~/components/configuracion/DocumentosTipos.vue'
import RequerimientosTipos from '~/components/configuracion/RequerimientosTipos.vue'
import TiposDocumentoEgresos from '~/components/configuracion/TiposDocumentoEgresos.vue'
import ConfiguracionSecretaria from '@/components/configuracion/ConfiguracionSecretaria.vue'
import Proveedores from '@/components/configuracion/Proveedores.vue'

// Composable de autenticación
const { user, hasRole, isLoggedIn } = useAuth()
const router = useRouter()
const esAdmin = computed(() => hasRole('Superadministrador') || hasRole('admin') || hasRole('Administrador'))

// Estado reactivo
const activeTab = ref('conceptos')
const accesoDenegado = ref(false)

// Verificar acceso al montar
onMounted(() => {
  verificarAcceso()
})

// Watch para cambios en autenticación
watch([() => user.value, () => isLoggedIn.value], () => {
  verificarAcceso()
})

const verificarAcceso = () => {
  if (!isLoggedIn.value) {
    // Redirigir a login si no está autenticado
    router.push('/login')
    return
  }

  if (!esAdmin.value) {
    accesoDenegado.value = true
  } else {
    accesoDenegado.value = false
  }
}

const redirectToDashboard = () => {
  router.push('/dashboard')
}

// Configuración de pestañas agrupadas
const tabGroups = [
  {
    id: 'grupo-finanzas',
    name: 'Finanzas',
    tabs: [
      { id: 'conceptos', name: 'Conceptos de Ingresos' },
      { id: 'tipos-documento-ingreso', name: 'Tipos de Documento de Ingreso' },
      { id: 'proveedores', name: 'Proveedores' },
      { id: 'conceptos-egresos', name: 'Conceptos de Egresos' },
      { id: 'tipos-documento-egreso', name: 'Tipos de Documento de Egreso' },
      { id: 'metodos-pago', name: 'Métodos de Pago' },
      { id: 'reportes', name: 'Reportes' }
    ]
  },
  {
    id: 'grupo-operaciones',
    name: 'Operaciones',
    tabs: [
      { id: 'tipos-eventos', name: 'Tipos de Eventos' },
      { id: 'documentos-tipos', name: 'Tipos de Documentos' },
      { id: 'requerimientos-tipos', name: 'Tipos de Requerimientos' },
      { id: 'secretaria', name: 'Secretaría' }
    ]
  },
  {
    id: 'grupo-inventario',
    name: 'Inventario',
    tabs: [
      { id: 'tipos-inventario', name: 'Tipos de Inventario' },
      { id: 'categorias-inventario', name: 'Categorías de Inventario' },
      { id: 'ubicaciones-inventario', name: 'Ubicaciones de Inventario' },
      { id: 'unidades-medida', name: 'Unidades de Medida' },
      { id: 'tipos-movimiento', name: 'Tipos de Movimiento' }
    ]
  },
  {
    id: 'grupo-sistema',
    name: 'Sistema',
    tabs: [
      { id: 'sistema', name: 'Sistema' },
      { id: 'usuarios', name: 'Usuarios' }
    ]
  }
]

// Meta del head
definePageMeta({
  layout: 'default'
})

useHead({
  title: 'Configuración del Sistema'
})
</script>

<style scoped>
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.3s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>