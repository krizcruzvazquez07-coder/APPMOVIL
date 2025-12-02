#!/bin/bash
# Script de Verificación - Base de Datos Patitas Perdidas
# Ejecutar: bash verify_setup.sh

echo "🔍 Verificando configuración de Base de Datos..."
echo ""

# Colores
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

CHECKS_PASSED=0
CHECKS_FAILED=0

# Función para verificar archivos
check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✅${NC} Existe: $1"
        ((CHECKS_PASSED++))
    else
        echo -e "${RED}❌${NC} NO existe: $1"
        ((CHECKS_FAILED++))
    fi
}

# Función para verificar directorios
check_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✅${NC} Existe: $1"
        ((CHECKS_PASSED++))
    else
        echo -e "${RED}❌${NC} NO existe: $1"
        ((CHECKS_FAILED++))
    fi
}

echo "=== MODELOS ==="
check_file "lib/models/user_model.dart"
check_file "lib/models/pet_model.dart"
check_file "lib/models/report_model.dart"
check_file "lib/models/models.dart"

echo ""
echo "=== DATABASE ==="
check_file "lib/database/database_helper.dart"

echo ""
echo "=== REPOSITORIOS ==="
check_file "lib/repositories/user_repository.dart"
check_file "lib/repositories/pet_repository.dart"
check_file "lib/repositories/report_repository.dart"
check_file "lib/repositories/repositories.dart"

echo ""
echo "=== SERVICIOS ==="
check_file "lib/services/session_service.dart"

echo ""
echo "=== EJEMPLOS ==="
check_file "lib/examples/database_examples.dart"

echo ""
echo "=== VISTAS ACTUALIZADAS ==="
check_file "lib/views/register_view.dart"
check_file "lib/views/add_pet_view.dart"
check_file "lib/views/reports_view.dart"

echo ""
echo "=== DOCUMENTACIÓN ==="
check_file "DATABASE_DOCUMENTATION.md"
check_file "INTEGRATION_GUIDE.md"
check_file "IMPLEMENTATION_CHECKLIST.md"
check_file "QUICK_START.md"
check_file "SUMMARY.md"
check_file "TROUBLESHOOTING.md"
check_file "VALIDATION.md"
check_file "INDEX.md"
check_file "00_LEEME_PRIMERO.md"

echo ""
echo "=== CONFIGURACIÓN ==="
check_file "pubspec.yaml"

echo ""
echo "=== VERIFICACIÓN DE pubspec.yaml ==="
if grep -q "sqflite" pubspec.yaml; then
    echo -e "${GREEN}✅${NC} sqflite en pubspec.yaml"
    ((CHECKS_PASSED++))
else
    echo -e "${RED}❌${NC} sqflite NO en pubspec.yaml"
    ((CHECKS_FAILED++))
fi

if grep -q "path:" pubspec.yaml; then
    echo -e "${GREEN}✅${NC} path en pubspec.yaml"
    ((CHECKS_PASSED++))
else
    echo -e "${RED}❌${NC} path NO en pubspec.yaml"
    ((CHECKS_FAILED++))
fi

echo ""
echo "╔════════════════════════════════════════╗"
echo "║          RESULTADO DE VERIFICACIÓN     ║"
echo "╠════════════════════════════════════════╣"
echo -e "║ ${GREEN}✅ Pasadas: $CHECKS_PASSED${NC}"
echo -e "║ ${RED}❌ Fallidas: $CHECKS_FAILED${NC}"
echo "╚════════════════════════════════════════╝"

echo ""

if [ $CHECKS_FAILED -eq 0 ]; then
    echo -e "${GREEN}✨ TODO ESTÁ CORRECTAMENTE CONFIGURADO ✨${NC}"
    echo ""
    echo "Próximos pasos:"
    echo "1. flutter pub get"
    echo "2. Actualizar routes.dart (ver ROUTES_UPDATE.dart)"
    echo "3. flutter run"
    exit 0
else
    echo -e "${RED}⚠️  HAY PROBLEMAS A RESOLVER${NC}"
    echo ""
    echo "Revisa que todos los archivos existan."
    echo "Ver: 00_LEEME_PRIMERO.md"
    exit 1
fi
