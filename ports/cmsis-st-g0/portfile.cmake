# cmsis_device_g0 has no build system of its own; this port installs the
# CMSIS device headers and the system/startup template sources with its own
# CMakeLists.txt. The series feature selected in the manifest (stm32g071xx
# etc.) becomes an INTERFACE compile definition (-DSTM32G071xx) on the
# unofficial::st::cmsis::g0 target, which is picked up by the HAL library build
# (st-hal-g0) and by applications. The optional with-system / with-startup
# features compile the selected series' templates into one static library
# (libcmsis-st-g0.a), which unofficial::st::cmsis::g0 then exports in place of the
# header-only interface.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO STMicroelectronics/cmsis_device_g0
    REF 7c77b7cbcee497dfbb5cc08f9562a80515e78013 # v1.4.5
    SHA512
        964e2ca1e534efd65fcbf7b52c6b56555ddc0bc8ede94d62b27a78a7bd62521b1fe6c39b74110876818976ee4337d44aefdd62d587b0151416f328199b7362eb
    HEAD_REF master
)

# FEATURES holds the port's active features (VCPKG_MANIFEST_FEATURES is a
# consumer-side toolchain variable and is empty in portfiles). Each series
# feature maps to its exact ST device macro — ST keeps the package placeholder
# 'x' lowercase (STM32G071xx, ...), so the macro names are spelled out instead
# of being derived from the feature name.
vcpkg_check_features(
    OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        stm32g030xx STM32G030xx
        stm32g031xx STM32G031xx
        stm32g041xx STM32G041xx
        stm32g050xx STM32G050xx
        stm32g051xx STM32G051xx
        stm32g061xx STM32G061xx
        stm32g070xx STM32G070xx
        stm32g071xx STM32G071xx
        stm32g081xx STM32G081xx
        stm32g0b0xx STM32G0B0xx
        stm32g0b1xx STM32G0B1xx
        stm32g0c1xx STM32G0C1xx
        with-startup WITH_STARTUP
        with-system WITH_SYSTEM
)

set(ST_CMSIS_OPTIONS "${FEATURE_OPTIONS}")

if(DEFINED ARM_NONE_EABI_CPU AND NOT "ARM_NONE_EABI_CPU" STREQUAL "")
    if(NOT "${ARM_NONE_EABI_CPU}" STREQUAL "cortex-m0plus")
        message(
            FATAL_ERROR
            "ARM_NONE_EABI_CPU is ${ARM_NONE_EABI_CPU}.\n"
            "Please configure the target to cortex-m0plus."
        )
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
file(COPY "${CMAKE_CURRENT_LIST_DIR}/cmsis-st-g0Config.cmake.in" DESTINATION "${SOURCE_PATH}/cmake")

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${ST_CMSIS_OPTIONS})
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME cmsis-st-g0 CONFIG_PATH lib/cmake/cmsis-st-g0)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

# header-only build (no with-system/with-startup): no library artifact
# exists, drop the empty lib dirs left behind by the config fixup
if(NOT EXISTS "${CURRENT_PACKAGES_DIR}/lib/libcmsis-st-g0.a")
    file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/lib" "${CURRENT_PACKAGES_DIR}/lib")
endif()

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
