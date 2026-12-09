# Bare-metal ARM cross toolchain built on the Arm GNU Toolchain (arm-none-eabi-*).
# vcpkg chains it for the arm-neon-baremetal triplet; applications can use it
# directly as CMAKE_TOOLCHAIN_FILE. The core is selected with ARM_NONE_EABI_CPU,
# ARM_NONE_EABI_FPU and ARM_NONE_EABI_FLOAT_ABI; vcpkg leaves them unset so that
# picolibc's multilib flags select the core instead.

set(CMAKE_SYSTEM_NAME Generic CACHE STRING "")
set(CMAKE_SYSTEM_PROCESSOR arm CACHE STRING "")

set(ARM_NONE_EABI_CPU "$ENV{ARM_NONE_EABI_CPU}" CACHE STRING "Target core, passed as -mcpu (for example cortex-m4)")

# ARM_NONE_EABI_CPU accepts only the -mcpu targets this GCC knows (from
# "arm-none-eabi-gcc -mcpu=zzz" valid arguments, Arm GNU Toolchain 13.3);
# an empty value means no -mcpu flag (GCC's default core). Note there are no
# hard-float suffix aliases (cortex-m4f etc.) — pick the plain core and set
# ARM_NONE_EABI_FPU/FLOAT_ABI instead.
set(_arm_none_eabi_cpu_values
    # ARM7/9/10/11, XScale, Faraday and Marvell cores
    arm8
    arm810
    strongarm
    strongarm110
    fa526
    fa626
    arm7tdmi
    arm7tdmi-s
    arm710t
    arm720t
    arm740t
    arm9
    arm9tdmi
    arm920t
    arm920
    arm922t
    arm940t
    ep9312
    arm10tdmi
    arm1020t
    arm9e
    arm946e-s
    arm966e-s
    arm968e-s
    arm10e
    arm1020e
    arm1022e
    xscale
    iwmmxt
    iwmmxt2
    fa606te
    fa626te
    fmp626
    fa726te
    arm926ej-s
    arm1026ej-s
    arm1136j-s
    arm1136jf-s
    arm1176jz-s
    arm1176jzf-s
    mpcorenovfp
    mpcore
    arm1156t2-s
    arm1156t2f-s
    # Cortex-M
    cortex-m1
    cortex-m0
    cortex-m0plus
    cortex-m1.small-multiply
    cortex-m0.small-multiply
    cortex-m0plus.small-multiply
    cortex-m3
    cortex-m4
    cortex-m7
    cortex-m23
    cortex-m33
    cortex-m35p
    cortex-m55
    cortex-m85
    star-mc1
    # Cortex-R
    cortex-r4
    cortex-r4f
    cortex-r5
    cortex-r7
    cortex-r8
    cortex-r52
    cortex-r52plus
    # Cortex-A, big.LITTLE pairs and Neoverse
    generic-armv7-a
    marvell-pj4
    cortex-a5
    cortex-a7
    cortex-a8
    cortex-a9
    cortex-a12
    cortex-a15
    cortex-a17
    cortex-a15.cortex-a7
    cortex-a17.cortex-a7
    cortex-a32
    cortex-a35
    cortex-a53
    cortex-a57
    cortex-a72
    cortex-a73
    cortex-a57.cortex-a53
    cortex-a72.cortex-a53
    cortex-a73.cortex-a35
    cortex-a73.cortex-a53
    cortex-a75
    cortex-a76
    cortex-a76ae
    cortex-a77
    cortex-a78
    cortex-a78ae
    cortex-a78c
    cortex-a710
    cortex-x1
    cortex-x1c
    cortex-a75.cortex-a55
    cortex-a76.cortex-a55
    exynos-m1
    xgene1
    neoverse-n1
    neoverse-v1
    neoverse-n2
)

if(ARM_NONE_EABI_CPU AND NOT ARM_NONE_EABI_CPU IN_LIST _arm_none_eabi_cpu_values)
    message(
        FATAL_ERROR
        "ARM_NONE_EABI_CPU '${ARM_NONE_EABI_CPU}' is invalid; valid values: ${_arm_none_eabi_cpu_values}"
    )
endif()

set_property(CACHE ARM_NONE_EABI_CPU PROPERTY STRINGS ${_arm_none_eabi_cpu_values})
set(ARM_NONE_EABI_FPU
    "$ENV{ARM_NONE_EABI_FPU}"
    CACHE STRING
    "Floating-point unit, passed as -mfpu (for example fpv4-sp-d16)"
)
set(ARM_NONE_EABI_FLOAT_ABI
    "$ENV{ARM_NONE_EABI_FLOAT_ABI}"
    CACHE STRING
    "Floating-point ABI, passed as -mfloat-abi (soft, softfp or hard)"
)
set(ARM_NONE_EABI_INSTRUCTION_SET
    "$ENV{ARM_NONE_EABI_INSTRUCTION_SET}"
    CACHE STRING
    "Instruction set: auto (default; GCC per-profile default), thumb or arm"
)

# ARM_NONE_EABI_FPU / ARM_NONE_EABI_FLOAT_ABI accept only values GCC's
# -mfpu/-mfloat-abi understand; "auto" means derive the FPU from -mcpu (no
# -mfpu flag is emitted, GCC has no -mfpu=auto). An invalid value fails the
# configure with the allowed list. The STRINGS properties give cmake-gui and
# ccmake dropdowns.
set(_arm_none_eabi_fpu_values
    auto
    crypto-neon-fp-armv8
    fp-armv8
    fpv4-sp-d16
    fpv5-d16
    fpv5-sp-d16
    neon
    neon-fp-armv8
    neon-fp16
    neon-vfpv3
    neon-vfpv4
    vfp
    vfp3
    vfpv2
    vfpv3
    vfpv3-d16
    vfpv3-d16-fp16
    vfpv3-fp16
    vfpv3xd
    vfpv3xd-fp16
    vfpv4
    vfpv4-d16
)
set(_arm_none_eabi_float_abi_values hard soft softfp)

if(ARM_NONE_EABI_FPU AND NOT ARM_NONE_EABI_FPU IN_LIST _arm_none_eabi_fpu_values)
    message(
        FATAL_ERROR
        "ARM_NONE_EABI_FPU '${ARM_NONE_EABI_FPU}' is invalid; valid values: ${_arm_none_eabi_fpu_values}"
    )
endif()
if(ARM_NONE_EABI_FLOAT_ABI AND NOT ARM_NONE_EABI_FLOAT_ABI IN_LIST _arm_none_eabi_float_abi_values)
    message(
        FATAL_ERROR
        "ARM_NONE_EABI_FLOAT_ABI '${ARM_NONE_EABI_FLOAT_ABI}' is invalid; valid values: ${_arm_none_eabi_float_abi_values}"
    )
endif()

set_property(CACHE ARM_NONE_EABI_FPU PROPERTY STRINGS ${_arm_none_eabi_fpu_values})
set_property(CACHE ARM_NONE_EABI_FLOAT_ABI PROPERTY STRINGS ${_arm_none_eabi_float_abi_values})

# "auto" (the default) emits no flag and keeps GCC's per-profile default
# (Thumb on M-profile, ARM on A-profile); thumb/arm force the mode
set(_arm_none_eabi_instruction_set_values auto thumb arm)

if(ARM_NONE_EABI_INSTRUCTION_SET AND NOT ARM_NONE_EABI_INSTRUCTION_SET IN_LIST _arm_none_eabi_instruction_set_values)
    message(
        FATAL_ERROR
        "ARM_NONE_EABI_INSTRUCTION_SET '${ARM_NONE_EABI_INSTRUCTION_SET}' is invalid; valid values: ${_arm_none_eabi_instruction_set_values}"
    )
endif()

set_property(CACHE ARM_NONE_EABI_INSTRUCTION_SET PROPERTY STRINGS ${_arm_none_eabi_instruction_set_values})

set(CMAKE_C_COMPILER arm-none-eabi-gcc)
set(CMAKE_CXX_COMPILER arm-none-eabi-g++)
set(CMAKE_ASM_COMPILER arm-none-eabi-gcc)

set(CMAKE_CROSSCOMPILING ON CACHE BOOL "Enable cross-compiling")
# Nothing can be linked before the C library exists, so try-compiles stop at
# the static library.
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

if(NOT _VCPKG_ARM_NONE_EABI_TOOLCHAIN)
    set(_VCPKG_ARM_NONE_EABI_TOOLCHAIN 1)

    if(POLICY CMP0056)
        cmake_policy(SET CMP0056 NEW)
    endif()
    if(POLICY CMP0066)
        cmake_policy(SET CMP0066 NEW)
    endif()
    if(POLICY CMP0067)
        cmake_policy(SET CMP0067 NEW)
    endif()
    if(POLICY CMP0137)
        cmake_policy(SET CMP0137 NEW)
    endif()
    list(
        APPEND CMAKE_TRY_COMPILE_PLATFORM_VARIABLES
        VCPKG_CRT_LINKAGE
        VCPKG_TARGET_ARCHITECTURE
        VCPKG_C_FLAGS
        VCPKG_CXX_FLAGS
        VCPKG_C_FLAGS_DEBUG
        VCPKG_CXX_FLAGS_DEBUG
        VCPKG_C_FLAGS_RELEASE
        VCPKG_CXX_FLAGS_RELEASE
        VCPKG_LINKER_FLAGS
        VCPKG_LINKER_FLAGS_RELEASE
        VCPKG_LINKER_FLAGS_DEBUG
    )

    if(CMAKE_SYSTEM_PROCESSOR AND NOT CMAKE_HOST_SYSTEM_PROCESSOR STREQUAL CMAKE_SYSTEM_PROCESSOR)
        message(
            STATUS
            "Cross-compiling for target ${VCPKG_TARGET_ARCHITECTURE} (${CMAKE_SYSTEM_PROCESSOR}) on host ${VCPKG_HOST_ARCHITECTURE} (${CMAKE_HOST_SYSTEM_PROCESSOR})."
        )
    endif()

    set(_arm_none_eabi_flags "")
    if(ARM_NONE_EABI_CPU)
        string(APPEND _arm_none_eabi_flags " -mcpu=${ARM_NONE_EABI_CPU}")
    endif()
    if(ARM_NONE_EABI_FPU AND NOT ARM_NONE_EABI_FPU STREQUAL "auto")
        string(APPEND _arm_none_eabi_flags " -mfpu=${ARM_NONE_EABI_FPU}")
    endif()
    if(ARM_NONE_EABI_FLOAT_ABI)
        string(APPEND _arm_none_eabi_flags " -mfloat-abi=${ARM_NONE_EABI_FLOAT_ABI}")
    endif()
    message(
        STATUS
        "cross-compiling, ARM_NONE_EABI_CPU: ${ARM_NONE_EABI_CPU}, ARM_NONE_EABI_FPU: ${ARM_NONE_EABI_FPU}, ARM_NONE_EABI_FLOAT_ABI: ${ARM_NONE_EABI_FLOAT_ABI}"
    )
    # Instruction set. "auto" (the default) deliberately emits NOTHING and
    # keeps GCC's per-profile default (Thumb on M-profile, ARM on A-profile):
    # a flag emitted here leaks through vcpkg's cmake-get-vars into the meson
    # cross files of bare-metal ports such as picolibc, which manage their own
    # per-multilib instruction-set flags and break when an extra
    # -mthumb/-marm is injected. Pass thumb/arm explicitly to override.
    set(_arm_none_eabi_iset "${ARM_NONE_EABI_INSTRUCTION_SET}")
    if(NOT _arm_none_eabi_iset OR _arm_none_eabi_iset STREQUAL "auto")
        set(_arm_none_eabi_iset "default")
    endif()
    if(_arm_none_eabi_iset STREQUAL "thumb")
        string(APPEND _arm_none_eabi_flags " -mthumb -mthumb-interwork")
    elseif(_arm_none_eabi_iset STREQUAL "arm")
        string(APPEND _arm_none_eabi_flags " -marm")
    endif()
    # Size-optimization defaults for embedded targets: per-function/data
    # sections (so the linker's --gc-sections can discard unused code), and no
    # unwind tables (bare-metal images carry no unwinder).
    string(
        APPEND _arm_none_eabi_flags
        " -ffunction-sections -fdata-sections"
        " -fno-unwind-tables -fno-asynchronous-unwind-tables"
    )
    string(
        APPEND _arm_none_eabi_cxx_flags
        " -fno-exceptions -fno-rtti"
        " -fno-use-cxa-atexit"
        " -fno-threadsafe-statics"
        " -Wsuggest-override"
        " -Wno-register"
    )
    string(APPEND CMAKE_C_FLAGS_INIT " ${_arm_none_eabi_flags} ${VCPKG_C_FLAGS} ")
    string(APPEND CMAKE_CXX_FLAGS_INIT " ${_arm_none_eabi_cxx_flags} ${_arm_none_eabi_flags} ${VCPKG_CXX_FLAGS} ")
    string(APPEND CMAKE_ASM_FLAGS_INIT " ${_arm_none_eabi_flags} ${VCPKG_C_FLAGS} ")
    string(APPEND CMAKE_C_FLAGS_DEBUG_INIT " ${VCPKG_C_FLAGS_DEBUG} ")
    string(APPEND CMAKE_CXX_FLAGS_DEBUG_INIT " ${_arm_none_eabi_cxx_flags} ${VCPKG_CXX_FLAGS_DEBUG} ")
    string(APPEND CMAKE_C_FLAGS_RELEASE_INIT " ${VCPKG_C_FLAGS_RELEASE} ")
    string(APPEND CMAKE_CXX_FLAGS_RELEASE_INIT " ${_arm_none_eabi_cxx_flags} ${VCPKG_CXX_FLAGS_RELEASE} ")
    string(APPEND CMAKE_EXE_LINKER_FLAGS_INIT " ${VCPKG_LINKER_FLAGS} ")
    # Section garbage collection pairs with -ffunction-sections/
    # -fdata-sections; --check-sections reports overlapping section addresses;
    # --build-id=none omits the build-id note section.
    string(APPEND CMAKE_EXE_LINKER_FLAGS_INIT " -Wl,--gc-sections -Wl,--check-sections -Wl,--build-id=none ")
    string(APPEND CMAKE_SHARED_LINKER_FLAGS_INIT " ${VCPKG_LINKER_FLAGS} ")
    string(APPEND CMAKE_MODULE_LINKER_FLAGS_INIT " ${VCPKG_LINKER_FLAGS} ")
    string(APPEND CMAKE_EXE_LINKER_FLAGS_DEBUG_INIT " ${VCPKG_LINKER_FLAGS_DEBUG} ")
    string(APPEND CMAKE_EXE_LINKER_FLAGS_RELEASE_INIT " ${VCPKG_LINKER_FLAGS_RELEASE} ")
endif()
