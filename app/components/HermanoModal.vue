<template>
  <Teleport to="body">
    <transition name="overlay-fade">
      <div v-if="open" class="fixed inset-0 bg-black/50 z-50" @click="onOverlayClick" />
    </transition>

    <transition name="modal-scale">
      <div v-if="open" class="fixed inset-0 z-50 flex items-center justify-center p-4">
        <div class="bg-white w-full max-w-4xl rounded-xl shadow-2xl max-h-[90vh] overflow-hidden flex flex-col">
          <!-- Header compacto -->
          <div class="flex items-center justify-between px-6 py-4 border-b bg-purple-50">
            <div class="flex items-center gap-3">
              <h3 class="text-lg font-bold text-gray-800">Perfil de Usuario</h3>
              <div :class="['badge-estado px-3 py-1 text-xs font-semibold rounded-full', estadoClass]">
                {{ estadoLabel }}
              </div>
            </div>
            <div class="flex items-center gap-2">
              <button 
                v-if="documentosExistentes['ficha_registro']" 
                @click="viewFichaRegistro" 
                class="btn-secondary py-2 px-3 text-sm"
                title="Ver Ficha de Registro"
              >
                📄 Ver Ficha
              </button>
              <button @click="handleEdit" class="btn-primary py-2 px-4 text-sm">
                ✏️ Editar
              </button>
              <button class="text-gray-500 hover:text-gray-700 p-1 rounded" @click="close">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
            </div>
          </div>

          <!-- Contenido principal -->
          <div class="flex-1 overflow-auto">
            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 p-6">
              <!-- Columna izquierda - Foto y acciones (30%) -->
              <div class="lg:col-span-4 space-y-4">
                <!-- Sección foto y QR -->
                <div class="card-modal p-4 flex flex-col items-center text-center">
                  <div class="relative mb-4">
                    <div class="w-32 h-32 rounded-full bg-gray-100 border-4 border-white shadow-lg overflow-hidden flex items-center justify-center">
                      <img v-if="hermanoData?.foto" :src="hermanoData.foto" alt="Foto" class="w-full h-full object-cover" />
                      <div v-else class="text-gray-400 flex flex-col items-center">
                        <svg class="w-12 h-12 mb-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                        </svg>
                        <span class="text-xs">Sin foto</span>
                      </div>
                    </div>
                    <div class="absolute -bottom-2 -right-2 bg-white rounded-lg shadow-md p-1">
                      <div class="w-16 h-16 bg-white flex items-center justify-center rounded">
                        <div v-if="loadingDocs" class="text-xs text-gray-500">Cargando...</div>
                        <img v-else-if="qrDataUrl" :src="qrDataUrl" alt="QR" class="w-14 h-14 object-cover" />
                        <div v-else class="text-gray-400 text-xs">No QR</div>
                      </div>
                    </div>
                  </div>

                  <!-- Acciones QR -->
                  <div class="flex gap-2 mb-4">
                    <button @click="downloadQR" class="btn-secondary text-xs py-1 px-2">
                      📥 Descargar QR
                    </button>
                    <button @click="showQRModal = true" class="btn-secondary text-xs py-1 px-2">
                      🔍 Ver QR
                    </button>
                  </div>

                  <!-- Información clave compacta -->
                  <div class="w-full space-y-3">
                    <div>
                      <div class="text-xs text-gray-500 uppercase tracking-wide">Código</div>
                      <div class="font-mono font-bold text-purple-700">{{ hermanoData?.codigo || hermanoData?.codigo_hermano || '—' }}</div>
                    </div>
                    <div>
                      <div class="text-xs text-gray-500 uppercase tracking-wide">DNI</div>
                      <div class="font-semibold">{{ hermanoData?.dni || '—' }}</div>
                    </div>
                    <div>
                        <label class="field-label">Estado</label>
                        <div class="field-value">{{ hermanoData?.estado || 'No especificado' }}</div>
                      </div>
                  </div>
                </div>

                <!-- Acciones rápidas -->
                <div class="card-modal p-4">
                  <h4 class="font-semibold text-gray-700 mb-3 text-sm">Acciones Rápidas</h4>
                  <div class="grid grid-cols-2 gap-2">
                    <button @click="handleViewFotocheck" class="btn-action py-2 px-3 text-sm">
                      👁️ Fotocheck
                    </button>
                    <button @click="handleCall" class="btn-action py-2 px-3 text-sm">
                      📞 Llamar
                    </button>
                    <button @click="handleWhatsApp" class="btn-action py-2 px-3 text-sm">
                      💬 WhatsApp
                    </button>
                    <button @click="handleHistory" class="btn-action py-2 px-3 text-sm">
                      📊 Historial
                    </button>
                  </div>
                </div>
              </div>

              <!-- Columna derecha - Información detallada (70%) -->
              <div class="lg:col-span-8 space-y-4">
                <!-- Información principal -->
                <div class="card-modal p-5">
                  <h2 class="text-xl font-bold text-gray-900 mb-1">{{ displayName }}</h2>
                  <div class="text-sm text-gray-500 mb-4">Miembro de la Hermandad</div>

                  <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <!-- Columna 1 -->
                    <div class="space-y-4">
                      <div>
                        <label class="field-label">Edad</label>
                        <div class="field-value">{{ edad }}</div>
                      </div>
                      <div>
                        <label class="field-label">Denominación</label>
                        <div class="field-value">{{ denominacion || 'No especificado' }}</div>
                      </div>
                      <div>
                        <label class="field-label">Cuadrilla</label>
                        <div class="field-value">{{ hermanoData?.cuadrilla || 'No especificado' }}</div>
                      </div>
                    </div>

                    <!-- Columna 2 -->
                    <div class="space-y-4">
                      <div>
                        <label class="field-label">Email</label>
                        <div class="field-value">{{ hermanoData?.email || 'No especificado' }}</div>
                      </div>
                      <div>
                        <label class="field-label">Dirección</label>
                        <div class="field-value">{{ hermanoData?.direccion || 'No especificado' }}</div>
                      </div>
                      <div>
                        <label class="field-label">Teléfono</label>
                        <div class="field-value">{{ hermanoData?.telefono || hermanoData?.celular || 'No especificado' }}</div>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Secciones en acordeón -->
                <div class="space-y-3">
                  <!-- Contacto de emergencia -->
                  <div class="card-modal overflow-hidden">
                    <button @click="toggleSection('emergencia')" class="w-full px-5 py-3 flex items-center justify-between text-left">
                      <h4 class="font-semibold text-gray-700">🆗 Contacto de Emergencia</h4>
                      <svg class="w-4 h-4 transform transition-transform" :class="{ 'rotate-180': openSections.emergencia }" 
                           fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                      </svg>
                    </button>
                    <div v-if="openSections.emergencia" class="px-5 pb-4">
                      <div v-if="hermanoData?.contactoEmergencia || hermanoData?.contacto_emergencia_nombre" class="grid grid-cols-2 gap-4 text-sm">
                        <div>
                          <label class="field-label">Nombre</label>
                          <div class="field-value">{{ hermanoData.contactoEmergencia?.nombre || hermanoData.contacto_emergencia_nombre || 'No especificado' }}</div>
                        </div>
                        <div>
                          <label class="field-label">Teléfono</label>
                          <div class="field-value">{{ hermanoData.contactoEmergencia?.telefono || hermanoData.telefono_emergencia || 'No especificado' }}</div>
                        </div>
                        <div>
                          <label class="field-label">Parentesco</label>
                          <div class="field-value">{{ hermanoData.contactoEmergencia?.parentesco || hermanoData.parentesco_emergencia || 'No especificado' }}</div>
                        </div>
                        <div>
                          <label class="field-label">Dirección</label>
                          <div class="field-value">{{ hermanoData.contactoEmergencia?.direccion || 'No especificado' }}</div>
                        </div>
                      </div>
                      <div v-else class="text-sm text-gray-500 py-2">No hay contacto de emergencia registrado</div>
                    </div>
                  </div>

                  <!-- Información religiosa CORREGIDA -->
                  <div class="card-modal overflow-hidden">
                    <button @click="toggleSection('religiosa')" class="w-full px-5 py-3 flex items-center justify-between text-left">
                      <h4 class="font-semibold text-gray-700">⛪ Información Religiosa</h4>
                      <svg class="w-4 h-4 transform transition-transform" :class="{ 'rotate-180': openSections.religiosa }" 
                           fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                      </svg>
                    </button>
                    <div v-if="openSections.religiosa" class="px-5 pb-4">
                      <!-- Sacramentos con documentos -->
                      <div class="grid grid-cols-3 gap-4 mb-4">
                        <div class="text-center">
                          <div class="field-label">Bautizo</div>
                          <div class="text-2xl mt-1">{{ sacramentoIcon(hasDocumentoReligioso('bautizo')) }}</div>
                          <div v-if="hasDocumentoReligioso('bautizo')" class="mt-1">
                            <button @click="viewDocumentoReligioso('bautizo')" class="btn-secondary text-xs py-1 px-2">
                              👁️ Ver
                            </button>
                          </div>
                        </div>
                        <div class="text-center">
                          <div class="field-label">Comunión</div>
                          <div class="text-2xl mt-1">{{ sacramentoIcon(hasDocumentoReligioso('primera_comunion')) }}</div>
                          <div v-if="hasDocumentoReligioso('primera_comunion')" class="mt-1">
                            <button @click="viewDocumentoReligioso('primera_comunion')" class="btn-secondary text-xs py-1 px-2">
                              👁️ Ver
                            </button>
                          </div>
                        </div>
                        <div class="text-center">
                          <div class="field-label">Confirmación</div>
                          <div class="text-2xl mt-1">{{ sacramentoIcon(hasDocumentoReligioso('confirmacion')) }}</div>
                          <div v-if="hasDocumentoReligioso('confirmacion')" class="mt-1">
                            <button @click="viewDocumentoReligioso('confirmacion')" class="btn-secondary text-xs py-1 px-2">
                              👁️ Ver
                            </button>
                          </div>
                        </div>
                      </div>
                      
                      <!-- Información adicional -->
                      <div class="grid grid-cols-1 md:grid-cols-3 gap-4 text-sm">
                        <div>
                          <label class="field-label">Participa en Parroquia</label>
                          <div class="field-value">{{ participaParroquiaText }}</div>
                        </div>
                        <div>
                          <label class="field-label">Parroquia</label>
                          <div class="field-value">{{ hermanoData?.nombre_parroquia || 'No especificado' }}</div>
                        </div>
                        <div>
                          <label class="field-label">Miembro de Comunidad</label>
                          <div class="field-value">{{ miembroComunidadText }}</div>
                        </div>
                        <div v-if="hermanoData?.nombre_comunidad" class="md:col-span-3">
                          <label class="field-label">Comunidad</label>
                          <div class="field-value">{{ hermanoData.nombre_comunidad }}</div>
                        </div>
                      </div>
                    </div>
                  </div>

                  <!-- Antecedentes CORREGIDO -->
                  <div class="card-modal overflow-hidden">
                    <button @click="toggleSection('antecedentes')" class="w-full px-5 py-3 flex items-center justify-between text-left">
                      <h4 class="font-semibold text-gray-700">📄 Antecedentes</h4>
                      <svg class="w-4 h-4 transform transition-transform" :class="{ 'rotate-180': openSections.antecedentes }" 
                           fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                      </svg>
                    </button>
                    <div v-if="openSections.antecedentes" class="px-5 pb-4">
                      <div class="space-y-3">
                        <div v-if="loadingDocs" class="text-sm text-gray-500 py-2">Cargando documentos...</div>
                        <template v-else>
                          <!-- Antecedentes penales -->
                          <div class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
                            <div class="flex items-center gap-3">
                              <div class="w-3 h-3 rounded-full" :class="hasDocumentoAntecedente('antecedentes_penales') ? 'bg-green-500' : 'bg-gray-300'"></div>
                              <div class="font-medium">Antecedentes Penales</div>
                            </div>
                            <div>
                              <button v-if="hasDocumentoAntecedente('antecedentes_penales')" 
                                      @click.prevent="viewDocument('antecedentes_penales')" 
                                      class="btn-secondary text-xs py-1 px-3">
                                👁️ Ver documento
                              </button>
                              <span v-else class="text-sm text-gray-500">No subido</span>
                            </div>
                          </div>
                          
                          <!-- Antecedentes judiciales -->
                          <div class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
                            <div class="flex items-center gap-3">
                              <div class="w-3 h-3 rounded-full" :class="hasDocumentoAntecedente('antecedentes_judiciales') ? 'bg-green-500' : 'bg-gray-300'"></div>
                              <div class="font-medium">Antecedentes Judiciales</div>
                            </div>
                            <div>
                              <button v-if="hasDocumentoAntecedente('antecedentes_judiciales')" 
                                      @click.prevent="viewDocument('antecedentes_judiciales')" 
                                      class="btn-secondary text-xs py-1 px-3">
                                👁️ Ver documento
                              </button>
                              <span v-else class="text-sm text-gray-500">No subido</span>
                            </div>
                          </div>
                          
                          <!-- Antecedentes policiales -->
                          <div class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
                            <div class="flex items-center gap-3">
                              <div class="w-3 h-3 rounded-full" :class="hasDocumentoAntecedente('antecedentes_policiales') ? 'bg-green-500' : 'bg-gray-300'"></div>
                              <div class="font-medium">Antecedentes Policiales</div>
                            </div>
                            <div>
                              <button v-if="hasDocumentoAntecedente('antecedentes_policiales')" 
                                      @click.prevent="viewDocument('antecedentes_policiales')" 
                                      class="btn-secondary text-xs py-1 px-3">
                                👁️ Ver documento
                              </button>
                              <span v-else class="text-sm text-gray-500">No subido</span>
                            </div>
                          </div>
                        </template>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Historial y Observaciones con pestañas -->
            <div class="border-t bg-gray-50">
              <div class="px-6 pt-4">
                <div class="flex border-b">
                  <button @click="activeTab = 'historial'" 
                          :class="['tab-button', activeTab === 'historial' ? 'tab-active' : 'tab-inactive']">
                    📋 Historial Reciente
                  </button>
                  <button @click="activeTab = 'observaciones'" 
                          :class="['tab-button', activeTab === 'observaciones' ? 'tab-active' : 'tab-inactive']">
                    📝 Observaciones
                  </button>
                </div>
              </div>

              <div class="p-6">
                <!-- Pestaña Historial -->
                <div v-if="activeTab === 'historial'" class="space-y-3 max-h-48 overflow-auto">
                  <div v-for="(h, idx) in hermanoData?.historial || []" :key="idx" 
                       class="history-item p-3 rounded-lg flex items-start gap-3">
                    <div class="text-xs text-gray-500 w-24 shrink-0">{{ h.fecha }}</div>
                    <div class="flex-1">
                      <div class="text-sm text-gray-800">{{ h.descripcion }}</div>
                    </div>
                    <div class="shrink-0 text-lg">{{ estadoIcon(h.estado) }}</div>
                  </div>
                  <div v-if="!(hermanoData?.historial && hermanoData.historial.length)" 
                       class="text-center text-gray-500 py-8">
                    No hay historial registrado
                  </div>
                </div>

                <!-- Pestaña Observaciones -->
                <div v-else class="min-h-[120px]">
                  <div class="bg-white border rounded-lg p-4 text-gray-700 min-h-[120px]">
                    {{ hermanoData?.observaciones || 'No hay observaciones registradas' }}
                  </div>
                  <div class="mt-3 flex justify-end">
                    <button @click="editObservaciones" class="btn-secondary text-sm py-2 px-4">
                      ✏️ Editar observaciones
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </transition>

    <!-- Modal de QR -->
    <transition name="overlay-fade">
      <div v-if="showQRModal" class="fixed inset-0 bg-black/50 z-[60] flex items-center justify-center p-4" @click="showQRModal = false">
        <div class="bg-white rounded-xl shadow-2xl max-w-sm w-full p-6" @click.stop>
          <!-- Header del Modal -->
          <div class="flex justify-between items-center mb-4">
            <h3 class="text-lg font-bold text-gray-800">Código QR para Escanear</h3>
            <button 
              @click="showQRModal = false"
              class="text-gray-500 hover:text-gray-700 transition-colors"
            >
              <span class="text-2xl">×</span>
            </button>
          </div>

          <!-- Contenido del QR -->
          <div class="text-center">
            <!-- QR Grande -->
            <div class="bg-white p-4 rounded-lg border-2 border-gray-200 inline-block mb-4">
              <img 
                v-if="qrDataUrl" 
                :src="qrDataUrl" 
                alt="Código QR del fotocheck" 
                class="w-64 h-64 object-contain mx-auto"
              />
              <div v-else class="w-64 h-64 bg-gray-100 rounded flex items-center justify-center">
                <div class="text-gray-500 text-center">
                  <div class="text-4xl mb-2">📱</div>
                  <p class="text-sm">QR no disponible</p>
                </div>
              </div>
            </div>

            <!-- Información del Hermano -->
            <div class="text-center mb-4">
              <p class="font-semibold text-gray-800">{{ displayName }}</p>
              <p class="text-sm text-gray-600">{{ hermanoData?.codigo || hermanoData?.codigo_hermano || '—' }}</p>
            </div>

            <!-- Instrucciones -->
            <div class="bg-blue-50 border border-blue-200 rounded-lg p-3">
              <p class="text-sm text-blue-800 font-medium">
                📸 Use la cámara de su dispositivo para escanear este código
              </p>
            </div>

            <!-- Botones de acción -->
            <div class="flex gap-2 mt-4">
              <button 
                @click="downloadQR"
                class="flex-1 flex items-center justify-center gap-2 px-3 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm"
              >
                <span>💾</span>
                Descargar QR
              </button>
              <button 
                @click="showQRModal = false"
                class="flex-1 flex items-center justify-center gap-2 px-3 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 transition-colors text-sm"
              >
                <span>❌</span>
                Cerrar
              </button>
            </div>
          </div>
        </div>
      </div>
    </transition>
  </Teleport>
</template>

<script setup lang="ts">
import { onMounted, onBeforeUnmount, watch, computed, ref } from 'vue'
import QRCode from 'qrcode'
import { useNotificaciones } from '@/composables/useNotificaciones'
import { useRouter } from 'vue-router'

const props = defineProps<{ open: boolean; hermanoData: any }>()
const emit = defineEmits(['close', 'update:open'])

const open = computed(() => props.open)
const activeTab = ref('historial')
const openSections = ref({
  emergencia: true,
  religiosa: false,
  antecedentes: false
})

// Variables para controlar modales
const showQRModal = ref(false)

const toggleSection = (section: string) => {
  openSections.value[section] = !openSections.value[section]
}

const close = () => {
  emit('update:open', false)
  emit('close')
}

const onOverlayClick = () => { close() }

const onKeydown = (e: KeyboardEvent) => {
  if (e.key === 'Escape') close()
}

watch(open, (v) => {
  if (v) document.addEventListener('keydown', onKeydown)
  else document.removeEventListener('keydown', onKeydown)
})

onBeforeUnmount(() => document.removeEventListener('keydown', onKeydown))

const hermanoData = computed(() => props.hermanoData || {})

const displayName = computed(() => {
  if (!hermanoData.value) return ''
  return [hermanoData.value.nombres, hermanoData.value.apellidos].filter(Boolean).join(' ') || hermanoData.value.nombre || 'Nombre no disponible'
})

const edad = computed(() => {
  const f = hermanoData.value?.fechaNacimiento || hermanoData.value?.fecha_nacimiento
  if (!f) return 'No especificado'
  const d = new Date(f)
  const diff = Date.now() - d.getTime()
  const y = Math.floor(diff / (365.25 * 24 * 3600 * 1000))
  return `${y} años`
})

// Computed para la denominación
const denominacion = computed(() => {
  // Primero intentar desde las categorías del hermano
  if (hermanoData.value?.categorias && Array.isArray(hermanoData.value.categorias)) {
    const categoriaConDenominacion = hermanoData.value.categorias.find((cat: any) => cat.denominacion)
    if (categoriaConDenominacion) {
      return categoriaConDenominacion.denominacion
    }
  }
  
  // Si no hay en categorías, buscar en datos directos
  return hermanoData.value?.denominacion || hermanoData.value?.categoria_denominacion || 'No especificado'
})

const sacramentoIcon = (v: any) => {
  if (v === true || v === 1) return '✅'
  if (v === false || v === 0) return '❌'
  if (typeof v === 'string' && v.toLowerCase() === 'si') return '✅'
  if (typeof v === 'string' && v.toLowerCase() === 'no') return '❌'
  return '—'
}

const estadoLabel = computed(() => {
  const s = (hermanoData.value?.estado || '').toString().toLowerCase()
  if (s.includes('activo')) return 'ACTIVO'
  if (s.includes('moroso')) return 'MOROSO'
  if (s.includes('pendiente')) return 'PENDIENTE'
  if (s.includes('habilitado')) return 'HABILITADO'
  if (s.includes('suspendido')) return 'SUSPENDIDO'
  return hermanoData.value?.estado || '—'
})

const estadoClass = computed(() => {
  const s = (hermanoData.value?.estado || '').toString().toLowerCase()
  if (s.includes('activo') || s.includes('habilitado')) return 'bg-green-100 text-green-800 border border-green-200'
  if (s.includes('moroso') || s.includes('suspendido')) return 'bg-red-100 text-red-800 border border-red-200'
  if (s.includes('pendiente')) return 'bg-yellow-100 text-yellow-800 border border-yellow-200'
  return 'bg-gray-100 text-gray-800 border border-gray-200'
})

const estadoIcon = (s: string) => {
  if (!s) return ''
  const st = s.toString().toLowerCase()
  if (st.includes('activo') || st.includes('habilitado')) return '🟢'
  if (st.includes('moroso') || st.includes('suspendido')) return '🔴'
  if (st.includes('pendiente')) return '🟡'
  return ''
}

const router = useRouter()

const handleEdit = () => {
  const id = hermanoData.value?.id || hermanoData.value?.colegiado_id
  emit('update:open', false)
  emit('close')
  if (id) {
    router.push(`/hermanos/${id}`).catch(() => {})
  }
}

const handleViewFotocheck = async () => {
  const id = hermanoData.value?.id || hermanoData.value?.colegiado_id
  emit('update:open', false)
  emit('close')
  if (id) {
    try {
      console.debug('HermanoModal: navigating to fotocheck with id=', id)
      await router.push(`/fotocheck/${id}`)
    } catch (e) {
      console.error('HermanoModal: navigation error', e)
    }
  } else {
    console.warn('HermanoModal: no id available to view fotocheck')
  }
}

const handleCall = () => {
  const tel = hermanoData.value?.telefono || hermanoData.value?.celular
  if (tel) window.open(`tel:${tel}`)
}

const handleWhatsApp = () => {
  const tel = hermanoData.value?.telefono || hermanoData.value?.celular
  if (tel) window.open(`https://wa.me/${tel.replace(/[^0-9]/g,'')}`)
}

const handleHistory = () => {
  console.log('open history')
}

const editObservaciones = () => {
  // Implementar edición de observaciones
  console.log('Editar observaciones')
}

const formatDate = (dateString) => {
  if (!dateString) return null;
  
  try {
    const date = new Date(dateString);
    return date.toLocaleDateString('es-ES'); // Formato: dd/mm/aaaa
  } catch (error) {
    return null;
  }
};

// --- Documents & QR integration ---
const documentosExistentes = ref<any>({})
const qrDataUrl = ref<string | null>(null)
const loadingDocs = ref(false)
const saving = ref(false)

const { exito, error: notifyError } = useNotificaciones()

// ✅ NUEVAS FUNCIONES PARA MANEJAR DOCUMENTOS RELIGIOSOS
const hasDocumentoReligioso = (tipo: string) => {
  return !!documentosExistentes.value?.[tipo]
}

const hasDocumentoAntecedente = (tipo: string) => {
  return !!documentosExistentes.value?.[tipo]
}

const viewDocumentoReligioso = (tipo: string) => {
  viewDocument(tipo)
}

// ✅ COMPUTED PROPERTIES PARA INFORMACIÓN RELIGIOSA
const participaParroquiaText = computed(() => {
  const value = hermanoData.value?.participa_parroquia
  if (value === 1 || value === true) return 'Sí'
  if (value === 0 || value === false) return 'No'
  return 'No especificado'
})

const miembroComunidadText = computed(() => {
  const value = hermanoData.value?.miembro_comunidad
  if (value === 1 || value === true) return 'Sí'
  if (value === 0 || value === false) return 'No'
  return 'No especificado'
})

const loadDocumentos = async () => {
  const id = hermanoData.value?.id || hermanoData.value?.colegiado_id
  if (!id) return
  
  loadingDocs.value = true
  try {
    // Usar el endpoint correcto de hermanos
    const res = await fetch(`/api/hermanos/${id}/documentos`)
    if (!res.ok) {
      console.warn('No se pudieron cargar los documentos')
      return
    }
    
    const json = await res.json()
    if (json && json.success) {
      documentosExistentes.value = json.data || {}
      console.log('📋 Documentos cargados:', documentosExistentes.value)
      
      // Debug: mostrar qué documentos religiosos existen
      const documentosReligiosos = ['bautizo', 'primera_comunion', 'confirmacion']
      documentosReligiosos.forEach(tipo => {
        console.log(`⛪ ${tipo}:`, documentosExistentes.value[tipo] ? '✅ EXISTE' : '❌ NO EXISTE')
      })
    }

    // Generar QR desde el código del hermano
    if (documentosExistentes.value?.qr?.ruta_archivo) {
      const ruta = documentosExistentes.value.qr.ruta_archivo
      qrDataUrl.value = ruta.startsWith('http') ? ruta : `${window.location.origin}${ruta}`
    } else {
      // Usar código del hermano para generar QR
      const codigo = hermanoData.value?.codigo || hermanoData.value?.codigo_hermano
      if (codigo) {
        qrDataUrl.value = await QRCode.toDataURL(String(codigo), { margin: 1, width: 200 })
      } else {
        qrDataUrl.value = null
      }
    }
  } catch (e) {
    console.error('loadDocumentos error', e)
  } finally {
    loadingDocs.value = false
  }
}

watch(open, (v) => { 
  if (v) {
    loadDocumentos()
  }
})

const downloadQR = () => {
  if (!qrDataUrl.value) return
  const a = document.createElement('a')
  a.href = qrDataUrl.value
  a.download = `qr_${hermanoData.value?.dni || 'hermano'}.png`
  document.body.appendChild(a)
  a.click()
  a.remove()
}

const viewDocument = (tipo: string) => {
  const doc = documentosExistentes.value?.[tipo]
  if (doc?.ruta_archivo) {
    const url = doc.ruta_archivo.startsWith('http') ? doc.ruta_archivo : `${window.location.origin}/${doc.ruta_archivo}`
    console.log(`📄 Abriendo documento ${tipo}:`, url)
    window.open(url, '_blank')
  } else if (doc?.url) {
    console.log(`📄 Abriendo documento ${tipo}:`, doc.url)
    window.open(doc.url, '_blank')
  } else {
    console.warn(`❌ Documento ${tipo} no disponible`)
    notifyError('Documento no disponible', `No se puede acceder al documento de ${tipo}`)
  }
}

const uploadQR = async () => {
  const id = hermanoData.value?.id || hermanoData.value?.colegiado_id
  if (!id) return notifyError('Guardar QR', 'ID del colegiado no disponible')
  if (!qrDataUrl.value) return notifyError('Guardar QR', 'No hay QR generado')

  saving.value = true
  try {
    const res = await fetch(qrDataUrl.value)
    const blob = await res.blob()
    const file = new File([blob], `qr_${hermanoData.value?.dni || 'hermano'}.png`, { type: blob.type })
    const fd = new FormData()
    fd.append('documento_qr', file)

    const r = await fetch(`/api/hermanos/${id}/documentos`, { method: 'POST', body: fd })
    const json = await r.json()
    if (json && json.success) {
      exito('QR guardado', 'El QR se guardó correctamente en el sistema')
      await loadDocumentos()
    } else {
      notifyError('Error guardando QR', json?.message || 'Error desconocido')
    }
  } catch (e) {
    console.error('uploadQR error', e)
    notifyError('Error guardando QR', String(e))
  } finally {
    saving.value = false
  }
}

const viewFichaRegistro = () => {
  const ficha = documentosExistentes.value['ficha_registro']
  if (ficha && ficha.url) {
    window.open(ficha.url, '_blank')
  } else if (ficha && ficha.ruta_archivo) {
    const url = ficha.ruta_archivo.startsWith('http') ? ficha.ruta_archivo : `${window.location.origin}${ficha.ruta_archivo}`
    window.open(url, '_blank')
  } else {
    notifyError('Ficha no disponible', 'No se encontró la ficha de registro')
  }
}
</script>

<style scoped>
/* Tus estilos existentes se mantienen igual */
.card-modal {
  background: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 0.75rem;
  box-shadow: 0 1px 3px rgba(0,0,0,0.05);
}

.btn-primary {
  background: linear-gradient(135deg, #7e22ce 0%, #9333ea 100%);
  color: white;
  border: none;
  border-radius: 0.5rem;
  font-weight: 600;
  transition: all 0.2s;
}

.btn-primary:hover {
  background: linear-gradient(135deg, #6b21a8 0%, #7c3aed 100%);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(124, 58, 237, 0.3);
}

.btn-secondary {
  background: white;
  color: #6b7280;
  border: 1px solid #d1d5db;
  border-radius: 0.375rem;
  font-weight: 500;
  transition: all 0.2s;
}

.btn-secondary:hover {
  background: #f9fafb;
  border-color: #9ca3af;
  color: #374151;
}

.btn-action {
  background: white;
  color: #4b5563;
  border: 1px solid #e5e7eb;
  border-radius: 0.5rem;
  font-weight: 500;
  transition: all 0.2s;
  text-align: center;
}

.btn-action:hover {
  background: #f8fafc;
  border-color: #7e22ce;
  color: #7e22ce;
  transform: translateY(-1px);
}

.field-label {
  display: block;
  font-size: 0.75rem;
  font-weight: 600;
  color: #6b7280;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  margin-bottom: 0.25rem;
}

.field-value {
  font-weight: 500;
  color: #111827;
}

.tab-button {
  padding: 0.75rem 1.5rem;
  font-weight: 600;
  border-bottom: 2px solid transparent;
  transition: all 0.2s;
}

.tab-active {
  color: #7e22ce;
  border-bottom-color: #7e22ce;
}

.tab-inactive {
  color: #6b7280;
}

.tab-inactive:hover {
  color: #374151;
  border-bottom-color: #d1d5db;
}

.history-item {
  background: #f8fafc;
  border: 1px solid #e5e7eb;
  transition: all 0.2s;
}

.history-item:hover {
  background: #f1f5f9;
  border-color: #cbd5e1;
}

.badge-estado {
  font-size: 0.75rem;
  font-weight: 600;
}

/* Transitions */
.overlay-fade-enter-active, .overlay-fade-leave-active { 
  transition: opacity .2s ease-in-out;
}
.overlay-fade-enter-from, .overlay-fade-leave-to { 
  opacity: 0;
}

.modal-scale-enter-active, .modal-scale-leave-active { 
  transition: all .25s cubic-bezier(0.4, 0, 0.2, 1);
}
.modal-scale-enter-from { 
  transform: translateY(8px) scale(.98); 
  opacity: 0;
}
.modal-scale-enter-to { 
  transform: translateY(0) scale(1); 
  opacity: 1;
}
.modal-scale-leave-to { 
  transform: translateY(8px) scale(.98); 
  opacity: 0;
}
</style>