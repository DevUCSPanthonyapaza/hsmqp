#!/bin/bash

# Script para probar QR localmente con ngrok
# Uso: npm run dev:ngrok

echo "🚀 Iniciando servidor de desarrollo con ngrok..."
echo ""
echo "📝 INSTRUCCIONES:"
echo "   1. Este script iniciará el servidor Nuxt en el puerto 3000"
echo "   2. Luego expondrá el servidor a través de ngrok"
echo "   3. Copia la URL de ngrok (https://xxxxx.ngrok-free.app)"
echo "   4. Actualiza el archivo .env:"
echo "      NUXT_PUBLIC_BASE_URL=https://xxxxx.ngrok-free.app"
echo "   5. Reinicia el servidor (Ctrl+C y vuelve a ejecutar)"
echo "   6. Los códigos QR ahora apuntarán a la URL de ngrok"
echo "   7. Escanea el QR desde tu celular para probar"
echo ""
echo "⚠️  IMPORTANTE: Para producción, cambiar a:"
echo "   NUXT_PUBLIC_BASE_URL=https://hsmaqp.com"
echo ""
echo "=================================================="
echo ""

# Verificar si ngrok está instalado
if ! command -v ngrok &> /dev/null
then
    echo "❌ ngrok no está instalado"
    echo "   Instalando ngrok..."
    npm install -g ngrok
fi

# Iniciar servidor Nuxt en background
echo "▶️  Iniciando Nuxt..."
npm run dev &
NUXT_PID=$!

# Esperar a que Nuxt inicie
echo "⏳ Esperando a que Nuxt esté listo..."
sleep 5

# Iniciar ngrok
echo ""
echo "🌐 Iniciando túnel ngrok..."
echo "   Presiona Ctrl+C para detener ambos servicios"
echo ""
ngrok http 3000

# Al cerrar ngrok, también cerrar Nuxt
kill $NUXT_PID
