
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
    LANGUAGES CXX
)

set( CMAKE_C_STANDARD 23 )
set( CMAKE_C_STANDARD_REQUIRED ON )
set( CMAKE_CXX_STANDARD 23 )
set( CMAKE_CXX_STANDARD_REQUIRED ON )
set( CMAKE_EXPORT_COMPILE_COMMANDS ON )
set( CMAKE_INCLUDE_CURRENT_DIR ON )
# set( CMAKE_AUTOMOC ON )

# Dependencies
# To check libpipewire-0.3 ( arch-linux )
# find_package( PkgConfig REQUIRED )
find_package( Qt6 REQUIRED COMPONENTS Core Gui Qml Quick )
# pkg_check_modules( PIPEWIRE REQUIRED IMPORTED_TARGET libpipewire-0.3 )

# Compilation
add_executable(
    FreeDSP
    ${CMAKE_SOURCE_DIR}/src/main.cpp
    ${CMAKE_SOURCE_DIR}/src/bootstrap/Bootstrap.cpp
    ${CMAKE_SOURCE_DIR}/src/qt/QtEngine.cpp
)
target_link_libraries(
    FreeDSP PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
)
set_target_properties(
    FreeDSP
    PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin
)
