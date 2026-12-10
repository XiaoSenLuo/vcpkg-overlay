# stm32g0xx_hal_driver has no upstream build system; this file builds the HAL
# sources into static libraries. The series macro (STM32G071xx etc.) comes
# from unofficial::st::cmsis::g0's interface compile definitions (cmsis-st-g0 feature),
# together with the CMSIS device/core include paths. stm32g0xx_hal_conf.h is
# provided by the application (build placeholder delegates to the template).

cmake_minimum_required(VERSION 3.20)
project(st-hal-g0 VERSION 1.4.7 LANGUAGES C)

include(GNUInstallDirs)

find_package(cmsis-st-g0 CONFIG REQUIRED)

# the target core/fpu/abi come from ARM_NONE_EABI_CPU/FPU/FLOAT_ABI via the
# portfile (vcpkg passes them through the environment for port builds)
set(ST_HAL_CPU "cortex-m0plus" CACHE STRING "Target core (from ARM_NONE_EABI_CPU)")
set(ST_HAL_FPU "auto" CACHE STRING "Floating-point unit (from ARM_NONE_EABI_FPU)")
set(ST_HAL_FLOAT_ABI "" CACHE STRING "Floating-point ABI (from ARM_NONE_EABI_FLOAT_ABI)")

# one HAL library per series selected on cmsis-st-g0; unofficial::st::cmsis::g0 carries
# the series macro (-DSTM32G071xx) and the device/CMSIS include paths
if(NOT CMSIS_ST_G0_SERIES)
    message(
        FATAL_ERROR
        "st-hal-g0 needs at least one STM32G0 series feature selected on the cmsis-st-g0 dependency (e.g. stm32g071xx)"
    )
endif()

file(GLOB HAL_SOURCES "${CMAKE_CURRENT_SOURCE_DIR}/Src/*.c")
list(FILTER HAL_SOURCES EXCLUDE REGEX "_template")

foreach(_series IN LISTS CMSIS_ST_G0_SERIES)
    add_library(stm32g0-hal-${_series} STATIC ${HAL_SOURCES})
    target_include_directories(
        stm32g0-hal-${_series}
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}" "${CMAKE_CURRENT_SOURCE_DIR}/Inc"
    )
    target_link_libraries(stm32g0-hal-${_series} PRIVATE unofficial::st::cmsis::g0)
    # Thumb on the selected core, with the floating-point ABI the consumer
    # chose (the CMSIS compiler layer dispatches on the architecture and the
    # float-ABI tags must match the consumer's objects)
    set(_st_hal_cpu_flags "")
    if(ST_HAL_CPU)
        list(APPEND _st_hal_cpu_flags "-mcpu=${ST_HAL_CPU}")
    endif()
    if(ST_HAL_FPU)
        list(APPEND _st_hal_cpu_flags "-mfpu=${ST_HAL_FPU}")
    endif()
    if(ST_HAL_FLOAT_ABI)
        list(APPEND _st_hal_cpu_flags "-mfloat-abi=${ST_HAL_FLOAT_ABI}")
    endif()
    target_compile_options(stm32g0-hal-${_series} PRIVATE ${_st_hal_cpu_flags} "-mthumb")
    if (USE_HAL_DRIVER)
        target_compile_definitions(stm32g0-hal-${_series} PUBLIC USE_FULL_LL_DRIVER)
    endif()
    if (USE_FULL_LL_DRIVER)
        target_compile_definitions(stm32g0-hal-${_series} PUBLIC USE_FULL_LL_DRIVER)
    endif()
    install(TARGETS stm32g0-hal-${_series} ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}")
endforeach()

install(
    DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/Inc/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
    FILES_MATCHING
    PATTERN "*.h"
    PATTERN "*_template.h" EXCLUDE
)

# the timebase/MSP templates are copied for the consumer to adapt per board
file(GLOB HAL_TEMPLATES "${CMAKE_CURRENT_SOURCE_DIR}/Src/*_template.c")
install(FILES ${HAL_TEMPLATES} DESTINATION "${CMAKE_INSTALL_PREFIX}/src")
