# Bindings - Documentación

## Información General

**Archivo:** `bindings.cpp`  
**Ubicación:** `src/utils/bindings.cpp`  
**Propósito:** Bindings de Python para el motor de simulación neuronal BrainLL usando PyBind11  
**Autor:** Joaquín Sturtz - NetechAI  
**Licencia:** GNU Affero General Public License v3.0  

## Estado de Implementación

### ✅ IMPLEMENTADO
- **Archivo bindings.cpp**: Existe en `src/utils/bindings.cpp`
- **Módulo principal**: Definición del módulo Python `brainll`
- **Clases básicas**: Bindings para `Neuron`, `Connection`, `AdvancedNeuron`, `NeuronModel`, `AdvancedNeuronParams`
- **Red dinámica**: Bindings para `DynamicNetwork`
- **Parsers**: Bindings para `EnhancedBrainLLParser`
- **Motores**: Bindings para `OptimizationEngine`, `LearningEngine`, `PlasticityEngine`
- **Mecanismos avanzados**: Bindings para `AttentionMechanism`, `NeurotransmitterSystem`, `AdvancedLanguageProcessor`
- **Comunicación distribuida**: Bindings para `DistributedCommunication` y clases relacionadas

## Descripción

El archivo `bindings.cpp` implementa los bindings de Python para el motor de simulación neuronal BrainLL utilizando PyBind11. Proporciona una interfaz completa de Python para todas las clases y funcionalidades principales del sistema, permitiendo el uso del motor desde scripts de Python para investigación, desarrollo y despliegue de redes neuronales.

## Módulo Principal

### PYBIND11_MODULE(brainll, m)
Módulo principal de Python que expone todas las funcionalidades del motor BrainLL:

```cpp
PYBIND11_MODULE(brainll, m) {
    m.doc() = "Python bindings for the BrainHL C++ neural simulator engine";
    // ... definiciones de clases y funciones
}
```

## Clases Básicas

### Neuron
Binding para la clase básica de neurona:

```python
# Métodos disponibles en Python
neuron.get_id()                    # Obtiene ID de la neurona
neuron.get_type()                  # Obtiene tipo de neurona
neuron.get_name()                  # Obtiene nombre de la neurona
neuron.get_potential()             # Obtiene potencial actual
neuron.has_fired()                 # Verifica si ha disparado
neuron.set_name(name)              # Establece nombre
neuron.stimulate(potential)        # Estimula con potencial dado
neuron.reset()                     # Reinicia a estado inicial
```

### Connection
Binding para conexiones entre neuronas:

```python
# Métodos disponibles en Python
connection.get_weight()            # Obtiene peso de conexión
connection.set_weight(weight)      # Establece peso
connection.get_source_neuron()     # Obtiene neurona origen
connection.get_destination_neuron() # Obtiene neurona destino
connection.is_plastic()            # Verifica si es plástica
```

## Clases Avanzadas

### AdvancedNeuron
Binding para neuronas avanzadas con múltiples modelos:

```python
# Constructores
neuron = AdvancedNeuron(id, model)           # Con ID numérico y modelo
neuron = AdvancedNeuron(id_str, params)      # Con ID string y parámetros

# Métodos principales
neuron.get_id()                    # ID de la neurona
neuron.get_model()                 # Modelo neuronal
neuron.get_potential()             # Potencial de membrana
neuron.has_fired()                 # Estado de disparo
neuron.add_input(current)          # Añade corriente de entrada
neuron.update(dt)                  # Actualiza estado
neuron.reset()                     # Reinicia neurona
neuron.get_threshold()             # Umbral de disparo
neuron.get_last_spike_time()       # Tiempo último spike
neuron.get_firing_rate(window)     # Tasa de disparo
```

### NeuronModel (Enum)
Enumeración de modelos neuronales disponibles:

```python
# Modelos básicos
NeuronModel.LIF                    # Leaky Integrate-and-Fire
NeuronModel.ADAPTIVE_LIF           # LIF adaptativo
NeuronModel.IZHIKEVICH            # Modelo Izhikevich

# Modelos de redes neuronales
NeuronModel.LSTM                   # Long Short-Term Memory
NeuronModel.GRU                    # Gated Recurrent Unit
NeuronModel.TRANSFORMER            # Transformer unit

# Modelos especializados
NeuronModel.HIGH_RESOLUTION_LIF    # LIF alta resolución
NeuronModel.FAST_SPIKING          # Disparo rápido
NeuronModel.REGULAR_SPIKING       # Disparo regular
NeuronModel.MEMORY_CELL           # Célula de memoria
NeuronModel.ATTENTION_UNIT        # Unidad de atención
NeuronModel.EXECUTIVE_CONTROLLER  # Controlador ejecutivo
NeuronModel.CUSTOM                # Modelo personalizado
```

### AdvancedNeuronParams
Estructura de parámetros para neuronas avanzadas:

```python
params = AdvancedNeuronParams()
params.model = NeuronModel.LIF
params.threshold = -55.0           # Umbral de disparo (mV)
params.reset_potential = -70.0     # Potencial de reset (mV)
params.resting_potential = -65.0   # Potencial de reposo (mV)
params.membrane_capacitance = 1.0  # Capacitancia de membrana (nF)
params.membrane_resistance = 10.0  # Resistencia de membrana (MΩ)
params.refractory_period = 2.0     # Período refractario (ms)
```

## Red Dinámica

### DynamicNetwork
Binding para la red neuronal dinámica principal:

```python
network = DynamicNetwork()

# Gestión de neuronas y poblaciones
network.create_neuron(type, population_name)
network.name_neuron(id, new_name)
network.get_neuron(id_or_name)
network.get_all_neurons()
network.get_neuron_ids_for_population(pop_name)
network.stimulate_population(pop_name, potential)

# Gestión de conexiones
network.create_connection(source_id, dest_id, weight, is_plastic, learning_rate)
network.connect_by_type(source_type, dest_type, weight, is_plastic, learning_rate)
network.get_connections_for_neuron(neuron_id)
network.get_connection_count()

# Simulación y estado
network.update()                   # Paso de simulación
network.reset()                    # Reinicia red
network.get_most_active_neuron(type_prefix)

# Persistencia
network.save_weights(filepath)     # Guarda pesos
network.load_weights(filepath)     # Carga pesos

# Métodos de inferencia
network.set_input_neurons(neuron_ids)
network.set_output_neurons(neuron_ids)
network.get_output_activations()
network.process_input(input)
network.forward(input)
network.predict(text_input)
```

## Parsers y Configuración

### EnhancedBrainLLParser
Parser avanzado para archivos .bll:

```python
parser = EnhancedBrainLLParser()

# Parsing
parser.parse(filepath, network)
parser.parseFromString(content, network)

# Acceso a configuraciones
parser.get_global_config()
parser.get_regions()
parser.get_input_interfaces()
parser.get_output_interfaces()
parser.get_learning_protocols()
parser.get_monitors()
parser.get_experiments()
parser.get_modules()
parser.get_state_machines()
parser.get_visualizations()
parser.get_benchmarks()
parser.get_deployments()

# Validación
parser.validate()
parser.get_errors()
parser.get_warnings()
```

### PlasticityManager
Gestor de plasticidad estructural:

```python
plasticity = PlasticityManager(network)
plasticity.set_structural_learning_threshold(threshold)
plasticity.perform_structural_plasticity()
```

## Motores de Procesamiento

### LearningEngine
Motor de aprendizaje con múltiples protocolos:

```python
learning = LearningEngine()

# Gestión de protocolos
learning.add_learning_protocol(protocol)
learning.remove_learning_protocol(protocol_id)
learning.set_active_learning_protocol(protocol_id)

# Entrenamiento
learning.train_supervised(data, labels)
learning.train_unsupervised(data)
learning.train_reinforcement(environment)

# Control de aprendizaje
learning.enable_learning()
learning.pause_learning()
learning.resume_learning()
learning.reset_learning()
learning.is_learning_enabled()

# Monitoreo y configuración
learning.get_active_learning_protocol()
learning.get_learning_progress()
learning.set_learning_protocol_config(config)
learning.get_learning_protocol_config()
learning.get_learning_curve()
learning.get_learning_metrics()
learning.export_learning_data(filepath)
```

### PlasticityEngine
Motor de plasticidad sináptica:

```python
plasticity = PlasticityEngine()

# Gestión de reglas
plasticity.add_plasticity_rule(rule)
plasticity.remove_plasticity_rule(rule_id)
plasticity.set_active_plasticity_rule(rule_id)

# Control de plasticidad
plasticity.enable_plasticity()
plasticity.pause_plasticity()
plasticity.resume_plasticity()
plasticity.reset_plasticity()

# Actualización de pesos
plasticity.update_weights()
plasticity.update_connection_weights(connections)

# Configuración de tasa de aprendizaje
plasticity.set_global_learning_rate(rate)
plasticity.get_global_learning_rate()
plasticity.set_adaptive_learning_rate(enable)

# Monitoreo
plasticity.is_plasticity_enabled()
plasticity.get_active_plasticity_rule()
plasticity.set_plasticity_config(config)
plasticity.get_plasticity_config()
plasticity.get_weight_changes()
plasticity.get_plasticity_metrics()
plasticity.export_plasticity_data(filepath)
```

### OptimizationEngine
Motor de optimización con múltiples algoritmos:

```python
optimizer = OptimizationEngine()

# Inicialización
optimizer.initialize()

# Algoritmo genético
optimizer.initialize_genetic_population()
optimizer.evaluate_genetic_population()
optimizer.evolve_genetic_generation()
optimizer.get_best_genetic_fitness()

# Optimización por enjambre de partículas (PSO)
optimizer.get_best_pso_position()

# Optimización bayesiana
optimizer.add_bayesian_observation(params, fitness)
optimizer.get_best_bayesian_observation()

# Configuración
optimizer.set_optimization_config(config)
optimizer.get_optimization_config()
```

## Mecanismos Avanzados

### AttentionMechanism
Mecanismo de atención para redes neuronales:

```python
attention = AttentionMechanism(input_dim, num_heads)

# Computación de atención
attention.compute_attention(input)
attention.update_weights(gradient, learning_rate)

# Funciones globales
initialize_attention_mechanism(input_dim, num_heads)
compute_attention(input)
update_attention_weights(gradient, learning_rate)
```

### NeurotransmitterSystem
Sistema de neurotransmisores para modulación neuronal:

```python
# Configuración de neurotransmisores
config = NeurotransmitterConfig()
config.name = "dopamine"
config.baseline_level = 0.5
config.current_level = 0.5
config.decay_rate = 0.01
config.synthesis_rate = 0.02
config.reuptake_rate = 0.015
config.receptor_sensitivity = 1.0
config.diffusion_radius = 10.0

# Sistema de neurotransmisores
nt_system = NeurotransmitterSystem()
nt_system.update(dt)
nt_system.reset()
nt_system.release_neurotransmitter(nt_type, amount, location)
nt_system.get_neurotransmitter_level(nt_type)
nt_system.set_neurotransmitter_level(nt_type, level)
nt_system.modulate_neurotransmitter(nt_type, modulation)
nt_system.get_synaptic_concentration(nt_type, location)
nt_system.get_global_learning_rate_modifier()
nt_system.get_mood_stability_factor()
nt_system.get_attention_modulation_factor()
nt_system.get_all_neurotransmitter_levels()
```

## Procesamiento de Lenguaje

### AdvancedLanguageProcessor
Procesador avanzado de lenguaje natural:

```python
# Estructuras de datos
pos_tag = POSTag()
pos_tag.word = "example"
pos_tag.tag = "NOUN"
pos_tag.confidence = 0.95

entity = NamedEntity()
entity.text = "John Doe"
entity.type = "PERSON"
entity.start_pos = 0
entity.end_pos = 8
entity.confidence = 0.9

sentiment = SentimentScore()
sentiment.polarity = 0.8        # Positivo/Negativo (-1 a 1)
sentiment.subjectivity = 0.6    # Objetivo/Subjetivo (0 a 1)
sentiment.confidence = 0.85

intent = IntentClassification()
intent.intent = "greeting"
intent.confidence = 0.9
intent.intent_scores = {"greeting": 0.9, "question": 0.1}

# Análisis completo
analysis = LanguageAnalysis()
analysis.original_text = "Hello, how are you?"
analysis.tokens = ["Hello", ",", "how", "are", "you", "?"]
analysis.preprocessed_tokens = ["hello", "how", "are", "you"]
analysis.pos_tags = [pos_tag1, pos_tag2, ...]
analysis.named_entities = [entity1, entity2, ...]
analysis.semantic_categories = ["greeting", "question"]
analysis.sentiment = sentiment
analysis.intent = intent
analysis.semantic_vectors = [[0.1, 0.2, ...], ...]

# Procesador
processor = AdvancedLanguageProcessor()
analysis = processor.analyze_text(text)
tokens = processor.tokenize(text)
preprocessed = processor.preprocess(tokens)
pos_tags = processor.perform_pos_tagging(tokens)
entities = processor.extract_named_entities(text)
categories = processor.categorize_semantics(text)
vectors = processor.generate_semantic_vectors(text)
similarity = processor.calculate_semantic_similarity(text1, text2)
syntax_tree = processor.parse_syntax(text)
sentiment = processor.analyze_sentiment(text)
intent = processor.recognize_intent(text)
response = processor.generate_response(text)
processor.update_language_model(training_data)
```

## Comunicación Distribuida

### DistributedCommunication
Sistema de comunicación distribuida para redes multi-nodo:

```python
# Tipos de mensaje
MessageType.HEARTBEAT              # Latido de corazón
MessageType.DATA                   # Datos
MessageType.CONTROL                # Control
MessageType.SYNC                   # Sincronización

# Mensaje de red
message = NetworkMessage(MessageType.DATA, "sender_id", "receiver_id")
message.data = "payload"
serialized = message.serialize()
deserialized = NetworkMessage.deserialize(serialized)

# Nodo de red
node = NetworkNode("node_id", "192.168.1.100", 8080)
node.update_heartbeat()
is_alive = node.is_alive()

# Estadísticas de red
stats = NetworkStats()
stats.total_messages = 1000
stats.bytes_sent = 50000
stats.bytes_received = 48000
stats.average_latency = 15.5
stats.throughput = 1000.0
stats.active_connections = 5

# Sistema de comunicación
comm = DistributedCommunication("local_node_id")
comm.add_node(node)
comm.remove_node("node_id")
active_nodes = comm.get_active_nodes()
comm.send_message(message)
comm.broadcast_message(message)
messages = comm.receive_messages()
selected_node = comm.select_node_for_task(task_requirements)
comm.update_node_load("node_id", load_metrics)
stats = comm.get_network_stats()
comm.shutdown()
```

## Funciones de Integración

### Advanced Neuron Integration
Funciones para integración de neuronas avanzadas:

```python
# Conversión de parámetros
advanced_params = convert_to_advanced_params(neuron_type_params)

# Creación de neuronas avanzadas
neuron = create_advanced_neuron_from_type(neuron_id, type_name, network)

# Registro de tipos
register_advanced_neuron_types(network)
```

## Casos de Uso en Python

### Creación de Red Básica
```python
import brainll

# Crear red
network = brainll.DynamicNetwork()

# Crear neuronas
input_id = network.create_neuron("input", "input_layer")
hidden_id = network.create_neuron("hidden", "hidden_layer")
output_id = network.create_neuron("output", "output_layer")

# Crear conexiones
network.create_connection(input_id, hidden_id, 0.8, True, 0.01)
network.create_connection(hidden_id, output_id, 0.6, True, 0.01)

# Configurar para inferencia
network.set_input_neurons([input_id])
network.set_output_neurons([output_id])

# Procesar entrada
result = network.process_input([1.0])
print(f"Output: {result}")
```

### Entrenamiento con Plasticidad
```python
import brainll

# Crear componentes
network = brainll.DynamicNetwork()
learning = brainll.LearningEngine()
plasticity = brainll.PlasticityEngine()

# Configurar red neuronal
# ... crear neuronas y conexiones ...

# Configurar aprendizaje
learning.enable_learning()
plasticity.enable_plasticity()
plasticity.set_global_learning_rate(0.01)

# Ciclo de entrenamiento
for epoch in range(100):
    # Entrenar con datos
    learning.train_supervised(training_data, labels)
    
    # Actualizar pesos
    plasticity.update_weights()
    
    # Monitorear progreso
    progress = learning.get_learning_progress()
    print(f"Epoch {epoch}: Progress {progress}")
```

### Análisis de Lenguaje
```python
import brainll

# Crear procesador
processor = brainll.AdvancedLanguageProcessor()

# Analizar texto
text = "Hello, how are you feeling today?"
analysis = processor.analyze_text(text)

print(f"Tokens: {analysis.tokens}")
print(f"Sentiment: {analysis.sentiment.polarity}")
print(f"Intent: {analysis.intent.intent}")
print(f"Entities: {[e.text for e in analysis.named_entities]}")
```

### Sistema Distribuido
```python
import brainll

# Crear sistema de comunicación
comm = brainll.DistributedCommunication("master_node")

# Añadir nodos
node1 = brainll.NetworkNode("worker_1", "192.168.1.101", 8080)
node2 = brainll.NetworkNode("worker_2", "192.168.1.102", 8080)
comm.add_node(node1)
comm.add_node(node2)

# Enviar mensaje
message = brainll.NetworkMessage(brainll.MessageType.DATA, "master_node", "worker_1")
message.data = "training_batch_1"
comm.send_message(message)

# Recibir respuestas
responses = comm.receive_messages()
for response in responses:
    print(f"Received from {response.sender_id}: {response.data}")
```

## Consideraciones de Uso

### Gestión de Memoria
- Los objetos C++ se gestionan automáticamente a través de shared_ptr
- Usar `py::return_value_policy::reference_internal` para referencias seguras
- Evitar referencias colgantes manteniendo objetos padre vivos

### Rendimiento
- Los bindings añaden overhead mínimo sobre C++ nativo
- Usar NumPy arrays para datos numéricos grandes
- Considerar procesamiento por lotes para operaciones intensivas

### Debugging
- Los errores C++ se propagan como excepciones Python
- Usar logging tanto en C++ como Python para trazabilidad
- Validar parámetros en Python antes de llamadas C++

### Extensibilidad
- Fácil adición de nuevos bindings siguiendo patrones existentes
- Soporte para callbacks Python desde C++
- Integración con ecosistema científico Python (NumPy, SciPy, etc.)

## Dependencias

### C++ Libraries
- **PyBind11**: Framework de binding Python/C++
- **STL**: Contenedores y algoritmos estándar
- **Shared pointers**: Gestión automática de memoria

### Python Requirements
- **Python 3.7+**: Versión mínima soportada
- **NumPy**: Para arrays numéricos eficientes
- **Optional**: SciPy, Matplotlib para análisis y visualización

## Compilación e Instalación

### Requisitos de Build
```bash
# Instalar PyBind11
pip install pybind11

# Compilar módulo
python setup.py build_ext --inplace

# Instalar
pip install .
```

### Uso en Python
```python
# Importar módulo
import brainll

# Verificar instalación
print(brainll.__doc__)
```

Este sistema de bindings proporciona una interfaz completa y eficiente para usar el motor BrainLL desde Python, manteniendo el rendimiento de C++ mientras ofrece la flexibilidad y facilidad de uso de Python para investigación y desarrollo de redes neuronales avanzadas.