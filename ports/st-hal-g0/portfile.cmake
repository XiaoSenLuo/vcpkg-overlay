# stm32g0xx_hal_driver has no build system of its own; this port builds the
# HAL sources into a single static library with its own CMakeLists.txt. The
# device macros and CMSIS headers come transitively from the
# unofficial::st::cmsis::g0 dependency — every series feature selected on
# cmsis-st-g0 may coexist. The HAL configuration header
# (stm32g0xx_hal_conf.h) is NOT provided by this port — it belongs to the
# application (STM32CubeMX output or a copy of the bundled template); the
# build uses a placeholder that delegates to the bundled template.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO STMicroelectronics/stm32g0xx_hal_driver
    REF 289ef6c8ff0922878e99d253f29be76851f8f28e # v1.4.7
    SHA512
        40719a40a74e88583bbf39cd4ec0464b094a82f0bf468c206b4c986721153b150d60aba0f9571bcde8b4f83518e92d5edcc5b718b0a2f3fe9b469d26b7645530
    HEAD_REF master
)

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
# user can use custom conf file to build, ST_HAL_CUSTOM_CONF_FILE defined in triplet
if(DEFINED ST_HAL_CUSTOM_CONF_FILE AND EXISTS "${ST_HAL_CUSTOM_CONF_FILE}")
    file(COPY_FILE "${ST_HAL_CUSTOM_CONF_FILE}" "${SOURCE_PATH}/Inc/stm32g0xx_hal_conf.h")
else()
    file(RENAME "${SOURCE_PATH}/Inc/stm32g0xx_hal_conf_template.h" "${SOURCE_PATH}/Inc/stm32g0xx_hal_conf.h")
endif()

file(COPY "${CMAKE_CURRENT_LIST_DIR}/st-hal-g0Config.cmake.in" DESTINATION "${SOURCE_PATH}/cmake")

# core selection for the library build (ARM_NONE_EABI_* are cache variables
# defined by arm-none-eabi-config.cmake, which the triplet includes)
set(ST_HAL_CPU_OPTIONS "")
if(DEFINED ARM_NONE_EABI_CPU AND NOT "${ARM_NONE_EABI_CPU}" STREQUAL "")
    if(NOT "${ARM_NONE_EABI_CPU}" STREQUAL "cortex-m0plus")
        message(
            FATAL_ERROR
            "ARM_NONE_EABI_CPU is ${ARM_NONE_EABI_CPU}.\n"
            "Please configure the target to cortex-m0plus."
        )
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
vcpkg_cmake_config_fixup(PACKAGE_NAME st-hal-g0 CONFIG_PATH lib/cmake/st-hal-g0)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
