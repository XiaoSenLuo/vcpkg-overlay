# stm32g4xx_hal_driver has no build system of its own; this port builds the
# HAL and LL sources into two static libraries with its own CMakeLists.txt.
# The device macros and CMSIS headers come transitively from the
# unofficial::st::cmsis::g4 dependency — G4 allows exactly ONE series feature
# there (mixed selections can lack peripherals). The HAL configuration header
# (stm32g4xx_hal_conf.h) is NOT provided by this port — it belongs to the
# application (STM32CubeMX output or a copy of the bundled template); the
# build uses a placeholder that delegates to the bundled template. LL has no
# configuration header; its oscillator values arrive as compile definitions
# from the ST_HAL_LL_CUSTOM_DEFINITIONS triplet variable.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO STMicroelectronics/stm32g4xx_hal_driver
    REF f5929f431f9effe45fbe18f5337e4753ced9ac92 # v1.2.7
    SHA512
        288d8335b90d5e77e2ac9fa72147f5f0e5c77c0c4d72adffad2f744255b60008cc19875edf8600f7c1897b10bbfd6eafeb0cb52ae6b3cca0e15a730768a91445
    HEAD_REF master
)

vcpkg_check_features(OUT_FEATURE_OPTIONS FEATURE_OPTIONS FEATURES assert USE_FULL_ASSERT)

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
# user can use custom conf file to build, ST_HAL_CUSTOM_CONF_FILE defined in triplet
if(DEFINED ST_HAL_CUSTOM_CONF_FILE AND EXISTS "${ST_HAL_CUSTOM_CONF_FILE}")
    file(COPY_FILE "${ST_HAL_CUSTOM_CONF_FILE}" "${SOURCE_PATH}/Inc/stm32g4xx_hal_conf.h")
else()
    file(RENAME "${SOURCE_PATH}/Inc/stm32g4xx_hal_conf_template.h" "${SOURCE_PATH}/Inc/stm32g4xx_hal_conf.h")
endif()

file(COPY "${CMAKE_CURRENT_LIST_DIR}/st-hal-g4Config.cmake.in" DESTINATION "${SOURCE_PATH}/cmake")

if(USE_FULL_ASSERT)
    file(RENAME "${SOURCE_PATH}/Inc/stm32_assert_template.h" "${SOURCE_PATH}/Inc/stm32_assert.h")
endif()

set(ST_HAL_OPTIONS "")
# core selection for the library build (ARM_NONE_EABI_* are cache variables
# defined by arm-none-eabi-config.cmake, which the triplet includes)
if(DEFINED ARM_NONE_EABI_CPU AND NOT "${ARM_NONE_EABI_CPU}" STREQUAL "")
    if(NOT "${ARM_NONE_EABI_CPU}" STREQUAL "cortex-m4")
        message(FATAL_ERROR "ARM_NONE_EABI_CPU is ${ARM_NONE_EABI_CPU}.\n" "Please configure the target to cortex-m4.")
    endif()
endif()
# LL oscillator values (HSE_VALUE ...) come from the triplet as a list; lists
# cannot travel through vcpkg_cmake_configure(OPTIONS) — join to a
# space-separated string, the project side splits it back apart
if(DEFINED ST_HAL_LL_CUSTOM_DEFINITIONS AND NOT "${ST_HAL_LL_CUSTOM_DEFINITIONS}" STREQUAL "")
    string(JOIN " " ST_HAL_LL_CUSTOM_DEFINITIONS_JOINED ${ST_HAL_LL_CUSTOM_DEFINITIONS})
    list(APPEND ST_HAL_OPTIONS "-DST_HAL_LL_CUSTOM_DEFINITIONS=${ST_HAL_LL_CUSTOM_DEFINITIONS_JOINED}")
endif()
if(USE_FULL_ASSERT)
    list(APPEND ST_HAL_OPTIONS "-DUSE_FULL_ASSERT=1")
endif()

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${ST_HAL_OPTIONS})
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME st-hal-g4 CONFIG_PATH lib/cmake/st-hal-g4)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
