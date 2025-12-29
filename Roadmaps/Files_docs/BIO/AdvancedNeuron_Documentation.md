# AdvancedNeuron.cpp - Technical Documentation

## General Information
- **File**: `AdvancedNeuron.cpp`
- **Location**: `D:\recopilation\behavior-logical-language-0.8.X_V2_antes_de_reorganization\src\BIO\`
- **Size**: 980 lines of code
- **Language**: C++
- **Namespace**: `brainll`

## Dependencies
- `<cmath>` - Mathematical functions
- `<algorithm>` - STL algorithms
- `<random>` - Random number generation
- `<functional>` - Function objects
- `<memory>` - Smart pointers
- `<map>` - Associative containers
- `<vector>` - Dynamic arrays
- `<string>` - String handling

## Main Class: AdvancedNeuron

### Overview
The `AdvancedNeuron` class is a comprehensive neuron implementation supporting multiple neural models and advanced features. It serves as a unified interface for various neuron types including biological models (LIF, Izhikevich) and artificial neural network components (LSTM, GRU, Transformer).

### Private Attributes
- **Core State**:
  - `size_t id_` - Unique neuron identifier
  - `double potential_` - Current membrane potential
  - `double threshold_` - Firing threshold
  - `bool has_fired_` - Current firing state
  - `double last_spike_time_` - Timestamp of last spike

- **Model-Specific State**:
  - `double recovery_variable_` - For Izhikevich models
  - `double adaptation_current_` - For adaptive models
  - `std::vector<double> hidden_state_` - For RNN models
  - `std::vector<double> cell_state_` - For LSTM models
  - `std::vector<std::vector<double>> attention_weights_` - For attention mechanisms

- **Configuration**:
  - `AdvancedNeuronParams params_` - Model parameters
  - `std::function<void(AdvancedNeuron*, double)> custom_update_` - Custom update function

- **History and Monitoring**:
  - `std::vector<double> spike_times_` - Spike history
  - `std::vector<double> potential_history_` - Potential evolution
  - `std::vector<double> inputs` - Current input values
  - `std::vector<size_t> input_connections_` - Input connection IDs
  - `std::vector<size_t> output_connections_` - Output connection IDs

### Constructor and Destructor
- **`AdvancedNeuron(size_t id)`** - Basic constructor with ID
- **`AdvancedNeuron(size_t id, NeuronModel model)`** - Constructor with model specification
- **`~AdvancedNeuron()`** - Virtual destructor for proper cleanup

### Core Methods

#### Parameter Management
- **`setParameter(const std::string& name, double value)`** - Set individual parameter
- **`getParameter(const std::string& name)`** - Get parameter value
- **`setParameters(const AdvancedNeuronParams& params)`** - Set all parameters
- **`enableAdaptation(bool enable)`** - Enable/disable adaptation
- **`setNoise(double variance, const std::string& type)`** - Configure noise

#### Connection Management
- **`addInputConnection(size_t neuron_id)`** - Add input connection
- **`addOutputConnection(size_t neuron_id)`** - Add output connection
- **`removeInputConnection(size_t neuron_id)`** - Remove input connection
- **`removeOutputConnection(size_t neuron_id)`** - Remove output connection

#### State Management
- **`reset()`** - Reset neuron to initial state
- **`getState()`** - Get complete state as map
- **`setState(const std::map<std::string, double>& state)`** - Restore state
- **`setHiddenState(const std::vector<double>& state)`** - Set RNN hidden state
- **`setCellState(const std::vector<double>& state)`** - Set LSTM cell state

#### Input Processing
- **`addInput(double input)`** - Add input value
- **`addSpike(double weight = 1.0)`** - Add spike input
- **`update(double dt)`** - Main update method (dispatches to model-specific updates)

### Model-Specific Update Methods

#### Biological Models
- **`updateLIF(double dt)`** - Leaky Integrate-and-Fire model
- **`updateAdaptiveLIF(double dt)`** - LIF with adaptation current
- **`updateIzhikevich(double dt)`** - Standard Izhikevich model
- **`updateFastSpiking(double dt)`** - Fast-spiking Izhikevich variant
- **`updateRegularSpiking(double dt)`** - Regular-spiking Izhikevich variant
- **`updateHighResolutionLIF(double dt)`** - Enhanced LIF with dynamic threshold

#### Artificial Neural Network Models
- **`updateLSTM(double dt)`** - Long Short-Term Memory cell
- **`updateGRU(double dt)`** - Gated Recurrent Unit
- **`updateMemoryCell(double dt)`** - Enhanced LSTM with dropout
- **`updateTransformer(double dt)`** - Simplified transformer attention
- **`updateAttentionUnit(double dt)`** - Multi-head attention mechanism
- **`updateExecutiveController(double dt)`** - Enhanced GRU for control

#### Custom Models
- **`updateCustom(double dt)`** - Custom update function or default to LIF
- **`setCustomUpdateFunction(std::function<void(AdvancedNeuron*, double)> func)`** - Set custom update

### Utility Methods

#### Mathematical Functions
- **`sigmoid(double x)`** - Sigmoid activation function
- **`tanh_activation(double x)`** - Hyperbolic tangent activation
- **`relu(double x)`** - Rectified Linear Unit activation
- **`applyNoise(double value)`** - Apply Gaussian noise
- **`generateNoise(double dt)`** - Generate time-dependent noise

#### State Queries
- **`isRefractory(double current_time)`** - Check refractory period
- **`getTimeSinceLastSpike(double current_time)`** - Time since last spike
- **`getFiringRate(double time_window)`** - Calculate firing rate
- **`getSpikeHistory(double time_window)`** - Get recent spikes

#### Advanced Features
- **`computeAttention(query, key, value)`** - Attention mechanism computation
- **`recordSpike(double time)`** - Record spike with timestamp
- **`updateHistory()`** - Update potential history

## Supported Neuron Models

### Biological Models
1. **LIF (Leaky Integrate-and-Fire)**
   - Basic integrate-and-fire with leak
   - Parameters: `tau_m`, `resistance`, `leak_reversal`

2. **Adaptive LIF**
   - LIF with adaptation current
   - Parameters: `adaptation_strength`, `adaptation_time_constant`

3. **Izhikevich**
   - Biologically realistic spiking model
   - Parameters: `a`, `b`, `c`, `d` (Izhikevich parameters)

4. **Fast Spiking**
   - Fast-spiking interneuron variant
   - Modified Izhikevich parameters for rapid firing

5. **Regular Spiking**
   - Regular-spiking pyramidal neuron
   - Standard Izhikevich parameters

6. **High Resolution LIF**
   - Enhanced LIF with dynamic threshold and adaptation
   - Parameters: `adaptation_strength`, dynamic threshold

### Artificial Neural Network Models
1. **LSTM (Long Short-Term Memory)**
   - Forget, input, and output gates
   - Cell state and hidden state management

2. **GRU (Gated Recurrent Unit)**
   - Reset and update gates
   - Simplified alternative to LSTM

3. **Memory Cell**
   - Enhanced LSTM with dropout
   - Additional memory management features

4. **Transformer**
   - Simplified transformer attention
   - Multi-head attention mechanism

5. **Attention Unit**
   - Dedicated attention computation
   - Query-key-value attention model

6. **Executive Controller**
   - Enhanced GRU for executive control
   - Stability bias and control mechanisms

## Advanced Technical Features

### Multi-Model Architecture
- **Unified Interface**: Single class supporting multiple neuron models
- **Dynamic Model Switching**: Runtime model parameter changes
- **Model-Specific Optimizations**: Tailored update methods for each model

### State Management
- **Comprehensive State Capture**: Complete neuron state serialization
- **History Tracking**: Spike times and potential evolution
- **Automatic Cleanup**: Memory management for long-running simulations

### Attention Mechanisms
- **Multi-Head Attention**: Parallel attention computation
- **Dropout Support**: Regularization for attention weights
- **Flexible Dimensions**: Configurable key/query/value dimensions

### Noise and Stochasticity
- **Gaussian Noise**: Time-dependent noise generation
- **Configurable Variance**: Adjustable noise levels
- **Multiple Noise Types**: Support for different noise models

### Performance Optimizations
- **Efficient Memory Usage**: Circular buffers for history
- **Vectorized Operations**: SIMD-friendly computations where possible
- **Lazy Initialization**: On-demand state allocation

## Global Functions

### Factory Functions
- **`createAdvancedNeuron(size_t id, NeuronModel model)`** - Create neuron instance
- **`initializeAdvancedNeuron()`** - Initialize global state

### Utility Functions
- **`neuronModelToString(NeuronModel model)`** - Convert enum to string
- **`stringToNeuronModel(const std::string& model_str)`** - Convert string to enum
- **`convertModelStringToNeuronModel(const std::string& model_str)`** - Legacy conversion

## Design Patterns

### Strategy Pattern
- **Model-Specific Updates**: Different algorithms for different neuron types
- **Configurable Behavior**: Runtime selection of neuron model
- **Extensible Architecture**: Easy addition of new models

### Template Method Pattern
- **Common Update Flow**: Standardized update sequence
- **Model-Specific Steps**: Customizable update implementations
- **Consistent Interface**: Uniform method signatures

### State Pattern
- **Model-Dependent Behavior**: Different behaviors based on neuron model
- **Dynamic State Changes**: Runtime model switching
- **State Persistence**: Complete state save/restore

### Factory Pattern (Implicit)
- **Model-Based Construction**: Constructor with model parameter
- **Parameter Initialization**: Model-specific default parameters
- **Global Factory Functions**: Convenient creation methods

## Performance Considerations

### Memory Management
- **Smart Pointers**: Automatic memory management
- **Vector Optimization**: Efficient dynamic arrays
- **History Limits**: Bounded memory usage for long simulations

### Computational Efficiency
- **Model Dispatch**: Efficient switch-based model selection
- **Vectorized Math**: Use of standard math library functions
- **Minimal Allocations**: Reuse of existing containers

### Scalability
- **Connection Management**: Efficient connection storage
- **Batch Processing**: Support for multiple inputs
- **Parallel-Friendly**: Thread-safe design considerations

## System Integration

### BrainLL Framework
- **Namespace Integration**: Part of `brainll` namespace
- **Type Compatibility**: Compatible with other BrainLL components
- **Parameter System**: Unified parameter management

### Neural Network Integration
- **Connection Interface**: Standard connection management
- **Signal Propagation**: Compatible with network architectures
- **State Synchronization**: Network-wide state management

### Simulation Framework
- **Time Step Integration**: Compatible with discrete-time simulation
- **Event-Driven Support**: Spike-based event handling
- **Monitoring Interface**: Comprehensive state observation

## Implementation Status

### Fully Implemented
- ✅ **Core AdvancedNeuron Class**: Complete implementation
- ✅ **All Neuron Models**: 12 different neuron types
- ✅ **State Management**: Complete save/restore functionality
- ✅ **Connection Management**: Input/output connection handling
- ✅ **History Tracking**: Spike and potential history
- ✅ **Parameter System**: Comprehensive parameter management
- ✅ **Utility Functions**: Mathematical and helper functions
- ✅ **Global Functions**: Factory and conversion functions

### Advanced Features
- ✅ **Multi-Head Attention**: Complete transformer-style attention
- ✅ **Noise Generation**: Gaussian noise with configurable variance
- ✅ **Adaptation Mechanisms**: Spike-frequency adaptation
- ✅ **Refractory Periods**: Biological refractory behavior
- ✅ **Custom Update Functions**: Extensible update mechanism

### Optimization Features
- ✅ **Memory Management**: Efficient history and state management
- ✅ **Performance Monitoring**: Firing rate and timing analysis
- ✅ **Batch Input Processing**: Multiple input handling
- ✅ **Model Switching**: Runtime model parameter changes

## Use Cases

### Computational Neuroscience
- **Biological Modeling**: Realistic neuron simulations
- **Network Dynamics**: Large-scale neural network simulation
- **Plasticity Studies**: Adaptation and learning mechanisms

### Artificial Intelligence
- **Hybrid Networks**: Combining biological and artificial models
- **Attention Mechanisms**: Transformer-style neural networks
- **Recurrent Processing**: LSTM/GRU-based sequence modeling

### Research Applications
- **Model Comparison**: Testing different neuron models
- **Parameter Studies**: Systematic parameter exploration
- **Performance Analysis**: Computational efficiency studies

### Educational Use
- **Neuron Demonstrations**: Interactive neuron behavior
- **Model Visualization**: Real-time state monitoring
- **Algorithm Teaching**: Implementation reference

## Future Improvements

### Model Extensions
- **Additional Biological Models**: Hodgkin-Huxley, Morris-Lecar
- **Advanced AI Models**: Attention variants, memory architectures
- **Hybrid Models**: Combining biological and artificial features

### Performance Optimizations
- **SIMD Vectorization**: Parallel computation for multiple neurons
- **GPU Acceleration**: CUDA/OpenCL support for large networks
- **Memory Pooling**: Reduced allocation overhead

### Advanced Features
- **Synaptic Plasticity**: Integrated learning rules
- **Dendritic Processing**: Multi-compartment models
- **Neuromodulation**: Neurotransmitter effects

### Integration Enhancements
- **Real-Time Simulation**: Hard real-time constraints
- **Distributed Computing**: Multi-node simulation support
- **Visualization Interface**: Real-time monitoring and control

## Known Limitations

### Current Constraints
- **Simplified Models**: Some models are simplified for performance
- **Limited Plasticity**: Basic adaptation mechanisms only
- **Memory Usage**: History tracking can consume significant memory
- **Single-Threaded**: No built-in parallelization

### Model-Specific Limitations
- **LSTM/GRU**: Simplified gate implementations
- **Transformer**: Basic attention without positional encoding
- **Izhikevich**: Standard parameters, limited customization
- **Noise**: Gaussian noise only, no other distributions

### Integration Limitations
- **Network Topology**: No built-in network structure
- **Synchronization**: Limited multi-neuron coordination
- **Real-Time**: No hard real-time guarantees
- **Persistence**: No built-in serialization for complex states

---

**Note**: This documentation covers the complete implementation of `AdvancedNeuron.cpp` (980 lines), which provides a comprehensive, multi-model neuron implementation supporting both biological and artificial neural network models with advanced features like attention mechanisms, state management, and performance monitoring.