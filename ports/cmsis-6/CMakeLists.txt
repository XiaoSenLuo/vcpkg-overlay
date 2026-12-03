# CMSIS-Core has no upstream build system; this file installs the core headers
# and builds irq_ctrl_gic.c (the GIC IRQ controller) into a static library.

cmake_minimum_required(VERSION 3.20)
project(cmsis-6 VERSION 6.4.0 LANGUAGES C)

include(GNUInstallDirs)

# The CMSIS architecture header is inferred from the target core (the
# cmsis_gic_device.h contract): A-profile cores use armv7a.h/armv8a.h (and
# get the GIC: __GIC_PRESENT=1), R-profile uses armv7r.h (GIC too), and
# M-profile cores use their core_cmXX.h — where __GIC_PRESENT stays 0, so
# irq_ctrl_gic.c compiles to an empty object without any effect. CMSIS_CPU
# comes from ARM_NONE_EABI_CPU via the portfile; an explicit CMSIS_ARCH_HEADER
# cache variable overrides the inference.
set(CMSIS_CPU "cortex-a9" CACHE STRING "Target core to compile the CMSIS-Core sources for (from ARM_NONE_EABI_CPU)")
set(CMSIS_FPU "" CACHE STRING "Floating-point unit (from ARM_NONE_EABI_FPU)")
set(CMSIS_FLOAT_ABI "" CACHE STRING "Floating-point ABI (from ARM_NONE_EABI_FLOAT_ABI)")
set(CMSIS_ARCH_HEADER "" CACHE STRING "CMSIS architecture header override; inferred from CMSIS_CPU when empty")
set(CMSIS_DEVICE_HEADER "cmsis_gic_device.h")

set(_cmsis_gic_present "1")
if(NOT CMSIS_ARCH_HEADER)
    # irq_ctrl_gic.c + gicv2.h are written against armv7a.h (which provides
    # the register access macros and pulls in gicv2.h itself); armv7r.h is
    # the R-profile pairing. M-profile cores get their own core_cmXX.h with
    # __GIC_PRESENT=0, turning the GIC implementation into an empty object.
    set(_cmsis_armv7a_cores
        cortex-a5
        cortex-a7
        cortex-a8
        cortex-a9
        cortex-a12
        cortex-a15
        cortex-a17
        cortex-a32
        cortex-a34
        cortex-a35
        cortex-a53
        cortex-a55
        cortex-a57
        cortex-a65
        cortex-a72
        cortex-a73
        cortex-a75
        cortex-a76
        cortex-a77
        cortex-a78
    )
    set(_cmsis_r_cores
        cortex-r4
        cortex-r5
        cortex-r7
        cortex-r8
        cortex-r52
        cortex-r82
    )
    if(CMSIS_CPU IN_LIST _cmsis_armv7a_cores)
        set(CMSIS_ARCH_HEADER "armv7a.h")
    elseif(CMSIS_CPU IN_LIST _cmsis_r_cores)
        set(CMSIS_ARCH_HEADER "armv7r.h")
    else()
        # M-profile and SecurCore headers are self-contained per core. The
        # hard-float suffix variants (cortex-m4f etc.) select the same header
        # as their base core.
        string(REGEX REPLACE "^(cortex-m[0-9]+)f$" "\\1" _cmsis_cpu_match "${CMSIS_CPU}")
        set(_cmsis_core_headers
            cortex-m0
            core_cm0.h
            cortex-m0plus
            core_cm0plus.h
            cortex-m1
            core_cm1.h
            cortex-m3
            core_cm3.h
            cortex-m4
            core_cm4.h
            cortex-m7
            core_cm7.h
            cortex-m23
            core_cm23.h
            cortex-m33
            core_cm33.h
            cortex-m35p
            core_cm35p.h
            cortex-m55
            core_cm55.h
            cortex-m85
            core_cm85.h
            cortex-m42
            core_cm42.h
            sc000
            core_sc000.h
            sc300
            core_sc300.h
        )
        list(FIND _cmsis_core_headers "${_cmsis_cpu_match}" _core_idx)
        if(NOT _core_idx EQUAL -1)
            math(EXPR _hdr_idx "${_core_idx} + 1")
            list(GET _cmsis_core_headers ${_hdr_idx} CMSIS_ARCH_HEADER)
            set(_cmsis_gic_present "0")
        endif()
    endif()
endif()
if(NOT CMSIS_ARCH_HEADER)
    message(STATUS "cmsis-6: core '${CMSIS_CPU}' not recognized, defaulting to armv8a.h (GIC)")
    set(CMSIS_ARCH_HEADER "armv8a.h")
endif()
if(_cmsis_gic_present STREQUAL "1")
    set(CMSIS_GIC_PRESENT "1")
else()
    set(CMSIS_GIC_PRESENT "0")
endif()
message(
    STATUS
    "cmsis-6: CMSIS_ARCH_HEADER = ${CMSIS_ARCH_HEADER} (cpu: ${CMSIS_CPU}, __GIC_PRESENT=${CMSIS_GIC_PRESENT})"
)

# irq_ctrl_gic.c is written for A-profile cores with a GIC: it includes the
# cmsis_gic_device.h wrapper (this port's CMSIS_device_header) and its whole
# implementation is guarded by __GIC_PRESENT.
add_library(cmsis-core STATIC CMSIS/Core/Source/irq_ctrl_gic.c)
target_compile_definitions(
    cmsis-core
    PRIVATE
        "CMSIS_device_header=\"${CMSIS_DEVICE_HEADER}\""
        "CMSIS_ARCH_HEADER=\"${CMSIS_ARCH_HEADER}\""
        "__GIC_PRESENT=${CMSIS_GIC_PRESENT}"
)
if(CMSIS_GIC_PRESENT STREQUAL "1")
    target_compile_definitions(cmsis-core PRIVATE __DSP_PRESENT=1 __FPU_PRESENT=1)
endif()
target_include_directories(
    cmsis-core
    PRIVATE
        "${CMAKE_CURRENT_SOURCE_DIR}"
        "${CMAKE_CURRENT_SOURCE_DIR}/CMSIS/Core/Include"
        "${CMAKE_CURRENT_SOURCE_DIR}/CMSIS/Core/Include/a-profile"
)
# A-profile architecture so the CMSIS compiler layer resolves the profile and
# the device validation passes, with the floating-point ABI the consumer
# selected, compiled as Thumb.
set(_cmsis_fp_flags "")
if(CMSIS_FPU)
    list(APPEND _cmsis_fp_flags "-mfpu=${CMSIS_FPU}")
endif()
if(CMSIS_FLOAT_ABI)
    list(APPEND _cmsis_fp_flags "-mfloat-abi=${CMSIS_FLOAT_ABI}")
endif()
target_compile_options(cmsis-core PRIVATE "-mcpu=${CMSIS_CPU}" "-mthumb" ${_cmsis_fp_flags})

install(TARGETS cmsis-core ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}")

# CMSIS headers reference each other through the profile subdirectories
# (cmsis_gcc.h includes "m-profile/cmsis_gcc_m.h"), so the install keeps
# the Include/ layout as-is.
install(
    DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/CMSIS/Core/Include/"
    DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
    FILES_MATCHING
    PATTERN "*.h"
)
