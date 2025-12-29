# AdvancedMetaLearning.cpp - Documentación Técnica

## Información General

**Archivo:** `AdvancedMetaLearning.cpp`  
**Propósito:** Implementación **parcial** de algoritmos de meta-aprendizaje incluyendo MAML básico y EWC simplificado  
**Estado:** **Implementación Incompleta** - Solo MAML y EWC básicos, falta NAS y AutoML  
**Licencia:** AGPL v3 - Copyright (c) 2025 Joaquín Sturtz - NetechAI  
**Namespace:** `brainll`  
**Tipo:** Implementación C++ (Nivel Básico/Intermedio)

## Dependencias

### Headers Internos
- `../../include/AdvancedMetaLearning.hpp`
- `../../include/DebugConfig.hpp`

### Headers del Sistema
- `<algorithm>`, `<numeric>`, `<cmath>`, `<iostream>`

## Clases Implementadas

### 1. MAMLTask

**Propósito:** Representa una tarea individual para meta-aprendizaje MAML
**Funcionalidad:** Gestiona conjuntos de soporte y consulta para few-shot learning

#### Métodos Principales

##### addSupportExample(input, target)
**Propósito:** Agrega ejemplo al conjunto de soporte
**Parámetros:**
- `input`: Vector de características de entrada
- `target`: Vector de etiquetas objetivo
**Funcionalidad:** Almacena ejemplos para adaptación rápida

##### addQueryExample(input, target)
**Propósito:** Agrega ejemplo al conjunto de consulta
**Parámetros:**
- `input`: Vector de características de entrada
- `target`: Vector de etiquetas objetivo
**Funcionalidad:** Almacena ejemplos para evaluación meta-aprendizaje

##### clear()
**Propósito:** Limpia todos los ejemplos de la tarea
**Funcionalidad:** Reinicia conjuntos de soporte y consulta

#### Estructura de Datos
- **support_inputs/support_targets:** Ejemplos para adaptación rápida
- **query_inputs/query_targets:** Ejemplos para evaluación meta-objetivo

### 2. MAMLOptimizer

**Propósito:** Implementa el algoritmo MAML para meta-aprendizaje
**Características:** Optimización de dos niveles (inner/outer loop), adaptación rápida, gradientes meta

#### Constructor
**Parámetros:** `MAMLConfig` con configuración del algoritmo
**Inicialización:**
- Configuración de hiperparámetros
- Generador de números aleatorios
- Historial de pérdidas meta

#### Métodos Principales

##### trainMetaBatch(meta_batch, forward_fn, update_fn, get_params_fn, set_params_fn)
**Propósito:** Entrena un meta-lote de tareas
**Proceso:**
1. **Inner Loop:** Adaptación rápida a cada tarea individual
2. **Meta-Loss:** Evaluación en conjuntos de consulta
3. **Meta-Gradients:** Cálculo de gradientes meta-objetivo
4. **Meta-Update:** Actualización de parámetros meta

**Parámetros:**
- `meta_batch`: Vector de tareas MAML
- `forward_fn`: Función de propagación hacia adelante
- `update_fn`: Función de actualización de parámetros
- `get_params_fn`: Función para obtener parámetros actuales
- `set_params_fn`: Función para establecer parámetros

**Retorna:** Pérdida meta promedio del lote

##### innerLoopAdaptation(task, forward_fn, get_params_fn, set_params_fn)
**Propósito:** Realiza adaptación rápida a una tarea específica
**Proceso:**
1. **Gradient Computation:** Cálculo de gradientes en conjunto de soporte
2. **Parameter Update:** Actualización de parámetros con learning rate interno
3. **Multiple Steps:** Iteraciones de adaptación configurables
4. **Gradient Clipping:** Control de explosión de gradientes

**Retorna:** Parámetros adaptados para la tarea

##### computeMetaGradients(meta_batch, adapted_params, forward_fn)
**Propósito:** Calcula gradientes meta simplificados (no verdadero MAML)
**Implementación Real:** **Aproximación de primer orden** - no implementa diferenciación de segundo orden
**Proceso:**
1. **Query Evaluation:** Evaluación básica en conjuntos de consulta
2. **Gradient Accumulation:** Acumulación simple de gradientes por tarea
3. **Meta-Gradient:** Promedio básico de gradientes entre tareas

**Limitaciones Críticas:**
- ❌ **No es verdadero MAML:** Falta diferenciación de segundo orden (∇_θ ∇_φ L)
- ❌ Solo implementa FOMAML (First-Order MAML) simplificado
- ❌ No calcula gradientes de gradientes reales
- ❌ Usa gradientes MSE básicos, no gradientes de red neural completa

**Retorna:** Vector de gradientes meta aproximados (no matemáticamente correctos)

##### evaluateFewShot(task, forward_fn, get_params_fn, set_params_fn)
**Propósito:** Evalúa rendimiento en few-shot learning
**Proceso:**
1. **Adaptation:** Adaptación rápida a la tarea
2. **Evaluation:** Evaluación en conjunto de consulta
3. **Restoration:** Restauración de parámetros originales

**Retorna:** Pérdida promedio en conjunto de consulta

#### Métodos de Utilidad

##### computeLoss(predictions, targets)
**Propósito:** Calcula pérdida cuadrática media
**Implementación:** MSE (Mean Squared Error)
**Validación:** Verificación de dimensiones

##### computeGradients(predictions, targets)
**Propósito:** Calcula gradientes básicos de pérdida MSE únicamente
**Implementación Real:** Solo MSE, muy limitada
**Fórmula:** `gradient[i] = 2.0 * (predictions[i] - targets[i]) / predictions.size()`
**Limitaciones:**
- ❌ Solo funciona con Mean Squared Error (MSE)
- ❌ No soporta cross-entropy, log-likelihood, etc.
- ❌ No integra con sistema de backpropagation real
- ❌ Gradientes muy simplificados, no para redes complejas

##### clipGradients(gradients)
**Propósito:** Aplica clipping de gradientes por norma
**Proceso:**
1. **Norm Calculation:** Cálculo de norma L2
2. **Conditional Clipping:** Clipping si excede umbral
3. **Scaling:** Escalado proporcional

##### updateAdaptiveLearningRate(loss)
**Propósito:** Ajusta learning rate meta adaptativamente
**Estrategia:**
- **Improvement:** Incremento ligero si mejora
- **Stagnation:** Reducción tras paciencia agotada
- **Bounds:** Límites mínimos y máximos

#### Características Avanzadas
- **Adaptive Learning Rate:** Ajuste automático de tasa de aprendizaje
- **Gradient Clipping:** Prevención de explosión de gradientes
- **Loss History:** Seguimiento de evolución del entrenamiento

### 3. ContinualLearningManager

**Propósito:** Gestiona aprendizaje continuo con EWC (Elastic Weight Consolidation)
**Funcionalidad:** Previene olvido catastrófico en secuencias de tareas

#### Constructor
**Parámetros:** `EWCConfig` con configuración EWC
**Inicialización:**
- Configuración de regularización
- Generador aleatorio para muestreo
- Estructuras para múltiples tareas

#### Métodos de Gestión de Tareas

##### startNewTask(task_id)
**Propósito:** Inicia una nueva tarea de aprendizaje
**Funcionalidad:**
- Establece identificador de tarea actual
- Logging de inicio de tarea

##### finishCurrentTask(get_params_fn, forward_fn, task_data)
**Propósito:** Finaliza tarea actual y consolida conocimiento
**Proceso:**
1. **Parameter Storage:** Almacenamiento de parámetros de tarea
2. **Fisher Computation:** Cálculo de matriz de información de Fisher
3. **Task Completion:** Logging y limpieza

#### Métodos EWC

##### computeEWCLoss(current_params)
**Propósito:** Calcula pérdida de regularización EWC
**Fórmula:** `0.5 * λ * Σ(F_i * (θ_i - θ*_i)²)`
**Componentes:**
- **λ (lambda):** Factor de regularización
- **F_i:** Información de Fisher para parámetro i
- **θ_i:** Parámetro actual
- **θ*_i:** Parámetro óptimo de tarea previa

##### computeEWCGradients(current_params)
**Propósito:** Calcula gradientes de regularización EWC
**Implementación:** Gradientes de la pérdida EWC
**Acumulación:** Suma sobre todas las tareas previas

##### computeFisherInformation(forward_fn, data, params)
**Propósito:** Calcula aproximación diagonal simplificada de la matriz de información de Fisher
**Implementación Real:** **Muy básica** - usa predicciones como gradientes (incorrecto)
**Proceso:**
1. **Random Sampling:** Muestreo aleatorio limitado de datos (máximo fisher_samples)
2. **Simplified Gradient:** Usa `predictions[i]` como gradiente (no es correcto matemáticamente)
3. **Fisher Approximation:** Aproximación diagonal muy básica: `fisher[i] += grad * grad`
4. **Moving Average:** Actualización online si configurado

**Limitaciones Críticas:**
- ❌ No calcula gradientes reales de log-likelihood
- ❌ No integra con sistema de backpropagation
- ❌ Usa predicciones directamente como gradientes
- ❌ No maneja diferentes funciones de pérdida

#### Métodos de Memoria

##### addToMemory(input, target, task_id)
**Propósito:** Agrega ejemplo al buffer de memoria
**Gestión:**
- **Capacity Control:** Eliminación aleatoria si buffer lleno
- **Task Association:** Asociación con identificador de tarea

##### sampleMemory(batch_size)
**Propósito:** Muestrea lote aleatorio del buffer de memoria
**Implementación:** Muestreo uniforme aleatorio
**Retorna:** Pares input-target para replay

#### Características Técnicas

##### Online EWC
- **Moving Average:** Actualización incremental de Fisher
- **Alpha Parameter:** Factor de mezcla para promedio móvil

##### Memory Replay
- **Buffer Management:** Gestión de memoria limitada
- **Random Sampling:** Muestreo aleatorio para replay
- **Task Diversity:** Preservación de ejemplos de múltiples tareas

## Estructuras de Datos

### Configuraciones

#### MAMLConfig
- **inner_learning_rate:** Tasa de aprendizaje para adaptación rápida
- **meta_learning_rate:** Tasa de aprendizaje meta
- **inner_update_steps:** Pasos de adaptación interna
- **gradient_clip_value:** Umbral de clipping de gradientes
- **use_adaptive_lr:** Flag para learning rate adaptativo

#### EWCConfig
- **lambda:** Factor de regularización EWC
- **fisher_samples:** Número de muestras para Fisher
- **online_ewc:** Flag para EWC online
- **fisher_alpha:** Factor de promedio móvil

### Almacenamiento Interno

#### MAMLOptimizer
- **config_:** Configuración del algoritmo
- **meta_loss_:** Pérdida meta actual
- **meta_loss_history_:** Historial de pérdidas
- **rng_:** Generador de números aleatorios

#### ContinualLearningManager
- **task_parameters_:** Mapa de parámetros por tarea
- **fisher_matrices_:** Matrices de Fisher por tarea
- **memory_buffer_:** Buffer de ejemplos para replay
- **current_task_id_:** Identificador de tarea actual

## Algoritmos Implementados

### MAML (Model-Agnostic Meta-Learning)
**Objetivo:** Aprender inicialización que permite adaptación rápida
**Proceso:**
1. **Meta-Training:** Entrenamiento en distribución de tareas
2. **Inner Loop:** Adaptación rápida a tarea específica
3. **Outer Loop:** Optimización de inicialización meta

### EWC (Elastic Weight Consolidation)
**Objetivo:** Prevenir olvido catastrófico en aprendizaje secuencial
**Mecanismo:**
1. **Fisher Information:** Importancia de parámetros para tareas previas
2. **Regularization:** Penalización por cambios en parámetros importantes
3. **Consolidation:** Preservación selectiva de conocimiento

## Patrones de Diseño

### Strategy Pattern
- Diferentes estrategias de meta-aprendizaje (MAML, EWC)
- Funciones callback para flexibilidad de implementación

### Observer Pattern
- Logging y monitoreo de progreso de entrenamiento
- Historial de métricas para análisis

### Template Method
- Estructura común para algoritmos de meta-aprendizaje
- Pasos especializables según algoritmo

## Consideraciones de Rendimiento

### Optimizaciones
- **Gradient Clipping:** Prevención de inestabilidad numérica
- **Adaptive Learning Rate:** Convergencia más eficiente
- **Memory Management:** Buffer limitado para escalabilidad

### Escalabilidad
- **Batch Processing:** Procesamiento eficiente de meta-lotes
- **Online Updates:** Actualización incremental para EWC
- **Random Sampling:** Muestreo eficiente de memoria

## Integración del Sistema

### Interfaces Funcionales
- Funciones callback para forward pass, parameter management
- Flexibilidad para diferentes arquitecturas de red

### Logging y Debug
- Integración con sistema de debug de BrainLL
- Logging detallado de progreso de entrenamiento

## Casos de Uso

### Few-Shot Learning
- Clasificación con pocos ejemplos
- Adaptación rápida a nuevos dominios
- Transfer learning eficiente

### Continual Learning
- Aprendizaje de secuencias de tareas
- Prevención de olvido catastrófico
- Consolidación de conocimiento

### Meta-Learning Applications
- Optimización de hiperparámetros
- Neural Architecture Search
- Automated Machine Learning

## Estado de Implementación

### Componentes Implementados (Nivel Básico)
- ✅ **MAMLTask:** Estructura básica para tareas (soporte/consulta)
- ✅ **MAMLOptimizer:** Implementación simplificada de MAML (solo FOMAML básico)
- ✅ **ContinualLearningManager:** EWC básico con Fisher simplificado
- ✅ **Memory Replay:** Buffer básico con muestreo aleatorio
- ✅ **Gradient Clipping:** Control básico de norma de gradientes
- ✅ **Adaptive Learning Rate:** Ajuste simple basado en pérdida

### Componentes Parcialmente Implementados
- ⚠️ **Fisher Information Matrix:** Muy simplificada, usa predicciones como gradientes
- ⚠️ **Meta-Gradients:** Solo FOMAML, falta diferenciación de segundo orden
- ⚠️ **EWC Loss/Gradients:** Funcional pero con Fisher incorrecta
- ⚠️ **Inner Loop Adaptation:** Básico, sin optimizadores reales

### Componentes NO Implementados (Solo Headers)
- ❌ **Neural Architecture Search (NAS):** Solo definiciones, sin implementación
- ❌ **HyperparameterOptimizer:** Solo headers, sin código
- ❌ **AutoMLManager:** Solo definiciones, sin implementación
- ❌ **ArchitectureConfig:** Métodos encode/decode/mutate sin implementar
- ❌ **Bayesian Optimization:** Solo declaraciones
- ❌ **Grid Search / Random Search:** Sin implementar

### Limitaciones Técnicas Críticas
- ❌ **No integra con backpropagation real:** Usa gradientes MSE simplificados
- ❌ **No es verdadero MAML:** Falta diferenciación de segundo orden
- ❌ **Fisher Information incorrecta:** Usa predicciones en lugar de gradientes reales
- ❌ **Solo MSE:** No soporta otras funciones de pérdida
- ❌ **Sin optimizadores:** No integra con Adam, SGD, etc.

### Evaluación General
**Nivel de Implementación:** Básico/Incompleto (25-30% de las capacidades descritas)
**Fortalezas:** Estructura básica de MAML y EWC, arquitectura bien diseñada
**Debilidades:** Algoritmos muy simplificados, falta integración con sistemas reales, componentes principales sin implementar

### Componentes Faltantes Críticos
1. **Sistema completo de Neural Architecture Search**
2. **Optimización de hiperparámetros funcional**
3. **Integración real con backpropagation**
4. **Diferenciación automática de segundo orden**
5. **AutoML Manager completo**

## Limitaciones y Mejoras Futuras

### Limitaciones Actuales
- Aproximación diagonal de Fisher (no matriz completa)
- Gradientes simplificados (requiere integración con backpropagation)
- Memory replay básico (sin estrategias sofisticadas)

### Mejoras Propuestas
- **Full Fisher Matrix:** Cálculo de matriz completa de Fisher
- **Advanced Replay:** Estrategias inteligentes de replay
- **Multi-Task MAML:** Extensión para múltiples tareas simultáneas
- **Gradient Computation:** Integración con sistema de backpropagation completo