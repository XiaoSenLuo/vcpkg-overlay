# Bare-metal ARM cross toolchain built on the Arm GNU Toolchain (arm-none-eabi-*).
# vcpkg chains it for the arm-none-baremetal triplet; applications can use it
# directly as CMAKE_TOOLCHAIN_FILE. The core is configured through the
# ARM_NONE_EABI_CPU / ARM_NONE_EABI_FPU / ARM_NONE_EABI_FLOAT_ABI /
# ARM_NONE_EABI_INSTRUCTION_SET cache variables defined in the included
# arm-none-eabi-config.cmake (override them on the CMake command line).

set(CMAKE_SYSTEM_NAME Generic CACHE STRING "")
set(CMAKE_SYSTEM_PROCESSOR arm CACHE STRING "")

include(${CMAKE_CURRENT_LIST_DIR}/arm-none-eabi-config.cmake)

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
    set(_arm_none_eabi_c_flags "")
    set(_arm_none_eabi_cxx_flags "")
    set(_arm_none_eabi_asm_flags "")
    set(_arm_none_eabi_link_flags "")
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
        " -ffunction-sections"
        " -fdata-sections"
        " -fno-unwind-tables"
        " -fno-asynchronous-unwind-tables"
    )
    string(APPEND _arm_none_eabi_c_flags " -std=gnu11")
    string(
        APPEND _arm_none_eabi_cxx_flags
        " -fno-exceptions"
        " -fno-rtti"
        " -fno-use-cxa-atexit"
        " -fno-threadsafe-statics"
        " -Wsuggest-override"
        " -Wno-register"
    )
    string(APPEND _arm_none_eabi_asm_flags " -x assembler-with-cpp" " -MMD -MP")
    string(
        APPEND _arm_none_eabi_link_flags
        " -Wl,--gc-sections"
        " -Wl,--check-sections"
        " -Wl,--build-id=none"
        " -Wl,--print-memory-usage"
    )

    string(APPEND CMAKE_C_FLAGS_INIT " ${_arm_none_eabi_flags} ${_arm_none_eabi_c_flags} ${VCPKG_C_FLAGS} ")
    string(APPEND CMAKE_CXX_FLAGS_INIT " ${_arm_none_eabi_flags} ${_arm_none_eabi_cxx_flags} ${VCPKG_CXX_FLAGS} ")
    string(APPEND CMAKE_ASM_FLAGS_INIT " ${_arm_none_eabi_flags} ${_arm_none_eabi_asm_flags} ${VCPKG_C_FLAGS} ")
    string(APPEND CMAKE_C_FLAGS_DEBUG_INIT " ${VCPKG_C_FLAGS_DEBUG} ")
    string(APPEND CMAKE_CXX_FLAGS_DEBUG_INIT " ${VCPKG_CXX_FLAGS_DEBUG} ")
    string(APPEND CMAKE_C_FLAGS_RELEASE_INIT " ${VCPKG_C_FLAGS_RELEASE} ")
    string(APPEND CMAKE_CXX_FLAGS_RELEASE_INIT " ${VCPKG_CXX_FLAGS_RELEASE} ")
    string(APPEND CMAKE_EXE_LINKER_FLAGS_INIT " ${VCPKG_LINKER_FLAGS} ")
    # Section garbage collection pairs with -ffunction-sections/
    # -fdata-sections; --check-sections reports overlapping section addresses;
    # --build-id=none omits the build-id note section.

    string(APPEND CMAKE_EXE_LINKER_FLAGS_INIT " ${_arm_none_eabi_link_flags}")
    string(APPEND CMAKE_SHARED_LINKER_FLAGS_INIT " ${VCPKG_LINKER_FLAGS} ")
    string(APPEND CMAKE_MODULE_LINKER_FLAGS_INIT " ${VCPKG_LINKER_FLAGS} ")
    string(APPEND CMAKE_EXE_LINKER_FLAGS_DEBUG_INIT " ${VCPKG_LINKER_FLAGS_DEBUG} ")
    string(APPEND CMAKE_EXE_LINKER_FLAGS_RELEASE_INIT " ${VCPKG_LINKER_FLAGS_RELEASE} ")
endif()
