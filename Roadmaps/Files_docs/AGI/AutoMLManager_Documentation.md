# AutoMLManager.cpp - Documentación Técnica

## Información General

**Archivo:** `AutoMLManager.cpp`  
**Ubicación:** `src/AGI/AutoMLManager.cpp`  
**Propósito:** Implementación de AutoML para búsqueda automática de arquitecturas y optimización de hiperparámetros  
**Namespace:** `brainll`  
**Líneas de código:** 469  
**Licencia:** GNU Affero General Public License v3.0  
**Autor:** Joaquín Sturtz - NetechAI  

## Estado de Implementación: 75% Implementado ✅

### ✅ Características Completamente Implementadas
- **Neural Architecture Search (NAS)** completo con algoritmo genético
- **Optimización de hiperparámetros** usando evolución diferencial
- **Operadores genéticos** (selección por torneo, crossover, mutación)
- **Generación de arquitecturas aleatorias** con múltiples tipos de capas
- **Penalización por complejidad** para balancear rendimiento vs eficiencia
- **Estructuras de datos** completas (ArchitectureCandidate, LayerConfig, etc.)

### ⚠️ Características Parcialmente Implementadas
- **Evaluación de fitness** (simulada sin entrenamiento real)
- **Validación de arquitecturas** (sin verificaciones de viabilidad)

### ❌ Características No Implementadas
- **Evaluación real de modelos** (integración con sistema de entrenamiento)
- **NAS avanzado** (Progressive NAS, ENAS, DARTS)
- **Optimización multi-objetivo** (Pareto fronts)
- **Espacios de búsqueda complejos** (skip connections, attention)
- **Transferencia de conocimiento** entre arquitecturas
- **Paralelización** de evaluaciones
- **Métricas avanzadas** (FLOPs, latencia, memoria)

## Descripción

Este archivo implementa un sistema de AutoML (Automated Machine Learning) que automatiza la búsqueda de arquitecturas neuronales óptimas y la optimización de hiperparámetros usando algoritmos evolutivos y de optimización diferencial. **Actualmente está 75% implementado** con una base sólida pero requiere integración con un sistema real de entrenamiento de redes neuronales.

## Dependencias

### Headers Incluidos
- `../../include/AdvancedMetaLearning.hpp` - Definiciones de meta-aprendizaje
- `../../include/DebugConfig.hpp` - Sistema de logging y depuración
- `../../include/EnhancedBrainLLParser.hpp` - Configuración del parser
- `<algorithm>` - Algoritmos STL
- `<numeric>` - Operaciones numéricas
- `<cmath>` - Funciones matemáticas
- `<iostream>` - Entrada/salida
- `<random>` - Generación de números aleatorios
- `<chrono>` - Medición de tiempo

## Clase Principal

### AutoMLManager

**Propósito:** Gestiona la búsqueda automática de arquitecturas neuronales y optimización de hiperparámetros

#### Atributos Privados

##### Configuración
- `config_`: Configuración AutoML del parser
- `rng_`: Generador de números aleatorios Mersenne Twister

##### Población Evolutiva
- `population_`: Vector de candidatos de arquitectura
- `fitness_scores_`: Puntuaciones de fitness correspondientes

#### Constructor

##### `AutoMLManager(const EnhancedBrainLLParser::AutoMLConfig& config)`
- **Parámetros:** Configuración AutoML del sistema
- **Funcionalidad:**
  - Inicializa generador aleatorio con semilla aleatoria
  - Reserva memoria para población (50 individuos por defecto)
  - Registra inicialización en sistema de logging

## Métodos Principales

### Búsqueda de Arquitecturas

#### `searchOptimalArchitecture(evaluate_fn, validation_data)`
- **Propósito:** Encuentra la arquitectura neuronal óptima usando algoritmo genético
- **Parámetros:**
  - `evaluate_fn`: Función de evaluación que retorna fitness
  - `validation_data`: Datos de validación para evaluación
- **Algoritmo:**
  1. **Inicialización:** Genera población aleatoria
  2. **Evaluación:** Calcula fitness de cada candidato
  3. **Selección:** Identifica mejores individuos
  4. **Evolución:** Aplica crossover y mutación
  5. **Adaptación:** Ajusta parámetros evolutivos
- **Retorna:** Mejor candidato de arquitectura encontrado

#### `initializePopulation()`
- **Propósito:** Genera población inicial de arquitecturas aleatorias
- **Implementación:**
  - Crea 50 candidatos por defecto
  - Cada candidato generado aleatoriamente
  - Inicializa fitness scores a 0.0

#### `generateRandomArchitecture()`
- **Propósito:** Crea una arquitectura neuronal aleatoria
- **Características generadas:**
  - **Número de capas:** 2-10 capas aleatorias
  - **Tipos de capa:** Dense, LSTM, Attention, Conv1D
  - **Neuronas por capa:** 16-512 unidades
  - **Funciones de activación:** ReLU, Tanh, Sigmoid
  - **Dropout rate:** 0.0-0.5 aleatorio
  - **Conexiones especiales:** Skip y residual (probabilísticas)

### Evaluación y Evolución

#### `evaluatePopulation(evaluate_fn)`
- **Propósito:** Evalúa fitness de toda la población
- **Funcionalidad:**
  - Aplica función de evaluación a cada candidato
  - Calcula penalización por complejidad
  - Actualiza scores de fitness

#### `calculateComplexityPenalty(candidate)`
- **Propósito:** Penaliza arquitecturas excesivamente complejas
- **Penalizaciones:**
  - **Capas excesivas:** > 8 capas (0.1 por capa extra)
  - **Parámetros excesivos:** > 2048 parámetros (0.0001 por parámetro extra)
- **Objetivo:** Balancear rendimiento vs. eficiencia

#### `evolvePopulation()`
- **Propósito:** Evoluciona población usando operadores genéticos
- **Estrategia:**
  1. **Elitismo:** Preserva top 10% de individuos
  2. **Selección por torneo:** Selecciona padres
  3. **Crossover:** Genera descendencia
  4. **Mutación:** Introduce variabilidad
- **Resultado:** Nueva población para siguiente generación

### Operadores Genéticos

#### `tournamentSelection()`
- **Propósito:** Selecciona individuos para reproducción
- **Algoritmo:** Torneo de 3 individuos
- **Ventaja:** Presión selectiva balanceada

#### `crossover(parent1, parent2)`
- **Propósito:** Combina dos arquitecturas padre
- **Técnica:** Single-point crossover en capas
- **Herencia:** Propiedades de conexión aleatorias
- **Resultado:** Arquitectura híbrida

#### `mutate(candidate)`
- **Propósito:** Introduce variaciones aleatorias
- **Mutaciones posibles:**
  - **Número de neuronas:** Cambio aleatorio
  - **Función de activación:** Cambio de tipo
  - **Dropout rate:** Nuevo valor aleatorio
  - **Estructura:** Agregar/eliminar capas
  - **Conexiones:** Toggle skip/residual
- **Tasa de mutación:** 10% por defecto

### Optimización de Hiperparámetros

#### `optimizeHyperparameters(evaluate_fn, search_space)`
- **Propósito:** Optimiza hiperparámetros usando evolución diferencial
- **Parámetros:**
  - `evaluate_fn`: Función de evaluación de hiperparámetros
  - `search_space`: Espacio de búsqueda definido
- **Algoritmo:**
  1. **Inicialización:** Población de hiperparámetros
  2. **Evaluación:** Fitness de cada conjunto
  3. **Evolución diferencial:** Mutación y crossover
  4. **Selección:** Mejores configuraciones
- **Retorna:** Conjunto óptimo de hiperparámetros

#### `sampleHyperparameters(search_space)`
- **Propósito:** Genera conjunto aleatorio de hiperparámetros
- **Tipos soportados:**
  - **Continuos:** Distribución uniforme en rango
  - **Enteros:** Distribución uniforme discreta
  - **Categóricos:** Selección aleatoria de opciones
- **Resultado:** Diccionario de parámetros muestreados

#### `evolveHyperparameters(population, scores, space)`
- **Propósito:** Evoluciona hiperparámetros usando DE (Differential Evolution)
- **Parámetros DE:**
  - **F = 0.8:** Peso diferencial
  - **CR = 0.9:** Probabilidad de crossover
- **Algoritmo:**
  1. **Mutación:** `V = X_a + F * (X_b - X_c)`
  2. **Crossover:** Combinación probabilística
  3. **Selección:** Mejor entre original y trial
- **Ventaja:** Convergencia rápida en espacios continuos

## Estructuras de Datos

### ArchitectureCandidate
- **layers:** Vector de configuraciones de capa
- **skip_connections:** Booleano para conexiones skip
- **residual_connections:** Booleano para conexiones residuales

### LayerConfig
- **type:** Tipo de capa (string)
- **neurons:** Número de unidades (int)
- **activation:** Función de activación (string)
- **dropout_rate:** Tasa de dropout (double)

### HyperparameterSet
- **Tipo:** `std::map<std::string, double>`
- **Uso:** Almacena pares nombre-valor de hiperparámetros

### HyperparameterSpace
- **continuous_params:** Parámetros continuos con rangos
- **integer_params:** Parámetros enteros con rangos
- **categorical_params:** Parámetros categóricos con opciones

## Algoritmos Implementados

### Algoritmo Genético (GA)

#### Características
- **Población:** 50 individuos
- **Selección:** Torneo de 3
- **Elitismo:** 10% preservado
- **Crossover:** Single-point
- **Mutación:** Multi-nivel (estructura y parámetros)

#### Ventajas
- **Exploración global:** Evita mínimos locales
- **Flexibilidad:** Maneja espacios discretos y mixtos
- **Paralelización:** Evaluación independiente

### Evolución Diferencial (DE)

#### Parámetros
- **F (Differential Weight):** 0.8
- **CR (Crossover Rate):** 0.9
- **Estrategia:** DE/rand/1/bin

#### Ventajas
- **Convergencia rápida:** En espacios continuos
- **Simplicidad:** Pocos parámetros a ajustar
- **Robustez:** Funciona bien en múltiples dominios

## Características Técnicas

### Generación Aleatoria
- **Generador:** Mersenne Twister (std::mt19937)
- **Semilla:** Dispositivo aleatorio del sistema
- **Distribuciones:**
  - Uniforme entera para selecciones discretas
  - Uniforme real para parámetros continuos
  - Bernoulli para decisiones binarias

### Logging y Depuración
- **Sistema:** DebugConfig integrado
- **Información registrada:**
  - Inicialización del manager
  - Progreso de generaciones
  - Mejores fitness encontrados
  - Paradas tempranas
  - Adaptaciones de parámetros

### Gestión de Memoria
- **Reserva:** Pre-allocación de vectores
- **Move semantics:** Transferencia eficiente de poblaciones
- **RAII:** Gestión automática de recursos

## Patrones de Diseño

### Strategy Pattern
- **Aplicación:** Funciones de evaluación intercambiables
- **Beneficio:** Flexibilidad en métricas de fitness

### Template Method
- **Aplicación:** Flujo de optimización común
- **Beneficio:** Estructura consistente, implementaciones específicas

### Factory Pattern
- **Aplicación:** Generación de arquitecturas y hiperparámetros
- **Beneficio:** Creación uniforme de candidatos

## Consideraciones de Rendimiento

### Complejidad Computacional
- **Inicialización:** O(population_size)
- **Evaluación:** O(population_size × evaluation_cost)
- **Evolución:** O(population_size²) para selección
- **Total por generación:** Dominado por evaluación

### Optimizaciones Implementadas
- **Elitismo:** Evita re-evaluación de mejores
- **Evaluación perezosa:** Solo cuando necesario
- **Reserva de memoria:** Evita realocaciones

### Paralelización Potencial
- **Evaluación de población:** Independiente por individuo
- **Múltiples runs:** Diferentes semillas aleatorias
- **Island model:** Poblaciones distribuidas

## Integración del Sistema

### Interfaces
- **Entrada:** Funciones de evaluación y espacios de búsqueda
- **Salida:** Arquitecturas y hiperparámetros optimizados
- **Configuración:** A través de EnhancedBrainLLParser

### Compatibilidad
- **Thread-safety:** Generadores locales por instancia
- **Exception-safety:** Validaciones y manejo de errores
- **Extensibilidad:** Nuevos tipos de capa y operadores

## Estado de Implementación

### ✅ Completamente Implementado
- **Algoritmo genético:** Para arquitecturas neuronales
- **Evolución diferencial:** Para hiperparámetros
- **Generación aleatoria:** Arquitecturas y parámetros
- **Operadores evolutivos:** Selección, crossover, mutación
- **Penalización de complejidad:** Balanceo automático
- **Sistema de logging:** Seguimiento completo

### 🔄 Características Avanzadas
- **Parada temprana:** Basada en fitness target
- **Adaptación de parámetros:** Logging sin modificación
- **Evaluación paralela:** Estructura preparada

### ❌ No Implementado
- **Multi-objetivo:** Solo fitness único
- **Constraints:** Sin restricciones explícitas
- **Warm start:** Sin inicialización guiada
- **Hyperband:** Sin early stopping sofisticado

## Casos de Uso

### Diseño Automático de Redes
```
1. Definir función de evaluación (accuracy, loss)
2. Configurar espacio de búsqueda
3. Ejecutar searchOptimalArchitecture()
4. Obtener arquitectura optimizada
```

### Tuning de Hiperparámetros
```
1. Definir espacio de hiperparámetros
2. Implementar función de evaluación
3. Ejecutar optimizeHyperparameters()
4. Aplicar configuración óptima
```

### Optimización Conjunta
```
1. Alternar entre arquitectura e hiperparámetros
2. Usar mejores arquitecturas para tuning
3. Refinar iterativamente ambos aspectos
```

## Mejoras Futuras

### Algoritmos Avanzados
- **NSGA-II:** Optimización multi-objetivo
- **Bayesian Optimization:** Para espacios costosos
- **Progressive search:** Búsqueda incremental
- **Neural Architecture Search:** Métodos diferenciables

### Características Adicionales
- **Constraint handling:** Restricciones de recursos
- **Transfer learning:** Conocimiento entre tareas
- **Ensemble methods:** Combinación de arquitecturas
- **Automated feature engineering:** Preprocesamiento automático

### Optimizaciones
- **Paralelización:** OpenMP/MPI para evaluación
- **GPU acceleration:** Evaluación en paralelo
- **Early stopping:** Predicción de convergencia
- **Adaptive operators:** Parámetros auto-ajustables

## Limitaciones Conocidas

### Algorítmicas
- **Fitness único:** No multi-objetivo nativo
- **Evaluación costosa:** Sin surrogate models
- **Convergencia:** Sin garantías teóricas

### Implementación
- **Tipos de capa limitados:** Solo 4 tipos básicos
- **Espacios fijos:** Rangos hardcodeados
- **Sin persistencia:** Estado no guardado

### Escalabilidad
- **Población fija:** Tamaño no adaptativo
- **Memoria:** Crecimiento con complejidad
- **Tiempo:** Lineal con evaluaciones