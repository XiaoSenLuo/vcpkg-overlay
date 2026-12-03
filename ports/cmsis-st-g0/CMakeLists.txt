# cmsis_device_g0 has no upstream build system; this file installs the CMSIS
# device headers and the system/startup template sources, and optionally
# builds them into a single static library (Z_WITH_SYSTEM / Z_WITH_STARTUP
# from the with-system / with-startup features).

cmake_minimum_required(VERSION 3.20)
project(cmsis-st-g0 VERSION 1.4.5 LANGUAGES C ASM)

include(GNUInstallDirs)

find_package(cmsis-6 CONFIG REQUIRED)

# CMSIS_ST_SERIES_DEFINES ("-DSTM32G071xx ..."), CMSIS_ST_G0_SERIES_LOWER and
# CMSIS_ST_CPU/FPU/FLOAT_ABI come from the portfile (OPTIONS);
# CMSIS_6_PREFIX comes from the cmsis-6 package config
separate_arguments(CMSIS_ST_SERIES_DEFINES NATIVE_COMMAND "${CMSIS_ST_SERIES_DEFINES}")
separate_arguments(CMSIS_ST_G0_SERIES_LOWER NATIVE_COMMAND "${CMSIS_ST_G0_SERIES_LOWER}")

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
if(Z_WITH_SYSTEM)
    list(APPEND _st_cmsis_lib_srcs Source/Templates/system_stm32g0xx.c)
endif()
if(Z_WITH_STARTUP)
    foreach(_series IN LISTS CMSIS_ST_G0_SERIES_LOWER)
        list(APPEND _st_cmsis_lib_srcs "Source/Templates/gcc/startup_${_series}.s")
    endforeach()
endif()

install(
    DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
    FILES_MATCHING
    PATTERN "*.h"
)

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

if(_st_cmsis_lib_srcs)
    if(CMSIS_ST_SERIES_DEFINES STREQUAL "")
        message(
            FATAL_ERROR
            "with-system / with-startup need at least one STM32G0 series feature selected (e.g. stm32g071xx)"
        )
    endif()
    add_library(cmsis-st-g0 STATIC ${_st_cmsis_lib_srcs})
    target_include_directories(cmsis-st-g0 PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/Include")
    target_link_libraries(cmsis-st-g0 PUBLIC unofficial::cmsis-6::core)
    target_compile_definitions(cmsis-st-g0 PRIVATE ${CMSIS_ST_SERIES_DEFINES})
    target_compile_options(cmsis-st-g0 PRIVATE ${_st_cmsis_cpu_flags} "-mthumb")
    install(TARGETS cmsis-st-g0 ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}")
endif()
