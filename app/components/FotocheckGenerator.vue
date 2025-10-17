<template>
  <div ref="exportElement" class="fotocheck-container">
    <div class="card">
      <div class="sidebar">
        <img src="/img/logo-hsma-simple.png" alt="Logo HSMA" class="sidebar-logo" />
        <p class="sidebar-text">CULTO, APOSTOLADO Y CARIDAD</p>
      </div>

      <div class="main-content">
        <div class="header">
          <img src="/img/logo-cuadrilla-escudo.png" alt="Escudo Cuadrilla" class="header-logo" />
          <div class="photo-wrapper">
            <img :src="hermanoData.foto || '/img/avatar_default.png'" alt="Foto del Hermano" class="photo" />
          </div>
        </div>

        <div class="cuadrilla-section">
          <div class="cuadrilla-circle">
            <p class="cuadrilla-prefix">CDR.</p>
            <p class="cuadrilla-number">{{ hermanoData.cuadrilla || '00' }}</p>
          </div>
        </div>

        <div class="name-section">
          <h1 class="name-full">{{ hermanoData.nombres || 'NOMBRES Y APELLIDOS' }}</h1>
        </div>

        <div class="title-bar">
          <p class="title-text">{{ hermanoData.tipoHermano || 'TIPO DE HERMANO' }}</p>
        </div>

        <div class="footer">
          <div class="footer-left">
            <p class="label">CÓDIGO:</p>
            <p class="code">{{ hermanoData.codigo || 'HSMA00000000' }}</p>
            <div class="qr-wrapper">
              <img v-if="qrDataUrl" :src="qrDataUrl" alt="Código QR" class="qr-code" />
            </div>
          </div>
          <div class="footer-right">
            <img src="/img/logo-hsma-escudo.png" alt="Logo HSMA Final" class="footer-logo" />
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, defineProps, defineExpose } from 'vue'
import html2canvas from 'html2canvas'
import jsPDF from 'jspdf'
import QRCode from 'qrcode'

// 1. Recibir los datos del hermano desde el componente padre
const props = defineProps({
  hermanoData: {
    type: Object,
    required: true,
  }
})

const exportElement = ref(null)
const qrDataUrl = ref('')

// 2. Generar el QR Code cuando el componente se monta
onMounted(async () => {
  if (props.hermanoData.codigo) {
    try {
      qrDataUrl.value = await QRCode.toDataURL(props.hermanoData.codigo, {
        errorCorrectionLevel: 'H',
        margin: 1,
        width: 200,
      })
    } catch (err) {
      console.error('Error generando QR Code:', err)
    }
  }
})

// 3. Crear las funciones de exportación
const exportToPNG = async () => {
  if (!exportElement.value) return;
  try {
    const canvas = await html2canvas(exportElement.value, {
      scale: 3, // Aumenta la escala para mayor resolución
      useCORS: true,
      backgroundColor: null,
    });
    const link = document.createElement('a');
    link.download = `fotocheck-${props.hermanoData.codigo}.png`;
    link.href = canvas.toDataURL('image/png', 1.0);
    link.click();
  } catch (error) {
    console.error('Error generando PNG:', error);
    alert('No se pudo generar la imagen PNG.');
  }
}

const exportToPDF = async () => {
  if (!exportElement.value) return;
  try {
    const canvas = await html2canvas(exportElement.value, {
      scale: 4, // Mayor escala para calidad de impresión PDF
      useCORS: true,
    });
    const imgData = canvas.toDataURL('image/png');

    // Tamaño de carnet CR80 en mm
    const cardWidth = 85.6;
    const cardHeight = 53.98;

    const pdf = new jsPDF({
      orientation: 'portrait',
      unit: 'mm',
      format: [cardWidth, cardHeight]
    });
    
    pdf.addImage(imgData, 'PNG', 0, 0, cardWidth, cardHeight);
    pdf.save(`fotocheck-${props.hermanoData.codigo}.pdf`);
  } catch (error) {
    console.error('Error generando PDF:', error);
    alert('No se pudo generar el archivo PDF.');
  }
}

// 4. Exponer las funciones para que el padre pueda llamarlas
defineExpose({
  exportToPNG,
  exportToPDF
})
</script>

<style scoped>
/* Copiamos los estilos del diseño vertical aquí */
.fotocheck-container {
  width: 100%;
  max-width: 340px;
  margin: auto;
  aspect-ratio: 53.98 / 85.6;
  font-family: 'Arial', sans-serif;
}
.card {
  width: 100%; height: 100%; background-color: white; display: flex;
  position: relative; border-radius: 0.75rem; overflow: hidden;
  box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
}
.sidebar {
  width: 12%; height: 100%; background-color: #442e61; display: flex;
  flex-direction: column; align-items: center; justify-content: space-between;
  padding: 5% 0; color: white;
}
.sidebar-logo { width: 80%; height: auto; }
.sidebar-text {
  writing-mode: vertical-rl; transform: rotate(180deg); font-size: 2.5cqw;
  font-weight: bold; letter-spacing: 1px; white-space: nowrap;
}
.main-content {
  width: 88%; padding: 4%; display: flex; flex-direction: column;
}
.header {
  display: flex; justify-content: space-between; align-items: flex-start;
  height: 25%;
}
.header-logo { width: 35%; height: auto; }
.photo-wrapper { width: 45%; aspect-ratio: 1 / 1.1; border: 3px solid #E9D5FF; }
.photo { width: 100%; height: 100%; object-fit: cover; }
.cuadrilla-section { display: flex; margin-top: -10%; margin-bottom: 2%; }
.cuadrilla-circle {
  background-color: #442e61; color: white; border-radius: 9999px;
  width: 20%; aspect-ratio: 1 / 1; display: flex; flex-direction: column;
  align-items: center; justify-content: center; border: 3px solid white;
  box-shadow: 0 0 10px rgba(0,0,0,0.2);
}
.cuadrilla-prefix { font-size: 2cqw; line-height: 1; }
.cuadrilla-number { font-size: 5cqw; font-weight: bold; line-height: 1; }
.name-section { text-align: left; margin-bottom: 2%; color: #374151; }
.name-full {
  font-size: 6cqw; font-weight: bold; line-height: 1; text-transform: uppercase;
}
.title-bar { background-color: #442e61; color: white; padding: 2% 4%; margin-bottom: 4%; }
.title-text { font-size: 4cqw; font-weight: bold; text-transform: uppercase; }
.footer { display: flex; justify-content: space-between; align-items: flex-end; flex-grow: 1; }
.footer-left { width: 50%; }
.label { font-size: 2.5cqw; font-weight: bold; color: #6b7280; }
.code { font-size: 3.5cqw; font-weight: bold; color: #374151; font-family: monospace; }
.qr-wrapper { width: 80%; aspect-ratio: 1 / 1; margin-top: 5%; }
.qr-code { width: 100%; height: 100%; }
.footer-right { width: 40%; }
.footer-logo { width: 100%; height: auto; }
</style>