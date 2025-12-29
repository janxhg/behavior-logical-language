# NeuronBase.hpp - Technical Documentation

## General Information
- **File**: `NeuronBase.hpp`
- **Location**: `D:\recopilation\behavior-logical-language-0.8.X_V2_antes_de_reorganization\src\BIO\neurons\`
- **Size**: 166 lines of code
- **Language**: C++ Header
- **Purpose**: Base class for modular neuron system with unified interface for multiple neuron models

## Overview
This header file defines the `NeuronBase` abstract class, which serves as the foundation for a modular neuron system in the BrainLL framework. It provides a unified interface for various neuron models including biological (LIF, Izhikevich) and artificial neural network models (LSTM, GRU, Transformer, CNN), enabling polymorphic behavior and easy extensibility.

## Dependencies and Includes

### Standard Library Dependencies
```cpp
#include <vector>
#include <memory>
#include <string>
#include <functional>
#include <random>
#include <cmath>
```
- **vector**: Dynamic arrays for state, connections, and data
- **memory**: Smart pointers for connection management
- **string**: Model identification and parameter names
- **functional**: Function objects for callbacks
- **random**: Noise generation and stochastic behavior
- **cmath**: Mathematical functions for computations

### Namespace
```cpp
namespace BrainLL {
```
- **BrainLL**: Framework namespace for organization
- **Scope**: Contains all modular neuron system components
- **Consistency**: Maintains framework naming conventions

## Enumerations

### NeuronModel Enumeration
```cpp
enum class NeuronModel {
    LIF,
    ADAPTIVE_LIF,
    IZHIKEVICH,
    LSTM,
    GRU,
    TRANSFORMER,
    CNN,
    HIGH_RESOLUTION_LIF,
    FAST_SPIKING,
    REGULAR_SPIKING,
    MEMORY_CELL,
    ATTENTION_UNIT,
    EXECUTIVE_CONTROLLER,
    CUSTOM
};
```

#### Biological Models
- **LIF**: Leaky Integrate-and-Fire neuron
- **ADAPTIVE_LIF**: LIF with spike-frequency adaptation
- **IZHIKEVICH**: Izhikevich neuron model with rich dynamics
- **HIGH_RESOLUTION_LIF**: High temporal resolution LIF
- **FAST_SPIKING**: Fast spiking interneuron model
- **REGULAR_SPIKING**: Regular spiking pyramidal neuron model

#### Artificial Neural Network Models
- **LSTM**: Long Short-Term Memory neuron
- **GRU**: Gated Recurrent Unit neuron
- **TRANSFORMER**: Transformer attention-based neuron
- **CNN**: Convolutional Neural Network neuron

#### Specialized Models
- **MEMORY_CELL**: Specialized memory storage neuron
- **ATTENTION_UNIT**: Attention mechanism neuron
- **EXECUTIVE_CONTROLLER**: Executive control neuron
- **CUSTOM**: User-defined custom neuron model

## Parameter Structure

### AdvancedNeuronParams Structure
```cpp
struct AdvancedNeuronParams {
    NeuronModel model = NeuronModel::LIF;
    
    // Basic parameters
    double threshold = -55.0;
    double resting_potential = -70.0;
    double reset_potential = -70.0;
    double membrane_resistance = 10.0;
    double membrane_capacitance = 1.0;
    double refractory_period = 2.0;
    
    // ... (additional parameters for each model)
};
```

#### Basic Neuron Parameters
- **threshold**: Spike threshold voltage (mV, default: -55.0)
- **resting_potential**: Resting membrane potential (mV, default: -70.0)
- **reset_potential**: Post-spike reset potential (mV, default: -70.0)
- **membrane_resistance**: Membrane resistance (MΩ, default: 10.0)
- **membrane_capacitance**: Membrane capacitance (nF, default: 1.0)
- **refractory_period**: Refractory period duration (ms, default: 2.0)

#### Adaptive LIF Parameters
- **adaptation_time_constant**: Adaptation time constant (ms, default: 100.0)
- **adaptation_strength**: Adaptation current strength (default: 0.1)

#### Izhikevich Model Parameters
- **a**: Recovery variable time scale (default: 0.02)
- **b**: Recovery variable sensitivity (default: 0.2)
- **c**: After-spike reset value (mV, default: -65.0)
- **d**: After-spike recovery boost (default: 8.0)

#### LSTM/GRU Parameters
- **hidden_size**: Hidden layer size (default: 64)
- **forget_bias**: Forget gate bias (default: 1.0)
- **dropout_rate**: Dropout probability (default: 0.0)

#### Transformer Parameters
- **num_heads**: Number of attention heads (default: 8)
- **d_model**: Model dimension (default: 512)
- **attention_dropout**: Attention dropout rate (default: 0.1)

#### CNN Parameters
- **input_width**: Input image width (default: 28)
- **input_height**: Input image height (default: 28)
- **input_channels**: Number of input channels (default: 1)
- **num_filters**: Number of convolutional filters (default: 32)
- **kernel_size**: Convolution kernel size (default: 3)
- **stride**: Convolution stride (default: 1)
- **padding**: Convolution padding (default: 1)
- **pool_size**: Pooling window size (default: 2)
- **activation_function**: Activation function name (default: "relu")

#### Noise Parameters
- **noise_variance**: Noise variance (default: 0.0)
- **noise_mean**: Noise mean (default: 0.0)

#### Specialized Parameters
- **time_resolution**: High resolution time step (default: 0.1)
- **spike_adaptation**: Spike adaptation strength (default: 0.0)
- **after_hyperpolarization**: AHP strength (default: 0.0)
- **memory_decay**: Memory decay rate (default: 0.99)
- **memory_threshold**: Memory activation threshold (default: 0.8)
- **attention_scale**: Attention scaling factor (default: 1.0)
- **control_strength**: Executive control strength (default: 1.0)
- **inhibition_strength**: Inhibition strength (default: 0.5)

## NeuronBase Abstract Class

### Class Declaration
```cpp
class NeuronBase {
public:
    NeuronBase(const AdvancedNeuronParams& params);
    virtual ~NeuronBase() = default;
```

#### Constructor
- **Parameters**: Takes `AdvancedNeuronParams` for initialization
- **Initialization**: Sets up base neuron state and parameters
- **Polymorphic**: Enables derived class construction
- **Parameter Storage**: Stores parameters for runtime access

#### Virtual Destructor
- **Virtual**: Ensures proper derived class destruction
- **Default**: Uses compiler-generated destructor
- **Memory Safety**: Prevents memory leaks in inheritance hierarchy

### Core Virtual Interface
```cpp
    // Core interface
    virtual void update(double dt) = 0;
    virtual void reset();
    virtual bool hasFired() const { return has_fired_; }
    virtual double getPotential() const { return potential_; }
    virtual void addInput(double current);
    virtual void addSpike(double time, double weight);
```

#### Pure Virtual Methods
- **update(double dt)**: Pure virtual update method (must be implemented)
- **Model-Specific**: Each derived class implements its own dynamics
- **Time Step**: Uses delta time for numerical integration

#### Virtual Methods with Default Implementation
- **reset()**: Resets neuron to initial state
- **hasFired()**: Returns spike status
- **getPotential()**: Returns current membrane potential
- **addInput()**: Adds input current
- **addSpike()**: Adds spike input with timing and weight

### State Management
```cpp
    // State management
    virtual std::vector<double> getState() const;
    virtual void setState(const std::vector<double>& state);
```
- **getState()**: Exports complete neuron state as vector
- **setState()**: Imports neuron state from vector
- **Serialization**: Enables state saving/loading
- **Virtual**: Can be overridden for model-specific state

### Connection Management
```cpp
    void addInputConnection(std::shared_ptr<NeuronBase> neuron, double weight);
    void addOutputConnection(std::shared_ptr<NeuronBase> neuron, double weight);
    void removeInputConnection(std::shared_ptr<NeuronBase> neuron);
    void removeOutputConnection(std::shared_ptr<NeuronBase> neuron);
```
- **Dynamic Connections**: Add/remove connections at runtime
- **Weighted Connections**: Each connection has associated weight
- **Smart Pointers**: Automatic memory management
- **Bidirectional**: Supports both input and output connections

### Parameter Management
```cpp
    void setParameters(const AdvancedNeuronParams& params) { params_ = params; }
    const AdvancedNeuronParams& getParameters() const { return params_; }
```
- **Parameter Access**: Get/set complete parameter structure
- **Runtime Configuration**: Change parameters during simulation
- **Const Correctness**: Const getter for read-only access

### Spike History and Analysis
```cpp
    void recordSpike(double time);
    std::vector<double> getSpikeHistory() const { return spike_history_; }
    double getFiringRate(double time_window = 1000.0) const;
```
- **Spike Recording**: Automatic spike time recording
- **History Access**: Complete spike time history
- **Firing Rate**: Calculates firing rate over time window
- **Analysis**: Enables neural activity analysis

### Utility Functions
```cpp
    void enableAdaptation(bool enable) { adaptation_enabled_ = enable; }
    void setNoise(double mean, double variance);
    double generateNoise(double dt);
```
- **Adaptation Control**: Enable/disable adaptation mechanisms
- **Noise Configuration**: Set noise parameters
- **Noise Generation**: Generate Gaussian noise for stochastic behavior

### Model Identification
```cpp
    NeuronModel getModel() const { return params_.model; }
    std::string getModelString() const;
```
- **Model Type**: Returns neuron model enumeration
- **String Representation**: Human-readable model name
- **Runtime Identification**: Identify neuron type at runtime

## Protected Members

### Core State Variables
```cpp
protected:
    // Core state variables
    AdvancedNeuronParams params_;
    double potential_;
    bool has_fired_;
    double last_spike_time_;
    std::vector<double> inputs;
```
- **params_**: Complete parameter structure
- **potential_**: Current membrane potential
- **has_fired_**: Spike flag for current time step
- **last_spike_time_**: Time of last spike
- **inputs**: Current input values

### Spike History
```cpp
    // Spike history
    std::vector<double> spike_history_;
```
- **spike_history_**: Complete record of spike times
- **Analysis**: Enables firing pattern analysis
- **Memory**: Persistent across simulation

### Adaptation Mechanism
```cpp
    // Adaptation
    bool adaptation_enabled_;
    double adaptation_current_;
```
- **adaptation_enabled_**: Adaptation enable flag
- **adaptation_current_**: Current adaptation value
- **Spike-Frequency Adaptation**: Implements neural adaptation

### Noise Generation
```cpp
    // Noise generation
    std::mt19937 noise_generator_;
    std::normal_distribution<double> noise_distribution_;
```
- **noise_generator_**: Mersenne Twister random number generator
- **noise_distribution_**: Normal distribution for Gaussian noise
- **Stochastic Behavior**: Adds biological realism

### Connection Storage
```cpp
    // Connections
    std::vector<std::pair<std::shared_ptr<NeuronBase>, double>> input_connections_;
    std::vector<std::pair<std::shared_ptr<NeuronBase>, double>> output_connections_;
```
- **input_connections_**: Input connections with weights
- **output_connections_**: Output connections with weights
- **Pair Structure**: Neuron pointer and connection weight
- **Dynamic Topology**: Supports changing network structure

### Protected Utility Functions
```cpp
    // Utility functions
    double sigmoid(double x) const { return 1.0 / (1.0 + std::exp(-x)); }
    double tanh_activation(double x) const { return std::tanh(x); }
    double relu(double x) const { return std::max(0.0, x); }
    bool isRefractory() const;
    double getTimeSinceLastSpike() const;
```
- **Activation Functions**: Common activation functions
- **Refractory Check**: Checks refractory period status
- **Timing Utilities**: Time-based calculations
- **Inline Implementation**: Efficient inline functions

## Design Patterns

### Template Method Pattern
- **Base Implementation**: Provides common functionality
- **Virtual Methods**: Derived classes implement specific behavior
- **Code Reuse**: Maximizes code reuse across models
- **Extensibility**: Easy to add new neuron models

### Strategy Pattern
- **Model Selection**: Different update strategies per model
- **Runtime Polymorphism**: Model behavior determined at runtime
- **Encapsulation**: Each model encapsulates its own dynamics
- **Flexibility**: Easy to switch between models

### Observer Pattern (Implicit)
- **Connection System**: Neurons observe connected neurons
- **Event Propagation**: Spikes propagate through connections
- **Decoupled Communication**: Loose coupling between neurons
- **Dynamic Subscription**: Add/remove connections dynamically

### Factory Pattern (Supported)
- **Creation Interface**: Designed to work with factory pattern
- **Parameter-Based Creation**: Create neurons from parameters
- **Type Safety**: Ensures correct neuron type creation
- **Extensibility**: Easy to add new types to factory

## Advanced Features

### Multi-Model Support
- **Unified Interface**: Single interface for all models
- **Parameter Flexibility**: Comprehensive parameter system
- **Runtime Configuration**: Change parameters during simulation
- **Model Identification**: Runtime model type identification

### Dynamic Connectivity
- **Connection Management**: Add/remove connections dynamically
- **Weighted Connections**: Support for connection weights
- **Network Topology**: Supports changing network structure
- **Memory Management**: Automatic cleanup of connections

### State Persistence
- **State Export**: Export complete neuron state
- **State Import**: Import neuron state
- **Serialization**: Enable state saving/loading
- **Checkpointing**: Support for simulation checkpointing

### Noise and Stochasticity
- **Configurable Noise**: Adjustable noise parameters
- **Gaussian Noise**: Biologically realistic noise
- **Stochastic Behavior**: Adds realism to simulations
- **Reproducibility**: Seeded random number generation

### Adaptation Mechanisms
- **Spike-Frequency Adaptation**: Biological adaptation
- **Configurable**: Enable/disable adaptation
- **Model-Specific**: Different adaptation for different models
- **Realistic Behavior**: More realistic neural dynamics

## Integration with BrainLL Framework

### Framework Consistency
- **Namespace**: Uses BrainLL namespace
- **Naming Conventions**: Follows framework conventions
- **Interface Design**: Consistent with framework patterns
- **Memory Management**: Uses framework memory patterns

### Modular Design
- **Component Separation**: Clear separation of concerns
- **Interface Definition**: Well-defined interfaces
- **Extensibility**: Easy to extend and modify
- **Reusability**: Reusable across different applications

### Performance Considerations
- **Virtual Function Overhead**: Minimal virtual function overhead
- **Memory Efficiency**: Efficient memory usage
- **Cache Locality**: Good cache performance
- **Inline Functions**: Optimized utility functions

## Supported Neuron Models

### Biological Models
- **LIF**: Basic spiking neuron model
- **Adaptive LIF**: LIF with adaptation
- **Izhikevich**: Rich dynamics model
- **Fast Spiking**: Interneuron model
- **Regular Spiking**: Pyramidal neuron model

### Artificial Neural Network Models
- **LSTM**: Long-term memory model
- **GRU**: Efficient recurrent model
- **Transformer**: Attention-based model
- **CNN**: Convolutional processing model

### Specialized Models
- **Memory Cell**: Specialized memory storage
- **Attention Unit**: Attention mechanism
- **Executive Controller**: Control and coordination
- **Custom**: User-defined models

## Use Cases

### Computational Neuroscience
- **Neural Modeling**: Detailed biological neuron modeling
- **Network Simulation**: Large-scale neural network simulation
- **Research**: Neuroscience research applications
- **Education**: Teaching neural dynamics

### Machine Learning
- **Neural Networks**: Building artificial neural networks
- **Deep Learning**: Deep learning model components
- **Hybrid Models**: Combining biological and artificial models
- **Research**: ML algorithm development

### Robotics and Control
- **Neural Controllers**: Neural network-based controllers
- **Adaptive Behavior**: Learning and adaptive systems
- **Sensorimotor Integration**: Sensory-motor coordination
- **Real-Time Control**: Real-time control applications

## Future Enhancements

### Additional Models
- **Hodgkin-Huxley**: Detailed biophysical model
- **Morris-Lecar**: Two-variable neuron model
- **FitzHugh-Nagumo**: Simplified Hodgkin-Huxley
- **Custom Models**: User-defined neuron models

### Advanced Features
- **Multi-Compartment**: Multi-compartment neuron models
- **Plasticity Integration**: Built-in plasticity mechanisms
- **Neuromodulation**: Neuromodulator effects
- **Stochastic Dynamics**: Advanced stochastic behavior

### Performance Improvements
- **GPU Acceleration**: GPU-based computation
- **Parallel Processing**: Enhanced parallel processing
- **Memory Optimization**: Further memory optimizations
- **Compilation Optimization**: Compile-time optimizations

## Known Limitations

### Current Constraints
- **Single Compartment**: Only single-compartment models
- **Limited Plasticity**: Basic plasticity support
- **Static Parameters**: Parameters don't change during update
- **Simple Noise**: Only Gaussian noise supported

### Performance Limitations
- **Virtual Function Overhead**: Some overhead from virtual functions
- **Memory Usage**: Higher memory usage for complex models
- **Computation Cost**: Some models are computationally expensive
- **Scalability**: Limited scalability for very large networks

### Integration Limitations
- **Framework Dependency**: Designed for BrainLL framework
- **Interface Constraints**: Limited by base class interface
- **Extension Complexity**: Complex to add fundamentally different models
- **Platform Support**: Limited platform support

---

**Note**: This documentation covers the complete NeuronBase header file (166 lines), which provides the foundation for a comprehensive modular neuron system supporting multiple biological and artificial neural network models within the BrainLL framework.