# stm32g0xx_hal_driver has no build system of its own; this port builds the
# HAL sources into static libraries with its own CMakeLists.txt. The HAL
# configuration header (stm32g0xx_hal_conf.h) is NOT provided by this port —
# it belongs to the application (STM32CubeMX output or a copy of the bundled
# template); the build uses a placeholder that delegates to the bundled
# template.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO STMicroelectronics/stm32g0xx_hal_driver
    REF 289ef6c8ff0922878e99d253f29be76851f8f28e # v1.4.7
    SHA512
        40719a40a74e88583bbf39cd4ec0464b094a82f0bf468c206b4c986721153b150d60aba0f9571bcde8b4f83518e92d5edcc5b718b0a2f3fe9b469d26b7645530
    HEAD_REF master
)

file(
    COPY
        "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt"
        "${CMAKE_CURRENT_LIST_DIR}/stm32g0xx_hal_conf.h"
        "${CMAKE_CURRENT_LIST_DIR}/st-hal-g0Config.cmake"
    DESTINATION "${SOURCE_PATH}"
)

# the consumer's core selection travels through the environment (triplet
# VCPKG_ENV_PASSTHROUGH); port builds never see consumer cache variables
set(ST_HAL_CPU_OPTIONS "-DUSE_FULL_LL_DRIVER=1;-DUSE_HAL_DRIVER=1")
if(DEFINED ARM_NONE_EABI_CPU AND NOT "${ARM_NONE_EABI_CPU}" STREQUAL "")
    list(APPEND ST_HAL_CPU_OPTIONS "-DST_HAL_CPU=${ARM_NONE_EABI_CPU}")
endif()
if(DEFINED ARM_NONE_EABI_FPU AND NOT "${ARM_NONE_EABI_FPU}" STREQUAL "")
    list(APPEND ST_HAL_CPU_OPTIONS "-DST_HAL_FPU=${ARM_NONE_EABI_FPU}")
endif()
if(DEFINED ARM_NONE_EABI_FLOAT_ABI AND NOT "${ARM_NONE_EABI_FLOAT_ABI}" STREQUAL "")
    list(APPEND ST_HAL_CPU_OPTIONS "-DST_HAL_FLOAT_ABI=${ARM_NONE_EABI_FLOAT_ABI}")
endif()

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${ST_HAL_CPU_OPTIONS})
vcpkg_cmake_install()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/st-hal-g0Config.cmake" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
