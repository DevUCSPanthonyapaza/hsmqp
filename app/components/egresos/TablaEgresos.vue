<template>
  <div class="overflow-x-auto">
    <table class="w-full text-sm text-left">
      <thead class="text-xs text-subtext-light dark:text-subtext-dark uppercase bg-gray-50 dark:bg-gray-700">
        <tr>
          <th class="px-4 py-3 font-medium" scope="col">Documento</th>
          <th class="px-4 py-3 font-medium" scope="col">Proveedor</th>
          <th class="px-4 py-3 font-medium" scope="col">Fecha</th>
          <th class="px-4 py-3 font-medium" scope="col">Vencimiento</th>
          <th class="px-4 py-3 font-medium" scope="col">Total</th>
          <th class="px-4 py-3 font-medium" scope="col">Estado</th>
          <th class="px-4 py-3 font-medium" scope="col">Saldo</th>
          <th class="px-4 py-3 font-medium text-center" scope="col">Acciones</th>
        </tr>
      </thead>
      <tbody>
        <tr 
          v-for="egreso in egresos" 
          :key="egreso.id"
          class="border-b dark:border-gray-700 hover:bg-gray-50 dark:hover:bg-gray-600 transition-colors"
        >
          <!-- Documento -->
          <td class="px-4 py-4">
            <div class="font-medium text-text-light dark:text-text-dark">
              {{ egreso.documento }}
            </div>
            <div class="text-xs text-subtext-light dark:text-subtext-dark mt-1">
              {{ egreso.tipo_documento }}
            </div>
          </td>
          
          <!-- Proveedor -->
          <td class="px-4 py-4">
            <div class="font-medium text-text-light dark:text-text-dark">
              {{ egreso.proveedor }}
            </div>
            <div class="text-xs text-subtext-light dark:text-subtext-dark mt-1">
              {{ egreso.tipo_gasto }} • {{ egreso.categoria }}
            </div>
          </td>
          
          <!-- Fecha -->
          <td class="px-4 py-4">
            <div class="text-text-light dark:text-text-dark">
              {{ formatFecha(egreso.fecha) }}
            </div>
          </td>
          
          <!-- Vencimiento -->
          <td class="px-4 py-4">
            <div 
              class="text-text-light dark:text-text-dark"
              :class="getClaseVencimiento(egreso.fecha_vencimiento, egreso.estado)"
            >
              {{ formatFecha(egreso.fecha_vencimiento) }}
            </div>
          </td>
          
          <!-- Total -->
          <td class="px-4 py-4">
            <div class="font-medium text-text-light dark:text-text-dark">
              {{ getSimboloMoneda(egreso.moneda) }} {{ egreso.total.toFixed(2) }}
            </div>
            <div class="text-xs text-subtext-light dark:text-subtext-dark">
              {{ egreso.moneda }}
            </div>
          </td>
          
          <!-- Estado -->
          <td class="px-4 py-4">
            <span 
              :class="[
                'px-3 py-1 text-xs font-medium rounded-full inline-flex items-center',
                getEstadoClass(egreso.estado)
              ]"
            >
              <span 
                class="w-2 h-2 rounded-full mr-2"
                :class="getEstadoDotClass(egreso.estado)"
              ></span>
              {{ getEstadoTexto(egreso.estado) }}
            </span>
          </td>
          
          <!-- Saldo -->
          <td class="px-4 py-4">
            <div class="font-medium text-text-light dark:text-text-dark">
              {{ getSimboloMoneda(egreso.moneda) }} {{ egreso.saldo.toFixed(2) }}
            </div>
            <div 
              v-if="egreso.estado !== 'pagado'"
              class="text-xs text-subtext-light dark:text-subtext-dark"
            >
              Pendiente
            </div>
          </td>
          
          <!-- Acciones -->
          <td class="px-4 py-4">
            <div class="flex items-center justify-center space-x-2">
              <!-- Ver Detalle -->
              <button 
                @click="$emit('ver-detalle', egreso.id)"
                class="p-1.5 text-subtext-light dark:text-subtext-dark hover:text-blue-600 dark:hover:text-blue-400 hover:bg-blue-50 dark:hover:bg-blue-900 rounded transition-colors"
                title="Ver detalle"
              >
                <span class="material-icons text-base">visibility</span>
              </button>
              
              <!-- Editar -->
              <button 
                @click="$emit('editar', egreso.id)"
                class="p-1.5 text-subtext-light dark:text-subtext-dark hover:text-green-600 dark:hover:text-green-400 hover:bg-green-50 dark:hover:bg-green-900 rounded transition-colors"
                title="Editar"
              >
                <span class="material-icons text-base">edit</span>
              </button>
              
              <!-- Pagar -->
              <button 
                v-if="egreso.estado !== 'pagado' && egreso.estado !== 'rechazado'"
                @click="$emit('pagar', egreso.id)"
                class="p-1.5 text-subtext-light dark:text-subtext-dark hover:text-purple-600 dark:hover:text-purple-400 hover:bg-purple-50 dark:hover:bg-purple-900 rounded transition-colors"
                title="Registrar pago"
              >
                <span class="material-icons text-base">payment</span>
              </button>
              
              <!-- Eliminar -->
              <button 
                v-if="egreso.estado === 'pendiente'"
                @click="$emit('eliminar', egreso.id)"
                class="p-1.5 text-subtext-light dark:text-subtext-dark hover:text-red-600 dark:hover:text-red-400 hover:bg-red-50 dark:hover:bg-red-900 rounded transition-colors"
                title="Eliminar"
              >
                <span class="material-icons text-base">delete</span>
              </button>
              
              <!-- Más opciones -->
              <div class="relative">
                <button 
                  @click="toggleMenu(egreso.id)"
                  class="p-1.5 text-subtext-light dark:text-subtext-dark hover:text-gray-600 dark:hover:text-gray-400 hover:bg-gray-50 dark:hover:bg-gray-700 rounded transition-colors"
                  title="Más opciones"
                >
                  <span class="material-icons text-base">more_vert</span>
                </button>
                
                <!-- Menú desplegable -->
                <div 
                  v-if="menuAbierto === egreso.id"
                  class="absolute right-0 mt-1 w-48 bg-white dark:bg-gray-800 rounded-md shadow-lg border border-gray-200 dark:border-gray-700 z-10"
                >
                  <div class="py-1">
                    <button 
                      @click="duplicarEgreso(egreso.id)"
                      class="flex items-center w-full px-4 py-2 text-sm text-text-light dark:text-text-dark hover:bg-gray-100 dark:hover:bg-gray-700"
                    >
                      <span class="material-icons text-base mr-2">content_copy</span>
                      Duplicar
                    </button>
                    <button 
                      @click="descargarComprobante(egreso.id)"
                      class="flex items-center w-full px-4 py-2 text-sm text-text-light dark:text-text-dark hover:bg-gray-100 dark:hover:bg-gray-700"
                    >
                      <span class="material-icons text-base mr-2">download</span>
                      Descargar PDF
                    </button>
                    <button 
                      v-if="egreso.estado === 'aprobado'"
                      @click="programarPago(egreso.id)"
                      class="flex items-center w-full px-4 py-2 text-sm text-text-light dark:text-text-dark hover:bg-gray-100 dark:hover:bg-gray-700"
                    >
                      <span class="material-icons text-base mr-2">schedule</span>
                      Programar pago
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </td>
        </tr>
      </tbody>
    </table>
    
    <!-- Estado vacío -->
    <div 
      v-if="egresos.length === 0"
      class="text-center py-12"
    >
      <span class="material-icons text-4xl text-gray-400 dark:text-gray-600 mb-4">
        receipt_long
      </span>
      <p class="text-text-light dark:text-text-dark font-medium mb-2">
        No se encontraron egresos
      </p>
      <p class="text-subtext-light dark:text-subtext-dark text-sm">
        Los egresos que registres aparecerán aquí
      </p>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Egreso {
  id: number
  documento: string
  serie: string
  numero: string
  tipo_documento: string
  proveedor: string
  fecha: string
  fecha_vencimiento: string
  total: number
  moneda: string
  estado: string
  saldo: number
  tipo_gasto: string
  categoria: string
}

interface Props {
  egresos: Egreso[]
}

defineProps<Props>()

const emit = defineEmits<{
  'ver-detalle': [id: number]
  'editar': [id: number]
  'pagar': [id: number]
  'eliminar': [id: number]
}>()

// Estado del menú desplegable
const menuAbierto = ref<number | null>(null)

// Método para cerrar menú al hacer clic fuera
const cerrarMenuAlHacerClicFuera = () => {
  menuAbierto.value = null
}

// Agregar event listener global cuando el menú está abierto
watch(menuAbierto, (nuevoValor) => {
  if (nuevoValor) {
    // Usar setTimeout para asegurar que el event listener se agregue después del click que abrió el menú
    nextTick(() => {
      document.addEventListener('click', cerrarMenuAlHacerClicFuera, { once: true })
    })
  }
})

// Métodos
const formatFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric'
  })
}

const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const getEstadoClass = (estado: string) => {
  switch (estado) {
    case 'pagado':
      return 'text-green-800 bg-green-100 dark:bg-green-900 dark:text-green-300'
    case 'pendiente':
      return 'text-yellow-800 bg-yellow-100 dark:bg-yellow-900 dark:text-yellow-300'
    case 'aprobado':
      return 'text-blue-800 bg-blue-100 dark:bg-blue-900 dark:text-blue-300'
    case 'rechazado':
      return 'text-red-800 bg-red-100 dark:bg-red-900 dark:text-red-300'
    case 'vencido':
      return 'text-red-800 bg-red-100 dark:bg-red-900 dark:text-red-300'
    default:
      return 'text-gray-800 bg-gray-100 dark:bg-gray-900 dark:text-gray-300'
  }
}

const getEstadoDotClass = (estado: string) => {
  switch (estado) {
    case 'pagado': return 'bg-green-500'
    case 'pendiente': return 'bg-yellow-500'
    case 'aprobado': return 'bg-blue-500'
    case 'rechazado': return 'bg-red-500'
    case 'vencido': return 'bg-red-500'
    default: return 'bg-gray-500'
  }
}

const getEstadoTexto = (estado: string) => {
  const textos: { [key: string]: string } = {
    'pagado': 'Pagado',
    'pendiente': 'Pendiente',
    'aprobado': 'Aprobado',
    'rechazado': 'Rechazado',
    'vencido': 'Vencido'
  }
  return textos[estado] || estado
}

const getClaseVencimiento = (fechaVencimiento: string, estado: string) => {
  if (estado === 'pagado') return ''
  
  const hoy = new Date()
  const vencimiento = new Date(fechaVencimiento)
  const diasDiferencia = Math.ceil((vencimiento.getTime() - hoy.getTime()) / (1000 * 3600 * 24))
  
  if (diasDiferencia < 0) return 'text-red-600 dark:text-red-400 font-medium'
  if (diasDiferencia <= 3) return 'text-orange-600 dark:text-orange-400 font-medium'
  return ''
}

const toggleMenu = (id: number) => {
  // Prevenir que el evento se propague y cierre inmediatamente el menú
  event?.stopPropagation()
  menuAbierto.value = menuAbierto.value === id ? null : id
}

// Métodos de acciones adicionales
const duplicarEgreso = (id: number) => {
  console.log('Duplicar egreso:', id)
  menuAbierto.value = null
}

const descargarComprobante = (id: number) => {
  console.log('Descargar comprobante:', id)
  menuAbierto.value = null
}

const programarPago = (id: number) => {
  console.log('Programar pago:', id)
  menuAbierto.value = null
}
</script>

<style scoped>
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

.material-icons.text-base {
  font-size: 20px;
}
</style>