# Bare-metal ARM cross toolchain built on the Arm GNU Toolchain (arm-none-eabi-*).
# vcpkg chains it for the arm-neon-baremetal triplet; applications can use it
# directly as CMAKE_TOOLCHAIN_FILE. The core is selected with ARM_NONE_EABI_CPU,
# ARM_NONE_EABI_FPU and ARM_NONE_EABI_FLOAT_ABI; vcpkg leaves them unset so that
# picolibc's multilib flags select the core instead.

set(CMAKE_SYSTEM_NAME Generic CACHE STRING "")
set(CMAKE_SYSTEM_PROCESSOR arm CACHE STRING "")

set(ARM_NONE_EABI_CPU "" CACHE STRING "Target core, passed as -mcpu (for example cortex-m4)")
set(ARM_NONE_EABI_FPU "" CACHE STRING "Floating-point unit, passed as -mfpu (for example fpv4-sp-d16)")
set(ARM_NONE_EABI_FLOAT_ABI "" CACHE STRING "Floating-point ABI, passed as -mfloat-abi (soft, softfp or hard)")

set(CMAKE_C_COMPILER arm-none-eabi-gcc)
set(CMAKE_CXX_COMPILER arm-none-eabi-g++)
set(CMAKE_ASM_COMPILER arm-none-eabi-gcc)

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

    set(_arm_none_eabi_flags "")
    if(ARM_NONE_EABI_CPU)
        string(APPEND _arm_none_eabi_flags " -mcpu=${ARM_NONE_EABI_CPU}")
    endif()
    if(ARM_NONE_EABI_FPU)
        string(APPEND _arm_none_eabi_flags " -mfpu=${ARM_NONE_EABI_FPU}")
    endif()
    if(ARM_NONE_EABI_FLOAT_ABI)
        string(APPEND _arm_none_eabi_flags " -mfloat-abi=${ARM_NONE_EABI_FLOAT_ABI}")
    endif()
    # Size-optimization defaults for embedded targets: per-function/data
    # sections (so the linker's --gc-sections can discard unused code), and no
    # unwind tables (bare-metal images carry no unwinder).
    string(
        APPEND _arm_none_eabi_flags
        " -ffunction-sections -fdata-sections"
        " -fno-unwind-tables -fno-asynchronous-unwind-tables"
    )

    string(APPEND CMAKE_C_FLAGS_INIT " ${_arm_none_eabi_flags} ${VCPKG_C_FLAGS} ")
    string(APPEND CMAKE_CXX_FLAGS_INIT " ${_arm_none_eabi_flags} ${VCPKG_CXX_FLAGS} ")
    string(APPEND CMAKE_ASM_FLAGS_INIT " ${_arm_none_eabi_flags} ${VCPKG_C_FLAGS} ")
    string(APPEND CMAKE_C_FLAGS_DEBUG_INIT " ${VCPKG_C_FLAGS_DEBUG} ")
    string(APPEND CMAKE_CXX_FLAGS_DEBUG_INIT " ${VCPKG_CXX_FLAGS_DEBUG} ")
    string(APPEND CMAKE_C_FLAGS_RELEASE_INIT " ${VCPKG_C_FLAGS_RELEASE} ")
    string(APPEND CMAKE_CXX_FLAGS_RELEASE_INIT " ${VCPKG_CXX_FLAGS_RELEASE} ")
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
