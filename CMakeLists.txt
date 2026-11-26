cmake_minimum_required(VERSION 3.21)

project(QtAuthFlow VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 6.8 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(QtAuthFlow
    src/main.cpp
)

set_source_files_properties(qml/Theme.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(QtAuthFlow
    URI AuthFlow
    VERSION 1.0
    QML_FILES
        qml/Theme.qml
        qml/Main.qml
        qml/LoginPage.qml
        qml/HomePage.qml
    SOURCES
        src/authcontroller.h
        src/authcontroller.cpp
)

target_include_directories(QtAuthFlow PRIVATE src)

target_link_libraries(QtAuthFlow
    PRIVATE
        Qt6::Quick
        Qt6::QuickControls2
)

set_target_properties(QtAuthFlow PROPERTIES OUTPUT_NAME qtauthflow)