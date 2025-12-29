# AdvancedNeuron.hpp - Technical Documentation

## General Information
- **File**: `AdvancedNeuron.hpp`
- **Location**: `D:\recopilation\behavior-logical-language-0.8.X_V2_antes_de_reorganization\src\BIO\`
- **Size**: 162 lines of code
- **Language**: C++ Header
- **Purpose**: Advanced neuron class definition with multiple biological and artificial neural models

## Overview
This header file defines the `AdvancedNeuron` class, a comprehensive neural modeling system that supports multiple neuron types including biological models (LIF, Izhikevich) and artificial neural network models (LSTM, GRU, Transformer). It provides a unified interface for diverse neural computation paradigms within the BrainLL framework.

## Dependencies and Includes

### Standard Library Dependencies
```cpp
#include <vector>
#include <map>
#include <string>
#include <memory>
#include <functional>
```
- **vector**: Dynamic arrays for connections and inputs
- **map**: Key-value storage for parameters and state
- **string**: Parameter names and model identification
- **memory**: Smart pointers for connection management
- **functional**: Function objects for callbacks

### Framework Dependencies
```cpp
#include "../../include/AdvancedNeuron.hpp"
#include "../../include/AdvancedNeuralNetwork.hpp"
```
- **AdvancedNeuron.hpp**: Core neuron interface definitions
- **AdvancedNeuralNetwork.hpp**: Network-level integration interfaces

### Forward Declarations
```cpp
class AdvancedConnection;
```
- **AdvancedConnection**: Connection class for neuron linking
- **Forward Declaration**: Avoids circular dependencies
- **Pointer Usage**: Enables pointer/reference usage without full definition

## Data Structures

### NeuronParameters Structure
```cpp
struct NeuronParameters {
    // LIF parameters
    double threshold = 1.0;
    double leak_rate = 0.1;
    double refractory_period = 2.0;
    
    // Adaptive parameters
    double adaptation_rate = 0.01;
    double adaptation_decay = 0.95;
    
    // Izhikevich parameters
    double a = 0.02;
    double b = 0.2;
    double c = -65.0;
    double d = 8.0;
    
    // LSTM parameters
    double forget_bias = 1.0;
    double input_bias = 0.0;
    double output_bias = 0.0;
    
    // Transformer parameters
    int num_heads = 8;
    int head_dim = 64;
    double dropout_rate = 0.1;
    
    // GRU parameters
    double reset_bias = 0.0;
    double update_bias = 0.0;
    
    // General parameters
    double noise_level = 0.0;
    bool enable_plasticity = true;
};
```

#### LIF (Leaky Integrate-and-Fire) Parameters
- **threshold**: Spike threshold voltage (default: 1.0)
- **leak_rate**: Membrane potential leak rate (default: 0.1)
- **refractory_period**: Refractory period duration (default: 2.0)

#### Adaptive LIF Parameters
- **adaptation_rate**: Rate of adaptation current increase (default: 0.01)
- **adaptation_decay**: Decay rate of adaptation current (default: 0.95)

#### Izhikevich Model Parameters
- **a**: Recovery variable time scale (default: 0.02)
- **b**: Recovery variable sensitivity (default: 0.2)
- **c**: After-spike reset value (default: -65.0 mV)
- **d**: After-spike recovery boost (default: 8.0)

#### LSTM Parameters
- **forget_bias**: Forget gate bias (default: 1.0)
- **input_bias**: Input gate bias (default: 0.0)
- **output_bias**: Output gate bias (default: 0.0)

#### Transformer Parameters
- **num_heads**: Number of attention heads (default: 8)
- **head_dim**: Dimension per attention head (default: 64)
- **dropout_rate**: Dropout probability (default: 0.1)

#### GRU Parameters
- **reset_bias**: Reset gate bias (default: 0.0)
- **update_bias**: Update gate bias (default: 0.0)

#### General Parameters
- **noise_level**: Gaussian noise standard deviation (default: 0.0)
- **enable_plasticity**: Plasticity enable flag (default: true)

### Model-Specific State Structures

#### LSTMState Structure
```cpp
struct LSTMState {
    double cell_state = 0.0;
    double hidden_state = 0.0;
    double forget_gate = 0.0;
    double input_gate = 0.0;
    double output_gate = 0.0;
    double candidate = 0.0;
};
```
- **cell_state**: LSTM cell state (long-term memory)
- **hidden_state**: LSTM hidden state (short-term memory)
- **forget_gate**: Forget gate activation
- **input_gate**: Input gate activation
- **output_gate**: Output gate activation
- **candidate**: Candidate values for cell state update

#### GRUState Structure
```cpp
struct GRUState {
    double hidden_state = 0.0;
    double reset_gate = 0.0;
    double update_gate = 0.0;
    double candidate = 0.0;
};
```
- **hidden_state**: GRU hidden state
- **reset_gate**: Reset gate activation
- **update_gate**: Update gate activation
- **candidate**: Candidate hidden state

#### TransformerState Structure
```cpp
struct TransformerState {
    std::vector<double> attention_weights;
    std::vector<double> key_cache;
    std::vector<double> value_cache;
    double layer_norm_mean = 0.0;
    double layer_norm_var = 1.0;
};
```
- **attention_weights**: Multi-head attention weights
- **key_cache**: Cached key vectors for attention
- **value_cache**: Cached value vectors for attention
- **layer_norm_mean**: Layer normalization mean
- **layer_norm_var**: Layer normalization variance

## AdvancedNeuron Class

### Class Declaration
```cpp
class AdvancedNeuron {
public:
    // Constructor and destructor
    AdvancedNeuron(size_t id, NeuronModel model = NeuronModel::LIF);
    ~AdvancedNeuron() = default;
```

#### Constructor
- **Parameters**: Neuron ID and model type (default: LIF)
- **Initialization**: Sets up neuron with specified model
- **Default Model**: Uses LIF model if not specified
- **ID Assignment**: Assigns unique identifier

#### Destructor
- **Default**: Uses compiler-generated destructor
- **Memory Management**: Automatic cleanup of member variables
- **Smart Pointers**: Automatic cleanup of shared_ptr connections

### Core Properties
```cpp
    // Core properties
    size_t id;
    NeuronModel model;
    NeuronParameters parameters;
```
- **id**: Unique neuron identifier
- **model**: Neuron model type (enum)
- **parameters**: Model-specific parameters

### State Variables
```cpp
    // State variables
    double potential = 0.0;
    double last_spike_time = -1.0;
    double adaptation_current = 0.0;
    bool is_refractory = false;
```
- **potential**: Current membrane potential
- **last_spike_time**: Time of last spike (-1 if never spiked)
- **adaptation_current**: Adaptation current for adaptive models
- **is_refractory**: Refractory state flag

### Model-Specific States
```cpp
    // Model-specific states
    LSTMState lstm_state;
    GRUState gru_state;
    TransformerState transformer_state;
    
    // Izhikevich variables
    double izhikevich_u = 0.0;
```
- **lstm_state**: LSTM-specific state variables
- **gru_state**: GRU-specific state variables
- **transformer_state**: Transformer-specific state variables
- **izhikevich_u**: Izhikevich recovery variable

### Connection Management
```cpp
    // Connection management
    std::vector<std::shared_ptr<AdvancedConnection>> input_connections;
    std::vector<std::shared_ptr<AdvancedConnection>> output_connections;
```
- **input_connections**: Incoming connections from other neurons
- **output_connections**: Outgoing connections to other neurons
- **Smart Pointers**: Automatic memory management
- **Shared Ownership**: Multiple neurons can reference same connection

### Input/Output
```cpp
    // Input/output
    std::vector<double> inputs;
    double output = 0.0;
```
- **inputs**: Current input values from connections
- **output**: Current output value (spike or activation)

## Core Methods

### Parameter Management
```cpp
void setParameter(const std::string& name, double value);
double getParameter(const std::string& name) const;
```
- **setParameter**: Sets parameter by name
- **getParameter**: Gets parameter value by name
- **String-Based**: Flexible parameter access
- **Type Safety**: Double precision for all parameters

### Connection Management
```cpp
void addInputConnection(std::shared_ptr<AdvancedConnection> connection);
void addOutputConnection(std::shared_ptr<AdvancedConnection> connection);
void removeInputConnection(size_t connection_id);
void removeOutputConnection(size_t connection_id);
```
- **addInputConnection**: Adds incoming connection
- **addOutputConnection**: Adds outgoing connection
- **removeInputConnection**: Removes incoming connection by ID
- **removeOutputConnection**: Removes outgoing connection by ID
- **Dynamic Topology**: Supports dynamic network topology changes

### State Management
```cpp
void reset();
void update(double dt, double current_time);
```
- **reset**: Resets neuron to initial state
- **update**: Updates neuron state for one time step
- **Time Step**: Uses delta time for numerical integration
- **Current Time**: Absolute time for spike timing

### Spike Processing
```cpp
bool checkSpike() const;
void processSpike(double current_time);
```
- **checkSpike**: Checks if neuron should spike
- **processSpike**: Processes spike event and updates state
- **Spike Detection**: Model-specific spike detection
- **Spike Handling**: Model-specific post-spike processing

## Model-Specific Update Methods

### Biological Models
```cpp
void updateLIF(double dt, double input_current);
void updateAdaptiveLIF(double dt, double input_current);
void updateIzhikevich(double dt, double input_current);
```
- **updateLIF**: Leaky Integrate-and-Fire model update
- **updateAdaptiveLIF**: Adaptive LIF with spike-frequency adaptation
- **updateIzhikevich**: Izhikevich model with rich dynamics

### Artificial Neural Network Models
```cpp
void updateLSTM(double dt, const std::vector<double>& inputs);
void updateGRU(double dt, const std::vector<double>& inputs);
void updateTransformer(double dt, const std::vector<double>& inputs);
```
- **updateLSTM**: Long Short-Term Memory update
- **updateGRU**: Gated Recurrent Unit update
- **updateTransformer**: Transformer attention mechanism update
- **Vector Inputs**: Supports multi-dimensional inputs

## Utility Functions

### Activation Functions
```cpp
double sigmoid(double x) const;
double tanh_activation(double x) const;
double relu(double x) const;
```
- **sigmoid**: Sigmoid activation function (0 to 1)
- **tanh_activation**: Hyperbolic tangent (-1 to 1)
- **relu**: Rectified Linear Unit (max(0, x))

### Noise and Stochasticity
```cpp
double applyNoise(double value) const;
```
- **applyNoise**: Applies Gaussian noise to value
- **Stochastic Behavior**: Adds biological realism
- **Configurable**: Noise level controlled by parameters

## State Query Methods

### Temporal Queries
```cpp
bool isRefractory(double current_time) const;
double getTimeSinceLastSpike(double current_time) const;
```
- **isRefractory**: Checks if neuron is in refractory period
- **getTimeSinceLastSpike**: Time elapsed since last spike
- **Time-Based**: Uses current time for calculations

### State Serialization
```cpp
std::map<std::string, double> getState() const;
void setState(const std::map<std::string, double>& state);
```
- **getState**: Exports complete neuron state
- **setState**: Imports neuron state from map
- **Serialization**: Enables state saving/loading
- **String Keys**: Human-readable state variables

## Global Functions

### Initialization and Factory
```cpp
void initializeAdvancedNeuron();
std::shared_ptr<AdvancedNeuron> createAdvancedNeuron(size_t id, NeuronModel model);
```
- **initializeAdvancedNeuron**: Global initialization function
- **createAdvancedNeuron**: Factory function for neuron creation
- **Smart Pointer**: Returns shared_ptr for memory management

### Model Utilities
```cpp
std::string neuronModelToString(NeuronModel model);
NeuronModel stringToNeuronModel(const std::string& model_str);
```
- **neuronModelToString**: Converts model enum to string
- **stringToNeuronModel**: Converts string to model enum
- **Serialization**: Enables model type serialization
- **Configuration**: Supports configuration file parsing

## Supported Neuron Models

### Biological Models

#### Leaky Integrate-and-Fire (LIF)
- **Equation**: τ dV/dt = -V + RI
- **Features**: Simple, computationally efficient
- **Applications**: Basic spiking neural networks
- **Parameters**: threshold, leak_rate, refractory_period

#### Adaptive LIF
- **Extension**: LIF with spike-frequency adaptation
- **Features**: Realistic firing patterns
- **Applications**: Cortical neuron modeling
- **Parameters**: LIF parameters + adaptation_rate, adaptation_decay

#### Izhikevich Model
- **Equations**: dv/dt = 0.04v² + 5v + 140 - u + I, du/dt = a(bv - u)
- **Features**: Rich dynamics, multiple firing patterns
- **Applications**: Detailed neural modeling
- **Parameters**: a, b, c, d

### Artificial Neural Network Models

#### LSTM (Long Short-Term Memory)
- **Architecture**: Gated recurrent neural network
- **Features**: Long-term memory, gradient flow
- **Applications**: Sequence processing, memory tasks
- **Components**: Forget gate, input gate, output gate, cell state

#### GRU (Gated Recurrent Unit)
- **Architecture**: Simplified gated recurrent network
- **Features**: Efficient, good performance
- **Applications**: Sequence modeling, time series
- **Components**: Reset gate, update gate, hidden state

#### Transformer
- **Architecture**: Attention-based neural network
- **Features**: Parallel processing, long-range dependencies
- **Applications**: Natural language processing, sequence-to-sequence
- **Components**: Multi-head attention, layer normalization

## Advanced Features

### Multi-Model Support
- **Unified Interface**: Single class supports multiple models
- **Runtime Switching**: Can change models dynamically
- **Parameter Sharing**: Common parameters across models
- **Model-Specific**: Specialized parameters for each model

### Dynamic Connectivity
- **Connection Management**: Add/remove connections dynamically
- **Network Topology**: Supports changing network structure
- **Memory Management**: Automatic cleanup of connections
- **Shared Connections**: Multiple neurons can share connections

### State Management
- **Complete State**: Captures all neuron variables
- **Serialization**: Save/load neuron state
- **Reset Capability**: Return to initial state
- **State Queries**: Access internal state variables

### Temporal Dynamics
- **Time Integration**: Numerical integration of differential equations
- **Spike Timing**: Precise spike time tracking
- **Refractory Periods**: Biologically realistic refractory behavior
- **Adaptive Time Steps**: Supports variable time steps

## Design Patterns

### Factory Pattern
- **createAdvancedNeuron**: Factory function for neuron creation
- **Model Selection**: Creates appropriate neuron type
- **Parameter Initialization**: Sets default parameters
- **Memory Management**: Returns smart pointer

### Strategy Pattern
- **Model-Specific Updates**: Different update strategies per model
- **Runtime Selection**: Model determined at runtime
- **Extensibility**: Easy to add new models
- **Polymorphic Behavior**: Unified interface, different implementations

### Observer Pattern (Implicit)
- **Connection System**: Neurons observe connected neurons
- **Event Propagation**: Spikes propagate through connections
- **Decoupled Communication**: Loose coupling between neurons
- **Dynamic Subscription**: Add/remove connections dynamically

### State Pattern (Implicit)
- **Refractory State**: Different behavior in refractory period
- **Model States**: Different states for different models
- **State Transitions**: Transitions between states
- **State-Dependent Behavior**: Behavior depends on current state

## Integration with BrainLL Framework

### Framework Consistency
- **Naming Conventions**: Follows BrainLL naming standards
- **Interface Compatibility**: Compatible with framework interfaces
- **Memory Management**: Uses framework memory management patterns
- **Error Handling**: Consistent error handling approach

### Network Integration
- **DynamicNetwork**: Integrates with dynamic network system
- **Connection System**: Compatible with framework connections
- **Plasticity**: Supports framework plasticity mechanisms
- **Monitoring**: Integrates with framework monitoring systems

### Modular Design
- **Component Separation**: Clear separation of concerns
- **Interface Definition**: Well-defined interfaces
- **Extensibility**: Easy to extend and modify
- **Reusability**: Reusable across different applications

## Performance Considerations

### Computational Efficiency
- **Model Optimization**: Optimized implementations for each model
- **Memory Layout**: Efficient memory usage
- **Cache Locality**: Good cache performance
- **Vectorization**: Supports SIMD optimizations

### Memory Management
- **Smart Pointers**: Automatic memory management
- **Shared Resources**: Efficient sharing of connections
- **Memory Pools**: Potential for memory pool optimization
- **Garbage Collection**: Automatic cleanup of unused objects

### Scalability
- **Large Networks**: Supports large-scale networks
- **Parallel Processing**: Compatible with parallel execution
- **Memory Efficiency**: Efficient memory usage per neuron
- **Performance Monitoring**: Built-in performance tracking

## Use Cases

### Computational Neuroscience
- **Neural Modeling**: Detailed biological neuron modeling
- **Network Simulation**: Large-scale neural network simulation
- **Research**: Neuroscience research applications
- **Education**: Teaching neural dynamics

### Machine Learning
- **Neural Networks**: Building artificial neural networks
- **Deep Learning**: Deep learning model components
- **Sequence Processing**: Time series and sequence modeling
- **Hybrid Models**: Combining biological and artificial models

### Robotics and Control
- **Neural Controllers**: Neural network-based controllers
- **Adaptive Behavior**: Learning and adaptive systems
- **Sensorimotor Integration**: Sensory-motor coordination
- **Real-Time Control**: Real-time control applications

### Research and Development
- **Algorithm Development**: Developing new neural algorithms
- **Model Comparison**: Comparing different neuron models
- **Performance Analysis**: Analyzing neural network performance
- **Prototyping**: Rapid prototyping of neural systems

## Future Enhancements

### Additional Models
- **Hodgkin-Huxley**: Detailed biophysical model
- **Morris-Lecar**: Two-variable neuron model
- **FitzHugh-Nagumo**: Simplified Hodgkin-Huxley
- **Custom Models**: User-defined neuron models

### Advanced Features
- **Plasticity Integration**: Built-in plasticity mechanisms
- **Neuromodulation**: Neuromodulator effects
- **Stochastic Dynamics**: Advanced stochastic behavior
- **Multi-Compartment**: Multi-compartment neuron models

### Performance Improvements
- **GPU Acceleration**: GPU-based computation
- **Parallel Processing**: Enhanced parallel processing
- **Memory Optimization**: Further memory optimizations
- **Compilation Optimization**: Compile-time optimizations

### Integration Enhancements
- **Plugin System**: Plugin-based model extensions
- **Scripting Support**: Scripting language integration
- **Visualization**: Built-in visualization capabilities
- **Analysis Tools**: Advanced analysis and debugging tools

## Known Limitations

### Current Constraints
- **Single Compartment**: Only single-compartment models
- **Limited Plasticity**: Basic plasticity support
- **Static Parameters**: Parameters don't change during simulation
- **Simple Noise**: Only Gaussian noise supported

### Model Limitations
- **Simplified Biology**: Simplified biological models
- **Limited Dynamics**: Limited range of neural dynamics
- **Parameter Coupling**: Some parameters are coupled
- **Model Switching**: No runtime model switching

### Performance Limitations
- **Memory Usage**: High memory usage for large networks
- **Computation Cost**: Some models are computationally expensive
- **Scalability**: Limited scalability for very large networks
- **Real-Time**: May not meet real-time requirements

### Integration Limitations
- **Framework Dependency**: Tight coupling to BrainLL framework
- **Interface Constraints**: Limited by framework interfaces
- **Extension Difficulty**: Difficult to extend without framework changes
- **Platform Support**: Limited platform support

---

**Note**: This documentation covers the complete AdvancedNeuron header file (162 lines), which provides a comprehensive neural modeling system supporting multiple biological and artificial neural network models within the BrainLL framework.