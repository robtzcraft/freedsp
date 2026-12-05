
# BASE
# Patch over: 4.5 ( 19-Nov ): https://cmake.org/cmake/help/latest/release/4.5.html#updates
cmake_minimum_required( VERSION 4.5.1 )
set( APP_AUTHOR "Jorge Luis Azuara" )
set( APP_AUTHOR_EMAIL "jorgeluisah47@gmail.com" )
string( TIMESTAMP CURRENT_YEAR "%Y" )
project(
    FreeDSP
    VERSION 0.0.001
    DESCRIPTION "Virtual guitar amplifier/DSP processor built over Qt6 and Pipewire"
    LANGUAGES C CXX
)

set( CMAKE_C_STANDARD 23 )
set( CMAKE_C_STANDARD_REQUIRED ON )
set( CMAKE_C_EXTENSIONS ON )
set( CMAKE_CXX_STANDARD 23 )
set( CMAKE_CXX_STANDARD_REQUIRED ON )
set( CMAKE_EXPORT_COMPILE_COMMANDS ON )
set( CMAKE_INCLUDE_CURRENT_DIR ON )
# set( CMAKE_AUTOMOC ON )

# Dependencies
find_package( Threads REQUIRED )
find_package( Qt6 REQUIRED COMPONENTS Core Gui Qml Quick )
# Pipewire doesn't provide the native lib
find_package( PkgConfig REQUIRED )
pkg_check_modules( PIPEWIRE REQUIRED IMPORTED_TARGET libpipewire-0.3 )

# Compilation
add_executable(
    FreeDSP
    ${CMAKE_SOURCE_DIR}/src/main.cpp
    ${CMAKE_SOURCE_DIR}/src/bootstrap/Bootstrap.cpp
    ${CMAKE_SOURCE_DIR}/src/qt/QtEngine.cpp
    ${CMAKE_SOURCE_DIR}/src/lib/audio.c
    ${CMAKE_SOURCE_DIR}/src/lib/pipewire/core.c
    ${CMAKE_SOURCE_DIR}/src/lib/pipewire/devices.c
)
target_compile_definitions( FreeDSP PRIVATE _GNU_SOURCE )
target_link_libraries(
    FreeDSP PRIVATE
    Threads::Threads
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    PkgConfig::PIPEWIRE
)
set_target_properties(
    FreeDSP
    PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin
)
