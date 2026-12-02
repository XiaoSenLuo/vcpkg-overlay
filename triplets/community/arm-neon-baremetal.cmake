
set(VCPKG_TARGET_ARCHITECTURE arm)
set(VCPKG_CRT_LINKAGE static)
set(VCPKG_LIBRARY_LINKAGE static)

set(VCPKG_CMAKE_SYSTEM_NAME Generic)
set(VCPKG_BUILD_TYPE release)
set(VCPKG_C_FLAGS_RELEASE "-Os")
set(VCPKG_CXX_FLAGS_RELEASE "-Os")

# vcpkg clears the environment for the build processes; keep what locates the
# toolchain files and the arm-none-eabi-* programs.
set(VCPKG_ENV_PASSTHROUGH_UNTRACKED VCPKG_ROOT PATH)

if(NOT DEFINED ENV{VCPKG_ROOT})
    message(FATAL_ERROR "not defined environment variable: VCPKG_ROOT")
endif()

if (NOT DEFINED VCPKG_CHAINLOAD_TOOLCHAIN_FILE)
    set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE $ENV{VCPKG_ROOT}/scripts/toolchains/arm-none-eabi-gcc.cmake)
endif()

# Optional: narrow the picolibc multilib build. Both are CMake lists of
# multilib directory names as printed by "arm-none-eabi-gcc --print-multi-lib";
# exclude matches substrings. Examples:
# set(VCPKG_PICOLIBC_MULTILIB_LIST "thumb/v7e-m/nofp;thumb/v7e-m+fp/hard")
# set(VCPKG_PICOLIBC_MULTILIB_EXCLUDE "v7-a")

# Nothing can be linked against a C library before picolibc is built, so meson
# must not sanity-check the compiler by linking a test program.
if (NOT DEFINED VCPKG_MESON_CROSS_FILE)
    set(VCPKG_MESON_CROSS_FILE $ENV{VCPKG_ROOT}/scripts/toolchains/arm-none-eabi-gcc.meson-cross.txt)
endif()
