<template>
  <Card class="shadow-sm">
    <template #header>
      <div class="p-4 border-b border-gray-200">
        <h2 class="font-bold text-gray-900">🔍 Filtros de Búsqueda</h2>
      </div>
    </template>
    <template #content>
      <div class="space-y-4">
        <!-- Búsqueda General -->
        <div>
          <label class="text-sm font-medium text-gray-700 mb-2 block">Búsqueda General</label>
          <span class="p-input-icon-left w-full">
            <i class="pi pi-search" />
            <InputText 
              v-model="filters.search" 
              placeholder="Buscar por código, nombre, descripción..." 
              class="w-full"
            />
          </span>
        </div>

        <!-- Grid de Filtros -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          <!-- Tipo de Flujo -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Tipo de Flujo</label>
            <Dropdown 
              v-model="filters.flowType" 
              :options="flowTypes" 
              optionLabel="name" 
              optionValue="value"
              placeholder="Todos los tipos" 
              class="w-full"
              :showClear="true"
            />
          </div>

          <!-- Estado -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Estado</label>
            <Dropdown 
              v-model="filters.status" 
              :options="statusOptions" 
              optionLabel="name" 
              optionValue="value"
              placeholder="Todos los estados" 
              class="w-full"
              :showClear="true"
            />
          </div>

          <!-- Fecha Desde -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Fecha Desde</label>
            <Calendar 
              v-model="filters.dateFrom" 
              dateFormat="dd/mm/yy"
              placeholder="Seleccione fecha"
              :showIcon="true"
              class="w-full"
            />
          </div>

          <!-- Fecha Hasta -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Fecha Hasta</label>
            <Calendar 
              v-model="filters.dateTo" 
              dateFormat="dd/mm/yy"
              placeholder="Seleccione fecha"
              :showIcon="true"
              class="w-full"
            />
          </div>

          <!-- Creado Por -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Creado Por</label>
            <Dropdown 
              v-model="filters.createdBy" 
              :options="users" 
              optionLabel="name" 
              optionValue="id"
              placeholder="Todos los usuarios" 
              class="w-full"
              :showClear="true"
            />
          </div>

          <!-- Prioridad -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Prioridad</label>
            <Dropdown 
              v-model="filters.priority" 
              :options="priorities" 
              optionLabel="name" 
              optionValue="value"
              placeholder="Todas las prioridades" 
              class="w-full"
              :showClear="true"
            />
          </div>
        </div>

        <!-- Filtros Avanzados (Toggle) -->
        <div class="pt-4 border-t border-gray-200">
          <Button 
            :label="showAdvanced ? 'Ocultar Filtros Avanzados' : 'Mostrar Filtros Avanzados'"
            :icon="showAdvanced ? 'pi pi-chevron-up' : 'pi pi-chevron-down'"
            text
            size="small"
            @click="showAdvanced = !showAdvanced"
          />
        </div>

        <!-- Filtros Avanzados Expandibles -->
        <div v-show="showAdvanced" class="grid grid-cols-1 md:grid-cols-2 gap-4 pt-4">
          <!-- Documento Firmado -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Firmado</label>
            <Dropdown 
              v-model="filters.signed" 
              :options="signedOptions" 
              optionLabel="name" 
              optionValue="value"
              placeholder="Todos" 
              class="w-full"
              :showClear="true"
            />
          </div>

          <!-- Con Anexos -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Con Anexos</label>
            <Dropdown 
              v-model="filters.hasAttachments" 
              :options="attachmentOptions" 
              optionLabel="name" 
              optionValue="value"
              placeholder="Todos" 
              class="w-full"
              :showClear="true"
            />
          </div>

          <!-- Código Específico -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Código</label>
            <InputText 
              v-model="filters.code" 
              placeholder="DOC-2024-XXX" 
              class="w-full"
            />
          </div>

          <!-- Tags -->
          <div>
            <label class="text-sm font-medium text-gray-700 mb-2 block">Etiquetas</label>
            <MultiSelect 
              v-model="filters.tags" 
              :options="availableTags" 
              placeholder="Seleccione etiquetas" 
              class="w-full"
            />
          </div>
        </div>
      </div>
    </template>
    <template #footer>
      <div class="p-4 border-t border-gray-200 flex justify-between">
        <Button 
          label="Limpiar Filtros" 
          icon="pi pi-times" 
          outlined
          severity="secondary"
          @click="clearFilters"
        />
        <Button 
          label="Buscar" 
          icon="pi pi-search" 
          severity="info"
          class="bg-purple-600 border-purple-600"
          @click="applyFilters"
        />
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
const emit = defineEmits<{
  search: [filters: any];
  clear: [];
}>();

// State
const showAdvanced = ref(false);

const filters = ref({
  search: '',
  flowType: null,
  status: null,
  dateFrom: null,
  dateTo: null,
  createdBy: null,
  priority: null,
  signed: null,
  hasAttachments: null,
  code: '',
  tags: []
});

// Options
const flowTypes = ref([
  { name: 'Ingreso de Hermanos', value: 'ingreso' },
  { name: 'Compras de Capital', value: 'compras' },
  { name: 'Eventos y Festividades', value: 'eventos' },
  { name: 'Control de Cuotas', value: 'cuotas' },
  { name: 'Solicitudes Internas', value: 'solicitudes' }
]);

const statusOptions = ref([
  { name: 'Pendiente', value: 'pendiente' },
  { name: 'En Proceso', value: 'en-proceso' },
  { name: 'Completado', value: 'completado' },
  { name: 'Rechazado', value: 'rechazado' }
]);

const users = ref([
  { id: 1, name: 'Secretaria María' },
  { id: 2, name: 'Mayordomo Juan' },
  { id: 3, name: 'Tesorero Pedro' }
]);

const priorities = ref([
  { name: 'Alta', value: 'high' },
  { name: 'Media', value: 'medium' },
  { name: 'Baja', value: 'low' }
]);

const signedOptions = ref([
  { name: 'Firmado', value: true },
  { name: 'Sin Firmar', value: false }
]);

const attachmentOptions = ref([
  { name: 'Con Anexos', value: true },
  { name: 'Sin Anexos', value: false }
]);

const availableTags = ref([
  'Urgente',
  'Revisado',
  'Aprobado',
  'Pendiente Documentos',
  'Vencido'
]);

// Methods
const applyFilters = () => {
  emit('search', { ...filters.value });
};

const clearFilters = () => {
  filters.value = {
    search: '',
    flowType: null,
    status: null,
    dateFrom: null,
    dateTo: null,
    createdBy: null,
    priority: null,
    signed: null,
    hasAttachments: null,
    code: '',
    tags: []
  };
  showAdvanced.value = false;
  emit('clear');
};
</script>
