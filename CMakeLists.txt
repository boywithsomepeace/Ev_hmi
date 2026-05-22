cmake_minimum_required(VERSION 3.16)

project(EV_HMI VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.5)

# =========================================
# EXECUTABLE
# =========================================
qt_add_executable(appEV_HMI
    main.cpp
)

# =========================================
# QML MODULE CONFIGURATION
# =========================================
qt_add_qml_module(appEV_HMI
    URI EV_HMI
    VERSION 1.0
    RESOURCE_PREFIX "/qt/qml"

    QML_FILES
        qml/main.qml
        qml/Dashboard.qml

    RESOURCES
        qml/components/Speedometer.qml
        qml/components/GearSelector.qml
        qml/components/BatteryBar.qml
        qml/components/TelemetryCard.qml
        qml/components/TopStatusBar.qml
        qml/components/WarningBanner.qml

        qml/graphics/HMIBorder.qml
        qml/graphics/SpeedLines.qml
        qml/graphics/GearShape.qml

        qml/Theme/QMUIDesign.qml
        qml/Theme/qmldir
)

# =========================================
# LINK LIBRARIES
# =========================================
target_link_libraries(appEV_HMI
    PRIVATE
        Qt6::Quick
        Qt6::QuickControls2
)

# =========================================
# PLATFORM SETTINGS
# =========================================
set_target_properties(appEV_HMI PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

# =========================================
# INSTALLATION DEFINITION
# =========================================
include(GNUInstallDirs)

install(TARGETS appEV_HMI
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)