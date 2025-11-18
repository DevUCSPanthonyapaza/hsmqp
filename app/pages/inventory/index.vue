<template>
  <div class="inventory-module">
    <div class="module-header">
      <h1 class="module-title">Módulo de Inventarios</h1>
      <p class="module-description">
        Gestión y control del inventario de bienes de la hermandad
      </p>
    </div>

    <!-- Mini Dashboard -->
    <MiniDashboard 
      :stats="stats"
      :low-stock-goods="lowStockGoods"
    />

    <!-- Botones de Acción -->
    <div class="action-buttons">
      <div class="buttons-group">
        <button @click="openEntryModal" class="btn btn-success">
          <span class="btn-icon">📥</span>
          Nueva Entrada
        </button>
        
        <button @click="openExitModal" class="btn btn-danger">
          <span class="btn-icon">📤</span>
          Nueva Salida
        </button>

        <!-- Nuevo botón para ver inventarios -->
        <button @click="viewInventories" class="btn btn-info">
          <span class="btn-icon">📋</span>
          Ver Inventarios
        </button>
      </div>

      <div class="export-section">
        <div class="export-select">
          <label class="export-label">Exportar Reporte:</label>
          <select v-model="selectedExportFormat" class="export-dropdown">
            <option value="excel">Excel (.xlsx)</option>
            <option value="pdf">PDF (.pdf)</option>
          </select>
          <button @click="exportReport" class="btn btn-export">
            <span class="btn-icon">📊</span>
            Exportar
          </button>
        </div>
      </div>
    </div>

    <!-- Kardex Principal -->
    <div class="inventory-kardex">
      <div class="kardex-header">
        <h3>Kardex de Inventario</h3>
        <div class="kardex-filters">
          <input 
            v-model="searchQuery" 
            type="text" 
            placeholder="Buscar bienes..." 
            class="search-input"
          >
          <select v-model="filterCategory" class="filter-select">
            <option value="">Todas las categorías</option>
            <option 
              v-for="category in categories" 
              :key="category.id"
              :value="category.id"
            >
              {{ category.name }}
            </option>
          </select>
          <select v-model="filterMovementType" class="filter-select">
            <option value="">Todos los movimientos</option>
            <option value="IN">Entradas</option>
            <option value="OUT">Salidas</option>
            <option value="TRANSFER">Traslados</option>
          </select>
        </div>
      </div>

      <div class="kardex-content">
        <div class="table-container">
          <table class="kardex-table">
            <thead>
              <tr>
                <th>Fecha</th>
                <th>Tipo</th>
                <th>Código</th>
                <th>Nombre</th>
                <th>Categoría</th>
                <th>Cantidad</th>
                <th>Stock</th>
                <th>Detalles</th>
                <th>Responsable</th>
              </tr>
            </thead>
            <tbody>
              <tr 
                v-for="movement in filteredMovements" 
                :key="movement.id"
                :class="{'low-stock': movement.inventario?.stock_actual <= movement.inventario?.stock_minimo}"
              >
                <td>{{ formatDate(movement.fecha_movimiento) }}</td>
                <td>
                  <span class="movement-type-badge" :class="`type-${getMovementTypeClass(movement.tipo_movimiento.afecta_stock)}`">
                    {{ getBackendTypeLabel(movement.tipo_movimiento.afecta_stock) }}
                  </span>
                </td>
                <td>{{ movement.inventario?.codigo }}</td>
                <td>{{ movement.inventario?.nombre }}</td>
                <td>{{ movement.categoria }}</td>
                <td>
                  <span :class="movement.tipo_movimiento === 'ENTRADA' ? 'quantity-positive' : 'quantity-negative'">
                    {{ movement.tipo_movimiento === 'ENTRADA' ? '+' : '-' }}{{ movement.cantidad }} 
                    {{ movement.inventario?.unidad_medida?.abreviatura || 'un' }}
                  </span>
                </td>
                <td>
                  <span :class="movement.inventario?.stock_actual <= movement.inventario?.stock_minimo ? 'stock-low' : 'stock-normal'">
                    {{ movement.stock_nuevo }} {{ movement.inventario?.unidad_medida?.abreviatura || 'un' }}
                  </span>
                </td>
                <td>
                  <div class="movement-details">
                    <div v-if="movement.origen" class="detail-line">
                      <strong>Origen:</strong> {{ movement.origen }}
                    </div>
                    <div v-if="movement.destino" class="detail-line">
                      <strong>Destino:</strong> {{ movement.destino }}
                    </div>
                    <div v-if="movement.ubicacion_origen && movement.ubicacion_destino" class="detail-line">
                      <strong>Traslado:</strong> {{ getUbicacionNombre(movement.ubicacion_origen) }} → {{ getUbicacionNombre(movement.ubicacion_destino) }}
                    </div>
                    <div v-if="movement.motivo" class="detail-line">
                      <strong>Motivo:</strong> {{ movement.motivo }}
                    </div>
                  </div>
                </td>
                <td>{{ movement.usuario_nombre || 'Sistema' }}</td>
              </tr>
            </tbody>
          </table>
        </div>

        <div v-if="filteredMovements.length === 0" class="empty-state">
          <p>No se encontraron movimientos que coincidan con los criterios de búsqueda</p>
        </div>
      </div>
    </div>

    <!-- Modales -->
    <!-- Modal de Entrada - MODIFICADO CON BÚSQUEDA -->
    <div v-if="showEntryModal" class="modal-overlay" @click.self="closeEntryModal">
      <div class="modal-content">
        <div class="modal-header">
          <h3 class="modal-title">📥 Registrar Entrada de Inventario</h3>
          <button @click="closeEntryModal" class="modal-close">✕</button>
        </div>

        <form @submit.prevent="submitEntryForm" class="modal-body">
          <!-- Contenido del modal de entrada MODIFICADO -->
          <div class="form-group">
            <label class="form-label">Seleccionar Bien *</label>
            <div class="searchable-select-container">
              <input
                v-model="entrySearchQuery"
                type="text"
                placeholder="Buscar bien por código o nombre..."
                class="searchable-select-input"
                @input="filterEntryGoods"
                @focus="showEntryDropdown = true"
                @blur="handleEntryBlur"
              />
              <div v-if="showEntryDropdown && filteredEntryGoods.length > 0" class="searchable-dropdown">
                <div
                  v-for="good in filteredEntryGoods"
                  :key="good.id"
                  class="dropdown-item"
                  @mousedown="selectEntryGood(good)"
                >
                  <div class="good-option">
                    <strong>{{ good.name }}</strong> ({{ good.code }})
                  </div>
                  <div class="good-details">
                    Stock: {{ good.quantity }} {{ good.unit }} | {{ good.category }} | {{ good.location }}
                  </div>
                </div>
              </div>
            </div>
            
            <div v-if="selectedEntryGood" class="good-details-selected">
              <div class="selected-good-info">
                <strong>Bien seleccionado:</strong> {{ selectedEntryGood.name }} ({{ selectedEntryGood.code }})
                <button type="button" class="clear-selection" @click="clearEntrySelection">✕</button>
              </div>
              <div class="detail-item">
                <strong>Categoría:</strong> {{ selectedEntryGood.category }}
              </div>
              <div class="detail-item">
                <strong>Ubicación actual:</strong> {{ selectedEntryGood.location }}
              </div>
              <div class="detail-item">
                <strong>Stock actual:</strong> {{ selectedEntryGood.quantity }} {{ selectedEntryGood.unit }}
              </div>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">Cantidad a Ingresar *</label>
            <input
              v-model.number="entryForm.quantity"
              type="number"
              min="1"
              required
              class="form-input"
              placeholder="Ingrese la cantidad"
            />
            <div class="input-help">
              {{ selectedEntryGood?.unit || 'unidades' }}
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">Origen *</label>
            <select v-model="entryForm.origin" required class="form-select">
              <option value="">Seleccionar origen</option>
              <option value="COMPRA">Compra</option>
              <option value="DONACION">Donación</option>
              <option value="DEVOLUCION">Devolución</option>
              <option value="PRODUCCION">Producción propia</option>
              <option value="OTRO">Otro</option>
            </select>
          </div>

          <div class="form-group">
            <label class="form-label">Detalles del Origen *</label>
            <input
              v-model="entryForm.originDetails"
              type="text"
              required
              class="form-input"
              placeholder="Ej: Proveedor XYZ, Donante Juan Pérez..."
            />
          </div>

          <div class="form-group">
            <label class="form-label">Ubicación de Almacenamiento *</label>
            <input
              v-model="entryForm.storageLocation"
              type="text"
              required
              class="form-input"
              placeholder="Ej: Almacén principal, Estante A..."
            />
          </div>

          <div class="form-group">
            <label class="form-label">Observaciones</label>
            <textarea
              v-model="entryForm.observations"
              rows="3"
              class="form-textarea"
              placeholder="Observaciones adicionales sobre la entrada..."
            />
          </div>

          <div class="form-actions">
            <button
              type="button"
              @click="closeEntryModal"
              class="btn btn-secondary"
              :disabled="loading"
            >
              Cancelar
            </button>
            <button
              type="submit"
              class="btn btn-primary"
              :disabled="loading || !isEntryFormValid"
            >
              <span v-if="loading" class="loading-spinner"></span>
              {{ loading ? 'Registrando...' : 'Registrar Entrada' }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Modal de Salida - MODIFICADO CON BÚSQUEDA -->
    <div v-if="showExitModal" class="modal-overlay" @click.self="closeExitModal">
      <div class="modal-content">
        <div class="modal-header">
          <h3 class="modal-title">📤 Registrar Salida de Inventario</h3>
          <button @click="closeExitModal" class="modal-close">✕</button>
        </div>

        <form @submit.prevent="submitExitForm" class="modal-body">
          <!-- Contenido del modal de salida MODIFICADO -->
          <div class="form-group">
            <label class="form-label">Seleccionar Bien *</label>
            <div class="searchable-select-container">
              <input
                v-model="exitSearchQuery"
                type="text"
                placeholder="Buscar bien por código o nombre..."
                class="searchable-select-input"
                @input="filterExitGoods"
                @focus="showExitDropdown = true"
                @blur="handleExitBlur"
              />
              <div v-if="showExitDropdown && filteredExitGoods.length > 0" class="searchable-dropdown">
                <div
                  v-for="good in filteredExitGoods"
                  :key="good.id"
                  class="dropdown-item"
                  @mousedown="selectExitGood(good)"
                >
                  <div class="good-option">
                    <strong>{{ good.name }}</strong> ({{ good.code }})
                  </div>
                  <div class="good-details">
                    Stock: {{ good.quantity }} {{ good.unit }} | {{ good.category }} | {{ good.location }}
                  </div>
                  <div v-if="good.quantity === 0" class="stock-warning">
                    ❌ Sin stock disponible
                  </div>
                </div>
              </div>
            </div>
            
            <div v-if="selectedExitGood" class="good-details-selected">
              <div class="selected-good-info">
                <strong>Bien seleccionado:</strong> {{ selectedExitGood.name }} ({{ selectedExitGood.code }})
                <button type="button" class="clear-selection" @click="clearExitSelection">✕</button>
              </div>
              <div class="detail-item">
                <strong>Stock disponible:</strong> {{ selectedExitGood.quantity }} {{ selectedExitGood.unit }}
              </div>
              <div class="detail-item">
                <strong>Categoría:</strong> {{ selectedExitGood.category }}
              </div>
              <div v-if="selectedExitGood.quantity < exitForm.quantity" class="error-message">
                ❌ Stock insuficiente. Máximo disponible: {{ selectedExitGood.quantity }}
              </div>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">Cantidad a Retirar *</label>
            <input
              v-model.number="exitForm.quantity"
              type="number"
              :min="1"
              :max="selectedExitGood?.quantity || 0"
              required
              class="form-input"
              placeholder="Ingrese la cantidad"
            />
            <div class="input-help">
              {{ selectedExitGood?.unit || 'unidades' }}
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">Motivo de Salida *</label>
            <select v-model="exitForm.reason" required class="form-select">
              <option value="">Seleccionar motivo</option>
              <option value="USO_INTERNO">Uso interno</option>
              <option value="DONACION">Donación</option>
              <option value="PRESTAMO">Préstamo</option>
              <option value="MANTENIMIENTO">Mantenimiento</option>
              <option value="DANADO">Dañado/Inutilizable</option>
              <option value="OTRO">Otro</option>
            </select>
          </div>

          <div v-if="exitForm.reason === 'PRESTAMO'" class="form-group">
            <label class="form-label">Fecha Esperada de Devolución</label>
            <input
              v-model="exitForm.returnDate"
              type="date"
              class="form-input"
            />
          </div>

          <div class="form-group">
            <label class="form-label">Observaciones</label>
            <textarea
              v-model="exitForm.observations"
              rows="3"
              class="form-textarea"
              placeholder="Observaciones adicionales sobre la salida..."
            />
          </div>

          <div class="form-actions">
            <button
              type="button"
              @click="closeExitModal"
              class="btn btn-secondary"
              :disabled="loading"
            >
              Cancelar
            </button>
            <button
              type="submit"
              class="btn btn-primary"
              :disabled="loading || !isExitFormValid"
            >
              <span v-if="loading" class="loading-spinner"></span>
              {{ loading ? 'Registrando...' : 'Registrar Salida' }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Modal de Traslado (sin cambios) -->
    <div v-if="showTransferModal" class="modal-overlay" @click.self="closeTransferModal">
      <div class="modal-content">
        <div class="modal-header">
          <h3 class="modal-title">🔄 Registrar Traslado de Inventario</h3>
          <button @click="closeTransferModal" class="modal-close">✕</button>
        </div>

        <form @submit.prevent="submitTransferForm" class="modal-body">
          <!-- Contenido del modal de traslado -->
          <div class="form-group">
            <label class="form-label">Seleccionar Bien *</label>
            <select 
              v-model="transferForm.goodId" 
              required
              class="form-select"
              @change="onTransferGoodChange"
            >
              <option value="">Seleccione un bien</option>
              <option 
                v-for="good in availableTransferGoods" 
                :key="good.id" 
                :value="good.id"
              >
                {{ good.name }} ({{ good.code }}) - Stock: {{ good.quantity }} {{ good.unit }}
              </option>
            </select>
            <div v-if="selectedTransferGood" class="good-details">
              <div class="detail-item">
                <strong>Categoría:</strong> {{ selectedTransferGood.category }}
              </div>
              <div class="detail-item">
                <strong>Ubicación actual:</strong> {{ selectedTransferGood.location }}
              </div>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">Cantidad a Trasladar *</label>
            <input
              v-model.number="transferForm.quantity"
              type="number"
              :min="1"
              :max="selectedTransferGood?.quantity || 0"
              required
              class="form-input"
              placeholder="Ingrese la cantidad"
            />
            <div class="input-help">
              {{ selectedTransferGood?.unit || 'unidades' }}
            </div>
            <div v-if="selectedTransferGood && transferForm.quantity > selectedTransferGood.quantity" class="error-message">
              ❌ Stock insuficiente. Máximo disponible: {{ selectedTransferGood.quantity }}
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">Ubicación de Origen *</label>
            <input
              v-model="transferForm.fromLocation"
              type="text"
              required
              class="form-input"
              placeholder="Ubicación actual del bien..."
            />
          </div>

          <div class="form-group">
            <label class="form-label">Ubicación de Destino *</label>
            <input
              v-model="transferForm.toLocation"
              type="text"
              required
              class="form-input"
              placeholder="Nueva ubicación del bien..."
            />
          </div>

          <div class="form-group">
            <label class="form-label">Responsable del Traslado *</label>
            <input
              v-model="transferForm.responsible"
              type="text"
              required
              class="form-input"
              placeholder="Nombre de la persona responsable..."
            />
          </div>

          <div class="form-group">
            <label class="form-label">Observaciones</label>
            <textarea
              v-model="transferForm.observations"
              rows="3"
              class="form-textarea"
              placeholder="Observaciones adicionales sobre el traslado..."
            />
          </div>

          <div class="form-actions">
            <button
              type="button"
              @click="closeTransferModal"
              class="btn btn-secondary"
              :disabled="loading"
            >
              Cancelar
            </button>
            <button
              type="submit"
              class="btn btn-primary"
              :disabled="loading || !isTransferFormValid"
            >
              <span v-if="loading" class="loading-spinner"></span>
              {{ loading ? 'Registrando...' : 'Registrar Traslado' }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Resto de modales sin cambios -->
    <!-- ... (otros modales se mantienen igual) -->
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useInventory } from '@/composables/useInventory'
import MiniDashboard from '@/components/inventory/MiniDashboard.vue'
import { navigateTo } from '#app'

// Types (sin cambios)
interface InventoryGood {
  id: string
  code: string
  name: string
  description: string
  category: string
  unit: string
  quantity: number
  minStock: number
  location: string
  status: string
}

const { user: usuario, hasRole } = useAuth()

// Estado reactivo (AGREGAR NUEVAS PROPIEDADES)
const loading = ref(false)
const searchQuery = ref('')
const filterCategory = ref('')
const filterMovementType = ref('')
const selectedExportFormat = ref<'excel' | 'pdf'>('excel')

// NUEVAS PROPIEDADES PARA BÚSQUEDA
const entrySearchQuery = ref('')
const exitSearchQuery = ref('')
const showEntryDropdown = ref(false)
const showExitDropdown = ref(false)

// Modales (sin cambios)
const showEntryModal = ref(false)
const showExitModal = ref(false)
const showTransferModal = ref(false)
const showGoodModal = ref(false)
const showMovementsModal = ref(false)

// Formularios (sin cambios)
const entryForm = ref({
  goodId: '',
  quantity: 0,
  origin: '',
  originDetails: '',
  storageLocation: '',
  observations: ''
})

const exitForm = ref({
  goodId: '',
  quantity: 0,
  reason: '',
  responsible: '',
  destination: '',
  returnDate: '',
  observations: ''
})

const transferForm = ref({
  goodId: '',
  quantity: 0,
  fromLocation: '',
  toLocation: '',
  responsible: '',
  observations: ''
})

const goodForm = ref({
  code: '',
  name: '',
  description: '',
  category: '',
  unit: 'unidad',
  location: '',
  minStock: 0
})

const inventory = useInventory()

// Datos seleccionados (sin cambios)
const selectedEntryGood = ref<InventoryGood | null>(null)
const selectedExitGood = ref<InventoryGood | null>(null)
const selectedTransferGood = ref<InventoryGood | null>(null)
const selectedGoodForMovements = ref<InventoryGood | null>(null)
const modalMode = ref<'create' | 'edit'>('create')
const editingGood = ref<InventoryGood | null>(null)

// Inicializar datos
onMounted(async () => {
  await inventory.initialize()
})

// Computed properties (sin cambios)
const movements = computed(() => inventory.movements)
const stats = computed(() => {
  const inventoryStats = inventory.stats.value
  return {
    totalGoods: inventoryStats?.totalGoods || 0,
    lowStock: inventoryStats?.lowStock || 0,
    pendingMovements: inventoryStats?.pendingMovements || 0,
    totalMovements: inventoryStats?.totalMovements || 0
  }
})

const lowStockGoods = computed(() => {
  const lowStock = inventory.lowStockGoods.value
  return Array.isArray(lowStock) ? lowStock : []
})

const filteredMovements = computed(() => {
  try {
    let filtered = Array.isArray(inventory.movements.value) ? inventory.movements.value : []
    
    if (searchQuery.value) {
      const query = searchQuery.value.toLowerCase()
      filtered = filtered.filter((movement: any) => 
        movement.inventario?.codigo?.toLowerCase().includes(query) ||
        movement.inventario?.nombre?.toLowerCase().includes(query) ||
        movement.inventario?.categoria?.nombre?.toLowerCase().includes(query)
      )
    }

    if (filterCategory.value) {
      filtered = filtered.filter((movement: any) => 
        movement.inventario?.categoria_id === filterCategory.value
      )
    }

    if (filterMovementType.value) {
      let backendType = ''
      if (filterMovementType.value === 'IN') backendType = 'ENTRADA'
      else if (filterMovementType.value === 'OUT') backendType = 'SALIDA' 
      else if (filterMovementType.value === 'TRANSFER') backendType = 'TRASLADO'
      
      filtered = filtered.filter((movement: any) => movement.tipo_movimiento === backendType)
    }

    if (!Array.isArray(filtered)) {
      console.error('filtered no es un array antes de ordenar:', filtered)
      return []
    }

    const sorted = filtered.sort((a: any, b: any) => {
      const dateA = new Date(a.fecha_movimiento).getTime()
      const dateB = new Date(b.fecha_movimiento).getTime()
      return dateB - dateA
    })
    console.log('Movimientos filtrados y ordenados:', sorted)
    return sorted

  } catch (error) {
    console.error('Error en filteredMovements:', error)
    return []
  }
})

// NUEVAS COMPUTED PROPERTIES PARA BÚSQUEDA
const filteredEntryGoods = computed(() => {
  const goods = availableGoods.value
  if (!entrySearchQuery.value) {
    return goods.slice(0, 10) // Limitar a 10 resultados por defecto
  }
  
  const query = entrySearchQuery.value.toLowerCase()
  return goods
    .filter(good => 
      good.code.toLowerCase().includes(query) ||
      good.name.toLowerCase().includes(query) ||
      good.category.toLowerCase().includes(query)
    )
    .slice(0, 10) // Limitar a 10 resultados
})

const filteredExitGoods = computed(() => {
  const goods = availableExitGoods.value
  if (!exitSearchQuery.value) {
    return goods.slice(0, 10) // Limitar a 10 resultados por defecto
  }
  
  const query = exitSearchQuery.value.toLowerCase()
  return goods
    .filter(good => 
      good.code.toLowerCase().includes(query) ||
      good.name.toLowerCase().includes(query) ||
      good.category.toLowerCase().includes(query)
    )
    .slice(0, 10) // Limitar a 10 resultados
})

// Computed properties existentes (sin cambios)
const availableGoods = computed(() => {
  return inventory.goods.value
    .filter((good: any) => good.estado === 'ACTIVO')
    .map(mapBackendGoodToFrontend)
})

const availableExitGoods = computed(() => {
  return inventory.goods.value
    .filter((good: any) => good.estado === 'ACTIVO' && good.stock_actual > 0)
    .map(mapBackendGoodToFrontend)
})

const availableTransferGoods = computed(() => {
  return inventory.goods.value
    .filter((good: any) => good.estado === 'ACTIVO' && good.stock_actual > 0)
    .map(mapBackendGoodToFrontend)
})

const categories = computed(() => {
  return inventory.categories.value.map((cat: any) => ({
    id: cat.id,
    name: cat.nombre
  }))
})

// NUEVOS MÉTODOS PARA BÚSQUEDA
const filterEntryGoods = () => {
  showEntryDropdown.value = true
}

const filterExitGoods = () => {
  showExitDropdown.value = true
}

const selectEntryGood = (good: InventoryGood) => {
  selectedEntryGood.value = good
  entryForm.value.goodId = good.id
  entrySearchQuery.value = `${good.name} (${good.code})`
  showEntryDropdown.value = false
  
  if (!entryForm.value.storageLocation) {
    entryForm.value.storageLocation = good.location
  }
}

const selectExitGood = (good: InventoryGood) => {
  selectedExitGood.value = good
  exitForm.value.goodId = good.id
  exitSearchQuery.value = `${good.name} (${good.code})`
  showExitDropdown.value = false
  
  if (exitForm.value.quantity > good.quantity) {
    exitForm.value.quantity = good.quantity
  }
}

const clearEntrySelection = () => {
  selectedEntryGood.value = null
  entryForm.value.goodId = ''
  entrySearchQuery.value = ''
  entryForm.value.quantity = 0
  entryForm.value.storageLocation = ''
}

const clearExitSelection = () => {
  selectedExitGood.value = null
  exitForm.value.goodId = ''
  exitSearchQuery.value = ''
  exitForm.value.quantity = 0
}

// Métodos existentes (sin cambios)
const viewInventories = () => {
  navigateTo('/inventory/goods')
}

const handleEntryBlur = () => {
  setTimeout(() => {
    showEntryDropdown.value = false
  }, 200)
}
const handleExitBlur = () => {
  setTimeout(() => {
    showExitDropdown.value = false
  }, 200)
}

const mapBackendGoodToFrontend = (backendGood: any): InventoryGood => {
  return {
    id: backendGood.id,
    code: backendGood.codigo,
    name: backendGood.nombre,
    description: backendGood.descripcion || '',
    category: backendGood.categoria?.nombre || '',
    unit: backendGood.unidad_medida?.abreviatura || 'unidad',
    quantity: backendGood.stock_actual || 0,
    minStock: backendGood.stock_minimo || 0,
    location: backendGood.ubicacion?.nombre || '',
    status: backendGood.estado || 'ACTIVO'
  }
}

// Métodos para abrir modales (sin cambios)
const openEntryModal = () => {
  showEntryModal.value = true
  entrySearchQuery.value = ''
  showEntryDropdown.value = false
  selectedEntryGood.value = null
  entryForm.value.goodId = ''
}

const openExitModal = () => {
  showExitModal.value = true
  exitSearchQuery.value = ''
  showExitDropdown.value = false
  selectedExitGood.value = null
  exitForm.value.goodId = ''
}

const openTransferModal = () => {
  showTransferModal.value = true
}

const openCreateGoodModal = () => {
  modalMode.value = 'create'
  goodForm.value.code = `BIEN-${Date.now().toString().slice(-6)}`
  showGoodModal.value = true
}

// Métodos para cerrar modales (sin cambios)
const closeEntryModal = () => {
  if (!loading.value) {
    resetEntryForm()
    showEntryModal.value = false
  }
}

const closeExitModal = () => {
  if (!loading.value) {
    resetExitForm()
    showExitModal.value = false
  }
}

const closeTransferModal = () => {
  if (!loading.value) {
    resetTransferForm()
    showTransferModal.value = false
  }
}

const closeGoodModal = () => {
  if (!loading.value) {
    resetGoodForm()
    showGoodModal.value = false
  }
}

const closeMovementsModal = () => {
  selectedGoodForMovements.value = null
  showMovementsModal.value = false
}

// Métodos para resetear formularios (ACTUALIZADOS)
const resetEntryForm = () => {
  entryForm.value = {
    goodId: '',
    quantity: 0,
    origin: '',
    originDetails: '',
    storageLocation: '',
    observations: ''
  }
  selectedEntryGood.value = null
  entrySearchQuery.value = ''
  showEntryDropdown.value = false
}

const resetExitForm = () => {
  exitForm.value = {
    goodId: '',
    quantity: 0,
    reason: '',
    responsible: '',
    destination: '',
    returnDate: '',
    observations: ''
  }
  selectedExitGood.value = null
  exitSearchQuery.value = ''
  showExitDropdown.value = false
}

const resetTransferForm = () => {
  transferForm.value = {
    goodId: '',
    quantity: 0,
    fromLocation: '',
    toLocation: '',
    responsible: '',
    observations: ''
  }
  selectedTransferGood.value = null
}

const resetGoodForm = () => {
  goodForm.value = {
    code: '',
    name: '',
    description: '',
    category: '',
    unit: 'unidad',
    location: '',
    minStock: 0
  }
  editingGood.value = null
}

// Métodos existentes para cambios de selección (sin cambios)
const onEntryGoodChange = () => {
  const good = inventory.goods.value.find((g: any) => g.id === entryForm.value.goodId)
  selectedEntryGood.value = good ? mapBackendGoodToFrontend(good) : null
  
  if (selectedEntryGood.value && !entryForm.value.storageLocation) {
    entryForm.value.storageLocation = selectedEntryGood.value.location
  }
}

const onExitGoodChange = () => {
  selectedExitGood.value = availableExitGoods.value.find(g => g.id === exitForm.value.goodId) || null
  if (selectedExitGood.value && exitForm.value.quantity > selectedExitGood.value.quantity) {
    exitForm.value.quantity = selectedExitGood.value.quantity
  }
}

const onTransferGoodChange = () => {
  selectedTransferGood.value = availableTransferGoods.value.find(g => g.id === transferForm.value.goodId) || null
  if (selectedTransferGood.value && !transferForm.value.fromLocation) {
    transferForm.value.fromLocation = selectedTransferGood.value.location
  }
  if (selectedTransferGood.value && transferForm.value.quantity > selectedTransferGood.value.quantity) {
    transferForm.value.quantity = selectedTransferGood.value.quantity
  }
}

// Resto de métodos existentes (sin cambios)
const submitEntryForm = async () => {
  if (!isEntryFormValid.value) return
  
  loading.value = true
  try {
    await inventory.createMovement({
      inventario_id: entryForm.value.goodId,
      tipo_movimiento: 'ENTRADA',
      cantidad: entryForm.value.quantity,
      origen: `${entryForm.value.origin} - ${entryForm.value.originDetails}`,
      ubicacion_destino: entryForm.value.storageLocation,
      observaciones: entryForm.value.observations,
      responsable: usuario.value?.id
    })
    
    resetEntryForm()
    showEntryModal.value = false
  } catch (error) {
    console.error('Error al registrar entrada:', error)
  } finally {
    loading.value = false
  }
}

const submitExitForm = async () => {
  console.log('Submitting exit form with data:', exitForm.value)
  if (!isExitFormValid.value) return
  console.log('Exit form is valid, proceeding to submit.')
  loading.value = true
  try {
    await inventory.createMovement({
      inventario_id: exitForm.value.goodId,
      tipo_movimiento: 'SALIDA',
      cantidad: exitForm.value.quantity,
      motivo: exitForm.value.reason,
      destino: `${exitForm.value.responsible} - ${exitForm.value.destination}` || null,
      observaciones: exitForm.value.observations + 
        (exitForm.value.returnDate ? ` | Devolución esperada: ${exitForm.value.returnDate}` : ''),
      responsable: usuario.value?.id
    })
    console.log('Salida registrada con éxito.')
    resetExitForm()
    showExitModal.value = false
  } catch (error) {
    console.error('Error al registrar salida:', error)
  } finally {
    loading.value = false
  }
}

const submitTransferForm = async () => {
  if (!isTransferFormValid.value) return
  
  loading.value = true
  try {
    await inventory.createMovement({
      inventario_id: transferForm.value.goodId,
      tipo_movimiento: 'TRASLADO',
      cantidad: transferForm.value.quantity,
      ubicacion_origen: transferForm.value.fromLocation,
      ubicacion_destino: transferForm.value.toLocation,
      observaciones: transferForm.value.observations,
      responsable: transferForm.value.responsible
    })
    
    resetTransferForm()
    showTransferModal.value = false
  } catch (error) {
    console.error('Error al registrar traslado:', error)
  } finally {
    loading.value = false
  }
}

// Validaciones (sin cambios)
const isEntryFormValid = computed(() => {
  return entryForm.value.goodId && 
         entryForm.value.quantity > 0 &&
         entryForm.value.origin &&
         entryForm.value.originDetails &&
         entryForm.value.storageLocation
})

const isExitFormValid = computed(() => {
  if (!exitForm.value.goodId || 
      !exitForm.value.quantity || 
      exitForm.value.quantity <= 0 ||
      !exitForm.value.reason) {
    return false
  }

  if (selectedExitGood.value && exitForm.value.quantity > selectedExitGood.value.quantity) {
    return false
  }

  return true
})

const isTransferFormValid = computed(() => {
  if (!transferForm.value.goodId || 
      !transferForm.value.quantity || 
      transferForm.value.quantity <= 0 ||
      !transferForm.value.fromLocation ||
      !transferForm.value.toLocation ||
      !transferForm.value.responsible) {
    return false
  }

  if (selectedTransferGood.value && transferForm.value.quantity > selectedTransferGood.value.quantity) {
    return false
  }

  return true
})

const isGoodFormValid = computed(() => {
  return goodForm.value.code && 
         goodForm.value.name && 
         goodForm.value.category && 
         goodForm.value.unit && 
         goodForm.value.location && 
         goodForm.value.minStock >= 0
})

// Métodos de utilidad existentes (sin cambios)
const getMovementTypeClass = (type: any) => {
  const typeString = String(type || '').toUpperCase()
  const mapping: Record<string, string> = {
    'ENTRADA': 'in',
    'SALIDA': 'out', 
    'TRASLADO': 'transfer'
  }

  return mapping[typeString] || 'default'
}

const getBackendTypeLabel = (type: any) => {
  const typeString = String(type || '').toUpperCase()
  const labels: Record<string, string> = {
    'ENTRADA': 'Entrada',
    'SALIDA': 'Salida',
    'TRASLADO': 'Traslado'
  }
  return labels[typeString] || typeString
}

const getUbicacionNombre = (id: string) => {
  const ubicacion = inventory.ubicaciones.value.find((u: any) => u.id === id)
  return ubicacion?.nombre || id
}

const formatDate = (date: string | Date) => {
  return new Date(date).toLocaleDateString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric'
  })
}

// Meta tags para SEO
useSeoMeta({
  title: 'Inventarios - Sistema Administrativo',
  description: 'Módulo de gestión de inventarios para la hermandad'
})
</script>

<style scoped>
/* ESTILOS NUEVOS PARA BÚSQUEDA EN SELECTS */

.searchable-select-container {
  position: relative;
  width: 100%;
}

.searchable-select-input {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  font-size: 14px;
  transition: all 0.2s ease;
  box-sizing: border-box;
  background-color: white;
}

.searchable-select-input:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.searchable-dropdown {
  position: absolute;
  top: 100%;
  left: 0;
  right: 0;
  background: white;
  border: 1px solid #e5e7eb;
  border-radius: 6px;
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
  max-height: 200px;
  overflow-y: auto;
  z-index: 1000;
  margin-top: 2px;
}

.dropdown-item {
  padding: 10px 12px;
  cursor: pointer;
  border-bottom: 1px solid #f3f4f6;
  transition: background-color 0.15s ease;
}

.dropdown-item:hover {
  background-color: #f8fafc;
}

.dropdown-item:last-child {
  border-bottom: none;
}

.good-option {
  font-weight: 500;
  color: #1f2937;
  margin-bottom: 2px;
}

.good-details {
  font-size: 12px;
  color: #6b7280;
  line-height: 1.3;
}

.stock-warning {
  font-size: 11px;
  color: #dc2626;
  font-weight: 500;
  margin-top: 2px;
}

.good-details-selected {
  background-color: #f0fdf4;
  border: 1px solid #bbf7d0;
  border-radius: 6px;
  padding: 12px;
  margin-top: 8px;
}

.selected-good-info {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
  font-weight: 500;
  color: #065f46;
}

.clear-selection {
  background: none;
  border: none;
  cursor: pointer;
  color: #6b7280;
  font-size: 14px;
  padding: 2px 6px;
  border-radius: 4px;
}

.clear-selection:hover {
  background-color: rgba(0, 0, 0, 0.1);
}

.detail-item {
  font-size: 12px;
  color: #065f46;
  margin-bottom: 4px;
}

.detail-item:last-child {
  margin-bottom: 0;
}

/* Estilos existentes se mantienen igual */
.movement-type-badge {
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.type-in {
  background-color: #dcfce7;
  color: #166534;
}

.type-out {
  background-color: #fecaca;
  color: #991b1b;
}

.type-transfer {
  background-color: #dbeafe;
  color: #1e40af;
}

.quantity-positive {
  color: #059669;
  font-weight: 600;
}

.quantity-negative {
  color: #dc2626;
  font-weight: 600;
}

.movement-details {
  font-size: 12px;
  line-height: 1.4;
}

.detail-line {
  margin-bottom: 2px;
}

.detail-line:last-child {
  margin-bottom: 0;
}

.btn-info {
  background: linear-gradient(135deg, #06b6d4 0%, #0891b2 100%);
  color: white;
}

.inventory-module {
  min-height: 100vh;
  background: linear-gradient(to bottom right, rgb(250, 245, 255), rgb(243, 232, 255), rgb(224, 231, 255));
  padding: 24px 16px;
}

.module-header {
  margin-bottom: 32px;
}

.module-title {
  font-size: 30px;
  font-weight: 700;
  color: #111827;
  margin-bottom: 8px;
}

.module-description {
  font-size: 18px;
  color: #6b7280;
}

/* ... (el resto de los estilos existentes se mantienen igual) */

.action-buttons {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 16px;
  margin-bottom: 24px;
  padding: 16px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.buttons-group {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 10px 16px;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
  text-decoration: none;
}

.btn:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.btn-success {
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
  color: white;
}

.btn-danger {
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
  color: white;
}

.btn-warning {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
  color: white;
}

.btn-primary {
  background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
  color: white;
}

.btn-export {
  background: linear-gradient(135deg, #8b5cf6 0%, #7c3aed 100%);
  color: white;
}

.btn-icon {
  font-size: 16px;
}

.export-section {
  display: flex;
  align-items: center;
}

.export-select {
  display: flex;
  align-items: center;
  gap: 8px;
}

.export-label {
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  white-space: nowrap;
}

.export-dropdown {
  padding: 8px 12px;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  font-size: 14px;
  background: white;
  cursor: pointer;
}

.export-dropdown:focus {
  outline: none;
  border-color: #8b5cf6;
  box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.1);
}

/* Inventory Kardex */
.inventory-kardex {
  background: white;
  border-radius: 8px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.kardex-header {
  padding: 20px;
  border-bottom: 1px solid #e5e7eb;
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 16px;
}

.kardex-header h3 {
  font-size: 18px;
  font-weight: 600;
  color: #111827;
  margin: 0;
}

.kardex-filters {
  display: flex;
  gap: 12px;
  align-items: center;
}

.search-input,
.filter-select {
  padding: 8px 12px;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  font-size: 14px;
}

.search-input {
  width: 250px;
}

.kardex-content {
  padding: 0;
}

.table-container {
  overflow-x: auto;
}

.kardex-table {
  width: 100%;
  border-collapse: collapse;
}

.kardex-table th,
.kardex-table td {
  padding: 12px 16px;
  text-align: left;
  border-bottom: 1px solid #e5e7eb;
}

.kardex-table th {
  background-color: #f9fafb;
  font-weight: 600;
  color: #374151;
  font-size: 14px;
}

.kardex-table tr:hover {
  background-color: #f9fafb;
}

.kardex-table tr.low-stock {
  background-color: #fef2f2;
}

.stock-normal {
  color: #059669;
  font-weight: 600;
}

.stock-low {
  color: #dc2626;
  font-weight: 600;
}

.empty-state {
  padding: 40px;
  text-align: center;
  color: #6b7280;
}

/* Modales */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 16px;
  z-index: 50;
}

.modal-content {
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
  width: 100%;
  max-width: 500px;
  max-height: 90vh;
  overflow: hidden;
}

.modal-content.large {
  max-width: 800px;
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  border-bottom: 1px solid #e5e7eb;
}

.modal-header.entry {
  background: linear-gradient(135deg, #10b981 0%, #059669 100%);
}

.modal-header.exit {
  background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
}

.modal-header.transfer {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
}

.modal-title {
  font-size: 18px;
  font-weight: 600;
  color: white;
  margin: 0;
}

.modal-close {
  padding: 6px;
  border: none;
  background: rgba(255, 255, 255, 0.2);
  cursor: pointer;
  border-radius: 4px;
  color: white;
  font-size: 16px;
}

.modal-close:hover {
  background: rgba(255, 255, 255, 0.3);
}

.modal-body {
  padding: 20px;
  overflow-y: auto;
}

/* Formularios */
.form-group {
  margin-bottom: 16px;
}

.form-label {
  display: block;
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  margin-bottom: 6px;
}

.form-input,
.form-select,
.form-textarea {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid #d1d5db;
  border-radius: 6px;
  font-size: 14px;
  transition: all 0.2s ease;
  box-sizing: border-box;
}

.form-input:focus,
.form-select:focus,
.form-textarea:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.form-textarea {
  resize: vertical;
  min-height: 80px;
}

.input-help {
  font-size: 12px;
  color: #6b7280;
  margin-top: 4px;
}

.error-message {
  color: #dc2626;
  font-size: 12px;
  font-weight: 500;
  margin-top: 4px;
}

.form-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
  margin-bottom: 24px;
}

.form-group.full-width {
  grid-column: 1 / -1;
}

.form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  padding-top: 20px;
  border-top: 1px solid #e5e7eb;
  margin-top: 20px;
}

.loading-spinner {
  display: inline-block;
  width: 16px;
  height: 16px;
  border: 2px solid transparent;
  border-top: 2px solid currentColor;
  border-radius: 50%;
  animation: spin 1s linear infinite;
}

@keyframes spin {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}

/* Responsive adjustments */
@media (max-width: 768px) {
  .action-buttons {
    flex-direction: column;
    align-items: stretch;
  }
  
  .buttons-group {
    justify-content: center;
  }
  
  .export-section {
    justify-content: center;
  }
  
  .export-select {
    flex-direction: column;
    width: 100%;
  }
  
  .export-dropdown {
    width: 100%;
  }
  
  .kardex-header {
    flex-direction: column;
    align-items: stretch;
  }
  
  .kardex-filters {
    flex-direction: column;
  }
  
  .search-input {
    width: 100%;
  }
  
  .form-grid {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 640px) {
  .inventory-module {
    padding: 16px 8px;
  }
  
  .module-title {
    font-size: 24px;
  }
  
  .module-description {
    font-size: 16px;
  }
  
  .buttons-group {
    flex-direction: column;
    width: 100%;
  }
  
  .btn {
    justify-content: center;
    width: 100%;
  }
  
  .modal-content {
    margin: 16px;
  }
  
  .modal-header,
  .modal-body {
    padding: 16px;
  }
  
  .form-actions {
    flex-direction: column;
  }
  
  .btn {
    justify-content: center;
  }
}
</style>