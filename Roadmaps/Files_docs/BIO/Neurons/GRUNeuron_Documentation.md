# GRUNeuron.hpp - Technical Documentation

## General Information
- **File**: `GRUNeuron.hpp`
- **Location**: `D:\recopilation\behavior-logical-language-0.8.X_V2_antes_de_reorganization\src\BIO\neurons\`
- **Size**: 115 lines of code
- **Language**: C++ Header
- **Purpose**: Gated Recurrent Unit neuron implementation for efficient sequence processing

## Overview
This header file defines the `GRUNeuron` class, which implements a Gated Recurrent Unit (GRU) cell within the modular neuron system. GRU neurons are a simplified alternative to LSTM neurons, designed for efficient sequence processing with fewer parameters while maintaining the ability to capture long-term dependencies.

## Dependencies and Includes

### Core Dependencies
```cpp
#include "NeuronBase.hpp"
#include <vector>
#include <memory>
#include <random>
#include <algorithm>
#include <cmath>
```

#### Framework Dependencies
- **NeuronBase.hpp**: Base class for polymorphic neuron behavior
- **Inheritance**: Provides common neuron interface

#### Standard Library
- **vector**: Dynamic arrays for states and weights
- **memory**: Smart pointer management
- **random**: Random number generation for initialization
- **algorithm**: STL algorithms for operations
- **cmath**: Mathematical functions

### Namespace
```cpp
namespace BrainLL {
```
- **BrainLL**: Framework namespace organization
- **Consistency**: Maintains naming conventions

## GRUNeuron Class

### Class Declaration
```cpp
class GRUNeuron : public NeuronBase {
public:
    explicit GRUNeuron(const AdvancedNeuronParams& params);
    ~GRUNeuron() = default;
    
    void update(double dt) override;
    void reset() override;
    
    // GRU-specific methods
    void setHiddenState(const std::vector<double>& hidden);
    std::vector<double> getHiddenState() const;
    
    std::vector<double> getState() const override;
    void setState(const std::vector<double>& state) override;
    
    // Input management
    void setInputSequence(const std::vector<std::vector<double>>& sequence);
    void addInputVector(const std::vector<double>& input);
    
    // Parameter access
    void setDropoutRate(double rate);
    void setGradientClipping(double threshold);

private:
    void updateGRU(double dt);
    void initializeWeights();
    void applyDropout(std::vector<double>& values);
    void clipGradients(std::vector<double>& gradients);
    
    // GRU parameters
    size_t input_size_;
    size_t hidden_size_;
    double dropout_rate_;
    double gradient_clip_threshold_;
    
    // Weight matrices (input-to-hidden)
    std::vector<std::vector<double>> W_ir_;  // Reset gate input weights
    std::vector<std::vector<double>> W_iz_;  // Update gate input weights
    std::vector<std::vector<double>> W_in_;  // New gate input weights
    
    // Weight matrices (hidden-to-hidden)
    std::vector<std::vector<double>> W_hr_;  // Reset gate hidden weights
    std::vector<std::vector<double>> W_hz_;  // Update gate hidden weights
    std::vector<std::vector<double>> W_hn_;  // New gate hidden weights
    
    // Bias vectors
    std::vector<double> b_ir_, b_iz_, b_in_;  // Input biases
    std::vector<double> b_hr_, b_hz_, b_hn_;  // Hidden biases
    
    // State vectors
    std::vector<double> hidden_state_;
    std::vector<double> input_buffer_;
    
    // Gate activations (for analysis)
    std::vector<double> reset_gate_;
    std::vector<double> update_gate_;
    std::vector<double> new_gate_;
    
    // Spike-based adaptations
    double spike_threshold_;
    double spike_decay_;
    std::vector<double> spike_accumulator_;
    
    // Temporal dynamics
    double time_constant_;
    std::vector<double> temporal_trace_;
    
    // Utility functions
    double sigmoid(double x) const;
    double tanh_activation(double x) const;
    std::vector<double> matmul(const std::vector<std::vector<double>>& matrix,
                               const std::vector<double>& vector) const;
    void addBias(std::vector<double>& result, const std::vector<double>& bias) const;
    
    // Random number generation
    mutable std::mt19937 rng_;
    mutable std::uniform_real_distribution<double> uniform_dist_;
};
```

### Inheritance Structure
- **Base Class**: `NeuronBase`
- **Polymorphism**: Supports polymorphic usage
- **Interface**: Implements all required virtual methods
- **Specialization**: Specialized for GRU dynamics

## Constructor and Initialization

### Parameter-Based Construction
```cpp
explicit GRUNeuron(const AdvancedNeuronParams& params);
```
- **Explicit Constructor**: Prevents implicit conversions
- **Parameter Input**: Comprehensive parameter structure
- **Initialization**: Initializes GRU-specific parameters
- **Weight Initialization**: Calls weight initialization

#### GRU-Specific Parameters
- **Input Size**: Dimension of input vectors
- **Hidden Size**: Dimension of hidden state
- **Dropout Rate**: Dropout probability for regularization
- **Gradient Clipping**: Threshold for gradient clipping
- **Spike Threshold**: Threshold for spike generation
- **Time Constant**: Temporal integration constant

### Weight Initialization
```cpp
private:
    void initializeWeights();
```
- **Purpose**: Initializes all weight matrices and biases
- **Method**: Xavier/Glorot initialization
- **Scaling**: Proper scaling for activation functions
- **Bias Initialization**: Typically zeros

#### Initialization Strategy
- **Input Weights**: Xavier initialization
- **Hidden Weights**: Orthogonal initialization
- **Bias Vectors**: Zero initialization
- **Random Seed**: Configurable random seed

## Core Interface Implementation

### Update Method
```cpp
void update(double dt) override;
```
- **Purpose**: Updates GRU state for one time step
- **Parameter**: Time step duration
- **Override**: Overrides base class method
- **Implementation**: Delegates to private updateGRU

#### Update Process
1. **Input Processing**: Process current input vector
2. **Gate Computation**: Compute reset and update gates
3. **Candidate State**: Compute candidate hidden state
4. **State Update**: Update hidden state
5. **Spike Generation**: Convert to spike output
6. **Temporal Integration**: Integrate over time step

### Reset Method
```cpp
void reset() override;
```
- **Purpose**: Resets GRU to initial state
- **State Clearing**: Clears all dynamic states
- **Memory Reset**: Resets hidden state
- **Gate Reset**: Resets gate activations

## GRU-Specific Methods

### Hidden State Management
```cpp
void setHiddenState(const std::vector<double>& hidden);
std::vector<double> getHiddenState() const;
```

#### Set Hidden State
- **Purpose**: Sets the hidden state vector
- **Validation**: Validates vector size
- **State Update**: Updates internal hidden state
- **Consistency**: Maintains state consistency

#### Get Hidden State
- **Purpose**: Retrieves current hidden state
- **Return**: Copy of hidden state vector
- **Const Method**: Does not modify state
- **Access**: Provides read access

### Input Management
```cpp
void setInputSequence(const std::vector<std::vector<double>>& sequence);
void addInputVector(const std::vector<double>& input);
```

#### Set Input Sequence
- **Purpose**: Sets complete input sequence
- **Parameter**: Vector of input vectors
- **Validation**: Validates sequence dimensions
- **Buffer Management**: Manages input buffer

#### Add Input Vector
- **Purpose**: Adds single input vector
- **Parameter**: Input vector for current time step
- **Accumulation**: Accumulates in input buffer
- **Processing**: Prepares for next update

### Parameter Management
```cpp
void setDropoutRate(double rate);
void setGradientClipping(double threshold);
```

#### Dropout Configuration
- **Purpose**: Sets dropout rate for regularization
- **Range**: 0.0 to 1.0
- **Validation**: Validates rate range
- **Regularization**: Controls overfitting

#### Gradient Clipping
- **Purpose**: Sets gradient clipping threshold
- **Stability**: Prevents gradient explosion
- **Training**: Improves training stability
- **Convergence**: Helps convergence

## Private Implementation

### GRU Update Method
```cpp
private:
    void updateGRU(double dt);
```
- **Purpose**: Implements core GRU dynamics
- **Encapsulation**: Private implementation
- **Efficiency**: Optimized implementation
- **Accuracy**: Numerically stable

#### GRU Dynamics
The GRU update implements the standard GRU equations:

##### Reset Gate
```
r_t = σ(W_ir · x_t + b_ir + W_hr · h_{t-1} + b_hr)
```

##### Update Gate
```
z_t = σ(W_iz · x_t + b_iz + W_hz · h_{t-1} + b_hz)
```

##### Candidate Hidden State
```
ñ_t = tanh(W_in · x_t + b_in + r_t ⊙ (W_hn · h_{t-1} + b_hn))
```

##### Hidden State Update
```
h_t = (1 - z_t) ⊙ ñ_t + z_t ⊙ h_{t-1}
```

Where:
- **σ**: Sigmoid activation function
- **⊙**: Element-wise multiplication
- **W**: Weight matrices
- **b**: Bias vectors
- **h**: Hidden state
- **x**: Input vector

### Weight Matrices

#### Input-to-Hidden Weights
```cpp
std::vector<std::vector<double>> W_ir_;  // Reset gate input weights
std::vector<std::vector<double>> W_iz_;  // Update gate input weights
std::vector<std::vector<double>> W_in_;  // New gate input weights
```

#### Hidden-to-Hidden Weights
```cpp
std::vector<std::vector<double>> W_hr_;  // Reset gate hidden weights
std::vector<std::vector<double>> W_hz_;  // Update gate hidden weights
std::vector<std::vector<double>> W_hn_;  // New gate hidden weights
```

#### Bias Vectors
```cpp
std::vector<double> b_ir_, b_iz_, b_in_;  // Input biases
std::vector<double> b_hr_, b_hz_, b_hn_;  // Hidden biases
```

### State Variables
```cpp
std::vector<double> hidden_state_;
std::vector<double> input_buffer_;
std::vector<double> reset_gate_;
std::vector<double> update_gate_;
std::vector<double> new_gate_;
```

#### Hidden State
- **Purpose**: Current hidden state vector
- **Size**: Determined by hidden_size parameter
- **Memory**: Maintains sequence memory
- **Output**: Represents GRU output

#### Gate States
- **Reset Gate**: Controls information reset
- **Update Gate**: Controls information update
- **New Gate**: Candidate new information
- **Analysis**: Available for analysis and debugging

## Spike-Based Adaptations

### Spike Generation
```cpp
double spike_threshold_;
double spike_decay_;
std::vector<double> spike_accumulator_;
```

#### Threshold Mechanism
- **Spike Threshold**: Threshold for spike generation
- **Accumulator**: Accumulates hidden state values
- **Decay**: Decay rate for accumulator
- **Rate Coding**: Converts to spike rate

#### Temporal Integration
- **Time Constant**: Integration time constant
- **Temporal Trace**: Maintains temporal trace
- **Spike History**: Records spike history
- **Pattern Preservation**: Preserves temporal patterns

### Spike Processing
- **Rate Encoding**: Encodes information as spike rates
- **Temporal Patterns**: Maintains temporal spike patterns
- **Threshold Adaptation**: Adaptive spike thresholds
- **Noise Integration**: Integrates noise effects

## Utility Functions

### Activation Functions
```cpp
double sigmoid(double x) const;
double tanh_activation(double x) const;
```

#### Sigmoid Function
- **Purpose**: Gate activation function
- **Range**: 0 to 1
- **Properties**: Smooth, differentiable
- **Usage**: Reset and update gates

#### Tanh Function
- **Purpose**: New gate activation
- **Range**: -1 to 1
- **Properties**: Zero-centered
- **Usage**: Candidate hidden state

### Matrix Operations
```cpp
std::vector<double> matmul(const std::vector<std::vector<double>>& matrix,
                           const std::vector<double>& vector) const;
void addBias(std::vector<double>& result, const std::vector<double>& bias) const;
```

#### Matrix Multiplication
- **Purpose**: Efficient matrix-vector multiplication
- **Implementation**: Optimized for performance
- **SIMD**: Can be optimized with SIMD
- **Parallelization**: Parallelizable operation

#### Bias Addition
- **Purpose**: Adds bias vector to result
- **In-Place**: Modifies result vector
- **Efficiency**: Efficient implementation
- **Broadcasting**: Handles broadcasting

### Regularization Functions
```cpp
void applyDropout(std::vector<double>& values);
void clipGradients(std::vector<double>& gradients);
```

#### Dropout Application
- **Purpose**: Applies dropout for regularization
- **Random**: Uses random number generation
- **Training**: Only during training
- **Scaling**: Proper scaling compensation

#### Gradient Clipping
- **Purpose**: Clips gradients to prevent explosion
- **Norm**: Uses gradient norm clipping
- **Stability**: Improves training stability
- **Convergence**: Helps convergence

## GRU Architecture

### Gate Mechanisms

#### Reset Gate
- **Purpose**: Controls how much past information to forget
- **Activation**: Sigmoid (0 to 1)
- **Function**: Modulates hidden-to-hidden connections
- **Memory**: Selective memory reset

#### Update Gate
- **Purpose**: Controls how much to update hidden state
- **Activation**: Sigmoid (0 to 1)
- **Function**: Balances old and new information
- **Integration**: Information integration control

#### New Gate (Candidate)
- **Purpose**: Computes candidate new hidden state
- **Activation**: Tanh (-1 to 1)
- **Function**: Generates new information
- **Creativity**: New information generation

### Simplified Architecture
Compared to LSTM, GRU has:
- **Fewer Gates**: Only 2 gates vs 3 in LSTM
- **No Cell State**: Only hidden state
- **Fewer Parameters**: Approximately 25% fewer parameters
- **Faster Training**: Faster training and inference

### Memory Mechanism
- **Hidden State**: Single state vector
- **Gated Updates**: Controlled by update gate
- **Reset Mechanism**: Controlled by reset gate
- **Efficiency**: More efficient than LSTM

## Performance Characteristics

### Computational Complexity
- **Time Complexity**: O(hidden_size²) per time step
- **Space Complexity**: O(hidden_size) for states
- **Parameter Count**: 3 × (input_size + hidden_size) × hidden_size
- **Efficiency**: More efficient than LSTM

### Memory Requirements
- **State Storage**: Single hidden state vector
- **Weight Storage**: 6 weight matrices
- **Intermediate Values**: Gate activations
- **Reduced Memory**: Less memory than LSTM

### Numerical Stability
- **Gradient Flow**: Good gradient flow properties
- **Gate Saturation**: Can suffer from gate saturation
- **Initialization**: Proper initialization important
- **Clipping**: Gradient clipping helps stability

## Biological Applications

### Sequence Processing
- **Temporal Patterns**: Learning temporal sequences
- **Motor Control**: Motor sequence generation
- **Sensory Processing**: Sequential sensory processing
- **Memory Tasks**: Working memory modeling

### Cognitive Modeling
- **Attention**: Attention mechanisms
- **Planning**: Sequential planning
- **Decision Making**: Sequential decision making
- **Language**: Language processing

### Neural Dynamics
- **Temporal Coding**: Temporal information coding
- **Memory Formation**: Memory formation processes
- **Sequence Learning**: Sequence learning mechanisms
- **Predictive Coding**: Predictive sequence coding

## Integration with Modular System

### Base Class Compliance
- **Interface**: Implements all required methods
- **Polymorphism**: Supports polymorphic usage
- **Factory**: Created via NeuronFactory
- **Parameters**: Uses parameter system

### Framework Integration
- **Connections**: Compatible with connection system
- **Plasticity**: Works with plasticity mechanisms
- **Recording**: Records states and activations
- **Analysis**: Supports analysis tools

### Interoperability
- **Mixed Networks**: Can be mixed with other types
- **Hybrid Systems**: Compatible with biological neurons
- **Modular Design**: Fits modular architecture
- **Extensibility**: Easy to extend

## Usage Examples

### Basic Usage
```cpp
// Create GRU neuron
AdvancedNeuronParams params;
params.model = NeuronModel::GRU;
params.hidden_size = 64;
params.input_size = 32;
params.dropout_rate = 0.1;
params.gradient_clip_threshold = 1.0;

auto gru_neuron = std::make_shared<GRUNeuron>(params);
```

### Sequence Processing
```cpp
// Process sequence
std::vector<std::vector<double>> sequence = {
    {1.0, 0.5, 0.2, 0.8},  // Time step 1
    {0.8, 0.3, 0.7, 0.1},  // Time step 2
    {0.2, 0.9, 0.1, 0.6}   // Time step 3
};

gru_neuron->setInputSequence(sequence);

double dt = 1.0;
for (size_t t = 0; t < sequence.size(); ++t) {
    gru_neuron->update(dt);
    
    auto hidden = gru_neuron->getHiddenState();
    std::cout << "Time " << t << " hidden state size: " 
              << hidden.size() << std::endl;
}
```

### Parameter Tuning
```cpp
// Adjust parameters
gru_neuron->setDropoutRate(0.2);
gru_neuron->setGradientClipping(0.5);

// Process with new parameters
gru_neuron->reset();
// ... process sequence ...
```

### State Analysis
```cpp
// Analyze GRU state
auto state = gru_neuron->getState();
auto hidden = gru_neuron->getHiddenState();

// Compute state statistics
double mean = 0.0, variance = 0.0;
for (double value : hidden) {
    mean += value;
}
mean /= hidden.size();

for (double value : hidden) {
    variance += (value - mean) * (value - mean);
}
variance /= hidden.size();

std::cout << "Hidden state mean: " << mean << std::endl;
std::cout << "Hidden state variance: " << variance << std::endl;
```

## Advanced Features

### Attention Integration
- **Self-Attention**: Attention over hidden states
- **Multi-Head**: Multiple attention heads
- **Temporal Attention**: Time-based attention
- **Context Integration**: Context-aware processing

### Bidirectional GRU
- **Forward GRU**: Standard forward processing
- **Backward GRU**: Reverse processing
- **Bidirectional**: Combined processing
- **Context**: Full sequence context

### Hierarchical Processing
- **Multi-Layer**: Multiple GRU layers
- **Skip Connections**: Residual connections
- **Hierarchical**: Multiple time scales
- **Abstraction**: Different abstraction levels

## Future Enhancements

### Architecture Improvements
- **Minimal GRU**: Even simpler variants
- **Attention GRU**: Attention-based GRU
- **Sparse GRU**: Sparse connectivity
- **Adaptive GRU**: Adaptive architecture

### Optimization Features
- **Quantization**: Low-precision arithmetic
- **Pruning**: Network pruning
- **Distillation**: Knowledge distillation
- **Acceleration**: Hardware acceleration

### Biological Realism
- **Spiking GRU**: Fully spiking implementation
- **Dendritic**: Dendritic computation
- **Plasticity**: Synaptic plasticity
- **Homeostasis**: Homeostatic regulation

## Known Limitations

### Computational Limitations
- **Sequential Processing**: Limited time parallelization
- **Memory Requirements**: High memory for large hidden sizes
- **Gradient Issues**: Can suffer from gradient problems
- **Scalability**: Scalability with sequence length

### Architectural Limitations
- **Fixed Gates**: Fixed gate structure
- **Limited Memory**: Finite memory capacity
- **Interpretability**: Limited interpretability
- **Capacity**: Limited capacity compared to Transformers

### Biological Limitations
- **Artificial**: Not biologically plausible
- **Continuous**: Uses continuous values
- **Synchronous**: Synchronous updates
- **Global**: Unrealistic connectivity

---

**Note**: This documentation covers the complete GRUNeuron header file (115 lines), which provides a comprehensive implementation of Gated Recurrent Unit neurons for efficient sequence processing within the modular neuron system of the BrainLL framework.