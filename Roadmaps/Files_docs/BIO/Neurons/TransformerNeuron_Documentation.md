# TransformerNeuron.hpp - Technical Documentation

## General Information
- **File**: `TransformerNeuron.hpp` (IMPLEMENTADO)
- **Location**: `D:\recopilation\behavior-logical-language\src\BIO\neurons\`
- **Size**: 119 lines of code
- **Language**: C++ Header
- **Purpose**: Transformer neuron implementation with multi-head self-attention and feed-forward networks

## Overview
This header file defines the `TransformerNeuron` class, which implements a complete Transformer block within the modular neuron system. The Transformer architecture revolutionized sequence processing through self-attention mechanisms, enabling parallel processing and capturing long-range dependencies more effectively than RNNs.

## Dependencies and Includes

### Core Dependencies
```cpp
#include "NeuronBase.hpp" (IMPLEMENTADO)
#include <vector> (IMPLEMENTADO)
#include <memory> (IMPLEMENTADO)
#include <random> (IMPLEMENTADO)
#include <algorithm> (IMPLEMENTADO)
#include <cmath> (IMPLEMENTADO)
#include <functional> (IMPLEMENTADO)
```

#### Framework Dependencies
- **NeuronBase.hpp**: Base class for polymorphic behavior
- **Inheritance**: Provides common neuron interface

#### Standard Library
- **vector**: Dynamic arrays for sequences and weights
- **memory**: Smart pointer management
- **random**: Random number generation
- **algorithm**: STL algorithms
- **cmath**: Mathematical functions
- **functional**: Function objects

### Namespace
```cpp
namespace BrainLL {
```
- **BrainLL**: Framework namespace organization
- **Consistency**: Maintains naming conventions

## TransformerNeuron Class

### Class Declaration
```cpp
class TransformerNeuron : public NeuronBase {
public:
    explicit TransformerNeuron(const AdvancedNeuronParams& params);
    ~TransformerNeuron() = default;
    
    void update(double dt) override;
    void reset() override;
    
    // Transformer-specific methods
    void setInputSequence(const std::vector<std::vector<double>>& sequence);
    void addInputVector(const std::vector<double>& input);
    std::vector<std::vector<double>> getOutputSequence() const;
    std::vector<double> getLastOutput() const;
    
    std::vector<double> getState() const override;
    void setState(const std::vector<double>& state) override;
    
    // Attention analysis
    std::vector<std::vector<std::vector<double>>> getAttentionWeights() const;
    void setAttentionDropout(double dropout);
    void setFeedForwardDropout(double dropout);

private:
    void updateTransformer(double dt);
    void initializeWeights();
    
    // Core transformer operations
    std::vector<std::vector<double>> multiHeadSelfAttention(
        const std::vector<std::vector<double>>& input);
    std::vector<std::vector<double>> feedForward(
        const std::vector<std::vector<double>>& input);
    std::vector<std::vector<double>> layerNorm(
        const std::vector<std::vector<double>>& input,
        const std::vector<double>& gamma,
        const std::vector<double>& beta);
    std::vector<std::vector<double>> addResidual(
        const std::vector<std::vector<double>>& input,
        const std::vector<std::vector<double>>& residual);
    
    // Transformer parameters
    size_t d_model_;           // Model dimension
    size_t num_heads_;         // Number of attention heads
    size_t d_ff_;              // Feed-forward dimension
    size_t max_seq_length_;    // Maximum sequence length
    double attention_dropout_; // Attention dropout rate
    double ff_dropout_;        // Feed-forward dropout rate
    
    // Input/Output sequences
    std::vector<std::vector<double>> input_sequence_;
    std::vector<std::vector<double>> output_sequence_;
    
    // Position encoding
    std::vector<std::vector<double>> position_encoding_;
    
    // Multi-head attention parameters
    std::vector<std::vector<std::vector<double>>> W_q_;  // Query weights [head][d_model][d_k]
    std::vector<std::vector<std::vector<double>>> W_k_;  // Key weights [head][d_model][d_k]
    std::vector<std::vector<std::vector<double>>> W_v_;  // Value weights [head][d_model][d_v]
    std::vector<std::vector<double>> W_o_;               // Output projection [d_model][d_model]
    
    // Attention matrices (for analysis)
    std::vector<std::vector<std::vector<double>>> attention_weights_; // [head][seq][seq]
    
    // Feed-forward network parameters
    std::vector<std::vector<double>> W_ff1_;  // First layer weights [d_model][d_ff]
    std::vector<double> b_ff1_;               // First layer bias [d_ff]
    std::vector<std::vector<double>> W_ff2_;  // Second layer weights [d_ff][d_model]
    std::vector<double> b_ff2_;               // Second layer bias [d_model]
    
    // Layer normalization parameters
    std::vector<double> ln1_gamma_, ln1_beta_;  // First layer norm
    std::vector<double> ln2_gamma_, ln2_beta_;  // Second layer norm
    
    // Intermediate computation variables
    std::vector<std::vector<double>> attention_output_;
    std::vector<std::vector<double>> ff_output_;
    std::vector<std::vector<double>> residual1_;
    std::vector<std::vector<double>> residual2_;
    
    // Spike-based adaptations
    double spike_threshold_;
    double spike_decay_;
    std::vector<std::vector<double>> spike_accumulator_;
    
    // Temporal dynamics
    double time_constant_;
    std::vector<std::vector<double>> temporal_trace_;
    
    // Utility functions
    double dotProduct(const std::vector<double>& a, const std::vector<double>& b) const;
    std::vector<double> softmax(const std::vector<double>& input) const;
    std::vector<std::vector<double>> matmul(
        const std::vector<std::vector<double>>& A,
        const std::vector<std::vector<double>>& B) const;
    void addBias(std::vector<std::vector<double>>& result,
                 const std::vector<double>& bias) const;
    void applyDropout(std::vector<std::vector<double>>& values, double rate);
    
    // Weight initialization
    void initializeAttentionWeights();
    void initializeFeedForwardWeights();
    void initializeLayerNormParams();
    void initializePositionEncoding();
    
    // Spike-based attention
    std::vector<std::vector<double>> spikeBasedAttention(
        const std::vector<std::vector<double>>& queries,
        const std::vector<std::vector<double>>& keys,
        const std::vector<std::vector<double>>& values);
    
    // Random number generation
    mutable std::mt19937 rng_;
    mutable std::uniform_real_distribution<double> uniform_dist_;
    mutable std::normal_distribution<double> normal_dist_;
};
```

### Inheritance Structure
- **Base Class**: `NeuronBase`
- **Polymorphism**: Supports polymorphic usage
- **Interface**: Implements all required virtual methods
- **Specialization**: Specialized for Transformer dynamics

## Constructor and Initialization

### Parameter-Based Construction
```cpp
explicit TransformerNeuron(const AdvancedNeuronParams& params);
```
- **Explicit Constructor**: Prevents implicit conversions
- **Parameter Input**: Comprehensive parameter structure
- **Initialization**: Initializes all Transformer components
- **Weight Initialization**: Calls specialized initialization methods

#### Transformer-Specific Parameters
- **d_model**: Model dimension (typically 512, 768, 1024)
- **num_heads**: Number of attention heads (typically 8, 12, 16)
- **d_ff**: Feed-forward dimension (typically 4 × d_model)
- **max_seq_length**: Maximum sequence length
- **attention_dropout**: Dropout rate for attention
- **ff_dropout**: Dropout rate for feed-forward

### Weight Initialization
```cpp
private:
    void initializeWeights();
    void initializeAttentionWeights();
    void initializeFeedForwardWeights();
    void initializeLayerNormParams();
    void initializePositionEncoding();
```

#### Initialization Strategy
- **Attention Weights**: Xavier/Glorot initialization
- **Feed-Forward Weights**: He initialization for ReLU
- **Layer Norm**: Gamma=1, Beta=0
- **Position Encoding**: Sinusoidal encoding

## Core Interface Implementation

### Update Method
```cpp
void update(double dt) override;
```
- **Purpose**: Updates Transformer for one time step
- **Parameter**: Time step duration
- **Override**: Overrides base class method
- **Implementation**: Delegates to updateTransformer

#### Update Process
1. **Input Processing**: Process input sequence
2. **Position Encoding**: Add positional information
3. **Self-Attention**: Multi-head self-attention
4. **Residual Connection**: Add residual connection
5. **Layer Normalization**: Normalize activations
6. **Feed-Forward**: Feed-forward network
7. **Second Residual**: Second residual connection
8. **Second Layer Norm**: Final layer normalization
9. **Spike Generation**: Convert to spike output

### Reset Method
```cpp
void reset() override;
```
- **Purpose**: Resets Transformer to initial state
- **Sequence Clearing**: Clears input/output sequences
- **Attention Reset**: Resets attention weights
- **State Reset**: Resets all dynamic states

## Transformer-Specific Methods

### Sequence Management
```cpp
void setInputSequence(const std::vector<std::vector<double>>& sequence);
void addInputVector(const std::vector<double>& input);
std::vector<std::vector<double>> getOutputSequence() const;
std::vector<double> getLastOutput() const;
```

#### Set Input Sequence
- **Purpose**: Sets complete input sequence
- **Parameter**: Sequence of input vectors
- **Validation**: Validates sequence dimensions
- **Processing**: Prepares for attention computation

#### Add Input Vector
- **Purpose**: Adds single input vector to sequence
- **Parameter**: Input vector for current position
- **Accumulation**: Accumulates in input sequence
- **Length Check**: Checks maximum sequence length

#### Get Output Sequence
- **Purpose**: Retrieves complete output sequence
- **Return**: Processed sequence after attention and FF
- **Const Method**: Does not modify state
- **Analysis**: Enables sequence analysis

#### Get Last Output
- **Purpose**: Retrieves last output vector
- **Return**: Most recent output vector
- **Convenience**: Convenient access method
- **Current State**: Represents current state

### Attention Analysis
```cpp
std::vector<std::vector<std::vector<double>>> getAttentionWeights() const;
void setAttentionDropout(double dropout);
void setFeedForwardDropout(double dropout);
```

#### Get Attention Weights
- **Purpose**: Retrieves attention weight matrices
- **Return**: 3D tensor [head][query][key]
- **Analysis**: Enables attention analysis
- **Interpretability**: Provides interpretability

#### Set Dropout Rates
- **Purpose**: Configures dropout rates
- **Regularization**: Controls overfitting
- **Training**: Different rates for training/inference
- **Flexibility**: Runtime configuration

## Private Implementation

### Core Transformer Operations

#### Multi-Head Self-Attention
```cpp
std::vector<std::vector<double>> multiHeadSelfAttention(
    const std::vector<std::vector<double>>& input);
```
- **Purpose**: Implements multi-head self-attention
- **Input**: Input sequence
- **Output**: Attention-processed sequence
- **Parallelization**: Parallel attention heads

##### Attention Mechanism
1. **Linear Projections**: Q, K, V projections for each head
2. **Scaled Dot-Product**: Attention(Q,K,V) = softmax(QK^T/√d_k)V
3. **Multi-Head**: Concatenate multiple attention heads
4. **Output Projection**: Final linear projection

#### Feed-Forward Network
```cpp
std::vector<std::vector<double>> feedForward(
    const std::vector<std::vector<double>>& input);
```
- **Purpose**: Implements position-wise feed-forward network
- **Architecture**: Two linear transformations with ReLU
- **Formula**: FFN(x) = max(0, xW₁ + b₁)W₂ + b₂
- **Position-Wise**: Applied to each position independently

#### Layer Normalization
```cpp
std::vector<std::vector<double>> layerNorm(
    const std::vector<std::vector<double>>& input,
    const std::vector<double>& gamma,
    const std::vector<double>& beta);
```
- **Purpose**: Applies layer normalization
- **Formula**: LayerNorm(x) = γ(x-μ)/σ + β
- **Stabilization**: Stabilizes training
- **Normalization**: Normalizes across feature dimension

#### Residual Connections
```cpp
std::vector<std::vector<double>> addResidual(
    const std::vector<std::vector<double>>& input,
    const std::vector<std::vector<double>>& residual);
```
- **Purpose**: Adds residual connections
- **Formula**: output = input + residual
- **Gradient Flow**: Improves gradient flow
- **Training**: Enables deeper networks

### Weight Matrices

#### Attention Weights
```cpp
std::vector<std::vector<std::vector<double>>> W_q_;  // Query weights
std::vector<std::vector<std::vector<double>>> W_k_;  // Key weights
std::vector<std::vector<std::vector<double>>> W_v_;  // Value weights
std::vector<std::vector<double>> W_o_;               // Output projection
```

#### Feed-Forward Weights
```cpp
std::vector<std::vector<double>> W_ff1_;  // First layer weights
std::vector<double> b_ff1_;               // First layer bias
std::vector<std::vector<double>> W_ff2_;  // Second layer weights
std::vector<double> b_ff2_;               // Second layer bias
```

#### Layer Normalization Parameters
```cpp
std::vector<double> ln1_gamma_, ln1_beta_;  // First layer norm
std::vector<double> ln2_gamma_, ln2_beta_;  // Second layer norm
```

### Position Encoding
```cpp
std::vector<std::vector<double>> position_encoding_;
```

#### Sinusoidal Encoding
- **Formula**: PE(pos,2i) = sin(pos/10000^(2i/d_model))
- **Formula**: PE(pos,2i+1) = cos(pos/10000^(2i/d_model))
- **Purpose**: Provides positional information
- **Properties**: Allows extrapolation to longer sequences

## Spike-Based Adaptations

### Spike Generation
```cpp
double spike_threshold_;
double spike_decay_;
std::vector<std::vector<double>> spike_accumulator_;
```

#### Threshold Mechanism
- **Spike Threshold**: Threshold for spike generation
- **Accumulator**: Accumulates attention outputs
- **Decay**: Decay rate for accumulator
- **Rate Coding**: Converts to spike rates

#### Temporal Integration
- **Time Constant**: Integration time constant
- **Temporal Trace**: Maintains temporal trace
- **Spike History**: Records spike history
- **Pattern Preservation**: Preserves attention patterns

### Spike-Based Attention
```cpp
std::vector<std::vector<double>> spikeBasedAttention(
    const std::vector<std::vector<double>>& queries,
    const std::vector<std::vector<double>>& keys,
    const std::vector<std::vector<double>>& values);
```
- **Purpose**: Implements spike-based attention mechanism
- **Adaptation**: Adapts attention for spiking neurons
- **Temporal**: Incorporates temporal dynamics
- **Efficiency**: More biologically plausible

## Utility Functions

### Mathematical Operations
```cpp
double dotProduct(const std::vector<double>& a, const std::vector<double>& b) const;
std::vector<double> softmax(const std::vector<double>& input) const;
std::vector<std::vector<double>> matmul(
    const std::vector<std::vector<double>>& A,
    const std::vector<std::vector<double>>& B) const;
```

#### Dot Product
- **Purpose**: Computes dot product of two vectors
- **Efficiency**: Optimized implementation
- **Usage**: Used in attention computation
- **SIMD**: Can be optimized with SIMD

#### Softmax Function
- **Purpose**: Computes softmax activation
- **Numerical Stability**: Numerically stable implementation
- **Usage**: Attention weight normalization
- **Temperature**: Can include temperature scaling

#### Matrix Multiplication
- **Purpose**: Efficient matrix multiplication
- **Implementation**: Optimized for performance
- **Parallelization**: Parallelizable operation
- **Memory**: Memory-efficient implementation

### Regularization Functions
```cpp
void addBias(std::vector<std::vector<double>>& result,
             const std::vector<double>& bias) const;
void applyDropout(std::vector<std::vector<double>>& values, double rate);
```

#### Bias Addition
- **Purpose**: Adds bias to matrix
- **Broadcasting**: Handles bias broadcasting
- **In-Place**: Modifies result matrix
- **Efficiency**: Efficient implementation

#### Dropout Application
- **Purpose**: Applies dropout for regularization
- **Random**: Uses random number generation
- **Training**: Only during training
- **Scaling**: Proper scaling compensation

## Transformer Architecture

### Self-Attention Mechanism

#### Scaled Dot-Product Attention
```
Attention(Q,K,V) = softmax(QK^T/√d_k)V
```
- **Queries**: What information to look for
- **Keys**: What information is available
- **Values**: The actual information content
- **Scaling**: Prevents softmax saturation

#### Multi-Head Attention
```
MultiHead(Q,K,V) = Concat(head₁,...,headₕ)W^O
where headᵢ = Attention(QWᵢ^Q, KWᵢ^K, VWᵢ^V)
```
- **Multiple Heads**: Different representation subspaces
- **Parallel Processing**: Parallel attention computation
- **Concatenation**: Combines multiple perspectives
- **Output Projection**: Final linear transformation

### Feed-Forward Network
```
FFN(x) = max(0, xW₁ + b₁)W₂ + b₂
```
- **Two Layers**: Two linear transformations
- **ReLU Activation**: Non-linear activation
- **Position-Wise**: Applied independently to each position
- **Dimension**: Typically d_ff = 4 × d_model

### Layer Normalization
```
LayerNorm(x) = γ ⊙ (x - μ)/σ + β
```
- **Normalization**: Normalizes across features
- **Learnable Parameters**: γ (scale) and β (shift)
- **Stabilization**: Stabilizes training
- **Pre-Norm**: Applied before sub-layers

### Residual Connections
```
output = LayerNorm(x + Sublayer(x))
```
- **Skip Connections**: Direct connections
- **Gradient Flow**: Improves gradient flow
- **Deep Networks**: Enables deeper architectures
- **Identity Mapping**: Preserves information

## Performance Characteristics

### Computational Complexity
- **Time Complexity**: O(n²d) for self-attention (n = sequence length)
- **Space Complexity**: O(n²) for attention matrices
- **Parallelization**: Highly parallelizable
- **Efficiency**: More efficient than RNNs for long sequences

### Memory Requirements
- **Attention Matrices**: O(n²) memory for attention weights
- **Weight Storage**: Large number of parameters
- **Intermediate Values**: Multiple intermediate computations
- **Sequence Buffer**: Input/output sequence storage

### Scalability
- **Sequence Length**: Quadratic scaling with sequence length
- **Model Size**: Linear scaling with model dimension
- **Batch Size**: Efficient batch processing
- **Hardware**: Benefits from parallel hardware

## Biological Applications

### Cognitive Modeling
- **Attention**: Models attention mechanisms
- **Working Memory**: Working memory processes
- **Language**: Language understanding and generation
- **Reasoning**: Complex reasoning tasks

### Neural Dynamics
- **Global Connectivity**: Models global brain connectivity
- **Information Integration**: Information integration across regions
- **Temporal Processing**: Temporal information processing
- **Predictive Coding**: Predictive processing mechanisms

### Sequence Processing
- **Long-Range Dependencies**: Captures long-range dependencies
- **Parallel Processing**: Parallel sequence processing
- **Context Integration**: Integrates contextual information
- **Pattern Recognition**: Complex pattern recognition

## Integration with Modular System

### Base Class Compliance
- **Interface**: Implements all required methods
- **Polymorphism**: Supports polymorphic usage
- **Factory**: Created via NeuronFactory
- **Parameters**: Uses extended parameter system

### Framework Integration
- **Connections**: Compatible with connection system
- **Plasticity**: Works with attention-based plasticity
- **Recording**: Records attention weights and states
- **Analysis**: Supports attention analysis tools

### Interoperability
- **Mixed Networks**: Can be mixed with other neuron types
- **Hybrid Systems**: Compatible with biological neurons
- **Modular Design**: Fits modular architecture
- **Extensibility**: Easy to extend with new mechanisms

## Usage Examples

### Basic Usage
```cpp
// Create Transformer neuron
AdvancedNeuronParams params;
params.model = NeuronModel::TRANSFORMER;
params.d_model = 512;
params.num_heads = 8;
params.d_ff = 2048;
params.max_seq_length = 100;
params.attention_dropout = 0.1;
params.ff_dropout = 0.1;

auto transformer_neuron = std::make_shared<TransformerNeuron>(params);
```

### Sequence Processing
```cpp
// Process sequence with attention
std::vector<std::vector<double>> sequence = {
    {1.0, 0.5, 0.2, 0.8, 0.3},  // Position 1
    {0.8, 0.3, 0.7, 0.1, 0.9},  // Position 2
    {0.2, 0.9, 0.1, 0.6, 0.4},  // Position 3
    {0.7, 0.1, 0.8, 0.2, 0.6}   // Position 4
};

transformer_neuron->setInputSequence(sequence);

double dt = 1.0;
transformer_neuron->update(dt);

// Get processed sequence
auto output_sequence = transformer_neuron->getOutputSequence();
auto last_output = transformer_neuron->getLastOutput();

std::cout << "Output sequence length: " << output_sequence.size() << std::endl;
std::cout << "Last output dimension: " << last_output.size() << std::endl;
```

### Attention Analysis
```cpp
// Analyze attention patterns
auto attention_weights = transformer_neuron->getAttentionWeights();

std::cout << "Number of heads: " << attention_weights.size() << std::endl;

for (size_t head = 0; head < attention_weights.size(); ++head) {
    std::cout << "Head " << head << " attention matrix:" << std::endl;
    for (size_t i = 0; i < attention_weights[head].size(); ++i) {
        for (size_t j = 0; j < attention_weights[head][i].size(); ++j) {
            std::cout << attention_weights[head][i][j] << " ";
        }
        std::cout << std::endl;
    }
    std::cout << std::endl;
}
```

### Dynamic Configuration
```cpp
// Adjust dropout rates during training
transformer_neuron->setAttentionDropout(0.2);
transformer_neuron->setFeedForwardDropout(0.15);

// Process with new configuration
transformer_neuron->reset();
// ... process sequence ...
```

## Advanced Features

### Attention Variants
- **Sparse Attention**: Sparse attention patterns
- **Local Attention**: Local attention windows
- **Relative Position**: Relative position encoding
- **Causal Attention**: Causal (masked) attention

### Architecture Variants
- **Pre-Norm**: Pre-layer normalization
- **Post-Norm**: Post-layer normalization
- **GLU**: Gated Linear Units
- **SwiGLU**: Swish-Gated Linear Units

### Optimization Features
- **Gradient Checkpointing**: Memory-efficient training
- **Mixed Precision**: Half-precision training
- **Attention Caching**: Cached attention computation
- **Flash Attention**: Memory-efficient attention

## Future Enhancements

### Architecture Improvements
- **Sparse Transformers**: Sparse attention patterns
- **Linformer**: Linear attention complexity
- **Performer**: Fast attention via random features
- **Synthesizer**: Learned attention patterns

### Biological Realism
- **Spiking Transformers**: Fully spiking implementation
- **Dendritic Attention**: Dendritic computation
- **Plasticity**: Synaptic plasticity mechanisms
- **Homeostasis**: Homeostatic regulation

### Efficiency Improvements
- **Quantization**: Low-precision arithmetic
- **Pruning**: Attention head pruning
- **Distillation**: Knowledge distillation
- **Hardware**: Specialized hardware acceleration

## Known Limitations

### Computational Limitations
- **Quadratic Complexity**: O(n²) attention complexity
- **Memory Requirements**: High memory for long sequences
- **Sequential Dependency**: Some sequential dependencies remain
- **Parallelization**: Limited by attention computation

### Architectural Limitations
- **Fixed Architecture**: Fixed attention structure
- **Position Encoding**: Limited position encoding
- **Context Length**: Limited context length
- **Interpretability**: Limited interpretability

### Biological Limitations
- **Artificial**: Not biologically plausible
- **Global Attention**: Unrealistic global connectivity
- **Synchronous**: Synchronous computation
- **Continuous**: Uses continuous values

---

**Note**: This documentation covers the complete TransformerNeuron header file (119 lines), which provides a sophisticated implementation of Transformer blocks with multi-head self-attention, feed-forward networks, and spike-based adaptations within the modular neuron system of the BrainLL framework.