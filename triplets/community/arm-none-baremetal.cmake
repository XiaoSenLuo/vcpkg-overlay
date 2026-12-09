set(VCPKG_TARGET_ARCHITECTURE arm)
set(VCPKG_CRT_LINKAGE static)
set(VCPKG_LIBRARY_LINKAGE static)

set(VCPKG_CMAKE_SYSTEM_NAME Generic)

# No VCPKG_BUILD_TYPE pin: ports build debug and release variants, and the
# consuming project's CMAKE_BUILD_TYPE selects which tree to link
# (installed\debug for Debug, installed\ for anything else). Optimization
# flags follow the build type: -Os for release, -Og for debug (debug info
# -g comes from vcpkg's own debug flag presets).
set(VCPKG_C_FLAGS_RELEASE "-Os")
set(VCPKG_CXX_FLAGS_RELEASE "-Os")
set(VCPKG_C_FLAGS_DEBUG "-Og")
set(VCPKG_CXX_FLAGS_DEBUG "-Og")

# vcpkg clears the environment for the build processes. Tracked variables
# enter the ABI hash (changing them rebuilds); ARM_NONE_EABI_* selects the
# core a port such as cmsis-6 compiles its A-profile sources for.
set(VCPKG_ENV_PASSTHROUGH ARM_NONE_EABI_CPU ARM_NONE_EABI_FPU ARM_NONE_EABI_FLOAT_ABI)
set(VCPKG_ENV_PASSTHROUGH_UNTRACKED VCPKG_ROOT PATH)

message(
    STATUS
    "baremetal: ARM_NONE_EABI_CPU: $ENV{ARM_NONE_EABI_CPU}, ARM_NONE_EABI_FPU: $ENV{ARM_NONE_EABI_FPU}, ARM_NONE_EABI_FLOAT_ABI: $ENV{ARM_NONE_EABI_FLOAT_ABI}"
)
if(NOT DEFINED ENV{VCPKG_ROOT})
    message(FATAL_ERROR "not defined environment variable: VCPKG_ROOT")
endif()

if(NOT DEFINED VCPKG_CHAINLOAD_TOOLCHAIN_FILE)
    set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE $ENV{VCPKG_ROOT}/scripts/toolchains/arm-none-eabi-gcc.cmake)
endif()

# Optional: narrow the picolibc multilib build. Both are CMake lists of
# multilib directory names as printed by "arm-none-eabi-gcc --print-multi-lib";
# exclude matches substrings. Examples:
# set(VCPKG_PICOLIBC_MULTILIB_LIST "thumb/v7e-m/nofp;thumb/v7e-m+fp/hard")
# set(VCPKG_PICOLIBC_MULTILIB_EXCLUDE "v7-a")

# Nothing can be linked against a C library before picolibc is built, so meson
# must not sanity-check the compiler by linking a test program.
if(NOT DEFINED VCPKG_MESON_CROSS_FILE)
    set(VCPKG_MESON_CROSS_FILE $ENV{VCPKG_ROOT}/scripts/toolchains/arm-none-eabi-gcc.meson-cross.txt)
endif()
