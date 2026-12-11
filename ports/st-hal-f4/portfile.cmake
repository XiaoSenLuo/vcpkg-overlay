# stm32f4xx_hal_driver has no build system of its own; this port builds the
# HAL sources into a single static library with its own CMakeLists.txt. The
# device macros and CMSIS headers come transitively from the
# unofficial::st::cmsis::f4 dependency — every series feature selected on
# cmsis-st-f4 may coexist. The HAL configuration header
# (stm32f4xx_hal_conf.h) is NOT provided by this port — it belongs to the
# application (STM32CubeMX output or a copy of the bundled template); the
# build uses a placeholder that delegates to the bundled template.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO STMicroelectronics/stm32f4xx_hal_driver
    REF 6ef30cf0ef6cc29ad518f37b9e6de89b6b815f90 # v1.8.6
    SHA512
        6070a68813c64133f2457c2c06c69ed2da9bb6882c22bb365ad1f762edbbf10f5ec1ec81d8aee3df831ea0cf7e3651ec19d7e6fc1a683b55012fd6ee31a925d1
    HEAD_REF master
)

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
# user can use custom conf file to build, ST_HAL_CUSTOM_CONF_FILE defined in triplet
if(DEFINED ST_HAL_CUSTOM_CONF_FILE AND EXISTS "${ST_HAL_CUSTOM_CONF_FILE}")
    file(COPY_FILE "${ST_HAL_CUSTOM_CONF_FILE}" "${SOURCE_PATH}/Inc/stm32f4xx_hal_conf.h")
else()
    file(RENAME "${SOURCE_PATH}/Inc/stm32f4xx_hal_conf_template.h" "${SOURCE_PATH}/Inc/stm32f4xx_hal_conf.h")
endif()
file(COPY "${CMAKE_CURRENT_LIST_DIR}/st-hal-f4Config.cmake.in" DESTINATION "${SOURCE_PATH}/cmake")

# core selection for the library build (ARM_NONE_EABI_* are cache variables
# defined by arm-none-eabi-config.cmake, which the triplet includes)
set(ST_HAL_CPU_OPTIONS "")
if(DEFINED ARM_NONE_EABI_CPU AND NOT "${ARM_NONE_EABI_CPU}" STREQUAL "")
    if(NOT "${ARM_NONE_EABI_CPU}" STREQUAL "cortex-m4")
        message(FATAL_ERROR "ARM_NONE_EABI_CPU is ${ARM_NONE_EABI_CPU}.\n" "Please configure the target to cortex-m4.")
    endif()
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
vcpkg_cmake_config_fixup(PACKAGE_NAME st-hal-f4 CONFIG_PATH lib/cmake/st-hal-f4)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
