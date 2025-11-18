<template>
  <div class="fotocheck-generator">
    <h1>Diseñador de Fotocheck</h1>
    <p>Sube las imágenes y personaliza tu diseño</p>
    
    <div class="container">
      <!-- Controles Básicos -->
      <div class="controls-panel">
        <h2>Controles</h2>
        
        <!-- Subir Foto de Perfil -->
        <div class="control-group">
          <label>📸 Foto de Perfil:</label>
          <input type="file" @change="cargarFoto" accept="image/*" />
        </div>

        <!-- Subir Fondo -->
        <div class="control-group">
          <label>🎨 Imagen de Fondo:</label>
          <input type="file" @change="cargarFondo" accept="image/*" />
        </div>

        <!-- Acciones -->
        <div class="actions">
          <button @click="generarFotocheck" class="btn-primary">🔄 Generar Fotocheck</button>
          <button @click="descargarImagen" class="btn-secondary">💾 Descargar</button>
          <button @click="reiniciar" class="btn-outline">🔄 Reiniciar</button>
        </div>

        <!-- Información de Debug -->
        <div class="debug-info">
          <h3>💡 Para Programadores:</h3>
          <p>Modifica el método <code>diseñarFotocheck()</code> para personalizar el diseño.</p>
          <p>Usa Fabric.js para crear formas, texto y efectos.</p>
        </div>
      </div>

      <!-- Vista Previa -->
      <div class="preview-panel">
        <h3>Vista Previa</h3>
        <div class="canvas-container">
          <canvas ref="canvas" :width="dimensiones.ancho" :height="dimensiones.alto"></canvas>
        </div>
        <p class="dimensiones-info">
          Tamaño: {{ dimensiones.anchoCm }}cm × {{ dimensiones.altoCm }}cm 
          ({{ dimensiones.ancho }}×{{ dimensiones.alto }}px)
        </p>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FotocheckGenerator',
  data() {
    return {
      // Dimensiones del fotocheck (5.5x8.5cm a 300 DPI)
      dimensiones: {
        anchoCm: 5.5,
        altoCm: 8.5,
        dpi: 150,
        ancho: 0,
        alto: 0
      },
      // Datos personales (puedes cambiarlos en el código)
      datos: {
        nombre: 'Juan Pérez',
        cargo: 'Desarrollador Senior',
        empresa: 'Mi Empresa S.A.',
        idEmpleado: 'EMP-2024-001'
      },
      // Imágenes
      fotoPerfil: null,
      fondoUrl: null,
      // Canvas y Fabric
      canvas: null,
      fabric: null,
      elementosCargados: false
    }
  },
  async mounted() {
    this.calcularDimensiones();
    if (process.client) {
      await this.inicializarComponente();
    }
  },
  methods: {
    // ========== CONFIGURACIÓN BÁSICA ==========
    async cargarFabric() {
      try {
        const fabricModule = await import('fabric');
        this.fabric = fabricModule.default || fabricModule;
        console.log('✅ Fabric.js cargado');
      } catch (error) {
        console.error('❌ Error cargando Fabric.js:', error);
      }
    },

    calcularDimensiones() {
      const CM_A_PIXELES = this.dimensiones.dpi / 2.54;
      this.dimensiones.ancho = Math.round(this.dimensiones.anchoCm * CM_A_PIXELES);
      this.dimensiones.alto = Math.round(this.dimensiones.altoCm * CM_A_PIXELES);
    },

    async inicializarComponente() {
      await this.cargarFabric();
      this.inicializarCanvas();
      // No generar fotocheck automáticamente, esperar a que el usuario cargue imágenes
      this.elementosCargados = true;
    },

    inicializarCanvas() {
      if (!this.fabric) return;
      
      this.canvas = new this.fabric.Canvas(this.$refs.canvas, {
        backgroundColor: '#ffffff',
        width: this.dimensiones.ancho,
        height: this.dimensiones.alto
      });
      
      // Agregar elementos básicos inmediatamente
      this.crearMisElementosPersonalizados();
    },

    // ========== CARGA DE IMÁGENES ==========
    async cargarFoto(event) {
      const file = event.target.files[0];
      if (file) {
        this.fotoPerfil = await this.fileToDataURL(file);
        this.actualizarFotocheck();
      }
    },

    async cargarFondo(event) {
      const file = event.target.files[0];
      if (file) {
        this.fondoUrl = await this.fileToDataURL(file);
        this.actualizarFotocheck();
      }
    },

    fileToDataURL(file) {
      return new Promise((resolve, reject) => {
        const reader = new FileReader();
        reader.onload = (e) => resolve(e.target.result);
        reader.onerror = (error) => reject(error);
        reader.readAsDataURL(file);
      });
    },

    // ========== DISEÑO DEL FOTOCHECK ==========
    async actualizarFotocheck() {
      if (!this.fabric || !this.canvas) return;
      
      // Limpiar solo elementos dinámicos (fondo y foto)
      this.limpiarElementosDinamicos();
      
      // Reconstruir en el orden correcto
      await this.diseñarFotocheck();
    },

    limpiarElementosDinamicos() {
      const objetos = this.canvas.getObjects();
      objetos.forEach(obj => {
        // Eliminar solo fondos y fotos, mantener elementos personalizados
        if (obj.type === 'image' || (obj.type === 'rect' && obj.isFondo)) {
          this.canvas.remove(obj);
        }
      });
    },

    async diseñarFotocheck() {
      const ancho = this.dimensiones.ancho;
      const alto = this.dimensiones.alto;

      console.log('🎨 Iniciando diseño del fotocheck...');

      // 1. FONDO - debe ir PRIMERO (más atrás)
      await this.crearFondo();

      // 2. ELEMENTOS PERSONALIZADOS - van después del fondo
      if (!this.elementosCargados) {
        this.crearMisElementosPersonalizados();
        this.elementosCargados = true;
      }

      // 3. OVERLAY - va sobre los elementos pero debajo de la foto
      this.crearOverlay();

      if (this.fotoPerfil) {
        // 4. FOTO DE PERFIL - va sobre todo
        await this.crearFotoPerfil();   
      }

      this.verificarOrden();
      this.canvas.renderAll(); // Forzar re-renderizado
    },

    // ========== MÉTODOS DE DISEÑO ==========
    async crearFondo() {
      if (this.fondoUrl) {
        await this.crearFondoImagen();
      } else {
        this.crearFondoGradiente();
      }
    },

    async crearFondoImagen() {
      return new Promise((resolve) => {
        const img = new Image();
        img.onload = () => {
          console.log('🖼️ Imagen de fondo cargada:', img.width, 'x', img.height);
          
          const fabricImg = new this.fabric.Image(img);
          
          // Calcular escala para modo COVER
          const escalaX = this.dimensiones.ancho / fabricImg.width;
          const escalaY = this.dimensiones.alto / fabricImg.height;
          const escala = Math.max(escalaX, escalaY);
          
          fabricImg.set({
            scaleX: escala,
            scaleY: escala,
            left: (this.dimensiones.ancho - fabricImg.width * escala) / 2,
            top: (this.dimensiones.alto - fabricImg.height * escala) / 2,
            selectable: false,
            evented: false,
            lockMovementX: true,
            lockMovementY: true,
            lockRotation: true,
            lockScalingX: true,
            lockScalingY: true,
            isFondo: true // Marcar como fondo para poder identificarlo después
          });
          
          // AGREGAR AL PRINCIPIO - esto es clave
          this.canvas.insertAt(0, fabricImg);
          
          console.log('✅ Fondo agregado en posición 0');
          resolve(fabricImg);
        };
        
        img.onerror = () => {
          console.error('❌ Error cargando imagen de fondo');
          resolve(null);
        };
        
        img.src = this.fondoUrl;
      });
    },

    crearFondoGradiente() {
      const gradiente = new this.fabric.Rect({
        left: 0,
        top: 0,
        width: this.dimensiones.ancho,
        height: this.dimensiones.alto,
        fill: new this.fabric.Gradient({
          type: 'linear',
          coords: { x1: 0, y1: 0, x2: 0, y2: this.dimensiones.alto },
          colorStops: [
            { offset: 0, color: '#2c3e50' },
            { offset: 1, color: '#3498db' }
          ]
        }),
        selectable: false,
        evented: false,
        isFondo: true
      });
      
      this.canvas.insertAt(0, gradiente);
    },

    crearOverlay() {
      const overlay = new this.fabric.Rect({
        left: 0,
        top: 0,
        width: this.dimensiones.ancho,
        height: this.dimensiones.alto,
        fill: new this.fabric.Gradient({
          type: 'linear',
          coords: { 
            x1: 0,
            y1: 0,
            x2: 0,
            y2: this.dimensiones.alto
          },
          colorStops: [
            { offset: 0, color: 'rgba(43,20, 47, 0.08)' },
            { offset: 0.5, color: 'rgba(43,20, 47, 0.20)' },
            { offset: 1, color: 'rgba(43,20, 47, 0.85)' }
          ]
        }),
        selectable: false,
        evented: false
      });
      
      this.canvas.add(overlay);
    },

    async crearFotoPerfil() {
      return new Promise((resolve) => {
        this.fabric.Image.fromURL(this.fotoPerfil, (img) => {
          // 📐 Dimensiones estándar DNI Perú
          const configFoto = {
            anchoCm: 3.0,
            altoCm: 4.0,  
            posYDesdeArriba: 1.5,
            esquinasRedondeadas: 0.2,
            grosorMarco: 0.08,
            colorMarco: '#ffffff'
          };

          const anchoFoto = this.cmAPixeles(configFoto.anchoCm);
          const altoFoto = this.cmAPixeles(configFoto.altoCm);
          const posX = (this.dimensiones.ancho - anchoFoto) / 2;
          const posY = this.cmAPixeles(configFoto.posYDesdeArriba);

          const escalaAncho = anchoFoto / img.width;
          const escalaAlto = altoFoto / img.height;
          const escala = Math.max(escalaAncho, escalaAlto);

          img.set({
            left: posX,
            top: posY,
            scaleX: escala,
            scaleY: escala,
            originX: 'left',
            originY: 'top',
            selectable: false,
            lockMovementX: true,
            lockMovementY: true
          });

          // ✂️ Máscara rectangular
          const mascara = new this.fabric.Rect({
            left: posX,
            top: posY,
            width: anchoFoto,
            height: altoFoto,
            rx: this.cmAPixeles(configFoto.esquinasRedondeadas),
            ry: this.cmAPixeles(configFoto.esquinasRedondeadas),
            fill: 'transparent',
            stroke: configFoto.colorMarco,
            strokeWidth: this.cmAPixeles(configFoto.grosorMarco),
            selectable: false,
            evented: false
          });

          // 🎯 Aplicar clip path para recortar la imagen
          img.clipPath = new this.fabric.Rect({
            left: posX,
            top: posY,
            width: anchoFoto,
            height: altoFoto,
            rx: this.cmAPixeles(configFoto.esquinasRedondeadas),
            ry: this.cmAPixeles(configFoto.esquinasRedondeadas)
          });

          this.canvas.add(img);
          this.canvas.add(mascara);
          
          console.log('✅ Foto DNI agregada');
          resolve();
        });
      });
    },
    
    // ========== MÉTODOS AUXILIARES ==========
    cmAPixeles(cm) {
      return Math.round(cm * (this.dimensiones.dpi / 2.54));
    },

    verificarOrden() {
      const objetos = this.canvas.getObjects();
      console.log('📋 Orden actual de objetos:');
      objetos.forEach((obj, index) => {
        let tipo = obj.type;
        if (obj.isFondo) tipo += ' (FONDO)';
        console.log(`${index}: ${tipo}`);
      });
    },

    // ========== Mi propio diseño ==========
    crearMisElementosPersonalizados() {
      console.log('🎨 Creando elementos personalizados...');
      
      // Rectángulo lateral izquierdo
      const rect = new this.fabric.Rect({
        left: 0,
        top: 0,
        width: 50,
        height: this.dimensiones.alto,
        fill: '#8a0bd2',
        stroke: '#8a0bd2',
        strokeWidth: 0,
        selectable: false,
        evented: false
      });

      // Rectángulo inferior
      const rect2 = new this.fabric.Rect({
        left: 0,
        top: (this.dimensiones.alto * 3 / 4) - 50,
        width: this.dimensiones.ancho,
        height: 50,
        fill: '#8a0bd2',
        stroke: '#8a0bd2',
        strokeWidth: 0,
        selectable: false,
        evented: false
      });
      
      // Círculo
      const circle = new this.fabric.Circle({
        left: 300,
        top: 150,
        radius: 50,
        fill: '#9b59b6',
        selectable: false,
        evented: false
      });
      
      // Texto Nombre
      const textNombre = new this.fabric.Text('Gonzalo Quiroz', {
        text: 'Gonzalo Quiroz'.toUpperCase(), 
        left: this.dimensiones.ancho * 2 / 8,
        top: this.dimensiones.alto * 3 / 8,
        fontSize: 45,
        fontWeight: 'bold',
        fill: '#ffffff',
        selectable: false,
        evented: false
      });
      
      const txtMayus = 'HNO. CARGADOR';
      // Texto Categoria principal
      const textCategoria = new this.fabric.Text(txtMayus, {
        text: txtMayus.toUpperCase(),
        left: this.dimensiones.ancho * 2 / 8,
        top: this.dimensiones.alto * 5 / 8 + 25,
        fontSize: 24,
        fontWeight: 'bold',
        fill: '#ffffff',
        selectable: false,
        evented: false
      });
      
      // Texto Codigo
      const textCodigo = new this.fabric.Text('Código: Hsm72537499A', {
        left: this.dimensiones.ancho * 1 / 8 + 15,
        top: this.dimensiones.alto * 6 / 8 + 5,
        fontSize: 24,
        fontWeight: 'bold',
        fill: '#ffffff',
        selectable: false,
        evented: false
      });

      // Texto Descripcion de la Hermandad
      const textDescripcion = new this.fabric.Text('CULTO, APOSTOLADO Y CARIDAD', {
        fontWeight: 'bold',
        left: 10,
        top: this.dimensiones.alto - 10,
        fontSize: 24,
        angle: -90,
        fill: '#ffffff',
        selectable: false,
        evented: false
      });
      
      // Agregar todos los elementos
      this.canvas.add(rect);
      this.canvas.add(rect2);
      this.canvas.add(circle);
      this.canvas.add(textNombre);
      this.canvas.add(textCategoria);
      this.canvas.add(textCodigo);
      this.canvas.add(textDescripcion);
      
      console.log('✅ Elementos personalizados agregados');
    },

    // ========== ACCIONES PRINCIPALES ==========
    generarFotocheck() {
      if (!this.fabric) return;
      
      this.canvas.clear();
      this.canvas.backgroundColor = '#ffffff';
      this.elementosCargados = false; // Resetear flag
      this.diseñarFotocheck();
    },

    descargarImagen() {
      if (!this.canvas) return;
      
      const dataURL = this.canvas.toDataURL({
        format: 'png',
        quality: 1
      });

      const link = document.createElement('a');
      link.download = `fotocheck-${this.datos.nombre}.png`;
      link.href = dataURL;
      link.click();
    },

    reiniciar() {
      this.fotoPerfil = null;
      this.fondoUrl = null;
      this.elementosCargados = false;
      if (this.canvas) {
        this.canvas.clear();
        this.crearMisElementosPersonalizados(); // Volver a crear elementos base
      }
    }
  }
}
</script>

<!-- Los estilos se mantienen igual -->

<style scoped>
.fotocheck-generator {
  padding: 20px;
  font-family: 'Arial', sans-serif;
  max-width: 1200px;
  margin: 0 auto;
}

.fotocheck-generator h1 {
  text-align: center;
  color: #2c3e50;
  margin-bottom: 10px;
}

.fotocheck-generator > p {
  text-align: center;
  color: #7f8c8d;
  margin-bottom: 30px;
}

.container {
  display: grid;
  grid-template-columns: 300px 1fr;
  gap: 30px;
}

.controls-panel {
  background: #f8f9fa;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.controls-panel h2 {
  color: #2c3e50;
  margin-bottom: 20px;
  border-bottom: 2px solid #3498db;
  padding-bottom: 10px;
}

.control-group {
  margin-bottom: 20px;
}

.control-group label {
  display: block;
  margin-bottom: 8px;
  font-weight: bold;
  color: #2c3e50;
}

.control-group input {
  width: 100%;
  padding: 10px;
  border: 2px solid #bdc3c7;
  border-radius: 5px;
  font-size: 14px;
  transition: border-color 0.3s;
}

.control-group input:focus {
  border-color: #3498db;
  outline: none;
}

.actions {
  margin-top: 30px;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.btn-primary, .btn-secondary, .btn-outline {
  padding: 12px;
  border: none;
  border-radius: 5px;
  font-size: 14px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s;
}

.btn-primary {
  background: #3498db;
  color: white;
}

.btn-primary:hover {
  background: #2980b9;
}

.btn-secondary {
  background: #95a5a6;
  color: white;
}

.btn-secondary:hover {
  background: #7f8c8d;
}

.btn-outline {
  background: transparent;
  color: #3498db;
  border: 2px solid #3498db;
}

.btn-outline:hover {
  background: #3498db;
  color: white;
}

.debug-info {
  margin-top: 30px;
  padding: 15px;
  background: #e8f4fc;
  border-radius: 5px;
  border-left: 4px solid #3498db;
}

.debug-info h3 {
  color: #2c3e50;
  margin-bottom: 10px;
}

.debug-info p {
  color: #34495e;
  font-size: 12px;
  margin-bottom: 8px;
  line-height: 1.4;
}

.debug-info code {
  background: #2c3e50;
  color: #ecf0f1;
  padding: 2px 6px;
  border-radius: 3px;
  font-family: 'Courier New', monospace;
}

.preview-panel {
  text-align: center;
}

.preview-panel h3 {
  color: #2c3e50;
  margin-bottom: 20px;
}

.canvas-container {
  border: 2px solid #bdc3c7;
  border-radius: 10px;
  padding: 15px;
  background: #ecf0f1;
  display: inline-block;
  margin-bottom: 15px;
}

.dimensiones-info {
  font-size: 12px;
  color: #7f8c8d;
  margin-top: 10px;
}

canvas {
  border: 1px solid #95a5a6;
  border-radius: 5px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  max-width: 100%;
  height: auto;
}
</style>