<template>
  <div class="min-h-screen bg-gray-50 py-6 px-4 sm:px-6 lg:px-8">
    <div class="w-full max-w-4xl mx-auto">
      <!-- Título Mejorado -->
      <div class="text-center mb-8">
        <div class="inline-flex items-center justify-center w-16 h-16 bg-gradient-to-br from-purple-600 to-purple-800 rounded-full shadow-lg mb-4">
          <span class="text-white font-bold text-lg">HSMA</span>
        </div>
        <h1 class="text-3xl font-bold text-purple-800 mb-2">Sistema de Fotocheck</h1>
        <p class="text-gray-600 text-lg">Hermandad del Señor de los Milagros</p>
      </div>

      <!-- Contenedor del Fotocheck -->
      <div class="fotocheck-wrapper bg-white rounded-2xl shadow-lg border border-purple-100 p-6 mb-8">
        <div class="fotocheck" id="fotocheck-root">
          <div v-if="loading" class="p-12 text-center">
            <div class="inline-flex items-center justify-center w-16 h-16 bg-purple-100 rounded-full mb-4">
              <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600"></div>
            </div>
            <p class="text-gray-600 font-medium">Cargando información del fotocheck...</p>
          </div>
          <FotoCheckHorizontal v-else-if="hermano" :hermano="hermano" ref="fotocheckComponent" />
          <div v-else class="p-12 text-center text-gray-500">
            <div class="text-5xl mb-4">📋</div>
            <p class="text-lg mb-2">No hay datos disponibles</p>
            <p class="text-sm">No se encontró información para mostrar el fotocheck</p>
          </div>
        </div>
      </div>

      <!-- Botones de Acción Mejorados -->
      <div class="bg-white rounded-2xl shadow-lg border border-purple-100 p-6 mb-8">
        <h2 class="text-xl font-bold text-center text-gray-800 mb-6">Acciones del Fotocheck</h2>
        
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
          <button 
            @click="exportPdf" 
            class="flex flex-col items-center justify-center p-4 bg-purple-50 border-2 border-purple-200 rounded-xl hover:bg-purple-100 hover:border-purple-300 transition-all duration-300 group"
          >
            <span class="text-2xl mb-2 group-hover:scale-110 transition-transform">📄</span>
            <span class="font-semibold text-purple-800">Exportar PDF</span>
            <span class="text-xs text-gray-600 mt-1">Documento PDF</span>
          </button>
          
          <button 
            @click="downloadPNG" 
            class="flex flex-col items-center justify-center p-4 bg-blue-50 border-2 border-blue-200 rounded-xl hover:bg-blue-100 hover:border-blue-300 transition-all duration-300 group"
          >
            <span class="text-2xl mb-2 group-hover:scale-110 transition-transform">🖼️</span>
            <span class="font-semibold text-blue-800">Descargar PNG</span>
            <span class="text-xs text-gray-600 mt-1">Imagen PNG</span>
          </button>
          
          <button 
            @click="printDNI" 
            class="flex flex-col items-center justify-center p-4 bg-green-50 border-2 border-green-200 rounded-xl hover:bg-green-100 hover:border-green-300 transition-all duration-300 group"
          >
            <span class="text-2xl mb-2 group-hover:scale-110 transition-transform">🖨️</span>
            <span class="font-semibold text-green-800">Imprimir (DNI)</span>
            <span class="text-xs text-gray-600 mt-1">Formato carnet</span>
          </button>
          
          <button 
            @click="generateHighResImage" 
            class="flex flex-col items-center justify-center p-4 bg-orange-50 border-2 border-orange-200 rounded-xl hover:bg-orange-100 hover:border-orange-300 transition-all duration-300 group"
          >
            <span class="text-2xl mb-2 group-hover:scale-110 transition-transform">📸</span>
            <span class="font-semibold text-orange-800">Alta Resolución</span>
            <span class="text-xs text-gray-600 mt-1">Máxima calidad</span>
          </button>
        </div>
        
        <div class="text-center">
          <div class="inline-flex items-center bg-gray-100 rounded-full px-4 py-2">
            <span class="w-2 h-2 bg-green-500 rounded-full mr-2 animate-pulse"></span>
            <span class="text-sm text-gray-600 font-medium">Sistema HSMA - Prueba local de fotocheck</span>
          </div>
        </div>
      </div>

      <!-- Scanner QR Mejorado -->
      <div class="bg-white rounded-2xl shadow-lg border border-purple-100 p-6">
        <h3 class="text-xl font-bold text-center text-gray-800 mb-4">Escanear Código QR</h3>
        <p class="text-gray-600 text-center mb-6">Utilice el escáner QR para acceder rápidamente a la información de cualquier fotocheck</p>
        <div class="max-w-md mx-auto">
          <QRCameraScanner @decoded="onDecoded" />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import FotoCheckHorizontal from '@/components/FotoCheckHorizontal.vue'
import QRCameraScanner from '@/components/QRCameraScanner.vue'
import domtoimage from 'dom-to-image-more'
import jsPDF from 'jspdf'

const route = useRoute()
const hermano = ref<any>(null)
const loading = ref<boolean>(false)
const fotocheckComponent = ref<InstanceType<typeof FotoCheckHorizontal>>()

// 📥 CAMBIO: Datos mock para prueba visual - remover cuando se conecte a BD
const loadMockData = () => {
  hermano.value = {
    id: '1',
    codigo: 'HSM-12121212-A',
    nombre: 'JUAN PÉREZ GARCÍA',
    dni: '12121212',
    telefono: '+51 999 888 777',
    fechaNacimiento: '1979-05-15',
    estado: 'activo',
    tipo: 'Hermano Activo',
    cuadrilla: {
      codigo: 'CDR-15',
      nombre: 'Portadores - Turno Nocturno'
    },
    contactoEmergencia: {
      nombre: 'María Pérez',
      parentesco: 'Esposa', 
      telefono: '+51 999 888 666'
    },
    sacramentos: {
      bautizo: true,
      comunion: true,
      confirmacion: true
    },
    observacion: 'Puntual en actividades mensuales',
    ultimaActividad: {
      fecha: '2024-10-15',
      descripcion: 'Procesión Virgen'
    },
    foto: null
  }
}

const load = async () => {
  const rawId = route.params.id
  const id = rawId == null ? '' : String(rawId)

  if (!id) {
    console.warn('fotocheck: no id in route params, falling back to mock')
    loadMockData()
    return
  }

  loading.value = true
  console.debug('fotocheck: loading id=', id)
  try {
    const res = await fetch(`/api/colegiados/${encodeURIComponent(id)}`)
    if (!res.ok) {
      console.warn('fotocheck: API responded with status', res.status)
      loadMockData()
      return
    }
    const json = await res.json()
    console.debug('fotocheck: api response', json)
    if (json && json.success && json.data) {
      const payload = json.data
      const auth = payload.auth || {}
      const data = payload.data || {}
      const estado = payload.estado || {}
      const asign = (payload.asignaciones && payload.asignaciones.length) ? payload.asignaciones[0] : null
      const contacto = (payload.familia && payload.familia.length) ? payload.familia[0] : null

      // resolve foto URL absolute if needed
      const fotoPath = data.pic_user || auth.pic_user || null
      const fotoUrl = fotoPath && fotoPath.startsWith('/') ? `${window.location.origin}${fotoPath}` : fotoPath

      const ultimaAct = estado?.ultima_fecha_pago ? `${new Date(estado.ultima_fecha_pago).toLocaleDateString('es-ES')}${estado?.concepto ? ' - ' + estado.concepto : ''}` : null

      hermano.value = {
        id: auth.id || data.colegiado_id || id,
        codigo: data.codigo || auth.codigo || null,
        nombres: data.nombres || auth.nombres || null,
        apellidos: data.apellidos || auth.apellidos || null,
        nombre: [data.nombres || auth.nombres, data.apellidos || auth.apellidos].filter(Boolean).join(' '),
        dni: data.dni || auth.dni || null,
        telefono: data.telefono || data.celular || auth.telefono || null,
        foto: fotoUrl,
        pic_user: fotoUrl,
        fechaNacimiento: data.fecha_nacimiento || data.fechaNacimiento || null,
        estado: (auth.active === 1 || auth.active === true) ? 'activo' : (estado?.estado || auth.estado || null),
        cuadrilla: asign ? { codigo: asign.cuadrilla_nombre || asign.cuadrilla_id, nombre: asign.cuadrilla_nombre } : null,
        contactoEmergencia: contacto ? { nombre: contacto.nombre, parentesco: contacto.parentesco, telefono: contacto.telefono } : null,
        sacramentos: data.informacionReligiosa || data.informacion_religiosa || {},
        observacion: data.observaciones || payload.observaciones || null,
        ultimaActividad: ultimaAct
      }
    } else {
      console.warn('fotocheck: API returned no data or unsuccessful; using mock')
      loadMockData()
    }
  } catch (error) {
    console.error('Error loading data:', error)
    loadMockData()
  } finally {
    loading.value = false
  }
}

onMounted(load)
// watch for changes to the route param (useful when navigating programmatically)
watch(() => route.params.id, () => {
  load()
})

const downloadPNG = async () => {
  if (!hermano.value) {
    alert('No hay datos para descargar')
    return
  }
  
  try {
    // Obtener el elemento de exportación del componente
    const exportElement = fotocheckComponent.value?.getExportElement()
    if (!exportElement) {
      console.error('No se encontró el elemento de exportación')
      alert('Error: No se pudo generar la imagen')
      return
    }

    // Mostrar temporalmente el elemento
    exportElement.style.display = 'block'
    exportElement.style.position = 'absolute'
    exportElement.style.left = '-9999px'
    
    // Esperar a que se renderice
    await new Promise(resolve => setTimeout(resolve, 200))

    // Generar imagen con dom-to-image-more usando pixelRatio para mejor calidad
    const dataUrl = await domtoimage.toPng(exportElement, {
      quality: 1.0,
      bgcolor: '#ffffff',
      pixelRatio: 3  // Multiplica la resolución sin usar transform
    })

    // Ocultar el elemento nuevamente
    exportElement.style.display = 'none'

    const a = document.createElement('a')
    a.href = dataUrl
    a.download = `fotocheck_${hermano.value.codigo || hermano.value.id}.png`
    document.body.appendChild(a)
    a.click()
    document.body.removeChild(a)
    
  } catch (error) {
    console.error('Error generating PNG:', error)
    alert('Error generando imagen PNG: ' + (error as Error).message)
  }
}

const exportPdf = async () => {
  if (!hermano.value) {
    alert('No hay datos para exportar')
    return
  }
  
  try {
    // Obtener el elemento de exportación del componente
    const exportElement = fotocheckComponent.value?.getExportElement()
    if (!exportElement) {
      console.error('No se encontró el elemento de exportación')
      alert('Error: No se pudo generar el PDF')
      return
    }

    // Mostrar temporalmente el elemento
    exportElement.style.display = 'block'
    exportElement.style.position = 'absolute'
    exportElement.style.left = '-9999px'
    
    // Esperar a que se renderice
    await new Promise(resolve => setTimeout(resolve, 200))

    // Generar imagen con dom-to-image-more usando pixelRatio
    const dataUrl = await domtoimage.toPng(exportElement, {
      quality: 1.0,
      bgcolor: '#ffffff',
      pixelRatio: 3  // Multiplica la resolución sin usar transform
    })

    // Ocultar el elemento nuevamente
    exportElement.style.display = 'none'

    // Tamaño DNI estándar en mm (85.6 x 53.98)
    const pdf = new jsPDF({ 
      unit: 'mm', 
      format: [85.6, 53.98],
      orientation: 'landscape'
    })
    
    pdf.addImage(dataUrl, 'PNG', 0, 0, 85.6, 53.98)
    const fileName = `fotocheck_${hermano.value.codigo || hermano.value.id}.pdf`
    pdf.save(fileName)
  } catch (error) {
    console.error('exportPdf error', error)
    alert('Error generando PDF: ' + (error as Error).message)
  }
}

const printDNI = () => {
  // 🖨️ CAMBIO: Aplicar estilos de impresión específicos
  const printStyles = `
    @media print {
      body * {
        visibility: hidden;
      }
      #fotocheck-root, #fotocheck-root * {
        visibility: visible;
      }
      #fotocheck-root {
        position: absolute;
        left: 0;
        top: 0;
        width: 85.6mm;
        height: 53.98mm;
      }
    }
  `
  
  const styleSheet = document.createElement("style")
  styleSheet.innerText = printStyles
  document.head.appendChild(styleSheet)
  
  window.print()
  
  // Limpiar después de imprimir
  setTimeout(() => {
    document.head.removeChild(styleSheet)
  }, 1000)
}

const generateHighResImage = async () => {
  if (!hermano.value) {
    alert('No hay datos')
    return
  }
  
  try {
    // Obtener el elemento de exportación del componente
    const exportElement = fotocheckComponent.value?.getExportElement()
    if (!exportElement) {
      console.error('No se encontró el elemento de exportación')
      alert('Error: No se pudo generar la imagen de alta resolución')
      return
    }

    // Mostrar temporalmente el elemento
    exportElement.style.display = 'block'
    exportElement.style.position = 'absolute'
    exportElement.style.left = '-9999px'
    
    // Esperar a que se renderice
    await new Promise(resolve => setTimeout(resolve, 200))

    // Generar imagen de alta resolución con pixelRatio 5
    const dataUrl = await domtoimage.toPng(exportElement, {
      quality: 1.0,
      bgcolor: '#ffffff',
      pixelRatio: 5  // Alta resolución para impresión
    })

    // Ocultar el elemento nuevamente
    exportElement.style.display = 'none'

    const a = document.createElement('a')
    a.href = dataUrl
    a.download = `fotocheck_highres_${hermano.value.codigo || hermano.value.id}.png`
    document.body.appendChild(a)
    a.click()
    document.body.removeChild(a)
  } catch (error) {
    console.error('generateHighResImage error', error)
    alert('Error generando imagen de alta resolución: ' + (error as Error).message)
  }
}

const onDecoded = (text: string) => {
  try {
    if (text.startsWith('http')) {
      window.open(text, '_blank')
    } else if (text.includes('/fotocheck/')) {
      const parts = text.split('/fotocheck/')
      const id = parts[1]
      if (id) window.location.href = `/fotocheck/${id}`
    } else {
      window.location.href = `/fotocheck/${text}`
    }
  } catch (error) {
    console.error('onDecoded error', error)
  }
}
</script>

<style scoped>
/* Estilos de impresión mejorados */
@media print {
  body {
    margin: 0;
    padding: 0;
    background: white !important;
  }
  
  .fotocheck-wrapper {
    box-shadow: none !important;
    border: none !important;
    padding: 0 !important;
  }
}
</style>