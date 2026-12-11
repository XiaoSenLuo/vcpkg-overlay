# cmsis_device_f4 has no upstream build system; this file installs the CMSIS
# device headers and the system/startup template sources, and optionally
# builds them into a single static library (WITH_SYSTEM / WITH_STARTUP from
# the with-system / with-startup features). The export uses the standard
# CMake package config machinery: install(EXPORT) generates the targets file
# with one import location per configuration, which vcpkg's Release and Debug
# build passes populate separately and vcpkg_cmake_config_fixup merges into
# a single multi-config package under share/<port>/.

cmake_minimum_required(VERSION 3.20)
project(cmsis-st-f4 VERSION 2.6.12 LANGUAGES C ASM)

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

find_package(cmsis-6 CONFIG REQUIRED)

set(_st_f4_series
    STM32F401xC
    STM32F401xE
    STM32F405xx
    STM32F407xx
    STM32F410Cx
    STM32F410Rx
    STM32F410Tx
    STM32F411xE
    STM32F412Cx
    STM32F412Rx
    STM32F412Vx
    STM32F412Zx
    STM32F413xx
    STM32F415xx
    STM32F417xx
    STM32F423xx
    STM32F427xx
    STM32F429xx
    STM32F437xx
    STM32F439xx
    STM32F446xx
    STM32F469xx
    STM32F479xx
)

set(_st_startup_device "")
set(_st_define_device "")
foreach(device IN LISTS _st_f4_series)
    if(DEFINED ${device} AND ${device})
        # startup file must be only one, because there is only one enter
        # point in ld file; the macro order tracks chip configurations from
        # low to high, so keeping the last (highest) startup stays
        # compatible with the lower device identifiers
        string(TOLOWER "${device}" _st_startup_device)
        list(APPEND _st_define_device "${device}")
    endif()
endforeach()

# the compiled library needs a series to pick the startup/system sources;
# the plain header-only install may legitimately ship without one
if((WITH_SYSTEM OR WITH_STARTUP) AND NOT _st_define_device)
    message(
        FATAL_ERROR
        "with-system / with-startup need at least one STM32F4 series feature selected (e.g. stm32f407xx)"
    )
endif()

set(_st_cmsis_cpu_flags
    -mcpu=cortex-m4
    -mfpu=fpv4-sp-d16
    -mfloat-abi=hard
    -mthumb
    -mthumb-interwork
)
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
    list(APPEND _st_cmsis_lib_srcs Source/Templates/system_stm32f4xx.c)
endif()
if(WITH_STARTUP)
    list(APPEND _st_cmsis_lib_srcs "Source/Templates/gcc/startup_${_st_startup_device}.s")
endif()

if(WITH_SYSTEM OR WITH_STARTUP)
    add_library(cmsis-st-f4 STATIC ${_st_cmsis_lib_srcs})
    target_include_directories(
        cmsis-st-f4
        PUBLIC $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/Include> $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
    )
    target_compile_definitions(cmsis-st-f4 PUBLIC ${_st_define_device})
    target_link_libraries(cmsis-st-f4 PUBLIC unofficial::cmsis-6::core)
    target_compile_options(cmsis-st-f4 PRIVATE ${_st_cmsis_cpu_flags})
else()
    add_library(cmsis-st-f4 INTERFACE)
    target_include_directories(
        cmsis-st-f4
        INTERFACE
            $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/Include>
            $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
    )
    target_link_libraries(cmsis-st-f4 INTERFACE unofficial::cmsis-6::core)
    target_compile_definitions(cmsis-st-f4 INTERFACE ${_st_define_device})
endif()

set_target_properties(cmsis-st-f4 PROPERTIES EXPORT_NAME "cmsis::f4")

install(DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Include/" DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}")

# the template sources are always shipped for the consumer to add to their
# build (STM32CubeMX projects generate their own); the with-* features add a
# ready-made static library on top
install(
    FILES "${CMAKE_CURRENT_SOURCE_DIR}/Source/Templates/system_stm32f4xx.c"
    DESTINATION "${CMAKE_INSTALL_PREFIX}/src"
)

install(
    DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Source/Templates/gcc/"
    DESTINATION "${CMAKE_INSTALL_PREFIX}/src/gcc"
    FILES_MATCHING
    PATTERN "*.s"
)

set(_st_f4_cmakedir "${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}")

install(
    TARGETS cmsis-st-f4
    EXPORT cmsis-st-f4-targets
    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
    RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
)

install(
    EXPORT cmsis-st-f4-targets
    FILE cmsis-st-f4-targets.cmake
    NAMESPACE unofficial::st::
    DESTINATION "${_st_f4_cmakedir}"
)

configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
    INSTALL_DESTINATION "${_st_f4_cmakedir}"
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
    DESTINATION "${_st_f4_cmakedir}"
)
