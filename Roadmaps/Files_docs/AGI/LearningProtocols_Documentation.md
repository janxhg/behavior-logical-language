# LearningProtocols.cpp - Documentación Técnica

## Información General

**Archivo:** `LearningProtocols.cpp`  
**Ubicación:** `src/AGI/LearningProtocols.cpp`  
**Propósito:** Implementación de protocolos especializados de aprendizaje automático  
**Namespace:** `brainll`  
**Líneas de código:** 327 líneas  
**Autor:** Joaquín Sturtz - NetechAI  
**Licencia:** GNU Affero General Public License v3.0  

## Estado de Implementación: 70% Implementado ✅

### ✅ Características Completamente Implementadas
- **SupervisedLearning completo** (TrainingExample, trainEpoch, MSE, shuffling)
- **ReinforcementLearning completo** (Experience replay, ε-greedy, Q-learning, Bellman)
- **MetaLearning completo** (MAML-style, inner/outer loops, meta-gradientes)
- **Funciones globales** (initializeLearningProtocols, interfaces globales)
- **Gestión de experiencias** (buffer circular, muestreo aleatorio)
- **Configuración de parámetros** (learning rates, epsilon decay, momentum)

### ⚠️ Características Parcialmente Implementadas
- **ContinualLearning** (referencias a archivo separado no implementado)
- **Integración con red neuronal** (funciones lambda para forward/backward pass)

### ❌ Características No Implementadas
- **ContinualLearning completo** (EWC, Progressive Networks, Memory Replay)
- **Algoritmos de RL avanzados** (DQN, PPO, A3C, SAC)
- **Meta-learning avanzado** (Reptile, Meta-SGD, NAS)
- **Aprendizaje multi-modal** (vision-language, cross-modal)
- **Aprendizaje federado** (distributed protocols, privacy)
- **Optimizadores especializados** por protocolo
- **Regularización avanzada** por protocolo
- **Métricas especializadas** (precision, recall, F1 por protocolo)
- **Sistema de validación robusto**

## Descripción

Este archivo implementa protocolos especializados de aprendizaje automático incluyendo supervisado, por refuerzo y meta-aprendizaje. **Actualmente está 70% implementado** con protocolos sólidos que proporcionan una base excelente para investigación, pero requiere implementación completa de ContinualLearning y algoritmos modernos para ser competitivo con el estado del arte.

## Dependencias

### Headers Incluidos
- `LearningProtocols.hpp` - Definiciones de las clases principales
- `DebugConfig.hpp` - Sistema de logging y depuración
- `AdvancedNeuralNetwork.hpp` - Red neuronal avanzada

### Librerías Estándar
- `<vector>` - Contenedores dinámicos
- `<map>` - Mapas asociativos
- `<random>` - Generación de números aleatorios
- `<algorithm>` - Algoritmos estándar
- `<cmath>` - Funciones matemáticas
- `<memory>` - Gestión inteligente de memoria

## Clases Implementadas

### 1. SupervisedLearning (Aprendizaje Supervisado)

#### Estructura Interna: TrainingExample
```cpp
struct TrainingExample {
    std::vector<double> input;    // Datos de entrada
    std::vector<double> target;   // Objetivos esperados
    double weight;                // Peso del ejemplo
}
```

#### Constructor
```cpp
SupervisedLearning(double learning_rate = 0.01, double momentum = 0.9)
```
- **learning_rate:** Tasa de aprendizaje (por defecto 0.01)
- **momentum:** Factor de momentum (por defecto 0.9)

#### Métodos Principales

##### addTrainingExample()
```cpp
void addTrainingExample(const std::vector<double>& input, 
                       const std::vector<double>& target, 
                       double weight = 1.0)
```
- **Funcionalidad:** Añade ejemplo de entrenamiento con peso opcional
- **Almacenamiento:** Vector interno de ejemplos

##### trainEpoch()
```cpp
double trainEpoch(std::function<std::vector<double>(const std::vector<double>&)> forward_pass,
                 std::function<void(const std::vector<double>&)> backward_pass)
```
- **Funcionalidad:** Entrena una época completa
- **Proceso:**
  1. **Shuffling** aleatorio de datos de entrenamiento
  2. **Forward pass** para cada ejemplo
  3. **Cálculo de error** MSE ponderado
  4. **Backward pass** con gradientes
- **Retorno:** Pérdida promedio de la época

##### Métodos de Configuración
- `clearTrainingData()` - Limpia datos de entrenamiento
- `getTrainingDataSize()` - Obtiene número de ejemplos
- `setLearningRate(double)` - Actualiza tasa de aprendizaje
- `setMomentum(double)` - Actualiza factor de momentum

#### Algoritmo de Entrenamiento
```
for each epoch:
    shuffle(training_data)
    total_loss = 0
    
    for each example:
        output = forward_pass(example.input)
        error = example.target - output
        loss = MSE(error) * example.weight
        total_loss += loss
        backward_pass(error)
    
    return total_loss / num_examples
```

### 2. ReinforcementLearning (Aprendizaje por Refuerzo)

#### Estructura Interna: Experience
```cpp
struct Experience {
    std::vector<double> state;      // Estado actual
    int action;                     // Acción tomada
    double reward;                  // Recompensa recibida
    std::vector<double> next_state; // Estado siguiente
    bool terminal;                  // ¿Estado terminal?
}
```

#### Constructor
```cpp
ReinforcementLearning(double learning_rate = 0.001, 
                     double discount = 0.99, 
                     double epsilon = 0.1)
```
- **learning_rate:** Tasa de aprendizaje Q-learning
- **discount:** Factor de descuento γ
- **epsilon:** Tasa de exploración ε-greedy

#### Atributos de Configuración
- `num_actions` - Número de acciones disponibles (por defecto 4)
- `max_buffer_size` - Tamaño máximo del buffer (10,000)
- `total_reward` - Recompensa acumulada total

#### Métodos Principales

##### addExperience()
```cpp
void addExperience(const std::vector<double>& state, int action, double reward,
                  const std::vector<double>& next_state, bool terminal)
```
- **Funcionalidad:** Almacena experiencia en buffer circular
- **Gestión:** Mantiene tamaño máximo del buffer
- **Tracking:** Acumula recompensa total

##### selectAction()
```cpp
int selectAction(const std::vector<double>& state, 
                std::function<std::vector<double>(const std::vector<double>&)> q_function)
```
- **Algoritmo:** ε-greedy action selection
- **Exploración:** Acción aleatoria con probabilidad ε
- **Explotación:** Acción con mayor Q-value con probabilidad (1-ε)

##### trainBatch()
```cpp
double trainBatch(size_t batch_size,
                 std::function<std::vector<double>(const std::vector<double>&)> q_function,
                 std::function<void(const std::vector<double>&, const std::vector<double>&)> update_function)
```
- **Funcionalidad:** Entrenamiento por lotes con experience replay
- **Proceso:**
  1. **Muestreo aleatorio** de experiencias del buffer
  2. **Cálculo de Q-targets** usando ecuación de Bellman
  3. **Actualización de red** con TD-error
- **Retorno:** Pérdida promedio del lote

#### Algoritmo Q-Learning
```
Q-target = reward + γ * max(Q(next_state)) if not terminal
         = reward                           if terminal

TD-error = Q-target - Q(state, action)
Q(state, action) += learning_rate * TD-error
```

#### Métodos de Utilidad
- `decayEpsilon(double decay_rate)` - Decaimiento de exploración
- `getTotalReward()` - Obtiene recompensa acumulada
- `resetReward()` - Reinicia contador de recompensa
- `setNumActions(int)` - Configura número de acciones

### 3. MetaLearning (Meta-Aprendizaje)

#### Estructura Interna: Task
```cpp
struct Task {
    std::vector<std::vector<double>> support_inputs;   // Conjunto de soporte (entrada)
    std::vector<std::vector<double>> support_targets;  // Conjunto de soporte (objetivo)
    std::vector<std::vector<double>> query_inputs;     // Conjunto de consulta (entrada)
    std::vector<std::vector<double>> query_targets;    // Conjunto de consulta (objetivo)
    
    void addSupportExample(const std::vector<double>& input, const std::vector<double>& target);
    void addQueryExample(const std::vector<double>& input, const std::vector<double>& target);
}
```

#### Constructor
```cpp
MetaLearning(double meta_lr = 0.001, size_t inner_steps = 5)
```
- **meta_lr:** Tasa de aprendizaje meta (outer loop)
- **inner_steps:** Pasos de adaptación interna (inner loop)

#### Métodos Principales

##### addTask()
```cpp
void addTask(const Task& task)
```
- **Funcionalidad:** Añade tarea para meta-entrenamiento
- **Estructura:** Cada tarea tiene conjuntos de soporte y consulta

##### trainMetaBatch()
```cpp
double trainMetaBatch(size_t batch_size,
                     std::function<std::vector<double>(const std::vector<double>&)> forward_pass,
                     std::function<void(const std::vector<double>&)> inner_update,
                     std::function<void(const std::vector<double>&)> meta_update)
```
- **Algoritmo:** MAML (Model-Agnostic Meta-Learning) simplificado
- **Proceso:**
  1. **Inner Loop:** Adaptación rápida en conjunto de soporte
  2. **Outer Loop:** Evaluación en conjunto de consulta
  3. **Meta-update:** Actualización de parámetros meta

#### Algoritmo MAML Simplificado
```
for each task in meta_batch:
    # Inner loop: fast adaptation
    for step in inner_steps:
        for example in support_set:
            output = forward_pass(example.input)
            error = example.target - output
            inner_update(error)
    
    # Outer loop: meta-evaluation
    meta_loss = 0
    for example in query_set:
        output = forward_pass(example.input)
        error = example.target - output
        meta_loss += MSE(error)
    
    meta_update(meta_gradients)
```

#### Métodos de Configuración
- `clearTasks()` - Limpia todas las tareas
- `getNumTasks()` - Obtiene número de tareas
- `setMetaLearningRate(double)` - Actualiza tasa meta
- `setInnerSteps(size_t)` - Configura pasos internos

## Funciones Globales de Interfaz

### Inicialización
```cpp
void initializeLearningProtocols()
```
- **Funcionalidad:** Inicializa instancias globales de todos los protocolos
- **Gestión:** Usa smart pointers para manejo automático de memoria

### Interfaz de Aprendizaje Supervisado
```cpp
void addSupervisedExample(const std::vector<double>& input, 
                         const std::vector<double>& target, 
                         double weight = 1.0)
```
- **Funcionalidad:** Añade ejemplo a instancia global supervisada

### Interfaz de Aprendizaje por Refuerzo
```cpp
void addRLExperience(const std::vector<double>& state, int action, double reward,
                    const std::vector<double>& next_state, bool terminal)
```
- **Funcionalidad:** Añade experiencia a instancia global de RL

```cpp
double getRLTotalReward()
```
- **Funcionalidad:** Obtiene recompensa total acumulada

### Interfaz de Aprendizaje Continuo
```cpp
void startNewContinualTask()
void addContinualExemplar(const std::vector<double>& example)
int getCurrentContinualTask()
```
- **Funcionalidad:** Gestión de tareas continuas y ejemplares

### Interfaz de Meta-Aprendizaje
```cpp
size_t getNumMetaTasks()
```
- **Funcionalidad:** Obtiene número de meta-tareas

## Características Técnicas Avanzadas

### 1. Experience Replay (Aprendizaje por Refuerzo)
- **Buffer circular** con tamaño máximo configurable
- **Muestreo aleatorio** para romper correlaciones temporales
- **Gestión automática** de memoria con eliminación FIFO

### 2. ε-greedy con Decaimiento
- **Exploración inicial** alta para descubrimiento
- **Decaimiento gradual** hacia explotación
- **Mínimo configurable** para mantener exploración

### 3. Meta-Learning MAML
- **Adaptación rápida** en pocas iteraciones
- **Generalización** a nuevas tareas
- **Gradientes de segundo orden** (simplificados)

### 4. Weighted Training Examples
- **Pesos por ejemplo** para importancia relativa
- **Balanceo de clases** automático
- **Curriculum learning** preparado

## Patrones de Diseño

### 1. Strategy Pattern
- **Protocolos intercambiables** según necesidad
- **Interfaces consistentes** entre algoritmos
- **Configuración dinámica** de parámetros

### 2. Template Method Pattern
- **Flujo común** de entrenamiento
- **Hooks específicos** por algoritmo
- **Extensibilidad** para nuevos protocolos

### 3. Singleton Pattern (Global Instances)
- **Instancias globales** para acceso fácil
- **Inicialización lazy** bajo demanda
- **Gestión centralizada** de estado

### 4. Observer Pattern (Implícito)
- **Tracking automático** de métricas
- **Acumulación de recompensas** transparente
- **Logging integrado** de eventos

## Consideraciones de Rendimiento

### Optimizaciones Implementadas
- **Shuffling eficiente** con Mersenne Twister
- **Buffer circular** para experience replay
- **Muestreo aleatorio** optimizado
- **Gestión de memoria** con smart pointers

### Gestión de Memoria
- **RAII** para recursos automáticos
- **Smart pointers** para instancias globales
- **Vectores eficientes** para datos grandes
- **Limpieza automática** de buffers

### Escalabilidad
- **Algoritmos O(n)** para la mayoría de operaciones
- **Memoria lineal** con respecto a datos
- **Paralelización preparada** (sin implementar)

## Integración del Sistema

### Dependencias Internas
- **AdvancedNeuralNetwork** - Red neuronal principal
- **DebugConfig** - Sistema de logging
- **Funciones callback** para forward/backward pass

### Interfaces Externas
- **Funciones de callback** personalizables
- **Configuración dinámica** de parámetros
- **Acceso global** simplificado

### Puntos de Extensión
- **Nuevos protocolos** fácilmente agregables
- **Algoritmos personalizados** por callback
- **Métricas específicas** configurables

## Estado de Implementación

### ✅ Completamente Implementado
- **SupervisedLearning** clase completa (327 líneas)
- **ReinforcementLearning** con Q-learning y experience replay
- **MetaLearning** con algoritmo MAML simplificado
- **Funciones globales** de interfaz
- **Gestión de memoria** con smart pointers

### 🔄 Parcialmente Implementado
- **ContinualLearning** (referenciado pero implementado en otro archivo)
- **Algoritmos simplificados** (sin gradientes reales)
- **Meta-learning** básico (sin gradientes de segundo orden)

### ❌ No Implementado
- **Gradientes reales** de backpropagation
- **Optimizadores avanzados** (Adam, RMSprop)
- **Paralelización** de entrenamiento
- **Validación cruzada** automática
- **Hyperparameter tuning** automático

## Casos de Uso

### 1. Aprendizaje Supervisado
- **Clasificación** con ejemplos etiquetados
- **Regresión** con objetivos continuos
- **Curriculum learning** con pesos adaptativos

### 2. Aprendizaje por Refuerzo
- **Control de agentes** en entornos dinámicos
- **Optimización de políticas** con recompensas
- **Juegos** y simulaciones interactivas

### 3. Meta-Aprendizaje
- **Few-shot learning** con pocas muestras
- **Adaptación rápida** a nuevas tareas
- **Transfer learning** entre dominios

### 4. Protocolos Híbridos
- **Combinación de paradigmas** según necesidad
- **Switching dinámico** entre protocolos
- **Ensemble methods** preparado

## Mejoras Futuras

### Algoritmos Avanzados
- **Backpropagation real** con gradientes
- **Optimizadores modernos** (Adam, AdaGrad, RMSprop)
- **Regularización avanzada** (Dropout, BatchNorm)
- **Algoritmos de RL** modernos (PPO, A3C, SAC)

### Meta-Learning Avanzado
- **MAML completo** con gradientes de segundo orden
- **Reptile** como alternativa más simple
- **Prototypical Networks** para few-shot
- **Neural Architecture Search** (NAS)

### Optimizaciones de Rendimiento
- **Paralelización** de operaciones
- **GPU acceleration** con CUDA/OpenCL
- **Batch processing** eficiente
- **Memory mapping** para datasets grandes

### Funcionalidades Adicionales
- **Validación cruzada** automática
- **Hyperparameter optimization** con Bayesian optimization
- **Ensemble methods** automáticos
- **Active learning** para selección de ejemplos

## Limitaciones Conocidas

### Algoritmos Simplificados
- **Sin gradientes reales** de backpropagation
- **Q-learning básico** sin deep Q-networks
- **MAML simplificado** sin gradientes de segundo orden
- **Métricas simuladas** en algunos casos

### Escalabilidad
- **Procesamiento secuencial** (no paralelo)
- **Memoria limitada** para datasets muy grandes
- **Sin GPU acceleration**
- **Algoritmos O(n²)** en algunos casos

### Funcionalidades
- **Sin validación cruzada** automática
- **Hyperparameter tuning** manual únicamente
- **Sin ensemble methods**
- **Logging básico** sin métricas avanzadas

## Resumen Ejecutivo

El archivo `LearningProtocols.cpp` implementa **protocolos especializados de aprendizaje automático** con **327 líneas** de código especializado. Proporciona:

### Componentes Principales:
- **SupervisedLearning** - Aprendizaje supervisado con MSE y momentum
- **ReinforcementLearning** - Q-learning con ε-greedy y experience replay
- **MetaLearning** - MAML simplificado para few-shot learning
- **Funciones globales** - Interfaz simplificada de acceso

### Algoritmos Implementados:
- ✅ **Aprendizaje Supervisado** con shuffling y pesos por ejemplo
- ✅ **Q-Learning** con experience replay y ε-greedy
- ✅ **MAML simplificado** para meta-aprendizaje
- ✅ **Experience replay** con buffer circular

### Características Destacadas:
- ✅ **Experience replay** con buffer de 10,000 experiencias
- ✅ **ε-greedy con decaimiento** para exploración/explotación
- ✅ **Weighted training examples** para balanceo
- ✅ **Meta-learning** con conjuntos de soporte y consulta
- ✅ **Interfaz global** simplificada
- ✅ **Gestión automática** de memoria con smart pointers
- ✅ **Configuración dinámica** de parámetros

### Estructuras de Datos Especializadas:
- **TrainingExample** - Entrada, objetivo y peso
- **Experience** - Estado, acción, recompensa, siguiente estado
- **Task** - Conjuntos de soporte y consulta para meta-learning

### Funcionalidades Avanzadas:
- **Shuffling automático** de datos de entrenamiento
- **Buffer circular** con gestión automática de tamaño
- **Muestreo aleatorio** para experience replay
- **Adaptación rápida** en meta-learning
- **Tracking automático** de recompensas totales

### Arquitectura Robusta:
- **Patrones de diseño** bien implementados (Strategy, Template Method, Singleton)
- **Interfaces consistentes** entre protocolos
- **Extensibilidad** para nuevos algoritmos
- **Gestión de memoria** automática

### Estado Actual:
- **Implementación completa** de funcionalidades básicas
- **Algoritmos simplificados** pero funcionales
- **Base sólida** para extensiones avanzadas
- **Interfaz global** production-ready

Este sistema proporciona una **base robusta y extensible** para protocolos especializados de aprendizaje automático, con arquitectura preparada para algoritmos avanzados, gradientes reales y optimizaciones de rendimiento.