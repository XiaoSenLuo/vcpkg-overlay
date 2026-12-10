# cmsis_device_g0 has no upstream build system; this file installs the CMSIS
# device headers and the system/startup template sources, and optionally
# builds them into a single static library (WITH_SYSTEM / WITH_STARTUP from
# the with-system / with-startup features). The export uses the standard
# CMake package config machinery: install(EXPORT) generates the targets file
# with one import location per configuration, which vcpkg's Release and Debug
# build passes populate separately and vcpkg_cmake_config_fixup merges into
# a single multi-config package under share/<port>/.

cmake_minimum_required(VERSION 3.20)
project(cmsis-st-g0 VERSION 1.4.5 LANGUAGES C ASM)

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

find_package(cmsis-6 CONFIG REQUIRED)

set(_st_g0_series
    STM32G030xx
    STM32G031xx
    STM32G041xx
    STM32G050xx
    STM32G051xx
    STM32G061xx
    STM32G070xx
    STM32G071xx
    STM32G081xx
    STM32G0B0xx
    STM32G0B1xx
    STM32G0C1xx
)

set(_st_startup_device "")
set(_st_define_device "")
set(_st_series_lower "")
foreach(device IN LISTS _st_g0_series)
    if(DEFINED ${device} AND ${device})
        # startup file must be only one, because there is only one enter point in ld file
        string(TOLOWER "${device}" _st_startup_device)
        list(APPEND _st_define_device "${device}")
        list(APPEND _st_series_lower "${_st_startup_device}")
    endif()
endforeach()

# the compiled library needs a series to pick the startup/system sources;
# the plain header-only install may legitimately ship without one
if((WITH_SYSTEM OR WITH_STARTUP) AND NOT _st_startup_device)
    message(
        FATAL_ERROR
        "with-system / with-startup need at least one STM32G0 series feature selected (e.g. stm32g071xx)"
    )
endif()

set(_st_cmsis_cpu_flags "")
if(CMSIS_ST_CPU)
    list(APPEND _st_cmsis_cpu_flags "-mcpu=${CMSIS_ST_CPU}")
endif()
if(CMSIS_ST_FPU)
    list(APPEND _st_cmsis_cpu_flags "-mfpu=${CMSIS_ST_FPU}")
endif()
if(CMSIS_ST_FLOAT_ABI)
    list(APPEND _st_cmsis_cpu_flags "-mfloat-abi=${CMSIS_ST_FLOAT_ABI}")
endif()

set(_st_cmsis_lib_srcs "")
if(WITH_SYSTEM)
    list(APPEND _st_cmsis_lib_srcs Source/Templates/system_stm32g0xx.c)
endif()
if(WITH_STARTUP)
    list(APPEND _st_cmsis_lib_srcs "Source/Templates/gcc/startup_${_st_startup_device}.s")
endif()

if(WITH_SYSTEM OR WITH_STARTUP)
    add_library(cmsis-st-g0 STATIC ${_st_cmsis_lib_srcs})
    target_include_directories(
        cmsis-st-g0
        PUBLIC $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/Include> $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
    )
    target_compile_definitions(cmsis-st-g0 PUBLIC ${_st_define_device})
    target_link_libraries(cmsis-st-g0 PUBLIC unofficial::cmsis-6::core)
    target_compile_options(cmsis-st-g0 PRIVATE ${_st_cmsis_cpu_flags} "-mthumb")
else()
    add_library(cmsis-st-g0 INTERFACE)
    target_include_directories(
        cmsis-st-g0
        INTERFACE
            $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/Include>
            $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
    )
    target_link_libraries(cmsis-st-g0 INTERFACE unofficial::cmsis-6::core)
    target_compile_definitions(cmsis-st-g0 INTERFACE ${_st_define_device})
endif()

set_target_properties(cmsis-st-g0 PROPERTIES EXPORT_NAME "cmsis::g0")

install(DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Include/" DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}")

# the template sources are always shipped for the consumer to add to their
# build (STM32CubeMX projects generate their own); the with-* features add a
# ready-made static library on top
install(
    FILES "${CMAKE_CURRENT_SOURCE_DIR}/Source/Templates/system_stm32g0xx.c"
    DESTINATION "${CMAKE_INSTALL_PREFIX}/src"
)

install(
    DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Source/Templates/gcc/"
    DESTINATION "${CMAKE_INSTALL_PREFIX}/src/gcc"
    FILES_MATCHING
    PATTERN "*.s"
)

set(_st_g0_cmakedir "${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}")

install(
    TARGETS cmsis-st-g0
    EXPORT cmsis-st-g0-targets
    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
)

install(
    EXPORT cmsis-st-g0-targets
    FILE cmsis-st-g0-targets.cmake
    NAMESPACE unofficial::st::
    DESTINATION "${_st_g0_cmakedir}"
)

# @ST_G0_SERIES@ substitutes the semicolon-joined list, which the config
# file re-reads as a proper CMake list
set(ST_G0_SERIES "${_st_series_lower}")

configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
    INSTALL_DESTINATION "${_st_g0_cmakedir}"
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
    DESTINATION "${_st_g0_cmakedir}"
)
