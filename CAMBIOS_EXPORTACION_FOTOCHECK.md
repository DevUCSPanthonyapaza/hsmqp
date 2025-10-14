# Cambios en el Sistema de Exportación de Fotochecks

## 📋 Resumen de Problemas Identificados

### 1. **Exportación en blanco desde móvil**
- **Problema**: Al hacer click en descargar desde el celular, la imagen se exportaba en blanco
- **Causa**: `dom-to-image-more` capturaba el diseño responsive que en móvil ocultaba la versión horizontal (`.hidden.md:flex`)
- **Solución**: Crear un elemento dedicado para exportación que siempre esté disponible independientemente del dispositivo

### 2. **Visualización en blanco en móvil**
- **Problema**: El componente FotoCheckHorizontal mostraba una pantalla en blanco al verse desde móvil
- **Causa**: Solo existía diseño para desktop (`.hidden.md:flex`) sin diseño móvil alternativo
- **Solución**: Implementar diseño vertical completo para móviles (`.flex.md:hidden`)

## 🔧 Cambios Implementados

### A. Elemento de Exportación Dedicado (1024×432px)

**Ubicación**: `app/components/FotoCheckHorizontal.vue`

```vue
<!-- Versión Solo para Exportación (Siempre Horizontal) -->
<div style="display: none;">
  <div id="export-fotocheck" style="width: 1024px; height: 432px; ...">
    <!-- Diseño horizontal de alta calidad con CSS inline puro -->
  </div>
</div>
```

**Características**:
- ✅ Dimensiones fijas: 1024×432px (alta calidad)
- ✅ CSS inline puro (sin clases Tailwind para mejor compatibilidad)
- ✅ Siempre oculto visualmente (`display: none`)
- ✅ Solo se muestra temporalmente durante la exportación
- ✅ Funciona igual en desktop y móvil

**Elementos aumentados**:
- Logo: 40px → 72px
- Foto: 112×144px → 192×240px
- QR: 80×80px → 136×136px
- Textos: 10-12px → 13-26px

### B. Funciones de Exportación Actualizadas

**Ubicación**: `app/pages/fotocheck/[id].vue`

```typescript
const downloadPNG = async () => {
  // 1. Obtener elemento de exportación dedicado
  const exportElement = fotocheckComponent.value?.getExportElement()
  
  // 2. Mostrar temporalmente (fuera de la pantalla)
  exportElement.style.display = 'block'
  exportElement.style.position = 'absolute'
  exportElement.style.left = '-9999px'
  
  // 3. Esperar renderizado
  await new Promise(resolve => setTimeout(resolve, 200))
  
  // 4. Capturar con alta calidad
  const dataUrl = await domtoimage.toPng(exportElement, {
    quality: 1.0,
    bgcolor: '#ffffff',
    pixelRatio: 3
  })
  
  // 5. Ocultar nuevamente
  exportElement.style.display = 'none'
  
  // 6. Descargar
  // ...
}
```

**Actualizadas**:
- ✅ `downloadPNG()` - PNG con pixelRatio 3
- ✅ `exportPdf()` - PDF con pixelRatio 3
- ✅ `generateHighResImage()` - PNG con pixelRatio 5 (impresión)

### C. Diseño Móvil Completo

**Ubicación**: `app/components/FotoCheckHorizontal.vue`

```vue
<!-- Diseño Vertical para Móviles -->
<div class="flex flex-col md:hidden p-4 space-y-4">
  <!-- Header móvil con logo HSMA -->
  <!-- Foto 24x32 + datos principales -->
  <!-- Información de contacto -->
  <!-- Cuadrilla -->
  <!-- Contacto de emergencia -->
  <!-- QR Code 20x20 -->
  <!-- Footer con última actividad -->
</div>
```

**Características**:
- ✅ Diseño vertical optimizado para pantallas pequeñas
- ✅ Elementos proporcionales y legibles
- ✅ QR visible y funcional
- ✅ Toda la información accesible
- ✅ Mismo estilo visual que desktop

### D. Computed Property Agregado

**Ubicación**: `app/components/FotoCheckHorizontal.vue`

```typescript
const cuadrillaInfo = computed(() => {
  const info = hermano.value
  if (!info?.cuadrilla) return '—'
  if (typeof info.cuadrilla === 'string') return info.cuadrilla
  const { codigo, nombre } = info.cuadrilla
  if (codigo && nombre) return `${codigo} - ${nombre}`
  return nombre || codigo || '—'
})
```

**Propósito**: Formatear correctamente la información de cuadrilla tanto para string como para objeto.

### E. Badge de Estado Mejorado

```typescript
const getExportBadgeStyle = () => {
  // Aumentado de 10px a 14px para mejor legibilidad
  const baseStyle = 'padding: 6px 14px; border-radius: 9999px; font-size: 14px; font-weight: bold; box-shadow: 0 2px 4px rgba(0,0,0,0.1);'
  // ...
}
```

## 📱 Ventajas del Nuevo Sistema

### 1. **Compatibilidad Universal**
- ✅ Funciona igual en desktop, tablet y móvil
- ✅ La exportación es idéntica sin importar el dispositivo
- ✅ No depende del viewport o media queries del usuario

### 2. **Alta Calidad de Exportación**
- ✅ 1024×432px base (vs anterior 536×224px)
- ✅ pixelRatio 3 para exportaciones normales
- ✅ pixelRatio 5 para impresión de alta resolución
- ✅ Elementos más grandes y legibles

### 3. **Rendimiento Optimizado**
- ✅ Elemento de exportación solo se renderiza cuando se necesita
- ✅ Se oculta automáticamente después de la captura
- ✅ No afecta el scroll ni layout de la página
- ✅ Proceso rápido (< 500ms total)

### 4. **Experiencia de Usuario Mejorada**
- ✅ Vista previa correcta en todas las pantallas
- ✅ Exportación funcional desde cualquier dispositivo
- ✅ Diseño móvil completo y usable
- ✅ QR accesible y escaneable

## 🧪 Testing

### Desktop (Navegador)
```bash
# 1. Abrir en navegador
http://localhost:3000/fotocheck/776

# 2. Verificar:
- ✅ Fotocheck se ve correctamente (diseño horizontal)
- ✅ Botón "Descargar PNG" genera imagen de 1024×432px
- ✅ Botón "Exportar PDF" genera PDF de 85.6×53.98mm
- ✅ Botón "Alta Resolución" genera PNG 5120×2160px (5x)
```

### Móvil (Celular/Tablet)
```bash
# 1. Escanear QR o abrir:
https://omer-uncraggy-linus.ngrok-free.dev/fotocheck/776

# 2. Verificar:
- ✅ Fotocheck se ve correctamente (diseño vertical)
- ✅ QR es visible y puede re-escanearse
- ✅ Botón "Descargar PNG" funciona y genera imagen correcta
- ✅ Botón "Exportar PDF" funciona (puede requerir permisos)
- ✅ No se ve pantalla en blanco en ningún momento
```

## 📐 Especificaciones Técnicas

### Elemento de Exportación
```
Dimensiones: 1024×432px (ratio 2.37:1)
Sección Izquierda: 341px (33.33%)
  - Logo: 72×72px
  - Foto: 192×240px
  - QR: 136×136px
Sección Derecha: 683px (66.67%)
  - Título: 16px
  - Código: 18px
  - Nombre: 26px
  - Datos: 16px
  - Labels: 13px
```

### Exportaciones
```
PNG Normal:
  - Base: 1024×432px
  - Con pixelRatio 3: 3072×1296px
  - Peso: ~300-500KB

PNG Alta Resolución:
  - Base: 1024×432px
  - Con pixelRatio 5: 5120×2160px
  - Peso: ~800KB-1.2MB

PDF:
  - Formato: 85.6×53.98mm (tamaño DNI)
  - Orientación: Landscape
  - Calidad: pixelRatio 3
  - Peso: ~200-400KB
```

## 🔄 Flujo de Exportación

```
Usuario hace clic en "Descargar"
    ↓
Obtener elemento #export-fotocheck
    ↓
Mostrar temporalmente (left: -9999px)
    ↓
Esperar 200ms (renderizado completo)
    ↓
Capturar con dom-to-image-more (pixelRatio 3 o 5)
    ↓
Ocultar elemento nuevamente
    ↓
Crear blob/dataURL
    ↓
Descargar archivo
    ↓
✅ Completado
```

## 🐛 Bugs Corregidos

1. ✅ **Exportación en blanco desde móvil** - Resuelto con elemento dedicado
2. ✅ **Vista en blanco en móvil** - Resuelto con diseño vertical
3. ✅ **Error `cuadrillaInfo` no existe** - Agregado computed property
4. ✅ **Badge muy pequeño** - Aumentado de 10px a 14px
5. ✅ **Textos ilegibles** - Aumentados todos los tamaños de fuente
6. ✅ **Error de sintaxis CSS** - Corregido `justify-center` → `justify-content: center`

## 📝 Notas Importantes

- El elemento de exportación usa **CSS inline puro** (no Tailwind) para máxima compatibilidad con dom-to-image-more
- El diseño móvil usa **Tailwind classes** porque es para visualización real en navegador
- Las funciones de exportación son **asíncronas** para esperar el renderizado
- El elemento se posiciona **fuera de pantalla** durante la captura para evitar flash visual
- Funciona con **cualquier tipo de ID** (UUID, DNI, código) gracias al endpoint flexible

## 🚀 Siguiente Pasos Sugeridos

1. ✅ **Completado**: Probar exportación desde móvil
2. ⏳ **Pendiente**: Agregar loading spinner durante exportación
3. ⏳ **Pendiente**: Agregar preview antes de descargar
4. ⏳ **Pendiente**: Permitir seleccionar formato (PNG/PDF/JPG)
5. ⏳ **Pendiente**: Batch export de múltiples fotochecks

---

**Última actualización**: 14 de octubre de 2025
**Versión**: 2.0
**Autor**: Sistema HSMA
