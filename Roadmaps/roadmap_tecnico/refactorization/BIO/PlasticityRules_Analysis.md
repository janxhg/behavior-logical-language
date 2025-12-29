# Análisis de PlasticityRules.cpp

## Descripción Formal

El archivo `PlasticityRules.cpp` implementa una biblioteca completa de reglas de plasticidad sináptica que modelan diferentes mecanismos de aprendizaje y adaptación neuronal. Este sistema proporciona implementaciones de algoritmos clásicos y modernos de plasticidad, incluyendo STDP, BCM, Hebbiano, Anti-Hebbiano, Aprendizaje por Refuerzo, Plasticidad Homeostática y Metaplasticidad. Cada regla encapsula los principios matemáticos y biológicos específicos de su mecanismo de aprendizaje correspondiente.

### Funcionalidades Principales

1. **STDP (Spike-Timing Dependent Plasticity)**: Implementa plasticidad dependiente del tiempo de disparo, donde el orden temporal entre spikes pre y post-sinápticos determina si la conexión se fortalece o debilita.

2. **BCM (Bienenstock-Cooper-Munro)**: Regla de plasticidad con umbral deslizante que permite tanto potenciación como depresión basada en la actividad post-sináptica relativa a un umbral adaptativo.

3. **Plasticidad Hebbiana**: Implementa el principio clásico "las neuronas que disparan juntas se conectan juntas", fortaleciendo conexiones cuando hay actividad correlacionada.

4. **Plasticidad Anti-Hebbiana**: Versión inversa de la regla Hebbiana que debilita conexiones cuando hay actividad correlacionada, útil para decorrelación y competencia.

5. **Aprendizaje por Refuerzo**: Implementa plasticidad basada en señales de recompensa con trazas de elegibilidad y error de predicción de recompensa.

6. **Plasticidad Homeostática**: Mantiene la actividad neuronal dentro de rangos objetivo mediante escalamiento global de pesos sinápticos.

7. **Metaplasticidad**: Implementa "plasticidad de la plasticidad", donde la capacidad de cambio sináptico se modula basada en la historia de actividad.

8. **Interfaz Global**: Proporciona funciones globales para aplicar cada tipo de plasticidad con inicialización automática de instancias.

## Propuesta de Modularización

La estructura actual define múltiples clases en un solo archivo sin organización jerárquica. Se propone la siguiente modularización:

```
PlasticityRules/
├── base/
│   ├── PlasticityRuleBase.hpp
│   ├── PlasticityRuleBase.cpp
│   ├── PlasticityParameters.hpp
│   └── PlasticityTypes.hpp
├── temporal/
│   ├── STDPRule.hpp
│   ├── STDPRule.cpp
│   ├── TemporalWindow.hpp
│   └── TemporalWindow.cpp
├── activity_dependent/
│   ├── BCMRule.hpp
│   ├── BCMRule.cpp
│   ├── HebbianRule.hpp
│   ├── HebbianRule.cpp
│   ├── AntiHebbianRule.hpp
│   └── AntiHebbianRule.cpp
├── reinforcement/
│   ├── ReinforcementRule.hpp
│   ├── ReinforcementRule.cpp
│   ├── EligibilityTrace.hpp
│   ├── EligibilityTrace.cpp
│   ├── RewardPredictor.hpp
│   └── RewardPredictor.cpp
├── homeostatic/
│   ├── HomeostaticRule.hpp
│   ├── HomeostaticRule.cpp
│   ├── ActivityFilter.hpp
│   ├── ActivityFilter.cpp
│   ├── RateController.hpp
│   └── RateController.cpp
├── metaplasticity/
│   ├── MetaplasticityRule.hpp
│   ├── MetaplasticityRule.cpp
│   ├── ThresholdAdaptation.hpp
│   ├── ThresholdAdaptation.cpp
│   ├── ActivityHistory.hpp
│   └── ActivityHistory.cpp
├── factory/
│   ├── PlasticityRuleFactory.hpp
│   ├── PlasticityRuleFactory.cpp
│   ├── RuleRegistry.hpp
│   └── RuleRegistry.cpp
├── manager/
│   ├── PlasticityRuleManager.hpp
│   ├── PlasticityRuleManager.cpp
│   ├── GlobalRuleInstances.hpp
│   └── GlobalRuleInstances.cpp
├── utils/
│   ├── MathUtils.hpp
│   ├── MathUtils.cpp
│   ├── WeightConstraints.hpp
│   └── WeightConstraints.cpp
└── PlasticityRules.hpp (interfaz principal unificada)
```

### Beneficios de la Modularización

1. **Separación de Responsabilidades**: Cada tipo de plasticidad se gestiona independientemente con sus propios parámetros y lógica.

2. **Extensibilidad**: Facilita la adición de nuevas reglas de plasticidad sin modificar código existente.

3. **Reutilización**: Componentes como filtros de actividad y trazas de elegibilidad pueden ser reutilizados entre diferentes reglas.

4. **Testing Granular**: Cada regla puede ser probada exhaustivamente de forma aislada.

5. **Optimización Específica**: Cada implementación puede ser optimizada según sus características computacionales.

6. **Configurabilidad**: Permite combinaciones flexibles de diferentes tipos de plasticidad.

### Consideraciones de Implementación

1. **Template Specialization**: Usar templates para optimizar cálculos específicos de cada regla.

2. **Strategy Pattern**: Implementar diferentes variantes de cada regla como estrategias intercambiables.

3. **Factory Pattern**: Crear reglas específicas basadas en configuración y contexto.

4. **Observer Pattern**: Notificar cambios en parámetros y estados a componentes dependientes.

5. **Memory Pool**: Optimizar asignación de memoria para instancias de reglas frecuentemente utilizadas.

### Prioridades de Refactorización

1. **Alta Prioridad**: Separar cada tipo de regla en su propio módulo con interfaz común
2. **Media Prioridad**: Extraer componentes reutilizables (filtros, trazas, umbrales)
3. **Baja Prioridad**: Implementar factory patterns y optimizaciones avanzadas

### Consideraciones Adicionales

1. **Compatibilidad Biológica**: Mantener fidelidad a los principios neurobiológicos subyacentes.

2. **Eficiencia Computacional**: Optimizar cálculos para simulaciones en tiempo real.

3. **Validación Matemática**: Asegurar estabilidad numérica y convergencia de algoritmos.

4. **Documentación Científica**: Incluir referencias a literatura científica para cada implementación.