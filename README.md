# BrainLL - Behavior Logical Language

**Last updated: 17/7/2025**
**Copyright (c) 2025 Joaquín Sturtz - NetechAI. All rights reserved.**

BrainLL is an advanced programming language designed to simulate neural networks and artificial intelligence systems with biological realism. It combines the power of artificial neural networks with biologically inspired models to create more sophisticated and adaptive AI systems.

## 🚀 Main Features

### 🧠 **Advanced Neural Modeling**
- **Multiple neuron types**: Pyramidal, interneurons, dopaminergic
- **Plasticity rules**: STDP, BCM, Hebbian, Backpropagation
- **Neurotransmitter system**: Dopamine, serotonin, GABA, glutamate
- **Specialized architectures**: Prefrontal cortex, limbic system, language areas

### 🔧 **Development Tools**
- **Robust parser** with syntax validation
- **VS Code extension** with highlighting and autocompletion
- **Configuration validator** in real time
- **Automatic documentation** generator
- **Neural debugger** for network analysis

### 📊 **Analysis and Visualization**
- **Weight monitoring** and diversity
- **Performance metrics** in real time
- **3D visualization** of architectures
- **Connectivity analysis** and plasticity

## 🛠️ Installation

### Prerequisites
- **C++17** or higher
- **CMake 3.15+**
- **Python 3.8+** (for tools)
- **Visual Studio 2019+** (Windows) or **GCC 9+** (Linux)

### Quick Setup (Recommended)
```bash
git clone https://github.com/NetechAI/behavior-logical-language.git
cd behavior-logical-language

# Windows
setup_debug_system.bat

# Linux/macOS
chmod +x setup_debug_system.sh
./setup_debug_system.sh
```

### Manual Compilation
```bash
# Using CMake directly
mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
cmake --build . --config Release

# Using Makefile (if available)
make cmake-build
```

### Tool Installation
```bash
# Install validator and tools
make install-tools

# Or manually
cd tools
mkdir build && cd build
cmake ..
cmake --build . --config Release
cmake --install .
```

## 📖 Quick Start

### Basic Example
```brainll
# Simple neural network with debug configuration
debug {
    enabled = true
    level = 4              # 0=SILENT, 1=ERROR, 2=WARNING, 3=INFO, 4=VERBOSE, 5=DEBUG
    verbose = false
    quiet = false
}

network simple_example {
    # Global configuration
    global_config {
        simulation_time = 1000.0
        time_step = 0.1
        learning_rate = 0.01
    }
    
    # Define neuron types
    neuron_type cortical_pyramidal {
        model = "integrate_and_fire"
        threshold = -55.0
        reset_potential = -70.0
        membrane_capacitance = 100.0
    }
    
    # Create populations
    population input_layer {
        size = 100
        neuron_type = cortical_pyramidal
        position = [0, 0, 0]
    }
    
    population output_layer {
        size = 50
        neuron_type = cortical_pyramidal
        position = [0, 0, 1]
    }
    
    # Define connections
    connection input_to_output {
        source = input_layer
        target = output_layer
        weight_mean = 0.5
        weight_std = 0.1
        plasticity_rule = "STDP"
    }
}
```

### Run Simulation
```bash
# Validate file
brainll_validator examples/debug_example.bll

# Execute with different debug levels
./brainll --help                                    # Show help
./brainll --quiet examples/debug_example.bll        # Silent mode
./brainll --debug examples/debug_example.bll        # Full debug
./brainll --verbose examples/debug_example.bll      # Verbose mode
./brainll --debug-level=3 examples/debug_example.bll # Custom level

# Using Makefile
make test-debug                                      # Test debug system
make run-examples                                    # Run all examples
```

## 🐛 Debug System

BrainLL includes an integrated debug control system for optimal performance and user experience.

### Debug Levels
- **0 - SILENT**: No output
- **1 - ERROR**: Only critical errors
- **2 - WARNING**: Errors and warnings (default)
- **3 - INFO**: General information
- **4 - VERBOSE**: Detailed information
- **5 - DEBUG**: All debug messages

### Command Line Control
```bash
# Enable full debug mode
./brainll --debug network.bll

# Set specific debug level
./brainll --debug-level=3 network.bll

# Verbose mode (level 4)
./brainll --verbose network.bll

# Silent mode (level 0)
./brainll --quiet network.bll
```

### Configuration in .bll Files
```brainll
debug {
    enabled = true          # Enable/disable debug
    level = 4              # Debug level (0-5)
    verbose = false        # Verbose mode
    quiet = false          # Silent mode
    show_timestamps = true # Show timestamps (future)
    log_file = "debug.log" # Log to file (future)
}
```

### Makefile Commands
```bash
make help                # Show all available commands
make test-debug         # Test debug system
make debug-silent       # Test silent mode
make debug-verbose      # Test verbose mode
make debug-full         # Test full debug mode
make benchmark          # Performance benchmark
```

## 📚 Documentation

- **[Complete Syntax](docs/BrainLL_Sintaxis_Completa.md)** - Complete language reference
- **[Debug System Guide](docs/Debug_System_Guide.md)** - Debug control system documentation
- **[Modular Architecture](docs/MODULAR_ARCHITECTURE.md)** - System design
- **[Example Guide](examples/README.md)** - Practical examples
- **[Tools](tools/README_tools.md)** - Tool documentation

## 🎯 Included Examples

| Example | Description | File |
|---------|-------------|------|
| **Advanced Network** | Complete neural network | `examples/correct_advanced_network_simplified.bll` |
| **Debug Example** | Debug system demonstration | `examples/debug_example.bll` |

## 🔬 Advanced Features

### Synaptic Plasticity
```brainll
plasticity_rule stdp_rule {
    type = "STDP"
    tau_pre = 20.0
    tau_post = 20.0
    A_plus = 0.01
    A_minus = 0.012
    w_max = 1.0
    w_min = 0.0
}
```

### Neurotransmitter System
```brainll
neurotransmitter_system {
    dopamine {
        baseline_level = 0.1
        decay_rate = 0.95
        release_threshold = 0.8
    }
    
    serotonin {
        baseline_level = 0.15
        decay_rate = 0.98
        modulation_strength = 0.3
    }
}
```

### Learning Protocols
```brainll
learning_protocol reinforcement {
    type = "reinforcement_learning"
    optimizer = "Adam"
    learning_rate = 0.001
    discount_factor = 0.99
    exploration_rate = 0.1
}
```

## 🛠️ Development Tools

### VS Code Extension
- Syntax highlighting
- Intelligent autocompletion
- Real-time validation
- Code snippets

### Syntax Validator
```bash
brainll_validator --check examples/my_network.bll
brainll_validator --format examples/my_network.bll
```

### Neural Debugger
- Architecture visualization
- Connectivity analysis
- Activity monitoring
- Interactive debugging

## 📊 Analysis and Monitoring

### Weight Analysis
```python
# Included tool for analysis
python test_weight_diversity.py
```

### Performance Metrics
- Weight diversity
- Neural activity
- Learning convergence
- Memory usage

## 🤝 Contributing

Contributions are welcome! Please:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Contribution Areas
- 🐛 **Bug fixes** and stability improvements
- 📚 **Documentation** and examples
- 🚀 **New features** and optimizations
- 🧪 **Tests** and validation
- 🎨 **Development tools**

## 📋 Roadmap

### V0.9.x (Current)
- [x] Complete BrainLL parser
- [x] Advanced plasticity system
- [x] Development tools
- [x] Weight diversity analysis
- [ ] Complete user documentation
- [ ] Automated tests
- [ ] CI/CD pipeline

### V1.0.0 (Next)
- [ ] Stable API
- [ ] Complete documentation
- [ ] Complete test suite
- [ ] Performance optimizations
- [ ] Cross-platform support

### Future
- [ ] GPU support (CUDA)
- [ ] Distributed simulation
- [ ] Graphical interface
- [ ] ML framework integration

## 📄 License

This project is under the AGPL v3 License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by modern computational neuroscience
- Based on synaptic plasticity principles
- Designed for research and education

## 📞 Contact

- **Issues**: [GitHub Issues](https://github.com/yourusername/behavior-logical-language/issues)
- **Discussions**: [GitHub Discussions](https://github.com/yourusername/behavior-logical-language/discussions)
- **Email**: your.email@example.com

---

**BrainLL** - *Where biology meets programming* 🧠💻