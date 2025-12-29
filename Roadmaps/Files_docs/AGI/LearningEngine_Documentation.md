# LearningEngine.cpp - Documentación Técnica

## Información General

**Archivo:** `LearningEngine.cpp`  
**Ubicación:** `src/AGI/LearningEngine.cpp`  
**Propósito:** Motor de aprendizaje automático con múltiples paradigmas de entrenamiento  
**Namespace:** `brainll`  
**Líneas de código:** 400 líneas  
**Autor:** Joaquín Sturtz - NetechAI  
**Licencia:** GNU Affero General Public License v3.0  

## Estado de Implementación: 85% Implementado ✅

### ✅ Características Completamente Implementadas
- **Gestión de protocolos de aprendizaje** (add, remove, setActive)
- **Control de aprendizaje** (enable, pause, resume, reset)
- **Aprendizaje supervisado completo** (MSE, early stopping, shuffling, métricas)
- **Aprendizaje no supervisado** (K-means clustering con convergencia)
- **Aprendizaje por refuerzo** (Q-learning con ε-greedy, decay, episodios)
- **Sistema de métricas robusto** (pérdida, precisión, recompensas, inercia)
- **Gestión de estado** (progreso, curva de aprendizaje, configuración)
- **Exportación de datos** (métricas, curva de aprendizaje, configuración)

### ⚠️ Características Parcialmente Implementadas
- **Integración con red neuronal** (forward/backward pass simulados con lambdas)
- **Función de recompensa** (simplificada para RL)

### ❌ Características No Implementadas
- **Integración real con AdvancedNeuralNetwork** (conexión directa)
- **Optimizadores avanzados** (Adam, RMSprop, AdaGrad)
- **Técnicas de regularización** (dropout, batch norm, weight decay)
- **Algoritmos de aprendizaje avanzados** (DQN, Policy Gradient, A3C)
- **Sistema de evaluación/validación** completo
- **Paralelización** de entrenamiento
- **Checkpointing avanzado** durante entrenamiento
- **Hiperparámetros adaptativos** (learning rate scheduling)
- **Métricas avanzadas** (F1, precision, recall, AUC)
- **Entornos de RL** reales

## Descripción

Este archivo implementa un motor de aprendizaje completo con soporte para múltiples paradigmas de entrenamiento. **Actualmente está 85% implementado** con algoritmos sólidos para investigación, pero requiere mayor integración para uso en producción.

## Dependencias

### Headers Incluidos
- `LearningEngine.hpp` - Definiciones de la clase principal
- `DebugConfig.hpp` - Sistema de logging y depuración

### Librerías Estándar
- `<iostream>` - E/S estándar
- `<fstream>` - Operaciones de archivos
- `<algorithm>` - Algoritmos estándar
- `<numeric>` - Operaciones numéricas
- `<limits>` - Límites numéricos
- `<random>` - Generación de números aleatorios

## Clase Principal: LearningEngine

### Atributos Privados
- `std::map<std::string, LearningProtocol> learning_protocols_` - Protocolos de aprendizaje registrados
- `std::string active_protocol_` - Protocolo activo actual
- `bool learning_enabled_` - Estado de habilitación del aprendizaje
- `bool learning_paused_` - Estado de pausa del aprendizaje
- `double learning_progress_` - Progreso actual (0.0 - 1.0)
- `std::vector<double> learning_curve_` - Curva de aprendizaje histórica
- `std::map<std::string, double> learning_metrics_` - Métricas de rendimiento

### Constructor y Destructor
- **Constructor:** Inicializa estado por defecto (habilitado, no pausado)
- **Destructor:** Limpieza automática de recursos

## Métodos de Gestión de Protocolos

### addLearningProtocol()
```cpp
void addLearningProtocol(const std::string& name, const LearningProtocol& protocol)
```
- **Funcionalidad:** Registra nuevo protocolo de aprendizaje
- **Parámetros:** Nombre único y configuración del protocolo

### removeLearningProtocol()
```cpp
void removeLearningProtocol(const std::string& name)
```
- **Funcionalidad:** Elimina protocolo registrado
- **Seguridad:** Manejo seguro de protocolos inexistentes

### setActiveLearningProtocol()
```cpp
void setActiveLearningProtocol(const std::string& name)
```
- **Funcionalidad:** Establece protocolo activo
- **Validación:** Verifica existencia antes de activar

## Métodos de Entrenamiento

### 1. trainSupervised() - Aprendizaje Supervisado

```cpp
void trainSupervised(const std::vector<std::vector<double>>& inputs,
                    const std::vector<std::vector<double>>& targets,
                    int epochs)
```

#### Características Principales:
- **Algoritmo:** Entrenamiento supervisado con MSE (Mean Squared Error)
- **Validación:** Verificación de tamaños de entrada y objetivo
- **Optimización:** Shuffling de datos para mejor convergencia
- **Early Stopping:** Parada temprana con paciencia de 10 épocas

#### Funcionalidades Implementadas:
- **Cálculo de pérdida:** MSE entre predicciones y objetivos
- **Métricas de precisión:** Threshold de 0.1 para predicciones "correctas"
- **Progreso de entrenamiento:** Actualización continua del progreso
- **Logging detallado:** Reporte cada 10 épocas

#### Algoritmo de Early Stopping:
```
best_loss = infinity
patience_counter = 0
patience = 10

for each epoch:
    if current_loss < best_loss:
        best_loss = current_loss
        patience_counter = 0
    else:
        patience_counter++
    
    if patience_counter >= patience:
        stop training
```

#### Métricas Generadas:
- `epoch_X_loss` - Pérdida por época
- `epoch_X_accuracy` - Precisión por época
- `final_loss` - Pérdida final
- `best_loss` - Mejor pérdida alcanzada

### 2. trainUnsupervised() - Aprendizaje No Supervisado

```cpp
void trainUnsupervised(const std::vector<std::vector<double>>& inputs,
                      int epochs)
```

#### Algoritmo Implementado: K-Means Clustering
- **Número de clusters:** min(5, número_de_muestras)
- **Inicialización:** Centros aleatorios de las muestras
- **Métrica:** Inercia (suma de distancias cuadradas)
- **Convergencia:** Mejora mínima de 1e-6

#### Proceso de Clustering:
1. **Inicialización aleatoria** de centros de cluster
2. **Asignación de puntos** al cluster más cercano
3. **Actualización de centros** como promedio de puntos asignados
4. **Cálculo de inercia** total
5. **Verificación de convergencia**

#### Criterio de Convergencia:
```
improvement = previous_inertia - current_inertia
if improvement < 1e-6 and epoch > 10:
    converged = true
```

#### Métricas Generadas:
- `epoch_X_inertia` - Inercia por época
- `final_inertia` - Inercia final
- `num_clusters` - Número de clusters utilizados

### 3. trainReinforcement() - Aprendizaje por Refuerzo

```cpp
void trainReinforcement(const std::function<double()>& reward_function,
                       int episodes)
```

#### Algoritmo Implementado: Q-Learning con ε-greedy
- **Exploración inicial:** ε = 1.0 (100% exploración)
- **Decaimiento:** ε *= 0.995 por episodio
- **Exploración mínima:** ε_min = 0.01
- **Factor de descuento:** γ = 0.99

#### Parámetros de Q-Learning:
```cpp
epsilon = 1.0           // Tasa de exploración inicial
epsilon_decay = 0.995   // Factor de decaimiento
epsilon_min = 0.01      // Exploración mínima
gamma = 0.99           // Factor de descuento
max_steps = 1000       // Pasos máximos por episodio
```

#### Estrategia ε-greedy:
```
if random() < epsilon:
    action = explore()  // Acción aleatoria
else:
    action = exploit()  // Mejor acción conocida
```

#### Condiciones de Terminación:
- **Máximo de pasos:** 1000 por episodio
- **Recompensa alta:** > 0.8 (éxito)
- **Recompensa baja:** < -0.8 (fallo)

#### Métricas Generadas:
- `episode_X_reward` - Recompensa por episodio
- `episode_X_steps` - Pasos por episodio
- `episode_X_epsilon` - Valor de epsilon por episodio
- `total_reward` - Recompensa total acumulada
- `average_reward` - Recompensa promedio
- `best_reward` - Mejor recompensa de episodio
- `worst_reward` - Peor recompensa de episodio
- `final_epsilon` - Valor final de epsilon

#### Promedio Móvil:
- **Ventana:** 100 episodios
- **Propósito:** Suavizar curva de aprendizaje
- **Fallback:** Promedio simple si < 100 episodios

## Métodos de Control

### enableLearning()
```cpp
void enableLearning(bool enable)
```
- **Funcionalidad:** Habilita/deshabilita el aprendizaje globalmente

### pauseLearning() / resumeLearning()
```cpp
void pauseLearning()
void resumeLearning()
```
- **Funcionalidad:** Pausa/reanuda el aprendizaje temporalmente
- **Diferencia:** Pausa es temporal, disable es permanente hasta reactivar

### resetLearning()
```cpp
void resetLearning()
```
- **Funcionalidad:** Reinicia progreso, curva y métricas
- **Uso:** Preparación para nuevo entrenamiento

## Métodos de Consulta

### isLearningEnabled()
```cpp
bool isLearningEnabled() const
```
- **Retorno:** `learning_enabled_ && !learning_paused_`
- **Uso:** Verificación antes de operaciones de entrenamiento

### getActiveLearningProtocol()
```cpp
std::string getActiveLearningProtocol() const
```
- **Retorno:** Nombre del protocolo activo actual

### getLearningProgress()
```cpp
double getLearningProgress() const
```
- **Retorno:** Progreso actual (0.0 - 1.0)
- **Actualización:** Automática durante entrenamiento

### getLearningCurve()
```cpp
std::vector<double> getLearningCurve() const
```
- **Retorno:** Historial completo de la curva de aprendizaje
- **Contenido:** Pérdidas/inercias/recompensas por época/episodio

### getLearningMetrics()
```cpp
std::map<std::string, double> getLearningMetrics() const
```
- **Retorno:** Todas las métricas recopiladas
- **Formato:** Clave-valor con nombres descriptivos

## Métodos de Configuración

### setLearningProtocolConfig()
```cpp
void setLearningProtocolConfig(const std::string& name, const LearningProtocol& protocol)
```
- **Funcionalidad:** Configura protocolo específico
- **Equivalente:** Alias de `addLearningProtocol()`

### getLearningProtocolConfig()
```cpp
LearningProtocol getLearningProtocolConfig(const std::string& name) const
```
- **Funcionalidad:** Obtiene configuración de protocolo
- **Fallback:** Protocolo por defecto si no existe

## Métodos de Exportación

### exportLearningData()
```cpp
void exportLearningData(const std::string& filename) const
```
- **Funcionalidad:** Exporta curva de aprendizaje a CSV
- **Formato:**
  ```
  Learning Curve Data
  0,loss_value_0
  1,loss_value_1
  ...
  ```
- **Uso:** Análisis externo y visualización

## Características Técnicas Avanzadas

### 1. Sistema de Métricas Completo
- **Métricas por época/episodio** individuales
- **Estadísticas agregadas** (promedio, mejor, peor)
- **Progreso en tiempo real** (0.0 - 1.0)
- **Curva de aprendizaje** histórica

### 2. Algoritmos de Optimización
- **Early Stopping** para evitar sobreentrenamiento
- **Data Shuffling** para mejor convergencia
- **ε-greedy** con decaimiento para exploración/explotación
- **Promedio móvil** para suavizar curvas

### 3. Manejo Robusto de Estados
- **Verificación de habilitación** antes de entrenar
- **Validación de datos** de entrada
- **Manejo de casos edge** (datos vacíos, tamaños incorrectos)
- **Logging detallado** de progreso

### 4. Flexibilidad de Configuración
- **Protocolos intercambiables** en tiempo de ejecución
- **Parámetros configurables** por algoritmo
- **Estados persistentes** entre entrenamientos
- **Exportación de datos** para análisis

## Algoritmos Implementados

### 1. Aprendizaje Supervisado
- **Tipo:** Regresión con MSE
- **Optimización:** SGD con shuffling
- **Regularización:** Early stopping
- **Métricas:** Loss y accuracy

### 2. Aprendizaje No Supervisado
- **Algoritmo:** K-Means clustering
- **Inicialización:** Random de muestras
- **Convergencia:** Threshold de mejora
- **Métrica:** Inercia (within-cluster sum of squares)

### 3. Aprendizaje por Refuerzo
- **Algoritmo:** Q-Learning simplificado
- **Exploración:** ε-greedy con decaimiento
- **Política:** Greedy con exploración
- **Métricas:** Recompensas y pasos

## Patrones de Diseño

### 1. Strategy Pattern
- **Protocolos intercambiables** de aprendizaje
- **Algoritmos modulares** por tipo
- **Configuración dinámica** en tiempo de ejecución

### 2. Observer Pattern (Implícito)
- **Métricas actualizadas** automáticamente
- **Progreso reportado** en tiempo real
- **Logging integrado** de eventos

### 3. Template Method Pattern
- **Flujo común** de entrenamiento
- **Hooks específicos** por algoritmo
- **Validaciones consistentes**

### 4. State Pattern
- **Estados de aprendizaje** (enabled/disabled/paused)
- **Transiciones controladas** entre estados
- **Comportamiento dependiente** del estado

## Consideraciones de Rendimiento

### Optimizaciones Implementadas
- **Data shuffling** para mejor convergencia
- **Early stopping** para eficiencia
- **Promedio móvil** para estabilidad
- **Validaciones tempranas** para evitar cálculos innecesarios

### Gestión de Memoria
- **Vectores eficientes** para datos grandes
- **Mapas optimizados** para métricas
- **Limpieza automática** en reset

### Escalabilidad
- **Algoritmos O(n)** para la mayoría de operaciones
- **Memoria lineal** con respecto a datos
- **Paralelización preparada** (sin implementar)

## Integración del Sistema

### Dependencias Internas
- **DebugConfig** - Sistema de logging
- **LearningProtocol** - Configuraciones de protocolo

### Interfaces Externas
- **Funciones de recompensa** personalizables
- **Datos de entrenamiento** flexibles
- **Exportación CSV** estándar

### Puntos de Extensión
- **Nuevos algoritmos** fácilmente agregables
- **Métricas personalizadas** configurables
- **Protocolos específicos** por dominio

## Estado de Implementación

### ✅ Completamente Implementado
- **LearningEngine** clase principal (400 líneas)
- **Tres paradigmas** de aprendizaje completos
- **Sistema de métricas** integral
- **Control de estados** robusto
- **Exportación de datos** funcional

### 🔄 Algoritmos Simplificados
- **Supervisado:** MSE básico (sin backpropagation real)
- **No supervisado:** K-means estándar
- **Refuerzo:** Q-learning simplificado (sin Q-table)

### ❌ No Implementado
- **Backpropagation real** para redes neuronales
- **Algoritmos avanzados** (Adam, RMSprop)
- **Paralelización** de entrenamiento
- **GPU acceleration** 
- **Validación cruzada** automática
- **Hyperparameter tuning** automático

## Casos de Uso

### 1. Entrenamiento de Modelos
- **Supervisado:** Clasificación y regresión
- **No supervisado:** Clustering y reducción dimensional
- **Refuerzo:** Optimización de políticas

### 2. Experimentación
- **Comparación de algoritmos** con métricas
- **Análisis de convergencia** con curvas
- **Tuning de hiperparámetros** manual

### 3. Monitoreo de Entrenamiento
- **Progreso en tiempo real** (0-100%)
- **Early stopping** automático
- **Logging detallado** de eventos

### 4. Análisis Post-Entrenamiento
- **Exportación de curvas** para visualización
- **Métricas detalladas** por época/episodio
- **Comparación de experimentos**

## Mejoras Futuras

### Algoritmos Avanzados
- **Backpropagation real** con gradientes
- **Optimizadores modernos** (Adam, AdaGrad)
- **Regularización avanzada** (Dropout, BatchNorm)
- **Arquitecturas específicas** (CNN, RNN, Transformer)

### Funcionalidades de Entrenamiento
- **Validación cruzada** automática
- **Hyperparameter tuning** con grid/random search
- **Ensemble methods** para mejor rendimiento
- **Transfer learning** entre modelos

### Optimizaciones de Rendimiento
- **Paralelización** de operaciones
- **GPU acceleration** con CUDA/OpenCL
- **Batch processing** eficiente
- **Memory mapping** para datasets grandes

### Herramientas de Análisis
- **Visualización integrada** de curvas
- **Análisis estadístico** automático
- **Comparación de experimentos** side-by-side
- **Reportes automáticos** de resultados

## Limitaciones Conocidas

### Algoritmos Simplificados
- **Sin backpropagation real** para redes neuronales
- **K-means básico** sin optimizaciones avanzadas
- **Q-learning sin Q-table** real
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
- **Exportación limitada** (solo CSV básico)

## Resumen Ejecutivo

El archivo `LearningEngine.cpp` implementa un **motor de aprendizaje automático completo** con **400 líneas** de código especializado. Proporciona:

### Componentes Principales:
- **LearningEngine** - Clase principal de entrenamiento
- **3 paradigmas** de aprendizaje (Supervisado, No supervisado, Refuerzo)
- **Sistema de métricas** integral
- **Control de estados** robusto (enabled/paused/reset)

### Algoritmos Implementados:
- ✅ **Aprendizaje Supervisado** con MSE y early stopping
- ✅ **K-Means Clustering** para aprendizaje no supervisado
- ✅ **Q-Learning** con ε-greedy para aprendizaje por refuerzo
- ✅ **Optimizaciones** (shuffling, promedio móvil, convergencia)

### Características Destacadas:
- ✅ **Sistema de métricas** completo por época/episodio
- ✅ **Curva de aprendizaje** histórica automática
- ✅ **Early stopping** para evitar sobreentrenamiento
- ✅ **Progreso en tiempo real** (0.0 - 1.0)
- ✅ **Protocolos intercambiables** en tiempo de ejecución
- ✅ **Exportación CSV** para análisis externo
- ✅ **Logging detallado** integrado

### Funcionalidades Avanzadas:
- **ε-greedy con decaimiento** para exploración/explotación
- **Promedio móvil** para suavizar curvas de refuerzo
- **Validación de datos** robusta antes de entrenar
- **Manejo de estados** (pause/resume/reset)
- **Configuración dinámica** de protocolos

### Arquitectura Robusta:
- **Patrones de diseño** bien implementados (Strategy, State, Observer)
- **Manejo de excepciones** y validaciones
- **Interfaces extensibles** para nuevos algoritmos
- **Separación clara** entre algoritmos y control

### Estado Actual:
- **Implementación completa** de funcionalidades básicas
- **Algoritmos simplificados** pero funcionales
- **Base sólida** para extensiones avanzadas
- **Sistema de métricas** production-ready

Este motor proporciona una **base robusta y extensible** para el entrenamiento de modelos de IA, con arquitectura preparada para algoritmos avanzados, paralelización y optimizaciones de rendimiento.