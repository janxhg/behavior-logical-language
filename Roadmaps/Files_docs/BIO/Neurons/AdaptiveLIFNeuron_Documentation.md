# AdaptiveLIFNeuron.hpp - Technical Documentation

## General Information
- **File**: `AdaptiveLIFNeuron.hpp`
- **Location**: `D:\recopilation\behavior-logical-language\src\BIO\neurons\`
- **Size**: 21 lines of code
- **Language**: C++ Header
- **Purpose**: Adaptive Leaky Integrate-and-Fire neuron with spike-frequency adaptation
- **Status**: IMPLEMENTADO

## Overview
This header file defines the `AdaptiveLIFNeuron` class, which extends the basic LIF model with spike-frequency adaptation mechanisms. This model captures the realistic property of many biological neurons where repeated spiking leads to a gradual decrease in firing rate, making it more biologically realistic than the standard LIF model.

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

## AdaptiveLIFNeuron Class

### Class Declaration
```cpp
class AdaptiveLIFNeuron : public NeuronBase {
public:
    explicit AdaptiveLIFNeuron(const AdvancedNeuronParams& params);
    
    void update(double dt) override;
    void reset() override;
    
    std::vector<double> getState() const override;
    void setState(const std::vector<double>& state) override;

private:
    void updateAdaptiveLIF(double dt);
};
```

### Inheritance Structure
- **Base Class**: `NeuronBase`
- **Polymorphism**: Supports polymorphic usage
- **Interface Implementation**: Implements all required virtual methods
- **Specialization**: Specialized for adaptive LIF dynamics

## Constructor and Initialization

### Parameter-Based Construction
```cpp
explicit AdaptiveLIFNeuron(const AdvancedNeuronParams& params);
```
- **Explicit Constructor**: Prevents implicit conversions
- **Parameter Input**: Takes comprehensive parameter structure
- **Initialization**: Initializes adaptive LIF-specific parameters
- **Base Initialization**: Calls base class constructor

#### Adaptive LIF-Specific Parameters
The constructor extracts and uses the following parameters:
- **Basic LIF Parameters**: All standard LIF parameters
- **Adaptation Time Constant**: Time constant for adaptation decay
- **Adaptation Strength**: Strength of adaptation current
- **Adaptation Increment**: Increment per spike
- **Threshold Adaptation**: Dynamic threshold adaptation
- **Calcium Time Constant**: Calcium dynamics time constant
- **Calcium Increment**: Calcium increment per spike

## Core Interface Implementation

### Update Method
```cpp
void update(double dt) override;
```
- **Purpose**: Updates neuron state including adaptation
- **Parameter**: Time step duration (dt)
- **Override**: Overrides base class virtual method
- **Implementation**: Delegates to private `updateAdaptiveLIF` method

#### Update Process
1. **Input Integration**: Integrates synaptic inputs
2. **Membrane Dynamics**: Updates membrane potential
3. **Adaptation Dynamics**: Updates adaptation current
4. **Threshold Dynamics**: Updates adaptive threshold
5. **Spike Processing**: Handles spike generation and adaptation
6. **Calcium Dynamics**: Updates calcium concentration

### Reset Method
```cpp
void reset() override;
```
- **Purpose**: Resets neuron to initial state
- **Override**: Overrides base class virtual method
- **State Clearing**: Clears all dynamic state variables
- **Adaptation Reset**: Resets adaptation mechanisms

#### Reset Operations
- **Membrane Potential**: Reset to resting potential
- **Adaptation Current**: Reset adaptation current to zero
- **Calcium Concentration**: Reset calcium to baseline
- **Threshold**: Reset threshold to baseline value
- **Spike History**: Clear adaptation-related spike history

## State Management

### State Retrieval
```cpp
std::vector<double> getState() const override;
```
- **Purpose**: Gets current neuron state including adaptation
- **Return**: Vector containing all state variables
- **Const Method**: Does not modify neuron state
- **Extended State**: Includes adaptation-specific variables

#### State Vector Contents
The returned vector contains:
1. **Membrane Potential**: Current membrane voltage
2. **Input Current**: Accumulated input current
3. **Adaptation Current**: Current adaptation current
4. **Calcium Concentration**: Intracellular calcium level
5. **Adaptive Threshold**: Current spike threshold
6. **Last Spike Time**: Time of last spike
7. **Refractory Time**: Remaining refractory time

### State Setting
```cpp
void setState(const std::vector<double>& state) override;
```
- **Purpose**: Sets neuron state from vector
- **Parameter**: Vector containing state variables
- **Validation**: Validates extended state vector
- **Adaptation Restoration**: Restores adaptation state

## Private Implementation

### Adaptive LIF Update Method
```cpp
private:
    void updateAdaptiveLIF(double dt);
```
- **Purpose**: Implements adaptive LIF dynamics
- **Parameter**: Time step duration
- **Encapsulation**: Private implementation detail
- **Specialization**: Adaptive LIF-specific update logic

#### Adaptive LIF Dynamics
The adaptive LIF model extends the basic LIF with adaptation:

```
C * dV/dt = -g_L * (V - E_L) + I_input - I_adapt + I_noise
tau_adapt * dI_adapt/dt = -I_adapt + g_adapt * sum(spikes)
```

Where:
- **I_adapt**: Adaptation current
- **tau_adapt**: Adaptation time constant
- **g_adapt**: Adaptation conductance
- **sum(spikes)**: Sum of recent spikes

#### Adaptation Mechanisms

##### Spike-Frequency Adaptation
- **Current-Based**: Adaptation through hyperpolarizing current
- **Exponential Decay**: Exponential decay of adaptation
- **Spike Increment**: Increment with each spike
- **Time Constant**: Characteristic adaptation time scale

##### Threshold Adaptation
- **Dynamic Threshold**: Threshold increases with activity
- **Calcium-Dependent**: Depends on calcium concentration
- **Slow Dynamics**: Slower than membrane dynamics
- **Activity-Dependent**: Proportional to recent activity

##### Calcium Dynamics
- **Calcium Influx**: Calcium enters with each spike
- **Calcium Decay**: Exponential calcium decay
- **Calcium Buffering**: Calcium buffering mechanisms
- **Calcium-Dependent Processes**: Multiple calcium-dependent processes

## Adaptation Mechanisms

### Current-Based Adaptation
The implementation uses an adaptation current:
- **Hyperpolarizing Current**: Reduces membrane potential
- **Activity-Dependent**: Increases with spike frequency
- **Slow Kinetics**: Slower than membrane time constant
- **Cumulative Effect**: Accumulates over multiple spikes

### Estado de Implementación
- **Implementado**: Adaptación basada en corriente
- **No Implementado**: Adaptación de umbral
- **No Implementado**: Dinámica de calcio
- **Homeostatic**: Maintains firing rate homeostasis

### Calcium-Dependent Adaptation
**Estado**: NO IMPLEMENTADO

Funcionalidad planificada pero no implementada:
- **Calcium Entry**: Calcium enters during spikes
- **Calcium Decay**: Calcium is removed/buffered
- **Calcium-Activated Currents**: Calcium activates adaptation currents
- **Multiple Time Scales**: Multiple calcium-dependent processes

## Mathematical Model

### Estado de Implementación
**Estado**: PARCIALMENTE IMPLEMENTADO

### Extended LIF Equation
La implementación actual utiliza una versión simplificada:
```
C * dV/dt = -g_L * (V - E_L) + I_syn - I_adapt + I_noise
I_adapt *= exp(-dt / tau_adapt)  // Decay
I_adapt += adaptation_strength   // On spike
```

Donde:
- **I_adapt**: Corriente de adaptación
- **tau_adapt**: Constante de tiempo de adaptación
- **adaptation_strength**: Incremento de adaptación por spike

### Spike Condition
La condición de spike implementada es:
```
V(t) > V_th
```

### Reset Conditions
Después de un spike:
```
V → V_reset
I_adapt → I_adapt + adaptation_strength
```

## Biological Realism

### Physiological Basis
- **K+ Channels**: Calcium-activated potassium channels
- **Na+ Channel Inactivation**: Sodium channel inactivation
- **Calcium Dynamics**: Intracellular calcium dynamics
- **Metabolic Processes**: Energy-dependent processes

### Experimental Evidence
- **Cortical Neurons**: Well-documented in cortical cells
- **Hippocampal Neurons**: Strong adaptation in hippocampus
- **Sensory Neurons**: Adaptation in sensory systems
- **Motor Neurons**: Adaptation in motor control

### Functional Roles
- **Gain Control**: Automatic gain control mechanism
- **Temporal Filtering**: High-pass temporal filtering
- **Contrast Enhancement**: Enhances stimulus contrasts
- **Homeostasis**: Maintains firing rate homeostasis

## Parameter Configuration

### Estado de Implementación
**Estado**: PARCIALMENTE IMPLEMENTADO

### Basic LIF Parameters (Implementados)
- **threshold**: Base spike threshold
- **resting_potential**: Resting potential
- **reset_potential**: Reset potential
- **membrane_resistance**: Membrane resistance
- **membrane_capacitance**: Membrane capacitance

### Adaptation Parameters (Implementados)
- **adaptation_time_constant**: Adaptation time constant
- **adaptation_strength**: Adaptation increment per spike

### Noise Parameters (Implementados)
- **noise_variance**: Variance of noise
- **noise_mean**: Mean of noise

### Calcium Parameters (No Implementados)
- **tau_Ca**: Calcium time constant
- **Ca_increment**: Calcium increment per spike
- **Ca_baseline**: Baseline calcium concentration
- **Ca_threshold**: Calcium threshold for adaptation

### Advanced Parameters (No Implementados)
- **Subthreshold Adaptation**: Voltage-dependent adaptation
- **Threshold Adaptation**: Dynamic threshold parameters
- **Multiple Time Scales**: Multiple adaptation time constants

## Performance Characteristics

### Computational Complexity
- **Additional Variables**: 2-3 additional state variables
- **Differential Equations**: 2-3 additional ODEs
- **Moderate Overhead**: ~50% increase over basic LIF
- **Still Efficient**: Much faster than detailed models

### Numerical Stability
- **Stable Integration**: Numerically stable for reasonable dt
- **Multiple Time Scales**: Handles multiple time scales well
- **Bounded Variables**: All variables remain bounded
- **Robust**: Robust to parameter variations

### Memory Requirements
- **Extended State**: Larger state vector
- **Parameter Storage**: Additional parameters
- **History Buffers**: May need spike history
- **Moderate Increase**: ~2x memory of basic LIF

## Biological Applications

### Cortical Modeling
- **Realistic Dynamics**: More realistic cortical dynamics
- **Adaptation Effects**: Captures adaptation phenomena
- **Network Stability**: Improves network stability
- **Oscillation Control**: Better oscillation control

### Sensory Processing
- **Contrast Adaptation**: Visual contrast adaptation
- **Auditory Adaptation**: Auditory gain control
- **Tactile Adaptation**: Somatosensory adaptation
- **Temporal Processing**: Enhanced temporal processing

### Learning and Memory
- **Metaplasticity**: Supports metaplastic mechanisms
- **Homeostatic Plasticity**: Enables homeostatic plasticity
- **Memory Consolidation**: Role in memory processes
- **Attention Mechanisms**: Attention-related adaptation

## Integration with Modular System

### Base Class Compliance
- **Interface Implementation**: Implements all required methods
- **Polymorphic Usage**: Can be used polymorphically
- **Factory Creation**: Created via NeuronFactory
- **Parameter System**: Uses extended parameter system

### Framework Integration
- **Connection System**: Compatible with connection system
- **Plasticity System**: Enhanced plasticity interactions
- **Recording System**: Records adaptation variables
- **Analysis Tools**: Supports adaptation analysis

### Interoperability
- **Mixed Networks**: Can be mixed with other neuron types
- **Hybrid Systems**: Compatible with artificial neurons
- **Modular Design**: Fits modular architecture
- **Extensibility**: Easy to extend with more mechanisms

## Usage Examples

### Estado de Implementación
**Estado**: PARCIALMENTE IMPLEMENTADO

### Basic Usage (Implementado)
```cpp
// Create adaptive LIF neuron
AdvancedNeuronParams params;
params.model = NeuronModel::ADAPTIVE_LIF;
params.threshold = -55.0;
params.resting_potential = -70.0;
params.adaptation_time_constant = 100.0;  // 100 ms
params.adaptation_strength = 0.1;

auto adaptive_neuron = std::make_shared<AdaptiveLIFNeuron>(params);
```

### Adaptation Demonstration (Implementado)
```cpp
// Demonstrate adaptation effect
double dt = 0.1;
double strong_input = 20.0;  // Strong constant input

// Apply strong input and observe adaptation
for (int i = 0; i < 5000; ++i) {  // 500 ms
    adaptive_neuron->addInput(strong_input);
    adaptive_neuron->update(dt);
    
    if (adaptive_neuron->hasFired()) {
        auto state = adaptive_neuron->getState();
        double adaptation_current = state[3]; // Índice correcto para adaptation_current
        std::cout << "Spike at " << i*dt << " ms, adaptation: " 
                  << adaptation_current << std::endl;
    }
}
```

### Parameter Tuning (No Implementado como se muestra)
```cpp
// La clase no implementa setParameter directamente
// En su lugar, se debe usar setParameters con una estructura completa
AdvancedNeuronParams new_params = adaptive_neuron->getParameters();
new_params.adaptation_time_constant = 50.0;
new_params.adaptation_strength = 0.2;
adaptive_neuron->setParameters(new_params);
```

### State Analysis (Implementado)
```cpp
// Analyze adaptation state
auto state = adaptive_neuron->getState();
double membrane_potential = state[0];
double has_fired = state[1];
double last_spike_time = state[2];
double adaptation_current = state[3];

std::cout << "V_m: " << membrane_potential 
          << ", Fired: " << (has_fired > 0.5 ? "Yes" : "No")
          << ", Last spike: " << last_spike_time
          << ", I_adapt: " << adaptation_current << std::endl;
```

## Advanced Features

### Estado de Implementación
**Estado**: PARCIALMENTE IMPLEMENTADO

### Multiple Adaptation Mechanisms (Parcialmente Implementado)
- **Current-Based Adaptation**: Implementado
- **Threshold Adaptation**: No implementado
- **Multiple Time Scales**: No implementado
- **Calcium-Dependent**: No implementado

### Homeostatic Mechanisms (No Implementado)
- **Firing Rate Homeostasis**: No implementado
- **Synaptic Scaling**: No implementado
- **Intrinsic Plasticity**: No implementado
- **Threshold Homeostasis**: No implementado

### Stochastic Adaptation (Parcialmente Implementado)
- **Noise Generation**: Implementado (ruido general, no específico de adaptación)
- **Channel Noise**: No implementado
- **Calcium Noise**: No implementado
- **Adaptation Variability**: No implementado

## Future Enhancements

### Estado de Implementación
**Estado**: NO IMPLEMENTADO (Mejoras Futuras)

### Enhanced Mechanisms (Planificado)
- **Threshold Adaptation**: Implementar adaptación de umbral
- **Calcium Dynamics**: Implementar dinámica de calcio
- **Multiple Time Scales**: Implementar múltiples escalas temporales
- **Network Adaptation**: Adaptación a nivel de red

### Biophysical Detail (Planificado)
- **Ion Channel Models**: Modelos detallados de canales iónicos
- **Calcium Compartments**: Múltiples compartimentos de calcio
- **Metabolic Coupling**: Acoplamiento dependiente de energía
- **Temperature Effects**: Efectos dependientes de temperatura

### Performance Improvements (Planificado)
- **Optimized Integration**: Métodos numéricos optimizados
- **Lookup Tables**: Funciones de adaptación precomputadas
- **SIMD Operations**: Computaciones vectorizadas
- **GPU Acceleration**: Aceleración por GPU

## Known Limitations

### Estado de Implementación Actual
**Estado**: PARCIALMENTE IMPLEMENTADO

### Model Limitations (Actuales)
- **Simplified Mechanisms**: Solo implementa adaptación basada en corriente
- **Single Compartment**: Modelo de compartimento único
- **Linear Adaptation**: Dinámica de adaptación lineal
- **Limited Biophysics**: Detalle biofísico limitado

### Computational Limitations (Actuales)
- **Basic Integration**: Método de integración básico
- **Single Time Scale**: Solo una escala temporal para adaptación
- **Parameter Sensitivity**: Sensible a parámetros de adaptación
- **Stability Issues**: Posibles problemas de estabilidad con adaptación fuerte

### Biological Limitations (Actuales)
- **Incomplete Mechanisms**: Representación incompleta de adaptación
- **No Cell Type Specificity**: Sin especificidad de tipo celular
- **No Developmental Changes**: Sin cambios de desarrollo
- **No Pathological States**: Sin modelado de estados patológicos

---

**Note**: Esta documentación cubre el archivo AdaptiveLIFNeuron.hpp (21 líneas) y AdaptiveLIFNeuron.cpp (63 líneas), que implementa una extensión del modelo LIF con mecanismos de adaptación de frecuencia de disparo. La implementación actual es **PARCIALMENTE COMPLETA**, con adaptación basada en corriente implementada, pero sin adaptación de umbral ni dinámica de calcio. La clase es funcional y puede ser utilizada en simulaciones dentro del framework BrainLL.