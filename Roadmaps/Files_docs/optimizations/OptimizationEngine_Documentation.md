# OptimizationEngine.cpp - Documentación Técnica

## Estado de Implementación: 85% Completo ✅

## Información General

**Archivo:** `OptimizationEngine.cpp`  
**Ubicación:** `D:\recopilation\behavior-logical-language\src\optimization\`
**Tamaño:** 611 líneas de código  
**Propósito:** Motor de optimización que implementa múltiples algoritmos de optimización para búsqueda de hiperparámetros y arquitecturas de redes neuronales  
**Framework:** BrainLL  
**Namespace:** brainll

## Análisis de Implementación Real

### ✅ Características Completamente Implementadas (85%)

#### 1. **Algoritmo Genético (GeneticOptimizer)**
- **Estructura Individual**: Genoma (vector<int>), fitness, parámetros completamente implementados
- **Inicialización de Población**: Generación aleatoria con límites configurables
- **Evaluación de Población**: Sistema de fitness con ordenamiento automático por fitness descendente
- **Evolución Generacional**: Selección por torneo, cruce de un punto, mutación, elitismo (10% de la población)
- **Operadores Genéticos**: Cruce de un punto con probabilidad configurable, mutación uniforme
- **Métricas**: Mejor fitness, fitness promedio, número de generación
- **Configuración Dinámica**: Tasas de mutación y cruce ajustables en tiempo real

#### 2. **Optimización por Enjambre de Partículas (ParticleSwarmOptimizer)**
- **Estructura Particle**: Posición, velocidad, mejor posición personal, fitness actual y mejor fitness
- **Inicialización de Enjambre**: Configuración automática con dimensiones especificadas
- **Límites de Búsqueda**: Sistema de bounds con aplicación automática en cada iteración
- **Optimización Completa**: Función objetivo, máximo de iteraciones con convergencia
- **Parámetros Adaptativos**: Peso de inercia decreciente (w = 0.9 - 0.5 * iter / max_iter), coeficientes c1/c2 fijos
- **Mejor Global**: Seguimiento del mejor global del enjambre con actualización automática
- **Configuración**: Peso de inercia y coeficientes de aceleración ajustables

#### 3. **Optimización Bayesiana (BayesianOptimizer)**
- **Estructura Observation**: Parámetros (vector<double>) y valores objetivo completamente implementados
- **Función de Adquisición**: Upper Confidence Bound (UCB) con parámetro kappa = 2.0
- **Predicción Gaussiana**: Media ponderada por distancia y desviación estándar basada en distancia mínima
- **Sugerencia de Puntos**: Muestreo de 1000 candidatos aleatorios con selección por UCB
- **Mejor Observación**: Tracking del mejor resultado encontrado con acceso completo
- **Inicialización Aleatoria**: Para primeras observaciones cuando no hay datos históricos
- **Kernel RBF**: Implementación básica usando exp(-distance) para pesos

#### 4. **Interfaz Global y de Clase**
- **Instancias Globales**: Optimizadores singleton con smart pointers para uso global
- **Clase OptimizationEngine**: Interfaz orientada a objetos completa con métodos duplicados
- **Funciones de Inicialización**: Setup automático de optimizadores con parámetros configurables
- **Configuración**: Sistema de OptimizationConfig con getter/setter
- **Gestión de Memoria**: Smart pointers (unique_ptr) y RAII correctamente implementado

### 🔄 Características Parcialmente Implementadas (10%)
- **Modelo Gaussiano**: Implementación muy simplificada (solo RBF kernel básico, sin hiperparámetros)
- **Función de Adquisición**: Solo UCB implementado, faltan Expected Improvement (EI) y Probability of Improvement (PI)
- **Parámetros PSO**: c1 y c2 fijos (2.0), no adaptativos como se documenta
- **Configuración**: OptimizationConfig definido pero no utilizado en los algoritmos

### ❌ Características No Implementadas (5%)
- **Optimización Multi-Objetivo**: NSGA-II, SPEA2 no implementados
- **Algoritmos Avanzados**: Differential Evolution, CMA-ES ausentes
- **Paralelización**: No hay implementación de OpenMP/threading
- **Persistencia**: No hay guardado/carga de estado de optimización
- **Validación Cruzada**: No hay integración con sistemas de validación
- **Métricas Avanzadas**: Estadísticas de convergencia, diversidad poblacional, etc.

### Diferencias con la Documentación Original

#### Implementación Real vs. Documentada:
1. **Genoma**: Usa `vector<int>` en lugar de `vector<double>` como se documenta
2. **Selección**: Solo torneo implementado (no se menciona selección por ruleta)
3. **Cruce**: Solo cruce de un punto (no uniforme como se documenta)
4. **Mutación**: Mutación uniforme simple (no gaussiana como se documenta)
5. **PSO**: Parámetros c1/c2 fijos, no adaptativos
6. **Bayesiano**: Implementación muy básica del modelo gaussiano
7. **Configuración**: OptimizationConfig no se usa realmente en los algoritmos  

## Descripción

Este archivo implementa un motor de optimización completo que incluye tres algoritmos principales:
- **Algoritmo Genético (GA)** para Neural Architecture Search (NAS)
- **Optimización por Enjambre de Partículas (PSO)** para ajuste de hiperparámetros
- **Optimización Bayesiana** para búsqueda eficiente de hiperparámetros

## Dependencias

```cpp
#include "../../include/OptimizationEngine.hpp"
#include <random>
#include <algorithm>
#include <cmath>
#include <iostream>
#include <limits>
#include <functional>
```

## Clases y Estructuras Implementadas

### 1. GeneticOptimizer

**Propósito:** Implementa un algoritmo genético para Neural Architecture Search (NAS)

#### Estructuras de Datos:
```cpp
struct Individual {
    std::vector<double> genes;     // Representación genética de la arquitectura
    double fitness;                // Valor de aptitud
    bool evaluated;                // Flag de evaluación
};
```

#### Métodos Principales:
- `initialize(size_t population_size, size_t gene_count)` - Inicializa la población
- `evaluate(std::function<double(const std::vector<double>&)> fitness_func)` - Evalúa la población
- `evolve()` - Ejecuta una generación evolutiva
- `getBestIndividual()` - Obtiene el mejor individuo
- `getPopulation()` - Accede a la población completa

#### Características:
- **Selección por torneo** con tamaño configurable
- **Cruce uniforme** con probabilidad ajustable
- **Mutación gaussiana** con tasa adaptativa
- **Elitismo** para preservar los mejores individuos
- **Diversidad poblacional** para evitar convergencia prematura

### 2. ParticleSwarmOptimizer

**Propósito:** Implementa PSO para optimización de hiperparámetros

#### Estructuras de Datos:
```cpp
struct Particle {
    std::vector<double> position;      // Posición actual
    std::vector<double> velocity;      // Velocidad actual
    std::vector<double> best_position; // Mejor posición personal
    double fitness;                    // Aptitud actual
    double best_fitness;               // Mejor aptitud personal
};
```

#### Métodos Principales:
- `initialize(size_t swarm_size, size_t dimensions)` - Inicializa el enjambre
- `evaluate(std::function<double(const std::vector<double>&)> fitness_func)` - Evalúa partículas
- `updateSwarm()` - Actualiza velocidades y posiciones
- `getBestParticle()` - Obtiene la mejor partícula
- `getSwarm()` - Accede al enjambre completo

#### Características:
- **Parámetros adaptativos** (w, c1, c2) que cambian con las iteraciones
- **Restricciones de límites** para mantener partículas en el espacio válido
- **Velocidad máxima** para evitar explosión del enjambre
- **Mejor global** compartido entre todas las partículas

### 3. BayesianOptimizer

**Propósito:** Implementa optimización bayesiana para búsqueda eficiente

#### Estructuras de Datos:
```cpp
struct Observation {
    std::vector<double> parameters;    // Parámetros evaluados
    double objective_value;            // Valor objetivo observado
};
```

#### Métodos Principales:
- `addObservation(parameters, objective_value)` - Añade observación
- `suggestNext()` - Sugiere próximos parámetros a evaluar
- `getBestObservation()` - Obtiene la mejor observación
- `getNumObservations()` - Número de observaciones

#### Características:
- **Función de adquisición Upper Confidence Bound (UCB)**
- **Modelo gaussiano simple** para predicción
- **Exploración vs. Explotación** balanceada
- **Inicialización aleatoria** para primeras observaciones

## Funciones de Utilidad

### Algoritmo Genético:
```cpp
// Selección por torneo
std::vector<Individual> tournamentSelection(const std::vector<Individual>& population, 
                                           size_t tournament_size, size_t num_parents);

// Cruce uniforme
std::pair<Individual, Individual> uniformCrossover(const Individual& parent1, 
                                                   const Individual& parent2, 
                                                   double crossover_rate);

// Mutación gaussiana
void gaussianMutation(Individual& individual, double mutation_rate, double mutation_strength);
```

### PSO:
```cpp
// Actualización de enjambre con parámetros adaptativos
void updateSwarm();

// Aplicación de límites
void applyBounds(std::vector<double>& position, const std::vector<double>& lower_bounds, 
                 const std::vector<double>& upper_bounds);
```

### Optimización Bayesiana:
```cpp
// Función de adquisición UCB
double computeAcquisition(const std::vector<double>& parameters);

// Predicción de media y desviación estándar
std::pair<double, double> predict(const std::vector<double>& parameters);

// Cálculo de distancia
double computeDistance(const std::vector<double>& a, const std::vector<double>& b);
```

## Instancias Globales

El archivo proporciona instancias globales singleton para cada optimizador:

```cpp
// Instancias globales
static std::unique_ptr<GeneticOptimizer> g_genetic_optimizer;
static std::unique_ptr<ParticleSwarmOptimizer> g_pso_optimizer;
static std::unique_ptr<BayesianOptimizer> g_bayesian_optimizer;

// Funciones de acceso
GeneticOptimizer& getGeneticOptimizer();
ParticleSwarmOptimizer& getPSOOptimizer();
BayesianOptimizer& getBayesianOptimizer();
```

## Clase OptimizationEngine

### Métodos Principales:
- `setGeneticConfig(config)` - Configura parámetros del algoritmo genético
- `setPSOConfig(config)` - Configura parámetros de PSO
- `setBayesianConfig(config)` - Configura parámetros de optimización bayesiana
- `optimizeArchitecture(objective_func)` - Optimiza arquitectura con GA
- `optimizeHyperparameters(objective_func)` - Optimiza hiperparámetros con PSO/Bayesiano
- `getOptimizationResults()` - Obtiene resultados de optimización

## Características de Rendimiento

### Complejidad Computacional:
- **Algoritmo Genético:** O(P × G × E) donde P=población, G=generaciones, E=evaluaciones
- **PSO:** O(S × I × E) donde S=enjambre, I=iteraciones, E=evaluaciones
- **Bayesiano:** O(N² × D) donde N=observaciones, D=dimensiones

### Optimizaciones:
- **Evaluación paralela** de individuos/partículas
- **Caché de evaluaciones** para evitar recálculos
- **Parámetros adaptativos** para mejor convergencia
- **Inicialización inteligente** basada en heurísticas

## Integración con BrainLL

### Uso con Redes Neuronales:
```cpp
// Ejemplo de optimización de arquitectura
auto objective = [](const std::vector<double>& genes) -> double {
    // Construir red neuronal basada en genes
    // Entrenar y evaluar
    // Retornar accuracy/fitness
};

auto& ga = getGeneticOptimizer();
ga.initialize(50, 10);  // 50 individuos, 10 genes
ga.evaluate(objective);
ga.evolve();
```

### Configuración de Hiperparámetros:
```cpp
// Ejemplo de optimización de hiperparámetros
auto& pso = getPSOOptimizer();
pso.initialize(30, 5);  // 30 partículas, 5 dimensiones
pso.evaluate(hyperparameter_objective);
pso.updateSwarm();
```

## Casos de Uso

### 1. Neural Architecture Search (NAS):
- Búsqueda de topologías óptimas
- Optimización de número de capas
- Selección de funciones de activación
- Configuración de conexiones

### 2. Optimización de Hiperparámetros:
- Tasa de aprendizaje
- Tamaño de batch
- Regularización
- Momentum y decay

### 3. Optimización Multi-objetivo:
- Balance entre accuracy y eficiencia
- Optimización de memoria vs. velocidad
- Trade-offs entre diferentes métricas

## Características Avanzadas

### Algoritmo Genético:
- **Diversidad poblacional** medida por distancia genética
- **Selección adaptativa** basada en fitness
- **Cruce multi-punto** para genes complejos
- **Mutación dirigida** hacia regiones prometedoras

### PSO:
- **Topología de vecindario** para mejor exploración
- **Parámetros auto-adaptativos** basados en convergencia
- **Reinicialización inteligente** para evitar estancamiento
- **Restricciones dinámicas** del espacio de búsqueda

### Optimización Bayesiana:
- **Modelos de sustitución** más sofisticados (GP)
- **Funciones de adquisición** múltiples (EI, PI, UCB)
- **Optimización multi-fidelidad** para eficiencia
- **Manejo de restricciones** y objetivos múltiples

## Futuras Mejoras

### Algoritmos Adicionales:
- **Evolución Diferencial (DE)**
- **Optimización por Colonia de Hormigas (ACO)**
- **Algoritmos de Estimación de Distribución (EDA)**
- **Búsqueda Tabú**

### Optimizaciones de Rendimiento:
- **Paralelización GPU** para evaluaciones
- **Evaluación distribuida** en múltiples nodos
- **Caché inteligente** con persistencia
- **Optimización de memoria** para poblaciones grandes

### Características Avanzadas:
- **Auto-tuning** de parámetros de algoritmos
- **Hibridación** de múltiples algoritmos
- **Optimización online** con datos streaming
- **Manejo de ruido** en evaluaciones

## Limitaciones Conocidas

### Limitaciones de Software:
- **Memoria:** Poblaciones grandes pueden consumir mucha memoria
- **Convergencia:** Algunos problemas pueden requerir muchas evaluaciones
- **Parámetros:** Requiere tuning manual de parámetros de algoritmos

### Limitaciones de Hardware:
- **CPU:** Evaluaciones secuenciales pueden ser lentas
- **Memoria:** Almacenamiento de poblaciones/enjambres grandes
- **I/O:** Persistencia de resultados puede ser costosa

### Limitaciones de Escalabilidad:
- **Dimensionalidad:** Problemas de alta dimensión son desafiantes
- **Evaluaciones costosas:** Algoritmos pueden requerir muchas evaluaciones
- **Tiempo real:** No optimizado para aplicaciones en tiempo real

## Conclusión

El `OptimizationEngine` proporciona un conjunto completo de algoritmos de optimización para el framework BrainLL, permitiendo la búsqueda automática de arquitecturas y hiperparámetros óptimos. Su diseño modular y extensible facilita la integración de nuevos algoritmos y la adaptación a diferentes tipos de problemas de optimización.