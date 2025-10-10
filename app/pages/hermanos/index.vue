<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Componente de Búsqueda -->
    <BuscadorColegiado
      v-model="searchQuery"
      :selected-colegiado="selectedColegiado"
      @colegiado-selected="onColegiadoSelected"
      @search-cleared="onSearchCleared"
    />
    
    <!-- Panel de resultados y ingresos -->
    <div v-if="selectedColegiado" class="px-4 sm:px-6 lg:px-8 mt-4">
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Lado izquierdo: Resultado del Colegiado -->
         <!-- Lado derecho: Ingresos relacionados -->
        <div class="lg:col-span-2">
          <div class="bg-white rounded-lg shadow-sm border border-gray-200">
            <div class="px-4 py-4 border-b border-gray-200 flex items-center justify-between">
              <div>
                <h2 class="text-lg font-semibold text-gray-900">Ingresos relacionados</h2>
                <p class="text-sm text-gray-500">Ventas vinculadas al colegiado seleccionado</p>
              </div>
              <div class="flex items-center gap-3" v-if="ventasLoading">
                <span class="text-sm text-gray-500">Cargando...</span>
              </div>
            </div>

            <!-- Lista de ventas como acordeón -->
            <div class="divide-y divide-gray-200" v-if="ventasCombinadas && ventasCombinadas.length">
              <div v-for="venta in ventasCombinadas" :key="venta.idventa" class="">
                <button
                  type="button"
                  class="w-full flex items-center justify-between px-4 py-3 hover:bg-gray-50"
                  @click="toggleDetalle(venta.idventa)"
                >
                  <div class="flex items-center gap-3">
                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium"
                      :class="obtenerColorEstado(venta.estadopago)">
                      {{ venta.estadopago }}
                    </span>
                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                      {{ obtenerRelacionVenta(venta) }}
                    </span>
                    <div>
                      <p class="text-sm font-medium text-gray-900">
                        {{ venta.txtSERIE }}-{{ venta.txtNUMERO }} · {{ formatearFecha(venta.txtFECHA_DOCUMENTO) }}
                      </p>
                      <p class="text-sm text-gray-500">
                        {{ venta.cliente?.nombre_razon_social }} · Total: {{ formatearMoneda(venta.txtTOTAL) }}
                      </p>
                    </div>
                  </div>
                  <svg class="h-5 w-5 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                  </svg>
                </button>

                <!-- Detalle -->
                <div v-show="isDetalleOpen(venta.idventa)" class="px-4 py-4 bg-gray-50">
                  <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div>
                      <h4 class="text-sm font-semibold text-gray-900 mb-2">Items</h4>
                      <ul class="space-y-2">
                        <li v-for="detalle in venta.detalles" :key="detalle.id_detalle_venta" class="flex items-center justify-between">
                          <div>
                            <p class="text-sm text-gray-900">{{ detalle.nombreproducto }}</p>
                            <p class="text-xs text-gray-500">Cant: {{ detalle.txtCANTIDAD_ARTICULO }} · Precio: {{ formatearMoneda(detalle.precio) }}</p>
                          </div>
                          <div class="text-sm font-medium text-gray-900">{{ formatearMoneda(detalle.importe) }}</div>
                        </li>
                      </ul>
                    </div>
                    <div>
                      <h4 class="text-sm font-semibold text-gray-900 mb-2">Pagos</h4>
                      <ul class="space-y-2">
                        <li v-for="pago in venta.pagos" :key="pago.idcaja" class="flex items-center justify-between">
                          <div>
                            <p class="text-sm text-gray-900">{{ formatearFecha(pago.fecha_pago) }}</p>
                            <p class="text-xs text-gray-500">{{ pago.tipo_pago }} · Ref: {{ pago.referencia || '-' }}</p>
                          </div>
                          <div class="text-sm font-medium text-gray-900">{{ formatearMoneda(pago.montosoles) }}</div>
                        </li>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Estado vacío -->
            <div v-else class="px-4 py-8 text-center">
              <p class="text-sm text-gray-500">No se encontraron ingresos para este colegiado.</p>
            </div>
          </div>
        </div>
        
        <div class="lg:col-span-1">
          <Transition
            enter-active-class="transition-all duration-300 ease-out"
            enter-from-class="opacity-0 translate-y-4"
            enter-to-class="opacity-100 translate-y-0"
            leave-active-class="transition-all duration-200 ease-in"
            leave-from-class="opacity-100 translate-y-0"
            leave-to-class="opacity-0 translate-y-4"
          >
            <ResultadoColegiado
              :colegiado="selectedColegiado"
              :search-query="searchQuery"
              @action-clicked="onActionClicked"
            />
          </Transition>
        </div>

        
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { ColegiadoBusqueda } from '~/shared/types/colegiado'
import { useVentas } from '~/composables/useVentas'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Estado local con persistencia
const searchQuery = ref('')
const selectedColegiado = ref<ColegiadoBusqueda | null>(null)

// Clave para sessionStorage
const SEARCH_STATE_KEY = 'colegiados_search_state'

// Métodos para manejar eventos de los componentes
const onColegiadoSelected = (colegiado: ColegiadoBusqueda) => {
  selectedColegiado.value = colegiado
  saveSearchState()
  // Cargar ingresos relacionados al colegiado
  cargarIngresos()
}

const onSearchCleared = () => {
  searchQuery.value = ''
  selectedColegiado.value = null
  if (process.client) {
    sessionStorage.removeItem(SEARCH_STATE_KEY)
  }
}

const onActionClicked = (action: string) => {
  // Manejar acciones específicas según el tipo
  console.log('Acción solicitada:', action)
  // Aquí se pueden implementar las acciones específicas
}

// Funciones de persistencia
const saveSearchState = () => {
  if (process.client) {
    const state = {
      searchQuery: searchQuery.value,
      selectedColegiado: selectedColegiado.value,
      timestamp: Date.now()
    }
    sessionStorage.setItem(SEARCH_STATE_KEY, JSON.stringify(state))
  }
}

const restoreSearchState = () => {
  if (process.client) {
    try {
      const savedState = sessionStorage.getItem(SEARCH_STATE_KEY)
      if (savedState) {
        const state = JSON.parse(savedState)
        // Solo restaurar si el estado es reciente (menos de 1 hora)
        if (Date.now() - state.timestamp < 3600000) {
          searchQuery.value = state.searchQuery || ''
          selectedColegiado.value = state.selectedColegiado || null
        } else {
          // Limpiar estado expirado
          sessionStorage.removeItem(SEARCH_STATE_KEY)
        }
      }
    } catch (error) {
      console.warn('Error al restaurar estado de búsqueda:', error)
      sessionStorage.removeItem(SEARCH_STATE_KEY)
    }
  }
}

// Restaurar estado al montar el componente
onMounted(() => {
  // Primero verificar si hay parámetro de búsqueda en la URL
  const route = useRoute()
  const urlSearchParam = route.query.search as string
  
  if (urlSearchParam) {
    // Si hay parámetro en la URL, usarlo
    searchQuery.value = decodeURIComponent(urlSearchParam)
    selectedColegiado.value = null
  } else {
    // Si no hay parámetro en la URL, restaurar desde sessionStorage
    restoreSearchState()
  }
  // Si hay colegiado restaurado, cargar ingresos
  if (selectedColegiado.value) {
    cargarIngresos()
  }
})

// Ventas vinculadas al colegiado seleccionado
// Contexto 1: Ventas donde el colegiado es el cliente
const ventasClienteCtx = useVentas()
const {
  ventas: ventasCliente,
  loading: loadingCliente,
  obtenerVentas: obtenerVentasCliente,
  formatearFecha,
  formatearMoneda,
  obtenerColorEstado
} = ventasClienteCtx

// Contexto 2: Ventas donde el colegiado es beneficiado (solo RUC)
const ventasBeneficiadasCtx = useVentas()
const {
  ventas: ventasBeneficiadas,
  loading: loadingBeneficiadas,
  obtenerVentas: obtenerVentasBeneficiadas
} = ventasBeneficiadasCtx

// Combinar ventas (cliente + beneficiadas[RUC])
const ventasCombinadas = computed(() => {
  const benefFiltradas = (ventasBeneficiadas.value || []).filter((v: any) => v?.cliente?.tipo_documento === 'RUC')
  const todas = [ ...(ventasCliente.value || []), ...benefFiltradas ]
  return todas.sort((a: any, b: any) => {
    const ad = new Date(a.txtFECHA_DOCUMENTO).getTime()
    const bd = new Date(b.txtFECHA_DOCUMENTO).getTime()
    return bd - ad
  })
})

const ventasLoading = computed(() => loadingCliente.value || loadingBeneficiadas.value)

// Estado para acordeón
const abiertos = ref<Record<string, boolean>>({})
const toggleDetalle = (id: string) => {
  abiertos.value[id] = !abiertos.value[id]
}
const isDetalleOpen = (id: string) => !!abiertos.value[id]

// Etiqueta de relación por venta
const obtenerRelacionVenta = (venta: any) => {
  const idCol = String(selectedColegiado.value?.id || '')
  if (venta?.cliente?.tipo_documento === 'RUC' && String(venta?.id_beneficiado || '') === idCol) {
    return 'Beneficiado'
  }
  if (String(venta?.idcliente || '') === idCol) {
    return 'Cliente'
  }
  return venta?.cliente?.tipo_documento === 'RUC' ? 'Beneficiado' : 'Cliente'
}

// Cargar ingresos por cliente y por beneficiado
const cargarIngresos = async () => {
  const idCol = selectedColegiado.value?.id
  if (!idCol) return
  await Promise.all([
    obtenerVentasCliente({ idcliente: String(idCol) }, { page: 1, limit: 10 }),
    obtenerVentasBeneficiadas({ id_beneficiado: String(idCol) }, { page: 1, limit: 10 })
  ])
}
</script>