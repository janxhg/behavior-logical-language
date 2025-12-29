# AdvancedLanguageProcessor.cpp - Documentación Técnica

## Información General

**Archivo:** `AdvancedLanguageProcessor.cpp`  
**Propósito:** Implementación básica de un procesador de lenguaje natural con funcionalidades fundamentales de análisis de texto  
**Licencia:** AGPL v3 - Copyright (c) 2025 Joaquín Sturtz - NetechAI  
**Namespace:** `brainll`  
**Tipo:** Implementación C++ (Nivel Básico/Intermedio)  
**Estado:** Funcional con implementaciones simplificadas

## Dependencias

### Headers Internos
- `../../include/AdvancedLanguageProcessor.hpp`
- `../../include/DebugConfig.hpp`

### Headers del Sistema
- `<algorithm>`, `<regex>`, `<sstream>`, `<cctype>`, `<unordered_set>`

## Clase Principal: AdvancedLanguageProcessor

### Constructor
**Propósito:** Inicializa todos los componentes del procesador de lenguaje
**Funcionalidad:**
- Inicializa modelos de lenguaje básicos
- Configura reglas gramaticales
- Establece redes semánticas

### Métodos de Inicialización

#### initializeLanguageModels()
**Propósito:** Configura los componentes básicos del modelo de lenguaje
**Componentes inicializados:**
- **Stop Words:** Lista de 40+ palabras comunes en inglés (artículos, preposiciones, auxiliares)
- **Patrones POS:** Expresiones regulares para identificar sustantivos, verbos, adjetivos y adverbios
- **Categorías Semánticas:** 6 categorías principales (EMOTION, ACTION, OBJECT, PERSON, TIME, PLACE) con palabras asociadas

#### initializeGrammarRules()
**Propósito:** Establece reglas gramaticales básicas para análisis sintáctico
**Reglas definidas:**
- **SENTENCE:** Estructura de oraciones (NOUN_PHRASE + VERB_PHRASE, QUESTION, COMMAND)
- **NOUN_PHRASE:** Frases nominales con determinantes y adjetivos
- **VERB_PHRASE:** Frases verbales con complementos
- **QUESTION:** Patrones de preguntas con palabras interrogativas
- **COMMAND:** Estructuras imperativas

#### initializeSemanticNetworks()
**Propósito:** Configura relaciones semánticas entre conceptos
**Relaciones implementadas:**
- **is_a:** Relaciones de jerarquía (dog → animal, car → vehicle)
- **part_of:** Relaciones de composición (wheel → car, page → book)
- **used_for:** Relaciones funcionales (car → transportation, book → reading)
- **located_in:** Relaciones espaciales (car → garage, tree → forest)

### Método Principal de Análisis

#### analyzeText(const std::string& text)
**Propósito:** Realiza análisis completo de texto
**Proceso de análisis:**
1. **Tokenización:** Extracción de palabras individuales
2. **Preprocesamiento:** Eliminación de stop words y stemming
3. **Etiquetado POS:** Identificación de partes del discurso
4. **Reconocimiento de entidades:** Detección de entidades nombradas
5. **Categorización semántica:** Clasificación por categorías semánticas
6. **Análisis sintáctico:** Construcción de árbol sintáctico
7. **Análisis de sentimientos:** Evaluación de polaridad emocional
8. **Reconocimiento de intención:** Clasificación del propósito del texto
9. **Vectorización semántica:** Generación de representaciones vectoriales

**Retorna:** Estructura `LanguageAnalysis` con todos los resultados

### Métodos de Procesamiento de Texto

#### tokenize(const std::string& text)
**Propósito:** Divide el texto en tokens individuales
**Proceso:**
- Utiliza expresiones regulares para extraer palabras
- Convierte a minúsculas para normalización
- Retorna vector de strings con los tokens

#### preprocess(const std::vector<std::string>& tokens)
**Propósito:** Limpia y normaliza los tokens
**Operaciones:**
- Elimina stop words usando conjunto predefinido
- Aplica stemming para reducir palabras a su raíz
- Retorna tokens procesados

#### applyStemming(const std::string& word)
**Propósito:** Reduce palabras a su forma base
**Reglas implementadas:**
- Eliminación de sufijo "-ing"
- Eliminación de sufijo "-ed"
- Eliminación de sufijo "-s" para plurales
- Solo aplica a palabras de más de 4 caracteres

### Métodos de Análisis Lingüístico

#### performPOSTagging(const std::vector<std::string>& tokens)
**Propósito:** Asigna etiquetas de parte del discurso
**Proceso:**
- Utiliza patrones regex para identificar categorías
- Asigna confianza basada en coincidencia de patrones
- Maneja casos especiales (nombres propios, palabras desconocidas)
**Retorna:** Vector de estructuras `POSTag` con palabra, etiqueta y confianza

#### extractNamedEntities(const std::vector<std::string>& tokens)
**Propósito:** Identifica entidades nombradas en el texto
**Estrategia:**
- Detecta palabras que comienzan con mayúscula
- Agrupa entidades multi-palabra consecutivas
- Asigna tipo por defecto "PERSON" con confianza variable
**Retorna:** Vector de estructuras `NamedEntity`

#### categorizeSemantics(const std::vector<std::string>& tokens)
**Propósito:** Clasifica tokens por categorías semánticas
**Proceso:**
- Compara tokens con diccionarios de categorías predefinidas
- Agrupa palabras por categoría semántica
**Retorna:** Mapa de categorías a listas de palabras encontradas

### Métodos de Análisis Sintáctico

#### parseSyntax(tokens, pos_tags)
**Propósito:** Construye árbol sintáctico básico del texto
**Implementación actual:**
- Crea nodo raíz "SENTENCE"
- Solo implementa parsing básico de frases nominales
- **Limitación:** No implementa análisis descendente recursivo completo
**Retorna:** Estructura `SyntaxTree` con jerarquía sintáctica básica

#### parseNounPhrase(parent, tokens, pos_tags, start_pos)
**Propósito:** Identifica y parsea frases nominales básicas
**Proceso:**
- Busca secuencias simples de sustantivos, adjetivos y determinantes
- Establece límites básicos de la frase nominal
- Agrega nodo al árbol sintáctico padre
**Limitación:** No maneja estructuras sintácticas complejas

### Métodos de Análisis Semántico

#### analyzeSentiment(const std::vector<std::string>& tokens)
**Propósito:** Evalúa el sentimiento básico del texto
**Componentes:**
- **Lexicón de sentimientos:** Exactamente 16 palabras predefinidas con valores de polaridad (-0.9 a 0.95)
- **Palabras incluidas:** good, great, excellent, amazing, bad, terrible, awful, horrible, happy, sad, angry, excited, love, hate, like, dislike
- **Cálculo de polaridad:** Promedio simple de valores de palabras con sentimiento
- **Confianza:** Basada en proporción de palabras con sentimiento encontradas
- **Limitación:** No maneja contexto, negaciones o modificadores
**Retorna:** Estructura `SentimentScore` con polaridad, subjetividad y confianza básicas

#### recognizeIntent(const LanguageAnalysis& analysis)
**Propósito:** Clasifica la intención básica del texto usando patrones simples
**Categorías de intención:**
- **QUESTION:** Detecta palabras interrogativas básicas (what, how, why, when, where, who) solo al inicio
- **COMMAND:** Identifica verbos imperativos predefinidos (create, build, make, do, run, execute, start, stop)
- **INFORMATION_SEEKING:** Reconoce palabras de solicitud de información (tell, explain, describe, information, about)
- **STATEMENT:** Categoría por defecto para todo lo demás
**Limitaciones:**
- Solo patrones de palabras clave simples
- No análisis contextual profundo
- Confianza basada en coincidencias directas
**Retorna:** Estructura `IntentClassification` con intención y confianza básicas

### Métodos de Vectorización

#### generateSemanticVectors(const std::vector<std::string>& tokens)
**Propósito:** Crea representación vectorial básica del texto
**Implementación actual:**
- Vector de 300 dimensiones fijas
- Utiliza hash simple de tokens para distribución
- Cada token se distribuye en 5 posiciones del vector usando hash + offset
- Normalización L2 del vector resultante
- **Limitación:** No usa embeddings pre-entrenados ni representaciones semánticas sofisticadas
**Retorna:** Vector de doubles normalizado (bag-of-words hasheado)

#### calculateSemanticSimilarity(vec1, vec2)
**Propósito:** Calcula similitud coseno básica entre vectores
**Proceso:**
- Producto punto entre vectores
- Normalización por magnitudes
- **Limitación:** Solo similitud geométrica, no semántica real
**Retorna:** Valor entre -1 y 1 (similitud coseno)

### Métodos de Generación de Respuestas

#### generateResponse(const LanguageAnalysis& analysis)
**Propósito:** Genera respuestas genéricas predefinidas basadas en la intención
**Estrategia actual:**
- Selecciona respuestas según la intención detectada
- Proporciona 2 opciones de respuesta genéricas por intención
- **Respuestas por intención:**
  - QUESTION: "I understand you're asking about something." / "Let me think about that question."
  - COMMAND: "I'll try to execute that command." / "Processing your request."
  - INFORMATION_SEEKING: "Here's what I know about that topic." / "Let me provide some information."
  - STATEMENT: "I understand what you're saying." / "That's an interesting statement."
- **Limitación:** No usa contenido específico del texto para personalizar respuestas
**Retorna:** Vector de strings con respuestas genéricas

### Métodos de Aprendizaje

#### updateLanguageModel(text, label)
**Propósito:** Actualización básica del modelo con contadores de frecuencia
**Aprendizaje implementado:**
- **Frecuencias de palabras:** Contador simple de apariciones de tokens
- **Frecuencias de bigramas:** Contador de pares de palabras consecutivas
- **Limitaciones:**
  - No actualiza modelos semánticos
  - No mejora clasificadores
  - No adapta patrones POS
  - El parámetro 'label' no se utiliza en la implementación actual
- **Nota:** Permite acumulación de estadísticas básicas pero no aprendizaje real del modelo

## Estructuras de Datos Internas

### Diccionarios y Lexicones
- **stop_words_:** Conjunto de palabras vacías
- **pos_patterns_:** Patrones regex para etiquetado POS
- **semantic_categories_:** Categorías semánticas con palabras asociadas
- **grammar_rules_:** Reglas gramaticales para parsing
- **semantic_relations_:** Relaciones semánticas entre conceptos

### Modelos Estadísticos
- **word_frequencies_:** Frecuencias de palabras para aprendizaje
- **bigram_frequencies_:** Frecuencias de bigramas para modelado de lenguaje

## Características Técnicas

### Procesamiento de Texto
- **Tokenización robusta:** Manejo de texto en múltiples formatos
- **Normalización:** Conversión a minúsculas y limpieza
- **Stemming:** Reducción morfológica básica

### Análisis Lingüístico
- **POS Tagging:** Identificación de partes del discurso
- **NER:** Reconocimiento de entidades nombradas
- **Parsing sintáctico:** Construcción de árboles sintácticos

### Análisis Semántico
- **Categorización semántica:** Clasificación por dominios
- **Análisis de sentimientos:** Evaluación de polaridad emocional
- **Reconocimiento de intención:** Clasificación del propósito

### Representación Vectorial
- **Vectorización semántica:** Representación numérica del significado
- **Similitud semántica:** Medidas de proximidad conceptual

## Patrones de Diseño

### Strategy Pattern
- Múltiples estrategias para análisis de diferentes aspectos del lenguaje

### Template Method
- Proceso de análisis estructurado con pasos bien definidos

### Factory Pattern
- Creación de diferentes tipos de análisis según el contexto

## Consideraciones de Rendimiento

### Optimizaciones
- Uso de expresiones regulares compiladas
- Estructuras de datos eficientes (unordered_set, map)
- Procesamiento incremental de tokens

### Escalabilidad
- Diseño modular para fácil extensión
- Aprendizaje online para adaptación continua
- Vectorización eficiente para similitud semántica

## Integración del Sistema

### Interfaces Externas
- Integración con sistema de configuración de debug
- Compatibilidad con estructuras de datos del framework BrainLL

### Extensibilidad
- Fácil adición de nuevas categorías semánticas
- Extensión de reglas gramaticales
- Incorporación de nuevos algoritmos de análisis

## Estado de Implementación

### Componentes Completados (Nivel Básico)
- ✅ Tokenización y preprocesamiento básicos funcionales
- ✅ Análisis POS con patrones regex simples
- ✅ Reconocimiento básico de entidades nombradas (solo mayúsculas)
- ✅ Análisis de sentimientos con lexicón pequeño (16 palabras)
- ✅ Vectorización simple con hash distribuido
- ✅ Reconocimiento de intención con patrones de palabras clave
- ✅ Generación de respuestas genéricas predefinidas
- ✅ Contadores de frecuencia para palabras y bigramas

### Componentes Parcialmente Implementados
- ⚠️ Parsing sintáctico (solo frases nominales básicas)
- ⚠️ Categorización semántica (solo categorías predefinidas)
- ⚠️ Stemming (reglas muy simples)

### Áreas que Requieren Mejora Significativa
- ❌ Análisis sintáctico completo con múltiples tipos de frases
- ❌ NER robusto con múltiples tipos de entidades
- ❌ Análisis contextual de sentimientos
- ❌ Vectorización semántica avanzada (embeddings)
- ❌ Aprendizaje online real de modelos
- ❌ Generación de respuestas contextuales
- ❌ Soporte multiidioma
- ❌ Manejo de negaciones y modificadores
- ❌ Inferencia de relaciones semánticas

### Evaluación General
**Nivel de Implementación:** Básico/Funcional (30-40% de las capacidades descritas originalmente)
**Fortalezas:** Arquitectura sólida, código bien estructurado, funcionalidades básicas operativas
**Debilidades:** Algoritmos simplificados, falta de modelos estadísticos avanzados, limitaciones en análisis contextual

## Casos de Uso

### Análisis de Texto General
- Procesamiento de documentos
- Análisis de conversaciones
- Extracción de información

### Sistemas Conversacionales
- Chatbots y asistentes virtuales
- Análisis de intención del usuario
- Generación de respuestas contextuales

### Análisis de Sentimientos
- Monitoreo de redes sociales
- Análisis de feedback de usuarios
- Evaluación de opiniones