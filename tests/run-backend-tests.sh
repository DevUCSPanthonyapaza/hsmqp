#!/bin/bash

# Script para ejecutar tests del backend de secretaría
# Usa NVM para cargar Node.js

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Iniciando Testing del Módulo de Secretaría${NC}"
echo ""

# Cargar NVM
echo -e "${YELLOW}📦 Cargando NVM...${NC}"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Verificar que NVM está cargado
if ! command -v nvm &> /dev/null; then
    echo -e "${RED}❌ Error: NVM no está disponible${NC}"
    exit 1
fi

# Usar versión default de Node
echo -e "${YELLOW}📦 Configurando Node.js...${NC}"
nvm use default
echo -e "${GREEN}✅ Node $(node --version)${NC}"
echo ""

# Verificar que el servidor está corriendo
echo -e "${YELLOW}🔍 Verificando que el servidor Nuxt esté corriendo...${NC}"

MAX_ATTEMPTS=30
ATTEMPT=0
SERVER_READY=false

while [ $ATTEMPT -lt $MAX_ATTEMPTS ]; do
    if curl -s http://localhost:3000 > /dev/null 2>&1; then
        SERVER_READY=true
        break
    fi
    
    ATTEMPT=$((ATTEMPT + 1))
    echo -e "${YELLOW}   Intento $ATTEMPT/$MAX_ATTEMPTS - Esperando servidor...${NC}"
    sleep 2
done

if [ "$SERVER_READY" = false ]; then
    echo -e "${RED}❌ Error: El servidor no está disponible después de $MAX_ATTEMPTS intentos${NC}"
    echo -e "${YELLOW}💡 Por favor, ejecuta en otra terminal: npm run dev${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Servidor Nuxt está corriendo en http://localhost:3000${NC}"
echo ""

# Ejecutar tests
echo -e "${BLUE}🧪 Ejecutando tests del backend...${NC}"
echo ""

node tests/secretaria-backend-test.mjs

# Capturar código de salida
EXIT_CODE=$?

echo ""
if [ $EXIT_CODE -eq 0 ]; then
    echo -e "${GREEN}✅ Testing completado exitosamente${NC}"
else
    echo -e "${RED}❌ Testing falló con código: $EXIT_CODE${NC}"
fi

exit $EXIT_CODE
