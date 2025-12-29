# AdvancedNeuronModels.cpp - Documentación Técnica

## Información General

**Archivo:** `AdvancedNeuronModels.cpp`  
**Ubicación:** `src/AGI/AdvancedNeuronModels.cpp`  
**Propósito:** Implementación de modelos neuronales avanzados para simulación biológica y computacional  
**Namespace:** `brainll`  
**Líneas de código:** 520  
**Licencia:** GNU Affero General Public License v3.0  
**Autor:** Joaquín Sturtz - NetechAI  

## Estado de Implementación: 85% Implementado ✅

### ✅ Características Completamente Implementadas
- **HodgkinHuxleyModel** (100%) con ecuaciones completas de H-H
- **LSTMNeuronModel** (95%) con arquitectura LSTM completa
- **AttentionNeuronModel** (90%) con mecanismo de atención funcional
- **AdaptiveNeuronModel** (95%) con homeostasis neuronal completa
- **NeuronModelFactory** (100%) con patrón Factory completo
- **Gestión de memoria** con smart pointers y RAII
- **Funciones de activación** (sigmoid, tanh) implementadas
- **Operaciones matriciales** básicas funcionales
- **Detección de spikes** y manejo de estados

### ⚠️ Características Parcialmente Implementadas
- **Optimizaciones de rendimiento** (vectorización SIMD no implementada)
- **Validación avanzada** (no todos los parámetros validados exhaustivamente)
- **Paralelización** (cálculos secuenciales)

### ❌ Características No Implementadas (15%)
- **Modelos adicionales** (IzhikevichModel, GRUNeuronModel, TransformerNeuronModel)
- **Aceleración GPU** (sin CUDA/OpenCL)
- **Serialización completa** (sin persistencia de estados)
- **Métricas detalladas** (sin estadísticas de rendimiento)
- **Modelos estocásticos** (sin ruido neuronal)
- **Suite de testing** automatizada
- **Integración con visualización**

## Descripción

Este archivo implementa modelos neuronales avanzados para simulación tanto biológica como computacional. **Es el archivo mejor implementado del proyecto con 85% de funcionalidad real**. Incluye implementaciones científicamente correctas del modelo Hodgkin-Huxley, LSTM funcional, mecanismos de atención, y homeostasis neuronal. A diferencia de otros componentes que son prototipos básicos, este archivo contiene código de calidad listo para uso en investigación y prototipado.  

## Dependencias

### Headers Incluidos
- `AdvancedNeuronModels.hpp` - Definiciones de las clases de modelos
- `DebugConfig.hpp` - Sistema de logging y depuración

### Librerías Estándar
- `<cmath>` - Funciones matemáticas (exp, tanh, pow)
- `<algorithm>` - Algoritmos estándar (min, max, fill)
- `<random>` - Generación de números aleatorios
- `<stdexcept>` - Manejo de excepciones
- `<iostream>` - Entrada/salida estándar

## Modelos de Neuronas Implementados

### 1. HodgkinHuxleyModel

#### Descripción
Implementa el modelo clásico de Hodgkin-Huxley para simular el comportamiento electrofisiológico de neuronas biológicas, incluyendo canales iónicos de sodio, potasio y corrientes de fuga.

#### Parámetros del Modelo
- **Potencial de membrana (V):** -65.0 mV (reposo)
- **Variables de compuerta:**
  - `m`: Activación de sodio (0.05 inicial)
  - `h`: Inactivación de sodio (0.6 inicial)
  - `n`: Activación de potasio (0.32 inicial)
- **Conductancias máximas:**
  - `g_Na`: 120.0 mS/cm² (sodio)
  - `g_K`: 36.0 mS/cm² (potasio)
  - `g_L`: 0.3 mS/cm² (fuga)
- **Potenciales de reversión:**
  - `E_Na`: 50.0 mV (sodio)
  - `E_K`: -77.0 mV (potasio)
  - `E_L`: -54.387 mV (fuga)
- **Capacitancia:** `C_m`: 1.0 μF/cm²

#### Métodos Principales

##### `update(double dt)`
- Calcula corrientes iónicas: I_Na, I_K, I_L
- Actualiza potencial de membrana: dV/dt = (I_ext - I_Na - I_K - I_L) / C_m
- Actualiza variables de compuerta usando funciones α y β
- Detecta disparos (cruce de 0 mV ascendente)
- Integración numérica con método de Euler

##### `reset()`
- Restaura todos los parámetros a valores de reposo
- Reinicia variables de compuerta a estado inicial
- Limpia flags de disparo

##### Funciones de Compuerta
- `alpha_m(V)`, `beta_m(V)`: Activación/inactivación de sodio
- `alpha_h(V)`, `beta_h(V)`: Inactivación de sodio
- `alpha_n(V)`, `beta_n(V)`: Activación de potasio

#### Características Técnicas
- **Detección de spikes:** Cruce de umbral ascendente (0 mV)
- **Integración temporal:** Euler explícito
- **Estabilidad numérica:** Parámetros validados
- **Configurabilidad:** Todos los parámetros ajustables

### 2. LSTMNeuronModel

#### Descripción
Implementa una neurona artificial basada en Long Short-Term Memory (LSTM) con gates de olvido, entrada, salida y candidato para procesamiento de secuencias temporales.

#### Arquitectura
- **Hidden size:** Configurable (por defecto variable)
- **Gates implementados:**
  - **Forget gate (f):** Controla qué información olvidar
  - **Input gate (i):** Controla qué información nueva almacenar
  - **Output gate (o):** Controla qué partes del estado celular usar
  - **Candidate gate (g):** Genera nuevos valores candidatos

#### Componentes Internos
- **Estados:**
  - `hidden_state`: Estado oculto de la LSTM
  - `cell_state`: Estado de la célula de memoria
- **Matrices de pesos:** W_f, W_i, W_o, W_g (hidden_size × (hidden_size + 1))
- **Vectores de bias:** b_f, b_i, b_o, b_g
- **Buffer de entrada:** Almacena secuencias de input

#### Métodos Principales

##### `update(double dt)`
- Concatena input actual con hidden state anterior
- Calcula activaciones de todos los gates
- Actualiza cell state: C_t = f_t * C_{t-1} + i_t * g_t
- Actualiza hidden state: h_t = o_t * tanh(C_t)
- Calcula output como promedio del hidden state

##### `addInput(double input)` y `setInputSequence()`
- Gestiona buffer de entrada para secuencias
- Permite procesamiento de múltiples inputs

##### Funciones Auxiliares
- `sigmoid(x)`: Activación sigmoidal para gates
- `tanh_activation(x)`: Activación tangente hiperbólica
- `matmul()`: Multiplicación matriz-vector optimizada

#### Características Técnicas
- **Inicialización:** Pesos aleatorios con distribución normal (μ=0, σ=0.1)
- **Activaciones:** Sigmoid para gates, tanh para candidatos
- **Gestión de memoria:** Estados persistentes entre updates
- **Flexibilidad:** Hidden size configurable

### 3. AttentionNeuronModel

#### Descripción
Implementa un mecanismo de atención que permite a la neurona enfocarse selectivamente en diferentes partes del contexto de entrada, similar a los mecanismos de atención en Transformers.

#### Arquitectura
- **Attention heads:** Número de cabezas de atención paralelas
- **Key dimension:** Dimensión de las claves y queries
- **Componentes:**
  - `query`: Vector de consulta actual
  - `context`: Matriz de contexto (keys y values)
  - `attention_weights`: Pesos de atención calculados

#### Métodos Principales

##### `update(double dt)`
- Usa el input como query vector
- Calcula atención sobre el contexto almacenado
- Genera output como combinación ponderada de values
- Limpia buffer de entrada después del procesamiento

##### `computeAttention(query, keys, values)`
- Calcula scores de atención: score = query · key
- Aplica softmax para normalizar pesos
- Combina values usando pesos de atención
- Retorna vector de salida ponderado

##### `setContext(context)`
- Establece el contexto sobre el cual calcular atención
- Permite actualización dinámica del contexto

#### Funciones Auxiliares
- `dotProduct()`: Producto punto entre vectores
- `softmax()`: Normalización softmax con estabilidad numérica
- Manejo de dimensiones variables

#### Características Técnicas
- **Estabilidad numérica:** Softmax con sustracción del máximo
- **Flexibilidad:** Dimensiones configurables
- **Eficiencia:** Cálculos vectorizados
- **Robustez:** Validación de dimensiones

### 4. AdaptiveNeuronModel

#### Descripción
Implementa una neurona adaptativa que ajusta automáticamente su umbral de disparo para mantener una tasa de disparo objetivo, proporcionando homeostasis neuronal.

#### Mecanismo de Adaptación
- **Homeostasis:** Ajuste automático del umbral
- **Tasa objetivo:** Frecuencia de disparo deseada (10 Hz por defecto)
- **Historial de disparos:** Buffer circular de 1000 muestras
- **Ganancia homeostática:** Velocidad de adaptación (0.01 por defecto)

#### Variables de Estado
- `potential`: Potencial de membrana actual
- `threshold`: Umbral de disparo adaptativo
- `adaptation`: Corriente de adaptación
- `firing_rate`: Tasa de disparo actual
- `firing_history`: Historial circular de disparos

#### Métodos Principales

##### `update(double dt)`
- Actualiza potencial: potential += input - adaptation
- Verifica disparo y resetea si supera umbral
- Actualiza corriente de adaptación con decaimiento
- Mantiene historial circular de disparos
- Ejecuta homeostasis para ajustar umbral

##### `updateFiringRate()`
- Cuenta disparos en ventana temporal
- Calcula tasa instantánea de disparo
- Asume frecuencia de muestreo de 1 kHz

##### `updateHomeostasis()`
- Calcula error entre tasa actual y objetivo
- Ajusta umbral proporcionalmente al error
- Mantiene umbral en rango válido (0.1-10.0)

#### Características Técnicas
- **Ventana temporal:** 1 segundo (1000 muestras)
- **Adaptación continua:** Ajuste en cada timestep
- **Estabilidad:** Límites en parámetros críticos
- **Memoria eficiente:** Buffer circular

## Factory Pattern: NeuronModelFactory

### Descripción
Implementa el patrón Factory para la creación centralizada y extensible de modelos de neuronas, permitiendo registro dinámico de nuevos tipos.

### Funcionalidad

#### `getInstance()`
- Singleton pattern para acceso global
- Inicialización automática de modelos por defecto

#### `registerModel(name, creator)`
- Registro dinámico de nuevos modelos
- Función creator como lambda o función
- Extensibilidad sin modificar código base

#### `createModel(name)`
- Creación de instancias por nombre string
- Validación de tipos disponibles
- Retorna unique_ptr para gestión automática de memoria

#### `getAvailableModels()`
- Lista todos los modelos registrados
- Útil para interfaces de usuario y validación

### Modelos Registrados por Defecto
- **"HodgkinHuxley"** → HodgkinHuxleyModel
- **"LSTM"** → LSTMNeuronModel  
- **"Attention"** → AttentionNeuronModel
- **"Adaptive"** → AdaptiveNeuronModel

## Interfaces Comunes

### AdvancedNeuronModel (Clase Base)
Todos los modelos implementan la interfaz común:

#### Métodos Virtuales Puros
- `update(double dt)`: Actualización temporal
- `reset()`: Reinicio de estado
- `setParameter(name, value)`: Configuración de parámetros
- `getParameter(name)`: Consulta de parámetros
- `clone()`: Copia profunda del modelo

#### Métodos Específicos por Modelo
- **HodgkinHuxley:** `hasFired()`, `addCurrent()`
- **LSTM:** `addInput()`, `setInputSequence()`
- **Attention:** `setContext()`, `addInput()`
- **Adaptive:** `addInput()`, acceso a firing_rate

## Características Técnicas Avanzadas

### Estabilidad Numérica
- **Softmax:** Sustracción del máximo para evitar overflow
- **Integración:** Métodos estables para ecuaciones diferenciales
- **Clampeo:** Límites en parámetros críticos
- **Validación:** Verificación de dimensiones y rangos

### Gestión de Memoria
- **Smart pointers:** unique_ptr para gestión automática
- **Buffers circulares:** Uso eficiente de memoria para historiales
- **Vectores pre-dimensionados:** Evita realocaciones frecuentes
- **Clonación profunda:** Copia completa de estados internos

### Optimizaciones de Rendimiento
- **Vectorización:** Operaciones en lotes cuando es posible
- **Caché-friendly:** Acceso secuencial a memoria
- **Lazy evaluation:** Cálculos solo cuando es necesario
- **Reutilización:** Buffers reutilizables

## Patrones de Diseño Implementados

### Factory Pattern
- Creación centralizada de modelos
- Registro dinámico de tipos
- Extensibilidad sin modificación

### Strategy Pattern
- Intercambio de algoritmos de neurona
- Interfaz común para diferentes modelos
- Configuración en tiempo de ejecución

### Template Method
- Estructura común de update/reset
- Especialización en subclases
- Flujo consistente

### Observer Pattern (Preparado)
- Notificación de eventos de disparo
- Monitoreo de estados internos
- Logging y depuración

## Integración del Sistema

### Dependencias Internas
- **AdvancedNeuralNetwork:** Uso de modelos en la red
- **DebugConfig:** Logging y depuración
- **Interfaces comunes:** Polimorfismo y extensibilidad

### Interfaces Externas
- **Configuración:** Parámetros desde archivos
- **Monitoreo:** Exportación de métricas
- **Visualización:** Estados para gráficos
- **Persistencia:** Serialización de estados

### Extensibilidad
- **Nuevos modelos:** Implementación de interfaz base
- **Parámetros adicionales:** Sistema flexible de configuración
- **Optimizaciones:** Especialización por hardware
- **Validación:** Testing automatizado

## Estado de Implementación - REALIDAD ACTUAL

### ✅ COMPLETAMENTE IMPLEMENTADO (85-90%)

#### HodgkinHuxleyModel - ✅ 100% FUNCIONAL
- ✅ **Ecuaciones completas de Hodgkin-Huxley** - Todas las corrientes iónicas implementadas
- ✅ **Variables de compuerta (m, h, n)** - Con funciones α y β correctas
- ✅ **Integración temporal** - Método de Euler estable
- ✅ **Parámetros biológicos realistas** - Valores científicamente correctos
- ✅ **Detección de spikes** - Cruce de umbral ascendente funcional
- ✅ **Configuración completa** - setParameter/getParameter implementados
- ✅ **Clonación profunda** - clone() con todos los estados

#### LSTMNeuronModel - ✅ 95% FUNCIONAL
- ✅ **Arquitectura LSTM completa** - Todos los gates implementados (f, i, o, g)
- ✅ **Estados persistentes** - hidden_state y cell_state funcionales
- ✅ **Matrices de pesos** - W_f, W_i, W_o, W_g con bias
- ✅ **Funciones de activación** - sigmoid() y tanh_activation()
- ✅ **Operaciones matriciales** - matmul() optimizado
- ✅ **Gestión de secuencias** - addInput() y setInputSequence()
- ✅ **Inicialización aleatoria** - Distribución normal correcta

#### AttentionNeuronModel - ✅ 90% FUNCIONAL
- ✅ **Mecanismo de atención** - computeAttention() completo
- ✅ **Cálculo de scores** - Producto punto implementado
- ✅ **Softmax estable** - Con sustracción del máximo
- ✅ **Gestión de contexto** - setContext() funcional
- ✅ **Configuración flexible** - attention_heads, key_dim

#### AdaptiveNeuronModel - ✅ 95% FUNCIONAL
- ✅ **Homeostasis neuronal** - Ajuste automático del umbral
- ✅ **Historial circular** - 1000 muestras (1 segundo a 1kHz)
- ✅ **Adaptación dinámica** - updateFiringRate() y updateHomeostasis()
- ✅ **Corriente de adaptación** - Decaimiento exponencial
- ✅ **Límites de seguridad** - Umbral entre 0.1-10.0

#### NeuronModelFactory - ✅ 100% FUNCIONAL
- ✅ **Patrón Factory completo** - Singleton, registro dinámico
- ✅ **Modelos registrados** - HodgkinHuxley, LSTM, Attention, Adaptive
- ✅ **Gestión de memoria** - unique_ptr automático
- ✅ **Listado de modelos** - getAvailableModels()

### ⚠️ PARCIALMENTE IMPLEMENTADO (5-10%)

#### Optimizaciones de Rendimiento
- ⚠️ **Vectorización SIMD** - No implementada
- ⚠️ **Paralelización** - Cálculos secuenciales
- ⚠️ **Caché de resultados** - No implementado
- ✅ **Gestión básica de memoria** - Vectores pre-dimensionados

#### Validación Avanzada
- ✅ **Validación básica** - Rangos de parámetros en algunos modelos
- ⚠️ **Validación exhaustiva** - No todos los parámetros validados
- ⚠️ **Recuperación de errores** - Manejo básico de excepciones

### ❌ NO IMPLEMENTADO (5-10%)

#### Modelos Adicionales
- ❌ **IzhikevichModel** - Mencionado pero no implementado
- ❌ **GRUNeuronModel** - No existe
- ❌ **TransformerNeuronModel** - Solo Attention básico
- ❌ **Modelos estocásticos** - Sin ruido neuronal

#### Características Avanzadas
- ❌ **Aceleración GPU** - Sin CUDA/OpenCL
- ❌ **Serialización completa** - Sin persistencia de estados
- ❌ **Métricas detalladas** - Sin estadísticas de rendimiento
- ❌ **Suite de testing** - Sin pruebas unitarias automatizadas

## Casos de Uso - REALIDAD ACTUAL

### ✅ COMPLETAMENTE FUNCIONAL AHORA

#### Investigación en Neurociencia
- ✅ **Modelado biológico** - HodgkinHuxley para estudios electrofisiológicos REALES
- ✅ **Plasticidad** - Modelos adaptativos para homeostasis FUNCIONAL
- ✅ **Circuitos** - Combinación de diferentes tipos de neuronas OPERATIVA

#### Inteligencia Artificial
- ✅ **Redes recurrentes** - LSTM para secuencias temporales IMPLEMENTADO
- ✅ **Atención** - Mecanismos de enfoque selectivo FUNCIONAL
- ✅ **Híbridos** - Combinación de modelos biológicos y artificiales POSIBLE

#### Prototipado y Experimentación
- ✅ **Demostración** - Diferentes paradigmas neuronales LISTOS
- ✅ **Experimentación** - Factory para pruebas rápidas OPERATIVO
- ✅ **Comparación** - Benchmarking entre modelos FACTIBLE

### ⚠️ FUNCIONAL CON LIMITACIONES

#### Aplicaciones Industriales
- ⚠️ **Control adaptativo** - Funciona pero sin optimizaciones de rendimiento
- ⚠️ **Procesamiento de señales** - LSTM básico, sin paralelización
- ⚠️ **Reconocimiento de patrones** - Attention simple, sin multi-head completo

#### Educación Avanzada
- ⚠️ **Cursos universitarios** - Funciona pero falta documentación pedagógica
- ⚠️ **Investigación de posgrado** - Limitado por falta de modelos adicionales

### ❌ NO FUNCIONAL ACTUALMENTE

#### Aplicaciones de Producción
- ❌ **Sistemas críticos** - Sin persistencia ni recuperación de errores
- ❌ **Sistemas distribuidos** - Sin serialización
- ❌ **Aplicaciones de gran escala** - Sin optimizaciones GPU

#### Investigación Avanzada Específica
- ❌ **Modelos estocásticos** - Sin ruido neuronal
- ❌ **Análisis de rendimiento** - Sin métricas detalladas
- ❌ **Validación científica** - Sin suite de testing automatizada

## Mejoras Futuras

### Nuevos Modelos
- **Izhikevich:** Modelo simplificado pero versátil
- **GRU:** Gated Recurrent Unit como alternativa a LSTM
- **Transformer completo:** Multi-head attention
- **Modelos estocásticos:** Neuronas con ruido

### Optimizaciones
- **Vectorización SIMD:** Operaciones paralelas
- **GPU acceleration:** CUDA/OpenCL para cálculos masivos
- **Aproximaciones:** Trade-off precisión/velocidad
- **Caché inteligente:** Reutilización de cálculos

### Funcionalidades
- **Serialización:** Persistencia de estados completos
- **Métricas:** Estadísticas detalladas de rendimiento
- **Visualización:** Integración con herramientas gráficas
- **Testing:** Suite completa de pruebas unitarias

### Robustez
- **Validación exhaustiva:** Verificación de todos los parámetros
- **Recuperación de errores:** Manejo graceful de fallos
- **Logging avanzado:** Trazabilidad completa
- **Documentación:** Ejemplos y tutoriales detallados