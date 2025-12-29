# PlasticityRules.cpp - Technical Documentation

## General Information
- **File**: `PlasticityRules.cpp`
- **Location**: `D:\recopilation\behavior-logical-language-0.8.X_V2_antes_de_reorganization\src\BIO\`
- **Size**: 340 lines of code
- **Language**: C++
- **Namespace**: Global (no explicit namespace)

## Dependencies
- `../../include/PlasticityManager.hpp` - Plasticity management interface
- `../../include/DebugConfig.hpp` - Debug configuration
- `../../include/AdvancedNeuralNetwork.hpp` - Neural network interface
- `<cmath>` - Mathematical functions
- `<algorithm>` - STL algorithms
- `<random>` - Random number generation

## Overview
This file implements a comprehensive collection of synaptic plasticity rules that govern how neural connections change over time based on activity patterns. It provides implementations of major plasticity mechanisms found in biological neural networks and computational neuroscience.

## Implemented Plasticity Rules

### 1. STDP (Spike-Timing Dependent Plasticity)
**Class**: `STDPRule`

#### Description
Implements the fundamental STDP mechanism where synaptic strength changes based on the relative timing of pre- and post-synaptic spikes.

#### Key Features
- **Potentiation**: Strengthens connections when post-synaptic spike follows pre-synaptic spike
- **Depression**: Weakens connections when pre-synaptic spike follows post-synaptic spike
- **Time Window**: Only considers spikes within 100ms window
- **Exponential Decay**: Uses exponential functions for timing-dependent weight changes

#### Parameters
- `A_plus` (0.01) - Potentiation learning rate
- `A_minus` (0.012) - Depression learning rate  
- `tau_plus` (20.0) - Potentiation time constant
- `tau_minus` (20.0) - Depression time constant

#### Methods
- `updateWeight(current_weight, pre_spike_time, post_spike_time, dt)` - Main update function
- `setParameters(a_plus, a_minus, t_plus, t_minus)` - Parameter configuration

### 2. BCM (Bienenstock-Cooper-Munro) Rule
**Class**: `BCMRule`

#### Description
Implements the BCM learning rule with a sliding threshold that prevents runaway potentiation and enables selective strengthening of strong inputs.

#### Key Features
- **Sliding Threshold**: Dynamically adjusts based on post-synaptic activity
- **Selective Potentiation**: Strengthens only inputs that exceed the threshold
- **Homeostatic**: Maintains overall activity levels through threshold adaptation

#### Parameters
- `learning_rate` (0.001) - Base learning rate
- `tau_theta` (1000.0) - Threshold adaptation time constant
- `theta` - Current sliding threshold
- `avg_activity` - Average post-synaptic activity

#### Methods
- `updateWeight(current_weight, pre_activity, post_activity, dt)` - Weight update
- `updateThreshold(post_activity, dt)` - Threshold adaptation
- `getThreshold()` - Get current threshold

### 3. Hebbian Learning Rule
**Class**: `HebbianRule`

#### Description
Classic Hebbian learning: "Cells that fire together, wire together." Strengthens connections between simultaneously active neurons.

#### Key Features
- **Correlation-Based**: Strengthens connections based on activity correlation
- **Weight Decay**: Includes decay term to prevent unlimited growth
- **Simple Implementation**: Basic Hebbian mechanism

#### Parameters
- `learning_rate` (0.01) - Hebbian learning rate
- `decay_rate` (0.001) - Weight decay rate

#### Methods
- `updateWeight(current_weight, pre_activity, post_activity, dt)` - Main update
- `setParameters(learning_rate, decay_rate)` - Parameter setting

### 4. Anti-Hebbian Learning Rule
**Class**: `AntiHebbianRule`

#### Description
Opposite of Hebbian learning - weakens connections between simultaneously active neurons. Useful for decorrelation and competitive learning.

#### Key Features
- **Decorrelation**: Reduces correlation between neural activities
- **Competitive Learning**: Enables winner-take-all dynamics
- **Weight Decay**: Includes stabilizing decay term

#### Parameters
- `learning_rate` (0.01) - Anti-Hebbian learning rate
- `decay_rate` (0.001) - Weight decay rate

#### Methods
- `updateWeight(current_weight, pre_activity, post_activity, dt)` - Main update
- `setParameters(learning_rate, decay_rate)` - Parameter configuration

### 5. Reinforcement Learning Rule
**Class**: `ReinforcementRule`

#### Description
Implements reward-based learning using eligibility traces and reward prediction error, similar to temporal difference learning.

#### Key Features
- **Eligibility Traces**: Maintains memory of recent activity correlations
- **Reward Prediction Error**: Updates based on difference from expected reward
- **Temporal Credit Assignment**: Assigns credit to recent activity patterns

#### Parameters
- `learning_rate` (0.01) - Base learning rate
- `gamma` (0.95) - Discount factor for eligibility traces
- `eligibility_trace` - Current eligibility trace value
- `reward_signal` - Baseline reward expectation

#### Methods
- `updateWeight(current_weight, pre_activity, post_activity, reward, dt)` - Main update
- `setReward(reward)` - Set reward signal
- `resetTrace()` - Reset eligibility trace
- `setParameters(learning_rate, discount_factor)` - Parameter setting

### 6. Homeostatic Plasticity Rule
**Class**: `HomeostaticRule`

#### Description
Maintains neural firing rates around a target level through global scaling of synaptic weights.

#### Key Features
- **Rate Homeostasis**: Maintains target firing rate
- **Global Scaling**: Scales all weights proportionally
- **Slow Adaptation**: Uses long time constants for stability

#### Parameters
- `target_firing_rate` (5.0) - Target firing rate in Hz
- `learning_rate` (0.001) - Homeostatic learning rate
- `tau_homeostatic` (10000.0) - Time constant for rate filtering
- `rate_filter` - Filtered firing rate estimate

#### Methods
- `updateWeight(current_weight, post_activity, dt)` - Weight scaling update
- `setTargetRate(target_rate)` - Set target firing rate
- `getCurrentRate()` - Get current filtered rate
- `setParameters(target_rate, learning_rate, tau)` - Parameter configuration

### 7. Metaplasticity Rule
**Class**: `MetaplasticityRule`

#### Description
Implements "plasticity of plasticity" - the learning rate itself changes based on activity history.

#### Key Features
- **Adaptive Learning Rate**: Learning rate changes with activity
- **Activity History**: Tracks recent activity patterns
- **Plasticity Threshold**: Modulates plasticity based on history

#### Parameters
- `base_learning_rate` (0.01) - Base learning rate
- `meta_learning_rate` (0.001) - Rate of plasticity adaptation
- `plasticity_threshold` - Current plasticity modulation factor
- `activity_history` - Recent activity history

#### Methods
- `updateWeight(current_weight, pre_activity, post_activity, dt)` - Adaptive update
- `getPlasticityThreshold()` - Get current threshold
- `setParameters(base_lr, meta_lr)` - Parameter setting

## Global Functions

### Initialization
- **`initializePlasticityRules()`** - Initialize all global rule instances

### Rule Application Functions
- **`applySTDP(weight, pre_time, post_time, dt)`** - Apply STDP rule
- **`applyBCM(weight, pre_activity, post_activity, dt)`** - Apply BCM rule
- **`applyHebbian(weight, pre_activity, post_activity, dt)`** - Apply Hebbian rule
- **`applyAntiHebbian(weight, pre_activity, post_activity, dt)`** - Apply Anti-Hebbian rule
- **`applyReinforcement(weight, pre_activity, post_activity, reward, dt)`** - Apply reinforcement rule
- **`applyHomeostatic(weight, post_activity, dt)`** - Apply homeostatic rule
- **`applyMetaplasticity(weight, pre_activity, post_activity, dt)`** - Apply metaplasticity rule

### Utility Functions
- **`setReinforcementReward(reward)`** - Set global reward signal
- **`resetReinforcementTrace()`** - Reset global eligibility trace
- **`getHomeostaticRate()`** - Get current homeostatic rate
- **`getMetaplasticityThreshold()`** - Get current metaplasticity threshold

## Global State Management

### Static Instances
The file maintains global static instances of all plasticity rules:
- `global_stdp_rule` - Global STDP instance
- `global_bcm_rule` - Global BCM instance
- `global_hebbian_rule` - Global Hebbian instance
- `global_anti_hebbian_rule` - Global Anti-Hebbian instance
- `global_reinforcement_rule` - Global reinforcement instance
- `global_homeostatic_rule` - Global homeostatic instance
- `global_metaplasticity_rule` - Global metaplasticity instance

### Lazy Initialization
All global functions use lazy initialization - rules are created on first use if not already initialized.

## Advanced Technical Features

### Weight Bounds
- **Clamping**: All rules clamp weights between 0.0 and 10.0
- **Stability**: Prevents runaway weight growth or negative weights
- **Consistency**: Uniform bounds across all plasticity types

### Time Integration
- **Continuous Time**: All rules support continuous-time integration
- **Delta Time**: Proper scaling with integration time step
- **Numerical Stability**: Exponential decay functions for stability

### Activity Filtering
- **Temporal Filtering**: BCM and homeostatic rules use temporal filtering
- **Exponential Filters**: First-order exponential filters for activity
- **Multiple Time Scales**: Different time constants for different processes

### Stochastic Elements
- **Random Number Generation**: Uses standard library random generators
- **Noise Resilience**: Rules designed to handle noisy inputs
- **Deterministic Core**: Core algorithms are deterministic

## Design Patterns

### Strategy Pattern
- **Rule Selection**: Different plasticity strategies for different contexts
- **Uniform Interface**: All rules follow similar update patterns
- **Runtime Selection**: Can switch between rules during simulation

### Singleton Pattern (Implicit)
- **Global Instances**: Single global instance of each rule type
- **Lazy Initialization**: Created on first use
- **Shared State**: Global state accessible across the system

### Template Method Pattern
- **Common Structure**: All rules follow similar update structure
- **Specialized Steps**: Each rule implements specific update logic
- **Consistent Interface**: Uniform parameter and method signatures

## Performance Considerations

### Computational Efficiency
- **Simple Mathematics**: Uses basic mathematical operations
- **Minimal Allocations**: Reuses existing data structures
- **Cache-Friendly**: Sequential access patterns where possible

### Memory Usage
- **Lightweight Objects**: Small memory footprint per rule
- **Static Allocation**: Global instances avoid repeated allocation
- **Minimal State**: Only essential state variables maintained

### Numerical Stability
- **Bounded Operations**: All operations maintain numerical bounds
- **Exponential Functions**: Use stable exponential implementations
- **Overflow Protection**: Prevents numerical overflow/underflow

## System Integration

### BrainLL Framework
- **Header Dependencies**: Integrates with BrainLL header system
- **Debug Support**: Uses DebugConfig for logging
- **Network Integration**: Compatible with AdvancedNeuralNetwork

### Plasticity Engine
- **Engine Integration**: Designed for use with PlasticityEngine
- **Manager Compatibility**: Works with PlasticityManager
- **Rule Selection**: Supports dynamic rule selection

### Neural Networks
- **Connection Updates**: Updates synaptic connection weights
- **Activity-Based**: Uses neural activity patterns
- **Real-Time**: Suitable for real-time simulation

## Implementation Status

### Fully Implemented
- ✅ **All Seven Plasticity Rules**: Complete implementations
- ✅ **Global Functions**: All application functions working
- ✅ **Parameter Management**: Full parameter control
- ✅ **Weight Bounds**: Proper weight clamping
- ✅ **Time Integration**: Continuous-time support
- ✅ **Initialization System**: Lazy initialization working

### Advanced Features
- ✅ **Multiple Time Scales**: Different time constants supported
- ✅ **Activity Filtering**: Temporal filtering implemented
- ✅ **Eligibility Traces**: Reinforcement learning traces
- ✅ **Sliding Thresholds**: BCM threshold adaptation
- ✅ **Metaplasticity**: Adaptive learning rates

### Integration Features
- ✅ **Global State Management**: Centralized rule instances
- ✅ **Utility Functions**: Helper functions for common operations
- ✅ **Error Handling**: Robust error handling and bounds checking

## Use Cases

### Computational Neuroscience
- **Biological Modeling**: Realistic synaptic plasticity simulation
- **Learning Studies**: Investigation of different learning mechanisms
- **Network Dynamics**: Study of network-level plasticity effects

### Machine Learning
- **Neural Network Training**: Biologically-inspired learning algorithms
- **Adaptive Systems**: Self-modifying neural architectures
- **Reinforcement Learning**: Reward-based weight updates

### Research Applications
- **Plasticity Comparison**: Comparing different plasticity mechanisms
- **Parameter Studies**: Systematic parameter exploration
- **Hybrid Models**: Combining multiple plasticity types

### Educational Use
- **Plasticity Demonstration**: Teaching synaptic plasticity concepts
- **Interactive Learning**: Real-time plasticity visualization
- **Algorithm Understanding**: Implementation reference for students

## Future Improvements

### Additional Rules
- **Calcium-Based Plasticity**: More detailed calcium dynamics
- **Protein Synthesis**: Long-term plasticity mechanisms
- **Structural Plasticity**: Synapse formation and elimination
- **Neuromodulated Plasticity**: Neurotransmitter-dependent plasticity

### Performance Enhancements
- **Vectorization**: SIMD optimization for multiple synapses
- **GPU Acceleration**: CUDA/OpenCL implementations
- **Parallel Processing**: Multi-threaded plasticity updates
- **Memory Optimization**: More efficient data structures

### Advanced Features
- **Compartmental Models**: Dendritic plasticity mechanisms
- **Multi-Scale Integration**: Molecular to network level
- **Stochastic Plasticity**: Probabilistic plasticity rules
- **Developmental Plasticity**: Age-dependent plasticity changes

### Integration Improvements
- **Real-Time Monitoring**: Live plasticity visualization
- **Parameter Optimization**: Automatic parameter tuning
- **Rule Composition**: Combining multiple plasticity rules
- **Network-Level Coordination**: Global plasticity coordination

## Known Limitations

### Current Constraints
- **Simplified Models**: Basic implementations of complex mechanisms
- **Limited Stochasticity**: Minimal random elements
- **Global State**: Single global instance per rule type
- **Fixed Parameters**: Limited dynamic parameter adjustment

### Biological Accuracy
- **Simplified Dynamics**: Real plasticity is more complex
- **Missing Mechanisms**: Many biological details omitted
- **Time Scale Issues**: May not capture all relevant time scales
- **Spatial Aspects**: Limited spatial plasticity modeling

### Performance Limitations
- **Single-Threaded**: No built-in parallelization
- **Memory Usage**: Could be optimized for large networks
- **Computational Cost**: Some rules computationally expensive
- **Scalability**: May not scale to very large networks

### Integration Issues
- **Tight Coupling**: Strong dependencies on specific headers
- **Global State**: Potential issues with multiple network instances
- **Error Handling**: Limited error recovery mechanisms
- **Documentation**: Could benefit from more detailed documentation

---

**Note**: This documentation covers the complete implementation of `PlasticityRules.cpp` (340 lines), which provides a comprehensive collection of synaptic plasticity mechanisms including STDP, BCM, Hebbian, Anti-Hebbian, Reinforcement, Homeostatic, and Metaplasticity rules, with global state management and utility functions for neural network integration.