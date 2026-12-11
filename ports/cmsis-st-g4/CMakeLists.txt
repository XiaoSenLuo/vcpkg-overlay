# cmsis-device-g4 has no upstream build system; this file installs the CMSIS
# device headers and the system/startup template sources, and optionally
# builds them into a single static library (WITH_SYSTEM / WITH_STARTUP from
# the with-system / with-startup features). The export uses the standard
# CMake package config machinery: install(EXPORT) generates the targets file
# with one import location per configuration, which vcpkg's Release and Debug
# build passes populate separately and vcpkg_cmake_config_fixup merges into a
# single multi-config package under share/<port>/.

cmake_minimum_required(VERSION 3.20)
project(cmsis-st-g4 VERSION 1.2.6 LANGUAGES C ASM)

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

find_package(cmsis-6 CONFIG REQUIRED)

set(_st_g4_series
    STM32G411xB
    STM32G411xC
    STM32G414xx
    STM32G431xx
    STM32G441xx
    STM32G471xx
    STM32G473xx
    STM32G483xx
    STM32G474xx
    STM32G484xx
    STM32G491xx
    STM32G4A1xx
    STM32GBK1CB
)

set(_st_startup_device "")
set(_st_define_device "")
foreach(device IN LISTS _st_g4_series)
    if(DEFINED ${device} AND ${device})
        # startup file must be only one, because there is only one enter point in ld file
        string(TOLOWER "${device}" _st_startup_device)
        list(APPEND _st_define_device "${device}")
    endif()
endforeach()

# the compiled library needs a series to pick the startup/system sources;
# the plain header-only install may legitimately ship without one
if((WITH_SYSTEM OR WITH_STARTUP) AND NOT _st_startup_device)
    message(
        FATAL_ERROR
        "with-system / with-startup need at least one STM32G4 series feature selected (e.g. stm32g474xx)"
    )
endif()

set(_st_cmsis_cpu_flags
    -mcpu=cortex-m4
    -mfpu=fpv4-sp-d16
    -mfloat-abi=hard
    -mthumb
    -mthumb-interwork
)

set(_st_cmsis_lib_srcs "")
if(WITH_SYSTEM)
    list(APPEND _st_cmsis_lib_srcs Source/Templates/system_stm32g4xx.c)
endif()
if(WITH_STARTUP)
    list(APPEND _st_cmsis_lib_srcs "Source/Templates/gcc/startup_${_st_startup_device}.s")
endif()

if(WITH_SYSTEM OR WITH_STARTUP)
    add_library(cmsis-st-g4 STATIC ${_st_cmsis_lib_srcs})
    target_include_directories(
        cmsis-st-g4
        PUBLIC $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/Include> $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
    )
    target_compile_definitions(cmsis-st-g4 PUBLIC ${_st_define_device})
    target_link_libraries(cmsis-st-g4 PUBLIC unofficial::cmsis-6::core)
    target_compile_options(cmsis-st-g4 PRIVATE ${_st_cmsis_cpu_flags})
else()
    add_library(cmsis-st-g4 INTERFACE)
    target_include_directories(
        cmsis-st-g4
        INTERFACE
            $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/Include>
            $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
    )
    target_link_libraries(cmsis-st-g4 INTERFACE unofficial::cmsis-6::core)
    target_compile_definitions(cmsis-st-g4 INTERFACE ${_st_define_device})
endif()

set_target_properties(cmsis-st-g4 PROPERTIES EXPORT_NAME "cmsis::g4")

install(DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Include/" DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}")

# the template sources are always shipped for the consumer to add to their
# build (STM32CubeMX projects generate their own); the with-* features add a
# ready-made static library on top
install(
    FILES "${CMAKE_CURRENT_SOURCE_DIR}/Source/Templates/system_stm32g4xx.c"
    DESTINATION "${CMAKE_INSTALL_PREFIX}/src"
)

install(
    DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Source/Templates/gcc/"
    DESTINATION "${CMAKE_INSTALL_PREFIX}/src/gcc"
    FILES_MATCHING
    PATTERN "*.s"
)

set(_st_g4_cmakedir "${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}")

install(
    TARGETS cmsis-st-g4
    EXPORT cmsis-st-g4-targets
    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
)

install(
    EXPORT cmsis-st-g4-targets
    FILE cmsis-st-g4-targets.cmake
    NAMESPACE unofficial::st::
    DESTINATION "${_st_g4_cmakedir}"
)

configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
    INSTALL_DESTINATION "${_st_g4_cmakedir}"
)

write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY SameMajorVersion
)

install(
    FILES
        "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
        "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
    DESTINATION "${_st_g4_cmakedir}"
)
