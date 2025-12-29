# StateMachine - Documentación

## Información General

**Archivo:** `StateMachine.cpp`  
**Ubicación:** `src/utils/StateMachine.cpp`  
**Propósito:** Sistema de máquina de estados para gestión de comportamiento y transiciones  
**Autor:** Joaquín Sturtz - NetechAI  
**Licencia:** GNU Affero General Public License v3.0  

## Estado de Implementación

### ✅ IMPLEMENTADO
- **Estructura básica de StateMachine**: Funcional
- **Estados predefinidos**: 12 estados implementados
- **Transiciones básicas**: Sistema de transiciones funcional
- **Gestión de eventos**: Cola de eventos con prioridad
- **BehavioralStateManager**: Sistema de gestión de comportamiento
- **Funciones globales**: API global funcional

### ⚠️ PARCIALMENTE IMPLEMENTADO
- **Callbacks de estado**: Estructura presente pero sin implementación específica
- **Validación de transiciones**: Básica, sin validaciones complejas
- **Métricas de rendimiento**: Tiempo básico, sin métricas avanzadas

### ❌ NO IMPLEMENTADO
- **Persistencia de estado**: No hay guardado/carga de estados
- **Configuración externa**: No hay carga desde archivos de configuración
- **Eventos complejos**: Solo eventos básicos con delay
- **Thread safety**: Sin protección para acceso concurrente

## Descripción

El sistema `StateMachine` implementa una máquina de estados básica pero funcional para gestionar el comportamiento del sistema de IA. Incluye 12 estados predefinidos, transiciones controladas y un sistema de gestión de comportamiento adaptativo con niveles de activación y estrés.

## Estructuras de Datos Implementadas

### State ✅ IMPLEMENTADO
Estructura que define un estado del sistema:

```cpp
struct State {
    StateType type;                             // Tipo de estado (enum)
    std::string name;                           // Nombre del estado
    std::vector<std::string> allowed_transitions; // Transiciones permitidas
    std::function<void()> on_enter;            // Función al entrar (estructura presente)
    std::function<void()> on_exit;             // Función al salir (estructura presente)
    std::function<void(double)> on_update;     // Función de actualización (estructura presente)
};
```

**Estado real**: Estructura implementada, callbacks definidos pero sin lógica específica.

### PendingEvent ✅ IMPLEMENTADO
Estructura para eventos pendientes de procesamiento:

```cpp
struct PendingEvent {
    std::string event;                         // Nombre del evento
    double trigger_time;                       // Tiempo de activación
    
    bool operator>(const PendingEvent& other) const; // Comparador para cola de prioridad
};
```

**Estado real**: Completamente implementado con cola de prioridad funcional.

## Enumeraciones Implementadas

### StateType ✅ IMPLEMENTADO
Estados del sistema (12 estados):

```cpp
enum class StateType {
    IDLE,               // Sistema inactivo ✅
    LEARNING,           // Modo de aprendizaje ✅
    INFERENCE,          // Modo de inferencia ✅
    ADAPTATION,         // Adaptación ✅
    CONSOLIDATION,      // Consolidación ✅
    EXPLORATION,        // Exploración ✅
    EXPLOITATION,       // Explotación ✅
    ATTENTION_FOCUS,    // Foco de atención ✅
    MEMORY_RECALL,      // Recuperación de memoria ✅
    DECISION_MAKING,    // Toma de decisiones ✅
    ERROR_CORRECTION,   // Corrección de errores ✅
    OPTIMIZATION        // Optimización ✅
};
```

### BehaviorMode ✅ IMPLEMENTADO
Modos de comportamiento del sistema:

```cpp
enum class BehaviorMode {
    PASSIVE,           // Comportamiento pasivo ✅
    ACTIVE_LEARNING,   // Aprendizaje activo ✅
    PERFORMANCE,       // Modo de alto rendimiento ✅
    MAINTENANCE,       // Modo de mantenimiento ✅
    EMERGENCY          // Modo de emergencia ✅
};
```

## Clase StateMachine ✅ IMPLEMENTADO

### Métodos Públicos Implementados

#### `update(double dt)` ✅
- Actualiza tiempo total
- Ejecuta callback on_update del estado actual
- Procesa eventos pendientes

#### `transition(const std::string& trigger)` ✅
- Verifica transiciones permitidas
- Mapea triggers a estados específicos
- Retorna true/false según éxito

#### `forceTransition(StateType new_state)` ✅
- Fuerza transición sin validar permisos
- Ejecuta callbacks on_exit y on_enter

#### `getCurrentState()` ✅
- Retorna StateType actual

#### `getCurrentStateName()` ✅
- Retorna nombre legible del estado

#### `getStateTime()` ✅
- Retorna tiempo transcurrido en estado actual

#### `getTotalTime()` ✅
- Retorna tiempo total de ejecución

#### `addEvent(const std::string& event, double delay)` ✅
- Añade evento a cola con delay

#### `getAvailableTransitions()` ✅
- Retorna transiciones disponibles desde estado actual

#### `reset()` ✅
- Reinicia a estado IDLE
- Limpia cola de eventos
- Reinicia contadores de tiempo

## Clase BehavioralStateManager ✅ IMPLEMENTADO

### Atributos Implementados

- **`BehaviorMode current_mode`**: Modo actual ✅
- **`double arousal_level`**: Nivel de activación (0.0-1.0) ✅
- **`double stress_level`**: Nivel de estrés (0.0-1.0) ✅
- **`StateMachine state_machine`**: Instancia de máquina de estados ✅

### Métodos Implementados

#### `update(double dt)` ✅
- Actualiza StateMachine
- Actualiza niveles de activación y estrés
- Adapta modo de comportamiento

#### `setArousalLevel(double level)` ✅
- Establece nivel de activación con validación de rango

#### `setStressLevel(double level)` ✅
- Establece nivel de estrés con validación de rango

#### `triggerEmergency()` ✅
- Activa modo de emergencia
- Fuerza transición a ERROR_CORRECTION

#### `resetToNormal()` ✅
- Retorna a modo PASSIVE
- Reinicia niveles y StateMachine

### Métodos Privados Implementados

#### `updateArousalAndStress(double dt)` ✅
- Decaimiento natural de niveles
- Ajuste basado en estado actual

#### `adaptBehaviorMode()` ✅
- Selecciona modo basado en niveles de estrés y activación

## Funciones Globales ✅ IMPLEMENTADAS

### Gestión de Estado Principal

#### `initializeStateMachine()` ✅
Inicializa el gestor de comportamiento global.

#### `updateStateMachine(double dt)` ✅
Actualiza el sistema global.

#### `transitionState(const std::string& trigger)` ✅
Realiza transición en el sistema global.

#### `getCurrentStateName()` ✅
Retorna el estado actual del sistema global.

### Gestión de Comportamiento

#### `setArousalLevel(double level)` ✅
Establece activación en el sistema global.

#### `setStressLevel(double level)` ✅
Establece estrés en el sistema global.

#### `getArousalLevel()` ✅
Obtiene nivel de activación actual.

#### `getStressLevel()` ✅
Obtiene nivel de estrés actual.

#### `triggerEmergencyMode()` ✅
Activa emergencia en el sistema global.

#### `resetStateMachine()` ✅
Reinicia el sistema global.

## Estados y Transiciones Implementadas

### Transiciones por Estado ✅
- **IDLE**: → start, learn, infer
- **LEARNING**: → consolidate, adapt, stop
- **INFERENCE**: → learn, stop, decide
- **ADAPTATION**: → continue_learning, consolidate
- **CONSOLIDATION**: → complete, learn
- **EXPLORATION**: → exploit, learn
- **EXPLOITATION**: → explore, stop
- **ATTENTION_FOCUS**: → process, recall
- **MEMORY_RECALL**: → decide, focus
- **DECISION_MAKING**: → execute, recall
- **ERROR_CORRECTION**: → adapt, learn
- **OPTIMIZATION**: → complete, adapt

### Mapeo de Triggers ✅
- `learn` → LEARNING
- `infer` → INFERENCE
- `adapt` → ADAPTATION
- `consolidate` → CONSOLIDATION
- `explore` → EXPLORATION
- `exploit` → EXPLOITATION
- `focus` → ATTENTION_FOCUS
- `recall` → MEMORY_RECALL
- `decide` → DECISION_MAKING
- `correct` → ERROR_CORRECTION
- `optimize` → OPTIMIZATION
- `stop/complete` → IDLE

## ❌ Funcionalidades No Implementadas

### Callbacks Específicos
- **on_enter**: Estructura presente pero sin lógica específica
- **on_exit**: Estructura presente pero sin lógica específica
- **on_update**: Estructura presente pero sin lógica específica

### Validaciones Avanzadas
- **Validación de transiciones complejas**: Solo validación básica
- **Condiciones de transición**: Sin condiciones específicas
- **Validación de estado**: Sin verificación de integridad

### Persistencia
- **Guardado de estado**: No implementado
- **Carga de estado**: No implementado
- **Configuración externa**: No implementado

### Thread Safety
- **Mutex**: No implementado
- **Acceso concurrente**: No protegido
- **Operaciones atómicas**: No implementadas

### Eventos Avanzados
- **Parámetros de eventos**: Solo nombre y delay
- **Prioridad de eventos**: No implementada
- **Cancelación de eventos**: No implementada

### Métricas Avanzadas
- **Historial de estados**: No implementado
- **Estadísticas de transiciones**: No implementadas
- **Métricas de rendimiento**: Solo tiempo básico

## Casos de Uso Actuales ✅

### Uso Básico
```cpp
// Inicializar sistema
initializeStateMachine();

// Realizar transiciones
transitionState("learn");
transitionState("consolidate");

// Consultar estado
std::string current = getCurrentStateName();

// Actualizar sistema
updateStateMachine(0.016); // 60 FPS
```

### Gestión de Comportamiento
```cpp
// Establecer niveles
setArousalLevel(0.8);
setStressLevel(0.3);

// El sistema adapta automáticamente el comportamiento
updateStateMachine(0.016);

// Emergencia
triggerEmergencyMode();
```

## Evaluación General

- **Estructura**: ✅ Bien diseñada y funcional
- **Implementación básica**: ✅ Completamente funcional
- **Estados y transiciones**: ✅ Sistema robusto implementado
- **Gestión de comportamiento**: ✅ Sistema adaptativo funcional
- **Funcionalidades avanzadas**: ❌ Callbacks, persistencia, thread safety
- **Usabilidad actual**: ✅ Funcional para casos de uso básicos e intermedios

## Próximos Pasos Recomendados

1. **Implementar callbacks específicos** para cada estado
2. **Agregar thread safety** con mutex
3. **Implementar persistencia** de estado
4. **Agregar validaciones avanzadas** de transiciones
5. **Implementar métricas detalladas** de rendimiento
6. **Agregar configuración externa** desde archivos
- Mantiene rango [0.0, 1.0]
- Puede disparar cambios de comportamiento

#### `updateStressLevel(double delta)`
Actualiza el nivel de estrés:
- Aplica delta al nivel actual
- Mantiene rango [0.0, 1.0]
- Monitorea umbrales críticos

#### `adaptBehaviorMode()`
Adapta el modo de comportamiento:
- Evalúa niveles de activación y estrés
- Selecciona modo óptimo
- Ejecuta transición si es necesaria

#### `triggerEmergencyMode(const std::string& reason)`
Activa modo de emergencia:
- Fuerza transición inmediata
- Registra razón de activación
- Implementa protocolos de seguridad

#### `resetEmergencyMode()`
Desactiva modo de emergencia:
- Retorna a modo anterior
- Valida condiciones de seguridad
- Registra recuperación

### Métodos de Configuración

#### `setModeThreshold(BehaviorMode mode, double threshold)`
Configura umbral para un modo específico.

#### `setArousalDecayRate(double rate)`
Establece tasa de decaimiento de activación.

#### `setStressDecayRate(double rate)`
Establece tasa de decaimiento de estrés.

## Funciones Globales

### Gestión de Estado Principal

#### `initializeStateMachine()`
Inicializa el sistema de máquina de estados global.

#### `addGlobalState(const std::string& name, const State& state)`
Añade estado al sistema global.

#### `transitionGlobalState(const std::string& new_state)`
Realiza transición en el sistema global.

#### `processGlobalEvent(const std::string& event_name, const std::map<std::string, std::string>& parameters)`
Procesa evento en el sistema global.

#### `getCurrentGlobalState()`
Retorna el estado actual del sistema global.

#### `updateGlobalStateMachine()`
Actualiza el sistema global.

### Gestión de Comportamiento

#### `initializeBehavioralManager()`
Inicializa el gestor de comportamiento global.

#### `updateGlobalArousal(double delta)`
Actualiza activación en el sistema global.

#### `updateGlobalStress(double delta)`
Actualiza estrés en el sistema global.

#### `adaptGlobalBehavior()`
Adapta comportamiento en el sistema global.

#### `triggerGlobalEmergency(const std::string& reason)`
Activa emergencia en el sistema global.

#### `resetGlobalEmergency()`
Desactiva emergencia en el sistema global.

## Estados Predefinidos

### IDLE
- **Propósito**: Estado de reposo del sistema
- **Transiciones**: Puede ir a LEARNING, INFERENCE, MAINTENANCE
- **Comportamiento**: Monitoreo pasivo, bajo consumo

### LEARNING
- **Propósito**: Modo de entrenamiento activo
- **Transiciones**: Puede ir a IDLE, INFERENCE, OPTIMIZATION
- **Comportamiento**: Procesamiento intensivo, actualización de parámetros

### INFERENCE
- **Propósito**: Modo de predicción/inferencia
- **Transiciones**: Puede ir a IDLE, LEARNING, OPTIMIZATION
- **Comportamiento**: Procesamiento de consultas, respuestas rápidas

### OPTIMIZATION
- **Propósito**: Optimización de parámetros
- **Transiciones**: Puede ir a cualquier estado
- **Comportamiento**: Ajuste de hiperparámetros, mejora de rendimiento

### ERROR
- **Propósito**: Manejo de errores críticos
- **Transiciones**: Puede ir a MAINTENANCE o IDLE
- **Comportamiento**: Diagnóstico, recuperación de errores

### MAINTENANCE
- **Propósito**: Mantenimiento del sistema
- **Transiciones**: Puede ir a IDLE
- **Comportamiento**: Limpieza, optimización, verificaciones

## Eventos del Sistema

### Eventos de Control
- **START**: Inicia operación
- **STOP**: Detiene operación
- **PAUSE**: Pausa temporalmente
- **RESUME**: Reanuda operación
- **RESET**: Reinicia sistema

### Eventos de Aprendizaje
- **TRAINING_START**: Inicia entrenamiento
- **TRAINING_COMPLETE**: Completa entrenamiento
- **VALIDATION_REQUIRED**: Requiere validación
- **MODEL_UPDATED**: Modelo actualizado

### Eventos de Rendimiento
- **PERFORMANCE_DEGRADED**: Rendimiento degradado
- **MEMORY_LOW**: Memoria baja
- **CPU_HIGH**: CPU alto
- **OPTIMIZATION_NEEDED**: Optimización necesaria

### Eventos de Error
- **CRITICAL_ERROR**: Error crítico
- **RECOVERY_NEEDED**: Recuperación necesaria
- **SYSTEM_UNSTABLE**: Sistema inestable

## Casos de Uso

### Ciclo de Entrenamiento
```cpp
// Inicializar sistema
initializeStateMachine();

// Configurar estados de entrenamiento
addGlobalState("TRAINING", training_state);
addGlobalState("VALIDATION", validation_state);

// Ejecutar ciclo
transitionGlobalState("TRAINING");
processGlobalEvent("TRAINING_START", {});
```

### Gestión de Emergencias
```cpp
// Monitorear condiciones críticas
if (memory_usage > 0.95) {
    triggerGlobalEmergency("High memory usage");
}

// Recuperación automática
if (system_stable) {
    resetGlobalEmergency();
}
```

### Adaptación de Comportamiento
```cpp
// Actualizar niveles basado en carga de trabajo
updateGlobalArousal(workload_delta);
updateGlobalStress(error_rate_delta);

// Adaptar comportamiento automáticamente
adaptGlobalBehavior();
```

## Patrones de Diseño Implementados

### State Pattern
- Encapsulación de comportamiento por estado
- Transiciones controladas y validadas
- Extensibilidad para nuevos estados

### Observer Pattern
- Notificación de cambios de estado
- Eventos asíncronos
- Desacoplamiento de componentes

### Strategy Pattern
- Diferentes estrategias de comportamiento
- Selección dinámica de estrategia
- Adaptación basada en contexto

## Optimizaciones de Rendimiento

### Gestión de Eventos
- Cola de prioridad para eventos
- Procesamiento asíncrono
- Limpieza automática de eventos antiguos

### Transiciones de Estado
- Validación rápida de transiciones
- Cache de transiciones válidas
- Minimización de overhead

### Monitoreo de Rendimiento
- Métricas de tiempo en cada estado
- Detección de estados problemáticos
- Optimización automática de umbrales

## Dependencias

- **STL**: `<map>`, `<queue>`, `<string>`, `<functional>`, `<chrono>`, `<mutex>`
- **Threading**: Para acceso concurrente seguro
- **Timing**: Para medición de tiempo y timeouts

## Consideraciones de Diseño

### Thread Safety
- Todas las operaciones son thread-safe
- Uso de mutex para proteger estado compartido
- Minimización de contención de locks

### Extensibilidad
- Fácil adición de nuevos estados
- Configuración flexible de transiciones
- Soporte para eventos personalizados

### Robustez
- Manejo de errores en transiciones
- Recuperación automática de estados inconsistentes
- Validación de integridad del sistema

### Eficiencia
- Procesamiento optimizado de eventos
- Transiciones rápidas entre estados
- Mínimo overhead en operaciones frecuentes