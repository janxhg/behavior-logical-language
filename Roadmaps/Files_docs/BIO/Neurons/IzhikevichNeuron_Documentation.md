# IzhikevichNeuron.hpp - Technical Documentation

## General Information
- **File**: `IzhikevichNeuron.hpp`
- **Location**: `D:\recopilation\behavior-logical-language-0.8.X_V2_antes_de_reorganization\src\BIO\neurons\`
- **Size**: 24 lines of code
- **Language**: C++ Header
- **Purpose**: Izhikevich neuron model implementation with rich dynamics and multiple firing patterns

## Overview
This header file defines the `IzhikevichNeuron` class, which implements the Izhikevich neuron model. This model is renowned for its ability to reproduce a wide variety of neural firing patterns while maintaining computational efficiency. It bridges the gap between biological realism and computational tractability, making it ideal for large-scale neural network simulations.

## Dependencies and Includes

### Core Dependencies
```cpp
#include "NeuronBase.hpp"
```
- **NeuronBase.hpp**: Base class providing common neuron interface
- **Inheritance**: Inherits from `NeuronBase` for polymorphic behavior
- **Interface Compliance**: Implements required virtual methods

### Namespace
```cpp
namespace BrainLL {
```
- **BrainLL**: Framework namespace for organization
- **Consistency**: Maintains framework naming conventions

## IzhikevichNeuron Class

### Class Declaration
```cpp
class IzhikevichNeuron : public NeuronBase {
public:
    explicit IzhikevichNeuron(const AdvancedNeuronParams& params);
    
    void update(double dt) override;
    void reset() override;
    
    std::vector<double> getState() const override;
    void setState(const std::vector<double>& state) override;

private:
    void updateIzhikevich(double dt);
    
    // Izhikevich-specific state
    double recovery_variable_;
};
```

### Inheritance Structure
- **Base Class**: `NeuronBase`
- **Polymorphism**: Supports polymorphic usage
- **Interface Implementation**: Implements all required virtual methods
- **Specialization**: Specialized for Izhikevich dynamics

### Unique Features
- **Recovery Variable**: Additional state variable for rich dynamics
- **Multiple Firing Patterns**: Supports various neural firing patterns
- **Computational Efficiency**: Maintains computational efficiency
- **Biological Realism**: Good balance of realism and efficiency

## Constructor and Initialization

### Parameter-Based Construction
```cpp
explicit IzhikevichNeuron(const AdvancedNeuronParams& params);
```
- **Explicit Constructor**: Prevents implicit conversions
- **Parameter Input**: Takes comprehensive parameter structure
- **Initialization**: Initializes Izhikevich-specific parameters
- **Base Initialization**: Calls base class constructor

#### Izhikevich-Specific Parameters
The constructor extracts and uses the following parameters:
- **Parameter a**: Recovery time constant (typically 0.01-0.1)
- **Parameter b**: Sensitivity of recovery variable (typically 0.2-0.3)
- **Parameter c**: After-spike reset value of membrane potential
- **Parameter d**: After-spike reset increment of recovery variable
- **Threshold**: Spike threshold (typically +30 mV)
- **Initial Conditions**: Initial values for v and u

## Core Interface Implementation

### Update Method
```cpp
void update(double dt) override;
```
- **Purpose**: Updates neuron state using Izhikevich dynamics
- **Parameter**: Time step duration (dt)
- **Override**: Overrides base class virtual method
- **Implementation**: Delegates to private `updateIzhikevich` method

#### Update Process
1. **Input Integration**: Integrates synaptic inputs
2. **Membrane Dynamics**: Updates membrane potential (v)
3. **Recovery Dynamics**: Updates recovery variable (u)
4. **Spike Detection**: Checks for spike threshold crossing
5. **Reset Mechanism**: Applies post-spike reset
6. **Output Generation**: Generates spike output

### Reset Method
```cpp
void reset() override;
```
- **Purpose**: Resets neuron to initial state
- **Override**: Overrides base class virtual method
- **State Clearing**: Clears all dynamic state variables
- **Initial Conditions**: Returns to initial conditions

#### Reset Operations
- **Membrane Potential**: Reset to initial value
- **Recovery Variable**: Reset to initial value
- **Input Current**: Clear accumulated input
- **Spike State**: Clear spike flags
- **History**: Clear spike history

## State Management

### State Retrieval
```cpp
std::vector<double> getState() const override;
```
- **Purpose**: Gets current neuron state including recovery variable
- **Return**: Vector containing all state variables
- **Const Method**: Does not modify neuron state
- **Extended State**: Includes Izhikevich-specific variables

#### State Vector Contents
The returned vector contains:
1. **Membrane Potential (v)**: Current membrane voltage
2. **Recovery Variable (u)**: Current recovery variable value
3. **Input Current**: Accumulated input current
4. **Last Spike Time**: Time of last spike
5. **Parameter Values**: Current parameter values (a, b, c, d)

### State Setting
```cpp
void setState(const std::vector<double>& state) override;
```
- **Purpose**: Sets neuron state from vector
- **Parameter**: Vector containing state variables
- **Validation**: Validates state vector size and values
- **Recovery Restoration**: Restores recovery variable state

## Private Implementation

### Izhikevich Update Method
```cpp
private:
    void updateIzhikevich(double dt);
```
- **Purpose**: Implements core Izhikevich dynamics
- **Parameter**: Time step duration
- **Encapsulation**: Private implementation detail
- **Specialization**: Izhikevich-specific update logic

#### Izhikevich Dynamics
The Izhikevich model is described by:

```
dv/dt = 0.04*v² + 5*v + 140 - u + I
du/dt = a*(b*v - u)
```

With spike condition and reset:
```
if v ≥ 30 mV, then v ← c and u ← u + d
```

Where:
- **v**: Membrane potential
- **u**: Recovery variable
- **I**: Input current
- **a, b, c, d**: Model parameters

### Recovery Variable
```cpp
double recovery_variable_;
```
- **Purpose**: Stores the recovery variable (u)
- **Dynamics**: Provides negative feedback to membrane potential
- **Adaptation**: Accounts for activation of K+ and inactivation of Na+
- **Reset**: Modified after each spike

## Mathematical Model

### Differential Equations
The Izhikevich model consists of two coupled ODEs:

#### Membrane Potential Equation
```
dv/dt = 0.04*v² + 5*v + 140 - u + I
```
- **Quadratic Term**: 0.04*v² provides spike upstroke
- **Linear Term**: 5*v provides membrane dynamics
- **Constant**: 140 sets resting potential region
- **Recovery**: -u provides adaptation/recovery
- **Input**: +I external input current

#### Recovery Variable Equation
```
du/dt = a*(b*v - u)
```
- **Parameter a**: Time scale of recovery (smaller = slower)
- **Parameter b**: Sensitivity to subthreshold fluctuations
- **Coupling**: Couples recovery to membrane potential
- **Feedback**: Provides negative feedback mechanism

### Spike and Reset
When v ≥ 30 mV:
```
v ← c (reset membrane potential)
u ← u + d (increment recovery variable)
```
- **Parameter c**: After-spike reset value of v
- **Parameter d**: After-spike increment of u

## Firing Patterns and Parameter Sets

### Regular Spiking (RS)
```
a = 0.02, b = 0.2, c = -65, d = 8
```
- **Behavior**: Regular spiking with adaptation
- **Cell Type**: Cortical pyramidal neurons
- **Characteristics**: Spike-frequency adaptation

### Intrinsically Bursting (IB)
```
a = 0.02, b = 0.2, c = -55, d = 4
```
- **Behavior**: Bursts of spikes followed by quiescence
- **Cell Type**: Intrinsically bursting neurons
- **Characteristics**: Burst firing patterns

### Chattering (CH)
```
a = 0.02, b = 0.2, c = -50, d = 2
```
- **Behavior**: Stereotypical bursts of spikes
- **Cell Type**: Chattering neurons
- **Characteristics**: Rhythmic bursting

### Fast Spiking (FS)
```
a = 0.1, b = 0.2, c = -65, d = 2
```
- **Behavior**: Fast spiking without adaptation
- **Cell Type**: Interneurons
- **Characteristics**: High-frequency firing

### Low-Threshold Spiking (LTS)
```
a = 0.02, b = 0.25, c = -65, d = 2
```
- **Behavior**: Low-threshold calcium spikes
- **Cell Type**: LTS interneurons
- **Characteristics**: Rebound spiking

### Thalamic Relay (TR)
```
a = 0.02, b = 0.25, c = -65, d = 0.05
```
- **Behavior**: Tonic and burst modes
- **Cell Type**: Thalamic relay neurons
- **Characteristics**: Bistable dynamics

### Resonator (RZ)
```
a = 0.1, b = 0.26, c = -65, d = 2
```
- **Behavior**: Subthreshold oscillations
- **Cell Type**: Resonator neurons
- **Characteristics**: Frequency selectivity

## Biological Realism

### Physiological Basis
- **Ion Channels**: Represents multiple ion channel types
- **Membrane Dynamics**: Captures essential membrane properties
- **Adaptation**: Models spike-frequency adaptation
- **Bursting**: Captures bursting mechanisms

### Experimental Validation
- **Cortical Neurons**: Validated against cortical recordings
- **Firing Patterns**: Reproduces known firing patterns
- **Parameter Mapping**: Parameters map to biological properties
- **Pharmacological Effects**: Can model drug effects

### Functional Properties
- **Excitability**: Variable excitability properties
- **Resonance**: Subthreshold resonance
- **Bistability**: Bistable membrane dynamics
- **Adaptation**: Multiple adaptation mechanisms

## Parameter Configuration

### Core Parameters
- **a**: Recovery time constant (0.01-0.1)
  - Smaller values: Slower recovery
  - Larger values: Faster recovery
- **b**: Recovery sensitivity (0.2-0.3)
  - Controls subthreshold behavior
  - Affects resonance properties
- **c**: Reset potential (-65 to -50 mV)
  - After-spike membrane potential
  - Affects burst properties
- **d**: Recovery increment (0-8)
  - After-spike recovery change
  - Controls adaptation strength

### Parameter Relationships
- **a and b**: Control subthreshold dynamics
- **c and d**: Control post-spike behavior
- **Combinations**: Different combinations produce different patterns
- **Bifurcations**: Parameters control bifurcation points

### Tuning Guidelines
- **Regular Spiking**: Use standard RS parameters
- **Bursting**: Increase c (less negative reset)
- **Fast Spiking**: Increase a (faster recovery)
- **Adaptation**: Increase d (stronger adaptation)

## Performance Characteristics

### Computational Efficiency
- **Two Variables**: Only two state variables
- **Simple Equations**: Relatively simple equations
- **Fast Integration**: Efficient numerical integration
- **Scalable**: Scales well to large networks

### Numerical Stability
- **Stable Integration**: Generally stable for reasonable dt
- **Quadratic Nonlinearity**: Requires appropriate time step
- **Bounded Dynamics**: Variables remain in reasonable ranges
- **Robust**: Robust to parameter variations

### Memory Requirements
- **Minimal State**: Small state vector
- **Parameter Storage**: Few parameters to store
- **Efficient**: Memory-efficient implementation
- **Scalable**: Good memory scaling

## Biological Applications

### Cortical Modeling
- **Pyramidal Cells**: Models cortical pyramidal neurons
- **Interneurons**: Models various interneuron types
- **Network Dynamics**: Suitable for cortical networks
- **Oscillations**: Generates realistic oscillations

### Thalamic Modeling
- **Relay Neurons**: Models thalamic relay cells
- **Reticular Neurons**: Models reticular neurons
- **Sleep Rhythms**: Captures sleep-related rhythms
- **Sensory Processing**: Models sensory relay

### Subcortical Structures
- **Basal Ganglia**: Models basal ganglia neurons
- **Brainstem**: Models brainstem neurons
- **Spinal Cord**: Models spinal neurons
- **Cerebellum**: Models cerebellar neurons

## Integration with Modular System

### Base Class Compliance
- **Interface Implementation**: Implements all required methods
- **Polymorphic Usage**: Can be used polymorphically
- **Factory Creation**: Created via NeuronFactory
- **Parameter System**: Uses common parameter system

### Framework Integration
- **Connection System**: Compatible with connection system
- **Plasticity System**: Works with plasticity mechanisms
- **Recording System**: Records all state variables
- **Analysis Tools**: Supports pattern analysis

### Interoperability
- **Mixed Networks**: Can be mixed with other neuron types
- **Hybrid Systems**: Compatible with artificial neurons
- **Modular Design**: Fits modular architecture
- **Extensibility**: Easy to extend and modify

## Usage Examples

### Basic Usage
```cpp
// Create regular spiking Izhikevich neuron
AdvancedNeuronParams params;
params.model = NeuronModel::IZHIKEVICH;
params.a = 0.02;  // Recovery time constant
params.b = 0.2;   // Recovery sensitivity
params.c = -65.0; // Reset potential
params.d = 8.0;   // Recovery increment

auto izh_neuron = std::make_shared<IzhikevichNeuron>(params);
```

### Firing Pattern Demonstration
```cpp
// Demonstrate different firing patterns
double dt = 0.1;
double input_current = 10.0;

// Regular spiking pattern
for (int i = 0; i < 1000; ++i) {
    izh_neuron->addInput(input_current);
    izh_neuron->update(dt);
    
    if (izh_neuron->hasSpike()) {
        auto state = izh_neuron->getState();
        double v = state[0];
        double u = state[1];
        std::cout << "Spike at " << i*dt << " ms, v=" << v 
                  << ", u=" << u << std::endl;
    }
}
```

### Parameter Switching
```cpp
// Switch to bursting mode
izh_neuron->setParameter("c", -55.0);  // Less negative reset
izh_neuron->setParameter("d", 4.0);    // Smaller increment

// Switch to fast spiking mode
izh_neuron->setParameter("a", 0.1);    // Faster recovery
izh_neuron->setParameter("d", 2.0);    // Smaller increment
```

### State Analysis
```cpp
// Analyze neuron state
auto state = izh_neuron->getState();
double membrane_potential = state[0];
double recovery_variable = state[1];

std::cout << "V: " << membrane_potential 
          << ", U: " << recovery_variable << std::endl;

// Check for specific firing patterns
if (/* burst detection logic */) {
    std::cout << "Bursting detected" << std::endl;
}
```

## Advanced Features

### Bifurcation Analysis
- **Parameter Sweeps**: Systematic parameter exploration
- **Bifurcation Points**: Identify critical parameter values
- **Phase Portraits**: Analyze phase space dynamics
- **Stability Analysis**: Assess stability of fixed points

### Noise Integration
- **Additive Noise**: Add noise to input current
- **Multiplicative Noise**: Parameter noise
- **Channel Noise**: Ion channel noise effects
- **Stochastic Dynamics**: Stochastic differential equations

### Network Dynamics
- **Synchronization**: Network synchronization studies
- **Oscillations**: Network oscillation generation
- **Propagation**: Activity propagation patterns
- **Criticality**: Critical dynamics studies

## Future Enhancements

### Model Extensions
- **Three-Variable Models**: Add additional variables
- **Dendritic Processing**: Dendritic compartments
- **Axonal Dynamics**: Axonal conduction
- **Synaptic Dynamics**: Detailed synaptic models

### Biophysical Detail
- **Ion Channel Models**: Detailed ion channel kinetics
- **Calcium Dynamics**: Intracellular calcium
- **Metabolic Coupling**: Energy-dependent processes
- **Temperature Effects**: Temperature-dependent dynamics

### Performance Improvements
- **Optimized Integration**: Specialized integration methods
- **Lookup Tables**: Precomputed nonlinear functions
- **SIMD Operations**: Vectorized computations
- **GPU Acceleration**: GPU-based simulation

## Known Limitations

### Model Limitations
- **Simplified Biophysics**: Simplified biophysical mechanisms
- **Two Variables**: Limited to two state variables
- **Fixed Parameters**: Parameters typically fixed during simulation
- **No Spatial Structure**: No dendritic spatial structure

### Numerical Limitations
- **Time Step Constraints**: Quadratic term limits time step
- **Integration Errors**: Accumulation of numerical errors
- **Parameter Sensitivity**: Some sensitivity to parameters
- **Stiffness**: Can be numerically stiff for some parameters

### Biological Limitations
- **Phenomenological**: Phenomenological rather than mechanistic
- **Limited Ion Channels**: Doesn't model specific ion channels
- **No Morphology**: No dendritic morphology
- **Simplified Adaptation**: Simplified adaptation mechanisms

---

**Note**: This documentation covers the complete IzhikevichNeuron header file (24 lines), which provides a computationally efficient yet biologically realistic neuron model capable of reproducing a wide variety of neural firing patterns within the modular neuron system of the BrainLL framework.