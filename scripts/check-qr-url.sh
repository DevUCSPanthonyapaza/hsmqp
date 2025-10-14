#!/bin/bash

# Script para verificar qué URL está usando el sistema para los QR

echo "=================================="
echo "🔍 Verificador de URL de QR"
echo "=================================="
echo ""

# Leer el archivo .env
if [ -f .env ]; then
    BASE_URL=$(grep NUXT_PUBLIC_BASE_URL .env | cut -d '=' -f2)
    
    if [ -z "$BASE_URL" ]; then
        echo "⚠️  NUXT_PUBLIC_BASE_URL no está configurada en .env"
        echo "   Se usará: http://localhost:3000 (por defecto)"
        BASE_URL="http://localhost:3000"
    else
        echo "✅ URL Base configurada:"
        echo "   $BASE_URL"
    fi
    
    echo ""
    echo "📱 Los QR apuntarán a:"
    echo "   $BASE_URL/fotocheck/[ID]"
    echo ""
    
    # Verificar si es localhost
    if [[ $BASE_URL == *"localhost"* ]]; then
        echo "⚠️  ADVERTENCIA: Estás usando localhost"
        echo "   El QR NO funcionará desde tu celular"
        echo ""
        echo "💡 Para probar desde celular:"
        echo "   1. Ejecuta: npm run dev:ngrok"
        echo "   2. Copia la URL de ngrok"
        echo "   3. Actualiza NUXT_PUBLIC_BASE_URL en .env"
        echo "   4. Reinicia el servidor"
    elif [[ $BASE_URL == *"ngrok"* ]]; then
        echo "✅ Usando ngrok - El QR funcionará desde celular"
    elif [[ $BASE_URL == *"hsmaqp.com"* ]]; then
        echo "✅ Usando dominio de producción"
    fi
    
else
    echo "❌ Archivo .env no encontrado"
fi

echo ""
echo "=================================="
