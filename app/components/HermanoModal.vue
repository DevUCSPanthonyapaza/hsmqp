<template>
  <Teleport to="body">
    <transition name="overlay-fade">
      <div v-if="open" class="fixed inset-0 bg-black/50 z-50" @click="onOverlayClick" />
    </transition>

    <transition name="modal-scale">
      <div v-if="open" class="fixed overflow-auto max-h-[200vh] inset-0 z-50 flex items-center justify-center p-4"> 
        <div class="bg-white overflow-auto max-h-[200vh] w-full max-w-4xl rounded-xl shadow-2xl transform transition-all max-h-[85vh] overflow-hidden"> <!-- Header -->
          <div class="flex items-start justify-between px-6 py-4 border-b">
            <h3 class="text-lg font-bold">👤 INFORMACIÓN COMPLETA - {{ displayName }}</h3>
            <button class="text-gray-600 hover:text-gray-800" @click="close">✕</button>
          </div>

          <!-- Body -->
          <div class="grid grid-cols-12 gap-6 px-6 py-5 max-h-[62vh] overflow-hidden">
            <!-- Left column (30%) -->
            <div class="col-span-12 lg:col-span-4 flex flex-col gap-4">
              <div class="bg-gray-100 rounded p-4 flex flex-col items-start gap-4"> <!-- align items to start for consistent layout -->
                <div class="w-40 h-40 bg-white rounded overflow-hidden flex items-center justify-center">
                  <img v-if="hermanoData?.foto" :src="hermanoData.foto" alt="foto" class="w-full h-full object-cover" />
                  <div v-else class="text-gray-400">No foto</div>
                </div>
                <!-- QR placeholder -->
                <div class="w-32 h-32 bg-gray-200 flex items-center justify-center relative"> <!-- QR real -->
                  <div v-if="loadingDocs" class="text-sm text-gray-500">Cargando...</div>
                  <div v-else-if="qrDataUrl" class="flex flex-col items-center gap-2">
                    <img :src="qrDataUrl" alt="qr" class="w-28 h-28 object-cover" />
                    <div class="flex gap-2">
                      <button @click="downloadQR" class="text-xs text-blue-600">Descargar QR</button>
                      <button @click="uploadQR" :disabled="saving" class="text-xs text-green-600">Guardar QR</button>
                    </div>
                    <div v-if="saving" class="text-xs text-gray-500">Guardando...</div>
                  </div>
                  <div v-else class="text-gray-400">No QR</div>
                </div>
              </div>

              <!-- Quick actions -->
              <div class="card-modal p-3 flex flex-col gap-2 w-full">
                <button @click="handleEdit" class="btn-action py-2">✏️ EDITAR</button>
                <button @click="handleViewFotocheck" class="btn-action py-2">👁️ VER</button>
                <button @click="handleCall" class="btn-action py-2">📞 LLAMAR</button>
                <button @click="handleWhatsApp" class="btn-action py-2">💬 WHATSAPP</button>
                <button @click="handleHistory" class="btn-action py-2">📊 HISTORIAL</button>
              </div>
            </div>

            
            <!-- Right column (70%) -->
            <div class="col-span-12 lg:col-span-8 flex flex-col gap-4 overflow-auto max-h-[46vh]">
              <!-- Basic data -->
              <div class="card-modal p-4">
                <div class="flex items-start justify-between">
                  <div>
                    <div class="text-sm text-gray-500">CÓDIGO</div>
                    <div class="font-mono font-semibold">{{ hermanoData?.codigo || '—' }}</div>
                  </div>
                  <div class="text-right">
                    <div class="text-sm text-gray-500">ESTADO</div>
                    <div :class="['badge-estado inline-block mt-1 px-3 py-1 text-xs font-semibold rounded', estadoClass]">{{ estadoLabel }}</div>
                  </div>
                </div>

                <div class="mt-4 grid grid-cols-2 gap-4">
                  <div>
                    <div class="text-sm text-gray-500">NOMBRE</div>
                    <div class="font-bold">{{ displayName }}</div>
                  </div>
                  <div>
                    <div class="text-sm text-gray-500">DNI</div>
                    <div>{{ hermanoData?.dni || '—' }}</div>
                  </div>
                  <div>
                    <div class="text-sm text-gray-500">EDAD</div>
                    <div>{{ edad }}</div>
                  </div>
                  <div>
                    <div class="text-sm text-gray-500">CUADRILLA</div>
                    <div>{{ hermanoData?.cuadrilla || '—' }}</div>
                  </div>
                  <div>
                    <div class="text-sm text-gray-500">TEL</div>
                    <div>{{ hermanoData?.telefono || '—' }}</div>
                  </div>
                  <div>
                    <div class="text-sm text-gray-500">EMAIL</div>
                    <div>{{ hermanoData?.email || '—' }}</div>
                  </div>
                  <div class="col-span-2">
                    <div class="text-sm text-gray-500">DIRECCIÓN</div>
                    <div>{{ hermanoData?.direccion || '—' }}</div>
                  </div>
                </div>
              </div>

              <!-- Emergency contact -->
              <div class="card-modal p-4">
                <h4 class="font-semibold mb-2">CONTACTO DE EMERGENCIA</h4>
                <div v-if="hermanoData?.contactoEmergencia">
                  <div class="text-sm text-gray-600">NOMBRE: <span class="font-medium">{{ hermanoData.contactoEmergencia.nombre }}</span></div>
                  <div class="text-sm text-gray-600">TEL: <span class="font-medium">{{ hermanoData.contactoEmergencia.telefono }}</span></div>
                  <div class="text-sm text-gray-600">PARENTESCO: <span class="font-medium">{{ hermanoData.contactoEmergencia.parentesco }}</span></div>
                  <div class="text-sm text-gray-600">DIRECCIÓN: <span class="font-medium">{{ hermanoData.contactoEmergencia.direccion || '—' }}</span></div>
                </div>
                <div v-else class="text-sm text-gray-500">No hay contacto de emergencia registrado</div>
              </div>

              <!-- Religious info -->
              <div class="card-modal p-4">
                <h4 class="font-semibold mb-2">INFORMACIÓN RELIGIOSA</h4>
                <div class="grid grid-cols-3 gap-4">
                  <div>
                    <div class="text-sm text-gray-500">BAUTIZO</div>
                    <div class="mt-1">{{ sacramentoIcon(hermanoData?.informacionReligiosa?.bautizo) }}</div>
                  </div>
                  <div>
                    <div class="text-sm text-gray-500">COMUNIÓN</div>
                    <div class="mt-1">{{ sacramentoIcon(hermanoData?.informacionReligiosa?.comunion) }}</div>
                  </div>
                  <div>
                    <div class="text-sm text-gray-500">CONFIRMACIÓN</div>
                    <div class="mt-1">{{ sacramentoIcon(hermanoData?.informacionReligiosa?.confirmacion) }}</div>
                  </div>
                </div>
                <div class="mt-4 text-sm text-gray-600">PARROQUIA: <span class="font-medium">{{ hermanoData?.informacionReligiosa?.parroquia || '—' }}</span></div>
                <div class="mt-1 text-sm text-gray-600">GRUPOS: <span class="font-medium">{{ hermanoData?.informacionReligiosa?.grupos || '—' }}</span></div>
                <div class="mt-1 text-sm text-gray-600">FECHA INGRESO: <span class="font-medium">{{ hermanoData?.informacionReligiosa?.fechaIngreso || '—' }}</span></div>
              </div>

              <!-- Antecedentes documents -->
              <div class="card-modal p-4">
                <h4 class="font-semibold mb-2">ANTECEDENTES</h4>
                <div class="space-y-2">
                  <div v-if="loadingDocs" class="text-sm text-gray-500">Cargando documentos...</div>
                  <template v-else>
                    <div v-for="tipo in ['penales','policiales','laborales']" :key="tipo" class="flex items-center justify-between">
                      <div class="flex items-center gap-3">
                        <div class="w-3 h-3 rounded-full" :class="documentosExistentes[tipo] ? 'bg-green-500' : 'bg-gray-300'"></div>
                        <div class="text-sm font-medium">{{ tipo.toUpperCase() }}</div>
                      </div>
                      <div>
                        <button v-if="documentosExistentes[tipo]" @click.prevent="viewDocument(tipo)" class="text-sm text-blue-600">Ver</button>
                        <span v-else class="text-sm text-gray-500">No subido</span>
                      </div>
                    </div>
                  </template>
                </div>
              </div>
            </div>
          </div>

          <!-- Footer: historial y observaciones -->
          <div class="px-6 py-4 border-t bg-gray-50">
            <h4 class="font-semibold mb-2">📋 HISTORIAL RECIENTE</h4>
            <div class="max-h-40 overflow-auto space-y-2 mb-4">
              <div v-for="(h, idx) in hermanoData?.historial || []" :key="idx" class="history-item p-2 rounded flex items-start gap-3">
                <div class="text-xs text-gray-500 w-28">{{ h.fecha }}</div>
                <div class="flex-1">
                  <div class="text-sm">{{ h.descripcion }}</div>
                </div>
                <div class="shrink-0">{{ estadoIcon(h.estado) }}</div>
              </div>
              <div v-if="!(hermanoData?.historial && hermanoData.historial.length)" class="text-sm text-gray-500">No hay historial</div>
            </div>

            <h4 class="font-semibold mb-2">📝 OBSERVACIONES</h4>
            <div class="bg-white border rounded p-3 min-h-[64px] text-sm text-gray-700">{{ hermanoData?.observaciones || '—' }}</div>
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
  return [hermanoData.value.nombres, hermanoData.value.apellidos].filter(Boolean).join(' ') || hermanoData.value.nombre || '—'
})

const edad = computed(() => {
  const f = hermanoData.value?.fechaNacimiento || hermanoData.value?.fecha_nacimiento
  if (!f) return '—'
  const d = new Date(f)
  const diff = Date.now() - d.getTime()
  const y = Math.floor(diff / (365.25 * 24 * 3600 * 1000))
  return `${y} años`
})

const sacramentoIcon = (v: any) => v === true ? '✅' : v === false ? '❌' : '—'

const estadoLabel = computed(() => {
  const s = (hermanoData.value?.estado || '').toString().toLowerCase()
  if (s.includes('activo')) return '🟢 ACTIVO'
  if (s.includes('moroso')) return '🔴 MOROSO'
  if (s.includes('pendiente')) return '🟡 PENDIENTE'
  return hermanoData.value?.estado || '—'
})

const estadoClass = computed(() => {
  const s = (hermanoData.value?.estado || '').toString().toLowerCase()
  if (s.includes('activo')) return 'bg-green-100 text-green-800 border-green-300'
  if (s.includes('moroso')) return 'bg-red-100 text-red-800 border-red-300'
  if (s.includes('pendiente')) return 'bg-yellow-100 text-yellow-800 border-yellow-300'
  return 'bg-blue-100 text-blue-800 border-blue-300'
})

const estadoIcon = (s: string) => {
  if (!s) return ''
  const st = s.toString().toLowerCase()
  if (st.includes('activo')) return '🟢'
  if (st.includes('moroso')) return '🔴'
  if (st.includes('pendiente')) return '🟡'
  return ''
}

const router = useRouter()

const handleEdit = () => {
  const id = hermanoData.value?.id
  // close modal first
  emit('update:open', false)
  emit('close')
  if (id) {
    // navigate to the edit page for this hermano
    // ruta: /editarhermano/[id]
    router.push(`/editarhermano/${id}`).catch(() => {})
  }
}

const handleViewFotocheck = async () => {
  const id = hermanoData.value?.id
  // close modal first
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
  const tel = hermanoData.value?.telefono
  if (tel) window.open(`tel:${tel}`)
}

const handleWhatsApp = () => {
  const tel = hermanoData.value?.telefono
  if (tel) window.open(`https://wa.me/${tel.replace(/[^0-9]/g,'')}`)
}

const handleHistory = () => {
  // could open history page or scroll - for now emit
  // placeholder: just console
  console.log('open history')
}

// --- Documents & QR integration (fetch from API when modal opens) ---
const documentosExistentes = ref<any>({})
const qrDataUrl = ref<string | null>(null)
const loadingDocs = ref(false)
const saving = ref(false)

const { exito, error: notifyError } = useNotificaciones()

const loadDocumentos = async () => {
  const id = hermanoData.value?.id
  if (!id) return
  loadingDocs.value = true
  try {
    const res = await fetch(`/api/colegiados/${id}/documentos`)
    if (!res.ok) return
    const json = await res.json()
    if (json && json.success) {
      documentosExistentes.value = json.data || {}
    }

    // If there's a stored QR document (named 'qr' in the response) use it,
    // otherwise generate one from the DNI so the modal always shows a QR.
    if (documentosExistentes.value?.qr?.ruta_archivo) {
      const ruta = documentosExistentes.value.qr.ruta_archivo
      qrDataUrl.value = ruta.startsWith('http') ? ruta : `${window.location.origin}${ruta}`
    } else {
      const dni = hermanoData.value?.dni
      if (dni) {
        qrDataUrl.value = await QRCode.toDataURL(String(dni), { margin: 1, width: 200 })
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

watch(open, (v) => { if (v) loadDocumentos() })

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
    const url = doc.ruta_archivo.startsWith('http') ? doc.ruta_archivo : `${window.location.origin}${doc.ruta_archivo}`
    window.open(url, '_blank')
  }
}

const uploadQR = async () => {
  const id = hermanoData.value?.id
  if (!id) return notifyError('Guardar QR', 'ID del colegiado no disponible')
  if (!qrDataUrl.value) return notifyError('Guardar QR', 'No hay QR generado')

  saving.value = true
  try {
    // Convert dataURL to blob
    const res = await fetch(qrDataUrl.value)
    const blob = await res.blob()
    const file = new File([blob], `qr_${hermanoData.value?.dni || 'hermano'}.png`, { type: blob.type })
    const fd = new FormData()
    fd.append('documento_qr', file)

    const r = await fetch(`/api/colegiados/${id}/documentos`, { method: 'POST', body: fd })
    const json = await r.json()
    if (json && json.success) {
      exito('QR guardado', 'El QR se guardó correctamente en el sistema')
      // recargar documentos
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
</script>

<style scoped>
.card-modal {
  background: #ffffff;
  border: 1px solid rgba(0,0,0,0.06);
  border-radius: 0.5rem;
  box-shadow: 0 1px 2px rgba(0,0,0,0.04);
}
.badge-estado {
  padding: 0.25rem 0.75rem;
  border-radius: 0.375rem;
  border: 1px solid rgba(0,0,0,0.06);
  font-size: 0.75rem;
  font-weight: 600;
}
.btn-action {
  width: 100%;
  text-align: left;
  padding: 0.5rem 0.75rem;
  background: #fff;
  border: 1px solid rgba(0,0,0,0.06);
  border-radius: 0.375rem;
}
.btn-action:hover { background: #faf5ff }
.history-item {
  background: #fff;
  border: 1px solid rgba(0,0,0,0.04);
  border-radius: 0.375rem;
}

/* Transitions */
.overlay-fade-enter-active, .overlay-fade-leave-active { transition: opacity .2s }
.overlay-fade-enter-from, .overlay-fade-leave-to { opacity: 0 }

.modal-scale-enter-active, .modal-scale-leave-active { transition: all .18s cubic-bezier(.2,.9,.2,1) }
.modal-scale-enter-from { transform: translateY(8px) scale(.98); opacity: 0 }
.modal-scale-enter-to { transform: translateY(0) scale(1); opacity: 1 }
.modal-scale-leave-to { transform: translateY(8px) scale(.98); opacity: 0 }

</style>
