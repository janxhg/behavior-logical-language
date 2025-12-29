# AdvancedNeuralNetwork.cpp - Documentación Técnica

## Información General

**Archivo:** `AdvancedNeuralNetwork.cpp`  
**Ubicación:** `src/AGI/AdvancedNeuralNetwork.cpp`  
**Propósito:** Implementación de la clase AdvancedNeuralNetwork que proporciona una red neuronal avanzada con múltiples modelos de neuronas, reglas de plasticidad, y capacidades de simulación completas.  
**Licencia:** GNU Affero General Public License v3.0  
**Autor:** Joaquín Sturtz - NetechAI  

## Dependencias

### Headers Incluidos
- `AdvancedNeuralNetwork.hpp` - Definición de la clase principal
- `DebugConfig.hpp` - Sistema de logging y depuración
- `AdvancedNeuron.hpp` - Definición de neuronas avanzadas
- `AdvancedConnection.hpp` - Definición de conexiones avanzadas

### Librerías Estándar
- `<iostream>` - Entrada/salida estándar
- `<fstream>` - Operaciones de archivo
- `<algorithm>` - Algoritmos estándar
- `<random>` - Generación de números aleatorios
- `<cmath>` - Funciones matemáticas
- `<stdexcept>` - Manejo de excepciones
- `<ctime>` - Funciones de tiempo

## Clase Principal: AdvancedNeuralNetwork

### Constructor y Destructor

#### Constructor
- Inicializa configuración global por defecto
- Establece parámetros de simulación (timestep: 0.001, learning enabled, etc.)
- Configura generador de números aleatorios con semilla
- Inicializa variables de estado de la simulación

#### Destructor
- Llama al método `clear()` para limpiar recursos
- Libera memoria de todos los componentes

### Métodos de Configuración

#### `setGlobalConfig(const GlobalConfig& global_config)`
- Establece la configuración global de la red
- Actualiza la semilla del generador aleatorio
- Configura parámetros de simulación, aprendizaje y procesamiento

#### `clear()`
- Limpia todas las estructuras de datos de la red
- Elimina neuronas, conexiones, poblaciones, interfaces, protocolos, monitores, etc.
- Resetea el estado de la red a inicial

### Gestión de Neuronas

#### `addNeuron(const std::string& type, const std::map<std::string, double>& params)`
- Crea y añade una nueva neurona a la red
- Soporta múltiples tipos de neuronas:
  - **LIF** (Leaky Integrate-and-Fire)
  - **AdaptiveLIF** (LIF con adaptación)
  - **Izhikevich** (Modelo de Izhikevich)
  - **LSTM** (Long Short-Term Memory)
  - **Transformer** (Unidad de atención)
  - **GRU** (Gated Recurrent Unit)
  - **HighResolutionLIF** (LIF de alta resolución)
  - **FastSpiking** (Disparo rápido)
  - **RegularSpiking** (Disparo regular)
  - **MemoryCell** (Célula de memoria)
  - **AttentionUnit** (Unidad de atención)
  - **ExecutiveController** (Controlador ejecutivo)
- Configura parámetros personalizados para cada neurona
- Retorna el ID único de la neurona creada

#### `stimulateNeuron(size_t neuron_id, double current)`
- Aplica estimulación eléctrica a una neurona específica
- Añade corriente de entrada al vector de inputs de la neurona
- Valida que el ID de neurona sea válido

### Gestión de Conexiones

#### `addConnection(size_t source_id, size_t target_id, double weight, const std::string& plasticity_type)`
- Crea conexión sináptica entre dos neuronas
- Configura peso inicial y regla de plasticidad
- Soporta múltiples tipos de plasticidad:
  - **STDP** (Spike-Timing Dependent Plasticity)
  - **BCM** (Bienenstock-Cooper-Munro)
  - **Hebbian** (Aprendizaje Hebbiano)
  - **AntiHebbian** (Anti-Hebbiano)
  - **Reinforcement** (Reforzamiento)
  - **Homeostatic** (Homeostático)
- Establece conexiones bidireccionales en las neuronas
- Retorna el ID único de la conexión

### Modelos de Neuronas Implementados

#### `updateLIFNeuron(neuron, dt, input_current)`
- Implementa el modelo Leaky Integrate-and-Fire
- Ecuación: dV/dt = -leak_rate * V + I_input
- Maneja umbral de disparo y potencial de reset
- Propaga spikes cuando se alcanza el umbral

#### `updateAdaptiveLIFNeuron(neuron, dt, input_current)`
- Extiende LIF con corriente de adaptación
- Ajusta la corriente de entrada basada en la actividad reciente
- Implementa decaimiento de adaptación
- Considera período refractario

#### `updateIzhikevichNeuron(neuron, dt, input_current)`
- Implementa el modelo de Izhikevich
- Ecuaciones: dv/dt = 0.04v² + 5v + 140 - u + I
- du/dt = a(bv - u)
- Maneja parámetros a, b, c, d para diferentes tipos de neuronas
- Umbral de disparo fijo en 30mV

#### `updateLSTMNeuron(neuron, dt, input_current)`
- Implementación simplificada de LSTM
- Actualmente usa fallback a LIF
- Preparado para implementación completa con gates

#### `updateTransformerNeuron(neuron, dt, input_current)`
- Implementación simplificada de Transformer
- Actualmente usa fallback a LIF
- Preparado para mecanismos de atención

#### `updateGRUNeuron(neuron, dt, input_current)`
- Implementación simplificada de GRU
- Actualmente usa fallback a LIF
- Preparado para gates de actualización y reset

### Reglas de Plasticidad

#### `updateSTDP(connection, source, target, dt)`
- Implementa Spike-Timing Dependent Plasticity
- Potenciación cuando pre-spike precede a post-spike
- Depresión cuando post-spike precede a pre-spike
- Ventana temporal de 100ms
- Funciones exponenciales con tau_plus y tau_minus

#### `updateBCM(connection, source, target, dt)`
- Implementa regla Bienenstock-Cooper-Munro
- Cambio de peso basado en actividad pre y post-sináptica
- Umbral de actividad configurable
- Estabilización homeostática

#### `updateHebbian(connection, source, target, dt)`
- Implementa aprendizaje Hebbiano clásico
- "Cells that fire together, wire together"
- Fortalecimiento basado en actividad correlacionada
- Tasa de aprendizaje configurable

#### `updateAntiHebbian(connection, source, target, dt)`
- Implementa aprendizaje Anti-Hebbiano
- Debilitamiento de conexiones con actividad correlacionada
- Útil para competencia y decorrelación
- Opuesto al Hebbiano clásico

### Simulación y Control

#### `update(double dt)`
- Método principal de actualización de la simulación
- Actualiza todas las neuronas con sus modelos específicos
- Procesa plasticidad en todas las conexiones
- Actualiza sistemas de monitoreo
- Avanza el tiempo de simulación

#### `reset()`
- Resetea el estado completo de la red
- Reinicia tiempo de simulación a 0
- Resetea estado de todas las neuronas
- Mantiene topología y pesos

#### `propagateSpike(size_t neuron_id)`
- Propaga spikes desde una neurona a sus conexiones
- Maneja delays sinápticos
- Aplica pesos de conexión
- Actualiza inputs de neuronas objetivo

### Gestión de Componentes

#### Métodos de Adición de Componentes
- `addRegion()` - Añade regiones cerebrales
- `addInputInterface()` - Añade interfaces de entrada
- `addOutputInterface()` - Añade interfaces de salida
- `addLearningProtocol()` - Añade protocolos de aprendizaje
- `addMonitor()` - Añade sistemas de monitoreo
- `addExperiment()` - Añade configuraciones experimentales
- `addOptimization()` - Añade optimizaciones
- `addModule()` - Añade módulos funcionales
- `addStateMachine()` - Añade máquinas de estado
- `addVisualization()` - Añade visualizaciones
- `addBenchmark()` - Añade benchmarks
- `addDeployment()` - Añade configuraciones de despliegue

### Persistencia y Serialización

#### `saveWeights(const std::string& filename)`
- Guarda pesos de todas las conexiones en formato binario
- Incluye número de conexiones para validación
- Manejo de errores de archivo
- Logging de operaciones

#### `loadWeights(const std::string& filename)`
- Carga pesos desde archivo binario
- Valida compatibilidad con topología actual
- Manejo de errores y validación de tamaño
- Logging de operaciones

#### `saveTopology(const std::string& filename)`
- Guarda estructura de red en formato JSON
- Incluye información de neuronas y conexiones
- Metadatos de red (conteos, timestamp)
- Parámetros de neuronas y conexiones

#### `loadTopology(const std::string& filename)`
- Carga estructura de red desde JSON
- Validación de formato de archivo
- Preparado para reconstrucción completa
- Actualmente en implementación parcial

#### `saveLearningState(const std::string& filename)`
- Guarda estado completo de aprendizaje
- Incluye estados de neuronas y conexiones
- Parámetros globales de simulación
- Estados de plasticidad

#### `loadLearningState(const std::string& filename)`
- Carga estado de aprendizaje desde archivo
- Parseo de secciones y parámetros
- Restauración de estados de neuronas
- Configuración de parámetros globales

#### `saveCompleteModel(const std::string& base_filename)`
- Guarda modelo completo en múltiples archivos
- Pesos, topología, estado y metadatos
- Archivo de metadatos con referencias
- Operación atómica completa

#### `loadCompleteModel(const std::string& base_filename)`
- Carga modelo completo desde múltiples archivos
- Secuencia ordenada de carga
- Validación de integridad
- Restauración completa del estado

### Métodos de Consulta

#### `getNeuronCount()` y `getConnectionCount()`
- Retornan conteos actuales de componentes
- Útiles para estadísticas y validación

#### `getNeuron(const std::string& id)`
- Busca neurona por ID string
- Retorna puntero compartido o nullptr
- Búsqueda lineal en vector de neuronas

### Monitoreo y Actualización

#### `updateMonitoring(double dt)`
- Actualiza sistemas de monitoreo
- Registra actividades de neuronas
- Tracking de pesos de conexiones
- Preparado para métricas específicas

#### `updateConnections(double dt)`
- Actualiza todas las conexiones
- Aplica reglas de plasticidad activas
- Procesa solo conexiones con plasticidad habilitada

## Características Técnicas

### Modelos de Neuronas Soportados
- **Biológicos:** LIF, Adaptive LIF, Izhikevich
- **Artificiales:** LSTM, GRU, Transformer
- **Especializados:** Memory Cell, Attention Unit, Executive Controller

### Reglas de Plasticidad
- **STDP:** Dependiente del timing de spikes
- **BCM:** Homeostática con umbral
- **Hebbian:** Correlación positiva
- **Anti-Hebbian:** Decorrelación

### Capacidades de Simulación
- Simulación temporal continua
- Procesamiento paralelo opcional
- Aceleración GPU preparada
- Control de ruido y aleatoriedad

### Persistencia
- Formato binario para pesos
- JSON para topología
- Texto estructurado para estados
- Metadatos completos

## Patrones de Diseño

### Factory Pattern
- Creación de neuronas por tipo string
- Configuración flexible de parámetros
- Extensibilidad para nuevos tipos

### Strategy Pattern
- Múltiples modelos de neuronas
- Diferentes reglas de plasticidad
- Intercambiables en tiempo de ejecución

### Observer Pattern
- Sistema de monitoreo
- Tracking de eventos de red
- Logging y depuración

### Template Method
- Estructura común de actualización
- Especialización por tipo de neurona
- Flujo de simulación consistente

## Consideraciones de Rendimiento

### Optimizaciones Implementadas
- Vectores pre-dimensionados
- Acceso directo por índices
- Limpieza eficiente de inputs
- Clampeo de pesos optimizado

### Escalabilidad
- Estructuras de datos lineales
- Búsquedas optimizadas
- Procesamiento paralelo preparado
- Gestión de memoria eficiente

### Limitaciones Actuales
- Búsqueda lineal de neuronas por ID
- Implementaciones simplificadas de LSTM/GRU/Transformer
- Carga de topología parcialmente implementada

## Integración del Sistema

### Dependencias Internas
- AdvancedNeuron para modelos de neuronas
- AdvancedConnection para conexiones sinápticas
- DebugConfig para logging

### Interfaces Externas
- Archivos de configuración
- Sistemas de monitoreo
- Interfaces de entrada/salida
- Protocolos de aprendizaje

### Extensibilidad
- Nuevos modelos de neuronas
- Reglas de plasticidad adicionales
- Sistemas de monitoreo personalizados
- Optimizaciones específicas

## Estado de Implementación

### Completamente Implementado
- ✅ Modelos básicos de neuronas (LIF, Adaptive LIF, Izhikevich)
- ✅ Reglas de plasticidad (STDP, BCM, Hebbian, Anti-Hebbian)
- ✅ Sistema de simulación temporal
- ✅ Persistencia de pesos y estados
- ✅ Gestión de conexiones y neuronas

### Parcialmente Implementado
- ⚠️ Modelos avanzados (LSTM, GRU, Transformer)
- ⚠️ Carga de topología desde JSON
- ⚠️ Sistemas de monitoreo específicos
- ⚠️ Procesamiento paralelo

### Por Implementar
- ❌ Implementación completa de LSTM/GRU/Transformer
- ❌ Aceleración GPU
- ❌ Optimizaciones de rendimiento avanzadas
- ❌ Validación completa de modelos

## Casos de Uso

### Investigación en Neurociencia
- Simulación de redes neuronales biológicas
- Estudio de plasticidad sináptica
- Modelado de circuitos cerebrales

### Inteligencia Artificial
- Redes neuronales híbridas
- Aprendizaje continuo
- Arquitecturas especializadas

### Educación y Prototipado
- Demostración de conceptos neuronales
- Experimentación con modelos
- Desarrollo de algoritmos

### Aplicaciones Industriales
- Sistemas de control adaptativos
- Procesamiento de señales
- Reconocimiento de patrones

## Mejoras Futuras

### Rendimiento
- Implementación de procesamiento paralelo real
- Optimizaciones específicas de CPU/GPU
- Estructuras de datos más eficientes

### Funcionalidad
- Modelos de neuronas más sofisticados
- Reglas de plasticidad adicionales
- Sistemas de monitoreo avanzados

### Usabilidad
- APIs más intuitivas
- Mejor documentación
- Herramientas de visualización

### Robustez
- Validación exhaustiva
- Manejo de errores mejorado
- Testing automatizado