# DocumentationGenerator - Documentación

## Información General

**Archivo:** `DocumentationGenerator.cpp`  
**Ubicación:** `src/utils/DocumentationGenerator.cpp`  
**Propósito:** Sistema avanzado de generación automática de documentación para proyectos de IA  
**Autor:** Joaquín Sturtz - NetechAI  
**Licencia:** GNU Affero General Public License v3.0  

## Descripción

El sistema `DocumentationGenerator` proporciona capacidades avanzadas para la generación automática de documentación técnica a partir de código fuente. Soporta múltiples formatos de salida (HTML, Markdown, LaTeX, JSON), características interactivas, y está especialmente diseñado para documentar arquitecturas modulares de IA, incluyendo configuraciones AGI/BIO y sistemas de redes neuronales.

## Estructuras de Datos

### DocumentationBlock
Estructura que representa un bloque de documentación extraído:

```cpp
struct DocumentationBlock {
    std::string type;                          // Tipo de bloque (region, population, etc.)
    std::string name;                          // Nombre del bloque
    std::string description;                   // Descripción del bloque
    std::map<std::string, std::string> parameters; // Parámetros del bloque
    std::vector<std::string> connections;      // Conexiones con otros bloques
    std::map<std::string, std::string> metadata; // Metadatos adicionales
    std::string file_path;                     // Archivo de origen
    int line_number;                           // Número de línea
    std::string raw_content;                   // Contenido original
};
```

### ValidationResult
Estructura para resultados de validación de documentación:

```cpp
struct ValidationResult {
    bool is_valid;                             // Validez general
    double coverage_percentage;                // Porcentaje de cobertura
    std::vector<std::string> missing_sections; // Secciones faltantes
    std::vector<std::string> quality_issues;   // Problemas de calidad
    std::map<std::string, int> block_counts;   // Conteo por tipo de bloque
    std::string summary;                       // Resumen de validación
};
```

## Clase DocumentationGenerator

### Descripción
Generador principal de documentación que maneja extracción, procesamiento y exportación de documentación técnica.

### Atributos Principales

- **`std::string m_active_template`**: Plantilla activa para generación
- **`std::string m_output_format`**: Formato de salida (html, markdown, latex, json)
- **`bool m_interactive_features`**: Habilitación de características interactivas
- **`std::string m_theme`**: Tema visual para HTML
- **`std::map<std::string, std::string> m_templates`**: Plantillas disponibles
- **`std::map<std::string, std::string> m_config`**: Configuración del generador

### Constructor

#### `DocumentationGenerator()`
Inicializa el generador con configuración por defecto:
- Establece plantilla HTML por defecto
- Configura formato de salida HTML
- Habilita características interactivas
- Aplica tema moderno
- Inicializa plantillas predeterminadas

### Métodos de Generación Principal

#### `generateDocumentation(const std::string& source_file, const std::string& output_dir)`
Genera documentación para un archivo individual:
- Lee el archivo fuente
- Extrae bloques documentables
- Genera documentación en el formato especificado
- Crea directorio de salida si no existe
- Escribe archivo de documentación

**Formatos soportados:**
- HTML (con opción interactiva)
- Markdown
- LaTeX
- JSON

#### `generateProjectDocumentation(const std::vector<std::string>& source_files, const std::string& output_dir)`
Genera documentación completa del proyecto:
- Procesa múltiples archivos fuente
- Combina bloques de todos los archivos
- Genera documentación principal (index.html/README.md)
- Crea tabla de contenidos
- Genera referencia de parámetros
- Incluye archivos de soporte (CSS, JS, índice de búsqueda)

### Métodos de Extracción

#### `extractBlocks(const std::string& file_content)`
Extrae bloques documentables del contenido:
- Identifica patrones de bloques usando regex
- Soporta múltiples tipos de bloques
- Maneja bloques anidados
- Preserva información de ubicación

**Tipos de bloques soportados:**
- **`region`**: Regiones de código
- **`population`**: Poblaciones de neuronas
- **`connection`**: Conexiones entre poblaciones
- **`module_config`**: Configuración de módulos
- **`use_module`**: Uso de módulos
- **`import_module`**: Importación de módulos
- **`agi_config`**: Configuración AGI
- **`bio_config`**: Configuración BIO
- **`modular_monitoring`**: Monitoreo modular
- **`modular_optimization`**: Optimización modular
- **`inter_module_messaging`**: Mensajería inter-modular

#### `parseBlock(const std::string& block_content, int line_number, const std::string& file_path)`
Analiza un bloque individual:
- Extrae tipo y nombre del bloque
- Identifica parámetros y valores
- Procesa comentarios de documentación
- Genera metadatos del bloque

### Métodos de Generación por Formato

#### `generateHTML(const std::vector<DocumentationBlock>& blocks)`
Genera documentación HTML estática:
- Crea estructura HTML completa
- Incluye tabla de contenidos
- Genera secciones por tipo de bloque
- Aplica estilos CSS embebidos
- Incluye metadatos y navegación

#### `generateInteractiveHTML(const std::vector<DocumentationBlock>& blocks)`
Genera documentación HTML interactiva:
- Incluye funcionalidad de búsqueda
- Navegación dinámica
- Filtrado por tipo de bloque
- Expansión/colapso de secciones
- Resaltado de sintaxis

#### `generateMarkdown(const std::vector<DocumentationBlock>& blocks)`
Genera documentación en formato Markdown:
- Estructura jerárquica con headers
- Tablas para parámetros
- Enlaces internos
- Bloques de código formateados
- Compatible con GitHub/GitLab

#### `generateLaTeX(const std::vector<DocumentationBlock>& blocks)`
Genera documentación LaTeX para PDF:
- Estructura de documento académico
- Tablas profesionales
- Referencias cruzadas
- Índices automáticos
- Formato de publicación

#### `generateJSON(const std::vector<DocumentationBlock>& blocks)`
Genera documentación estructurada JSON:
- Datos completamente estructurados
- Fácil procesamiento programático
- Integración con APIs
- Formato de intercambio

### Métodos de Soporte

#### `generateCSS(const std::string& theme)`
Genera estilos CSS para HTML:
- Temas predefinidos (modern, classic, dark)
- Responsive design
- Estilos para código
- Animaciones y transiciones

#### `generateJavaScript()`
Genera funcionalidad JavaScript:
- Búsqueda en tiempo real
- Navegación suave
- Filtrado dinámico
- Interacciones de usuario

#### `generateSearchIndex(const std::vector<DocumentationBlock>& blocks)`
Genera índice de búsqueda JSON:
- Indexación de contenido
- Búsqueda por tipo, nombre, parámetros
- Resultados ponderados
- Búsqueda fuzzy

### Métodos de Referencias

#### `generateTableOfContents(const std::vector<DocumentationBlock>& blocks)`
Genera tabla de contenidos:
- Estructura jerárquica
- Enlaces a secciones
- Conteo de elementos
- Navegación rápida

#### `generateParameterReference(const std::vector<DocumentationBlock>& blocks)`
Genera referencia cruzada de parámetros:
- Lista todos los parámetros únicos
- Muestra dónde se usan
- Tipos y valores por defecto
- Documentación de parámetros

#### `generateNeuronModelReference()`
Genera referencia de modelos de neuronas:
- Lista modelos disponibles (LIF, LSTM, Transformer)
- Parámetros específicos por modelo
- Casos de uso recomendados
- Ejemplos de configuración

### Métodos de Configuración

#### `setOutputFormat(const std::string& format)`
Establece el formato de salida:
- Valida formato soportado
- Configura generadores específicos
- Ajusta plantillas correspondientes

#### `enableInteractiveFeatures(bool enable)`
Habilita/deshabilita características interactivas:
- Controla generación de JavaScript
- Afecta estructura HTML
- Incluye/excluye archivos de soporte

#### `setTheme(const std::string& theme)`
Establece el tema visual:
- Temas predefinidos disponibles
- Afecta generación CSS
- Personalización de colores y tipografía

### Métodos de Utilidad

#### `readFile(const std::string& filename)`
Lee contenido de archivo:
- Manejo de errores de lectura
- Soporte para diferentes encodings
- Validación de existencia

#### `writeFile(const std::string& filename, const std::string& content)`
Escribe contenido a archivo:
- Crea directorios padre si es necesario
- Manejo de errores de escritura
- Preserva permisos de archivo

#### `escapeHTML(const std::string& text)`
Escapa caracteres especiales HTML:
- Previene inyección de código
- Mantiene formato de texto
- Preserva caracteres especiales

## Clase DocumentationValidator

### Descripción
Validador de calidad y completitud de documentación generada.

### Atributos

- **`double minimum_coverage`**: Cobertura mínima requerida
- **`std::vector<std::string> required_sections`**: Secciones obligatorias
- **`bool quality_checks_enabled`**: Habilitación de verificaciones de calidad
- **`std::map<std::string, int> section_weights`**: Pesos por sección

### Métodos Principales

#### `validateDocumentation(const std::vector<DocumentationBlock>& blocks)`
Valida documentación completa:
- Calcula cobertura de documentación
- Identifica secciones faltantes
- Ejecuta verificaciones de calidad
- Genera reporte de validación

#### `calculateCoverage(const std::vector<DocumentationBlock>& blocks)`
Calcula porcentaje de cobertura:
- Analiza bloques documentados vs. total
- Pondera por importancia de secciones
- Considera calidad de documentación

#### `findMissingSections(const std::vector<DocumentationBlock>& blocks)`
Identifica secciones faltantes:
- Compara con secciones requeridas
- Detecta patrones incompletos
- Sugiere mejoras

#### `checkQuality(const std::vector<DocumentationBlock>& blocks)`
Verifica calidad de documentación:
- Detecta comentarios muy cortos
- Identifica líneas largas sin documentar
- Valida consistencia de formato
- Sugiere mejoras de calidad

### Métodos de Configuración

#### `setMinimumCoverage(double coverage)`
Establece cobertura mínima requerida.

#### `setRequiredSections(const std::vector<std::string>& sections)`
Define secciones obligatorias.

#### `enableQualityChecks(bool enable)`
Habilita verificaciones de calidad.

## Generación de Documentación Modular

### Métodos Especializados

#### `generateModularArchitectureDiagram(const std::vector<DocumentationBlock>& blocks)`
Genera diagramas de arquitectura modular:
- Crea diagramas Mermaid
- Muestra módulos AGI, BIO, CORE
- Representa conexiones inter-modulares
- Incluye flujos de datos

#### `generateModularConfigReference(const std::vector<DocumentationBlock>& blocks)`
Genera referencia de configuración modular:
- Documenta configuraciones de módulos
- Lista importaciones y dependencias
- Describe interfaces inter-modulares
- Incluye ejemplos de uso

#### `generateModularDeploymentGuide(const std::vector<DocumentationBlock>& blocks)`
Genera guía de despliegue modular:
- Lista configuraciones activas
- Describe configuraciones AGI/BIO
- Documenta monitoreo modular
- Incluye optimizaciones específicas

## Plantillas y Temas

### Plantillas HTML

#### Default HTML Template
```html
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{TITLE}}</title>
    <style>{{CSS_CONTENT}}</style>
</head>
<body>
    <header>
        <h1>{{PROJECT_TITLE}}</h1>
        <nav>{{NAVIGATION}}</nav>
    </header>
    <main>
        {{CONTENT}}
    </main>
    <footer>
        <p>Generado por DocumentationGenerator</p>
    </footer>
    <script>{{JAVASCRIPT_CONTENT}}</script>
</body>
</html>
```

#### Interactive HTML Features
- **Búsqueda en tiempo real**: Filtrado instantáneo de contenido
- **Navegación dinámica**: Tabla de contenidos interactiva
- **Expansión de secciones**: Colapso/expansión de bloques
- **Resaltado de sintaxis**: Código coloreado
- **Responsive design**: Adaptación a dispositivos móviles

### Temas CSS

#### Modern Theme
- Diseño limpio y minimalista
- Tipografía moderna (Inter, Roboto)
- Esquema de colores azul/gris
- Sombras sutiles y bordes redondeados

#### Classic Theme
- Diseño tradicional de documentación
- Tipografía serif (Times, Georgia)
- Esquema de colores neutro
- Bordes definidos y estructura clara

#### Dark Theme
- Fondo oscuro para reducir fatiga visual
- Texto claro con alto contraste
- Acentos en colores vibrantes
- Optimizado para trabajo nocturno

## Casos de Uso

### Documentación de Red Neuronal
```cpp
DocumentationGenerator doc_gen;
doc_gen.setOutputFormat("html");
doc_gen.enableInteractiveFeatures(true);
doc_gen.setTheme("modern");

// Generar documentación de archivo individual
doc_gen.generateDocumentation("network.brainll", "./docs");

// Generar documentación de proyecto completo
std::vector<std::string> files = {"network.brainll", "training.brainll", "inference.brainll"};
doc_gen.generateProjectDocumentation(files, "./project_docs");
```

### Validación de Documentación
```cpp
DocumentationValidator validator;
validator.setMinimumCoverage(0.8);
validator.setRequiredSections({"description", "parameters", "connections"});
validator.enableQualityChecks(true);

auto result = validator.validateDocumentation(blocks);
if (!result.is_valid) {
    std::cout << "Documentación incompleta: " << result.summary << std::endl;
}
```

### Generación de Referencias
```cpp
// Generar referencia de parámetros
std::string param_ref = doc_gen.generateParameterReference(blocks);

// Generar tabla de contenidos
std::string toc = doc_gen.generateTableOfContents(blocks);

// Generar referencia de modelos de neuronas
std::string neuron_ref = doc_gen.generateNeuronModelReference();
```

## Formatos de Salida

### HTML Interactivo
- Navegación dinámica con JavaScript
- Búsqueda en tiempo real
- Filtrado por tipo de bloque
- Responsive design
- Índice de búsqueda JSON

### Markdown
- Compatible con GitHub/GitLab
- Estructura jerárquica clara
- Tablas para parámetros
- Enlaces internos
- Bloques de código formateados

### LaTeX/PDF
- Formato académico profesional
- Tablas y figuras numeradas
- Referencias cruzadas automáticas
- Índices y bibliografía
- Listo para publicación

### JSON Estructurado
- Datos completamente estructurados
- Fácil procesamiento programático
- Integración con APIs
- Formato de intercambio estándar

## Optimizaciones de Rendimiento

### Procesamiento de Archivos
- **Lectura streaming**: Para archivos grandes
- **Parsing incremental**: Procesamiento por chunks
- **Cache de regex**: Compilación única de patrones
- **Parallel processing**: Procesamiento paralelo de múltiples archivos

### Generación de Salida
- **Template caching**: Cache de plantillas compiladas
- **Lazy generation**: Generación bajo demanda
- **Compression**: Compresión de archivos de salida
- **Incremental updates**: Actualización solo de cambios

### Memoria
- **Stream processing**: Procesamiento sin cargar todo en memoria
- **Object pooling**: Reutilización de objetos
- **Garbage collection**: Limpieza automática de recursos
- **Memory mapping**: Mapeo de archivos grandes

## Dependencias

### C++ Libraries
- **STL**: `<regex>`, `<filesystem>`, `<iostream>`, `<fstream>`
- **Chrono**: Para timestamps y medición de tiempo
- **Threading**: Para procesamiento paralelo

### Web Technologies (para HTML interactivo)
- **JavaScript**: Funcionalidad interactiva
- **CSS3**: Estilos modernos y responsive
- **HTML5**: Estructura semántica

### Formatos de Salida
- **JSON**: Serialización estructurada
- **Markdown**: Formato de documentación
- **LaTeX**: Generación de PDF profesional

## Consideraciones de Diseño

### Extensibilidad
- Fácil adición de nuevos tipos de bloques
- Soporte para plantillas personalizadas
- Plugins para nuevos formatos de salida
- APIs flexibles para integración

### Robustez
- Manejo de errores en parsing
- Validación de entrada
- Recuperación de errores de formato
- Logging detallado para debugging

### Usabilidad
- Configuración simple y intuitiva
- Documentación auto-generada
- Ejemplos de uso incluidos
- Mensajes de error informativos

### Rendimiento
- Optimización para proyectos grandes
- Procesamiento eficiente de memoria
- Generación rápida de salida
- Cache inteligente de resultados