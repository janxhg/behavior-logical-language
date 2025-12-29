D:\recopilation\behavior-logical-language\
├── 📁 include/                          # SOLO HEADERS PÚBLICOS
│   ├── brainll/                         # Namespace principal
│   │   ├── core/                        # Headers core fundamentales
│   │   │   ├── Neuron.hpp
│   │   │   ├── Connection.hpp
│   │   │   ├── Network.hpp
│   │   │   └── BrainLLConfig.hpp
│   │   ├── parser/                      # Sistema de parsing
│   │   │   ├── Parser.hpp
│   │   │   ├── SyntaxValidator.hpp
│   │   │   └── LanguageProcessor.hpp
│   │   ├── neurons/                     # Tipos de neuronas
│   │   │   ├── NeuronBase.hpp
│   │   │   ├── NeuronFactory.hpp
│   │   │   ├── BasicNeurons.hpp         # LIF, Izhikevich
│   │   │   ├── MLNeurons.hpp            # LSTM, GRU, Transformer
│   │   │   └── AdvancedNeurons.hpp      # CNN, Attention, etc.
│   │   ├── optimization/                # Optimización y rendimiento
│   │   │   ├── SIMDOptimizer.hpp
│   │   │   ├── CudaKernels.hpp
│   │   │   ├── ParallelSimulation.hpp
│   │   │   └── PerformanceAnalyzer.hpp
│   │   ├── learning/                    # Algoritmos de aprendizaje
│   │   │   ├── PlasticityEngine.hpp
│   │   │   ├── LearningProtocols.hpp
│   │   │   ├── MetaLearning.hpp
│   │   │   └── ContinualLearning.hpp
│   │   ├── memory/                      # Sistemas de memoria
│   │   │   ├── MemorySystem.hpp
│   │   │   ├── MemoryPool.hpp
│   │   │   └── ConnectionPool.hpp
│   │   ├── io/                          # Input/Output y persistencia
│   │   │   ├── ModelPersistence.hpp
│   │   │   ├── DataLoader.hpp
│   │   │   └── Serialization.hpp
│   │   ├── utils/                       # Utilidades generales
│   │   │   ├── DebugConfig.hpp
│   │   │   ├── StateMachine.hpp
│   │   │   ├── Visualization.hpp
│   │   │   └── Documentation.hpp
│   │   └── brainll.hpp                  # Header principal (incluye todo)
│   └── third_party/                     # Headers de terceros si es necesario
│
├── 📁 src/                              # IMPLEMENTACIONES
│   ├── core/                            # Funcionalidad fundamental
│   │   ├── Neuron.cpp
│   │   ├── Connection.cpp
│   │   ├── Network.cpp
│   │   ├── BrainLLConfig.cpp
│   │   └── main.cpp
│   ├── parser/                          # Sistema de parsing
│   │   ├── Parser.cpp
│   │   ├── SyntaxValidator.cpp
│   │   ├── LanguageProcessor.cpp
│   │   └── CMakeLists.txt
│   ├── neurons/                         # Implementaciones de neuronas
│   │   ├── basic/                       # Neuronas básicas
│   │   │   ├── LIFNeuron.cpp
│   │   │   ├── AdaptiveLIFNeuron.cpp
│   │   │   └── IzhikevichNeuron.cpp
│   │   ├── ml/                          # Neuronas ML/DL
│   │   │   ├── LSTMNeuron.cpp
│   │   │   ├── GRUNeuron.cpp
│   │   │   └── TransformerNeuron.cpp
│   │   ├── advanced/                    # Neuronas avanzadas
│   │   │   ├── CNNNeuron.cpp
│   │   │   ├── AttentionNeuron.cpp
│   │   │   └── QuantumNeuron.cpp
│   │   ├── NeuronBase.cpp
│   │   ├── NeuronFactory.cpp
│   │   └── CMakeLists.txt
│   ├── optimization/                    # Optimización y rendimiento
│   │   ├── simd/
│   │   │   ├── SIMDOptimizer.cpp
│   │   │   ├── SIMDKernels.cpp
│   │   │   └── SIMDBenchmark.cpp
│   │   ├── cuda/
│   │   │   ├── CudaKernels.cu
│   │   │   ├── CudaMemory.cu
│   │   │   └── CudaBenchmark.cu
│   │   ├── parallel/
│   │   │   ├── ParallelSimulation.cpp
│   │   │   ├── ThreadPool.cpp
│   │   │   └── DistributedComputing.cpp
│   │   ├── PerformanceAnalyzer.cpp
│   │   └── CMakeLists.txt
│   ├── learning/                        # Algoritmos de aprendizaje
│   │   ├── plasticity/
│   │   │   ├── PlasticityEngine.cpp
│   │   │   ├── HebbianLearning.cpp
│   │   │   ├── STDPLearning.cpp
│   │   │   └── BCMLearning.cpp
│   │   ├── protocols/
│   │   │   ├── LearningProtocols.cpp
│   │   │   ├── SupervisedLearning.cpp
│   │   │   ├── UnsupervisedLearning.cpp
│   │   │   └── ReinforcementLearning.cpp
│   │   ├── meta/
│   │   │   ├── MetaLearning.cpp
│   │   │   ├── MAML.cpp
│   │   │   └── PrototypicalNetworks.cpp
│   │   ├── continual/
│   │   │   ├── ContinualLearning.cpp
│   │   │   ├── EWC.cpp
│   │   │   └── ProgressiveNetworks.cpp
│   │   └── CMakeLists.txt
│   ├── memory/                          # Sistemas de memoria
│   │   ├── MemorySystem.cpp
│   │   ├── MemoryPool.cpp
│   │   ├── ConnectionPool.cpp
│   │   ├── CacheManager.cpp
│   │   └── CMakeLists.txt
│   ├── io/                              # Input/Output y persistencia
│   │   ├── ModelPersistence.cpp
│   │   ├── DataLoader.cpp
│   │   ├── Serialization.cpp
│   │   ├── FileFormats.cpp
│   │   └── CMakeLists.txt
│   ├── utils/                           # Utilidades generales
│   │   ├── DebugConfig.cpp
│   │   ├── StateMachine.cpp
│   │   ├── Visualization.cpp
│   │   ├── Documentation.cpp
│   │   ├── Logging.cpp
│   │   └── CMakeLists.txt
│   └── bindings/                        # Bindings para otros lenguajes
│       ├── python/
│       │   ├── bindings.cpp
│       │   └── CMakeLists.txt
│       └── CMakeLists.txt
│
├── 📁 tests/                            # TESTS ORGANIZADOS
│   ├── unit/                            # Tests unitarios
│   │   ├── core/
│   │   ├── neurons/
│   │   ├── optimization/
│   │   ├── learning/
│   │   └── utils/
│   ├── integration/                     # Tests de integración
│   │   ├── parser_tests/
│   │   ├── network_tests/
│   │   └── performance_tests/
│   ├── benchmarks/                      # Benchmarks de rendimiento
│   │   ├── simd_benchmarks/
│   │   ├── cuda_benchmarks/
│   │   └── memory_benchmarks/
│   ├── data/                            # Datos de prueba
│   │   ├── networks/
│   │   ├── models/
│   │   └── datasets/
│   └── CMakeLists.txt
│
├── 📁 tools/                            # HERRAMIENTAS Y UTILIDADES
│   ├── validator/                       # Validador de sintaxis
│   │   ├── brainll_validator.cpp
│   │   ├── validator_config.ini
│   │   └── CMakeLists.txt
│   ├── docgen/                          # Generador de documentación
│   │   ├── brainll_docgen.cpp
│   │   └── CMakeLists.txt
│   ├── profiler/                        # Herramientas de profiling
│   │   ├── performance_profiler.cpp
│   │   └── memory_profiler.cpp
│   ├── converter/                       # Convertidores de formato
│   │   ├── format_converter.cpp
│   │   └── legacy_converter.cpp
│   └── CMakeLists.txt
│
├── 📁 examples/                         # EJEMPLOS ORGANIZADOS
│   ├── basic/                           # Ejemplos básicos
│   │   ├── simple_network.bll
│   │   ├── lif_neurons.bll
│   │   └── README.md
│   ├── advanced/                        # Ejemplos avanzados
│   │   ├── transformer_network.bll
│   │   ├── cnn_network.bll
│   │   ├── attention_mechanism.bll
│   │   └── README.md
│   ├── tutorials/                       # Tutoriales paso a paso
│   │   ├── 01_getting_started/
│   │   ├── 02_basic_networks/
│   │   ├── 03_advanced_features/
│   │   └── 04_optimization/
│   └── benchmarks/                      # Ejemplos de benchmarking
│       ├── performance_test.bll
│       └── memory_test.bll
│
├── 📁 docs/                             # DOCUMENTACIÓN
│   ├── api/                             # Documentación API
│   ├── tutorials/                       # Tutoriales
│   ├── guides/                          # Guías de usuario
│   ├── development/                     # Documentación de desarrollo
│   └── roadmaps/                        # Roadmaps del proyecto
│
├── 📁 scripts/                          # SCRIPTS DE BUILD Y DEPLOY
│   ├── build/
│   │   ├── build_windows.bat
│   │   ├── build_linux.sh
│   │   └── build_macos.sh
│   ├── install/
│   │   ├── install_dependencies.py
│   │   └── setup_environment.py
│   └── deploy/
│       ├── package.py
│       └── release.py
│
├── 📁 cmake/                            # CONFIGURACIÓN CMAKE
│   ├── modules/                         # Módulos CMake personalizados
│   ├── toolchains/                      # Toolchains específicos
│   └── config/                          # Configuraciones predefinidas
│
├── 📁 third_party/                      # DEPENDENCIAS EXTERNAS
│   ├── pybind11/                        # Si se incluye localmente
│   └── other_deps/
│
├── 📁 build/                            # DIRECTORIO DE BUILD (gitignored)
├── 📁 install/                          # DIRECTORIO DE INSTALACIÓN
└── 📁 archive/                          # CÓDIGO LEGACY/OBSOLETO
    ├── old_implementations/
    ├── deprecated_features/
    └── migration_notes.md