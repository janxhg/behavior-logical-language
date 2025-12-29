@echo off
REM Script de configuración automática para BrainLL con sistema de debug (Windows)
REM Copyright (c) 2025 Joaquín Sturtz - NetechAI

setlocal enabledelayedexpansion

echo ========================================================
echo     Configuración Automática de BrainLL v0.8.Beta
echo     Sistema de Debug Integrado - Windows
echo     Copyright (c) 2025 Joaquín Sturtz - NetechAI
echo ========================================================
echo.

REM Verificar que estamos en el directorio correcto
if not exist "CMakeLists.txt" (
    echo [ERROR] No se encontró CMakeLists.txt. Ejecute este script desde el directorio raíz del proyecto.
    pause
    exit /b 1
)

REM Función para verificar dependencias
echo [INFO] Verificando dependencias...

REM Verificar CMake
cmake --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] CMake no está instalado. Por favor instale CMake 3.15 o superior.
    pause
    exit /b 1
) else (
    for /f "tokens=3" %%i in ('cmake --version ^| findstr /r "cmake version"') do set CMAKE_VERSION=%%i
    echo [SUCCESS] CMake encontrado: versión !CMAKE_VERSION!
)

REM Verificar Visual Studio o compilador
where cl >nul 2>&1
if errorlevel 1 (
    where g++ >nul 2>&1
    if errorlevel 1 (
        echo [WARNING] No se encontró compilador C++. Asegúrese de tener Visual Studio o MinGW instalado.
    ) else (
        echo [SUCCESS] GCC encontrado
    )
) else (
    echo [SUCCESS] Visual Studio C++ encontrado
)

REM Verificar Python
python --version >nul 2>&1
if errorlevel 1 (
    python3 --version >nul 2>&1
    if errorlevel 1 (
        echo [WARNING] Python no encontrado. Algunas características pueden no funcionar.
    ) else (
        echo [SUCCESS] Python3 encontrado
    )
) else (
    echo [SUCCESS] Python encontrado
)

echo.

REM Limpiar builds anteriores
echo [INFO] Limpiando builds anteriores...
if exist "build" (
    rmdir /s /q "build"
    echo [SUCCESS] Directorio build eliminado
)

REM Limpiar archivos de Python compilados
del /q *.pyd >nul 2>&1
del /q *.so >nul 2>&1
for /d /r . %%d in (__pycache__) do @if exist "%%d" rmdir /s /q "%%d" >nul 2>&1

echo [SUCCESS] Limpieza completada
echo.

REM Configurar directorios
echo [INFO] Configurando directorios...
if not exist "build" mkdir "build"
if not exist "examples" mkdir "examples"
if not exist "docs" mkdir "docs"
if not exist "logs" mkdir "logs"
echo [SUCCESS] Directorios configurados
echo.

REM Compilar el proyecto
echo [INFO] Compilando proyecto BrainLL...

cd build

REM Configurar con CMake
echo [INFO] Configurando con CMake...
cmake -DCMAKE_BUILD_TYPE=Release ..
if errorlevel 1 (
    echo [ERROR] Configuración de CMake falló
    cd ..
    pause
    exit /b 1
)

REM Compilar
echo [INFO] Compilando...
cmake --build . --config Release
if errorlevel 1 (
    echo [ERROR] Compilación falló
    cd ..
    pause
    exit /b 1
)

cd ..
echo [SUCCESS] Compilación completada
echo.

REM Verificar la compilación
echo [INFO] Verificando compilación...

set BLL_EXE=
if exist "build\Release\bll.exe" (
    set BLL_EXE=build\Release\bll.exe
    echo [SUCCESS] Ejecutable principal compilado correctamente
) else if exist "build\bll.exe" (
    set BLL_EXE=build\bll.exe
    echo [SUCCESS] Ejecutable principal compilado correctamente
) else (
    echo [ERROR] Ejecutable principal no encontrado
    pause
    exit /b 1
)

REM Verificar herramientas
if exist "build\Release\brainll_validator.exe" (
    echo [SUCCESS] Validador compilado correctamente
) else if exist "build\brainll_validator.exe" (
    echo [SUCCESS] Validador compilado correctamente
) else (
    echo [WARNING] Validador no encontrado
)

if exist "build\Release\brainll_docgen.exe" (
    echo [SUCCESS] Generador de documentación compilado correctamente
) else if exist "build\brainll_docgen.exe" (
    echo [SUCCESS] Generador de documentación compilado correctamente
) else (
    echo [WARNING] Generador de documentación no encontrado
)

echo.

REM Probar el sistema de debug
echo [INFO] Probando sistema de debug...

REM Probar ayuda
echo [INFO] Probando comando de ayuda...
"%BLL_EXE%" --help >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Comando de ayuda falló
) else (
    echo [SUCCESS] Comando de ayuda funciona
)

REM Probar con archivo de ejemplo si existe
if exist "examples\debug_example.bll" (
    echo [INFO] Probando con archivo de ejemplo...
    
    REM Probar modo silencioso
    echo [INFO]   - Modo silencioso...
    "%BLL_EXE%" --quiet examples\debug_example.bll >nul 2>&1
    if errorlevel 1 (
        echo [WARNING]   Modo silencioso falló
    ) else (
        echo [SUCCESS]   Modo silencioso funciona
    )
    
    REM Probar modo debug
    echo [INFO]   - Modo debug...
    "%BLL_EXE%" --debug examples\debug_example.bll >nul 2>&1
    if errorlevel 1 (
        echo [WARNING]   Modo debug falló
    ) else (
        echo [SUCCESS]   Modo debug funciona
    )
) else (
    echo [WARNING] Archivo de ejemplo no encontrado
)

echo [SUCCESS] Pruebas de debug completadas
echo.

REM Ejecutar script de pruebas Python si existe
if exist "test_debug_system.py" (
    echo [INFO] Ejecutando pruebas Python del sistema de debug...
    
    python test_debug_system.py >nul 2>&1
    if errorlevel 1 (
        python3 test_debug_system.py >nul 2>&1
        if errorlevel 1 (
            echo [WARNING] Pruebas Python fallaron
        ) else (
            echo [SUCCESS] Pruebas Python completadas
        )
    ) else (
        echo [SUCCESS] Pruebas Python completadas
    )
    echo.
) else (
    echo [WARNING] Script de pruebas Python no encontrado
    echo.
)

REM Mostrar resumen final
echo [INFO] === RESUMEN DE CONFIGURACIÓN ===
echo.
echo [SUCCESS] ✓ Proyecto BrainLL configurado correctamente
echo [SUCCESS] ✓ Sistema de debug integrado
echo [SUCCESS] ✓ Compilación completada
echo.
echo [INFO] Archivos principales:

if defined BLL_EXE (
    echo   - Ejecutable principal: %BLL_EXE%
)

if exist "examples\debug_example.bll" (
    echo   - Ejemplo de debug: examples\debug_example.bll
)

if exist "docs\Debug_System_Guide.md" (
    echo   - Documentación: docs\Debug_System_Guide.md
)

if exist "Makefile" (
    echo   - Makefile: disponible
)

echo.
echo [INFO] Comandos útiles:
echo   "%BLL_EXE%" --help
echo   "%BLL_EXE%" --debug examples\debug_example.bll
echo   "%BLL_EXE%" --quiet examples\debug_example.bll
echo   "%BLL_EXE%" --verbose examples\debug_example.bll

echo.
echo [SUCCESS] 🎉 ¡Configuración completada exitosamente!
echo.

pause