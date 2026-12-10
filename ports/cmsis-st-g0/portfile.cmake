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
        stm32g030xx Z_STM32G030xx
        stm32g031xx Z_STM32G031xx
        stm32g041xx Z_STM32G041xx
        stm32g050xx Z_STM32G050xx
        stm32g051xx Z_STM32G051xx
        stm32g061xx Z_STM32G061xx
        stm32g070xx Z_STM32G070xx
        stm32g071xx Z_STM32G071xx
        stm32g081xx Z_STM32G081xx
        stm32g0b0xx Z_STM32G0B0xx
        stm32g0b1xx Z_STM32G0B1xx
        stm32g0c1xx Z_STM32G0C1xx
        with-startup Z_WITH_STARTUP
        with-system Z_WITH_SYSTEM
)

# -D<MACRO> flags for the exported unofficial::st::cmsis::g0 target; CMSIS_ST_G0_SERIES
# (lowercase entries, = the feature names) drives st-hal-g0's per-series build
set(Z_ST_G0_MACROS
    STM32G030xx
    STM32G031xx
    STM32G041xx
    STM32G050xx
    STM32G051xx
    STM32G061xx
    STM32G070xx
    STM32G071xx
    STM32G081xx
    STM32G0B0xx
    STM32G0B1xx
    STM32G0C1xx
)
set(SERIES_DEFINES "")
set(SERIES_LIST "")
foreach(_macro IN LISTS Z_ST_G0_MACROS)
    if(Z_${_macro})
        string(APPEND SERIES_DEFINES " -D${_macro}")
        string(TOLOWER "${_macro}" _f)
        list(APPEND SERIES_LIST "${_f}")
    endif()
endforeach()
unset(Z_ST_G0_MACROS)
unset(_macro)
unset(_f)

# options for the with-system/with-startup library build: feature switches,
# the series macro(s), and the consumer's core selection (ARM_NONE_EABI_*
# arrive via the triplet's VCPKG_ENV_PASSTHROUGH environment; port builds
# never see consumer cache variables)
set(ST_CMSIS_OPTIONS "")
if(SERIES_DEFINES)
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_SERIES_DEFINES=${SERIES_DEFINES}")
endif()
if(SERIES_LIST)
    # lists cannot travel through OPTIONS (semicolons would split the
    # argument); pass a space-joined string and separate_arguments() it in
    # the project
    string(JOIN " " SERIES_LIST_STR ${SERIES_LIST})
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_G0_SERIES_LOWER=${SERIES_LIST_STR}")
    unset(SERIES_LIST_STR)
endif()
if(Z_WITH_STARTUP)
    list(APPEND ST_CMSIS_OPTIONS "-DWITH_STARTUP=1")
endif()
if(Z_WITH_SYSTEM)
    list(APPEND ST_CMSIS_OPTIONS "-DWITH_SYSTEM=1")
endif()
if(DEFINED ARM_NONE_EABI_CPU AND NOT "ARM_NONE_EABI_CPU" STREQUAL "")
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_CPU=${ARM_NONE_EABI_CPU}")
endif()
if(DEFINED ARM_NONE_EABI_FPU AND NOT "${ARM_NONE_EABI_FPU}" STREQUAL "")
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_FPU=${ARM_NONE_EABI_FPU}")
endif()
if(DEFINED ARM_NONE_EABI_FLOAT_ABI AND NOT "${ARM_NONE_EABI_FLOAT_ABI}" STREQUAL "")
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_FLOAT_ABI=${ARM_NONE_EABI_FLOAT_ABI}")
endif()

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${ST_CMSIS_OPTIONS})
vcpkg_cmake_install()

configure_file(
    "${CMAKE_CURRENT_LIST_DIR}/cmsis-st-g0Config.cmake.in"
    "${CURRENT_PACKAGES_DIR}/share/${PORT}/cmsis-st-g0Config.cmake"
    @ONLY
)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
