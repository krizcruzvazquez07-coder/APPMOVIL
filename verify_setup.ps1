# Script de Verificación - Base de Datos Patitas Perdidas
# Para Windows PowerShell
# Ejecutar: powershell -ExecutionPolicy Bypass -File verify_setup.ps1

Write-Host "`n🔍 Verificando configuración de Base de Datos..." -ForegroundColor Cyan
Write-Host ""

$CHECKS_PASSED = 0
$CHECKS_FAILED = 0

# Función para verificar archivos
function Check-File {
    param([string]$FilePath)
    if (Test-Path $FilePath -PathType Leaf) {
        Write-Host "✅ Existe: $FilePath" -ForegroundColor Green
        $script:CHECKS_PASSED++
    } else {
        Write-Host "❌ NO existe: $FilePath" -ForegroundColor Red
        $script:CHECKS_FAILED++
    }
}

# Función para verificar directorios
function Check-Directory {
    param([string]$DirPath)
    if (Test-Path $DirPath -PathType Container) {
        Write-Host "✅ Existe: $DirPath" -ForegroundColor Green
        $script:CHECKS_PASSED++
    } else {
        Write-Host "❌ NO existe: $DirPath" -ForegroundColor Red
        $script:CHECKS_FAILED++
    }
}

Write-Host "=== MODELOS ===" -ForegroundColor Yellow
Check-File "lib/models/user_model.dart"
Check-File "lib/models/pet_model.dart"
Check-File "lib/models/report_model.dart"
Check-File "lib/models/models.dart"

Write-Host ""
Write-Host "=== DATABASE ===" -ForegroundColor Yellow
Check-File "lib/database/database_helper.dart"

Write-Host ""
Write-Host "=== REPOSITORIOS ===" -ForegroundColor Yellow
Check-File "lib/repositories/user_repository.dart"
Check-File "lib/repositories/pet_repository.dart"
Check-File "lib/repositories/report_repository.dart"
Check-File "lib/repositories/repositories.dart"

Write-Host ""
Write-Host "=== SERVICIOS ===" -ForegroundColor Yellow
Check-File "lib/services/session_service.dart"

Write-Host ""
Write-Host "=== EJEMPLOS ===" -ForegroundColor Yellow
Check-File "lib/examples/database_examples.dart"

Write-Host ""
Write-Host "=== VISTAS ACTUALIZADAS ===" -ForegroundColor Yellow
Check-File "lib/views/register_view.dart"
Check-File "lib/views/add_pet_view.dart"
Check-File "lib/views/reports_view.dart"

Write-Host ""
Write-Host "=== DOCUMENTACIÓN ===" -ForegroundColor Yellow
Check-File "DATABASE_DOCUMENTATION.md"
Check-File "INTEGRATION_GUIDE.md"
Check-File "IMPLEMENTATION_CHECKLIST.md"
Check-File "QUICK_START.md"
Check-File "SUMMARY.md"
Check-File "TROUBLESHOOTING.md"
Check-File "VALIDATION.md"
Check-File "INDEX.md"
Check-File "00_LEEME_PRIMERO.md"

Write-Host ""
Write-Host "=== CONFIGURACIÓN ===" -ForegroundColor Yellow
Check-File "pubspec.yaml"

Write-Host ""
Write-Host "=== VERIFICACIÓN DE pubspec.yaml ===" -ForegroundColor Yellow

$pubspecContent = Get-Content "pubspec.yaml" -Raw

if ($pubspecContent -match "sqflite") {
    Write-Host "✅ sqflite en pubspec.yaml" -ForegroundColor Green
    $CHECKS_PASSED++
} else {
    Write-Host "❌ sqflite NO en pubspec.yaml" -ForegroundColor Red
    $CHECKS_FAILED++
}

if ($pubspecContent -match "path:") {
    Write-Host "✅ path en pubspec.yaml" -ForegroundColor Green
    $CHECKS_PASSED++
} else {
    Write-Host "❌ path NO en pubspec.yaml" -ForegroundColor Red
    $CHECKS_FAILED++
}

Write-Host ""
Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║          RESULTADO DE VERIFICACIÓN     ║" -ForegroundColor Cyan
Write-Host "╠════════════════════════════════════════╣" -ForegroundColor Cyan
Write-Host "║ ✅ Pasadas: $CHECKS_PASSED" -ForegroundColor Green
Write-Host "║ ❌ Fallidas: $CHECKS_FAILED" -ForegroundColor Red
Write-Host "╚════════════════════════════════════════╝" -ForegroundColor Cyan

Write-Host ""

if ($CHECKS_FAILED -eq 0) {
    Write-Host "✨ TODO ESTÁ CORRECTAMENTE CONFIGURADO ✨" -ForegroundColor Green
    Write-Host ""
    Write-Host "Próximos pasos:" -ForegroundColor Cyan
    Write-Host "1. flutter pub get" -ForegroundColor White
    Write-Host "2. Actualizar routes.dart (ver ROUTES_UPDATE.dart)" -ForegroundColor White
    Write-Host "3. flutter run" -ForegroundColor White
    exit 0
} else {
    Write-Host "⚠️  HAY PROBLEMAS A RESOLVER" -ForegroundColor Red
    Write-Host ""
    Write-Host "Revisa que todos los archivos existan." -ForegroundColor Yellow
    Write-Host "Ver: 00_LEEME_PRIMERO.md" -ForegroundColor Yellow
    exit 1
}
