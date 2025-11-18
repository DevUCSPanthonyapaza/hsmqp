#!/bin/bash

# Script para probar la integración de los endpoints

BASE_URL="http://localhost:3000"

echo "========================================="
echo "PRUEBAS DE INTEGRACIÓN - SISTEMA HSMA"
echo "========================================="
echo ""

# Colores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Función para hacer pruebas
test_endpoint() {
    local method=$1
    local endpoint=$2
    local data=$3
    local description=$4
    
    echo -e "${YELLOW}Probando:${NC} $description"
    echo "  Endpoint: $method $BASE_URL$endpoint"
    
    if [ "$method" = "GET" ]; then
        response=$(curl -s -w "\n%{http_code}" "$BASE_URL$endpoint")
    else
        response=$(curl -s -w "\n%{http_code}" -X "$method" \
            -H "Content-Type: application/json" \
            -d "$data" \
            "$BASE_URL$endpoint")
    fi
    
    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')
    
    if [ "$http_code" = "200" ] || [ "$http_code" = "201" ]; then
        echo -e "  ${GREEN}✓ SUCCESS${NC} (HTTP $http_code)"
        echo "  Response: $(echo $body | jq -c '.' 2>/dev/null || echo $body | head -c 100)"
    else
        echo -e "  ${RED}✗ FAILED${NC} (HTTP $http_code)"
        echo "  Response: $(echo $body | jq -c '.' 2>/dev/null || echo $body)"
    fi
    echo ""
}

# ========================================
# 1. PRUEBAS DE SOLICITUDES DE EGRESOS
# ========================================
echo -e "${YELLOW}===== 1. SOLICITUDES DE EGRESOS =====${NC}"
echo ""

test_endpoint "GET" "/api/egresos/solicitudes" "" \
    "Listar solicitudes de egresos"

test_endpoint "GET" "/api/egresos/solicitudes?estado=pendiente" "" \
    "Filtrar solicitudes pendientes"

# ========================================
# 2. PRUEBAS DE SALONES
# ========================================
echo -e "${YELLOW}===== 2. SALONES =====${NC}"
echo ""

test_endpoint "GET" "/api/eventos/salones" "" \
    "Listar todos los salones"

test_endpoint "GET" "/api/eventos/salones?disponible=true" "" \
    "Listar salones disponibles"

# ========================================
# 3. PRUEBAS DE INVENTARIO
# ========================================
echo -e "${YELLOW}===== 3. MOVIMIENTOS DE INVENTARIO =====${NC}"
echo ""

test_endpoint "GET" "/api/inventario/movimientos/pendientes" "" \
    "Listar movimientos pendientes de aprobación"

test_endpoint "GET" "/api/inventario/movimientos/pendientes?estado=aprobado" "" \
    "Listar movimientos aprobados"

# ========================================
# 4. PRUEBAS DE EVENTOS
# ========================================
echo -e "${YELLOW}===== 4. EVENTOS =====${NC}"
echo ""

test_endpoint "GET" "/api/eventos" "" \
    "Listar eventos"

test_endpoint "GET" "/api/eventos?limit=5" "" \
    "Listar eventos (límite 5)"

# ========================================
# 5. PRUEBAS DE BASE DE DATOS
# ========================================
echo -e "${YELLOW}===== 5. VERIFICACIÓN DE BASE DE DATOS =====${NC}"
echo ""

echo "Verificando tablas en la base de datos..."
mysql -u hsmaqp -p3JZ0c738fKg6u9mQ0fbhgMSo0 hsmaqp -e "
SELECT 
    'egreso_solicitudes' as tabla,
    COUNT(*) as registros
FROM egreso_solicitudes
UNION ALL
SELECT 
    'salones' as tabla,
    COUNT(*) as registros
FROM salones
UNION ALL
SELECT 
    'notificaciones' as tabla,
    COUNT(*) as registros
FROM notificaciones
UNION ALL
SELECT 
    'inventario_movimientos' as tabla,
    COUNT(*) as registros
FROM inventario_movimientos;
" 2>/dev/null

echo ""
echo "========================================="
echo "PRUEBAS COMPLETADAS"
echo "========================================="
