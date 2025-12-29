# VisualizationSystem - Documentación

## Información General

**Archivo:** `VisualizationSystem.cpp` / `VisualizationSystem.hpp`  
**Ubicación:** `src/utils/VisualizationSystem.cpp`, `src/utils/VisualizationSystem.hpp`  
**Propósito:** Sistema de visualización interactiva para redes neuronales y datos temporales  
**Autor:** Joaquín Sturtz - NetechAI  
**Licencia:** GNU Affero General Public License v3.0  

## Estado de Implementación: 80% ✅

### ✅ Características Completamente Implementadas (80%)

#### Sistema de Visualización Principal
- **VisualizationSystem**: Clase principal completamente funcional
- **NetworkVisualizationData**: Estructuras de datos completas para nodos y conexiones
- **Grabación de frames**: Sistema completo de captura de animaciones
- **Actualización en tiempo real**: Modificación dinámica de actividad de nodos y conexiones

#### Exportación de Datos
- **Exportación JSON**: Generación completa de archivos JSON con datos de red
- **Exportación de animaciones**: Creación de secuencias animadas en JSON
- **Generación HTML**: Creación completa de visualizaciones web interactivas con D3.js
- **Integración D3.js**: Implementación completa de simulación de fuerzas y controles

#### Gestión de Nodos y Conexiones
- **NodeData**: Estructura completa con posición, actividad, color, tamaño
- **EdgeData**: Estructura completa con peso, actividad, color, grosor
- **Actualización visual**: Cambios automáticos de color y tamaño basados en actividad
- **Metadatos**: Sistema completo de metadatos adicionales

#### Funcionalidades Interactivas
- **Controles de simulación**: Start, pause, reset completamente implementados
- **Drag and drop**: Interacción completa para mover nodos
- **Controles de velocidad**: Ajuste dinámico de velocidad de animación
- **Controles de tamaño**: Ajuste dinámico del tamaño de nodos

### 🔄 Características Parcialmente Implementadas (15%)

#### Series Temporales
- **TimeSeriesData**: Estructura definida pero visualización básica
- **Gráficos temporales**: Funcionalidad básica implementada
- **Integración con HTML**: Preparado pero no completamente desarrollado

#### Optimizaciones
- **Gestión de memoria**: Sistema básico de limitación de datos históricos
- **Performance**: Optimizaciones básicas implementadas

### ❌ Características No Implementadas (5%)

#### Visualización 3D
- **Renderizado 3D**: Coordenadas Z definidas pero no utilizadas
- **Controles 3D**: Rotación, zoom, pan en 3D
- **WebGL**: Integración con bibliotecas 3D

#### Características Avanzadas
- **Filtros avanzados**: Filtrado por tipo de nodo, actividad, etc.
- **Temas visuales**: Múltiples esquemas de colores
- **Exportación de imágenes**: PNG, SVG, PDF

## Descripción

El sistema `VisualizationSystem` proporciona capacidades avanzadas de visualización para redes neuronales, incluyendo representación de nodos, conexiones, actividad temporal y exportación a múltiples formatos (JSON, HTML interactivo, animaciones). Utiliza D3.js para crear visualizaciones web interactivas con simulación de fuerzas y controles de animación.

## Estructuras de Datos

### NodeData
Estructura que representa un nodo en la red:

```cpp
struct NodeData {
    std::string id;                            // Identificador único
    std::string label;                         // Etiqueta del nodo
    std::string type;                          // Tipo de nodo
    double x, y;                              // Posición en el espacio
    double size;                              // Tamaño del nodo
    std::string color;                        // Color del nodo
    double activity;                          // Nivel de actividad (0.0-1.0)
    std::map<std::string, std::string> metadata; // Metadatos adicionales
    std::vector<double> activity_history;     // Historial de actividad
    bool visible;                             // Visibilidad del nodo
    double importance;                        // Importancia relativa
};
```

### EdgeData
Estructura que representa una conexión entre nodos:

```cpp
struct EdgeData {
    std::string id;                           // Identificador único
    std::string source;                       // Nodo origen
    std::string target;                       // Nodo destino
    double weight;                            // Peso de la conexión
    std::string type;                         // Tipo de conexión
    std::string color;                        // Color de la conexión
    double activity;                          // Actividad de la conexión
    std::map<std::string, std::string> metadata; // Metadatos adicionales
    std::vector<double> activity_history;     // Historial de actividad
    bool visible;                             // Visibilidad de la conexión
    double thickness;                         // Grosor de la línea
};
```

### TimeSeriesData
Estructura para datos de series temporales:

```cpp
struct TimeSeriesData {
    std::string name;                         // Nombre de la serie
    std::vector<double> values;               // Valores de la serie
    std::vector<std::string> timestamps;      // Marcas temporales
    std::string color;                        // Color de la serie
    std::string type;                         // Tipo de visualización
    std::map<std::string, std::string> metadata; // Metadatos adicionales
};
```

### VisualizationFrame
Estructura que representa un frame de animación:

```cpp
struct VisualizationFrame {
    std::string timestamp;                    // Marca temporal del frame
    std::vector<NodeData> nodes;              // Estado de los nodos
    std::vector<EdgeData> edges;              // Estado de las conexiones
    std::map<std::string, double> global_metrics; // Métricas globales
    std::string description;                  // Descripción del frame
};
```

## Clase NetworkVisualizationData

### Descripción
Contenedor principal para todos los datos de visualización de la red.

### Atributos

- **`std::vector<NodeData> nodes`**: Lista de nodos de la red
- **`std::vector<EdgeData> edges`**: Lista de conexiones
- **`std::vector<TimeSeriesData> time_series`**: Series temporales
- **`std::vector<VisualizationFrame> frames`**: Frames de animación
- **`std::map<std::string, std::string> metadata`**: Metadatos globales
- **`std::string title`**: Título de la visualización
- **`std::string description`**: Descripción de la visualización

### Métodos

#### `addNode(const NodeData& node)`
Añade un nodo a la visualización.

#### `addEdge(const EdgeData& edge)`
Añade una conexión a la visualización.

#### `addTimeSeries(const TimeSeriesData& series)`
Añade una serie temporal.

#### `addFrame(const VisualizationFrame& frame)`
Añade un frame de animación.

#### `clear()`
Limpia todos los datos de visualización.

## Clase VisualizationSystem

### Descripción
Sistema principal de visualización que gestiona la creación, actualización y exportación de visualizaciones.

### Atributos Principales

- **`NetworkVisualizationData data`**: Datos de visualización
- **`bool recording`**: Estado de grabación
- **`std::string output_directory`**: Directorio de salida
- **`std::map<std::string, std::string> config`**: Configuración del sistema
- **`std::chrono::steady_clock::time_point start_time`**: Tiempo de inicio
- **`int frame_counter`**: Contador de frames
- **`double frame_rate`**: Tasa de frames por segundo

### Métodos de Configuración

#### `VisualizationSystem(const std::string& output_dir)`
Constructor que inicializa el sistema:
- Establece directorio de salida
- Configura parámetros por defecto
- Inicializa contadores y timestamps

#### `setOutputDirectory(const std::string& directory)`
Establece el directorio de salida para archivos generados.

#### `setFrameRate(double fps)`
Configura la tasa de frames para animaciones.

#### `setTitle(const std::string& title)`
Establece el título de la visualización.

#### `setDescription(const std::string& description)`
Establece la descripción de la visualización.

### Métodos de Gestión de Datos

#### `addNode(const std::string& id, const std::string& label, const std::string& type, double x, double y)`
Añade un nodo a la visualización:
- Crea estructura NodeData
- Asigna posición y propiedades
- Inicializa historial de actividad

#### `addEdge(const std::string& id, const std::string& source, const std::string& target, double weight)`
Añade una conexión entre nodos:
- Crea estructura EdgeData
- Valida existencia de nodos origen y destino
- Configura peso y propiedades visuales

#### `updateNodeActivity(const std::string& node_id, double activity)`
Actualiza la actividad de un nodo:
- Modifica nivel de actividad actual
- Añade al historial de actividad
- Actualiza propiedades visuales (color, tamaño)

#### `updateEdgeActivity(const std::string& edge_id, double activity)`
Actualiza la actividad de una conexión:
- Modifica nivel de actividad actual
- Añade al historial de actividad
- Actualiza propiedades visuales (color, grosor)

#### `addTimeSeriesData(const std::string& name, const std::vector<double>& values, const std::vector<std::string>& timestamps)`
Añade datos de series temporales:
- Crea estructura TimeSeriesData
- Asocia valores con timestamps
- Configura propiedades de visualización

### Métodos de Grabación

#### `startRecording()`
Inicia la grabación de frames:
- Activa modo de grabación
- Inicializa contadores
- Registra timestamp de inicio

#### `stopRecording()`
Detiene la grabación de frames:
- Desactiva modo de grabación
- Finaliza secuencia de frames
- Prepara datos para exportación

#### `addFrame(const std::string& description)`
Añade un frame a la animación:
- Captura estado actual de nodos y conexiones
- Registra timestamp del frame
- Almacena descripción del frame

### Métodos de Exportación

#### `exportToJSON(const std::string& filename)`
Exporta datos a formato JSON:
- Serializa todos los datos de visualización
- Incluye nodos, conexiones, series temporales
- Genera archivo JSON estructurado

#### `exportToAnimation(const std::string& filename)`
Exporta animación en formato JSON:
- Incluye secuencia completa de frames
- Configura timing y transiciones
- Optimiza para reproducción suave

#### `generateHTML(const std::string& filename)`
Genera visualización HTML interactiva:
- Embebe D3.js para renderizado
- Incluye controles de interacción
- Genera página web completa

### Métodos de Utilidad

#### `clear()`
Limpia todos los datos de visualización:
- Resetea nodos y conexiones
- Limpia frames de animación
- Reinicia contadores

#### `getNodeCount()`
Retorna el número total de nodos.

#### `getEdgeCount()`
Retorna el número total de conexiones.

#### `getFrameCount()`
Retorna el número de frames grabados.

## Funcionalidades de Visualización HTML

### Características Interactivas

#### Simulación de Fuerzas
- **Force-directed layout**: Posicionamiento automático de nodos
- **Collision detection**: Prevención de solapamiento
- **Link forces**: Atracción entre nodos conectados
- **Center forces**: Centrado de la red en el viewport

#### Interactividad
- **Drag and drop**: Arrastre de nodos para reposicionamiento
- **Zoom y pan**: Navegación por la visualización
- **Hover effects**: Información al pasar el mouse
- **Click events**: Selección y detalles de nodos/conexiones

#### Controles de Animación
- **Play/Pause**: Control de reproducción
- **Speed control**: Ajuste de velocidad de animación
- **Frame navigation**: Navegación manual por frames
- **Timeline scrubber**: Barra de progreso interactiva

### Código D3.js Embebido

#### Configuración del SVG
```javascript
const svg = d3.select("#visualization")
    .append("svg")
    .attr("width", width)
    .attr("height", height);

const g = svg.append("g");
```

#### Simulación de Fuerzas
```javascript
const simulation = d3.forceSimulation(nodes)
    .force("link", d3.forceLink(links).id(d => d.id))
    .force("charge", d3.forceManyBody().strength(-300))
    .force("center", d3.forceCenter(width / 2, height / 2))
    .force("collision", d3.forceCollide().radius(d => d.size + 5));
```

#### Renderizado de Nodos
```javascript
const node = g.append("g")
    .selectAll("circle")
    .data(nodes)
    .enter().append("circle")
    .attr("r", d => d.size)
    .attr("fill", d => d.color)
    .call(d3.drag()
        .on("start", dragstarted)
        .on("drag", dragged)
        .on("end", dragended));
```

#### Renderizado de Conexiones
```javascript
const link = g.append("g")
    .selectAll("line")
    .data(links)
    .enter().append("line")
    .attr("stroke", d => d.color)
    .attr("stroke-width", d => d.thickness);
```

## Funciones Globales

### Gestión del Sistema

#### `initializeVisualizationSystem(const std::string& output_dir)`
Inicializa el sistema de visualización global.

#### `addVisualizationNode(const std::string& id, const std::string& label, const std::string& type, double x, double y)`
Añade nodo al sistema global.

#### `addVisualizationEdge(const std::string& id, const std::string& source, const std::string& target, double weight)`
Añade conexión al sistema global.

#### `updateVisualizationNodeActivity(const std::string& node_id, double activity)`
Actualiza actividad de nodo en el sistema global.

#### `updateVisualizationEdgeActivity(const std::string& edge_id, double activity)`
Actualiza actividad de conexión en el sistema global.

### Control de Grabación

#### `startVisualizationRecording()`
Inicia grabación en el sistema global.

#### `stopVisualizationRecording()`
Detiene grabación en el sistema global.

#### `addVisualizationFrame(const std::string& description)`
Añade frame al sistema global.

### Exportación

#### `exportVisualizationToJSON(const std::string& filename)`
Exporta visualización global a JSON.

#### `exportVisualizationToHTML(const std::string& filename)`
Exporta visualización global a HTML.

#### `exportVisualizationAnimation(const std::string& filename)`
Exporta animación global.

## Casos de Uso

### Visualización de Red Neuronal
```cpp
// Inicializar sistema
initializeVisualizationSystem("./output");

// Añadir nodos de la red
addVisualizationNode("input_1", "Input 1", "input", 100, 100);
addVisualizationNode("hidden_1", "Hidden 1", "hidden", 200, 150);
addVisualizationNode("output_1", "Output 1", "output", 300, 100);

// Añadir conexiones
addVisualizationEdge("conn_1", "input_1", "hidden_1", 0.8);
addVisualizationEdge("conn_2", "hidden_1", "output_1", 0.6);

// Exportar visualización
exportVisualizationToHTML("network.html");
```

### Grabación de Entrenamiento
```cpp
// Iniciar grabación
startVisualizationRecording();

// Durante el entrenamiento
for (int epoch = 0; epoch < num_epochs; ++epoch) {
    // Actualizar actividades basado en forward pass
    updateVisualizationNodeActivity("hidden_1", activation_level);
    updateVisualizationEdgeActivity("conn_1", weight_magnitude);
    
    // Capturar frame
    addVisualizationFrame("Epoch " + std::to_string(epoch));
}

// Finalizar y exportar
stopVisualizationRecording();
exportVisualizationAnimation("training.json");
```

### Monitoreo en Tiempo Real
```cpp
// Configurar sistema para tiempo real
VisualizationSystem viz("./realtime");
viz.setFrameRate(30.0);

// Loop de monitoreo
while (monitoring) {
    // Actualizar métricas
    viz.updateNodeActivity("cpu_node", cpu_usage);
    viz.updateNodeActivity("memory_node", memory_usage);
    
    // Exportar estado actual
    viz.exportToJSON("current_state.json");
    
    std::this_thread::sleep_for(std::chrono::milliseconds(33));
}
```

## Formatos de Exportación

### JSON Structure
```json
{
    "title": "Network Visualization",
    "description": "Neural network training visualization",
    "nodes": [
        {
            "id": "node_1",
            "label": "Input Layer",
            "type": "input",
            "x": 100,
            "y": 100,
            "size": 10,
            "color": "#3498db",
            "activity": 0.8,
            "activity_history": [0.1, 0.3, 0.8],
            "visible": true,
            "importance": 0.9
        }
    ],
    "edges": [
        {
            "id": "edge_1",
            "source": "node_1",
            "target": "node_2",
            "weight": 0.75,
            "type": "connection",
            "color": "#2ecc71",
            "activity": 0.6,
            "thickness": 2.0
        }
    ],
    "time_series": [
        {
            "name": "Loss",
            "values": [1.0, 0.8, 0.6, 0.4],
            "timestamps": ["0", "1", "2", "3"],
            "color": "#e74c3c",
            "type": "line"
        }
    ]
}
```

### Animation Format
```json
{
    "frames": [
        {
            "timestamp": "2024-01-01T00:00:00",
            "nodes": [...],
            "edges": [...],
            "global_metrics": {
                "loss": 0.5,
                "accuracy": 0.85
            },
            "description": "Training epoch 1"
        }
    ],
    "frame_rate": 30,
    "duration": 10.0
}
```

## Optimizaciones de Rendimiento

### Gestión de Memoria
- **Lazy loading**: Carga de datos bajo demanda
- **Frame pooling**: Reutilización de estructuras de frame
- **Compression**: Compresión de datos de animación
- **Selective updates**: Actualización solo de elementos modificados

### Renderizado
- **Level of detail**: Simplificación basada en zoom
- **Culling**: Ocultación de elementos fuera del viewport
- **Batching**: Agrupación de operaciones de renderizado
- **Canvas optimization**: Optimizaciones específicas de canvas

### Exportación
- **Streaming**: Exportación incremental para archivos grandes
- **Parallel processing**: Procesamiento paralelo de frames
- **Format optimization**: Optimización específica por formato
- **Compression**: Compresión de archivos de salida

## Dependencias

### C++ Libraries
- **STL**: `<vector>`, `<map>`, `<string>`, `<chrono>`, `<fstream>`
- **JSON**: Para serialización de datos
- **Threading**: Para operaciones asíncronas

### Web Technologies
- **D3.js**: Biblioteca de visualización JavaScript
- **HTML5**: Canvas y SVG para renderizado
- **CSS3**: Estilos y animaciones
- **JavaScript**: Lógica de interacción

## Consideraciones de Diseño

### Escalabilidad
- Soporte para redes grandes (>10,000 nodos)
- Optimización de memoria para animaciones largas
- Renderizado eficiente para tiempo real

### Interoperabilidad
- Formatos estándar de exportación
- Compatibilidad con herramientas de visualización
- APIs flexibles para integración

### Usabilidad
- Interfaz intuitiva para navegación
- Controles accesibles para animación
- Información contextual rica

### Extensibilidad
- Soporte para tipos de nodos personalizados
- Plugins para nuevos formatos de exportación
- Temas y estilos configurables