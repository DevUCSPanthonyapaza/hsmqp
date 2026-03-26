#!/bin/bash

# ============================================
# SCRIPT DE EJECUCIÓN DE LIMPIEZA PRODUCCIÓN
# ============================================

# Configuración
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SQL_FILE="${SCRIPT_DIR}/limpiar_produccion.sql"
LOG_FILE="${SCRIPT_DIR}/limpieza_$(date +%Y%m%d_%H%M%S).log"

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Función para imprimir mensajes
print_message() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[ADVERTENCIA]${NC} $1"
}

# Verificar que el archivo SQL existe
if [ ! -f "$SQL_FILE" ]; then
    print_error "Archivo SQL no encontrado: $SQL_FILE"
    exit 1
fi

# Mostrar advertencia
echo "================================================"
print_warning "ESTÁS A PUNTO DE LIMPIAR LA BASE DE DATOS DE PRODUCCIÓN"
echo "================================================"
echo "Este proceso eliminará:"
echo "- Todos los documentos y transacciones"
echo "- Logs de auditoría"
echo "- Datos de colegiados"
echo "- Eventos y reservas"
echo "- Ingresos/egresos"
echo "- Inventario"
echo ""
echo "Se mantendrán:"
echo "- Usuarios y roles"
echo "- Configuraciones"
echo "- Tablas maestras/catálogos"
echo "================================================"

# Confirmar ejecución
read -p "¿Continuar con la limpieza? (sí/no): " -r respuesta
if [[ ! $respuesta =~ ^[Ss][IiÍí]?$ ]]; then
    print_message "Operación cancelada por el usuario."
    exit 0
fi

# Solicitar credenciales de producción
echo ""
print_message "Ingresa las credenciales de la base de datos de producción:"
read -p "Host [localhost]: " DB_HOST
DB_HOST=${DB_HOST:-localhost}

read -p "Puerto [3306]: " DB_PORT
DB_PORT=${DB_PORT:-3306}

read -p "Usuario [root]: " DB_USER
DB_USER=${DB_USER:-root}

read -s -p "Contraseña: " DB_PASS
echo ""

read -p "Base de datos [hsmaqp]: " DB_NAME
DB_NAME=${DB_NAME:-hsmaqp}

# Ejecutar limpieza
print_message "Iniciando limpieza de producción..."

# Registrar inicio
echo "=== INICIO DE LIMPIEZA: $(date) ===" > "$LOG_FILE"
echo "Base de datos: $DB_NAME" >> "$LOG_FILE"
echo "Host: $DB_HOST" >> "$LOG_FILE"
echo "Usuario: $DB_USER" >> "$LOG_FILE"

# Ejecutar SQL
mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" < "$SQL_FILE" 2>> "$LOG_FILE"

# Verificar resultado
if [ $? -eq 0 ]; then
    print_message "✅ Limpieza completada exitosamente"
    echo "=== LIMPIEZA COMPLETADA: $(date) ===" >> "$LOG_FILE"
else
    print_error "❌ Error durante la limpieza"
    echo "=== ERROR EN LIMPIEZA: $(date) ===" >> "$LOG_FILE"
    echo "Revisa el archivo de log: $LOG_FILE"
    exit 1
fi

# Verificar resultados
print_message "Verificando resultados..."
mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" -e "
SELECT 'RESUMEN POST-LIMPIEZA' AS titulo;
SELECT '----------------------' AS separador;
SELECT 
    COUNT(*) AS total_tablas,
    SUM(CASE WHEN TABLE_ROWS > 0 THEN 1 ELSE 0 END) AS tablas_con_datos,
    SUM(TABLE_ROWS) AS total_registros
FROM information_schema.TABLES 
WHERE TABLE_SCHEMA = '$DB_NAME' 
    AND TABLE_TYPE = 'BASE TABLE';

SELECT 'Tablas con datos restantes:' AS mensaje;
SELECT 
    TABLE_NAME,
    TABLE_ROWS
FROM information_schema.TABLES 
WHERE TABLE_SCHEMA = '$DB_NAME'
    AND TABLE_TYPE = 'BASE TABLE'
    AND TABLE_ROWS > 0
ORDER BY TABLE_ROWS DESC;
" 2>> "$LOG_FILE"

print_message "✅ Proceso finalizado"
print_message "📋 Log guardado en: $LOG_FILE"