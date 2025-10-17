<template>
  <div>
    <!-- Versión Principal para la Web (Responsive) -->
    <div class="web-version">
      <div
        class="fotocheck-card w-full max-w-2xl min-h-64 border-2 border-purple-300 rounded-xl shadow-lg bg-white overflow-hidden transition-all duration-300"
        role="region"
        aria-label="Fotocheck del hermano"
      >
        <!-- Diseño Horizontal para Desktop -->
        <div class="hidden md:flex h-full">
          <!-- Sección Izquierda - Identificación Visual -->
          <div class="w-2/6 flex flex-col items-center justify-between p-4 bg-gradient-to-b from-purple-50 to-white">
            
            <!-- Logo HSMA -->
            <div class="w-16 h-16 flex items-center justify-center mb-2">
              <div class="w-14 h-14 bg-gradient-to-br from-purple-600 to-purple-800 rounded-full flex items-center justify-center shadow-md">
                <span class="text-white font-bold text-xs tracking-wide">HSMA</span>
              </div>
            </div>

            <!-- Foto del Hermano -->
            <div class="relative">
              <div class="w-32 h-40 border-2 border-purple-500 rounded-lg overflow-hidden shadow-md bg-white" style="border-width: 3px">
                <img 
                  v-if="photoSrc && photoSrc !== fallbackAvatar" 
                  :src="photoSrc" 
                  :alt="'Foto de ' + displayName" 
                  class="w-full h-full object-cover"
                  @error="onPhotoError"
                />
                <div v-else class="w-full h-full flex flex-col items-center justify-center bg-gray-100">
                  <div class="text-3xl text-gray-400 mb-2">👤</div>
                  <div class="text-xs text-gray-500 font-medium text-center px-2">SIN FOTO<br>DISPONIBLE</div>
                </div>
              </div>
              <!-- Badge de Estado -->
              <div class="absolute -top-2 -right-2">
                <span :class="['estado-badge', estadoClass]" :title="'Estado: ' + estadoLabel">
                  {{ estadoLabel }}
                </span>
              </div>
            </div>

            <!-- Código QR -->
            <div class="flex flex-col items-center mt-2">
              <div class="w-24 h-24 border border-gray-300 rounded-lg bg-white shadow-sm flex items-center justify-center p-1">
                <img 
                  v-if="qrDataUrl" 
                  :src="qrDataUrl" 
                  alt="Código QR del fotocheck" 
                  class="w-full h-full object-contain"
                />
                <div v-else class="w-20 h-20 bg-gray-100 rounded flex items-center justify-center">
                  <div class="text-gray-400 text-xs text-center leading-tight">
                    QR<br>NO<br>DISP.
                  </div>
                </div>
              </div>
              <div class="text-xs text-gray-600 font-medium mt-1">CÓDIGO QR</div>
            </div>
          </div>

          <!-- Sección Derecha - Información -->
          <div class="w-4/6 flex flex-col p-4 relative bg-white">
            
            <!-- Header Institucional -->
            <div class="text-center mb-3 pb-3 border-b border-purple-200">
              <div class="text-xs font-bold text-purple-800 uppercase tracking-wider mb-1">
                HERMANDAD DEL SEÑOR DE LOS MILAGROS
              </div>
              <div class="text-[11px] text-gray-600 font-semibold">
                SISTEMA ADMINISTRATIVO - HSMA
              </div>
            </div>

            <!-- Información Principal -->
            <div class="flex-1 space-y-3">
              
              <!-- Línea 1: Código y Nombre -->
              <div class="flex justify-between items-start">
                <div class="font-mono text-sm text-gray-700">
                  <span class="font-semibold">CÓDIGO:</span> {{ hermano?.codigo || '—' }}
                </div>
              </div>

              <!-- Nombre Completo -->
              <div class="text-lg font-bold text-gray-900 leading-tight border-b border-gray-200 pb-2">
                {{ displayName }}
              </div>

              <!-- Información Básica -->
              <div class="grid grid-cols-2 gap-4 text-sm">
                <div>
                  <div class="text-xs text-gray-500 uppercase font-semibold">DNI</div>
                  <div class="font-mono text-gray-800">{{ hermano?.dni || '—' }}</div>
                </div>
                <div>
                  <div class="text-xs text-gray-500 uppercase font-semibold">EDAD</div>
                  <div class="text-gray-800">{{ edadActual }}</div>
                </div>
              </div>

              <!-- Información de Contacto -->
              <div class="grid grid-cols-2 gap-4 text-sm">
                <div>
                  <div class="text-xs text-gray-500 uppercase font-semibold">TELÉFONO</div>
                  <div class="text-gray-800">{{ hermano?.telefono || '—' }}</div>
                </div>
                <div>
                  <div class="text-xs text-gray-500 uppercase font-semibold">Estado</div>
                  <div class="text-gray-800">{{ hermano?.estado || '—' }}</div>
                </div>
              </div>

              <!-- Cuadrilla -->
              <div class="text-sm">
                <div class="text-xs text-gray-500 uppercase font-semibold">Tipo de Hermano</div>
                <div class="text-gray-800 font-medium uppercase">{{ hermano?.categoria_denominacion || '—' }}</div>
              </div>

              <!-- Contacto de Emergencia -->
              <div class="bg-yellow-50 border border-yellow-200 rounded-lg p-2">
                <div class="text-xs font-semibold text-yellow-800 mb-1">CONTACTO DE EMERGENCIA</div>
                <div class="text-sm text-gray-800 uppercase">Nombre: {{ contactoNombre }}</div>
                <div class="text-sm font-mono text-gray-700 uppercase">Celular: {{ contactoTel }}</div>
              </div>
            </div>

            <!-- Información Secundaria -->
            <div class="mt-3 pt-3 border-t border-gray-200">
              <div class="flex justify-between items-center text-xs">
                <div class="text-gray-600">
                  <span class="font-semibold">ÚLT. ACTIVIDAD:</span> {{ hermano?.ultimaActividad || '—' }}
                </div>
                <div class="text-purple-600 font-semibold">
                  HSMA ID: {{ hermano?.id || '—' }}
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Diseño Vertical para Móviles -->
        <div class="flex flex-col md:hidden p-4 space-y-4">
          <!-- Header Móvil -->
          <div class="text-center pb-3 border-b-2 border-purple-200">
            <div class="w-12 h-12 bg-gradient-to-br from-purple-600 to-purple-800 rounded-full flex items-center justify-center mx-auto mb-2">
              <span class="text-white font-bold text-xs">HSMA</span>
            </div>
            <div class="text-xs font-bold text-purple-800 uppercase tracking-wide">
              HERMANDAD DEL SEÑOR DE LOS MILAGROS
            </div>
            <div class="text-[10px] text-gray-600 font-semibold">
              SISTEMA ADMINISTRATIVO
            </div>
          </div>

          <!-- Foto y Datos Principales -->
          <div class="flex gap-4">
            <!-- Foto -->
            <div class="flex-shrink-0 relative">
              <div class="w-24 h-32 border-2 border-purple-500 rounded-lg overflow-hidden shadow-md">
                <img 
                  v-if="photoSrc && photoSrc !== fallbackAvatar" 
                  :src="photoSrc" 
                  :alt="'Foto de ' + displayName" 
                  class="w-full h-full object-cover"
                  @error="onPhotoError"
                />
                <div v-else class="w-full h-full flex flex-col items-center justify-center bg-gray-100">
                  <div class="text-2xl text-gray-400 mb-1">👤</div>
                  <div class="text-[9px] text-gray-500 font-medium text-center px-1">SIN FOTO</div>
                </div>
              </div>
              <!-- Badge Estado -->
              <div class="absolute -top-1 -right-1">
                <span :class="['estado-badge-mobile', estadoClass]">
                  {{ estadoLabel }}
                </span>
              </div>
            </div>

            <!-- Datos Principales -->
            <div class="flex-1 space-y-2">
              <div class="font-mono text-xs text-gray-700">
                <span class="font-semibold">CÓDIGO:</span> {{ hermano?.codigo || '—' }}
              </div>
              <div class="text-base font-bold text-gray-900 leading-tight">
                {{ displayName }}
              </div>
              <div class="space-y-1 text-xs">
                <div><span class="font-semibold">DNI:</span> {{ hermano?.dni || '—' }}</div>
                <div><span class="font-semibold">EDAD:</span> {{ edadActual }}</div>
              </div>
            </div>
          </div>

          <!-- Información Adicional -->
          <div class="space-y-3 text-sm">
            <div class="grid grid-cols-2 gap-3">
              <div>
                <div class="text-[10px] text-gray-500 uppercase font-semibold">TELÉFONO</div>
                <div class="text-gray-800">{{ hermano?.telefono || '—' }}</div>
              </div>
              <div>
                <div class="text-[10px] text-gray-500 uppercase font-semibold">TIPO</div>
                <div class="text-gray-800">{{ hermano?.tipoHermano || '—' }}</div>
              </div>
            </div>

            <div>
              <div class="text-[10px] text-gray-500 uppercase font-semibold">CUADRILLA</div>
              <div class="text-gray-800 font-medium">{{ cuadrillaInfo }}</div>
            </div>

            <!-- Contacto Emergencia -->
            <div class="bg-yellow-50 border border-yellow-200 rounded-lg p-3">
              <div class="text-[10px] font-semibold text-yellow-800 mb-1">CONTACTO DE EMERGENCIA</div>
              <div class="text-sm text-gray-800 font-medium">{{ contactoNombre }}</div>
              <div class="text-sm font-mono text-gray-700">{{ contactoTel }}</div>
            </div>

            <!-- QR Code -->
            <div class="flex flex-col items-center bg-gray-50 rounded-lg p-3">
              <div class="w-20 h-20 border border-gray-300 rounded bg-white p-1 mb-2">
                <img 
                  v-if="qrDataUrl" 
                  :src="qrDataUrl" 
                  alt="Código QR del fotocheck" 
                  class="w-full h-full object-contain"
                />
                <div v-else class="w-full h-full bg-gray-100 rounded flex items-center justify-center text-[9px] text-gray-400">
                  NO DISP.
                </div>
              </div>
              <div class="text-[10px] text-gray-600 font-medium">CÓDIGO QR</div>
            </div>
          </div>

          <!-- Footer Móvil -->
          <div class="pt-3 border-t border-gray-200 space-y-1 text-[10px]">
            <div class="text-gray-600">
              <span class="font-semibold">ÚLT. ACTIVIDAD:</span> {{ hermano?.ultimaActividad || '—' }}
            </div>
            <div class="text-purple-600 font-semibold">
              HSMA ID: {{ hermano?.id || '—' }}
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Versión Solo para Exportación (Siempre Horizontal) - SOLO CSS PURO -->
    <div style="display: none;">
      <div
        id="export-fotocheck"
        style="width: 1024px; height: 432px; border: 3px solid #a855f7; background-color: #ffffff; overflow: hidden; box-sizing: border-box; font-family: 'Segoe UI', system-ui, sans-serif;"
      >
        <div style="display: flex; height: 100%;">
          <!-- Sección Izquierda - Identificación Visual -->
          <div style="width: 33.33%; display: flex; flex-direction: column; align-items: center; justify-content: space-between; padding: 24px; background: linear-gradient(to bottom, #faf5ff, #ffffff);">
            
            <!-- Logo HSMA -->
            <div style="width: 96px; height: 96px; display: flex; align-items: center; justify-content: center; margin-bottom: 12px;">
              <div style="width: 72px; height: 72px; background: linear-gradient(to bottom right, #7c3aed, #6d28d9); border-radius: 50%; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
                <span style="color: #ffffff; font-weight: bold; font-size: 18px; letter-spacing: 0.05em;">HSMA</span>
              </div>
            </div>

            <!-- Foto del Hermano -->
            <div style="position: relative; margin-bottom: 16px;">
              <div style="width: 192px; height: 240px; border: 4px solid #a855f7; border-radius: 12px; overflow: hidden; background-color: #ffffff; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
                <img 
                  v-if="photoSrc && photoSrc !== fallbackAvatar" 
                  :src="photoSrc" 
                  :alt="'Foto de ' + displayName" 
                  style="width: 100%; height: 100%; object-fit: cover;"
                />
                <div v-else style="width: 100%; height: 100%; display: flex; flex-direction: column; align-items: center; justify-content: center; background-color: #f3f4f6;">
                  <div style="font-size: 48px; color: #9ca3af; margin-bottom: 8px;">👤</div>
                  <div style="font-size: 14px; color: #6b7280; font-weight: 500; text-align: center; padding: 0 8px;">SIN FOTO<br>DISPONIBLE</div>
                </div>
              </div>
              <!-- Badge de Estado -->
              <div style="position: absolute; top: -8px; right: -8px;">
                <span :style="getExportBadgeStyle()">
                  {{ estadoLabel }}
                </span>
              </div>
            </div>

            <!-- Código QR -->
            <div style="display: flex; flex-direction: column; align-items: center;">
              <div style="width: 136px; height: 136px; border: 2px solid #d1d5db; border-radius: 8px; background-color: #ffffff; display: flex; align-items: center; justify-content: center; padding: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.05);">
                <img 
                  v-if="qrDataUrl" 
                  :src="qrDataUrl" 
                  alt="Código QR del fotocheck" 
                  style="width: 100%; height: 100%; object-fit: contain;"
                />
                <div v-else style="width: 100px; height: 100px; background-color: #f3f4f6; border-radius: 4px; display: flex; align-items: center; justify-content: center;">
                  <div style="color: #9ca3af; font-size: 12px; text-align: center; line-height: 1.2;">
                    QR<br>NO<br>DISP.
                  </div>
                </div>
              </div>
              <div style="font-size: 14px; color: #4b5563; font-weight: 600; margin-top: 8px;">CÓDIGO QR</div>
            </div>
          </div>          <!-- Sección Derecha - Información -->
          <div style="width: 66.67%; display: flex; flex-direction: column; padding: 24px; position: relative; background-color: #ffffff;">
            
            <!-- Header Institucional -->
            <div style="text-align: center; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 2px solid #e9d5ff;">
              <div style="font-size: 16px; font-weight: bold; color: #6b21a8; text-transform: uppercase; letter-spacing: 0.1em; margin-bottom: 4px;">
                HERMANDAD DEL SEÑOR DE LOS MILAGROS
              </div>
              <div style="font-size: 13px; color: #4b5563; font-weight: 600;">
                SISTEMA ADMINISTRATIVO - HSMA
              </div>
            </div>

            <!-- Información Principal -->
            <div style="flex: 1; display: flex; flex-direction: column; gap: 14px;">
              
              <!-- Línea 1: Código -->
              <div style="font-family: monospace; font-size: 18px; color: #374151;">
                <span style="font-weight: 700;">CÓDIGO:</span> {{ hermano?.codigo || '—' }}
              </div>

              <!-- Nombre Completo -->
              <div style="font-size: 26px; font-weight: bold; color: #111827; line-height: 1.2; border-bottom: 2px solid #e5e7eb; padding-bottom: 8px;">
                {{ displayName }}
              </div>

              <!-- Información Básica -->
              <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; font-size: 16px;">
                <div>
                  <div style="font-size: 13px; color: #6b7280; text-transform: uppercase; font-weight: 600; margin-bottom: 4px;">DNI</div>
                  <div style="font-family: monospace; color: #1f2937; font-weight: 500;">{{ hermano?.dni || '—' }}</div>
                </div>
                <div>
                  <div style="font-size: 13px; color: #6b7280; text-transform: uppercase; font-weight: 600; margin-bottom: 4px;">EDAD</div>
                  <div style="color: #1f2937; font-weight: 500;">{{ edadActual }}</div>
                </div>
              </div>

              <!-- Información de Contacto -->
              <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; font-size: 16px;">
                <div>
                  <div style="font-size: 13px; color: #6b7280; text-transform: uppercase; font-weight: 600; margin-bottom: 4px;">TELÉFONO</div>
                  <div style="color: #1f2937; font-weight: 500;">{{ hermano?.telefono || '—' }}</div>
                </div>
                <div>
                  <div style="font-size: 13px; color: #6b7280; text-transform: uppercase; font-weight: 600; margin-bottom: 4px;">TIPO</div>
                  <div style="color: #1f2937; font-weight: 500;">{{ hermano?.tipoHermano || '—' }}</div>
                </div>
              </div>

              <!-- Cuadrilla -->
              <div style="font-size: 16px;">
                <div style="font-size: 13px; color: #6b7280; text-transform: uppercase; font-weight: 600; margin-bottom: 4px;">CUADRILLA</div>
                <div style="color: #1f2937; font-weight: 600;">{{ cuadrillaInfo }}</div>
              </div>

              <!-- Contacto de Emergencia -->
              <div style="background-color: #fefce8; border: 2px solid #fde047; border-radius: 8px; padding: 12px;">
                <div style="font-size: 14px; font-weight: 700; color: #854d0e; margin-bottom: 6px;">CONTACTO DE EMERGENCIA</div>
                <div style="font-size: 16px; color: #1f2937; font-weight: 600; margin-bottom: 2px;">{{ contactoNombre }}</div>
                <div style="font-size: 16px; font-family: monospace; color: #374151; font-weight: 500;">{{ contactoTel }}</div>
              </div>
            </div>

            <!-- Información Secundaria -->
            <div style="margin-top: 16px; padding-top: 12px; border-top: 2px solid #e5e7eb;">
              <div style="display: flex; justify-content: space-between; align-items: center; font-size: 13px;">
                <div style="color: #4b5563;">
                  <span style="font-weight: 600;">ÚLT. ACTIVIDAD:</span> {{ hermano?.ultimaActividad || '—' }}
                </div>
                <div style="color: #7c3aed; font-weight: 700;">
                  HSMA ID: {{ hermano?.id || '—' }}
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import QRCode from 'qrcode'

// Definir props correctamente
interface Props {
  hermano?: any
}

const props = withDefaults(defineProps<Props>(), {
  hermano: () => ({})
})

const hermano = computed(() => props.hermano || {})

// Avatar placeholder mejorado
const generateAvatarPlaceholder = (name: string = 'Usuario') => {
  const initials = name.split(' ').map(n => n.charAt(0)).join('').toUpperCase().slice(0, 2)
  const svg = `
    <svg width="150" height="150" xmlns="http://www.w3.org/2000/svg">
      <defs>
        <linearGradient id="gradient" x1="0%" y1="0%" x2="100%" y2="100%">
          <stop offset="0%" stop-color="#4c1d95" />
          <stop offset="100%" stop-color="#7e22ce" />
        </linearGradient>
      </defs>
      <rect width="100%" height="100%" fill="url(#gradient)"/>
      <text x="50%" y="50%" dominant-baseline="middle" text-anchor="middle" 
            fill="white" font-family="Arial, sans-serif" font-size="48" font-weight="bold">
        ${initials}
      </text>
    </svg>
  `
  return `data:image/svg+xml;base64,${btoa(unescape(encodeURIComponent(svg)))}`
}

const displayName = computed(() => {
  const info = hermano.value
  if (!info) return '—'
  const fullName = [info.nombres, info.apellidos].filter(Boolean).join(' ') || info.nombre || '—'
  return fullName.toUpperCase()
})

const edadActual = computed(() => {
  const info = hermano.value
  const f = info?.fechaNacimiento || info?.fecha_nacimiento
  if (!f) return '—'
  try {
    const d = new Date(f)
    const diff = Date.now() - d.getTime()
    const y = Math.floor(diff / (365.25 * 24 * 3600 * 1000))
    return `${y} años`
  } catch {
    return '—'
  }
})

const fotoUrl = computed(() => {
  const info = hermano.value
  if (!info) return null
  
  if (info.pic_user || info.foto) {
    const src = info.pic_user || info.foto
    if (typeof window !== 'undefined' && src?.startsWith('/')) {
      return `${window.location.origin}${src}`
    }
    return src
  }
  return null
})

const fallbackAvatar = generateAvatarPlaceholder(displayName.value)
const photoSrc = ref<string | null>(null)

const resolvePhoto = (value: string | null) => {
  if (value && value.trim().length > 0 && !value.includes('undefined')) {
    return value
  }
  return fallbackAvatar
}

onMounted(() => {
  photoSrc.value = resolvePhoto(fotoUrl.value)
})

watch(fotoUrl, (v) => {
  photoSrc.value = resolvePhoto(v)
})

const onPhotoError = () => {
  console.warn('Error cargando imagen de perfil, usando placeholder')
  photoSrc.value = fallbackAvatar
}

const estadoLabel = computed(() => {
  const info = hermano.value
  const s = (info?.estado || '').toString().toLowerCase()
  const estados: Record<string, string> = {
    'activo': 'ACTIVO',
    'pendiente': 'PENDIENTE',
    'suspend': 'SUSPENDIDO',
    'aspirante': 'ASPIRANTE',
    'inactivo': 'INACTIVO'
  }
  
  for (const [key, value] of Object.entries(estados)) {
    if (s.includes(key)) return value
  }
  return info?.estado || '—'
})

const estadoClass = computed(() => {
  const info = hermano.value
  const s = (info?.estado || '').toString().toLowerCase()
  const clases: Record<string, string> = {
    'activo': 'bg-green-500 text-white',
    'pendiente': 'bg-yellow-500 text-white',
    'suspend': 'bg-red-500 text-white',
    'aspirante': 'bg-blue-500 text-white',
    'inactivo': 'bg-gray-500 text-white'
  }
  
  for (const [key, value] of Object.entries(clases)) {
    if (s.includes(key)) return value
  }
  return 'bg-gray-400 text-white'
})

const contactoNombre = computed(() => {
  const contacto = hermano.value?.contactoEmergencia
  if (!contacto?.nombre) return '—'
  return contacto.parentesco 
    ? `${contacto.nombre} (${contacto.parentesco})`
    : contacto.nombre
})

const contactoTel = computed(() => hermano.value?.contactoEmergencia?.telefono || '—')

const cuadrillaInfo = computed(() => {
  const info = hermano.value
  if (!info?.cuadrilla) return '—'
  if (typeof info.cuadrilla === 'string') return info.cuadrilla
  const { codigo, nombre } = info.cuadrilla
  if (codigo && nombre) return `${codigo} - ${nombre}`
  return nombre || codigo || '—'
})

// Función para obtener estilos del badge según estado (para export con CSS puro)
const getExportBadgeStyle = () => {
  const info = hermano.value
  const s = (info?.estado || '').toString().toLowerCase()
  
  const baseStyle = 'padding: 6px 14px; border-radius: 9999px; font-size: 14px; font-weight: bold; box-shadow: 0 2px 4px rgba(0,0,0,0.1);'
  
  if (s.includes('activo')) return baseStyle + ' background-color: #22c55e; color: #ffffff;'
  if (s.includes('pendiente')) return baseStyle + ' background-color: #eab308; color: #ffffff;'
  if (s.includes('suspend')) return baseStyle + ' background-color: #ef4444; color: #ffffff;'
  if (s.includes('aspirante')) return baseStyle + ' background-color: #3b82f6; color: #ffffff;'
  return baseStyle + ' background-color: #9ca3af; color: #ffffff;'
}

const qrDataUrl = ref<string | null>(null)

onMounted(async () => {
  const info = hermano.value
  if (!info?.id) return
  try {
    // Usar variable de entorno para la URL base
    const config = useRuntimeConfig()
    const baseUrl = config.public.baseUrl || window.location.origin
    const target = `${baseUrl}/fotocheck/${info.id}`
    
    console.log('🔗 QR URL generada:', target)
    
    qrDataUrl.value = await QRCode.toDataURL(target, { 
      margin: 1, 
      width: 160,
      color: {
        dark: '#4c1d95',
        light: '#FFFFFF'
      }
    })
  } catch (e) {
    console.error('Error generando QR:', e)
    qrDataUrl.value = null
  }
})

// Exponer métodos para exportación
defineExpose({
  getExportElement: () => document.getElementById('export-fotocheck')
})
</script>

<style scoped>
.fotocheck-card {
  font-family: 'Segoe UI', system-ui, sans-serif;
}

.estado-badge {
  padding-left: 0.5rem;
  padding-right: 0.5rem;
  padding-top: 0.25rem;
  padding-bottom: 0.25rem;
  border-radius: 9999px;
  font-size: 0.75rem;
  font-weight: bold;
  box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
  transform: rotate(5deg);
}

.estado-badge-mobile {
  padding-left: 0.5rem;
  padding-right: 0.5rem;
  padding-top: 0.25rem;
  padding-bottom: 0.25rem;
  border-radius: 9999px;
  font-size: 0.7rem;
  font-weight: bold;
  box-shadow: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
}

/* Estilos para versión de exportación */
.export-version {
  font-family: 'Segoe UI', system-ui, sans-serif;
}

.export-fotocheck {
  box-sizing: border-box;
}

.export-estado-badge {
  padding-left: 0.4rem;
  padding-right: 0.4rem;
  padding-top: 0.15rem;
  padding-bottom: 0.15rem;
  border-radius: 9999px;
  font-size: 0.65rem;
  font-weight: bold;
}

/* Asegurar que la versión de exportación use estilos específicos */
.export-version * {
  box-sizing: border-box;
}

.export-version .bg-gradient-to-b {
  background: linear-gradient(to bottom, #faf5ff, #ffffff);
}

.export-version .bg-gradient-to-br {
  background: linear-gradient(to bottom right, #7c3aed, #6d28d9);
}

/* Print Styles */
@media print {
  .fotocheck-card {
    box-shadow: none !important;
    border: 2px solid #000 !important;
    height: 53.98mm !important;
    width: 85.6mm !important;
    transform: none !important;
    page-break-inside: avoid;
  }
  
  /* Ocultar diseño móvil en impresión */
  .flex-col {
    display: none !important;
  }
  
  .hidden.md\:flex {
    display: flex !important;
  }
}
</style>