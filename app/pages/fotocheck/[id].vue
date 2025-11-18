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

    <!-- Botones Flotantes Centrados (Lado Derecho) -->
    <div class="fixed bottom-8 right-8 z-50 flex flex-col gap-3">
      <!-- Descargar Ficha de Registro -->
      <button 
        @click="descargarFichaRegistro" 
        class="flex items-center gap-3 px-6 py-4 bg-gradient-to-r from-blue-600 to-blue-700 text-white font-semibold rounded-full shadow-2xl hover:shadow-blue-500/50 hover:scale-105 transform transition-all duration-200 group"
        title="Descargar Ficha de Registro"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
        </svg>
        <span class="whitespace-nowrap">Descargar Ficha</span>
      </button>

      <!-- Nuevo Pago -->
      <button 
        @click="$router.push({ path: '/ingresos/nuevo', query: { hermano_dni: hermano?.dni } })" 
        class="flex items-center gap-3 px-6 py-4 bg-gradient-to-r from-green-600 to-green-700 text-white font-semibold rounded-full shadow-2xl hover:shadow-green-500/50 hover:scale-105 transform transition-all duration-200 group"
        title="Registrar Nuevo Pago"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
        </svg>
        <span class="whitespace-nowrap">Nuevo Pago</span>
      </button>

      <!-- Salir -->
      <button 
        @click="$router.push('/hermanos')" 
        class="flex items-center gap-3 px-6 py-4 bg-gradient-to-r from-gray-600 to-gray-700 text-white font-semibold rounded-full shadow-2xl hover:shadow-gray-500/50 hover:scale-105 transform transition-all duration-200 group"
        title="Volver a Hermanos"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
        </svg>
        <span class="whitespace-nowrap">Salir</span>
      </button>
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
    // 🔄 CAMBIO: Usar endpoint de hermanos que usa colegiado_data
    const res = await fetch(`/api/hermanos/${encodeURIComponent(id)}`)
    if (!res.ok) {
      console.warn('fotocheck: API responded with status', res.status)
      loadMockData()
      return
    }
    const json = await res.json()
    console.debug('fotocheck: api response', json)
    if (json && json.success && json.data) {
      const hermanoData = json.data

      // Resolver foto URL absoluta si es necesario
      const fotoPath = hermanoData.pic_user || hermanoData.foto || null
      const fotoUrl = fotoPath && fotoPath.startsWith('/') ? `${window.location.origin}${fotoPath}` : fotoPath

      // Obtener cuadrilla principal
      const cuadrillaInfo = hermanoData.cuadrillas && hermanoData.cuadrillas.length > 0 
        ? { codigo: hermanoData.cuadrillas[0].numero || hermanoData.cuadrillas[0].id, nombre: hermanoData.cuadrillas[0].nombre }
        : null

      hermano.value = {
        id: hermanoData.colegiado_id || hermanoData.id || id,
        codigo: hermanoData.codigo || '',
        nombres: hermanoData.nombres || '',
        apellidos: hermanoData.apellidos || '',
        nombre: hermanoData.nombre || `${hermanoData.nombres || ''} ${hermanoData.apellidos || ''}`.trim(),
        dni: hermanoData.dni || '',
        telefono: hermanoData.telefono || hermanoData.celular || '',
        foto: fotoUrl,
        pic_user: fotoUrl,
        fechaNacimiento: hermanoData.fecha_nacimiento || null,
        estado: hermanoData.habilitado === 1 ? 'activo' : (hermanoData.estado || 'inactivo'),
        tipo: hermanoData.categorias && hermanoData.categorias.length > 0 ? hermanoData.categorias[0].nombre : 'Hermano Activo',
        cuadrilla: cuadrillaInfo,
        categoria_denominacion: hermanoData.categorias && hermanoData.categorias.length > 0 ? hermanoData.categorias[0].denominacion : null,
        contactoEmergencia: {
          nombre: hermanoData.contacto_emergencia_nombre || hermanoData.contactoEmergencia?.nombre || 'No especificado',
          parentesco: hermanoData.parentesco_emergencia || hermanoData.contactoEmergencia?.parentesco || '',
          telefono: hermanoData.telefono_emergencia || hermanoData.contactoEmergencia?.telefono || 'No especificado'
        },
        sacramentos: hermanoData.sacramentos || {},
        observacion: hermanoData.observaciones || null,
        ultimaActividad: hermanoData.updated_at ? new Date(hermanoData.updated_at).toLocaleDateString('es-ES') : null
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

const descargarFichaRegistro = async () => {
  try {
    if (!hermano.value?.id) {
      alert('No se encontró información del hermano')
      return
    }

    // Obtener documentos del hermano
    const response: any = await $fetch(`/api/hermanos/${hermano.value.id}/documentos`)
    
    if (response.success && response.data && response.data.ficha_registro) {
      const ficha = response.data.ficha_registro
      const url = ficha.url || ficha.ruta_archivo
      
      if (url) {
        // Abrir en nueva ventana para descargar
        window.open(url, '_blank')
      } else {
        alert('No se encontró la URL de la ficha de registro')
      }
    } else {
      alert('No se encontró la ficha de registro para este hermano')
    }
  } catch (error: any) {
    console.error('Error al descargar ficha:', error)
    alert('Error al descargar la ficha de registro: ' + (error.message || 'Error desconocido'))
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