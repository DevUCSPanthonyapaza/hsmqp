#!/bin/bash

echo "🌳 EXPLORADOR COMPLETO DEL PROYECTO HSMAQP"
echo "==========================================="
echo ""

# Información básica del proyecto
echo "📋 INFORMACIÓN BÁSICA:"
if [ -f "package.json" ]; then
  echo "Nombre: $(grep '"name"' package.json | head -1 | awk -F: '{ print $2 }' | sed 's/[",]//g' | tr -d ' ')"
  echo "Descripción: $(grep '"description"' package.json | head -1 | awk -F: '{ print $2 }' | sed 's/[",]//g')"
fi
echo "Directorio actual: $(pwd)"
echo ""

# Archivos de configuración
echo "⚙️ ARCHIVOS DE CONFIGURACIÓN:"
ls -la *.json *.js *.ts .env* nuxt.config.* 2>/dev/null | awk '{print "  📄 "$9}'
echo ""

# Buscar archivos Vue específicamente
echo "🎯 ARCHIVOS VUE ENCONTRADOS:"
vue_files=$(find . -name "*.vue" -not -path "*/node_modules/*" -not -path "*/.nuxt/*" 2>/dev/null)
if [ -n "$vue_files" ]; then
  echo "$vue_files" | while read file; do
    echo "  📄 $file"
  done
  vue_count=$(echo "$vue_files" | wc -l)
  echo ""
  echo "  Total archivos Vue: $vue_count"
else
  echo "  No se encontraron archivos .vue"
fi
echo ""

# Estructura de directorios principales
echo "📁 ESTRUCTURA PRINCIPAL:"
for dir in pages components composables plugins middleware server utils assets public layouts; do
  if [ -d "$dir" ]; then
    file_count=$(find "$dir" -type f -not -path "*/node_modules/*" -not -path "*/.nuxt/*" 2>/dev/null | wc -l)
    echo "  📂 $dir/ ($file_count archivos)"
    
    # Mostrar primeros archivos de cada directorio
    find "$dir" -type f -not -path "*/node_modules/*" -not -path "*/.nuxt/*" 2>/dev/null | head -5 | while read file; do
      filename=$(basename "$file")
      echo "    📄 $filename"
    done
    echo ""
  fi
done

# Archivos del servidor (resumen)
echo "🔧 ARCHIVOS DEL SERVIDOR (server/):"
if [ -d "server" ]; then
  server_files=$(find server -name "*.ts" -not -path "*/node_modules/*" 2>/dev/null | wc -l)
  echo "  Total archivos TypeScript: $server_files"
  find server -name "*.ts" -not -path "*/node_modules/*" 2>/dev/null | head -10 | while read file; do
    echo "  📄 $file"
  done
  if [ "$server_files" -gt 10 ]; then
    echo "  ... y $(($server_files - 10)) archivos más"
  fi
fi
echo ""

# Resumen de tecnologías
echo "🛠️ TECNOLOGÍAS DETECTADAS:"
if [ -f "package.json" ]; then
  grep -E '"@nuxt/|"nuxt"' package.json > /dev/null 2>&1 && echo "  ✅ Nuxt.js framework"
  grep -E '"vue|"@vue/' package.json > /dev/null 2>&1 && echo "  ✅ Vue.js"
  grep -E '"tailwind' package.json > /dev/null 2>&1 && echo "  ✅ Tailwind CSS"
  grep -E '"mysql2"' package.json > /dev/null 2>&1 && echo "  ✅ MySQL2"
fi
echo ""

# Tamaño del proyecto
echo "📊 ESTADÍSTICAS:"
total_files=$(find . -type f -not -path "*/node_modules/*" -not -path "*/.nuxt/*" -not -path "*/.git/*" 2>/dev/null | wc -l)
total_size=$(du -sh . 2>/dev/null | cut -f1)
echo "  Total archivos: $total_files"
echo "  Tamaño total: $total_size"
echo ""

echo "==========================================="
echo "✅ Exploración completada"
