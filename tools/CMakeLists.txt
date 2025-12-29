# CMakeLists.txt for BrainLL tools
cmake_minimum_required(VERSION 3.16)

# Tool project configuration
project(BrainLLTools
    VERSION 0.8.0
    DESCRIPTION "Command-line tools for BrainLL"
    LANGUAGES CXX
)

# Build configuration
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

if(MSVC)
    add_compile_options(/W4)
    add_compile_definitions(_CRT_SECURE_NO_WARNINGS)
else()
    add_compile_options(-Wall -Wextra -pedantic)
endif()

# Include directories
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/../include)
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/../src)

# BrainLL library sources needed for tools
set(BRAINLL_VALIDATOR_SOURCES
    ${CMAKE_SOURCE_DIR}/../src/SyntaxValidator.cpp
)

# Tool: BrainLL Validator
add_executable(brainll_validator
    brainll_validator.cpp
    ${BRAINLL_VALIDATOR_SOURCES}
)

# Link libraries
target_link_libraries(brainll_validator
    Threads::Threads
)

# Executable properties
set_target_properties(brainll_validator PROPERTIES
    OUTPUT_NAME "brainll_validator"
    RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin
)

# Conditional compilation for different platforms
if(WIN32)
    target_compile_definitions(brainll_validator PRIVATE WINDOWS_BUILD)
else()
    target_compile_definitions(brainll_validator PRIVATE UNIX_BUILD)
endif()

# Installation
install(TARGETS brainll_validator
    RUNTIME DESTINATION bin
    COMPONENT tools
)

# Create installation script for Windows
if(WIN32)
    configure_file(
        ${CMAKE_CURRENT_SOURCE_DIR}/install_tools.bat.in
        ${CMAKE_BINARY_DIR}/install_tools.bat
        @ONLY
    )
else()
    configure_file(
        ${CMAKE_CURRENT_SOURCE_DIR}/install_tools.sh.in
        ${CMAKE_BINARY_DIR}/install_tools.sh
        @ONLY
    )
    # Make script executable
    file(CHMOD ${CMAKE_BINARY_DIR}/install_tools.sh
        PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE
                   GROUP_READ GROUP_EXECUTE
                   WORLD_READ WORLD_EXECUTE
    )
endif()

# Tools documentation
if(BUILD_DOCUMENTATION)
    find_package(Doxygen)
    if(DOXYGEN_FOUND)
        configure_file(
            ${CMAKE_CURRENT_SOURCE_DIR}/Doxyfile.in
            ${CMAKE_CURRENT_BINARY_DIR}/Doxyfile
            @ONLY
        )
        add_custom_target(tools_doc
            ${DOXYGEN_EXECUTABLE} ${CMAKE_CURRENT_BINARY_DIR}/Doxyfile
            WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
            COMMENT "Generating tools documentation with Doxygen"
            VERBATIM
        )
    endif()
endif()

# Tests for tools (optional)
if(BUILD_TESTS)
    enable_testing()
    
    # Basic validator test
    add_test(
        NAME validator_help_test
        COMMAND brainll_validator --help
    )
    
    add_test(
        NAME validator_version_test
        COMMAND brainll_validator --version
    )
    
    add_test(
        NAME validator_rules_test
        COMMAND brainll_validator --rules
    )
endif()

# Build information
message(STATUS "Configuring BrainLL tools:")
message(STATUS "  - Compiler: ${CMAKE_CXX_COMPILER}")
message(STATUS "  - Build type: ${CMAKE_BUILD_TYPE}")
message(STATUS "  - Output directory: ${CMAKE_BINARY_DIR}/bin")
message(STATUS "  - Tools to compile: brainll_validator")

# Custom targets
add_custom_target(tools_all
    DEPENDS brainll_validator
    COMMENT "Compiling all BrainLL tools"
)

add_custom_target(tools_clean
    COMMAND ${CMAKE_COMMAND} -E remove_directory ${CMAKE_BINARY_DIR}/bin
    COMMENT "Cleaning compiled tools"
)

# Packaging
if(BUILD_PACKAGE)
    set(CPACK_PACKAGE_NAME "BrainLLTools")
    set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")
    set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Command-line tools for BrainLL")
    set(CPACK_PACKAGE_VENDOR "BrainLL Development Team")
    
    if(WIN32)
        set(CPACK_GENERATOR "ZIP;NSIS")
    else()
        set(CPACK_GENERATOR "TGZ;DEB")
    endif()
    
    include(CPack)
endif()

# Development configuration
if(CMAKE_BUILD_TYPE STREQUAL "Debug")
    # Enable sanitizers in debug mode
    if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU" OR CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
        target_compile_options(brainll_validator PRIVATE
            -fsanitize=address
            -fsanitize=undefined
            -fno-omit-frame-pointer
        )
        target_link_options(brainll_validator PRIVATE
            -fsanitize=address
            -fsanitize=undefined
        )
    endif()
endif()

# Compiler-specific configuration
if(CMAKE_CXX_COMPILER_ID STREQUAL "MSVC")
    target_compile_options(brainll_validator PRIVATE /W4)
elseif(CMAKE_CXX_COMPILER_ID STREQUAL "GNU" OR CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
    target_compile_options(brainll_validator PRIVATE -Wall -Wextra -Wpedantic)
endif()

# Final information
message(STATUS "Tools configuration completed.")
message(STATUS "To compile: make tools_all")
message(STATUS "To install: make install")
if(BUILD_TESTS)
    message(STATUS "To run tests: make test")
endif()