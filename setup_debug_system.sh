#!/bin/bash
# Script de configuración automática para BrainLL con sistema de debug
# Copyright (c) 2025 Joaquín Sturtz - NetechAI

set -e  # Salir en caso de error

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función para imprimir mensajes con colores
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Función para verificar dependencias
check_dependencies() {
    print_status "Verificando dependencias..."
    
    # Verificar CMake
    if ! command -v cmake &> /dev/null; then
        print_error "CMake no está instalado. Por favor instale CMake 3.15 o superior."
        exit 1
    fi
    
    CMAKE_VERSION=$(cmake --version | head -n1 | cut -d' ' -f3)
    print_success "CMake encontrado: versión $CMAKE_VERSION"
    
    # Verificar compilador C++
    if command -v g++ &> /dev/null; then
        GCC_VERSION=$(g++ --version | head -n1)
        print_success "GCC encontrado: $GCC_VERSION"
    elif command -v clang++ &> /dev/null; then
        CLANG_VERSION=$(clang++ --version | head -n1)
        print_success "Clang encontrado: $CLANG_VERSION"
    else
        print_error "No se encontró compilador C++. Por favor instale GCC o Clang."
        exit 1
    fi
    
    # Verificar Python
    if command -v python3 &> /dev/null; then
        PYTHON_VERSION=$(python3 --version)
        print_success "Python encontrado: $PYTHON_VERSION"
    elif command -v python &> /dev/null; then
        PYTHON_VERSION=$(python --version)
        print_success "Python encontrado: $PYTHON_VERSION"
    else
        print_warning "Python no encontrado. Algunas características pueden no funcionar."
    fi
    
    # Verificar Make
    if command -v make &> /dev/null; then
        print_success "Make encontrado"
    else
        print_warning "Make no encontrado. Use CMake directamente."
    fi
}

# Función para limpiar builds anteriores
clean_previous_builds() {
    print_status "Limpiando builds anteriores..."
    
    if [ -d "build" ]; then
        rm -rf build
        print_success "Directorio build eliminado"
    fi
    
    # Limpiar archivos de Python compilados
    find . -name "*.pyd" -delete 2>/dev/null || true
    find . -name "*.so" -delete 2>/dev/null || true
    find . -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
    
    print_success "Limpieza completada"
}

# Función para configurar directorios
setup_directories() {
    print_status "Configurando directorios..."
    
    # Crear directorios necesarios
    mkdir -p build
    mkdir -p examples
    mkdir -p docs
    mkdir -p logs
    
    print_success "Directorios configurados"
}

# Función para compilar el proyecto
compile_project() {
    print_status "Compilando proyecto BrainLL..."
    
    cd build
    
    # Configurar con CMake
    print_status "Configurando con CMake..."
    cmake -DCMAKE_BUILD_TYPE=Release ..
    
    # Compilar
    print_status "Compilando..."
    cmake --build . --config Release -j $(nproc 2>/dev/null || echo 4)
    
    cd ..
    
    print_success "Compilación completada"
}

# Función para verificar la compilación
verify_compilation() {
    print_status "Verificando compilación..."
    
    # Verificar ejecutable principal
    if [ -f "build/bll" ] || [ -f "build/bll.exe" ]; then
        print_success "Ejecutable principal compilado correctamente"
    else
        print_error "Ejecutable principal no encontrado"
        return 1
    fi
    
    # Verificar herramientas
    if [ -f "build/brainll_validator" ] || [ -f "build/brainll_validator.exe" ]; then
        print_success "Validador compilado correctamente"
    else
        print_warning "Validador no encontrado"
    fi
    
    if [ -f "build/brainll_docgen" ] || [ -f "build/brainll_docgen.exe" ]; then
        print_success "Generador de documentación compilado correctamente"
    else
        print_warning "Generador de documentación no encontrado"
    fi
    
    return 0
}

# Función para probar el sistema de debug
test_debug_system() {
    print_status "Probando sistema de debug..."
    
    # Determinar el ejecutable
    if [ -f "build/bll" ]; then
        BLL_EXE="build/bll"
    elif [ -f "build/bll.exe" ]; then
        BLL_EXE="build/bll.exe"
    else
        print_error "Ejecutable no encontrado"
        return 1
    fi
    
    # Probar ayuda
    print_status "Probando comando de ayuda..."
    if $BLL_EXE --help > /dev/null 2>&1; then
        print_success "Comando de ayuda funciona"
    else
        print_warning "Comando de ayuda falló"
    fi
    
    # Probar con archivo de ejemplo si existe
    if [ -f "examples/debug_example.bll" ]; then
        print_status "Probando con archivo de ejemplo..."
        
        # Probar modo silencioso
        print_status "  - Modo silencioso..."
        if $BLL_EXE --quiet examples/debug_example.bll > /dev/null 2>&1; then
            print_success "  Modo silencioso funciona"
        else
            print_warning "  Modo silencioso falló"
        fi
        
        # Probar modo debug
        print_status "  - Modo debug..."
        if $BLL_EXE --debug examples/debug_example.bll > /dev/null 2>&1; then
            print_success "  Modo debug funciona"
        else
            print_warning "  Modo debug falló"
        fi
    else
        print_warning "Archivo de ejemplo no encontrado"
    fi
    
    print_success "Pruebas de debug completadas"
}

# Función para ejecutar script de pruebas Python si existe
run_python_tests() {
    if [ -f "test_debug_system.py" ]; then
        print_status "Ejecutando pruebas Python del sistema de debug..."
        
        if command -v python3 &> /dev/null; then
            python3 test_debug_system.py
        elif command -v python &> /dev/null; then
            python test_debug_system.py
        else
            print_warning "Python no disponible para ejecutar pruebas"
            return 1
        fi
        
        print_success "Pruebas Python completadas"
    else
        print_warning "Script de pruebas Python no encontrado"
    fi
}

# Función para mostrar resumen final
show_summary() {
    print_status "=== RESUMEN DE CONFIGURACIÓN ==="
    echo ""
    
    print_success "✓ Proyecto BrainLL configurado correctamente"
    print_success "✓ Sistema de debug integrado"
    print_success "✓ Compilación completada"
    
    echo ""
    print_status "Archivos principales:"
    
    if [ -f "build/bll" ] || [ -f "build/bll.exe" ]; then
        echo "  - Ejecutable principal: build/bll"
    fi
    
    if [ -f "examples/debug_example.bll" ]; then
        echo "  - Ejemplo de debug: examples/debug_example.bll"
    fi
    
    if [ -f "docs/Debug_System_Guide.md" ]; then
        echo "  - Documentación: docs/Debug_System_Guide.md"
    fi
    
    if [ -f "Makefile" ]; then
        echo "  - Makefile: disponible"
    fi
    
    echo ""
    print_status "Comandos útiles:"
    echo "  make help                 - Mostrar ayuda del Makefile"
    echo "  make test-debug          - Probar sistema de debug"
    echo "  make run-examples        - Ejecutar ejemplos"
    echo "  ./build/bll --help       - Ayuda del ejecutable"
    echo "  ./build/bll --debug examples/debug_example.bll"
    
    echo ""
    print_success "🎉 ¡Configuración completada exitosamente!"
}

# Función principal
main() {
    echo "========================================================"
    echo "    Configuración Automática de BrainLL v0.8.Beta"
    echo "    Sistema de Debug Integrado"
    echo "    Copyright (c) 2025 Joaquín Sturtz - NetechAI"
    echo "========================================================"
    echo ""
    
    # Verificar que estamos en el directorio correcto
    if [ ! -f "CMakeLists.txt" ]; then
        print_error "No se encontró CMakeLists.txt. Ejecute este script desde el directorio raíz del proyecto."
        exit 1
    fi
    
    # Ejecutar pasos de configuración
    check_dependencies
    echo ""
    
    clean_previous_builds
    echo ""
    
    setup_directories
    echo ""
    
    compile_project
    echo ""
    
    if verify_compilation; then
        echo ""
        test_debug_system
        echo ""
        
        run_python_tests
        echo ""
        
        show_summary
    else
        print_error "La compilación falló. Revise los errores anteriores."
        exit 1
    fi
}

# Ejecutar función principal
main "$@"