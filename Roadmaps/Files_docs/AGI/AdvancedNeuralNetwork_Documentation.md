# AdvancedNeuralNetwork.hpp - Documentación Técnica

## Información General

**Archivo:** `AdvancedNeuralNetwork.hpp`  
**Propósito:** Archivo de cabecera que define la clase principal `AdvancedNeuralNetwork` y todas las estructuras de configuración para el sistema de red neuronal avanzada  
**Licencia:** AGPL v3 - Copyright (c) 2025 Joaquín Sturtz - NetechAI  
**Tipo:** Header file (C++)

## Estado de Implementación: 25% Implementado ⚠️

### ✅ Características Completamente Implementadas
- **Modelos básicos de neuronas** (LIF, Adaptive LIF, Izhikevich básico)
- **Plasticidad básica** (STDP, BCM, Hebbian, Anti-Hebbian simplificados)
- **Conectividad básica** neurona-a-neurona
- **Persistencia básica** (save/load weights, topology JSON, learning state)
- **Estructura de datos** fundamental para redes neuronales
- **Gestión de memoria** básica con smart pointers

### ⚠️ Características Parcialmente Implementadas
- **Modelos avanzados de neuronas** (LSTM, Transformer, GRU usan fallback a LIF)
- **Sistema de poblaciones** (clase declarada pero métodos son placeholders)
- **Interfaces I/O** (métodos existen pero son placeholders)
- **Monitoreo** (métodos existen pero son placeholders)

### ❌ Características No Implementadas (75%)
- **Patrones de conexión avanzados** (one-to-many, all-to-all, topographic, small world)
- **Sistema de aprendizaje real** (supervised, reinforcement, unsupervised learning)
- **Motor de optimización** (hyperparameter optimization, architecture search)
- **Paralelización** y multi-threading
- **Sistema de monitoreo real** (activity recording, spike train analysis)
- **Visualización** (real-time, network topology, activity)
- **Deployment** (quantization, pruning, edge deployment)
- **Benchmarking** (performance metrics, comparative analysis)
- **Simulación avanzada** (event-driven, real-time, asynchronous)
- **Poblaciones y regiones** (hierarchical networks, region-based organization)
- **Plasticidad avanzada** (reinforcement learning, homeostatic, meta-plasticity)

## Dependencias

### Headers del Sistema
- `<vector>`, `<string>`, `<map>`, `<memory>`, `<functional>`
- `<chrono>`, `<thread>`, `<set>`, `<iomanip>`
- `<iostream>`, `<fstream>`, `<sstream>`
- `<algorithm>`, `<cmath>`, `<random>`, `<filesystem>`

### Headers Internos
- `../../include/AdvancedNeuralNetwork.hpp`
- `../../include/VisualizationEngine.hpp`

### Forward Declarations
- `AdvancedNeuron`, `AdvancedConnection`
- `AttentionMechanism`, `MemorySystem`, `WorkingMemory`
- `PlasticityRule`, `LearningProtocol`, `StateMachine`
- `BehavioralStateManager`, `OptimizationEngine`
- `VisualizationSystem`, `BenchmarkSuite`, `DeploymentTools`

## Enumeraciones Definidas

### LearningMode
Define los modos de aprendizaje disponibles:
- **SUPERVISED:** Aprendizaje supervisado
- **UNSUPERVISED:** Aprendizaje no supervisado
- **REINFORCEMENT:** Aprendizaje por refuerzo
- **CONTINUAL:** Aprendizaje continuo
- **META_LEARNING:** Meta-aprendizaje

### SystemState
Estados del sistema de red neuronal:
- **IDLE:** Sistema inactivo
- **LEARNING:** En proceso de aprendizaje
- **INFERENCE:** Realizando inferencia
- **ADAPTATION:** Adaptándose
- **OPTIMIZATION:** Optimizando
- **DEPLOYMENT:** En despliegue

### InterfaceType
Tipos de interfaces sensoriales/motoras:
- **VISUAL:** Interface visual
- **AUDITORY:** Interface auditiva
- **TACTILE:** Interface táctil
- **MOTOR:** Interface motora
- **COGNITIVE:** Interface cognitiva

## Estructuras de Configuración

### GlobalConfig
Configuración global del sistema:
- **Parámetros de simulación:** time_step (0.001s), simulation_time (1.0s)
- **Características habilitadas:** plasticity, noise, monitoring, visualization
- **Características avanzadas:** attention, memory, adaptation, optimization
- **Configuración de rendimiento:** num_threads, use_gpu, memory_limit_gb

### RegionConfig
Configuración de regiones cerebrales:
- **Identificación:** name, neuron_ids
- **Propiedades:** properties map, local plasticity/inhibition
- **Parámetros:** inhibition_strength

### InterfaceConfig
Configuración de interfaces:
- **Tipo y nombre:** type (InterfaceType), name
- **Conexiones:** input_neurons, output_neurons
- **Configuración:** parameters, bidirectional flag

### ProtocolConfig
Configuración de protocolos de aprendizaje:
- **Modo:** mode (LearningMode), name
- **Parámetros:** parameters map, required_interfaces
- **Temporización:** duration, auto_repeat

### MonitorConfig
Configuración de monitoreo:
- **Variables:** monitored_variables, sampling_rate (1000 Hz)
- **Salida:** save_to_file, output_file, real_time_display

### ExperimentConfig
Configuración de experimentos:
- **Descripción:** name, description
- **Componentes:** protocols, monitors
- **Ejecución:** total_duration, num_trials, randomize_trials

### OptimizationConfig
Configuración de optimización:
- **Algoritmo:** algorithm ("genetic", "pso", "bayesian")
- **Objetivo:** target_metric, target_value
- **Parámetros:** optimization_variables, max_iterations, convergence_threshold

### ModuleConfig
Configuración de módulos:
- **Tipo:** type ("feedforward", "recurrent", "attention")
- **Conexiones:** input_neurons, output_neurons
- **Configuración:** parameters, trainable flag

### VisualizationConfig
Configuración de visualización:
- **Vistas:** network_view, activity_view, weight_view, 3d_view
- **Renderizado:** update_rate (30 FPS), output_format ("html", "json", "svg")
- **Almacenamiento:** save_frames, frame_directory

### BenchmarkConfig
Configuración de benchmarks:
- **Pruebas:** test_names, output_format, output_file
- **Ejecución:** run_parallel, timeout_seconds, detailed_metrics

### DeploymentConfig
Configuración de despliegue:
- **Plataforma:** target_platform ("cpu", "gpu", "mobile", "edge")
- **Formato:** format ("binary", "onnx", "tensorflow")
- **Optimización:** optimize_for_inference, quantization, pruning, compression_ratio

## Clase Principal: AdvancedNeuralNetwork

### Constructor y Destructor
- **Constructor:** Inicialización del sistema
- **Destructor:** Limpieza de recursos

### Gestión de Configuración
- **setGlobalConfig/getGlobalConfig:** Manejo de configuración global

### Gestión de Neuronas
- **removeNeuron:** Eliminación de neuronas por ID
- **getNeuronIds/getNumNeurons:** Consulta de información de neuronas

### Gestión de Conexiones
- **removeConnection:** Eliminación de conexiones por ID
- **getConnectionIds/getNumConnections:** Consulta de información de conexiones

### Gestión de Regiones
- **addRegion/removeRegion:** Creación y eliminación de regiones
- **setRegionConfig/getRegionConfig:** Configuración de regiones
- **getRegionIds:** Listado de regiones

### Gestión de Interfaces
- **addInterface/removeInterface:** Manejo de interfaces sensoriales/motoras
- **setInterfaceConfig/getInterfaceConfig:** Configuración de interfaces
- **getInterfaceIds:** Listado de interfaces

### Gestión de Protocolos
- **addProtocol/removeProtocol:** Manejo de protocolos de aprendizaje
- **setProtocolConfig/getProtocolConfig:** Configuración de protocolos
- **getProtocolIds:** Listado de protocolos

### Gestión de Monitoreo
- **addMonitor/removeMonitor:** Sistema de monitoreo
- **setMonitorConfig/getMonitorConfig:** Configuración de monitores
- **getMonitorIds:** Listado de monitores

### Gestión de Experimentos
- **addExperiment/removeExperiment:** Manejo de experimentos
- **setExperimentConfig/getExperimentConfig:** Configuración de experimentos
- **getExperimentIds:** Listado de experimentos

### Gestión de Optimización
- **addOptimization/removeOptimization:** Sistema de optimización
- **setOptimizationConfig/getOptimizationConfig:** Configuración de optimización
- **getOptimizationIds:** Listado de optimizaciones

### Gestión de Módulos
- **addModule/removeModule:** Manejo de módulos neurales
- **setModuleConfig/getModuleConfig:** Configuración de módulos
- **getModuleIds:** Listado de módulos

### Gestión de Máquinas de Estado
- **addStateMachine/removeStateMachine:** Manejo de máquinas de estado
- **getStateMachineIds:** Listado de máquinas de estado

### Gestión de Visualización
- **addVisualization/removeVisualization:** Sistema de visualización
- **setVisualizationConfig/getVisualizationConfig:** Configuración de visualización
- **getVisualizationIds:** Listado de visualizaciones

### Gestión de Benchmarks
- **addBenchmark/removeBenchmark:** Sistema de benchmarks
- **setBenchmarkConfig/getBenchmarkConfig:** Configuración de benchmarks
- **getBenchmarkIds:** Listado de benchmarks

### Gestión de Despliegue
- **addDeployment/removeDeployment:** Sistema de despliegue
- **setDeploymentConfig/getDeploymentConfig:** Configuración de despliegue
- **getDeploymentIds:** Listado de despliegues

### Control de Simulación
- **reset:** Reinicio del sistema
- **step:** Ejecución de un paso de simulación
- **run:** Ejecución por duración específica
- **pause/resume/stop:** Control de ejecución

### Entrada/Salida
- **setInput/addInput:** Configuración de entradas a neuronas
- **getOutput/getAllOutputs:** Obtención de salidas de neuronas

### Consultas de Estado
- **isRunning/isPaused:** Estado de ejecución
- **getCurrentTime/getCurrentStep:** Información temporal

### Funciones de Utilidad
- **validate:** Validación del sistema
- **printSummary:** Resumen del estado
- **saveToFile/loadFromFile:** Persistencia

## Miembros Privados

### Estructuras de Datos Internas
- **global_config_:** Configuración global
- **neurons_/connections_:** Mapas de neuronas y conexiones
- **regions_/interfaces_/protocols_:** Mapas de configuraciones
- **monitors_/experiments_/optimizations_:** Sistemas de análisis
- **modules_/state_machines_:** Componentes modulares
- **visualizations_/benchmarks_/deployments_:** Herramientas

### Estado de Simulación
- **running_/paused_:** Flags de estado
- **current_time_/current_step_:** Información temporal

### Generadores de ID
- **next_*_id_:** Contadores únicos para cada tipo de componente

### Funciones Helper Internas
- **updateNeurons/updateConnections:** Actualización de componentes
- **propagateSpikes/updatePlasticity:** Procesamiento neuronal
- **updateMonitors/updateVisualization:** Sistemas auxiliares
- **validate*Id:** Funciones de validación por tipo

## Funciones Globales

### Inicialización
- **initializeAdvancedNeuralNetwork:** Inicialización del sistema principal
- **getGlobalNetwork/setGlobalNetwork/resetGlobalNetwork:** Manejo de instancia global

### Inicialización de Características Avanzadas
- **initializeAttentionMechanism:** Sistema de atención
- **initializeMemorySystem:** Sistema de memoria
- **initializePlasticityRules:** Reglas de plasticidad
- **initializeLearningProtocols:** Protocolos de aprendizaje
- **initializeStateMachine:** Máquinas de estado
- **initializeOptimizationEngine:** Motor de optimización
- **initializeVisualizationSystem:** Sistema de visualización
- **initializeBenchmarkSuite:** Suite de benchmarks
- **initializeDeploymentTools:** Herramientas de despliegue

### Acceso a Instancias Globales
- **getGlobalAttentionMechanism:** Acceso al mecanismo de atención
- **getGlobalMemorySystem/getGlobalWorkingMemory:** Sistemas de memoria
- **getGlobalOptimizationEngine:** Motor de optimización
- **getGlobalVisualizationSystem:** Sistema de visualización
- **getGlobalBenchmarkSuite:** Suite de benchmarks
- **getGlobalDeploymentTools:** Herramientas de despliegue

## Características Técnicas

### Arquitectura Modular
- Sistema completamente modular con componentes independientes
- Gestión centralizada a través de la clase principal
- Configuración flexible mediante estructuras especializadas

### Escalabilidad
- Soporte para múltiples hilos de ejecución
- Capacidad de procesamiento en GPU
- Gestión de memoria configurable

### Flexibilidad de Configuración
- Múltiples modos de aprendizaje
- Interfaces sensoriales/motoras configurables
- Sistemas de monitoreo y visualización adaptables

### Integración de Sistemas
- Integración con motores de optimización
- Soporte para benchmarks y despliegue
- Sistemas de memoria y atención integrados

## Patrones de Diseño

### Factory Pattern
- Gestión de creación de componentes mediante IDs únicos

### Observer Pattern
- Sistema de monitoreo con múltiples observadores

### Strategy Pattern
- Múltiples algoritmos de optimización y aprendizaje

### Singleton Pattern
- Instancias globales para componentes del sistema

## Consideraciones de Rendimiento

### Optimización de Memoria
- Uso de smart pointers para gestión automática
- Mapas eficientes para acceso por ID
- Configuración de límites de memoria

### Optimización de Procesamiento
- Soporte para paralelización
- Procesamiento en GPU opcional
- Actualización incremental de componentes

## Integración del Sistema

### Dependencias Externas
- Sistema de visualización
- Motores de optimización
- Herramientas de benchmark y despliegue

### Interfaces Internas
- Integración con sistemas de neuronas y conexiones
- Comunicación con protocolos de aprendizaje
- Interfaz con sistemas de memoria y atención

## Estado de Implementación

### Componentes Implementados
- Estructura de clases y configuraciones completa
- Sistema de gestión de IDs y validación
- Interfaces para todos los subsistemas

### Componentes Pendientes
- Implementación específica de algoritmos
- Integración completa con sistemas externos
- Optimizaciones de rendimiento específicas

## Notas de Desarrollo

### Resolución de Conflictos
- Eliminación de definiciones duplicadas de enums
- Referencias a definiciones en archivos include
- Separación clara entre declaraciones e implementaciones

### Extensibilidad
- Diseño preparado para nuevos tipos de componentes
- Sistema de configuración extensible
- Arquitectura modular para fácil expansión