# cmsis_device_f4 has no build system of its own; this port installs the
# CMSIS device headers and the system/startup template sources with its own
# CMakeLists.txt. The series feature selected in the manifest (stm32f407xx
# etc.) becomes an INTERFACE compile definition (-DSTM32F407xx) on the
# unofficial::st::cmsis::f4 target, which is picked up by the HAL library build
# (st-hal-f4) and by applications. The optional with-system / with-startup
# features compile the selected series' templates into one static library
# (libcmsis-st-f4.a), which unofficial::st::cmsis::f4 then exports in place of
# the header-only interface.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO STMicroelectronics/cmsis_device_f4
    REF 8c79dcf2f1d866d139a5d66240083ae6194b6dd1 # v2.6.12
    SHA512
        79b53061a7f05c52522dcbed9a848896f3cf0ec2283cd6e5475de748b4a9143d74531dd5d3fea7200220d39a103cacd6899b129d65120deadfafc856e0851fcd
    HEAD_REF main
)

# FEATURES holds the port's active features (VCPKG_MANIFEST_FEATURES is a
# consumer-side toolchain variable and is empty in portfiles). Each series
# feature maps to its exact ST device macro — the placeholder 'x' keeps its
# case in the macro names (STM32F401xC, STM32F410Rx, ...), so they are
# spelled out instead of being derived from the feature name.
vcpkg_check_features(
    OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        stm32f401xc STM32F401xC
        stm32f401xe STM32F401xE
        stm32f405xx STM32F405xx
        stm32f407xx STM32F407xx
        stm32f410cx STM32F410Cx
        stm32f410rx STM32F410Rx
        stm32f410tx STM32F410Tx
        stm32f411xe STM32F411xE
        stm32f412cx STM32F412Cx
        stm32f412rx STM32F412Rx
        stm32f412vx STM32F412Vx
        stm32f412zx STM32F412Zx
        stm32f413xx STM32F413xx
        stm32f415xx STM32F415xx
        stm32f417xx STM32F417xx
        stm32f423xx STM32F423xx
        stm32f427xx STM32F427xx
        stm32f429xx STM32F429xx
        stm32f437xx STM32F437xx
        stm32f439xx STM32F439xx
        stm32f446xx STM32F446xx
        stm32f469xx STM32F469xx
        stm32f479xx STM32F479xx
        with-startup WITH_STARTUP
        with-system WITH_SYSTEM
)

# options for the with-system/with-startup library build: feature switches
# and the core selection (ARM_NONE_EABI_* are cache variables defined by
# arm-none-eabi-config.cmake, which the triplet includes)
set(ST_CMSIS_OPTIONS "${FEATURE_OPTIONS}")

if(DEFINED ARM_NONE_EABI_CPU AND NOT "ARM_NONE_EABI_CPU" STREQUAL "")
    if(NOT "${ARM_NONE_EABI_CPU}" STREQUAL "cortex-m4")
        message(FATAL_ERROR "ARM_NONE_EABI_CPU is ${ARM_NONE_EABI_CPU}.\n" "Please configure the target to cortex-m4.")
    endif()
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_CPU=${ARM_NONE_EABI_CPU}")
endif()
if(DEFINED ARM_NONE_EABI_FPU AND NOT "${ARM_NONE_EABI_FPU}" STREQUAL "")
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_FPU=${ARM_NONE_EABI_FPU}")
endif()
if(DEFINED ARM_NONE_EABI_FLOAT_ABI AND NOT "${ARM_NONE_EABI_FLOAT_ABI}" STREQUAL "")
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_FLOAT_ABI=${ARM_NONE_EABI_FLOAT_ABI}")
endif()

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
file(COPY "${CMAKE_CURRENT_LIST_DIR}/cmsis-st-f4Config.cmake.in" DESTINATION "${SOURCE_PATH}/cmake")

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${ST_CMSIS_OPTIONS})
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME cmsis-st-f4 CONFIG_PATH lib/cmake/cmsis-st-f4)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

# header-only build (no with-system/with-startup): no library artifact
# exists, drop the empty lib dirs left behind by the config fixup
if(NOT EXISTS "${CURRENT_PACKAGES_DIR}/lib/libcmsis-st-f4.a")
    file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/lib" "${CURRENT_PACKAGES_DIR}/lib")
endif()

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
